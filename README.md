# 🤖 AI Assistant App - Case Study

Bu proje, **Pera Soft** staj başvurusu kapsamında geliştirilmiş, modern mobil uygulama geliştirme prensiplerine (Clean Architecture, MVVM) uygun bir "Yapay Zeka Asistanı" uygulamasıdır.

Uygulama, kullanıcıların yapay zeka ile sohbet edebileceği, premium üyelik satın alabileceği ve profil ayarlarını yönetebileceği kapsamlı bir arayüz sunar.

## 📱 Ekranlar ve Özellikler

Proje, istenilen tüm ekranları ve ekstra özellikleri içermektedir:

* **Landing / Splash:** Uygulama açılış ve yükleme ekranı.
* **Onboarding:** Lottie animasyonları ile zenginleştirilmiş tanıtım sayfaları.
* **Paywall (Premium):** Satış stratejilerine uygun, modern ödeme ekranı tasarımı.
* **Home (Ana Sayfa):** Grid yapısında özelliklerin listelendiği kontrol paneli.
* **Chat (Aksiyon):** Kullanıcı ve AI mesajlaşma simülasyonu (State Management ile).
* **Profil:** Ayarlar ve kullanıcı yönetimi arayüzü.

## 📸 Ekran Görüntüleri

| Açılış & Onboarding | Paywall (Premium) |
| :---: | :---: |
| <img src="screenshots/onboarding1.png" width="250" /> | <img src="screenshots/paywall.png" width="250" /> |

| Ana Sayfa | Sohbet (AI Chat) |
| :---: | :---: |
| <img src="screenshots/home.png" width="250" /> | <img src="screenshots/chat.png" width="250" /> |

| Profil & Ayarlar |
| :---: |
| <img src="screenshots/profile.png" width="250" /> |

## 🛠 Kullanılan Teknolojiler ve Mimari

Projede **Maintainability (Sürdürülebilirlik)** ve **Scalability (Ölçeklenebilirlik)** ön planda tutulmuştur.

* **Framework:** Flutter (Dart)
* **State Management:** Riverpod (Modern ve güvenli durum yönetimi için)
* **Navigation:** GoRouter (Deep link uyumlu modern rotalama)
* **Responsive UI:** Flutter ScreenUtil (Tüm cihaz boyutlarına uyum için)
* **Animations:** Lottie (JSON tabanlı vektör animasyonlar)
* **Architecture:** Feature-First Clean Architecture

## 🚀 Kurulum ve Çalıştırma

Projeyi yerel makinenizde çalıştırmak için:

1.  Repoyu klonlayın:
    ```bash
    git clone [https://github.com/ErkanParlak07/ai_assistant_app.git](https://github.com/ErkanParlak07/ai_assistant_app.git)
    ```
2.  Gerekli paketleri yükleyin:
    ```bash
    flutter pub get
    ```
3.  Uygulamayı başlatın:
    ```bash
    flutter run
    ```

---
*Geliştirici: [Erkan Parlak]*