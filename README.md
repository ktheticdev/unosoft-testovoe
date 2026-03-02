# Тестовое задание Astra Linux

Для начала соберем образ при помощи

```
docker buildx build -t astra-systemd .
```

находясь в папке с репозиторием.

Далее, для запуска контейнера необходимо выполнить

```
docker run -d --name astra_systemd --privileged --cgroupns=host -v /sys/fs/cgroup:/sys/fs/cgroup:rw astra-systemd
```

Наконец, для проверки работоспособности выполняем
```
docker exec -it astra_systemd /bin/bash
```

и затем
```
systemctl status
```

Результат:

![Alt text](images/screenshot.png)
