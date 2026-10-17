# CASE A: Ai-phishing mot en kommun

## Fakta, vad vet vi?

### Givna fakta.
• Mejlen har skickats till flera medarbetare.
• Avsändarnamnet liknar intern IT-support.
• En mottagare har öppnat länken.
• Ingen bekräftad inloggningsinformation har lämnats.
• Det finns ännu ingen bekräftad incident.
• AI-användning är en möjlighet, inte ett fastställt faktum

Ett potentiellt phishingmail har skickats till flera medarbetare på kommunen. 
Namnet på avsändarens mail liknar intern IT-support
En av dem som fått mailet har öppnat länken, VIKTIGT: ingen bekräftad inloggningsinformation har lämnats, ingen bekfräftad incident
Ai kan ha används men är bara en misstanke/möjlighet, inget fastställt.

### Vad skulle AI användas till om det har används
Göra mailen mer trovärdiga
Söka upp medarbetares epostadresser för att få ett mål, finns säkert på olika kommunhemsidor.
Göra språket mer trovärdigt
Anpassa innehåll, skala och mål. Även planera själva attacken beroende på vilken typ av LLM som används.

### Vad kan eventuellt vara drabbat om det är en attack, tillgångar
medarbetarkonton
e-posttjänsten
verksamhetssystem med personuppgifter
Arbetsplatsens datorer


Största risken är om det är en person som inte borde ha tillgång lyckas logga in där dem kan riskera konfidentialitet och integritet. Är det ett väldigt viktigt konto med mycket planer, uppgifter och information kanske tillgängligheten påverkas om systemet behövs stängas ner för att säkra datan. Men just nu kan man varken säkerställa att det gjorts en attack eller att det finns någon som använder Ai för att göra attacken.

Finns det risk att någon annan mottagare har eller kommer öppna länken. Är det ett riktigt IT-support konto eller bara gjort för att efterlikna ett. Viktigt eftersom ett riktigt konto har tillgång till information inom systemet än ett konto som bara försöker likna det.

Information i mailen.

### Händelsekejda
1. Ett misstänkt mail skickas till flera medarbetare på en kommun, att Ai har används är bara en misstanke.
2. En mottagare har öppnat länken
3. Vad länken leder till (Viktigt) något som inte står i given fakta
4. Har några uppgifter lämnats iväg
5. Har uppgifter lämnats iväg (antagande) vad har nu personen tillgång till.


### Vad som nu borde prioriteras
Kontrollera loggar, vilken sida kom mottagaren som råka klicka på länken in på.
Beroende på vilka skyddsåtgärder som redan är placerade tex MFA
Träning mot phising försök för personal (Försent för denna attacken om det är en attack)
Kanske spärrning av konto beroende på vad personen kan komma åt, vad man får reda på av loggarna och om det är rimlig åtgärd
    Spärra ett konto stoppar kanske en legitim person från att göra sitt arbete som är emot availability om det händer ofta.
    Borde inte göras någon speciell åtgärd utan det är en incident som borde prioriteras.
Prata med användaren av kontot. 

### Antaganden

MFA, E-post system, att det finns loggar, var länken leder är antaganden ingenting som finns placerat efter given fakta men det förändrar situationen om det finns.

### Vad behöver man veta
- Var länken ledde till, lämnades några uppgiften iväg från mottagaren som klickade på länken
- Vilka fick mailet, om det är en attack hur bred attack. 
- Vad för system som är drabbat, vilka system kommunen använder sig av.
- Finns loggar för e-post, hur länge sparas dem och var.

### CIA

Confidentialty: Personuppgifter, andra känsliga data som kan riskeras om en inloggning lyckas genom e-post och verksamhetssystemet.

Integrity: Om något konto är drabbat, isåfall vilka konto är drabbade, vad kan dem göra med kontot. Är det trovärdiga gmails som kan manipulera fler mottagare.

Availabilty: Om man spärrar fel konto eller behöver isolera systemet under en utredning kan det ha påverka verksamheten.

Riskbedömning: Jag skulle bedömma sannolikheten från medium till låg. Flera mottagare fick mailet, phishing försök mot en kommun än inget ovanligt. Det som höjer hotnivån är att majlet är öppnat. Men inget annat är bekräftat som tex stulna konton, förlorade uppgifter. Däremot kan risken höjas snabbt med bevis på intrångsförsök eller inloggningsförsök på mottagarens konto. 


### CIS kontroller

CIS 6: Access Control Management. Kontrollen begränsar konsekvensen av ett stulet genom MFA och minsta behörighet det ska gå att göra för användarkonton, adminkonton och service konton. Åtgärd efter denna kontroller hade varit att införa MFA om det inte finns på e-post konton. Minska behörigheter för konton som inte behöver så breda behörigheter. Efter denna åtgärd så blir det lättare att kontrollera detta genom MFA-status för konton och minsta möjliga behörigheter som inte påverkar Availabilty är bäst för det minskar den totala attackytan. Kontrollen går från 6.1 - 6.8.

CIS 8: Audit Log Management. Loggning av systemet gör det möjligt att upptäcka och utreda intrång och i detta fallet en eventuell inloggning. 
Säkra loggar från e-post och andra relevanta system. Loggning ska göras genom att samla in, varna, spara loggarna av olika händelser på systemet. Detta är viktigt för en kommun eftersom det kanske blir en rättsprocess där man behöver loggarna som bevisning. Det är vikigt med loggar som går att verifera genom tex, kryptering, sha256 och tidsstämplar. Med loggar i detta fallet, genom loggar kanske man har möjlighet att kolla inloggning, var mailet kom ifrån, vilken länk mottagaren kom in på. 8.1 - 8.12

CIS 14: Security Awareness and Skills Training. Detta handlar om träning av medarbetare på arbetsplatsen, man visar vanliga fällor och skapar demo träningar för att förhindra händelser som denna. Träningen innefattar att förstå vilka uppgifter som är viktiga, säkra lösenord, MFA, vanliga attacker via tex mail, även information som man lämnar iväg omedvetet. Detta är mer förberedande åtgärder som kanske redan har gjorts i detta fallet men också förbättras. 
Genom att alla mottagare sköter dessa åtgärdena så blir loggningen också bättre, bättre rapporter till dem som ska stoppa problemet.  
14.1 - 14.9. 

### Prioriterade åtgärder
- Säkra och granska loggar för den som öppnade länken. Med tecken på inloggning spärra kontot. Finns loggar går detta att verifiera annars inte. 
- MFA, bättre lösenord för e-post adresser. Fixa rapport för MFA enligt CIS 6/14. Verifiering, finns MFA.
- Viktiga roller med mer behörighet borde ha en rapporteringsrutin och träning mot phinsingförsök. Verifiering, Övningar framåt som visar positiva och negativa resultat som diskuteras och förbättrar träningen.


### Teknisk koppling
Loggning, DNS loggar som kan visa om en klient slog upp länkens domän och vilken trafik kanske HTTP-trafik som kom efter. Detta behöver inte vara självklart eftersom om AI har används kan även spoofing metoder användas, ändra namnet lite, få det att se ut som man finns på en annan plats eller från en annan myndighet. 
Spoofing kan förhindaras genom SPF, en lista på godkända avsändare, som kontrolleras av e-postleverantör beroende på domän.
DKIM som används för att visa avsändarens server, digital signatur och säkra så inget ändrats i mailet.

Om man har misstanke men inget sätt att verifiera loggar, Hypotes: kanske man kan öppna länken i en stängd miljö och analysera trafiken med en pcapfil, tshark eller wireshark.

### Slutsats
Som det ser ut enligt givna fakta finns ännu ingen incident bekräfdad, risken är medel men kan bli hög utan uppföljning. Här finns väldigt många osäkerheter så väldigt lite kan ännu sägas om själva attacken. 

Osäkerheter: Har Ai används(Isåfall vilken typ av attack, spoofing eller intrång i IT-support), Har ett mottagar kontouppgifter lämnats iväg, vilken DNS/HTTP ledde länken mot, finns MFA och någon form av rapport stuktur, finns loggar som går att verifiera. 
