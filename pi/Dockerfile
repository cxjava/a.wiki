FROM scratch

ARG ROOTFS_TARBALL

ADD $ROOTFS_TARBALL /

USER root

RUN mkdir -p /var/lock && mkdir -p /var/run && /etc/init.d/dropbear enable

EXPOSE 22 80 8118

CMD ["/sbin/init"]
