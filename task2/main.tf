terraform {
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = ">= 0.96.0"
    }
  }
  required_version = ">= 0.13"
}

provider "yandex" {
  zone = "ru-central1-d"
}

resource "yandex_vpc_network" "network" {
  name = "task2-net-tf"
}

resource "yandex_vpc_subnet" "subnet" {
  name           = "subnet-task2-tf"
  zone           = "ru-central1-d"
  network_id     = yandex_vpc_network.network.id
  v4_cidr_blocks = ["10.101.0.0/24"]
}

resource "yandex_vpc_security_group" "vm_group_sg" {
  name       = "sec-group"
  network_id = yandex_vpc_network.network.id
  ingress {
    description    = "Allow SSH"
    protocol       = "TCP"
    port           = 22
    v4_cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description    = "Allow all outcoming traffic"
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "yandex_compute_disk" "boot-disk" {
  name     = "boot-disk"
  type     = "network-ssd"
  zone     = "ru-central1-d"
  size     = "10"
  image_id = "fd8ku4v7pbj0tl845bbq"
}

resource "yandex_compute_instance" "vm" {
  name        = "vm-task2-tf"
  platform_id = "standard-v3"

  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }

  boot_disk {
    disk_id = yandex_compute_disk.boot-disk.id
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.subnet.id
    nat                = true
    security_group_ids = [yandex_vpc_security_group.vm_group_sg.id]
  }

  metadata = {
    user-data = file("${path.module}/cloud_config.yaml")
  }
}

output "internal_ip_address_vm" {
  value = yandex_compute_instance.vm.network_interface.0.ip_address
}

output "external_ip_address_vm" {
  value = yandex_compute_instance.vm.network_interface.0.nat_ip_address
}
