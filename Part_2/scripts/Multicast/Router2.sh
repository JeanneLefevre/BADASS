#!/bin/sh
# ROUTEUR 1 - VXLAN statique (VNI 10)

# Underlay : lien point à point vers le routeur 2
ip link set eth0 up
ip addr add 10.0.0.2/24 dev eth0

# Bridge qui relie le côté hôte et le tunnel
ip link add br0 type bridge
ip link set br0 up

# VXLAN dynamique : groupe multicast, pas de remote
ip link add vxlan10 type vxlan id 10 dev eth0 group 239.1.1.1 dstport 4789
ip link set vxlan10 up
ip link set vxlan10 master br0

# Port vers l'hôte 1
ip link set eth1 up
ip link set eth1 master br0
