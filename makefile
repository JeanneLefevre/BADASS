all: build

#If the images have not been created before we can build them from this, and use them in GNS3 (Edit -> Preferences -> Docker Contrainer -> new -> use the images created from there)

build: 
	docker build -t alpine-jealefev-host -f ./dockerfile/alpine.dockerfile .
	docker build -t frrr-jealefev-router -f ./dockerfile/frrr.dockerfile .
down:
	- docker stop alpine-jealefev-host
	- docker stop frrr-jealefev-host
clean:
	- docker rm alpine-jealefev-host
	- docker rm frrr-jealefev-host

re: build down clean up

.PHONY: all build down clean 
