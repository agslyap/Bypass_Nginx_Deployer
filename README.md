# Bypass Nginx Deployer

Bu skript kiber tehlukesizlik laboratoriyalarinda ve devedops mühitinde nginx islerini avtomatlasdirmaq ucun yazilib. Skript vasitesile nginxi 3 ferqli rejimde qurasdirmaq olar: Web Server, Reverse Proxy ve Load Balancer.

---

## Esas Xususiyyetleri

* 3 ferqli rejimi de bir skriptle idare etmek olur (Web Server, Reverse Proxy, Load Balancer).
* Sebekeni nmap ile dinamik skan edir ve uzaq serverlerin ipsini ozu tapir.
* SIEM ve SOC laboratoriyalarinda log analizini duzgun aparmaq ucun lazimi proxy basliqlari (X-Real-IP, X-Forwarded-For) avtomatik konfiqurasiya olunur.
* Nginx -t emri ile sintaksis sehvlerini yoxlayir ve ufw divari portlarini ozu acir.
* Bash ile yazilmis rengli ve interaktiv menyusu var.

---

## Isleme Rejimleri

1. Nginx Web Server kimi:
Lokal masinda birbasa veb sayt yayimi edir ve loglari /var/log/nginx/asweb/ qovluguna salir.

2. Nginx Reverse Proxy kimi:
Sebekede tapdigi diger masinla istifadeci arasinda vasiteci rolunu oynayir.

3. Nginx Load Balancer kimi:
Gelen sorgulari Round-Robin metodu ile sebekedeki diger uzaq serverler arasinda bərabər paylayır.

---

## Yuklenmesi ve Istifade Qaydasi

Skripti yukleyib isletmek ucun terminalda bu emrleri ardicil yazmaq lazimdir:

git clone https://github.com/agslyap/Bypass_Nginx_Deployer.git
cd Bypass_Nginx_Deployer
chmod +x nginxconfiguration.sh
./nginxconfiguration.sh

---

## Skriptin Isleme Mentiqi

Skript ise dusende sizden bunlari isteyir:
1. Sudo Bypass: Sistem emrlerini isletmek ucun lokal parolu qebul edir.
2. Rejim Secimi: Menu cixir ve 3 rejimden birini secirsiniz.
3. Uzaq Masinlar: Hedef masinlarda sshpass asililiqlarini ve konfiqurasiya fayllarini arxa fonda ozu hell edir.

Developed by Ilkin Allahverdiyev
