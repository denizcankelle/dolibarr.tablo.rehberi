# Hazır Raporlar

[← Ana sayfa](../../README.md)

| Rapor | Ne gösterir |
|---|---|
| [Müşteri yaşlandırma](01-musteri-yaslandirma.sql) | Açık faturaların vadeye göre 30/60/90 gün dağılımı |
| [Tedarikçi borçları](02-tedarikci-borclari.sql) | Ödenmemiş tedarikçi faturaları ve kalan tutarları |
| [Stok durumu](03-stok-durumu.sql) | Depo bazında miktar ve ortalama maliyetle değer |
| [Kritik stoklar](04-kritik-stok.sql) | Uyarı seviyesinin altına inen ürünler |
| [Açık müşteri siparişleri](05-acik-siparisler.sql) | Tamamı sevk edilmemiş sipariş satırları |
| [Aylık satış](06-aylik-satis.sql) | İadeler düşülmüş aylık satış |
| [En çok satan ürünler](07-en-cok-satan-urunler.sql) | Ürün bazında miktar, tutar ve brüt kâr |
| [Hareketsiz stoklar](08-hareketsiz-stok.sql) | 180 gündür çıkışı olmayan stoklar |
| [Banka ve kasa bakiyeleri](09-banka-bakiyeleri.sql) | Hesapların güncel bakiyesi |
| [Mizan](10-mizan.sql) | Muhasebe defterinden hesap bazında borç, alacak ve bakiye |
| [KDV özeti](11-kdv-ozeti.sql) | Satış ve alış faturalarında oran bazında matrah ve KDV |
| [Açık üretim emirleri](12-uretim-emirleri.sql) | Planlanan ve üretilen miktar |
| [Faturalanmamış sevkiyatlar](13-faturalanmamis-sevkiyatlar.sql) | Onaylı ama faturalanmamış sevkiyatlar |
| [Satış temsilcisi cirosu](14-satis-temsilcisi-cirosu.sql) | Müşteriye atanmış temsilci bazında satış |
| [Açık satınalma siparişleri](15-acik-satinalma-siparisleri.sql) | Teslim alınması bitmemiş tedarikçi siparişleri |
| [Açık teklifler](16-acik-teklifler.sql) | Onaylı ve cevap bekleyen teklifler |
| [Müşteri ekstresi](17-musteri-ekstresi.sql) | Faturalar ve tahsilatlar, yürüyen bakiyeyle |
| [Süresi biten hizmetler](18-biten-hizmet-sozlesmeleri.sql) | Bitiş tarihi yaklaşan veya geçen açık sözleşme satırları |
| [Proje zamanı](19-proje-zamani.sql) | Görev bazında planlanan ve harcanan saat |
| [Masraf raporları](20-masraf-raporlari.sql) | Çalışan bazında onaylanan ve ödenen masraflar |
| [Açık destek talepleri](21-acik-destek-talepleri.sql) | Kapanmamış talepler ve bekleme süresi |

## Çalıştırmadan önce

- Sorgular **MySQL 8** ve **MariaDB 10.2** veya üstü içindir.
- Tablo ön ekiniz `llx_` değilse sorgulardaki ön eki değiştirin.
- `entity = 1` ilk şirkettir; çok şirketli kurulumda kendi numaranızı yazın.
- Tarihleri sorgunun içinden değiştirin.
- Sorgular Dolibarr'ın yetki kurallarını uygulamaz. Yalnızca okuma yetkisi olan bir veritabanı kullanıcısı kullanın.
