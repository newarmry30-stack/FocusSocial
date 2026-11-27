# FocusSocial (iOS)

Odaklanmayı artırmak ve sosyal medya bağımlılık döngülerini kırmak için geliştirilmiş bağımsız, yerel iOS uygulaması.

## 🛡️ Neleri Engeller?

1. **Instagram:**
   - Alt gezinme çubuğundaki **Reels** sekmesini tamamen siler.
   - Alt gezinme çubuğundaki **Keşfet (Mercek / Search)** sekmesini kaldırır.
   - Ana akış içerisindeki önerilen Reels raflarını ve kartlarını gizler.
   - Doğrudan `/reels/` veya `/explore/` adresine gidilirse otomatik ana sayfaya yönlendirir.

2. **YouTube:**
   - Alt gezinme menüsündeki **Shorts** butonunu yok eder.
   - Ana sayfadaki ve arama sonuçlarındaki tüm **Shorts raflarını** filtreler.
   - **Akıllı Yönlendirme:** Birisi size Shorts bağlantısı gönderirse, video engellenmek yerine doğrudan standart YouTube video oynatıcısına (`/watch?v=`) dönüştürülür (ilerletme çubuğu, duraklatma ve yorumlarla, sonsuz otomatik kaydırma tuzağı olmadan).

3. **TikTok:**
   - Sonsuz kaydırmalı **For You (FYP)** akışını devre dışı bırakır.
   - Yalnızca doğrudan profil veya arama üzerinden video tüketimine izin verir.

---

## 🔒 Güvenlik & Gizlilik
- **%100 Açık ve Şeffaf:** Tek bir üçüncü parti ikili (binary) veya kapalı kütüphane içermez.
- **Doğrudan Bağlantı:** Şifreler ve çerezler doğrudan resmi platform sunucularına iletilir; hiçbir harici sunucuya veri aktarılmaz.
- **Kalıcı Oturum:** Apple'ın resmi `WKWebsiteDataStore` motorunu kullandığı için her açılışta tekrar şifre sormaz, oturumunuz yerel olarak saklanır.

---

## 🚀 iPhone'a Nasıl Yüklenir?

### 1. Mac & Xcode İle (En Kolay & Resmi Yol)
1. `FocusSocial.xcodeproj` dosyasını Xcode ile açın.
2. iPhone'unuzu kabloyla Mac'e bağlayın.
3. Sol panelden proje ayarlarına gidip **Signing & Capabilities** altında ücretsiz Apple Kimliğinizi (Team) seçin.
4. Hedef cihaz olarak iPhone'unuzu seçin ve **Run (⌘ + R)** butonuna basın. Uygulama anında telefonunuza yüklenir.

### 2. Sideloadly veya AltStore ile (Windows / Mac)
1. Projeyi bir kez derleyip `.ipa` çıktısı alabilir veya doğrudan Sideloadly / AltStore üzerinden kişisel geliştirici sertifikanızla yükleyebilirsiniz.
