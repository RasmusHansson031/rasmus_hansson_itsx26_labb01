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
    curl ipconfig.exe
    sökte upp och använde curl ifconfig.me för att få fram min WAN address. Min public IP


# Del B

# ip address
1:loopback
2: eth0 + state UP, group 1000, 172.22(ip_address) som är Ubuntu NAT inte mitt riktiga ip som min windows PC använder.
/20 i WSL vilket innebär att WSL eller windows då, använder 4096 unika ip.
 istället för det vanliga /24 = 256 ip addresser som finns på mitt vanliga nätverk.

 Detta eftersom det ökar säkerhet och undviker att ip addresser ska krocka på ditt eget nätverk. Har man många enheter på ett nätverk och använder WSL kan det krocka. Det gör att en enhet eller båda kan tappa anslutning.

# hostname -I / ip route = 
Linux WSL NAT ip address. 172.xxx.xxx.xxx 
ip route = säger default via 172.xxx.xxx.xxx dev eth0 proto kernel
172.xxx.xxx.xxx/20=4096 dev eth0 proto kernel chope link scr 172.xxx.xxx.xxx

Detta innebär
default = default route som sker via 172.xxx.xxx.xxx dev eth0 som betyder att eth0 är interfacen, proto kernel automatisk route.

/20 innebär att jag är ansluten till ett subnet, som kan nås via eth0, 
Scope link = ? men har något att göra med att ansluta mot hosts inom samma subnet
src 172.xxx.xxx.xxx den lokala ip addressen som används som avsändare.

# DNS

getent hosts

127.0.0.1       localhost = min egen dator via loopback. Används när datorn pratar med sig själv.
127.0.1.1       DESKTOP-B7JU7O7.localdomain DESKTOP-B7JU7O7 = också min egen dator, operativsystemet kopplar datornamnet(desktop) till denna addressen

127.0.0.1       ip6-localhost ip6-loopback = Detta är inte en ipv6 address, vet inte varför jag fick denna output.
    Olika namn på min dator, 1 och 3 är samma ip.

getent hosts google.com = ipv6 address, 128 bitar istället för 32
getent hosts example.com = 2st ipv6 addresser, 128 bitar.

# portar

Listar portar

Jag har 7 portar som tillhör udp
jag har 3 portar som lyssnar, dem är tcp

ss -tuln | grep 8080. fungerar inte eftersom den porten inte är öppen.
ss -tuln | grep 4096. fungerar och lyssnar på port 4096

handlar om att en port är öppen mot en tjänst eller proccess.

-tuln betyder , 
    T=tcp-sockets
    U=udp-sockets
    I=listen
    N=numbers
    P=process

# lokal tjänst

curl http://localhost:XXXX 

Jag har testat curl http://localhost:4096
Jag har testat curl http://localhost:8000
Jag har testat curl http://localhost:8080

Ingen av dem fungerade. Porten måste aktivt bli lyssnad på för att det ska fugnera.

Jag testade öppna upp port 8000 för att lyssna på den, vet inte om det inte fungerar pga att det är WSL och det är i en sandbox miljö.

# processer

curl http://localhost:[8080]
curl: (3) bad range in URL position 23
http://localhost:[8080]

ps
    process som körs i terminalen

Pid = process id
tty = vilken terminal
time = tid
cmd = bash

ps aux visar alla processer på systemet
