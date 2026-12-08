#!/bin/sh
R1=$(docker ps --format "{{.Names}}" | grep GNS3.frrr-jealefev-router-1)

echo $R1

docker exec -i "$R1" sh -c "
ip link set eth2 up
"

docker exec -i " R1" vtysh -c "
conf t
int eth2
ip addr 192.168.10.1/24
no shutdown
end
"

