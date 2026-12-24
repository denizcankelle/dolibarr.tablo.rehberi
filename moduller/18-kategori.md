# Kategori ve Bağlantılar Modülü

[← Ana sayfa](../README.md) · 27 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`llx_categorie`](#llx_categorie) | Etiketler ve kategoriler | 17 |
| [`llx_categorie_lang`](#llx_categorie_lang) | Kategori çevirileri | 5 |
| [`llx_categorie_product`](#llx_categorie_product) | Ürünün kategorileri | 3 |
| [`llx_categorie_societe`](#llx_categorie_societe) | Müşterinin kategorileri | 3 |
| [`llx_categorie_fournisseur`](#llx_categorie_fournisseur) | Tedarikçinin kategorileri | 3 |
| [`llx_categorie_contact`](#llx_categorie_contact) | Kişinin kategorileri | 3 |
| [`llx_categorie_member`](#llx_categorie_member) | Üyenin kategorileri | 3 |
| [`llx_categorie_project`](#llx_categorie_project) | Projenin kategorileri | 3 |
| [`llx_categorie_user`](#llx_categorie_user) | Kullanıcının kategorileri | 3 |
| [`llx_categorie_account`](#llx_categorie_account) | Banka hesabının kategorileri | 3 |
| [`llx_categorie_warehouse`](#llx_categorie_warehouse) | Deponun kategorileri | 3 |
| [`llx_categorie_actioncomm`](#llx_categorie_actioncomm) | Olayın kategorileri | 3 |
| [`llx_categorie_ticket`](#llx_categorie_ticket) | Destek kaydının kategorileri | 3 |
| [`llx_categorie_order`](#llx_categorie_order) | Müşteri siparişinin kategorileri | 3 |
| [`llx_categorie_invoice`](#llx_categorie_invoice) | Müşteri faturasının kategorileri | 3 |
| [`llx_categorie_supplier_order`](#llx_categorie_supplier_order) | Satınalma siparişinin kategorileri | 3 |
| [`llx_categorie_supplier_invoice`](#llx_categorie_supplier_invoice) | Tedarikçi faturasının kategorileri | 3 |
| [`llx_categorie_website_page`](#llx_categorie_website_page) | Web sayfasının kategorileri | 3 |
| [`llx_categorie_knowledgemanagement`](#llx_categorie_knowledgemanagement) | Bilgi kaydının kategorileri | 3 |
| [`llx_element_element`](#llx_element_element) | Belgeler arası bağlantılar (sipariş, sevkiyat, fatura) | 6 |
| [`llx_element_contact`](#llx_element_contact) | Belge ve projelerin ilgili kişileri | 6 |
| [`llx_element_categorie`](#llx_element_categorie) | Genel kategori bağlantıları | 4 |
| [`llx_links`](#llx_links) | Kayıtlara eklenen web bağlantıları | 8 |
| [`llx_ecm_directories`](#llx_ecm_directories) | Belge klasörleri | 14 |
| [`llx_ecm_files`](#llx_ecm_files) | Belge dosyaları | 24 |
| [`llx_onlinesignature`](#llx_onlinesignature) | Çevrim içi imzalar | 8 |
| [`llx_object_lang`](#llx_object_lang) | Diğer kayıtların çevirileri | 7 |

## llx_categorie

Etiketler ve kategoriler

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `fk_parent` | integer |  | Üst kaydın numarası |
| `label` | varchar | 180 | Ad |
| `ref_ext` | varchar | 255 | Dış sistemdeki numarası |
| `type` | integer |  | Kategori türü (0 ürün, 1 tedarikçi, 2 müşteri, 3 üye, 4 kişi, 5 banka hesabı, 6 proje, 7 kullanıcı) |
| `description` | text |  | Açıklama |
| `color` | varchar | 8 | Renk |
| `fk_soc` | integer |  | Cari |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |
| `date_creation` | datetime |  | Kayıt zamanı |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `visible` | tinyint |  | Görünür mü? |
| `position` | integer |  | Sıra |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_categorie_lang

Kategori çevirileri

> Ek alanlar `llx_categorie_lang_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_category` | integer |  | Kategorinin numarası |
| `lang` | varchar | 5 | Dil |
| `label` | varchar | 255 | Ad |
| `description` | text |  | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_category` | [`llx_categorie`](#llx_categorie) | rowid ile eşleşir |

## llx_categorie_product

Ürünün kategorileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fk_categorie` | integer |  | Kategori |
| `fk_product` | integer |  | Ürün |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | rowid ile eşleşir |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | rowid ile eşleşir |

## llx_categorie_societe

Müşterinin kategorileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fk_categorie` | integer |  | Kategori |
| `fk_soc` | integer |  | Cari |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | rowid ile eşleşir |
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |

## llx_categorie_fournisseur

Tedarikçinin kategorileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fk_categorie` | integer |  | Kategori |
| `fk_soc` | integer |  | Cari |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | rowid ile eşleşir |
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |

## llx_categorie_contact

Kişinin kategorileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fk_categorie` | integer |  | Kategori |
| `fk_socpeople` | integer |  | Kişi |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | rowid ile eşleşir |
| `fk_socpeople` | [`llx_socpeople`](01-cari.md#llx_socpeople) | rowid ile eşleşir |

## llx_categorie_member

Üyenin kategorileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fk_categorie` | integer |  | Kategori |
| `fk_member` | integer |  | Üye |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | rowid ile eşleşir |
| `fk_member` | [`llx_adherent`](17-uyelik.md#llx_adherent) | rowid ile eşleşir |

## llx_categorie_project

Projenin kategorileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fk_categorie` | integer |  | Kategori |
| `fk_project` | integer |  | Proje |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | rowid ile eşleşir |
| `fk_project` | [`llx_projet`](13-proje.md#llx_projet) | rowid ile eşleşir |

## llx_categorie_user

Kullanıcının kategorileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fk_categorie` | integer |  | Kategori |
| `fk_user` | integer |  | Kullanıcı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | rowid ile eşleşir |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_categorie_account

Banka hesabının kategorileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fk_categorie` | integer |  | Kategori |
| `fk_account` | integer |  | Banka hesabı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | rowid ile eşleşir |
| `fk_account` | [`llx_bank_account`](08-banka.md#llx_bank_account) | rowid ile eşleşir |

## llx_categorie_warehouse

Deponun kategorileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fk_categorie` | integer |  | Kategori |
| `fk_warehouse` | integer |  | Depo |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | rowid ile eşleşir |
| `fk_warehouse` | [`llx_entrepot`](03-stok.md#llx_entrepot) | rowid ile eşleşir |

## llx_categorie_actioncomm

Olayın kategorileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fk_categorie` | integer |  | Kategori |
| `fk_actioncomm` | integer |  | Ajanda olayı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | rowid ile eşleşir |
| `fk_actioncomm` | [`llx_actioncomm`](15-ajanda.md#llx_actioncomm) | id ile eşleşir |

## llx_categorie_ticket

Destek kaydının kategorileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fk_categorie` | integer |  | Kategori |
| `fk_ticket` | integer |  | Destek kaydı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | rowid ile eşleşir |
| `fk_ticket` | [`llx_ticket`](14-servis.md#llx_ticket) | rowid ile eşleşir |

## llx_categorie_order

Müşteri siparişinin kategorileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fk_categorie` | integer |  | Kategori |
| `fk_order` | integer |  | Müşteri siparişinin numarası |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | rowid ile eşleşir |
| `fk_order` | [`llx_commande`](04-satis.md#llx_commande) | rowid ile eşleşir |

## llx_categorie_invoice

Müşteri faturasının kategorileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fk_categorie` | integer |  | Kategori |
| `fk_invoice` | integer |  | Müşteri faturası |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | rowid ile eşleşir |
| `fk_invoice` | [`llx_facture`](06-satis-fatura.md#llx_facture) | rowid ile eşleşir |

## llx_categorie_supplier_order

Satınalma siparişinin kategorileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fk_categorie` | integer |  | Kategori |
| `fk_supplier_order` | integer |  | Satınalma siparişi |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | rowid ile eşleşir |
| `fk_supplier_order` | [`llx_commande_fournisseur`](07-satinalma.md#llx_commande_fournisseur) | rowid ile eşleşir |

## llx_categorie_supplier_invoice

Tedarikçi faturasının kategorileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fk_categorie` | integer |  | Kategori |
| `fk_supplier_invoice` | integer |  | Tedarikçi faturası |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | rowid ile eşleşir |
| `fk_supplier_invoice` | [`llx_facture_fourn`](07-satinalma.md#llx_facture_fourn) | rowid ile eşleşir |

## llx_categorie_website_page

Web sayfasının kategorileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fk_categorie` | integer |  | Kategori |
| `fk_website_page` | integer |  | Web sayfası |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | rowid ile eşleşir |
| `fk_website_page` | [`llx_website_page`](20-sistem.md#llx_website_page) | rowid ile eşleşir |

## llx_categorie_knowledgemanagement

Bilgi kaydının kategorileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fk_categorie` | integer |  | Kategori |
| `fk_knowledgemanagement` | integer |  | Bilgi kaydının numarası |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | rowid ile eşleşir |
| `fk_knowledgemanagement` | [`llx_knowledgemanagement_knowledgerecord`](14-servis.md#llx_knowledgemanagement_knowledgerecord) | rowid ile eşleşir |

## llx_element_element

Belgeler arası bağlantılar (sipariş, sevkiyat, fatura)

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_source` | integer |  | Kaynak kaydın numarası |
| `sourcetype` | varchar | 64 | Kaynak kaydın türü |
| `fk_target` | integer |  | Hedef kaydın numarası |
| `targettype` | varchar | 64 | Hedef kaydın türü |
| `relationtype` | varchar | 64 | Bağlantı türü |

## llx_element_contact

Belge ve projelerin ilgili kişileri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `datecreate` | datetime |  | Kayıt zamanı |
| `statut` | smallint |  | Durum (4 etkin, 5 pasif) |
| `element_id` | int |  | Belgenin veya projenin numarası |
| `fk_c_type_contact` | int |  | İlgili kişinin rolü |
| `fk_socpeople` | integer |  | Kişi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_c_type_contact` | [`llx_c_type_contact`](19-sozluk.md#llx_c_type_contact) | rowid ile eşleşir |
| `fk_socpeople` | [`llx_socpeople`](01-cari.md#llx_socpeople) | rowid ile eşleşir |

## llx_element_categorie

Genel kategori bağlantıları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_categorie` | integer |  | Kategori |
| `fk_element` | integer |  | Bağlı kaydın numarası |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | rowid ile eşleşir |

## llx_links

Kayıtlara eklenen web bağlantıları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `datea` | datetime |  | Eklenme zamanı |
| `url` | varchar | 255 | Web adresi |
| `label` | varchar | 255 | Ad |
| `objecttype` | varchar | 255 | Bağlı kaydın türü |
| `objectid` | integer |  | Bağlı kaydın numarası |
| `share` | varchar | 128 | Paylaşım kodu |

## llx_ecm_directories

Belge klasörleri

> Ek alanlar `llx_ecm_directories_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `label` | varchar | 64 | Ad |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `fk_parent` | integer |  | Üst kaydın numarası |
| `description` | varchar | 255 | Açıklama |
| `cachenbofdoc` | integer |  | Klasördeki belge sayısı |
| `fullpath` | varchar | 750 | Tam yol |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |
| `date_c` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_c` | integer |  | Kaydı açan kullanıcı |
| `fk_user_m` | integer |  | Son değiştiren kullanıcı |
| `note_private` | text |  | İç not |
| `note_public` | text |  | Belgede görünen not |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_c` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_m` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_ecm_files

Belge dosyaları

> Ek alanlar `llx_ecm_files_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `ref` | varchar | 128 | Belge veya kayıt numarası |
| `label` | varchar | 128 | Ad |
| `share` | varchar | 128 | Paylaşım kodu |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `filepath` | varchar | 255 | Dosya yolu |
| `filename` | varchar | 255 | Dosya adı |
| `src_object_type` | varchar | 64 | Bağlı kaydın türü |
| `src_object_id` | integer |  | Bağlı kaydın numarası |
| `description` | varchar | 255 | Açıklama |
| `keywords` | varchar | 750 | Anahtar kelimeler |
| `content` | text |  | İçerik |
| `cover` | varchar | 32 | Ana dosya mı? |
| `position` | integer |  | Sıra |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |
| `date_c` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_c` | integer |  | Kaydı açan kullanıcı |
| `fk_user_m` | integer |  | Son değiştiren kullanıcı |
| `note_private` | text |  | İç not |
| `note_public` | text |  | Belgede görünen not |
| `geolat` | double | 24,8 | Enlem |
| `geolong` | double | 24,8 | Boylam |
| `geopoint` | point |  | Konum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_c` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_m` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_onlinesignature

Çevrim içi imzalar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `object_type` | varchar | 32 | Bağlı kaydın türü |
| `object_id` | integer |  | Bağlı kaydın numarası |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `name` | varchar | 255 | Ad |
| `ip` | varchar | 128 | IP adresi |

## llx_object_lang

Diğer kayıtların çevirileri

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_object` | integer |  | Bağlı kaydın numarası |
| `type_object` | varchar | 32 | Kaydın türü |
| `property` | varchar | 32 | Çevrilen alan |
| `lang` | varchar | 5 | Dil |
| `value` | text |  | Değer |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
