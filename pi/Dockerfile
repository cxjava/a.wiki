#FROM scratch ADD http://downloads.openwrt.org/releases/18.06.0/targets/x86/64/openwrt-18.06.0-x86-64-generic-rootfs.tar.gz /
# docker import http://downloads.openwrt.org/releases/18.06.0/targets/x86/64/openwrt-18.06.0-x86-64-generic-rootfs.tar.gz  openwrt-x86-generic-rootfs:18.06
#FROM openwrt-x86-generic-rootfs:18.06
FROM scratch
MAINTAINER Char <cxjava@gmail.com>
ADD https://github.com/cxjava/j2ee/releases/download/v0.20200101.083312/openwrt-brcm2708-bcm2711-rpi-4-rootfs.tar.gz /

RUN mkdir -p /var/lock && \
    mkdir -p /var/run && \
    /etc/init.d/dropbear enable

USER root

EXPOSE 22 80 8118

CMD ["/sbin/init"]
