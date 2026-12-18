FROM frrouting/frr:latest

RUN apk add --no-cache busybox iproute2 iputils bridge-utils tcpdump

RUN sed -i \ 
	-e 's/^bgpd=no/bgpd=yes/' \
	-e 's/^ospfd=no/ospfd=yes/' \
	-e 's/^isisd=no/isisd=yes/' \
	/etc/frr/daemons

RUN touch /etc/frr/vtysh.conf \
	&& chown frr:frr /etc/frr/vtysh.conf \
	&& chmod 640 /etc/frr/vtysh.conf 
