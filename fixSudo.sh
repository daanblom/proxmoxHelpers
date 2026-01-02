#!/bin/bash

container=$1
rootfs=/var/lib/lxc/100/rootfs

chown root:root /var/lib/lxc/$container/rootfs/usr/bin/sudo
chmod 4755 /var/lib/lxc/$container/rootfs/usr/bin/sudo

chown root:root /var/lib/lxc/$container/rootfs/etc/sudo.conf
chmod 644 /var/lib/lxc/$container/rootfs/etc/sudo.conf

chown root:root $rootfs/usr/bin/sudo
chmod 4755     $rootfs/usr/bin/sudo

chown root:root $rootfs/etc/sudo.conf
chmod 644       $rootfs/etc/sudo.conf

chown root:root $rootfs/etc/sudoers
chmod 440       $rootfs/etc/sudoers

chown -R root:root $rootfs/etc/sudoers.d
chmod 750         $rootfs/etc/sudoers.d
chmod 440         $rootfs/etc/sudoers.d/*
