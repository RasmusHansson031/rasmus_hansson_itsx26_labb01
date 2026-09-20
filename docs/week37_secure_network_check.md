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

# DEL D: testing

Jag har testat scriptet mycket undertiden jag kört det, jag har arbetat i vscode, testat dem olika delarna för sig till dem har fungerat.

Första test jag gör med det färdiga sciptet: 
Jag förväntar mig inte att allt ska fungera på första försöket, jag har fått så otroligt många syntax errors undertiden jag försökt lära mig detta.
Får jag inte någon form av error nu vid första testet kommer jag bli misstänksam ändå.

Test_1:

Terminalen:
./scripts/secure_network_check.sh
./scripts/secure_network_check.sh: line 19: dns_domän=example.com: command not found
./scripts/secure_network_check.sh: line 108: DNS-uppslag misslyckades för ${dns_domän}: bad substitution
Misslyckade kontroller: 0
Logg: /home/razha/secure_network_check_logs/network_check_2026-09-20_12-15-34.logTo
Användare: razha
Datum: Sun Sep 20 12:15:35 CEST 2026

Loggen: 
År, datum, tid i början på dessa

INFO: script startar
INFO: miljööversikt startar
INFO: miljö_oberservation: ip adress, ipv6 adress, eth0
[OK] default route: via ¤¤¤¤ ¤¤¤¤ ¤¤¤¤
[OK] ip svarar
[OK] port svarar
[OK] Lokal tjänst svarar
[INFO] portöversikt startar
[INFO] lyssnade på portar:
udp
tcp

[INFO] sammanfattning av ping
[INFO] scriptet avslutas
[INFO] kör cleanup, tar bort temp_fil
[INFO] kör cleanup, stopppar testserver

Jag hittade en bugg vid första testen, som förväntat. Jag har använt Å,Ä,Ö i mina veriabler som inte tillåts av bash.
Fixade felet

Test 2, testtjänst
Missade 2 veriabler efter fixen så fick samma error. bad substitution
[OK] Port 8000 svarar.
Antal lyckade kontroller: 5
Misslyckade kontroller: 0 

Felfall 1
dns_doman="does_not-existxyz-rasmushanssonin26.stämmerinte"
Förväntat fel vid dns
Misslyckade kontroller +1
2026-09-20T12:50:13+02:00 [FAIL] DNS-uppslag misslyckades för does_not-existxyz-rasmushanssonin26.stämmerinte

Felfall 2
tar bort python3 server
Förväntat fall, lokal tjänst fungerar inte 
2026-09-20T12:54:27+02:00 [FAIL] Loakl tjänst på port 8000 svarar inte
Den ipptäcker att ingen lyssnar på porten och loggar felet med exitkod

Port 22 för att kunna komma åt maskinen med SSH, används inte nu när jag använder WSL men kommer krävas senare om jag inte vill stänga ute mig själv.

Miljööversikt för att säkerställa att ip, route, återställdes korrekt och att jag har nätverkanslutning
DNS, kollar att DNS fungerar men också om manskinen kan nå andra tjänster överhuvudtaget 

Testade också ta bort loggarna genom ett script eftersom det fyllde upp rätt snabbt när man körde den några gånger.



# DEL E

CIA Analys

Konfidentialitet
Ett script som det jag nu gjort kan vara väldigt farligt om man delar informationen.

Ip-addresser, portar och ens stuktur i hela ens nätverk. Miljööversikten avslöjar min nätverktopologi
Portar som är öppna och går att angripa

Sanering: jag rensar loggarna, jag postar inga loggar rakt in i vscode eftersom det innebär att dem ligger på github efter commit + push
Loggarna får inte visas för någon utanför min egen maskin


Integritet
Resultatet måste kunna verifieras med versionshistorik osv
Loggar, tidsstämplar, statusar. Det går att verifiera ändringar i loggar i versionshistorik. Jag kan jämföra med mina olika miljöer, vscode och git om någon information har ändrats i efterhand.
Jag hade inte lagt till funktionen som rensar loggar om jag behöver kolla säkerheten med scriptet på riktigt. Bara om jag viste exakt vad jag gjorde. 


Tillgänglihet
Mycket med detta sciptet är just en kontroll som testar tillgänglighet. Finns tillgång till DNS, route, tjänst, port.
Med scriptet kan man kontrollera att systemet osv fungerar när det behövs.

Genom att testa alla 4 olika lager kan man peka ut var i kedjan ett problem uppstår.

Avgränsning
säkerhetsåtgärd som försämrar för användarna
Man kan stänga portar eller konfiguera en brandvägg fel så att den blockerar trafik från tex port 8000 som stoppar mitt script eller port 53 som stoppar udp/dns när man kanske skulle blockera SSH för att minska attackyta.
Gör man sitt system så säkert att användarna inte kan använda det så strider det mot tillgänglighet. Man kan även skydda inloggning för bra, genom att blocka bruteforce attacker och sätter en limit på inloggningar kan det göra att användare som skriver fel blir utelåsta, samma sak för CAPTCHA.

# DEL F: reflektion och förbättring

Kontrollen som gav högst värde var DNS-kontrollen eftersom det innebar att kolla ett specifikt domännamn och det lärde mig att ping-miss inte är samma sak som en Dns-miss


Jag skulle säga att WSL påverkade eftersom det är en med individualiserad miljö än cloud eftersom alla namn, ips osv är efter cloud men WSL är typ en mix av min personliga windows miljö och linux lokala miljö vilket gör vissa inputs något % mer klurigt men det är ingen större skillnad

Jag tyckte när det blev fel med filerna, att en log lade sig i en vis katalog och då kunde jag inte köra scriptet från en annan katalog osv. Innan jag förstod hur det fungerade var det lite jobbigt. Tycker av nätverksdelen är portarna den svåraste delen att tolka.

Version 2 förbättringen har jag redan gjort, eller ett försök iaf, att radera loggar förutom den senaste.

Detta verktyget kan användas i verklig drift eftersom det är ett script som hämtar information, den gör inget som kan orsaka skada osv. Men fel inmatningar, sudo kan göra att sciptet blir farligt.