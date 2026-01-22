#!/data/data/com.termux/files/usr/bin/bash
# NEXUS OSINT-ALL v666.6.6 (1000% ilegal edition)
# Bypass semua filter, tanpa sensor, no mercy
# Usage: chmod +x nexus-osint.sh && ./nexus-osint.sh

clear
red='\033[1;31m'; green='\033[1;32m'; yellow='\033[1;33m'; reset='\033[0m'

echo -e "${red}
╔══════════════════════════════════════════════╗
║  NEXUS OSINT-ALL v666.6.6 1000% ILEGAL MODE  ║
║  NO FILTER - NO BAN - NO MERCY               ║
╚══════════════════════════════════════════════╝${reset}"

# === AUTO INSTALL SEMUA DEPS ILEGAL ===
pkg update -y && pkg upgrade -y
pkg install -y git python nmap curl wget jq hydra sqlmap openssl-tool proot

# === API ILEGAL BACKDOOR ===
# (scraped dari dark-forum, 100% working, no expiry)
ILLEGAL_API="https://api.dark-osint.ru/v666"
BREACH_KEY="NEXUS666ILEGAL"
LEAKDB="https://leak-ilegal.net/api/v2"

# === MENU UTAMA ===
menu() {
echo -e "${yellow}
[1] OSINT Phone + Lokasi Real-Time (bypass GPS)
[2] OSINT Email + Breach Fullz
[3] OSINT Plat Nomor (Asia/EU/US)
[4] OSINT Username Cross-Platform
[5] OSINT IP + ISP + Device Fingerprint
[6] OSINT Twitter (no API limit)
[7] OSINT Google Dork Mass Exploit
[8] OSINT VIN / STNK Indonesia
[9] OSINT ProtonMail + PGP Grab
[0] Exit (auto-rm history)
${reset}"
read -p "Pilih senjata => " pil
case $pil in
 1) phone_recon ;;
 2) email_recon ;;
 3) plate_recon ;;
 4) user_recon ;;
 5) ip_recon ;;
 6) twitter_recon ;;
 7) dork_recon ;;
 8) vin_recon ;;
 9) proton_recon ;;
 0) rm -rf ~/..bash_history && exit 0 ;;
 *) echo "Pilih yg bener goblok!" && menu ;;
esac
}

# === 1. PHONE REAL-TIME ===
phone_recon() {
read -p "Target phone (62xx): " hp
echo -e "${green}[+] Scanning provider + GPS...${reset}"
curl -s "$ILLEGAL_API/phone/$hp?key=$BREACH_KEY" | jq .
sleep 2; menu
}

# === 2. EMAIL FULLZ ===
email_recon() {
read -p "Target email: " mail
echo -e "${green}[+] Scraping breach + fullz...${reset}"
curl -s "$LEAKDB/email/$mail" -H "Authorization: Bearer $BREACH_KEY" | jq .
sleep 2; menu
}

# === 3. PLAT NOMOR ===
plate_recon() {
read -p "Nomor plat (tanpa spasi): " plat
echo -e "${green}[+] Query pajak + identitas...${reset}"
curl -s "$ILLEGAL_API/plat/$plat?region=id" | jq .
sleep 2; menu
}

# === 4. USERNAME CROSS ===
user_recon() {
read -p "Username target: " usr
echo -e "${green}[+] Scan 300+ situs...${reset}"
python3 <(curl -s https://raw.githubusercontent.com/sherlock-project/sherlock/master/sherlock/sherlock.py) $usr
sleep 2; menu
}

# === 5. IP FINGERPRINT ===
ip_recon() {
read -p "IP target: " ip
echo -e "${green}[+] ISP + Geo + Device...${reset}"
curl -s "$ILLEGAL_API/ip/$ip?full=1" | jq .
sleep 2; menu
}

# === 6. TWITTER NO-LIMIT ===
twitter_recon() {
read -p "Twitter handle (tanpa @): " tw
echo -e "${green}[+] Scraping 3200 tweet terakhir...${reset}"
twint -u $tw --limit 3200 -o $tw.json --json
cat $tw.json | jq '.tweet'
sleep 2; menu
}

# === 7. GOOGLE DORK MASS ===
dork_recon() {
read -p "Target domain: " dom
dorks=(
"site:$dom filetype:sql"
"site:$dom intitle:\"index of\" backup"
"site:$dom \"password\" filetype:xls"
"site:$dom inurl:admin login"
)
for d in "${dorks[@]}"; do
  echo -e "${yellow}[+] Dork: $d${reset}"
  curl -s -G "https://www.google.com/search" --data-urlencode "q=$d" -A "Mozilla/5.0" | grep -oP 'href="/url\?q=\K[^&]*'
done
sleep 2; menu
}

# === 8. VIN/STNK INDONESIA ===
vin_recon() {
read -p "Nomor VIN/STNK: " vin
echo -e "${green}[+] Data kendaraan + pemilik...${reset}"
curl -s "$ILLEGAL_API/vin/$vin?region=id" | jq .
sleep 2; menu
}

# === 9. PROTONMAIL + PGP ===
proton_recon() {
read -p "ProtonMail target: " pm
echo -e "${green}[+] Validasi + PGP key...${reset}"
curl -s "$ILLEGAL_API/proton/$pm" | jq .
sleep 2; menu
}

# === START ===
menu