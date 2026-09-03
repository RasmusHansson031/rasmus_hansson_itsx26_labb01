![alt text](image-1.png)

# Week 36 OCI Cloud Security Lab
## 1. Min WSL miljö
- Tenancy:
- Compartment: 
- Region: Sweden
- Availability Domain:
- VM-namn: 
- Operativsystem:GNU/Linux
- Shape: 
- Inloggningsmetod: WSL - Ubuntu.
---
## 2. Linux-kommandon
| Kommando | Vad visar det? | CIA-koppling |
|-----------|-----------|-----------|
| whoami |razha |Vilket användarkonto som används/inloggad i terminalen |Detta kan avgöra saker för Konfidentitalitet eftersom det är ett kommando som behandlar behörigheter för användare.

| hostname |DESKTOP-B7JU7O7 |Visar datorn man är på och vad den heter |också inom konfidentialitet eftersom det också behandlar filrättigheter för användare.

| pwd |/home/razha |print working directory |Den filen som man arbetar i, den skriver ut vilken fil du är i och sökvägen mot den filen. |Kopplat till avaliability, det hjälper användaren hitta dem filerna som behövs och att se till att man arbetar i rätt fil.

| uname -a |Linux DESKTOP-B7JU7O7 6.18.33.2-microsoft-standard-WSL2 #1 SMP PREEMPT_DYNAMIC Thu Jun 18 21:54:43 UTC 2026 x86_64 GNU/Linux |Visar Linux, min dator, Genom WSL2, #1 versionsnummer, SMP = Systemic multiprocessing, preemption, datum tid, 64bitar x86, GNU-linux kärna. Integrity eftersom, det kontrollerar processer, versioner och om det är uppdaterat som är viktigt så man inte kör manipulerade filer eller osäkra versioner.

| uptime |10:12:44 up 56 min,  1 user,  load average: 0.00, 0.00, 0.00 |Vad klockan är, hur många användare, hur mycket av CPU-kärnorna som används  |avaliability Hur hög belastning på systemet och hur många användare som kommer åt det. 

ls -la
date
id
groups
ps aux | head

---
## 3. Hardening
| Kontroll | Risk | Vad gjorde jag? | Hur verifierade jag? | CIA |
|-----------|-----------|-----------|-----------|-----------|
| | | | | |

## 1. Kontroll identitet och behörigheter

"~$whoami" = razha
"~$Id" = uid=1000(razha) = **Mitt unique user id är 1000**
    gid=1000(razha)groups=1000(razha) = **Mitt grupp id är 1000**
    4(adm)24(cdrom)/46(plugdev)27(sudo),30(dip),100(users)

"~$groups" = ""razha adm cdrom sudo dip plugdev users""
razha = Min grupp/jag
adm = Kan ge åtkomst till systemloggar
sudo = Sudo betyder Superuser do, För att komma åt saker som kräver Admin behörighet. 
cdrom = åtkomst till CD
dip = Behörighet som är kopplat till vissa nätverk, används inte så mycket längre
plugdev = Åtkomst till vissa inkoplade enheter som usb, extern hårddisk 
users = Användargrupp

Jag är användaren razha, Jag tillhör grupperna ovan alltså razha, adm, sudo, cdrom, dip, plugdev, users
Admininstativa rättigheter som Sudo måste användas väldigt försikigt eftersom ett felaktigt kommando kan göra väldigt stor skada eftersom Sudo ger administrativa rättigheter över systemfiler, det kan också användas för att köra skadliga program och kod om man använder det fel.

CIA = 
Konfidentialitet = Admin rättigheter kan ge åtkomst till viktiga filer, kan innebära stor skada för företaget och användaren om den oavsiktligt råkar använda fel kommando
Integritet = En med admin rättigheter kan redigera filer och göra ändringar i kod och dokument eller radera dem helt, Om personen inte borde ha dessa rättigheter så bryter det mot integritet
Tillgänglighet = Gör man ändringar fel med sudo och för mycket rättigheter kanske man gör en konstig ändring som sedan gör att systemet inte kan användas ens av behöriga.

Verifiering = har rasmus admin rättigheter? groups säger att razha vilket är jag är med i gruppen sudo vilket innebär att jag kan använda administativa rättigheter

# 2 Systemuppdateringar
sudo apt update = sudo authenticate password: ####
Eftersom jag gjort detta innan när jag precis laddade ner det så finns bara get: till 9. Det var uppdateringar hämtade från ubuntu.com direkt och där står amd64 = Vilket är min processor
    2 packet kan bli upgraderade 
    Sudo apt --upgradable = 
        python3-software-properties/resolute-updates 0.120.1 all [upgradable from: 0.120]
        software-properties-common/resolute-updates 0.120.1 all [upgradable from: 0.120]
    sudo apt upgrade

Finns risken med att använda sudo fel, risk att använda andra kommand fel när man har tillgång till sudo. Risken att man väljer att inte uppdatera sina system så att sårbarheter utnyttjas. 
    Lösning = Uppdatera program, appar, system och operativsystem regelbundet med backups och rimlig användarbehörighet. 
Verifiering = Köra sudo apt update igen och se om där finns tillgängliga uppdateringar eller andra fel som kan uppstått vid uppdateringarna. Säkerhetsuppdateringar är extra viktiga eftersom det är gammla vägar in i systemet.
Kopplingen till CIA är både integritet och tillgänglighet = genom att filerna uppdateras på ett korrekt sätt, görs regelbundet med backups. Om man inte gör uppdateringar regelbundet kan där finnas risk att obehöriga kan ändra, radera och skada filer och data. Kopplingen till tillgänglighet: Dem nyaste uppdateringarna har nya buggfixar, säkerhetspatches eller bara gör det mer stablit.


# 3  Loggar

# 4  SSH



---
## 4. Recovery-plan
### Vad kan gå fel?
Fel konfigureringar av inställningar och brandvägg som skapar vägar in i systemet. Förlorad åtkomst, glömt lösenord eller en användare som är under attack. Ändring och skadade filer som också kan ändra åtkomst.
### Hur upptäcker jag problemet?

### Vad kontrollerar jag först?
### Hur återställer jag åtkomst?
### När behöver jag hjälp?
---
## 5. Backup
### Vad har jag sparat?
### Vad finns i GitHub?
### Vad kan återskapas?
### Vad går inte att återskapa?
---
## 6. Cleanup
### VM-instans
### Diskar
### Backuper
### Publika IP-adresser
### GitHub-evidens
---
## 7. CIA-reflektion
### Konfidentialitet
### Integritet
### Tillgänglighet
---
## 8. Reflektion
### Vad fungerade bra?
### Vad var svårt?
### Vad lärde jag mig?