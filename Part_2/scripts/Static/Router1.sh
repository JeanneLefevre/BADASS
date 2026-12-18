#!/bin/sh
# ROUTEUR 1 - VXLAN statique (VNI 10)

# Underlay : lien point à point vers le routeur 2
ip link set eth0 up
ip addr add 10.0.0.1/24 dev eth0

# Bridge qui relie le côté hôte et le tunnel
ip link add br0 type bridge
ip link set br0 up

# VXLAN statique : VTEP local 10.0.0.1, VTEP distant 10.0.0.2
ip link add vxlan10 type vxlan id 10 dev eth0 local 10.0.0.1 remote 10.0.0.2 dstport 4789
ip link set vxlan10 up
ip link set vxlan10 master br0

# Entrée de flooding vers le VTEP distant (ARP, broadcast)
bridge fdb append 00:00:00:00:00:00 dev vxlan10 dst 10.0.0.2

# Port vers l'hôte 1
ip link set eth1 up
ip link set eth1 master br0
