#!/bin/sh

#underlay
ip link set eth0 up
ip addr add 10.0.0.2/24 dev eth0

#Bridge
ip link add br0 type bridge
ip link set br0 up

# VXLAN statique (VNI 10)
ip link add vxlan10 type vxlan id 10 dev eth0 local 10.0.0.2 remote 10.0.0.1 dstport 4789
ip link set vxlan10 up
ip link set vxlan10 master br0

#Flooding vers le VTEP distant
bridge fdb append 00:00:00:00:00:00 dev vxlan10 dst 10.0.0.1

#Port vers l'hote
ip link set eth1 up
ip link set eth1 master br0
