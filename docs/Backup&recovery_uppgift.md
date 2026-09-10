WSL - spara arbetet i github + commit och dokumentera utgångsläget innan du gör ändringar.
Bättre dokumentation, commits och sparning innebär ett lättare arbete om något går fel.

    Anledningen till man sparar i github är pga att det håller en kopia av projektfiler, konfiguration och dokumentation för att återskapa sakerna man gjort. Saker som man behöver för återställning som inte finns i github är lösenord, nycklar och andra känsliga uppgifter. 

    Återskapa distron om någon går sönder med WSL/ubuntu
    wsl list --verbose
    wsl --terminate ubuntu
    wsl --unregister ubuntu
    wsl --install -d ubuntu 

Installationer, konfigureringar och projekt kan återskapas med hjälp av dokumentering

Lösenord, temporär data eller filer som inte sparats, men all data behövs inte för en backup.
