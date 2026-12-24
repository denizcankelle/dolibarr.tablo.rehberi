# Sistem ve Yetki Modülü

[← Ana sayfa](../README.md) · 30 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`llx_const`](#llx_const) | Program ayarları | 8 |
| [`llx_usergroup`](#llx_usergroup) | Kullanıcı grupları | 9 |
| [`llx_usergroup_user`](#llx_usergroup_user) | Gruptaki kullanıcılar | 4 |
| [`llx_user_rights`](#llx_user_rights) | Kullanıcıya verilen yetkiler | 4 |
| [`llx_usergroup_rights`](#llx_usergroup_rights) | Gruba verilen yetkiler | 4 |
| [`llx_rights_def`](#llx_rights_def) | Yetki tanımları | 11 |
| [`llx_user_param`](#llx_user_param) | Kullanıcı ayarları | 4 |
| [`llx_user_alert`](#llx_user_alert) | Kullanıcı uyarıları | 4 |
| [`llx_extrafields`](#llx_extrafields) | Ek alan tanımları | 26 |
| [`llx_events`](#llx_events) | Güvenlik günlüğü | 12 |
| [`llx_blockedlog`](#llx_blockedlog) | Değiştirilemez işlem günlüğü | 21 |
| [`llx_cronjob`](#llx_cronjob) | Zamanlanmış işler | 31 |
| [`llx_document_model`](#llx_document_model) | Belge şablonları | 7 |
| [`llx_export_model`](#llx_export_model) | Kaydedilmiş dışa aktarma şablonları | 7 |
| [`llx_import_model`](#llx_import_model) | Kaydedilmiş içe aktarma şablonları | 6 |
| [`llx_default_values`](#llx_default_values) | Liste ve formların varsayılan değerleri | 7 |
| [`llx_menu`](#llx_menu) | Menü kayıtları | 17 |
| [`llx_boxes`](#llx_boxes) | Ana sayfadaki kutular | 8 |
| [`llx_boxes_def`](#llx_boxes_def) | Kutu tanımları | 6 |
| [`llx_bookmark`](#llx_bookmark) | Yer imleri | 9 |
| [`llx_overwrite_trans`](#llx_overwrite_trans) | Özel çeviriler | 5 |
| [`llx_session`](#llx_session) | Kullanıcı oturumları | 7 |
| [`llx_oauth_token`](#llx_oauth_token) | OAuth erişim kayıtları | 11 |
| [`llx_printing`](#llx_printing) | Yazdırma kayıtları | 10 |
| [`llx_printer_receipt`](#llx_printer_receipt) | Fiş yazıcıları | 4 |
| [`llx_printer_receipt_template`](#llx_printer_receipt_template) | Fiş şablonları | 4 |
| [`llx_webhook_target`](#llx_webhook_target) | Webhook hedefleri | 17 |
| [`llx_webhook_history`](#llx_webhook_history) | Webhook gönderim geçmişi | 12 |
| [`llx_website`](#llx_website) | Web siteleri | 16 |
| [`llx_website_page`](#llx_website_page) | Web sayfaları | 20 |

## llx_const

Program ayarları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `name` | varchar | 180 | Ayarın adı |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `value` | text |  | Ayarın değeri |
| `type` | varchar | 64 | Tür |
| `visible` | tinyint |  | Görünür mü? |
| `note` | text |  | Not |
| `tms` | timestamp |  | Son değişiklik zamanı |

## llx_usergroup

Kullanıcı grupları

> Ek alanlar `llx_usergroup_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `nom` | varchar | 180 | Ad |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `fk_parent` | integer |  | Üst kaydın numarası |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `color` | varchar | 6 | Renk |
| `note` | text |  | Not |
| `model_pdf` | varchar | 255 | PDF şablonu |

## llx_usergroup_user

Gruptaki kullanıcılar

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `fk_user` | integer |  | Kullanıcı |
| `fk_usergroup` | integer |  | Kullanıcı grubu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_usergroup` | [`llx_usergroup`](#llx_usergroup) | rowid ile eşleşir |

## llx_user_rights

Kullanıcıya verilen yetkiler

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `fk_user` | integer |  | Kullanıcı |
| `fk_id` | integer |  | Yetki tanımı numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_id` | [`llx_rights_def`](#llx_rights_def) | id ile eşleşir |

## llx_usergroup_rights

Gruba verilen yetkiler

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `fk_usergroup` | integer |  | Kullanıcı grubu |
| `fk_id` | integer |  | Yetki tanımı numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_usergroup` | [`llx_usergroup`](#llx_usergroup) | rowid ile eşleşir |
| `fk_id` | [`llx_rights_def`](#llx_rights_def) | id ile eşleşir |

## llx_rights_def

Yetki tanımları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `id` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `libelle` | varchar | 255 | Ad |
| `module` | varchar | 64 | Modül |
| `module_origin` | varchar | 64 | Yetkinin geldiği modül |
| `family` | varchar | 64 | Yetki ailesi |
| `perms` | varchar | 50 | Yetki adı |
| `subperms` | varchar | 50 | Alt yetki adı |
| `type` | varchar | 1 | Tür |
| `bydefault` | tinyint |  | Varsayılan olarak verilir mi? |
| `enabled` | text |  | Etkin mi? |

## llx_user_param

Kullanıcı ayarları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fk_user` | integer |  | Kullanıcı |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `param` | varchar | 180 | Parametreler |
| `value` | text |  | Değer |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_user_alert

Kullanıcı uyarıları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `type` | integer |  | Tür |
| `fk_contact` | integer |  | Kişi |
| `fk_user` | integer |  | Kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_contact` | [`llx_socpeople`](01-cari.md#llx_socpeople) | rowid ile eşleşir |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_extrafields

Ek alan tanımları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `name` | varchar | 64 | Ad |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `elementtype` | varchar | 64 | Bağlı kaydın türü |
| `label` | varchar | 255 | Ad |
| `type` | varchar | 8 | Tür |
| `size` | varchar | 8 | Boyut |
| `fieldcomputed` | text |  | Hesaplama formülü |
| `fielddefault` | text |  | Varsayılan değer |
| `fieldunique` | integer |  | Benzersiz mi? |
| `fieldrequired` | integer |  | Zorunlu mu? |
| `perms` | varchar | 255 | Yetki adı |
| `enabled` | varchar | 255 | Etkin mi? |
| `module` | varchar | 64 | Modül |
| `pos` | integer |  | Sıra |
| `alwayseditable` | integer |  | Her zaman düzenlenebilir mi? |
| `param` | text |  | Parametreler |
| `list` | varchar | 255 | Listede görünürlüğü |
| `printable` | integer |  | Belgede yazılsın mı? |
| `totalizable` | boolean |  | Toplamı alınsın mı? |
| `langs` | varchar | 64 | Dil dosyası |
| `help` | text |  | Yardım metni |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_events

Güvenlik günlüğü

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `type` | varchar | 32 | Tür |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `dateevent` | datetime |  | Olay zamanı |
| `fk_user` | integer |  | Kullanıcı |
| `description` | varchar | 250 | Açıklama |
| `ip` | varchar | 250 | IP adresi |
| `user_agent` | varchar | 255 | Tarayıcı bilgisi |
| `fk_object` | integer |  | Bağlı kaydın numarası |
| `authentication_method` | varchar | 64 | Giriş yöntemi |
| `fk_oauth_token` | integer |  | OAuth kaydı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_oauth_token` | [`llx_oauth_token`](#llx_oauth_token) | rowid ile eşleşir |

## llx_blockedlog

Değiştirilemez işlem günlüğü

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `module_source` | varchar | 32 | Belgeyi oluşturan modül (POS gibi) |
| `pos_source` | varchar | 32 | POS terminali |
| `action` | varchar | 50 | İşlem |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `date_creation` | datetime |  | Kayıt zamanı |
| `amounts` | double | 24,8 | Kaydedilen tutar |
| `amounts_taxexcl` | double | 24,8 | KDV hariç tutar |
| `ref_object` | varchar | 255 | İlgili kaydın numarası |
| `date_object` | datetime |  | İlgili kaydın tarihi |
| `type_code` | varchar | 8 | Tür kodu |
| `user_fullname` | varchar | 255 | Kullanıcının tam adı |
| `linktype` | varchar | 16 | Bağlantı türü |
| `object_data` | mediumtext |  | Kaydın içeriği |
| `signature` | varchar | 100 | İmza |
| `element` | varchar | 50 | Bağlı kaydın türü |
| `fk_user` | integer |  | Kullanıcı |
| `fk_object` | integer |  | Bağlı kaydın numarası |
| `certified` | integer |  | Onaylı kayıt mı? |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `note` | varchar | 128 | Not |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_cronjob

Zamanlanmış işler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `datec` | datetime |  | Kayıt zamanı |
| `jobtype` | varchar | 10 | İş türü (`method` veya `command`) |
| `label` | varchar | 255 | Ad |
| `command` | varchar | 255 | Çalıştırılacak komut |
| `classesname` | varchar | 255 | Sınıf dosyası |
| `objectname` | varchar | 255 | Sınıf adı |
| `methodename` | varchar | 255 | Metot adı |
| `params` | text |  | Parametreler |
| `module_name` | varchar | 255 | Modül adı |
| `priority` | integer |  | Öncelik |
| `datelastrun` | datetime |  | Son çalışma zamanı |
| `datenextrun` | datetime |  | Sonraki çalışma zamanı |
| `datestart` | datetime |  | Başlangıç tarihi |
| `dateend` | datetime |  | Bitiş tarihi |
| `datelastresult` | datetime |  | Son sonuç zamanı |
| `lastresult` | text |  | Son sonuç kodu |
| `lastoutput` | text |  | Son çıktı |
| `unitfrequency` | varchar | 255 | Tekrar birimi |
| `frequency` | integer |  | Tekrar sıklığı |
| `maxrun` | integer |  | En çok çalışma sayısı |
| `nbrun` | integer |  | Çalışma sayısı |
| `autodelete` | integer |  | Bitince silinsin mi? |
| `status` | integer |  | Durum |
| `processing` | integer |  | Şu an çalışıyor mu? |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_mod` | integer |  | Son değiştiren kullanıcı |
| `fk_mailing` | integer |  | E-posta kampanyası |
| `note` | text |  | Not |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_mod` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_mailing` | [`llx_mailing`](15-ajanda.md#llx_mailing) | rowid ile eşleşir |

## llx_document_model

Belge şablonları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `nom` | varchar | 50 | Ad |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `type` | varchar | 64 | Tür |
| `libelle` | varchar | 255 | Ad |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `description` | text |  | Açıklama |

## llx_export_model

Kaydedilmiş dışa aktarma şablonları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `fk_user` | integer |  | Kullanıcı |
| `label` | varchar | 50 | Ad |
| `type` | varchar | 64 | Tür |
| `field` | text |  | Alan |
| `filter` | text |  | Süzgeç |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_import_model

Kaydedilmiş içe aktarma şablonları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `fk_user` | integer |  | Kullanıcı |
| `label` | varchar | 50 | Ad |
| `type` | varchar | 64 | Tür |
| `field` | text |  | Alan |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_default_values

Liste ve formların varsayılan değerleri

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `type` | varchar | 10 | Tür |
| `user_id` | integer |  | Kullanıcının numarası |
| `page` | varchar | 255 | Sayfa |
| `param` | varchar | 255 | Parametreler |
| `value` | varchar | 128 | Değer |

## llx_menu

Menü kayıtları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `menu_handler` | varchar | 16 | Menü yöneticisi |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `module` | varchar | 255 | Modül |
| `type` | varchar | 4 | Tür |
| `mainmenu` | varchar | 100 | Ana menü |
| `leftmenu` | varchar | 100 | Sol menü |
| `fk_menu` | integer |  | Üst menünün numarası |
| `position` | integer |  | Sıra |
| `url` | text |  | Web adresi |
| `target` | varchar | 100 | Hedef |
| `titre` | varchar | 255 | Başlık |
| `langs` | varchar | 100 | Dil dosyası |
| `level` | smallint |  | Esas alınan fiyat seviyesi |
| `perms` | text |  | Yetki adı |
| `enabled` | text |  | Etkin mi? |
| `tms` | timestamp |  | Son değişiklik zamanı |

## llx_boxes

Ana sayfadaki kutular

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `box_id` | integer |  | Kutu |
| `position` | smallint |  | Sıra |
| `box_order` | varchar | 3 | Kutunun sırası |
| `fk_user` | integer |  | Kullanıcı |
| `maxline` | integer |  | En çok satır sayısı |
| `params` | varchar | 255 | Parametreler |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `box_id` | [`llx_boxes_def`](#llx_boxes_def) | rowid ile eşleşir |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_boxes_def

Kutu tanımları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `file` | varchar | 200 | Dosya adı |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `fk_user` | integer |  | Kullanıcı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `note` | varchar | 130 | Not |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_bookmark

Yer imleri

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_user` | integer |  | Kullanıcı |
| `dateb` | datetime |  | Tarih |
| `url` | text |  | Web adresi |
| `target` | varchar | 16 | Hedef |
| `title` | varchar | 64 | Başlık |
| `favicon` | varchar | 24 | Simge |
| `position` | integer |  | Sıra |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_overwrite_trans

Özel çeviriler

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `lang` | varchar | 5 | Dil |
| `transkey` | varchar | 128 | Çeviri anahtarı |
| `transvalue` | text |  | Çeviri |

## llx_session

Kullanıcı oturumları

**Birincil anahtar:** `session_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `session_id` | varchar | 50 | Oturum kimliği |
| `session_variable` | text |  | Oturum verisi |
| `date_creation` | datetime |  | Kayıt zamanı |
| `last_accessed` | datetime |  | Son erişim |
| `fk_user` | integer |  | Kullanıcı |
| `remote_ip` | varchar | 64 | IP adresi |
| `user_agent` | varchar | 255 | Tarayıcı bilgisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_oauth_token

OAuth erişim kayıtları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `service` | varchar | 36 | Servis |
| `token` | text |  | Erişim anahtarı |
| `expire_at` | datetime |  | Geçerlilik bitişi |
| `state` | text |  | Durum |
| `fk_soc` | integer |  | Cari |
| `fk_user` | integer |  | Kullanıcı |
| `fk_adherent` | integer |  | Üye |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_adherent` | [`llx_adherent`](17-uyelik.md#llx_adherent) | rowid ile eşleşir |

## llx_printing

Yazdırma kayıtları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `datec` | datetime |  | Kayıt zamanı |
| `printer_name` | text |  | Yazıcı adı |
| `printer_location` | text |  | Yazdırma yolu |
| `printer_id` | varchar | 255 | Yazıcının numarası |
| `copy` | integer |  | Kopya sayısı |
| `module` | varchar | 16 | Modül |
| `driver` | varchar | 16 | Yazıcı sürücüsü |
| `userid` | integer |  | Kullanıcının numarası |

## llx_printer_receipt

Fiş yazıcıları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `name` | varchar | 128 | Ad |
| `fk_type` | integer |  | Tür kodu |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |

## llx_printer_receipt_template

Fiş şablonları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `name` | varchar | 128 | Ad |
| `template` | text |  | Şablon |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |

## llx_webhook_target

Webhook hedefleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `ref` | varchar | 128 | Belge veya kayıt numarası |
| `label` | varchar | 255 | Ad |
| `type` | integer |  | Tür |
| `description` | text |  | Açıklama |
| `note_public` | text |  | Belgede görünen not |
| `note_private` | text |  | İç not |
| `date_creation` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `status` | integer |  | Durum |
| `url` | varchar | 255 | Web adresi |
| `connection_method` | varchar | 255 | Bağlantı yöntemi |
| `trigger_codes` | text |  | Tetikleyici kodları |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_webhook_history

Webhook gönderim geçmişi

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `trigger_code` | varchar | 128 | Tetikleyici kodu |
| `trigger_data` | text |  | Gönderilen veri |
| `fk_target` | integer |  | Hedef kaydın numarası |
| `url` | varchar | 255 | Web adresi |
| `error_message` | text |  | Hata mesajı |
| `note_private` | text |  | İç not |
| `date_creation` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `status` | integer |  | Durum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_website

Web siteleri

> Ek alanlar `llx_website_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `type_container` | varchar | 16 | Sayfa tipi |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `ref` | varchar | 128 | Belge veya kayıt numarası |
| `description` | varchar | 255 | Açıklama |
| `lang` | varchar | 8 | Dil |
| `status` | integer |  | Durum |
| `virtualhost` | varchar | 255 | Sitenin adresi |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `date_creation` | datetime |  | Kayıt zamanı |
| `position` | integer |  | Sıra |
| `pageviews_month` | bigint |  | Bu ayki görüntülenme |
| `pageviews_total` | bigint |  | Toplam görüntülenme |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_website_page

Web sayfaları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_website` | integer |  | Web sitesi |
| `type_container` | varchar | 16 | Sayfa tipi |
| `pageurl` | varchar | 255 | Sayfa adresi |
| `title` | varchar | 255 | Başlık |
| `description` | varchar | 255 | Açıklama |
| `image` | varchar | 255 | Resim |
| `keywords` | varchar | 255 | Anahtar kelimeler |
| `lang` | varchar | 6 | Dil |
| `fk_page` | integer |  | Üst sayfanın numarası |
| `content` | mediumtext |  | İçerik |
| `status` | integer |  | Durum |
| `grabbed_from` | varchar | 255 | Sayfanın alındığı adres |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `date_creation` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `object_type` | varchar | 255 | Bağlı kaydın türü |
| `fk_object` | varchar | 255 | Bağlı kaydın numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_website` | [`llx_website`](#llx_website) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
