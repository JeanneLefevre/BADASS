#!/bin/sh
H1=$(docker ps --format "{{.Names}}" | grep GNS3.alpin-jealefev-Host-1)

docker exec -i "$H1" sh -c "
ip link set eth0 up
ip addr add 192.168.10.2/24 dev eth0
"
