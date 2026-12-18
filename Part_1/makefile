# Noms réels des conteneurs GNS3 (voir `docker ps`), à adapter au besoin
R1 = $(shell docker ps --format "{{.Names}}" | grep router-1 | head -1)
H1 = $(shell docker ps --format "{{.Names}}" | grep host-1 | head -1)

all: open

# Construit les images, à ajouter ensuite dans GNS3
# (Edit -> Preferences -> Docker containers -> New -> image créée)
build:
	docker build -t alpine-jealefev-host -f ./dockerfile/alpine.dockerfile .
	docker build -t frrr-jealefev-router -f ./dockerfile/frrr.dockerfile .

# Ouvre le projet, puis démarrer tous les nœuds
open:
	gns3 ./GNS3_Project/Part1.gns3project

# Envoie la config dans les conteneurs
scripts:
	docker exec -i $(R1) sh < scripts/router_1.sh
	docker exec -i $(H1) sh < scripts/host_1.sh

# Preuves : démons FRR actifs, IP, pings dans les deux sens
check:
	docker exec $(R1) sh -c "ps | grep -E 'zebra|bgpd|ospfd|isisd' | grep -v grep"
	docker exec $(R1) ip addr show eth0
	docker exec $(H1) ip addr show eth0
	docker exec $(H1) ping -c 3 192.168.10.1
	docker exec $(R1) ping -c 3 192.168.10.2

.PHONY: all build open scripts check
