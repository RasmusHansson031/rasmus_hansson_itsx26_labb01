#!/usr/bin/env bash
Logfile="network_check_log"

Target=(
"Example.com"
"Google.com"
)

log () {
        printf "%s [%s] %s\n" "$(date -Is)" "$1" "$2" | tee -a
"$Logfile"
}

if getent hosts "$Target" >/dev/null; then
    log OK "DNS fungerar för $Target"
fi


function log(){
    echo -e "$(date -Is): >>    "$Logfile"
}



function 



function


log () {
        printf "%s [%s] %s\n" "$(date -Is)" "$1" "$2" | tee -a
"$Logfile"
}

if getent hosts "$Target" >/dev/null; then
    log OK "DNS fungerar för $Target"
fi

#varför fi






Workcount
körning
radera fil


ip address
ip route
hostname -I
getent hosts example.com
ss -tuln

# Terminal 1
python3 -m http.server 8080 --bind 127.0.0.1
# Terminal 2
ss -tuln | grep 8080
curl -I http://127.0.0.1:8080