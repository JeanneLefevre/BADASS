ip link set eth0 up
vtysh
	conf t
	ip address 192.168.10.1/24
	no shutdown
end
