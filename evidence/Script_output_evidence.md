./scripts/secure_network_check.sh

Terminalen:

Lyckade kontroller: 5
1+1+1+2=5
allt lyckades

Misslyckade kontroller: 0
Samma här fast med fel

Logg: /home/razha/secure_network_check_logs/network_check_2026-09-20_14-02-50.log
Var den loggas och vad loggen heter

Användare: razha
Användare razha

Datum: Sun Sep 20 14:02:51 CEST 2026
Dag, månad, datum tid, zon, år

Logg:

cat secure_network_check_logs/network_check_2026-09-20_15-55-15.log
2026-09-20T15:55:15+02:00 [INFO] Scriptet startar
2026-09-20T15:55:15+02:00 [INFO] Miljööversikt startar
2026-09-20T15:55:15+02:00 [INFO] Miljö_observation: loopback               UNKNOWN        (ipv4, ipv6, cidr)
eth0             UP             (ipv4, ipv6, cidr)
2026-09-20T15:55:16+02:00 [OK] Default route: default route eth0 (ipv4)
2026-09-20T15:55:16+02:00 [OK] (ipv4) svarar
2026-09-20T15:55:16+02:00 [OK] (Port) svarar
2026-09-20T15:55:16+02:00 [OK] DNS lyckades för example.com
2026-09-20T15:55:17+02:00 [OK] Lokal tjänst på port (####) svarar
2026-09-20T15:55:17+02:00 [INFO] portoversikt startar
2026-09-20T15:55:17+02:00 [INFO] Lyssnade på portar: Netid State  Recv-Q Send-Q  Local Address:Port Peer Address:Port
udp   UNCONN 0      0                               0.0.0.0:*
udp   UNCONN 0      0                               0.0.0.0:*
udp   UNCONN 0      0                               0.0.0.0:*
udp   UNCONN 0      0                               0.0.0.0:*
udp   UNCONN 0      0                               0.0.0.0:*
udp   UNCONN 0      0                                  [::]:*
udp   UNCONN 0      0                                  [::]:*
tcp   LISTEN 0      5                               0.0.0.0:*
tcp   LISTEN 0      port                            0.0.0.0:*
tcp   LISTEN 0      port                            0.0.0.0:*
tcp   LISTEN 0      port                            0.0.0.0:*
2026-09-20T15:55:17+02:00 [INFO] Sammanfattning: 5 lyckade, 0 misslyckades
2026-09-20T15:55:17+02:00 [INFO] Tar bort gammal loggfil: /secure_network_check_logs/network_check_2026-09-20_14-40-31.log
2026-09-20T15:55:17+02:00 [INFO] Scriptet avslutas
2026-09-20T15:55:17+02:00 [INFO] Kör cleanup, tar bort temp_fil /tmp/network_check.i252vt
2026-09-20T15:55:17+02:00 [INFO] kör cleanup, stoppar testserver (640)