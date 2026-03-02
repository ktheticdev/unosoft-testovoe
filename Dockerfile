FROM registry.astralinux.ru/library/astra/ubi18-systemd:1.8

RUN apt update && apt install -y --no-install-recommends --no-install-suggests astra-safepolicy
RUN astra-modeswitch set 0
RUN apt remove -y astra-safepolicy && apt -y autoremove

CMD ["/sbin/init"]
