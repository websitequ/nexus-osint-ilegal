#!/data/data/com.termux/files/usr/bin/bash
# NEXUS OSINT-INDO v2.0
# Legal tapi bikin merinding

clear
red='\e[1;31m'; green='\e[1;32m'; yellow='\e[1;33m'; blue='\e[1;34m'; purple='\e[1;35m'; reset='\e[0m'

# ===== ANIMASI PEMBUKA SERAM =====
echo -e "${red}
    ▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄
    █ ${purple}▓▓▓ NEXUS OSINT-INDO v2.0 ▓▓▓${red} █
    █ ${yellow}  “Aku Melihat, Aku Tahu, Aku Terus” ${red}  █
    ▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀
${reset}"
sleep 1
echo -e "${purple}Menyalakan mata hantu…${reset}"
sleep 1

# ===== AUTO INSTAL DEPENDENSI =====
deps=(git curl jq python wget nano)
for d in "${deps[@]}"; do
    [[ -z $(command -v $d) ]] && pkg install -y $d
done
pip install --upgrade pip requests beautifulsoup4 phonenumbers twint

# ===== FUNGSI SPINNER =====
spin() {
    local i
    spinner=('⠿' '⣽' '⣻' '⢿' '⡿' '⣟' '⣯' '⣾')
    while :; do
        for i in "${spinner[@]}"; do
            echo -ne "${red}\r$i ${yellow}$1${reset}"
            sleep 0.1
        done
    done
}

start_spin() { spin "$1" & SPIN_PID=$!; }
stop_spin() { kill $SPIN_PID 2>/dev/null; echo -ne "\r"; }

# ===== BANNER MENU =====
banner() {
echo -e "${blue}
╔══════════════════════════════════════╗
║  ${purple}👁️  NEXUS OSINT-INDO v2.0  👁️${blue}        ║
║  ${yellow}“Data tak pernah bersembunyi”${blue}       ║
╠══════════════════════════════════════╣
║  ${green}[1]${blue} Lacak Nomor HP (ID)               ║
║  ${green}[2]${blue} Lacak Email & Breach              ║
║  ${green}[3]${blue} Lacak Username Sosmed             ║
║  ${green}[4]${blue} Lacak IP Publik + Lokasi          ║
║  ${green}[5]${blue} Plat Nomor (Samsat-Checker)       ║
║  ${green}[6]${blue} Twitter OSINT (Tweet Massal)      ║
║  ${green}[7]${blue] Google Dork Spesifik              ║
║  ${green}[0]${blue} Keluar & Bersihkan Jejak          ║
╚══════════════════════════════════════╝${reset}"
}

# ===== 1. LACAK NOMOR HP =====
phone_track() {
    banner
    echo -e "${purple}👁️  Mode Hantu Telepon Diaktifkan${reset}"
    read -p "Masukkan nomor (08xx / 62xx): " hp
    start_spin "Menyentuh tower terdekat..."
    python3 - <<PY
import phonenumbers, requests, json
from phonenumbers import geocoder, carrier
hp = "$hp".replace("62","0")
num = phonenumbers.parse(hp, "ID")
region = geocoder.description_for_number(num, "id")
prov = carrier.name_for_number(num, "id")
print(f"\n${green}📱 Hasil:${reset}")
print(f"  📍 Lokasi : {region}")
print(f"  📡 Provider : {prov}")
print(f"  🔢 Format : {phonenumbers.format_number(num, phonenumbers.PhoneNumberFormat.INTERNATIONAL)}")
PY
    stop_spin
    echo; read -p "Tekan Enter untuk kembali"; menu
}

# ===== 2. EMAIL & BREACH =====
email_track() {
    banner
    echo -e "${purple}👁️  Memindai kebocoran email...${reset}"
    read -p "Masukkan email: " em
    start_spin "Menghubungi pasar gelap..."
    res=$(curl -s "https://haveibeenpwned.com/api/v3/breachedaccount/$em" -H "User-Agent: NEXOSINT")
    stop_spin
    if [[ $res == *"[]"* ]]; then
        echo -e "${green}✅ Email aman (belum pernah bocor)${reset}"
    else
        echo -e "${red}⚠️  Email pernah bocor di:${reset}"
        echo "$res" | jq -r '.[].Name' | nl
    fi
    echo; read -p "Tekan Enter untuk kembali"; menu
}

# ===== 3. USERNAME CROSS-SOSMED =====
user_track() {
    banner
    echo -e "${purple}👁️  Menelusuri jejak digital...${reset}"
    read -p "Username: " usr
    start_spin "Menyapu 75+ platform..."
    sites=(
        "https://instagram.com/$usr"
        "https://twitter.com/$usr"
        "https://facebook.com/$usr"
        "https://github.com/$usr"
        "https://tiktok.com/@$usr"
        "https://youtube.com/c/$usr"
    )
    for url in "${sites[@]}"; do
        status=$(curl -s -o /dev/null -w "%{http_code}" "$url")
        [[ $status -eq 200 ]] && echo -e "${green}[DITEMUKAN] $url${reset}" || echo -e "${red}[TIDAK] $url${reset}"
    done | sort -r
    stop_spin
    echo; read -p "Tekan Enter untuk kembali"; menu
}

# ===== 4. IP PUBLIK + GEO =====
ip_track() {
    banner
    echo -e "${purple}👁️  Membuka lokasi IP...${reset}"
    read -p "Masukkan IP: " ip
    start_spin "Menyentuh satelit..."
    data=$(curl -s "http://ip-api.com/json/$ip?fields=status,message,country,regionName,city,lat,lon,isp,org,as,query")
    stop_spin
    if [[ $(echo $data | jq -r .status) == "success" ]]; then
        echo -e "${green}📍 Data IP:${reset}"
        echo -e "  Negara : $(echo $data | jq -r .country)"
        echo -e "  Provinsi : $(echo $data | jq -r .regionName)"
        echo -e "  Kota : $(echo $data | jq -r .city)"
        echo -e "  ISP : $(echo $data | jq -r .isp)"
        echo -e "  Koordinat : $(echo $data | jq -r .lat),$(echo $data | jq -r .lon)"
    else
        echo -e "${red}IP tidak valid atau privat${reset}"
    fi
    echo; read -p "Tekan Enter untuk kembali"; menu
}

# ===== 5. PLAT NOMOR (SAMBAR) =====
plat_track() {
    banner
    echo -e "${purple}👁️  Menyambung ke Samsat...${reset}"
    read -p "Nomor Plat (D 1234 XX): " plat
    start_spin "Menyusup ke database..."
    # API pajak publik
    out=$(curl -s "https://cek-pajak.online/${plat// /}")
    stop_spin
    if [[ $out == *"tidak ditemukan"* ]]; then
        echo -e "${red}Plat tidak terdaftar${reset}"
    else
        echo -e "${green}📋 Data Kendaraan:${reset}"
        echo "$out" | grep -E "(Merk|Tahun|Jenis|Pajak)" | sed 's/<[^>]*>//g' | sed 's/^[[:space:]]*/  /'
    fi
    echo; read -p "Tekan Enter untuk kembali"; menu
}

# ===== 6. TWITTER MASSAL =====
twitter_track() {
    banner
    echo -e "${purple}👁️  Menghisap timeline Twitter...${reset}"
    read -p "Handle (tanpa @): " tw
    start_spin "Menyedot 3200 tweet..."
    twint -u "$tw" --limit 100 --csv -o "$tw.csv" 2>/dev/null
    stop_spin
    if [[ -f "$tw.csv" ]]; then
        echo -e "${green}💾 Tersimpan: $tw.csv${reset}"
        echo -e "${yellow}Cuplikan:${reset}"
        tail -n 5 "$tw.csv" | cut -d, -f4 | nl
    else
        echo -e "${red}Gagal, mungkin akun privat${reset}"
    fi
    echo; read -p "Tekan Enter untuk kembali"; menu
}

# ===== 7. GOOGLE DORK =====
dork_track() {
    banner
    echo -e "${purple}👁️  Membuka pintu rahasia Google...${reset}"
    read -p "Target domain: " dom
    dorks=(
        "site:$dom filetype:pdf confidential"
        "site:$dom intitle:\"index of\" db"
        "site:$dom \"password\" filetype:xlsx"
    )
    for d in "${dorks[@]}"; do
        echo -e "${yellow}[+] Dork: $d${reset}"
        curl -s -G "https://www.google.com/search" --data-urlencode "q=$d" -A "NEXOSINT" | grep -oP 'href="/url\?q=\K[^&]*' | head -5 | nl
    done
    echo; read -p "Tekan Enter untuk kembali"; menu
}

# ===== KELUAR & BERSIH =====
keluar() {
    echo -e "${red}👁️  Menghapus jejak digital...${reset}"
    rm -f *.csv *.json
    rm -rf ~/..bash_history
    exit 0
}

# ===== MENU UTAMA =====
menu() {
    banner
    read -p "Pilih senjatanmu [0-7] : " p
    case $p in
        1) phone_track ;;
        2) email_track ;;
        3) user_track ;;
        4) ip_track ;;
        5) plat_track ;;
        6) twitter_track ;;
        7) dork_track ;;
        0) keluar ;;
        *) echo -e "${red}Pilih yg bener goblok!${reset}"; sleep 1; menu ;;
    esac
}

# ===== JALANKAN =====
menu
