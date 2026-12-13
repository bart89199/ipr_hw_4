# Сеть

![Network](./img/net.jpg)

# Подсеть

![Network](./img/subnet.jpg)

# Виртуалка

![Vm1](./img/vm1.jpg)

![Vm1](./img/vm2.jpg)

# Проверка машины

![Shell](./img/shell.jpg)

### Диапазон подсети

`10.100.0.0/24`

### Внутренний IP ВМ

`10.100.0.25`

### Внешний IP

`51.250.43.126`

# Terraform

## Настройка пользователя

```bash
export YC_TOKEN=$(yc iam create-token --impersonate-service-account-id <идентификатор_сервисного_аккаунта>)
export YC_CLOUD_ID=$(yc config get cloud-id)
export YC_FOLDER_ID=$(yc config get folder-id)
```

```bash
export YC_TOKEN=$(yc iam create-token --impersonate-service-account-id aje31ues04gqq4r8prdt)
export YC_CLOUD_ID=$(yc config get cloud-id)
export YC_FOLDER_ID=$(yc config get folder-id)
```

### Настройка terraform

Выполнять всё из папки `task2`

```bash
terraform init
```

### Предпросмотр действий

```bash
terraform plan
```

### Запуск

```bash
terraform apply
```

### Удаление ресурсов

```bash
terraform destroy
```