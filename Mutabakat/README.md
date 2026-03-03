# Mutabakat

Cari hesap mutabakat mektubu ve e-posta ile link gönderimi modülü.

---

## Neden var?

Cari hesaplarla (müşteri/tedarikçi) bakiye mutabakatı yasal ve mali açıdan zorunludur. Bu modül, şirketin cari bakiyeleri tarafa resmi mektup formatında iletebilmesi ve tek tıkla onay/red cevabı alabilmesi için tasarlandı. Mutabakat linki üretilir, mail ile gönderilir; taraf web sayfasında cevap verir.

## Önemi

- **Mali uyum:** Cari mutabakat mektubu gönderimi ve cevap takibi.
- **Operasyonel hız:** Toplu hesap seçimi ile çok sayıda cariye aynı anda mail atılabilir.
- **İzlenebilirlik:** Gönderilen linkler ve yanıtlar veritabanında tutulur.

---

## Butonlar ve işlemler

| Buton / Aksiyon | Ne yapar |
|-----------------|----------|
| **Mutabakat Yanıtları** | BakiyeOnayYanitlari listesini açar; gelen mutabakat cevaplarını (dosya ekleri dahil) listeler. |
| **Müşteri Mutabakat Talebi** | CARKRT + FILMUTABAKAT + VWTAU_CARIBAKIYE join’li müşteri listesini açar (sadece görüntüleme). |
| **Tedarikçi Mutabakat Talebi** | Aynı yapıda tedarikçi listesini açar (sadece görüntüleme). |
| **Şirkete Mail Gönder** | VWTAU_CARIBAKIYE kayıtlarını listeler; seçilen hesaplara mutabakat maili gönderir. |
| **Seçilenlere Mail Gönder** | Grid’den seçilen satırların HESAPKOD’larını toplar; her biri için `usp_MutabakatLinkOlustur` çalıştırır (mail sabit: yusuf.bozgeyik@filfilter.com.tr). |
| **Çift tık (Mutabakat Yanıtları)** | Seçili kayıttaki ek (FileData) geçici dizine kaydedilir ve varsayılan uygulamayla açılır (Enter aynı işi yapar). |

---

## Karmaşık işlemler

- **Seçilenlere Mail Gönder:** Grid’in `Controller.SelectedRecordCount` / `SelectedRecords[i]` ile seçili satırlar alınır; HESAPKOD kolonu okunur. Seçim yoksa sadece odaklı satır kullanılır. Her HESAPKOD için SP tek tek `ExecCommandText` ile çağrılır; bir hesap hata verirse diğerleri yine çalışır, hata mesajı gösterilir.
- **SP (usp_MutabakatLinkOlustur):** Token üretir, MutabakatLinkleri tablosuna yazar, VWTAU_CARIBAKIYE’den UNVAN ve _BAKIYETUTAR alır, HTML mail gövdesi oluşturur, `sp_send_dbmail` ile gönderir. Link: `https://mutabakat.filfilter.com.tr/Onay?token=...`.

---

## Teknik karmaşıklık ve zorluklar

- **Grid çoklu seçim:** Framework’e bağımlı; `Controller.SelectedRecordCount` / `SelectedRecords` yoksa yalnızca tek kayıt (focused row) kullanılır.
- **Mail şablonu:** HTML + Türkçe karakter; sayı formatı (TRL) ve B/A (Borç/Alacak) SP içinde hesaplanır.
- **Dış sistem:** Mutabakat linkinin açıldığı web uygulaması (Onay sayfası) ayrı bir proje; token’ın orada doğrulanması ve yanıtın yazılması bu modülün dışında.
- **BakiyeOnayYanitlari:** Gelen yanıtlar ve ek dosyalar bu tabloda; blob (FileData) kaydetme/açma ve temp path yönetimi dikkat gerektirir.

---

## İçerik (dosyalar)

- **DataModule.pas / ViewModule.pas / ViewModuleEvents.pas** – Liste ekranları, şirkete mail gönder sayfası, buton olayları.
- **SP_MutabakatLinkOlustur.sql** – Link üretimi + mail gönderimi.
- **CreateTable_MutabakatLinkleri.sql** – Mutabakat linkleri tablosu.
- **FILMUTABAKAT.sql**, **BakiyeOnayYanitlari_Tablo.sql** – Diğer tablo tanımları.
