#!/usr/bin/env bash

# Syfte: Gör några grundläggande nätverks och systeminställningar i bash.
# genom att skriva det som ett bash-script, 
# detta är viktigt eftersom det underlättar automatisering av tester, både för säkerhet och nätverk.

# Säkerhet: Scriptet körs endast i min WSL miljö, utan sudo. Testar endast säkra mål tex localhost och example.com.
# Example.com eftersom den var godkänd.

# Variabler
log_dir="${HOME}/secure_network_check_logs"
timestamp="$(date '+%Y-%m-%d_%H-%M-%S')"
log_fil="${log_dir}/network_check_${timestamp}.log"
targets=("127.0.0.1" "8.8.8.8")
local_port=8000
server_pid=""
antal_ok=0
antal_fail=0
max_loggar=3
dns_doman="does_not-existxyz-rasmushanssonin26.stämmerinte"

# Temporär arbetsfil, ska städas bort med cleanup
temp_fil=$(mktemp /tmp/network_check.XXXXXX)

# Funktion
# Skriver statusmeddelande till loggfilen
log() {
        printf "%s [%s] %s\n" "$(date -Is)" "$1" "$2" >> "$log_fil"

        if [[ "$1" == "OK" ]]; then
                ((antal_ok++))
        elif [[ "$1" == "FAIL" ]]; then
                ((antal_fail++))
        fi
}

# Cleanup
# Tar bort temp filen efter programmet avslutas
cleanup() {
        log "INFO" "Kör cleanup, tar bort temp_fil ${temp_fil}"
        rm -f "$temp_fil"

        if [[ -n "$server_pid" ]]; then
                log "INFO" "kör cleanup, stoppar testserver (${server_pid})"
                kill "$server_pid" 2>/dev/null
        fi
}


trap cleanup EXIT

# Hämtar och loggar addressinformation och default route.
Miljööversikt() {
        log "INFO" "Miljööversikt startar"

        local adress
        adress="$(ip -brief addr 2>&1)"
        log "INFO" "Miljö_obeservation: ${adress}"

        local default_route
        default_route="$(ip route show default 2>&1)"

        if [[ -z "$default_route" ]]; then
                log "WARN" "Ingen default route hittades"
        else
                log "OK" "Default route: ${default_route}"
        fi
}


# skapar log_dir, går det inte = exit 1 = scriptet avslutas
# printar datum, tid "vad den pingar" och (status OK!) om den svarade
# Svarar FEL om pingen misslyckas.

# Gör katalog log_dir, finns den inte så skapas den och scriptet avslutas om det inte fungerar.
# Detta eftersom jag inte vill att det ska sparas i någon annan än den avsädda katalogen
mkdir -p "$log_dir" || { echo "kunde inte skapa katalog för loggar"; exit 1; }

log "INFO" "Scriptet startar"
Miljööversikt

#Håller koll på nollan, detta gör att programmet avslutas och ger felkod om något inte fungerar.
fel_log=0

# Dns kontroll och ip kontrol
# pingar targets, 1 gång.

Kontrollera_targets() {
        for ip in "${targets[@]}"; do
                if [[ -z "$ip" ]]; then
                        log "WARN" "Hoppar över tomt värde."
                        continue
                fi

                if ping -c 1 -W 2 "$ip" >/dev/null 2>&1; then
                        log "OK" "$ip svarar"
                else
                        log "FAIL" "$ip svarar inte"
                        fel_log=1
                fi
        done
}

# Kollar om DNS fungerar för example.com, fungerar inte ovan i targets eftersom det är en ping. Ping kan misslyckas även om dns fungerar pga brandvägg.
DNS_kontroll() {
        if getent hosts "$dns_doman" >/dev/null 2>&1; then
                log "OK" "DNS lyckades för ${dns_doman}"
        else
                log "FAIL" "DNS-uppslag misslyckades för ${dns_doman}"
                fel_log=1
        fi
}

local_tjanstkontroll() {
        python3 -m http.server "$local_port" --bind 127.0.0.1 >/dev/null 2>&1 &
        server_pid=$!

        sleep 1

        if curl -s --max-time 2 "http://127.0.0.1:${local_port}" >/dev/null 2>&1; then
                log "OK" "Lokal tjänst på port ${local_port} svarar"
        else
                log "FAIL" "Loakl tjänst på port ${local_port} svarar inte"
                fel_log=1
        fi
}

portoversikt() {
        log "INFO" "portoversikt startar"

        local portlista
        portlista="$(ss -tuln 2>&1)"

        if [[ -z "$portlista" ]]; then
                log "WARN" "Kunde inte hämta portoversikt"
        else
                log "INFO" "Lyssnade på portar: ${portlista}"
        fi
}

Sammanfattning() {
        log "INFO" "Sammanfattning: ${antal_ok} lyckade, ${antal_fail} misslyckades"
        echo "Lyckade kontroller: ${antal_ok}"
        echo "Misslyckade kontroller: ${antal_fail}"
        echo "Logg: ${log_fil}"
}

rensa_gamla_loggar() {
        local antal_loggar
        antal_loggar="$(ls -1 "${log_dir}"/network_check_*.log 2>/dev/null | wc -l)"

        if (( antal_loggar > max_loggar )); then
                ls -1t "${log_dir}"/network_check_*.log | tail -n +"$((max_loggar + 1))" | while read -r fil; do
                        log "INFO" "Tar bort gammal loggfil: ${fil}"
                        rm -f "$fil"
                done
        fi
}

Kontrollera_targets
DNS_kontroll
local_tjanstkontroll
portoversikt
Sammanfattning
rensa_gamla_loggar

# Användanamn, datum och katalog
echo "Användare: $(whoami)"
echo "Datum: $(date)"

log "INFO" "Scriptet avslutas"

# Exitkod, slutar med 2 om något misslyckades.
if [[ "$fel_log" -eq 1 ]]; then
        exit 2
fi

exit 0