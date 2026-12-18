#!/bin/sh
# HOTE 2 - même réseau L2 que l'hôte 1 à travers le VXLAN
ip link set eth0 up
ip addr add 192.168.10.2/24 dev eth0
