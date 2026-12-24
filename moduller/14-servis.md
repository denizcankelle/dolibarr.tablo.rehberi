# Servis ve Destek Modülü

[← Ana sayfa](../README.md) · 6 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`llx_fichinter`](#llx_fichinter) | Servis müdahale fişleri | 30 |
| [`llx_fichinterdet`](#llx_fichinterdet) | Servis müdahalesinin satırları | 10 |
| [`llx_fichinter_rec`](#llx_fichinter_rec) | Yinelenen müdahale şablonları | 21 |
| [`llx_fichinterdet_rec`](#llx_fichinterdet_rec) | Yinelenen müdahale şablonunun satırları | 36 |
| [`llx_ticket`](#llx_ticket) | Destek kayıtları | 37 |
| [`llx_knowledgemanagement_knowledgerecord`](#llx_knowledgemanagement_knowledgerecord) | Bilgi bankası kayıtları | 18 |

## llx_fichinter

Servis müdahale fişleri

> Ek alanlar `llx_fichinter_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_soc` | integer |  | Cari |
| `fk_projet` | integer |  | Proje |
| `fk_contrat` | integer |  | Sözleşme |
| `ref` | varchar | 30 | Belge veya kayıt numarası |
| `ref_ext` | varchar | 255 | Dış sistemdeki numarası |
| `ref_client` | varchar | 255 | Müşterinin numarası |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `datec` | datetime |  | Kayıt zamanı |
| `date_valid` | datetime |  | Onay tarihi |
| `datei` | date |  | Müdahale tarihi |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `fk_user_valid` | integer |  | Onaylayan kullanıcı |
| `fk_statut` | smallint |  | Durum (0 taslak, 1 onaylı, 2 faturalandı, 3 kapandı, 9 iptal) |
| `dateo` | date |  | İşlem tarihi |
| `datee` | date |  | Bitiş tarihi |
| `datet` | date |  | Bitiş tarihi |
| `duree` | real |  | Süre (saniye) |
| `description` | text |  | Açıklama |
| `signed_status` | smallint |  | İmza durumu |
| `online_sign_ip` | varchar | 48 | Çevrim içi imzanın IP adresi |
| `online_sign_name` | varchar | 64 | Çevrim içi imzalayanın adı |
| `note_private` | text |  | İç not |
| `note_public` | text |  | Belgede görünen not |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `last_main_doc` | varchar | 255 | Son oluşturulan belge dosyası |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | rowid ile eşleşir |
| `fk_contrat` | [`llx_contrat`](04-satis.md#llx_contrat) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_fichinterdet

Servis müdahalesinin satırları

> Ek alanlar `llx_fichinterdet_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_fichinter` | integer |  | Servis müdahalesi |
| `fk_parent_line` | integer |  | Bağlı olduğu üst satır |
| `special_code` | integer |  | Özel satır kodu |
| `product_type` | integer |  | Satır türü (0 ürün, 1 hizmet) |
| `date` | datetime |  | Tarih |
| `description` | text |  | Açıklama |
| `duree` | integer |  | Süre (saniye) |
| `rang` | integer |  | Satır sırası |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_fichinter` | [`llx_fichinter`](#llx_fichinter) | rowid ile eşleşir |

## llx_fichinter_rec

Yinelenen müdahale şablonları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `title` | varchar | 50 | Başlık |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `fk_soc` | integer |  | Cari |
| `datec` | datetime |  | Kayıt zamanı |
| `fk_contrat` | integer |  | Sözleşme |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_projet` | integer |  | Proje |
| `duree` | real |  | Süre (saniye) |
| `description` | text |  | Açıklama |
| `modelpdf` | varchar | 255 | PDF şablonu |
| `note_private` | text |  | İç not |
| `note_public` | text |  | Belgede görünen not |
| `frequency` | integer |  | Tekrar sıklığı |
| `unit_frequency` | varchar | 2 | Tekrar birimi (gün, ay, yıl) |
| `date_when` | datetime |  | Sonraki üretim tarihi |
| `date_last_gen` | datetime |  | Son üretim tarihi |
| `nb_gen_done` | integer |  | Üretilen belge sayısı |
| `nb_gen_max` | integer |  | En çok üretilecek belge sayısı |
| `auto_validate` | integer |  | Üretilen belge onaylansın mı? |
| `status` | smallint |  | Durum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `fk_contrat` | [`llx_contrat`](04-satis.md#llx_contrat) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | rowid ile eşleşir |

## llx_fichinterdet_rec

Yinelenen müdahale şablonunun satırları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_fichinter` | integer |  | Yinelenen müdahale şablonu numarası |
| `date` | datetime |  | Tarih |
| `description` | text |  | Açıklama |
| `duree` | integer |  | Süre (saniye) |
| `rang` | integer |  | Satır sırası |
| `total_ht` | double | 24,8 | KDV hariç toplam |
| `subprice` | double | 24,8 | KDV hariç birim fiyat |
| `subprice_ttc` | double | 24,8 | KDV dahil birim fiyat |
| `fk_parent_line` | integer |  | Bağlı olduğu üst satır |
| `fk_product` | integer |  | Ürün |
| `label` | varchar | 255 | Ad |
| `tva_tx` | double | 6,3 | KDV oranı |
| `localtax1_tx` | double | 6,3 | Yerel vergi 1 oranı |
| `localtax1_type` | varchar | 1 | Yerel vergi 1 türü |
| `localtax2_tx` | double | 6,3 | Yerel vergi 2 oranı |
| `localtax2_type` | varchar | 1 | Yerel vergi 2 türü |
| `qty` | double |  | Miktar |
| `remise_percent` | double |  | İskonto yüzdesi |
| `fk_remise_except` | integer |  | Uygulanan iskonto |
| `price` | double | 24,8 | Fiyat |
| `total_tva` | double | 24,8 | Toplam KDV |
| `total_localtax1` | double | 24,8 | Toplam yerel vergi 1 |
| `total_localtax2` | double | 24,8 | Toplam yerel vergi 2 |
| `total_ttc` | double | 24,8 | KDV dahil toplam |
| `product_type` | integer |  | Satır türü (0 ürün, 1 hizmet) |
| `date_start` | datetime |  | Başlangıç tarihi |
| `date_end` | datetime |  | Bitiş tarihi |
| `info_bits` | integer |  | Fransa'ya özgü KDV işareti |
| `buy_price_ht` | double | 24,8 | KDV hariç alış veya maliyet fiyatı |
| `fk_product_fournisseur_price` | integer |  | Tedarikçi fiyatı |
| `fk_code_ventilation` | integer |  | Satırın bağlandığı muhasebe hesabı |
| `special_code` | integer |  | Özel satır kodu |
| `fk_unit` | integer |  | Ölçü birimi |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_fichinter` | [`llx_fichinter_rec`](#llx_fichinter_rec) | rowid ile eşleşir |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | rowid ile eşleşir |
| `fk_remise_except` | [`llx_societe_remise_except`](01-cari.md#llx_societe_remise_except) | rowid ile eşleşir |
| `fk_product_fournisseur_price` | [`llx_product_fournisseur_price`](02-urun.md#llx_product_fournisseur_price) | rowid ile eşleşir |
| `fk_code_ventilation` | [`llx_accounting_account`](09-muhasebe.md#llx_accounting_account) | rowid ile eşleşir |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | rowid ile eşleşir |

## llx_ticket

Destek kayıtları

> Ek alanlar `llx_ticket_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `ref` | varchar | 128 | Belge veya kayıt numarası |
| `track_id` | varchar | 128 | İzleme kimliği |
| `fk_soc` | integer |  | Cari |
| `fk_project` | integer |  | Proje |
| `fk_contract` | integer |  | Sözleşme |
| `origin_email` | varchar | 128 | Kaydı açan e-posta |
| `fk_user_create` | integer |  | Kaydı açan kullanıcı |
| `fk_user_assign` | integer |  | Atanan kullanıcı |
| `subject` | varchar | 255 | Konu |
| `message` | mediumtext |  | Mesaj |
| `fk_statut` | integer |  | Durum (0 okunmadı, 1 okundu, 2 atandı, 3 işlemde, 5 bilgi bekliyor, 7 beklemede, 8 kapandı, 9 iptal) |
| `note_public` | text |  | Belgede görünen not |
| `note_private` | text |  | İç not |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `resolution` | integer |  | Çözüm |
| `progress` | integer |  | İlerleme yüzdesi |
| `timing` | varchar | 20 | Harcanan süre |
| `type_code` | varchar | 32 | Tür kodu |
| `category_code` | varchar | 32 | Kategori kodu |
| `severity_code` | varchar | 32 | Önem derecesi kodu |
| `datec` | datetime |  | Kayıt zamanı |
| `date_read` | datetime |  | İlk okunma tarihi |
| `date_last_msg_sent` | datetime |  | Son mesaj tarihi |
| `date_close` | datetime |  | Kapanış tarihi |
| `notify_tiers_at_create` | tinyint |  | Açılışta cariye haber verilsin mi? |
| `email_msgid` | varchar | 255 | E-posta mesaj kimliği |
| `email_date` | datetime |  | E-posta tarihi |
| `ip` | varchar | 250 | IP adresi |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `last_main_doc` | varchar | 255 | Son oluşturulan belge dosyası |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |
| `barcode` | varchar | 255 | Barkod |
| `fk_barcode_type` | integer |  | Barkod tipi |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `fk_project` | [`llx_projet`](13-proje.md#llx_projet) | rowid ile eşleşir |
| `fk_contract` | [`llx_contrat`](04-satis.md#llx_contrat) | rowid ile eşleşir |
| `fk_user_create` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_assign` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_barcode_type` | [`llx_c_barcode_type`](19-sozluk.md#llx_c_barcode_type) | rowid ile eşleşir |

## llx_knowledgemanagement_knowledgerecord

Bilgi bankası kayıtları

> Ek alanlar `llx_knowledgemanagement_knowledgerecord_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `ref` | varchar | 128 | Belge veya kayıt numarası |
| `date_creation` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `last_main_doc` | varchar | 255 | Son oluşturulan belge dosyası |
| `lang` | varchar | 6 | Dil |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `fk_user_valid` | integer |  | Onaylayan kullanıcı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `question` | text |  | Soru |
| `answer` | longtext |  | Cevap |
| `url` | varchar | 255 | Web adresi |
| `fk_ticket` | integer |  | Destek kaydı |
| `fk_c_ticket_category` | integer |  | Destek kaydı kategorisi |
| `status` | integer |  | Durum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_ticket` | [`llx_ticket`](#llx_ticket) | rowid ile eşleşir |
| `fk_c_ticket_category` | [`llx_c_ticket_category`](19-sozluk.md#llx_c_ticket_category) | rowid ile eşleşir |
