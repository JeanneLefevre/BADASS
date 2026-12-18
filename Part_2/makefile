R1 = $(shell docker ps --format "{{.Names}}" | grep router-1 | head -1)
R2 = $(shell docker ps --format "{{.Names}}" | grep router-2 | head -1)
H1 = $(shell docker ps --format "{{.Names}}" | grep host-1 | head -1)
H2 = $(shell docker ps --format "{{.Names}}" | grep host-2 | head -1)

all: open

open:
	gns3 ./GNS3_Project/Part2.gns3project

reset:
	docker exec -i $(R1) sh < scripts/reset.sh
	docker exec -i $(R2) sh < scripts/reset.sh

static: reset
	docker exec -i $(R1) sh < scripts/static/router_1.sh
	docker exec -i $(R2) sh < scripts/static/router_2.sh
	docker exec -i $(H1) sh < scripts/static/host_1.sh
	docker exec -i $(H2) sh < scripts/static/host_2.sh

multicast: reset
	docker exec -i $(R1) sh < scripts/multicast/router_1.sh
	docker exec -i $(R2) sh < scripts/multicast/router_2.sh
	docker exec -i $(H1) sh < scripts/multicast/host_1.sh
	docker exec -i $(H2) sh < scripts/multicast/host_2.sh

check:
	docker exec $(H1) ping -c 3 192.168.10.2
	docker exec $(R1) ip -d link show vxlan10
	docker exec $(R1) bridge fdb show br br0

.PHONY: all open reset static multicast check
