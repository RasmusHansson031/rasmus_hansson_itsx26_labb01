failed_count = 0

with open(r"\ITSX26\itsx26-intro\itsx26-intro-Rasmus-01\data\auth.log", encoding="utf-8") as log_file:
    for line in log_file:
            if "src=" in line:
                failed_count += 1
                print(line.strip())

print(f"Failed logins: {failed_count}")
