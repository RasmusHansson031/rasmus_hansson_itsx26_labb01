# del A:

Jag har tillgång till alla miljöerna men använder WSL till denna uppgiften.
Jag använder WSL som är Windows subsystem for Linux som jag kör Ubuntu 26.04.1
Ubuntu är en Linux distro som kommer från debian familjen.

Nätverkskort = eth0 "min ip_adress(Den jag får genom WSL är inte min riktiga IP eftersom den går igenom Hyper-v VM som använder NAT)" WSL 2 arbetar som en annan dator i din dator vilket gör att den får en helt egen ip-address.
Eth0 är mitt interface
Loopback finns också

Det betyder att min ip är annorlunda från den Ip addressen som används när jag använder WSL. Jag har en privat ip address till min dator LAN men även en public ip address WAN som jag lånar från min router när man surfar internet.
Det är därför ipconfig på cmd, och ip route/ ip address inte ger samma ip som en sida "whats my ip" hade svarat. Eftersom en websida läser WAN ipn och inte din privata ip.

Lo = loopback = tar mot data inom datorn.

WSL = jag använder WSL som är lokalt sparat på min windows dator. Det innebär att jag behöver vara extra noggran innan jag använder command som:
    sudo rm scripts
    sudo rm scripts/secure_network_check.sh
Då raderar jag mitt arbete. Därför skriver jag i VScode först för att förhindra det problemet, behöver därför vara extra noggran så jag inte postar känsliga uppgifter, koder, nycklar eller ip-adresser eftersom det är kopplat till repot.

Jag kan fortfarande se min ip address genom WSL så det är ingen begränsning
    ipconfig.exe
    




# del B Förklara delarna
# Förklara OSI, TCP/IP

ip address=
1: lo: <loopback>
2: eth0: 

ip route -i= 
127.0.1.1

getent hosts
127.0.0.1       localhost
127.0.1.1       DESKTOP-B7JU7O7.localdomain DESKTOP-B7JU7O7
127.0.0.1       ip6-localhost ip6-loopback

ss -tuln

curl http://localhost:[8080]
curl: (3) bad range in URL position 23
http://localhost:[8080]

ps
systemctl
