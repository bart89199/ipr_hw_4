# Схема

![схема](./img/plan.png)


### Схема 2

```mermaid
flowchart TD
    C["Клиент"] --> LB["Балансировщик"]
    subgraph G["Группа виртуалок"]
        W1["vm 1"]
        W2["vm 2"]
    end
    LB --> W1
    LB --> W2
    W1 --> R1["Hello from VM1!"]
    W2 --> R2["Hello from VM2!"]

```


# Видео обзор

https://disk.360.yandex.ru/i/j13vomWaP-S3Rw

# Сеть

![сеть](./img/net.png)

zone-a, zone-e, zone-f нужны чтобы load balancer работал нормально с сетью

![сеть](./img/net-map.png)

# Подсеть

![подсеть](./img/subnet.png)
![подсеть](./img/subnet-ip.png)

# Группы безопасности

![группы безопасности](./img/sec-groups.png)
![группы безопасности](./img/sec-group-vm.png)

Правила для виртуалок: порт 22 для подключения по shh, 80 для полезной нагрузки, порт 80 открыт только для подсети

![группы безопасности](./img/sec-group-lb.png)

Правила для балансировщика: 80 порт доступен для всех, 30080 для "Для проверки состояния узлов балансировщика" (это группа авто сгенерирована)

![группы безопасности](./img/sec-group-link.png)

# IP

![ip](./img/public-ip.png)

Публичный IP только у балансировщика

# Балансировщик

![balancer](./img/lb.png)

![healthcheck](./img/lb1.png)

health checks (для зон a, e, f они unhealthy, потому что нет vm в этих зонах)

## Группы

![groups](./img/lb-group.png)

## Карта балансировки

![map](./img/lb-map.png)

# Виртуалки

![vms](./img/vm.png)

## NAT

![nat](./img/nat-table.png)

Для виртуалок настроен nat, чтобы они имели доступ к интернету, не имея ip

# Тесты

![test1](./img/test1.png)
![test1](./img/test2.png)
