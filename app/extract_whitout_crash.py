from pathlib import Path

skipped = 0
log_path = Path(__file__).resolve().parent.parent / "data" / "auth.log"

with log_path.open(encoding="utf-8") as log_file:
    for line in log_file:
        fields = line.split()
        source_fields = [f for f in fields if f.startswith("src=")]

        if not source_fields:
            skipped += 1
            continue

        p_address = source_fields[0].split("=", 1)[1]
        print(f"IP address: {p_address}")

print(f"Skipped lines without src=: {skipped}")