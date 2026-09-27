# Individuell inlämningsuppgift: Network Traffic Investigation

**Namn:** Rasmus
**Kurs:** ITSX26 | Kurs 1 | Grunder i IT & cybersäkerhet
**Datum:** 2026-09-20

---

## 4. Del A: Miljö och metod

- **Miljö (OCI / WSL / lokal Linux / lokal Linux-VM):**
WSL
- **Interface som fångades på och varför:**
Any, Det finns många nätverksgränssnitt som eth0, lo, docker, wlan0 och man får inte en helhetsbild av trafiken på nätverket om man endast väljer en av dem. Därför använder man Any.

- **Egen fångst eller reservspår:** (och motivering)
Egen fångst eftersom jag klarade att generera en pcap fil i WSL med trafikgeneratorn. Därför behöver jag inte köra reservspåret med en färdig-genererad fil. Jag lär mig mer om sanering genom att ha min egen miljö. Men där förekommer mer risker för mig och min miljö än reservspåret.

- **Hur fångsten begränsades (tid/antal paket):**
Gjorde ingen begränsning på den pcap filen jag använder.
har testat både att begrensa tid och antal filer.
Den jag använder till uppgiften användes i kombination med trafikgeneratorn och jag satte limit på 250 packets

- **Hur pcap och skärmbilder har hanterats och sanerats:**
Jag tänker sanera pcap filen genom att ta bort alla ip-addresser och annat jag anser borde saneras och byta ut det mot vad det är så tex 192.168.x.x blir ipv4. 

- **Relevanta skillnader mot lärarens OCI-demonstration:**
Jag använder WSl så min miljö skiljer sig från OCI-demon eftersom det är en annan miljö. 

Min miljö körs lokalt
OCI demo körs via ssh till ett datacenter

Min miljö kräver att jag är ansluten mot internet för att göra detta
OCI har mycket mer stabilt nätverk och internetanslutning.

WSL är svårare att SSHa till än OCI

---

## 5. Del B: Paketets väg

- **Lokalt interface och lokal IP-adress:**
Får fram genom ifconfig, står också som källaddress i source 

Valde any när jag genererade filen men wireshark säger unknown interface inne på statistics över .pcap filen. Tror det är för jag valde any och any inte fanns med på samma sätt som eth0 och LO fanns med.
Det är samma ip address på source och destination när jag filterar DNS
Det innebär att den skickar DNS förfrågan till sig själv.

Under internet protocol version 4 hittar jag src, source ipv4 som går till samma ipv4 address.

172.x.x.x är en privat ip-address som ligger bakom en NAT som Hyper-v sköter.

Datagram protocol visar src port och dst port

Hittar under answears Example.com address:
en annan address båda på 3 minuter och 41 sekunder, står ingen port vad jag kan se.
Sökte jag upp en av ipsen tog den mig till en hemsida med en error.code


- **DNS-uppslag:**

Skickar från samma ipv4 addresser som skrivit i förra.

Standard query "xxxxxx" AAAA example.com
Detta är en fråga, eftersom det inte står response, AAAA innebär ipv6 förfrågan. 

Standard query responce "xxxxxx" A example.com A ipv4 A ipv4 (2 olika) OPT
Detta är svaret, DNS har svarat tillbaka, Transaction ID nummer som matchar frågan med rätt svar. A example.com svaret på frågan en ipv4 address till example.com. 
Finns flera ipv4 och ipv6 addresser till example.com eftersom dem har flera serverar att peka mot.
OPT förstår jag inte riktigt, står att det är en EDNS0 pseudo-record när jag söker på det.
Den visar också nummer på packetet i ordningen, vilken tid, att det är protocol DNS, hur många bytes.

Eftersom det är både A och AAAA, example.com har också flera serverar så skickas DNS förfrågan parralellt med varandra för att se vilken server som ger snabbast svar. DNS svarade med en IPV6 address.

Sammanfattning: Query-packetet till DNS-servern med frågan, example.com A? svaret listar dem piublika ip-addresserna som example.com pekar mot.
Domannamnet måste bli en ip-address innan den kan öppna TCP/UDP anslntning. 


- **Default route och gateway:**
Jag kollade på dns filen mot example.com, gick in i filen, kollade internet protocol version 4. Där står source address och destination address för dns. Addressen är en ipv4 som skickar till en annan ivp4. Det innebär att mitt WSL har en egen "DNS-server" i min miljö, dns requesten har därför inte lämnat min dator.

DNS frågan ligger utanför mitt subnät, därför måste packetet skickas mot default gateway.

WSL2 använder Hyper-v använder virituella routers/gateways 172.x.x.x vidarebefodrar mot windows nätverk och vidare ut mot internet


- **Privat respektive publik adress:**
Min källaddress är en privat IP i WSL. Destinations addressen då example.com är en public adress. 
NAT krävs eftersom min privata ip inte är routebar över internet.

- **NAT/PAT som princip:**

Inte observerbart i min miljö. Eftersom min miljö körs i WSL2 som har en privat ip. När trafiken lämnar min lokala miljö översätter Hyper-v källaddressen till en publik ip. Genom PAT som håller reda på vilka portar som hör till vilken session kan flera interna klinter dela en public ip.


- **Brandväggens möjliga beslutspunkt:**

Jag vet att WSL använder Windows Defender Firewall. Den ligger mellan privat nät och internet. Placeras ofta på protokoll som UDP/TCP eller en port som port 23(telnet)
Kunde inte riktigt hitta detta i wireshark, det var svårt.
Den vaktar vägen in och ut ur min miljö. Blockerar alla portar som jag inte behöver ha öppna.

- **Transportprotokoll och port:**
UDP, port 53 (DNS förfrågan) som skickades till dst port: 50165
Under queries hittar jag example.com

UDP protocol

- **Applikationsprotokoll:**

HTTP eller HTTPS i detta fallet. 80 för http och 443 för https.
Kunde inte hitta detta i wireshark. 
Har svar i http från port 80 men den var inte under DNS eller example.com

---

## 6. Del C: Protokollinventering

| Protokoll | Minsta evidens | Analysfråga — svar |
|---|---|---|

| DNS |5st paket som är query, fråga. 5st som är response. Flags response = 1, src=53, dst=37104 udp |Vilken ip-address kom från example.com  | Får 2st, testade båda i webläsaren och kommer till error code:1003. Jag tog dem från Answers längs ner, där står addr ipv4 till example.com

| ICMP |8st totalt, 4st ping request, 4st ping reply. request och reply är precis efter varandra i frame nummer tex 11, 12. Pingar 8.8.8.8 från min ipv4 address. 8.8.8.8 är DNS.google | Pingen fungerar eftersom jag från svar från 8.8.8.8 men det betyder inte att jag har tillgång till webservern bara för jag fick svar.

| TCP |42st, protocol, tcp, http, tlsv1.3, står med. filtrerade och hittade 2st packet med 3-way handshake. SYN, SYN-ACK, ACK på port 80 |genomfördes handskaken korrekt | Ja

| HTTP |2st en ipv4 som pingar en annan ipv4, sen samma men med motsatta platser, http host: example.com\r\n http response, complete/Accept |Vilken statuskod står för http, | Status code: 200 som betyder ok.

| TLS/HTTPS |fick 13 träffar för icmp. Går från 2 olika ip addresser men dem bytar ofta plats. client hello, Http trafik mot (SNI=example.com) server hello. TLSv1.3. application data protocol: hypertext transer protocol http. 
Tls handshake Client hello, handshakeprotocol, handshake type.
Tls handshake Server Hello
Fick jag svar från example.com
Ja

---

## 7. Del D: Fördjupad analys av två flöden

### Flöde 1 (minst ett flöde måste vara TCP-baserat)

TCP
- **Paketnummer / flödeshänvisning:**
packet no.31 - no.42. Fliterade från a <-> b
- **Källa, destination, port, protokoll:**
MIN WSL2 IP-address (172.20.xx.xx), till cloudflare server på (104.20.xx.xxx) port 80, TCP
- **Händelseordning:**
(SYN -> SYN,ACK -> ACK (Handshake)) 
NO. 31,32,33

HTTP get, ACK, PSH (HTTP förfrågan) 
NO. 34,35,36
HTTP ok
NO. 37

ACK, bekräftar sista packetet
ACK, samma bekräftelse igen
FIN, ACK, FIN, ACK, också någon typ av handshake men osäker.
ACK, bekräftar datan, conversation complete

- **Förväntat beteende:**
TCP handshake, 
FIN,ACK i båda riktningar, 
Jag skulle säga förväntat beteende

- **Faktisk observation:**
3-way handshake, 3st packet
http 34,35,36 GET/ACK/PSH + OK 37 = 4 packet
2st ACK-bekräftelser = 2 packet
FIN,ACK = 2 packet
sista ACK = 1 packet

Totalt 12 packet. 

- **Eventuell avvikelse (timeout/reset/retransmission):**
Kan inte se något konstigt mellan packetens nummer och tiden
Kan inte manuellt se något konstigt i flödet
Filterade tcp.analysis.flags, hittade inget där.

- **Alternativa förklaringar:**
Hade något varit fel hade det kanske varit fel inställningar i min WSL2 eller problem med NAT

- **Vad som skulle behövas för en säkrare slutsats:**
Mer tid, läsa igenom trafikgeneratorn som jag inte gjort eftersom jag ville se vad jag kunde hitta utan att ha den informationen.
fler körningar, olika flöden.

### Flöde 2
- **Paketnummer / flödeshänvisning:**
25-30, 6st packet + 43-46, 4st packet
- **Källa, destination, port, protokoll:**
xxx.255.255.xxx till xxx.255.255.xxx exakt samma på source och destination. Hög source port mot port 53. UDP
- **Händelseordning:**
Query, Klienten frågar vad ipv4 addressen är till domänen example.com
Response, är svaret från servern som get ipv4 addressen till example.com
Den svarar med både A ipv4, och AAAA ipv6.
- **Förväntat beteende:**
Klinten skickar fråga, får svar tillbaka
Där finns ingen ACK, eftersom det är UDP finns ingen handshake att leta efter.
- **Faktisk observation:**
Query, transaktion-id matchar med response
Korta tider mellan Query och response
A = ipv4
AAAA = ipv6
- **Eventuell avvikelse (timeout/reset/retransmission):**
Eftersom det är UDP finns risk att packet skickas men kasnke inte kommer fram eller skickas flera gånger.
- **Alternativa förklaringar:**
- **Vad som skulle behövas för en säkrare slutsats:**
Testa DNS mot fler tjänster än example.com
Testa DNS i en annan miljö än WSL2
---

## 8. Del E: Krypterat och okrypterat

| Aspekt | HTTP | TLS/HTTPS |
|---|---|---|
| Synlig metadata
    HTTP: Follow --> http-stream Host: example.com, date, content-type, connection, server: cloudflare, last modified, ip, port
    TLS/HTTPS: IP, port, TLS handshake, follow tls steam --> Tom
| Läsbar applikationsdata
    HTTP: request, response, inloggningsuppgifter om dem skickas okrypterat, JSON, html.
    TLS/HTTPS: Går inte att läsa applikationsdata eftersom det är krypterat, endast om man har sessionsnyckel.
| Felsökningsvärde 
    HTTP: Eftersom man kan se allt så kan man felsöka fritt, statuskoder, request och responses osv.
    TLS/HTTPS: Här kan man bara felsöka tls handshaken om den lyckades, och flödesmönster, source, destination osv. Eftersom allt annat är krypterat.
| Konfidentialitetsrisk
    HTTP: Risken jämfört med https är extremt hög eftersom om någon lyssnar på sidan kan dem direkt se, tokens, keys, lösenord eftersom det inte har någon kryptering.
    TLS/HTTPS: Det är väldigt lite information som kan ses jämfört med http, här kan man se soruce, destination, protocol, tls handshake(SNI) och port.
---

## 9. Del F: Brandvägg och hardening

- **Observerat flöde och vilken brandväggsregel (in/ut) som principiellt skulle beröra det:**
TLS/HTTPS mot example.com, "Tillåt utgående TCP till port 443".

- **Skillnad mellan en tjänst som lyssnar lokalt och trafik som tillåts passera en brandvägg:**
En tjänst som lyssnar lokalt är bara en process som är redo att ta emot anslutningar. 
Brandbäggen avgör om trafik tillåts passera nätverksgränsen till/från en port.
Därför kan en tjänst lyssna men ändå vara blockerad av en brandvägg. En brandvägg kan också släppa igenom trafik till en port där ingen tjänst lyssnar.

- **Resonemang om default deny och minsta nödvändiga öppning:**
Man vill ha minimal attackyta, mindre vägar in, mindre targets, lättare att skydda/stänga ner/felsöka. 
Om man vet att man kan bli attackerad varför lämna allt öppet.

Ett sätt att få liten attackyta är att blockera portar, stänga av portar som inte används, blockera det som inte behövs.

- **Koppling till förra veckans hardening — är de observerade tjänsterna/flödena rimliga för miljön?**
Ja dem är rimliga för miljön eftersom det är ett test i en sluten miljö. Jag tror testerna hade sätt väldigt annorlunda ut om jag hade prövat utanför min testmiljö.

Eftersom det är WSL2 ska jag ha möjlighet till localhost forwarding för att ansluta mot portar.
WSL2 ska också blockera access utifrån om jag inte själv gör andra inställningar.
---

## 10. Del G: CIA och evidens

| Område | Svar |
|---|---|
| Konfidentialitet — vilken information i pcapen/rapporten behöver skyddas? Vad visar jämförelsen HTTP/TLS? 

Jag sanerar allt jag är osäker på, jag har läst att WSL2 addressen ska vara säker eftersom den är privat men jag är inte 100% säker och därför sanerar jag den, portar jag är osäker på. Alla ipv4 och ipv6 addresser jag är osäker på även fast jag vet tex 172.xx.xx.xx är min linux-vm-IP.
    
Wireshark, visar ip, portar. Vissa format som TLS är säkare utan sanering än en HTTP. Follow HTTP stream ger mycket information jämfört med innte på tls där det inte står något.

HTTP exponerar viktiga uppgifter och information.


| Integritet — hur visar du att analysen hör till rätt pcap? (filnamn, paketnummer, ev. hash, Git-historik) 

|Jag hänsvisar bara till materialet i Pcap filen, som packetnummer, delar av ipv4 addresser. Jag har endast genererat 1 pcap fil med 250 packet som jag behöll, jag tog bort resterande.
├── trafikmix.pcap - Denna
└── trafikmix.sh

En hash är som ett fingravtryck på en fil, har inte använt detta.

Jag kan även kolla historik för skapandet av filen
Historik i vscode om packetnummer, historik i git + commits.

| Tillgänglighet — vilka observationer visar att namnuppslag, route och transport fungerar/inte fungerar? 
|Alla protocol som skulle finnas med i analysen är med, jag använde trafikgeneratorn som hjälp. 
|DNS lyckades, 3-way-handshake.
|Confirmations, svar på ping, response att den fungerar

| Evidenskvalitet — vilka begränsningar finns i fångsten? Vad kan ha missats (interface, timing, kryptering, miljö)?

    interface
Jag har gjort capture på any så det är varje interface på WSL2 men det är också bara 2.
Jag ser bara trafik som rör sig mellan WSL2 inte hela nätverksvägen.

    timing
Osäker beroende på om där finns tex paus i trafikgenerator skriptet.

    Kyptering
Eftersom HTTPS har kyptering kan jag inte verifera innehållet. Jag kunde se handshake och source, destination.

    Miljö
WSL2, använder NAT, kan dölja eller hantera packet lite annorlunda mot en fysisk maskin.
---

## 11. Del H: Slutsats och rekommendation

*(Sammanhängande text som besvarar:)*

- Vad hände i den analyserade trafiken?
- Vilka observationer är starkast underbyggda?
- Vilka osäkerheter återstår?
- Vilken säkerhets- eller driftåtgärd rekommenderar du (utan att överdriva vad pcapen visar)?
- Vilken ytterligare evidens skulle du samla in i nästa steg?


Kontroller av olika protocol som DNS, HTTP, TLS/HTTPS, ICMP osv. Där rörde sig packet med information mellan olika ip-addresser på nätverket i min WSL2-miljö.

Jag såg en tcp-hadshake, ping och answear, DNS request och answear. Vad som syns i dem olika packeten, Vad olika typer av info i dem som flags, query, response och vad det innebär.

Jag är osäker på exakt vilka ip addresser som kan vara riskabla att skicka i github och inte, därför har jag valt att inte skicka innan jag är helt säker.

Inte använda http eftersom man ser allt i klardata, Använd https istället. Brandväggar och liten attackyta.

Analysera fler andra interface, mer isolerat och mer öppet. 
---

## 12. AI-användning

- **Verktyg:**
Chatgpt
- **Syfte:**
Fråga om begrepp jag inte känner till, förklara vad saker i wireshark betyder utan att ge den någon access eller inblick i min pcapfil.
- **Förslag som användes/avvisades:**
Förklara SYN=
Förklara ACK=
Förklara FIN=
Förklara PSH=

Säg bra verktyg i wireshark, hur jag kommer åt dem och vad dem används till?
Tex 
follow
Statistics
Conversations

- **Hur analysen kontrollerades mot pcap-filen:**
Jag har själv verifierat paketnummer, filterresultat osv i wireshark från min egen pcapfil utan att dela någon data med AI från wireshark eller pcapfilen.

- **Slutsatser jag formulerade själv:**
Jag kontrollerade att DNS, Ping, HTTPS, http fungerade
jag kontrollerade och gjorde en analys av data som kan exponeras genom att bara använda http. Vad som är skyddat när man anänvder https.


---
## 13. Definition of Done

- [✔] Miljö, spår och metod är tydligt beskrivna
- [✔] Fångsten är begränsad, tillåten och säker, eller reservspåret är motiverat
- [✔] Paketets väg är beskriven med observation och förklaring åtskilda
- [✔] DNS, ICMP, TCP, HTTP och TLS/HTTPS är analyserade eller saknad trafik är korrekt redovisad
- [✔] Två flöden har analyserats på djupet
- [✔] HTTP och TLS/HTTPS har jämförts
- [✔] Brandvägg och hardening har kopplats till faktisk trafik
- [✔] CIA-analysen bygger på konkreta observationer
- [✔] Begränsningar och osäkerheter är synliga
- [✔] Rapport och skärmbilder är sanerade
- [✔] Rå pcap finns inte i GitHub utan uttryckligt tillstånd
- [✔] AI-användning är redovisad
- [✔] Canvas innehåller en fungerande direktlänk till rapporten