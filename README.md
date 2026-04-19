# 📊 Sistem Monitörü (Linux & Electron)

Bu proje, Linux sistemler için geliştirilmiş gerçek zamanlı bir kaynak izleme masaüstü uygulamasıdır. Çekirdek (kernel) tabanlı sistem verilerini okuyarak modern ve anlaşılır bir kullanıcı arayüzü sunar.

<div align="center">
  <img src="./images/Picture1.png" width="48%" />
  <img src="./images/Picture2.png" width="48%" />
</div>

## 🚀 Projenin Amacı ve Özellikleri
Terminal üzerinden karmaşık çıktılarla uğraşmak yerine; sisteminizin CPU, RAM, Disk I/O ve Ağ trafiğini grafiksel ve dinamik bir biçimde görüntülemenizi sağlamak amacıyla geliştirilmiştir.

- **Gerçek Zamanlı İzleme:** Linux'un `/proc` dosya sistemini düzenli aralıklarla okuyarak verileri günceller.
- **Modern Arayüz:** Masaüstü uygulaması Electron.js ile paketlenmiş olup, arayüzü Vue.js ve Vite kullanılarak modern web standartlarında inşa edilmiştir.
- **Kapsamlı Metrikler:**
  - `CPU Kullanımı` (Çekirdek bazlı detaylar)
  - `RAM (Bellek) Durumu`
  - `Disk Okuma/Yazma (I/O) Hızları`
  - `Ağ İletişimi (Network Traffic)`
- **Grafiksel Destek:** Zaman içindeki değişimleri Chart.js kütüphanesi yardımıyla grafikler üzerinden gösterir.

---

## 📋 Gereksinimler

Projeyi çalıştırabilmeniz için sisteminizde **Node.js (v20 veya üzeri)** ve **npm** yüklü olmalıdır. Ubuntu/Debian tabanlı sistemlerde güncel Node.js sürümünü kurmak için terminalinize aşağıdaki komutları girebilirsiniz:

```bash
sudo apt update && sudo apt install curl -y
curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -
sudo apt-get install -y nodejs
```

---

## 🛠️ Kurulum ve Çalıştırma Rehberi

Projeyi kendi bilgisayarınızda çalıştırmak için aşağıdaki adımları izleyebilirsiniz. *(Not: Gerçek metrik okumaları için uygulamanın bir Linux/WSL ortamında çalıştırılması önerilir.)*

### Kolay Başlatma
Sizin için hazırlanan `start.sh` betiği ile tüm bağımlılıkları tek seferde kurabilir ve uygulamayı tek hamlede başlatabilirsiniz:

```bash
# İlk kullanımda script'e çalışma izni verin:
chmod +x start.sh

# Uygulamayı başlatın:
./start.sh
```

### Manuel Çalıştırma Adımları
Eğer betiği kullanmak istemezseniz komutları manuel de girebilirsiniz:

1. **Bağımlılıkları kurun:**
   ```bash
   npm install
   cd server && npm install && cd ..
   ```
2. **Projeyi çalıştırın:**
   ```bash
   npm run electron:dev
   ```
   *Bu komut; Node.js API (backend), Vue arayüzü (frontend) ve Electron masaüstü uygulamasını eşzamanlı olarak tek terminal üzerinden başlatır.*

---

## 📦 Uygulamayı Derleme (Build)
Projeyi kendi dağıtımınız için paketlemek isterseniz, aşağıdaki komutla `.deb` veya `AppImage` şeklinde dağıtılabilir hale getirebilirsiniz:

```bash
npm run electron:build
```
*Platforma özel oluşturulan çıktılar (executable dosyalar) daha sonra `release/` klasörü içerisinde yer alacaktır.*

---

## ⚠️ Sık Karşılaşılan Sorunlar ve Çözümleri

### 1. `EPERM: operation not permitted, symlink` Hatası (Sanal Makine Kullanıcıları)
Eğer projeyi Windows host üzerinden VirtualBox paylaşılan klasörü (`/media/sf_...`) içerisinden kurmaya çalışırsanız klasör kısayol (symlink) izinleri nedeniyle `npm install` çöker.
**Çözüm:** Projeyi Linux sanal makinenizin kendi yerel bir klasörüne (örneğin Masaüstüne: `~/Desktop/isletimprojem`) kopyalayıp oradan çalıştırın.

### 2. Uygulama Yeniden Başlatılırken Çökerse (`EADDRINUSE` Hatası)
Eğer uygulamayı kapatıp `start.sh` ile yeniden açmaya çalıştığınızda port kullanımda vb. hatalarla tepki vermiyorsa, arka planda bazı sunucu işlemleri açık unutulmuş olabilir.
**Çözüm:** Terminale şu komutu girerek sıkışan tüm işlemleri kesin olarak temizleyebilirsiniz:
```bash
sudo killall -9 node json_writer electron
```
Ardından `./start.sh` komutunu yeniden çalıştırın.
