FROM quay.io/centos/centos:stream9

ENV container=docker \
    LC_ALL=en_US.utf-8 \
    LANG=en_US.utf-8

# Install Cobbler and dependencies
RUN dnf -y install epel-release && \
    dnf -y install \
      systemd systemd-udev iproute iputils initscripts \
      httpd tftp-server xinetd rsync dhcp-server \
      cobbler cobbler-web pykickstart genisoimage createrepo_c \
      grub2-efi-x64-modules grub2-efi-x64 shim-x64 syslinux \
      python3-pip openssl \
      tar unzip curl wget vim && \
    dnf clean all && \
    systemctl set-default multi-user.target

# Bootstrap script to configure Cobbler at first boot
COPY scripts/cobbler-container-bootstrap /usr/local/bin/cobbler-container-bootstrap
RUN chmod +x /usr/local/bin/cobbler-container-bootstrap

# Systemd unit to run bootstrap once
COPY scripts/cobbler-container-bootstrap.service /etc/systemd/system/cobbler-container-bootstrap.service
RUN systemctl enable cobbler-container-bootstrap.service

# Ensure required volumes exist (for documentation/persistence)
VOLUME ["/sys/fs/cgroup"]
VOLUME ["/etc/cobbler", "/var/lib/cobbler", "/var/www/cobbler", "/var/lib/tftpboot", "/var/log/cobbler"]

# Cobbler/XMLRPC, HTTP(S), RSYNC; DHCP/TFTP rely on host networking
EXPOSE 80 443 873 25151
EXPOSE 69/udp 67/udp

STOPSIGNAL SIGRTMIN+3

CMD ["/sbin/init"]
