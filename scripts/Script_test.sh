# Inte en del av nätverkstest, del av mitt script testande.

# Söker efter filer som slutar med.txt
for fil in fil*.txt; do
        if [ -f "$fil" ]; then
                echo  "hittade filen: $fil"
        fi
done

# Exitkod
cp scripts/fil1.txt backup/
if [ $? -ne 0 ]; then
        echo "fel vid kopiering"
        exit 1
else
        echo "kopiering lyckad!"
fi

# hälsning till användare + testar variabler
read -p "Vad heter du? " namn
echo "Hej, $namn hur mår du idag?"


# användbara kommands för sortering av filer.
# Används för att söka filer, blev blev många meddelanden, så blev något jag tog bort.
tail -n 1 users.txt
sleep 1s
head -n 1 users.txt
sleep 1s
sort -n users.txt
sleep 1s