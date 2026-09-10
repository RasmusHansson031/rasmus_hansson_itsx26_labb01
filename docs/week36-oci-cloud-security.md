# Del 1 – Logga in i Oracle Cloud (Gäller endast studenter med OCI access!)
Har testat med WSL först eftersom jag inte haft tillgång till cloud. Nu har jag tillgång till cloud så har lite olika svar beroende på när. Men ska försöka göra så mycket genom cloud SSH som det går nu.

Användarnamn = rasmushansson
Region = Sweden Central (Stockholm)

# Del 2 – Skapa en Linux-VM (Gäller alla!)

Har gjort en instance, har gjort en vcn, har gjort en log group, och en backup
Nu döpt om instance till itsx26_rasmus_vm
Running ✓

# Del 3 – Logga in med SSH (Gäller de med OCI access, alla dokumenterar sin förståelse av hur det fungerar)

Har loggat in med SSH, behövde ändra anändarättigheter vilket var lite krångligt nu innan man kan det. Men efter det gick det att SSH -i ssh-key-2026-09-09.key -p 80 ubuntu@129.151.223.144


Har gjort denna delen på WSL också.
whoami = ubuntu
hostname = instance-20260909-1239 --Osäker om denna borde ändras till itsx26_rasmus_vm eller forfrande ska ha namnet instance-20260909-1239 eftersom jag bytade. Kanske kräver omstart av cloudet för omstart av SSH anslutningen fungerade inte.
pwd = /home/ubuntu
uname -a = Linux instance-20260909-1239 7.0.0-1009-oracle #9-Ubuntu SMP PREEMPT Thu Jul 23 02:43:14 UTC 2026 x86_64 GNU/
    Visar att det är linux på min instance att det är oracle, ubuntu, gnu, dag, månad, tid, år.
uptime =  14:05:23 up 1 day,  3:14,  1 user,  load average: 0.08, 0.11, 0.09

Jag är inloggad som ubuntu på google cloud server, servern heter instance just nu men kanske ändras till itsx26_rasmus_vm, ubuntu, 1 dag, 3 timmar och 14 minuter

# Del 4 – Utforska Linux (Gäller alla!)

pwd = /home/ubuntu 
1. Visar katalogen jag står i 
2. Jag använder /home/ubuntu
3. Handlar om Confidentiality = Information om systemets struktur och användarens arbetsmiljö

ls -la = total 36
drwxr-x--- 4 ubuntu ubuntu 4096 Sep 10 13:29 .
drwxr-xr-x 4 root   root   4096 Sep  9 10:52 ..
-rw------- 1 ubuntu ubuntu  106 Sep 10 13:59 .bash_history
-rw-r--r-- 1 ubuntu ubuntu  220 Feb 13  2026 .bash_logout
-rw-r--r-- 1 ubuntu ubuntu 3771 Feb 13  2026 .bashrc
drwx------ 2 ubuntu ubuntu 4096 Sep 10 13:25 .cache
-rw------- 1 ubuntu ubuntu   20 Sep 10 13:28 .lesshst
-rw-r--r-- 1 ubuntu ubuntu  807 Feb 13  2026 .profile
drwx------ 2 ubuntu ubuntu 4096 Sep  9 10:52 .ssh
1. Listar filer och kataloger, l = detaljer, -a = dolda filer tex . i början av en fil. 
2. Visar filnamn, rättigheter, datum, tid, år, ägare, grupp
3. Confidentiality, integrity = Ger insyn i kataloger som kan avslöja rättigheter, filändringar och när dem gjordes.

whoami
1. ubuntu eftersom jag SSHade som ubuntu@ip-adress
2. när jag kör kommandot står det ubuntu vilket innebär att jag är nu användaren ubuntu.
3. confidentiality = avslöjar vilket konto du är på, väldigt viktigt för rättigheter, vilka som har tillgång till kontot och delade filer osv. Så det handlar också om integrity.

Date = Thu Sep 10 14:42:19 UTC 2026
1. Visar det datum och tid som är just nu
2. dag, månad, dag, tid, Tidstandard, år
3. integrity = Korrekt tid för systemet är extremt viktigt för ett stort företag för att kunna hantera loggar, tidstämplar, ändringar i filer, osv. Systemtid kan också betyda mycket för avalability eftersom det bara är väldigt störigt att ha fel tid för systemet och det kan påverka många funktioner. 

Uptime =  14:47:50 up 1 day,  3:56,  1 user,  load average: 0.10, 0.11, 0.09
1. Visar hur länge systemet varit igång och belastning
2. Hur länge det varit aktivt alltså 1 dag, 3 timmar och 56 minuter.
3. Avaliablity = Ger information om hur länge systemet varit i drift och belastning.

id = visar användarens uid och gid

Groups = ubuntu adm cdrom sudo dip lxd
1. Visar vilka grupper som användaren tillhör
2. ubuntu adm cdrom sudo dip lxd. användaren ubuntu är med i grupperna adm, cdrom, sudo, dip och lxd.
3. Confidentiality + integrity = Visar behörigheter som sudo som kan vara viktigt att begränsa, visar också andra grupper och behörigheter som har med integritet att göra.

PS aux | head = Visar aktuella processer.


# Del 5 – Hardening (säkerhetskontroll) (Gäller alla!)

Hardening 

## 1. Kontroll identitet och behörigheter

whoami = ubuntu
id = uid=1001(ubuntu) gid=1001(ubuntu) groups=1001(ubuntu),4(adm),24(cdrom),27(sudo),30(dip),102(lxd)
groups = ubuntu adm cdrom sudo dip lxd

Jag är användaren ubuntu.
Jag tillhör grupperna ubuntu, adm, cdrom, sudo, dip, lxd.

ubuntu = jag/min grupp
adm = systemloggar
sudo = superuser do, Adminrättigheter
cdrom = åkomst till cd
dip = Behörighet som är kopplat till vissa nätverk, används inte så mycket längre

    Dessa står med i WSL men inte i OCI eftersom det är grupper som inte finns i OCI miljön.
        plugdev = Åtkomst till vissa inkoplade enheter som usb, extern hårddisk 
        users = Användargrupp

Jag är användaren Ubuntu, Jag tillhör grupperna ovan alltså ubuntu, adm, sudo, cdrom, dip,

Säkerhetsrisk: Admininstativa rättigheter som Sudo måste användas väldigt försikigt eftersom ett felaktigt kommando kan göra väldigt stor skada eftersom Sudo ger administrativa rättigheter över systemfiler, det kan också användas för att köra skadliga program och kod om man använder det fel.

CIA = 
Konfidentialitet = Admin rättigheter kan ge åtkomst till viktiga filer, kan innebära stor skada för företaget och användaren om den oavsiktligt råkar använda fel kommando
Integritet = En med admin rättigheter kan redigera filer och göra ändringar i kod och dokument eller radera dem helt, Om personen inte borde ha dessa rättigheter så bryter det mot integritet
Tillgänglighet = Gör man ändringar fel med sudo och för mycket rättigheter kanske man gör en konstig ändring som sedan gör att systemet inte kan användas ens av behöriga. Lång downtime är väldigt dåligt för Avalability.

Verifiering = har ubuntu admin rättigheter? groups säger att ubuntu vilket är jag är med i gruppen sudo vilket innebär att jag kan använda administativa rättigheter
Sudo whoami = root = jag har sudo rättigheter och har verifierat.



# 2  filrättigheter

touch test1.txt

ls test1.txt = -rw-rw-r-- 1 ubuntu ubuntu 0 Sep 10 19:54 test1.txt

chmod 600 test1.txt
    ls -l test1.txt

verifiering:
-rw------- 1 ubuntu ubuntu 0 Sep 10 19:54 test1.txt
Det ändrar 
4 = läsa
2 = skriva
1 = köra 

6 = läs och skriv för användare 
    6 = ägaren
    0 = gruppen
    0 = övriga


Det innebär att efter jag kört chmod 600 test1.txt görs den filen om till en fil bara jag som ägare kan komma åt. Eftersom där står 6 vilket är 4+2 så har jag läs och skriv rättigheter.

Kontroll
ls -l text.txt
-rw------- 1 ubuntu ubuntu 0 Sep 10 19:54 test1.txt

CIA =
C = bara behöriga vilket chmod verkligen gör eftersom det ändrar rättigheter för filer.
I = bara behöriga ska ha möjlighet till att ändra informationen vilket chmod också innefattar med w rättigheter.
A = behöriga ska fortfarande ha tillgång, chmod anpassar till dem som ska ha tillgång om man konfigurerar rätt.

# 3 Systemuppdateringar 

sudo apt update = sökte genom http sidor efter uppdateringar
apt list --upgradable = listar massa uppgraderingar för bland annat python, libflash, libaudit osv. 

uppdateringar är viktiga särskilt dem som patchar kända säkerhetshål, buggar som krachar systemet och förbättar kompatibiliteten.

"" sudo apt update = sudo authenticate password: ####
Eftersom jag gjort detta innan när jag precis laddade ner det så finns bara get: till 9. Det var uppdateringar hämtade från ubuntu.com direkt och där står amd64 = Vilket är min processor
    2 packet kan bli upgraderade 
    Sudo apt --upgradable = 
        python3-software-properties/resolute-updates 0.120.1 all [upgradable from: 0.120]
        software-properties-common/resolute-updates 0.120.1 all [upgradable from: 0.120]
    sudo apt upgrade "" - WSL


Risk: 
Finns risken med att använda sudo fel, risk att använda andra kommand fel när man har tillgång till sudo. Risken att man väljer att inte uppdatera sina system så att sårbarheter utnyttjas. 
    Lösning = Uppdatera program, appar, system och operativsystem regelbundet med backups och rimlig användarbehörighet. 
Verifiering = Köra sudo apt update igen och se om där finns tillgängliga uppdateringar eller andra fel som kan uppstått vid uppdateringarna. Säkerhetsuppdateringar är extra viktiga eftersom det är gammla vägar in i systemet.

Kopplingen till CIA är både integritet och tillgänglighet = genom att filerna uppdateras på ett korrekt sätt, görs regelbundet med backups. Om man inte gör uppdateringar regelbundet kan där finnas risk att obehöriga kan ändra, radera och skada filer och data. Kopplingen till tillgänglighet: Dem nyaste uppdateringarna har nya buggfixar, säkerhetspatches eller bara gör det mer stablit.

# Kontroll 5  Loggar

journalctl -n 20 = loggar massor av connections, packets och meddelanden från min intance, har med tid, namn, ssh session.


ls /var/log = 
README            apt       chrony                 dist-upgrade  journal    lastlog             syslog               wtmp
alternatives.log  auth.log  cloud-init-output.log  dmesg         kern.log   oracle-cloud-agent  sysstat
apport.log        btmp      cloud-init.log         dpkg.log      landscape  private             unattended-upgrades

Loggfiler på en dator är som bevisen till en brottsutdredning, med loggar kan du hitta incidenter på vad personen kan ha gjort på din dator, om någon aktivt attackerar via SSH eller har kört sudo kommando. 

Dem olika färgerna är för att lättare särskilja dem

Blå - katalog/mapp
grön - skript eller körbarfil
röd - arkivfil att den använder .zip eller .gz
Cyan - Symbolisk länk

Loggar handlar mycket om CIA
C = Man kan se om obehöriga har tillgång eller blivit fångade på något sätt i loggarna
I = Man kan se så inga obehöriga har redigerat filer.
A = Man kan logga så att användare inte råkat göra något fel dem kanske inte ens vet om. Mindre downtime om man hittar saker snabbare.


# Kontroll 6 SSH

Fungerade först inte. Eftersom jag inte angav rätt plats för filen, sedan var det om rättigheter till SSH filen.

ssh -i ssh-key-2026-09-09.key ubuntu@129.151.223.144 = Permission denied
    Jag använde dir för att hitta filen, hittade inte den så jag letade på fel plats.
        Gick till där nyckelen var och fixade det sen så att jag angav rätt plats.

Efter jag hittade filen behövde jag använda 
   icacls C:\Skola\ssh-key-2026-09-09.key /inheritance:r 
   icacls C:\Skola\ssh-key-2026-09-09.key /grant:r %username%:R
    icacls C:\Skola\ssh-key-2026-09-09.key /remove:g "BUILTIN\Användare"
    icacls C:\Skola\ssh-key-2026-09-09.key /remove:g "NT instans\Autentiserade användare"
Som jag förstår det används icacls för att redigera rättigheter, platsen på nyckelen som jag hittat, sedan att jag användare: "r" ska ha access.

DESKTOP-B7JU7O7\Razha:(R)
BUILTIN\Administratörer:(F)
NT instans\SYSTEM:(F)

Efter detta fungerade det med: ssh -i ssh-key-2026-09-09.key ubuntu@129.151.223.144

SSH = Secure Shell
Används för säker anslutning mot tex molnserverar, remote access mot en dator. SSH är en branschstandard och flexibelt.
Man kan inte ansluta till en remote computer hur som helst för då hade många system varit utsatta. Därför används bland annat pga kryptering och nycklar för åtkomst,

Risk:
Viktigt är att ha koll på var man har nyckelen och att den är säker på mer än en plats. 
Brandvägg som blivit fel och kastar ut mig. 
    Man kan ansluta via den webbaserade konsolen inne på cloudet för att fixa problemet om man blivit utelåst. Där kan man också fixa en ny ssh.key om det är problemet
SSH kan också vara en väg in i ett nätverk om man inte är varsam med sin nyckel.

Kan också vara problem med drift. 
Finns recovery-läge
    Ska kolla mer på denna utifall man någongång behöver det
Gör snapshot ifall det blir problem med lösenord eller configuering av tex brandvägg

Skapa fler admin användare = så inte allt hänger på en
Backupnyckel.

Verifiering = jag kommer in när jag testar igen. Fler gånger bättre verifiering.

CIA = 
C = SSH-nyckel istället för bara lösenord, begränsa vilka som kan nå porten. Endast rätt personer ska ha åtkomst. Skydda lösenord, epost, användarnamn och nycklar. 2FA verifiering
I = Host key verifikation som man kan jämföra så man inte blir utsatt för en man-in-the-middle attack. SSH har många inbyggda skydd för just saker som rör integrity som varningar vid packet modifikation. OCI loggar, så att ingen annan har loggat in på ens cloud.
A = Tillgång till SSH nycklar på ett kypterat och säkert sätt för dem som ska ha dom. Backup, extra nycklar och redundans.

# Del 6 Recovery

1.  Jag upptäcker säkert problemet genom att jag själv inte kan logga in, kanske först testar SSH, men det fungerar inte, testar en annan nyckel fungerar inte, då kanske någon tagit sig in i mitt cloud account. Kan kanske också uppteckas genom någon logg eller varning från oracle.
2.  Jag kontrollerar vad jag har åtkomst till och inte, är min epost säker, borde jag ändra något lösenord som är samma som det som blev hackat. 
3.  Vad personen kommit åt, vad personen tagit av värde, vad personen kan ha ändrat, är det kvar något i systemet. Loggar hjälper med detta beroende på var och vilket problem.
4.  I just mitt fall hade jag frågat skolan och utbildaren om hjälp om något sådant hade hänt, eventuellt någon support som jobbar på oracle. Beror mycket på var problemet ligger.
5.  Backup, ändra lösenord, ta tillbaka miljön till innan intrånget hände, om det inte är för långt bak och sakar för mycket. 


# Del 7 Backup

Om min vm försvinner har jag gjort en backup, hade det också försvunnit så vet jag hur jag återskapar miljön så som den är nu. Längre fram beroende på vad vi sparar i cloud kan det behövas mer men just nu förlorar jag ingenting mer än tid och inställningar. Men backup är gjort så jag inte förlorar tid eller vilka inställningar jag gjort. 

Github finns allt som finns i mitt vscode, jag har inte kopplat min cloud miljö mot vscode så inget sparas genom github.
Github är min backup för kod, jag updaterar localt.

Jag kan återskapa mitt cloud, förlorar jag min kod just just nu localt så förlorar jag några timmars arbete annars kan allt annat enkelt återskapas.


# Del 8 Cleanup

Har Vm-instans
# osäker på om det är denna.
    Har kollat diskar på blockvolume inne på oracle cloud
Har en backup
publika ip adresser
github repo uppdaterat.

Jag har exakt allt jag behöver, har inget extra som jag inte behöver. kan klart göra fler säkerhetsförbättringar. Jag är osäker på hur mycket resurser ubuntu terminalen kräver idle och om det kan börja kosta pengar. Men just nu använder jag inget krävande så tror inte det tar mycket resurser.



![alt text](image-1.png)

# Week 36 OCI Cloud Security Lab
## 1. Min WSL miljö/OCI miljö.
- Tenancy: rasmushansson
- Compartment: rasmushansson (root)
- Region: Sweden
- Availability Domain: AD-1
- VM-namn: vcn-20260907-0928
- Operativsystem:GNU/Linux
- Shape: VM.Standard.E2.1.Micro
- Inloggningsmetod: WSL - Ubuntu. 26.04
---

## 2. Linux-kommandon - Gjorde detta tidigare än det ovan, detta är gjort i WSL
| Kommando | Vad visar det? | CIA-koppling |
|-----------|-----------|-----------|
| whoami |razha |Vilket användarkonto som används/inloggad i terminalen |Detta kan avgöra saker för Konfidentitalitet eftersom det är ett kommando som behandlar behörigheter för användare.

| hostname |DESKTOP-B7JU7O7 |Visar datorn man är på och vad den heter |också inom konfidentialitet eftersom det också behandlar filrättigheter för användare.

| pwd |/home/razha |print working directory |Den filen som man arbetar i, den skriver ut vilken fil du är i och sökvägen mot den filen. |Kopplat till avaliability, det hjälper användaren hitta dem filerna som behövs och att se till att man arbetar i rätt fil.

| uname -a |Linux DESKTOP-B7JU7O7 6.18.33.2-microsoft-standard-WSL2 #1 SMP PREEMPT_DYNAMIC Thu Jun 18 21:54:43 UTC 2026 x86_64 GNU/Linux |Visar Linux, min dator, Genom WSL2, #1 versionsnummer, SMP = Systemic multiprocessing, preemption, datum tid, 64bitar x86, GNU-linux kärna. Integrity eftersom, det kontrollerar processer, versioner och om det är uppdaterat som är viktigt så man inte kör manipulerade filer eller osäkra versioner.

| uptime |10:12:44 up 56 min,  1 user,  load average: 0.00, 0.00, 0.00 |Vad klockan är, hur många användare, hur mycket av CPU-kärnorna som används  |avaliability Hur hög belastning på systemet och hur många användare som kommer åt det. 

ls -la - listar ut filer och mappar i min katalog
-l = långt/utförligt
-a = visar alla filer även dom som börjar med punkt och är dolda


date - dagens datum, fast jag när jag testade i OCI så ser jag att den är 2 timmar efter.
id = grupper, id, users, osv.
groups = listar dem olika grupperna
ps aux | head = Visar en lista av processer, visar olika användare, visar data för hårdvara

---
## 3. Hardening
| Kontroll | Risk | Vad gjorde jag? | Hur verifierade jag? | CIA |
|-----------|-----------|-----------|-----------|-----------|
| | | | | |

Finns i # Del 5 hardening upp.

---
## 4. Recovery-plan
### Vad kan gå fel?
Fel inställningar, Fel epost, förlorat lösenord eller bortglömd 2FA. Hackat eller kapat konto.
Hårdvara som kan gå sönder, diskar som har sparade nycklar eller tokens som blir förlorade om enheten fysiskt skadas eller blir stulen.

Behöver inte vara något attack överhuvudtaget kan också vara att man stänger ut sig själv från sitt eget system genom fel och problem.

Vad som fungerar på datorn?, vad fungerar inte?, vad brukar fungera men nu inte gör det? 

### Hur upptäcker jag problemet?
Olika beroende på problem
    Lösenord = fel vid inmatning kan vara både att man glömt sitt egen lösenord men också att någon kanske ändrat det. Fel användarnamn/epost. 
    Varning i epost
    Något program eller tjänst som ändrats, andra betalningsuppgifter.
### Vad kontrollerar jag först?
Kolla loggar, var, när, hur, varför.
Finns aktiva sessioner
Säkra epost kontot, kolla så det inte blivit utsatt och ändra lösenord för säkerhetskull
Olika beroende på app och tjänst
Tex github har tydlig struktur med ett återställningsflöde. Kontrollera först Repo-access, collaborators, SSH-nycklar
Finns såklart massor av andra saker att felsöka och alla problem behöver inte bero på en attack.
### Hur återställer jag åtkomst?
Återställningsflöde från tjänsten - Lösenord, epost, telefonnummer, bankkonto, kortnummer kopplat till kontot.
Fel för 2FA = backup koder, recovery koder som man får vid installeringen av 2FA som man sedan använder för att verifiera sig när man kontaktar support.
Aktivera F2A
Byt lösenord.
### När behöver jag hjälp?
Support kan behövas när man blivit utelåst från sin epost, 2FA
Om kontot blivit kapat och man behöver återställa det snabbt (Beroende på vad som finnns på enheten eller användarkontot) 
Om känslig data riskeras, support och relevant myndighet för att släcka branden så snabbt det går.
---
## 5. Backup
### Vad har jag sparat?
Jag har saker sparat lokat som påverkas av min dator, internet, nätverksäkerhet osv. 
Jag sparar också saker automatiskt i vscode som uppdaterar den lokala kopian, den sista viktigaste sparningen gör man efter en kontroll så man inte har lagt in viktig information som personuppgifter, ipadress, api-keys osv. Innan man commit + pushar till github för sista kod backupen.
### Vad finns i GitHub?
### Vad kan återskapas?
### Vad går inte att återskapa?
---
## 6. Cleanup
### VM-instans 
    Har Vm-instans, har testat med ssh, börjar lära mig miljön. har inte fler än jag behöver.
        Kan stoppas när jag inte använder det
### Diskar
    Har inga block volumes jag inte behöver om det är det. Osäker på denna punkten.
### Backuper
    Har en backup
### Publika IP-adresser
    Publika ip-adresser
### GitHub-evidens
    Uppdaterat 
        github repo uppdaterat.

Jag har allt jag behöver, har inget extra som jag inte behöver. kan klart göra fler säkerhetsförbättringar. Jag är osäker på hur mycket resurser ubuntu terminalen kräver idle och om det kan börja kosta pengar. Men just nu använder jag inget krävande så tror inte det tar mycket resurser.

---
## 7. CIA-reflektion
### Konfidentialitet
Viktigt för att skydda vem som kommer åt information, filer, koder, nycklar. Detta skapar downtime som hör ihop med tillgänglighet, det hör också ihop med integritet för dem som får access kan också redigera filer.
### Integritet
Handlar om att skydda den datan, filerna man har på ett säkert, krypterat sätt där man förhindar obehöriga från att läsa, ändra eller köra program och filer som dem inte borde. Endast rätt personer ska ha tillgång till känslig data.
### Tillgänglighet
Viktigt att man inte låter säkerheten helt spåra ur, programmet, tjänsten eller systemet kan inte vara så säkert att det inte längre går att använda. Men fortfarande tillräckligt säkert för att hålla ihop systemet och skydda från hot, downtime, attacker.
---
## 8. Reflektion
### Vad fungerade bra?
Det har varit svårt till jag fick rätt på min OCI miljö. Efter det tycket jag det har gått snabbt.
### Vad var svårt?
Svårast var SSH och oracle configrationen eftersom där är väldigt mycket som jag är helt ny med så fastnade där en del.
### Vad lärde jag mig?
Lärde mycket mycket om bash, cloud, wsl, linux, filsystemen, hur ssh fungerar (ungefär).