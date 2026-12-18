#!/bin/sh
# Nettoyage avant de rejouer une config
ip link del vxlan10 2>/dev/null
ip link del br0 2>/dev/null
ip addr flush dev eth0
