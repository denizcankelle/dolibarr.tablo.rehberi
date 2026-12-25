[English](en/README.md)

# Dolibarr Tablo Rehberi

Açık kaynaklı Dolibarr ERP ve CRM programının veritabanı (MySQL, MariaDB) için modüllere ayrılmış Türkçe başvuru kaynağı. 314 tablo ve 4.715 alan; tipleri, açıklamaları, kodları ve ilişkileriyle burada. Sürüm 24'e göre hazırlandı.

> **Not:** Açıklamalar yapay zekâ yardımıyla hazırlanmıştır. Bu proje resmî doküman değildir ve hata içerebilir. Tablolar sürüme ve açık modüllere göre değişir. Kullanmadan önce kendi veritabanınızda kontrol edin.

**[Tablo, alan veya hazır sorgu arayın](https://denizcankelle.github.io/dolibarr.tablo.rehberi/)** (telefonda da çalışır).

## Modüller

| Modül | Tablo sayısı |
|---|---|
| [Cari Hesaplar ve Kişiler](moduller/01-cari.md) | 11 |
| [Ürün ve Hizmetler](moduller/02-urun.md) | 17 |
| [Stok ve Depo](moduller/03-stok.md) | 10 |
| [Teklif ve Satış Siparişi](moduller/04-satis.md) | 7 |
| [Sevkiyat ve Teslimat](moduller/05-sevkiyat.md) | 6 |
| [Müşteri Faturaları](moduller/06-satis-fatura.md) | 11 |
| [Satınalma](moduller/07-satinalma.md) | 13 |
| [Banka ve Kasa](moduller/08-banka.md) | 11 |
| [Muhasebe](moduller/09-muhasebe.md) | 20 |
| [Vergi, Masraf ve Borçlar](moduller/10-vergi-gider.md) | 17 |
| [Duran Varlık](moduller/11-varlik.md) | 7 |
| [Üretim](moduller/12-uretim.md) | 7 |
| [Proje ve Kaynak](moduller/13-proje.md) | 5 |
| [Servis ve Destek](moduller/14-servis.md) | 6 |
| [Ajanda ve İletişim](moduller/15-ajanda.md) | 21 |
| [İnsan Kaynakları](moduller/16-ik.md) | 19 |
| [Üyelik, Etkinlik ve Ortaklık](moduller/17-uyelik.md) | 6 |
| [Kategori ve Bağlantılar](moduller/18-kategori.md) | 27 |
| [Sözlük (Tanım) Tabloları](moduller/19-sozluk.md) | 63 |
| [Sistem ve Yetki](moduller/20-sistem.md) | 30 |

## Diğer dosyalar

- [Bütün tabloların listesi](https://denizcankelle.github.io/dolibarr.tablo.rehberi/tablolar.html): her tablo için ayrı sayfa
- [Hızlı başlangıç: en çok kullanılan tablolar, temel kavramlar ve kodlar](dolibarr/tablolar.md)
- [Hazır raporlar](dolibarr/raporlar/README.md): müşteri yaşlandırma, tedarikçi borçları, stok, kritik stok, açık siparişler, satış, kâr, banka, mizan, KDV, üretim, faturalanmamış sevkiyat, satış temsilcisi, teklif, müşteri ekstresi, sözleşme, proje, masraf, destek
- [Tablo ilişki şeması](dolibarr/iliski-semasi.md) ([sitede görün](https://denizcankelle.github.io/erp.tablo.rehberi/sema/dolibarr.html))
- [Sık yapılan hatalar](dolibarr/sik-yapilan-hatalar.md)
- [Kendi sisteminizle doğrulama](dogrulama/README.md)
- [Sürüm ve değişiklikler](DEGISIKLIKLER.md)

Bütün programlarda birden arama ve tablo karşılıkları: [ERP Tablo Rehberi](https://denizcankelle.github.io/erp.tablo.rehberi/)

Claude gibi yapay zekâ araçları tablo ve alan adlarını doğrudan bu rehberden okuyabilir: [yapay zekâ bağlantısı (MCP)](https://github.com/denizcankelle/erp.tablo.rehberi/blob/main/mcp/README.md)

## Okuma notları

- **Tablo ön eki:** kurulumunuzda `llx_` yerine başka bir ön ek olabilir. Arama sayfasına kendi ön ekinizi yazınca hazır sorgular ona göre değişir.
- **Ek alan tabloları:** adı `_extrafields` ile biten tablolar ayrıca yazılmadı; içlerinde şirketinizin eklediği alanlar vardır.
- **Alınmayanlar:** yapay zekâ günlükleri, tıkla ara ve Zapier tabloları ile dışarıdan yüklenen modüllerin tabloları.
- **PostgreSQL:** tablo ve alan adları aynıdır, tipler ve tarih işlevleri değişir.
- Örnek sorgular yalnızca okuma yapar.

## Nasıl hazırlandı?

Tablo, alan, tip ve yabancı anahtarlar Dolibarr'ın kurulum dosyalarından (SQL) bir betikle okundu. Durum ve tür kodları programın kaynak kodundaki sabitlerle karşılaştırıldı. Açıklamalar bu rehber için yazıldı. Hazır raporlar, resmî kurulum dosyalarıyla kurulan boş bir MariaDB veritabanında uydurma veriyle çalıştırıldı ve sonuçlar elle hesaplanan değerlerle karşılaştırıldı.

## Kaynaklar

- [Dolibarr/dolibarr](https://github.com/Dolibarr/dolibarr), `24.0` dalı (24.0.5), GNU GPL v3 veya sonrası

Yalnızca ad, tip, kod ve ilişki gibi olgular alındı. Kaynaktan kod, açıklama metni veya çeviri kopyalanmadı.

## Katkı

Eksik veya hatalı bir açıklama görürseniz [düzeltme formunu](https://github.com/denizcankelle/dolibarr.tablo.rehberi/issues/new?template=aciklama-duzeltme.yml) doldurun ya da Pull Request açın. Gerçek şirket verisi, şifre veya bağlantı bilgisi paylaşmayın. Modül sayfalarını veya raporları değiştirdikten sonra `python arac/veri_uret.py`, `python arac/en_uret.py`, `python arac/sayfa_uret.py` ve `python arac/denetle.py` komutlarını sırayla çalıştırın; aynı denetim GitHub'da da kendiliğinden yapılır.

## Lisans

[Apache 2.0](LICENSE). Bildirimler [NOTICE](NOTICE) dosyasındadır.

Dolibarr, Dolibarr Foundation'ın markasıdır. Bu proje Dolibarr Foundation ile bağlantılı değildir.
