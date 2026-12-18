#!/bin/sh
# HOTE 1 - même réseau L2 que l'hôte 2 à travers le VXLAN
ip link set eth0 up
ip addr add 192.168.10.1/24 dev eth0
