#!/bin/bash

# Renk kodları
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${BLUE}=======================================${NC}"
echo -e "${BLUE}   🖥️ Sistem Monitörü Başlatıcı      ${NC}"
echo -e "${BLUE}=======================================${NC}"

# npm'in sistemde kurulu olup olmadığını kontrol et
if ! command -v npm &> /dev/null
then
    echo -e "${YELLOW}Hata: 'npm' komutu bulunamadı.${NC}"
    echo -e "Projeyi çalıştırabilmeniz için sisteminizde Node.js ve npm'in yüklü olması gerekmektedir."
    echo -e "Ubuntu/Debian Linux tabanlı sistemlerde yüklemek için şu komutu çalıştırabilirsiniz:"
    echo -e "${GREEN}sudo apt update && sudo apt install nodejs npm -y${NC}"
    exit 1
fi

# 1. Ana dizin bağımlılık kontrolü
if [ ! -d "node_modules" ]; then
    echo -e "${YELLOW}>> Ana bağımlılıklar eksik, npm install çalıştırılıyor...${NC}"
    npm install
fi

# 2. Server dizini bağımlılık kontrolü
if [ ! -d "server/node_modules" ]; then
    echo -e "${YELLOW}>> Sunucu (API) bağımlılıkları eksik, yükleniyor...${NC}"
    cd server && npm install && cd ..
fi

echo -e "${GREEN}✔ Tüm bağımlılıklar tamam.${NC}"
echo -e "${CURRENT}Tüm servisler (Node.js API, Vue.js Frontend ve Electron) tek terminalde başlatılıyor...${NC}"

# 3. Concurrently ile tek terminal üzerinden her şeyi başlatma
# Paket içerisindeki "electron:dev" script'i bu 3 işi aynı anda yapar
chmod +x backend/json_writer 2>/dev/null || true
npm run electron:dev
