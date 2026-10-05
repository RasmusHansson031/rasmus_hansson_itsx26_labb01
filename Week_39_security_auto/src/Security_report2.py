from pathlib import Path

Hitta_filen = Path(__file__).resolve().parent.parent
Data_folder = Hitta_filen / "data"
Report_folder = Hitta_filen / "output" / "security_report.txt"

def load_indicators(path):
    with open(path, encoding="utf-8") as f:
        suspicious_ips = {line.strip() for line in f if line.strip()}
    return suspicious_ips


def analys_auth_log(path):
    failed_logins = 0
    ip_count = {}
    bad_line = 0

    with open(path, encoding="utf-8") as log_file:
        for line in log_file:
            if line.strip() == "":
                continue
            fields = line.split()
            source_fields = [f for f in fields if f.startswith("src=")]
            if not source_fields:
                bad_line += 1
                continue
            ip_address = source_fields[0].split("=", 1)[1]
            if "Failed login" in line:
                failed_logins += 1
                ip_count[ip_address] = ip_count.get(ip_address, 0) + 1
    return failed_logins, ip_count, bad_line            



def analys_access_log(path, indicators):
    ip_count = {}
    match = {}
    bad_line = 0

    with open(path, encoding="utf-8") as log_file:
        for line in log_file:
            if line.strip() == "":
                continue

            fields = line.split()
            source_fields = [f for f in fields if f.startswith("src=")]
            
            if not source_fields:
                bad_line += 1
                continue
            ip_address = source_fields[0].split("=", 1)[1]
            ip_count[ip_address] = ip_count.get(ip_address, 0) + 1
            
            if ip_address in indicators:
                match[ip_address] = match.get(ip_address, 0) + 1
    return ip_count, match, bad_line


def svar_report(results, path):
    failed_login = results["failed_login"]
    match = results["match"]
    bad_line = results["bad_line"]


    report_lines = [
        "ITSX26, Security Report",
        "Source files: auth.log, access.log, suspicious_ips.txt",
        f"Failed logins: {failed_login}",
        f"IOC match: {len(match)}",
        f"Bad lines skipped: {bad_line}",
    ]

    for ip_address in sorted(match):
        auth_attempt = results["auth_count"].get(ip_address, 0)
        access_attempt = results["access_count"].get(ip_address, 0)
        firewall_attempt = results["firewall_count"].get(ip_address, 0)
        report_lines.append(
            f" {ip_address}: failed_logins={auth_attempt}, "
            f"access.log={access_attempt}, firewall.log={firewall_attempt}"
        )

    report_lines.append("")
    if match:
        report_lines.append(f"{len(match)} Ip addresser hittades")
    else:
        report_lines.append("Inga IOC-träffar hittades.")
       

    Path(path).parent.mkdir(parents=True, exist_ok=True)

    with open(path, "w", encoding="utf-8") as f:
        f.write("\n".join(report_lines))

    print("\n".join(report_lines))


def main():
    try:
        indicators = load_indicators(Data_folder / "suspicious_ips.txt")
        failed_logins, auth_count, bad_auth = analys_auth_log(Data_folder / "auth.log")
        access_count, access_match, bad_access = analys_access_log(
            Data_folder / "access.log", indicators
        )
        firewall_count, firewall_match, bad_firewall = analys_access_log(
            Data_folder / "firewall.log", indicators
        )
   
    except FileNotFoundError as error:
        print("Hittar inte filen:", error.filename)
        print(f"Kontrollera att filen finns i mappen: {Data_folder}")
        return
 


    match = {}
    for ip_address in auth_count:
        if ip_address in indicators:
            match[ip_address] = match.get(ip_address, 0) + auth_count[ip_address]
    for ip_address in access_match:
        match[ip_address] = match.get(ip_address, 0) + access_match[ip_address]
    for ip_address in firewall_match:
        match[ip_address] = match.get(ip_address, 0) + firewall_match[ip_address]
 


    results = {
        "failed_login": failed_logins,
        "match": match,
        "bad_line": bad_auth + bad_access + bad_firewall,
        "auth_count": auth_count,
        "access_count": access_count,
        "firewall_count": firewall_count,
    }
    svar_report(results, Report_folder)
 
 
if __name__ == "__main__":
    main()