# WSL

# ip -br address
lo - unknown - ip address + subnät
eth0 - up - ipv4 address + ipv6 address
Virutell ipv4 och ipv6 addresser

# ip route
default via ipv4 dev eth0 proto kernel
ipv4/cidr dev eth0 proto kernel scope link src ipv4

# getent hosts example.com
ipv6 + example.com
ipv6 + example.com

Visar DNS
Visar inte om tjänsten svarar utan bara om DNS fungerar

# curl -i http://example.com
'HTTP/1.1 200 OK
Date: Thu, 24 Sep 2026 19:39:57 GMT
Content-Type: text/html
Transfer-Encoding: chunked
Connection: keep-alive
Server: cloudflare
Last-Modified: Tue, 22 Sep 2026 20:16:57 GMT
Allow: GET, HEAD
Accept-Ranges: bytes
Age: 14359
cf-cache-status: HIT
cf-ray: 

visar svar
visar inte route

# Analys
det visar min miljö, det visar WSL miljö mina ip och eftersom jag använder WSL2 så är det en skyddad miljö så ipv4 addresserna är skyddade mot internet eftersom det är i en miljö mellan mitt windows och linux. Windows defender har också en brandvägg som skyddar trafik som rör sig mellan WSL2 och windows.
Tänker fortfarande rensa bort alla ipv4 + ipv6 + annan känslig info från github

Skillnad mellan miljö, när det kommer till DNS
WSL2 hanterar DNS lokalt via en virutell nätverkskoppling till mitt Windows-system. Använder virtuell switch ofta NAT som vidarebefodrar DNS anrop.
Cloud använder en inbyggd infrastruktur i det virutella nätverket (VPC)
Cloud är mer stabilt

Lyssnade på eth0 via icmp protokollet medan jag i ett annat fönster pingade example.com
Svaret var antal bytes 64 från ivp4 addressen icmp_seq ttl och tid=ms svarstid för pingen



Körde min pcap efter trafikgeneratorn och stängde av den själv när den var på runt captured packets.

Hittar med alla filter
