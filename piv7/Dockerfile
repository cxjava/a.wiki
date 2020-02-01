FROM scratch
MAINTAINER Char <cxjava@gmail.com>
ADD openwrt-brcm2708-bcm2711-rpi-4-rootfs.tar.gz /
ADD config.tar.gz /
RUN mkdir -p /var/lock && \
    mkdir -p /var/run && \
    /etc/init.d/dropbear enable
USER root
EXPOSE 22 80 443 8118
CMD ["/sbin/init"]
