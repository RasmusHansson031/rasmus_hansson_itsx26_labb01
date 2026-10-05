# Inlämningsuppgift: Security Automation Report
Kursvecka 5, vecka 39 | Individuell uppgift | Cyber Security Automation with Python

Jag kör i miljön VSCODE, WSL men behövs inte

# observation / Rådata
# Dataset_Basic

Jag har analyserat båda filerna både dataset_basic och dataset_advanced eftersom jag tydligt kunde se nu i mina 3 tester att mitt script är
repruducerbart eftersom det fungerade för dataset_basic och dataset_advanced men inte för auth_log

Dataset_basic. Analyserade filer, auth.log, access.log firewall.log och suspicious_ips.txt
Tar input from "data" och get output i "output/security_report.txt"
IOC match 3
Failed logins 4
bad lines skipped 1 eftersom där finns en malformed line i scriptet
3 ipv4 addresser i suspicious_ips som matchar med IOC match

198.51.100.44: failed_logins=1, access.log=1, firewall.log=0
    Finns i failed_logins och access.log

203.0.113.15: failed_logins=3, access.log=2, firewall.log=1
    Finns i alla 3 loggar

203.0.113.99: failed_logins=0, access.log=0, firewall.log=1
    Finns bara i firewall.log

Eftersom 203.0.113.15 finns i alla loggarna och flest försök, totalt 6. Denna är den mest troliga IOC matchen av dessa ip-addresserna men fortfarande inga bevis, kan också vara någon som glömt sitt lösenord.

# Dataset_advanced 

Analyserade samma filer
Hittade: 11 failed logins
IOC match: 3
Bad lines skipped: 1 också pga malformed line

Här matchar också ipv4 addresserna med suspicious_ips eftersom där egentligen finns 3 för en finns som dubblett.

198.51.100.44: failed_logins=0, access.log=2, firewall.log=0
    2 attemts i access.log

203.0.113.15: failed_logins=10, access.log=2, firewall.log=2
    10 försök i failed_logins, 2 i access och 2 i firewall sammalagt 14 försök

203.0.113.99: failed_logins=1, access.log=1, firewall.log=1
    3 försök men i alla 3 loggarna

Hypotes, 203.0.113.15 antigen är en admin_user som glömt sitt lösenord eller någon som försöker en bruteforce attack på ett adminkonto



Rådata är därför dataset_basic (data) den som jag huvudsakligen testat på eftersom jag tyckte detta var avancerat.
Jag har bara bytat till dataset_advanced för sista testet och för att pröva om sciptet fugnerade för båda


# slutsats 
# basic

Addressen 203.0.113.15 har flest spår och förekommer i flest källor. Att addressen har flest spår innebär inte det att det är ett intrång.
Men det stöder att man borde utreda ip_addressen särskilt om det fortsätter. 
Om man manuelt borde granska någon av dem 3 ip_addresserna i basic så tycker jag 203.0.113.15, Men fortfarande det är inte bevis för ingrångs försök.
Dem andra borde kanske ändå uttredas men dem har inte samma bevisning mot sig som 203.0.113.15

203.0.113.99 syns bara i brandväggen. Det kan betyda att trafiken blockerades innan det nådde tjänserna som då betyder fungerande skydd.
Jag tror det eftersom det är just på port 22 som har blivit nekad, det är SSH, kan också vara fel lösenord eller felnyckel men detta är mer värt att undersöka än en bruteforce attack med 3 försök.

# Advanced
Addressen 203.0.113.15, samma här flest login. Det ger en anledning att utreda men samma också det bevisar inte något.
Lite fundersam om Malformed line kan användas som ett SQL försök på login, som gör att det inte syns ett lyckas försök i access.log



# Osäkerhet
Bara flest försök är inte en bra metod att hitta IOC. Mitt script fungerar jättebra till att hitta bruteforce attacker men det är inte lika bra på att hitta mer avancerade attacker som password spraying, phishing och kanske sQl försök.
Programmet har inte med tidstämplar vilket jag ser som en väldigt stor osäkerhet för just Integrity som absolut borde fixas till nästa version. (Detta hade också stärkt hur aktuell IOC listan är)
Det visar inte portar tydligt som också kunde stärka oberservationen. Tex att lägga till vissa portar som den varnar för.
203.0.113.99 syns bara i brandväggen. Det kan betyda att trafiken blockerades innan det nådde tjänserna som då betyder fungerande skydd.




# Falska positiv
Felskrivna lösenord
tex, glömt, caps lock, osv.

IOC träff innebär inte att det är ett intrång. Det innebär att man träffat någon som kanske kan vara en IOC-träff, det kan vara en vpn eller legitim användare som försöker komma åt systmet men råkat hamna på listnan.

3 försök som i data_easy är för lite för att kallas en bruteforce attack. Samma med advanced, den har ändå 10 försök men det är också lite för en bruteforce attack. Beroende på hur många försök som man kan göra innan man blockeras.

203.0.113.99 syns bara i brandväggen. Det kan betyda att trafiken blockerades innan det nådde tjänserna som då betyder fungerande skydd.


# Säkerhetsbetydelse
Resultatet motiverar en granskning av då ip addressen 203.0.113.15. Granskningen innebär då vilka konton, vilka ip addresser, vilken access, vad som står i dem olika loggarna, vilken trafik har blivit blockad och inte. Resultatet visar inte att en IOC match automatiskt är ett hot.
Kan analysen senare då bevisa misstanken. Tex då om det var bruteforce eller SSH.
Programmet ändrar ingen information i data
Åtgärden ska vara proportionerlig mot evidensen. Bara för man har en misstanke om Bruteforce på 3 eller 10 försök så stärker inte endast det att man gör stora åtgärder men borde absolut undersökas.


# testing

ITSX26, Security Report
Source files: auth.log, access.log, suspicious_ips.txt
Failed logins: 4
IOC match: 3
Bad lines skipped: 1
 198.51.100.44: failed_logins=1, access.log=1, firewall.log=0
 203.0.113.15: failed_logins=3, access.log=2, firewall.log=1
 203.0.113.99: failed_logins=0, access.log=0, firewall.log=1

3 Ip addresser hittades

Har mer i "Evidence / test1, ger positivt utfall
                      test2, ger noll träffar och har format fel
                      test3, Visar att sciptet fungerar till samma stuktur


Test1: Där finns det med att jag innan hade text vilket förhindrade filen från att vara reproducerbar vilken jag fixade.
Test2: Testar jag så att auth.log inte fungerar eftersom det är endast en .log fil och inte enligt hela formatet, den fungerade inte som väntat.
Test3: Testar jag så att Dataset_Advanced fungerar eftersom det stärker att scriptet är reproducerbart. 



# Ai-användning      

Chatgpt

Förklara saker i syntaxen som jag inte förstod tex: 
(__file__) varför fungerar (__file__) men inte (_file_)
Förklara fel när jag inte har hittat lösningen med tex indragningar, den förklarar var och varför det inte fungerar eftersom filen tex inte var inne i rätt kodblock osv.

Testade och verifierade vissa förslag från stackoverflow i AI genom att fråga exakt vad koden gör för något och hur den fungerar.



