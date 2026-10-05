ITSX26, Security Report
Source files: auth.log, access.log, suspicious_ips.txt
Failed logins: 4
IOC match: 3
Bad lines skipped: 1
 198.51.100.44: failed_logins=1, access.log=1, firewall.log=0
 203.0.113.15: failed_logins=3, access.log=2, firewall.log=1
 203.0.113.99: failed_logins=0, access.log=0, firewall.log=1

3 Tre ip addresser hittas i suspicious_ips.txt 203.0.113.15 har flest spår. 3 misslyckade inloggningar, 2anrop i access och 1 i firewall.log 203.0.113.99 finns bara i firewall.log


Problem med detta är att jag har hårdkodat Svar_report med denna texten som inte ändras beroende på vilken fil den läser.
Ändrade detta så att det inte längre ser ut såhär