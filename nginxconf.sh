#!/bin/bash
RED='\033[0;31m'
Green='\033[0;32m'
Yellow='\033[0;33m'
White='\033[0;37m'
Purple='\033[0;35m'

#SUDO bypass edirik!

clear
echo -e "\n\n\n"
echo -e "\t\t\t\t\t\t${Green}Powered by Ilkin Allahverdiyev${White}"
echo -e "\n\n"
echo -e "Bu script genis movzulari ozunde avtomatlasdirdigi ucun senden telebleri var :) \n\n\n1)Virtual muhitinde \e[0;31m 3 virtual masin \e[0;37m qurasdir (kali linux/Ubuntu/Ubuntu ve s.)\n2)hamisi \e[0;31m DEBIAN \e[0;37m ailesinden olsun\n3)Butun masinlarinin icinde \e[0;31m SSH \e[0;37m ve \e[0;31m NGINX \e[0;37m servisleri qurasdirilsin ve aktiv olsun \n4)Asagidaki emri kopyala 3 virtual masinin da ayri ayriliqda islet rahat olsun \n\n\n\n \e[0;32m'sudo apt update && sudo apt install -y openssh-server nginx && sudo systemctl enable --now ssh nginx'\e[0;37m "

read -p $'\n\n\n\n\n Davam etmek ucun scripti calisdirdigin userin  \e[0;31m PASSWORD \e[0;37m -unu yaz(sehvlik olsa islemeyecek script) zehmet olmasa ve ENTER duymesine klikle:\t' pass 
clear
read -p $'\n\n\n \e[0;32m Indi ise seciminizi reqemlere esasen bu cur edin (1/2/3) \e[0;37m  \n\n\n \e[0;35m1) Nginx Web server kimi \n 2) Nginx Reverse Proxy  kimi \n 3) Nginx Load Balancer kimi \n\n \e[0;32m CAVAB: \e[0;37m \t ' cavab


ip=$(ip a | grep -w inet | awk 'NR==2 {print}' | grep -Po "[0-9]+[.][0-9]+[.][0-9]+[.][0-9]+" | awk 'NR==1 {print}')

#######################################################-------NGINX AS WEB SERVER------##########################################################

if [ $cavab -eq 1  ]  
then 
        clear
        echo -e "\t\t\t\t\t${Yellow}Siz Nginx-i Web server kimi isletemeyi secdiniz! :) \n\n\n"

        if   echo $pass | sudo -S systemctl is-active --quiet nginx; then
                echo -e "${Green}Nginx servisi AKTIVDIR! )" 
else
        echo -e "${RED}NGINX Servisi aktiv deyil!\n ${Yellow} ... AMMA aktivlesdirilir!!! )"
        echo $pass | sudo -S systemctl start nginx


fi

                                                #Firewallda portun veziyyeti yoxlanilir!

echo -e "${Yellow}Firewallda yazacagimiz portun icazesi yoxlanilir...\n"

echo -e "Asagida firewallda 80 portunun veziyyeti yazilib: (Eger "DENY" yazilibsa gozleyin aktivlesdirilecek... (5 saniye gozleyin)\n\n"

echo $pass | sudo -S ufw  status | grep 80| awk '{print $2}' |awk ' NR==1 {if ( $1 == "DENY") print "\033[0;31m" $1 ; else print "\033[0;32m" $1 "\033[0;37m" }'

sleep 1

                                                #port baglidirsa ufw ile acilir

ufwv=$(echo $pass | sudo -S ufw  status | grep 80| awk '{print $2}' |awk ' NR==1 {if ( $1 == "DENY") print "\033[0;31m" $1 "\033[0m" ; else print "\033[0;32m" $1}')

if [ "$(sudo ufw status | grep 80 | awk ' NR == 1 {print $2}')" = "DENY" ]
then
        echo -e "Port baglidir, ${Green}sebrli olun hell olunur${White})\n"
        echo $pass | sudo -S ufw allow 80
else 
        echo $pass | sudo -S ufw allow 80
        echo -e "${Green}ELA!! Port aciq veziyyetdedir${White} \n\n"
fi

sleep 2

echo $pass | sudo -S ufw status| grep 80

echo -e "Yuxari cedvelde 80 portunun veziyyetini gore bilerik )\n\n"
sleep 5
                                #Nginx konfiqurasiya edilir
echo -e "${Green}ARTIQ Nginx confiqurasiya edilir ${White} )"


echo $pass | sudo -S mkdir /var/log/nginx/asweb
echo $pass | sudo -S mkdir /var/www/html/asweb  


echo -e "\n\n/etc/hosts faylina ip ve domain elave olunur ki, DNS bizim web serverimizi tanisin\n"
echo $pass |sudo -S bash -c "echo '$ip  nginx.asweb.local' | tee -a /etc/hosts >/dev/null" 
echo $pass | sudo -S bash -c "echo '<h1> Salam artiq Nginx Web server kimi isleyir</h1>' | tee /var/www/html/asweb/index.html >/dev/null"

       echo $pass | sudo -S bash  -c "cat << 'EOF' > /etc/nginx/conf.d/asweb.conf
server {
listen 80; 
root /var/www/html/asweb;
error_log /var/log/nginx/asweb/error.log;
access_log /var/log/nginx/asweb/access.log;
server_name nginx.asweb.local;
location / {
}
}
EOF"
                                        #Nginx -t ile yoxlanilir
echo $pass | sudo -S nginx -t 
nginxstate=$(echo $pass | sudo -S nginx -t 2>&1 | grep  -o "successful")

if [ "$nginxstate" = "successful" ]
then 
        echo -e "${Green}Her hansi konfiq faylinda sehv yoxdur\n\n\n Nginx restart oldu\n\n\n Bu masinin BRAUZERIN-de (firefox ve s.) ${RED} http://nginx.asweb.local ${White} ${Green}sehifesini acin${White} "
        echo $pass | sudo -S systemctl restart nginx
else
 echo -e "${RED}Texniki nasazliq bas verdi , xeta var !"
echo $pass | sudo -S nginx -t 
fi



####################################################------NGINX AS REVERSE PROXY------########################################################### 


elif [ $cavab -eq 2 ]
then
        clear
        echo $pass | sudo -S apt install sshpass -y
        echo -e "\n\n\n"
echo -e "${RED}ILK ONCE DIQQET!! SENDE DIGER MASINDA SSH VE NGINX SERVISLERI YUKLU OLMALIDIR!!!!${White}\n\n\n"
        echo -e "Demeli dostum sen NGiNX-i reverse proxy kimi istifade etmek isteyirsen, burada bir mentiq var ki, deyecem ozunde meni basa duseceksen \n\n\n\n\t\t\t\t\t EGER REVERSE PROXY TEST EDIRSENSE 2 VIRTUAL MASININ OLMALIDIR!!! \n\n\t\t\t\t\t ${Green}NARAHAT OLMA SENI COX YORMUYACAM${White}\n\n${RED}SADECE 3 VIRTUAL MASINDAN 2 VIRTUAL MASININ  YANLI VEZIYYETDE OLSUN${White}"
        read -p "Amma senden diger masininin username-ni isteyirem (diger masininda 'id' yazaraq baxa bilersen)  :   " username
        read -p $'Yeni meni duzgun basa dus bu elediyimiz seyler HACKING deyil sade Servis avtomatik sekilde isletmekdi onda gorede senden xahisim \n\n\n2-CI MASININ DA PASSWORDUNU YAZ:' pass2

   #NGINX reverse proxy kimi qurasdirilir , tebii ki , bize proxy kimi cixis etmeye masin lazim olacaq ve biz hemin masinin ip sini local sebekede tapib hemin ip li masini ozumuze reverse proxy kimi qurasdirmaliyiq


 subnet=$(ip a | grep -w inet | awk 'NR==2 {print}' | grep -Po "[0-9]+[.][0-9]+[.][0-9]+[.][0-9]+[/][0-9]+" | awk 'NR==1 {print}')


  #biz oz masinimizin subnetini cixarib nmap toolu vasitesile bu subnetde olan iplerin hansinda 80 portu aciqdir onu yoxlamaliyiq ve ordan bize lazim olan IP ni cixarmaliyiq 


ferqlimasinIP=$(nmap -p 80 --open $subnet -oG - | awk '/Up$/{print$2}' | awk 'NR==1{print}')

echo -e "${Green} $ferqlimasinIP ${White} IP-i sebekede tapildi ve senin yazdigin ${Yellow}$username ${White} ile birlikde demeli  bizim eyni sebekede olan masinimizi reverse proxy kimi istifade ede bilerik  ve hetta indi men fokus gosterecem burda ola ola senin ikinci $ferqlimasinIP -li masininda emrler icra etdirecem ) \n\n\t ${RED}Amma sen bunlari gormuyessen ((( ${White}"


########Nginx aciq ya bagli oldugu yoxlanilir


echo -e "${Yellow}Nginx servisi yoxlanilir..."

sshpass -p "$pass2" ssh -o StrictHostKeyChecking=no $username@$ferqlimasinIP "echo '$pass2' | sudo -S systemctl enable --now nginx && echo '$pass2' | sudo -S  systemctl status nginx --no-pager "






#artiq localda reverse proxy olaraq biz nginxi konfiquraisya edirik

echo "$pass2" |sudo -S bash -c "cat << 'EOF'> /etc/nginx/conf.d/reverse.conf
server{
listen 80;
server_name nginx.reverse.local;
location / {

        proxy_pass http://$ferqlimasinIP:80;

        proxy_http_version 1.1;

        proxy_set_header Host \$host;

        proxy_set_header X-Real-IP \$remote_addr;

        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;

        proxy_set_header Connection '\"\"';



}
}
EOF"

###########oz lokal masinimizda NGiNX -i yoxlayiriq elbetteki cunki deyiisiklikler burada olub
 #Nginx -t ile yoxlanilir

 echo $pass | sudo -S nginx -t
nginxstate=$(echo $pass | sudo -S nginx -t 2>&1 | grep  -o "successful")

if [ "$nginxstate" = "successful" ]
then
        echo -e "${Green}Her hansi konfiq faylinda sehv yoxdur\n Nginx restart oldu\n Script isleyen masinin BRAUZERINDE ${RED}http://nginx.reverse.local${White} sehifesini acin${White} "
        echo $pass | sudo -S systemctl restart nginx
else
 echo -e "${RED}Texniki nasazliq bas verdi , xeta var !"
echo $pass | sudo -S nginx -t
fi


######### /ETC/HOSTS FAYLLARI edit olunur

sshpass -p "$pass2" ssh -o StrictHostKeyChecking=no $username@$ferqlimasinIP "echo '$pass2' | sudo -S mkdir -p /e/f/g && echo '$ferqlimasinIP nginx.reverse.local' | sudo tee -a /etc/hosts > /dev/null" ####-->ferqlimasinin /etc/hosts faylina yazir

###### Reverse proxy qururuqssa oz masinimizla daxil olacayiq deye oz ip-miz ve domain adi da host faylina yazdiririq

echo $pass | sudo -S bash -c "echo '$ip  nginx.reverse.local' | tee -a /etc/hosts >/dev/null " ####---> oz masinimizda /etc/hostsa yaziriq

#############ufw checkup

ferqlimasinUFW=$(sshpass -p "$pass2" ssh -o StrictHostKeyChecking=no $username@$ferqlimasinIP "echo '$pass2' | sudo -S ufw status")
echo -e "${Green}Qarsimasindaki Firewall-in statusu:\t ${White} $ferqlimasinUFW"

 #demeli biz masinin ipsini ve username ni aldiqdann sonra biz ssh baglantisi ve sshpass ile avtomatik diger masinda emrler icra etdire bileceyik


sshpass -p "$pass2" ssh -o StrictHostKeyChecking=no $username@$ferqlimasinIP "echo '$pass2' | sudo -S mkdir -p /a/b/c && echo '<h1>Reverse proxy eslinde bu cumleni biz diger virtual masinin /var/www/html/index.html icinde yazmisiq ve esas server diger masindir , indiki masinin sadece reverse proxy rolunu oynayir)</h1>' | sudo tee -a /var/www/html/index.html > /dev/null"


                                        #Nginx -t ile yoxlanilir
sshpass -p "$pass2" ssh -o StrictHostKeyChecking=no $username@$ferqlimasinIP "if echo '$pass2' | sudo -S nginx -t >/dev/null 2>&1;then echo -e '${Green}Nginx saz veziyyetdedi${White}';echo '$pass2' | sudo -S systemctl restart nginx; else echo -e'${RED}Xeta var!${White}'; echo '$pass2' | sudo -S nginx -t;fi"


######################################################--LOAD BALANCER--##########################################################################

#biz ilk olaraq serverlerin ikisininde var oldugunu bilirik
# bundan sonra biz masinlarin ip sini tapmaliyiq
#bundan sonra biz /etc/nginx/conf.d/lb.conf faylini yaradib konfigurasiya etmeliyik 
#bunu etdikden sonra mkdir ile lb folderlerini yaratmaliyiq oz serverlerimizde 
#bunlari yaratidqdan sonra /etc/hosts faylina nginx.lb.local domaini ve oz ip mizi elave etmeliyik 
#bundan sonra ise diger masinlari tapib index.html fayllarinda ferqlendirici cumle yazmaliyiq
#sonda da nginx -t , reload vermeliyik 
else

clear

echo -e "\t\t\t\t\tSen NGINX-i ${Green}Load Balancer${White} olaraq isletmeyi secdin \n\n\n\n"
echo -e "Bizim burada artiq 3 masinimiz olmalidi 2 i load balancer rolunu oyunamalidir ve senden her iki masin haqda melumatlari isteyecem\n\n\n"

read -p $'ilk VIRTUAL MASINDAKI USERNAME-i daxil et: \t' username1

read -p $'ilk USERNAME-in PASSWORD-nu daxil et: \t' password1

read -p $'ikinci VIRTUAL MASINDAKI USERNAME-i daxil et: \t' username2

read -p $'ikinci USERNAME-in PASSWORD-nu daxil et: \t' password2

#masinlarin iplerini tapib cixaririq
 subnet=$(ip a | grep -w inet | awk 'NR==2 {print}' | grep -Po "[0-9]+[.][0-9]+[.][0-9]+[.][0-9]+[/][0-9]+" | awk 'NR==1 {print}')

ferqlimasin1=$(nmap -p 80 --open $subnet -oG - | awk '/Up$/ {print $2}' | awk 'NR==1{print}' )
ferqlimasin2=$(nmap -p 80 --open $subnet -oG - | awk '/Up$/ {print $2}' | awk 'NR==2{print}' )


echo "$pass" | sudo -S bash -c "cat << EOF > /etc/nginx/conf.d/lb.conf

upstream lblab {

server $ferqlimasin1:80;
server $ferqlimasin2:80;
}
server {
listen 80;
server_name nginx.lb.local;
error_log /var/log/nginx/lb/error.log;
access_log /var/log/nginx/lb/access.log;
location / {
proxy_pass http://lblab;
proxy_set_header Host \\\$host;
proxy_set_header X-Real-IP \\\$remote_addr;
proxy_set_header X-Forwarded-For \\\$proxy_add_x_forwarded_for;
proxy_set_header X-Forwarded-Proto \\\$scheme;
}
}
EOF"

#HOST faylina elave etdik

echo $pass | sudo -S mkdir /var/log/nginx/lb;
echo $pass | sudo -S bash -c "echo $ip nginx.lb.local | tee -a /etc/hosts >/dev/null"










###diger masinlarin fayllarina ferqlendirmek ucun setrler elave edirik




# 1-ci maşın üçün düzəliş:
sshpass -p "$password1" ssh -o StrictHostKeyChecking=no $username1@$ferqlimasin1 "echo '$password1' | sudo -S bash -c 'echo \"<h1>men 1-ci virtual masindan gelirem </h1>\" > /var/www/html/index.html'"

# 2-ci maşın üçün düzəliş:
sshpass -p "$password2" ssh -o StrictHostKeyChecking=no $username2@$ferqlimasin2 "echo '$password2' | sudo -S bash -c 'echo \"<h1>men 2-ci virtual masindan gelirem </h1>\" > /var/www/html/index.html'"





                                                #Nginx -t ile yoxlanilir
echo $pass | sudo -S nginx -t
nginxstate=$(echo $pass | sudo -S nginx -t 2>&1 | grep  -o "successful")

if [ "$nginxstate" = "successful" ]
then
        echo -e "${Green}Her hansi konfiq faylinda sehv yoxdur\n Nginx restart oldu\n Script isleyen masinin BRAUZERINDE ${RED}http://nginx.lb.local${White} ${Green}sehifesini acin ve${White}  ${RED}SEHIFENI YENILEYIN!${White}"
        echo $pass | sudo -S systemctl restart nginx
else
 echo -e "${RED}Texniki nasazliq bas verdi , xeta var !"
echo $pass | sudo -S nginx -t
fi



fi
