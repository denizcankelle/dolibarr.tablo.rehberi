# Cari Hesaplar ve Kişiler Modülü

[← Ana sayfa](../README.md) · 11 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`llx_societe`](#llx_societe) | Cari kartlar (müşteri, tedarikçi, aday) | 95 |
| [`llx_socpeople`](#llx_socpeople) | Kişiler ve teslim adresleri | 42 |
| [`llx_societe_contacts`](#llx_societe_contacts) | Carinin varsayılan ilgili kişileri | 8 |
| [`llx_societe_commerciaux`](#llx_societe_commerciaux) | Cariyle ilgilenen satış temsilcileri | 4 |
| [`llx_societe_account`](#llx_societe_account) | Carinin portal ve ödeme sistemi hesapları | 19 |
| [`llx_societe_rib`](#llx_societe_rib) | Carinin banka hesapları ve kartları | 42 |
| [`llx_societe_remise`](#llx_societe_remise) | Cariye verilen genel iskonto geçmişi | 8 |
| [`llx_societe_remise_supplier`](#llx_societe_remise_supplier) | Tedarikçiden alınan genel iskonto geçmişi | 8 |
| [`llx_societe_remise_except`](#llx_societe_remise_except) | Avans ve alacak dekontundan doğan iskontolar | 29 |
| [`llx_societe_prices`](#llx_societe_prices) | Carinin fiyat seviyesi geçmişi | 6 |
| [`llx_societe_perentity`](#llx_societe_perentity) | Carinin şirkete özel muhasebe hesapları | 15 |

## llx_societe

Cari kartlar (müşteri, tedarikçi, aday)

> Ek alanlar `llx_societe_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `nom` | varchar | 128 | Cari adı |
| `name_alias` | varchar | 128 | Diğer adı |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `ref_ext` | varchar | 255 | Dış sistemdeki numarası |
| `statut` | tinyint |  | Durum (kullanım dışı, `status` alanını kullanın) |
| `parent` | integer |  | Bağlı olduğu ana cari |
| `status` | tinyint |  | Durum (1 aktif, 0 kapalı) |
| `code_client` | varchar | 24 | Müşteri kodu |
| `code_fournisseur` | varchar | 24 | Tedarikçi kodu |
| `accountancy_code_customer_general` | varchar | 32 | Müşteri ana muhasebe hesabı |
| `code_compta` | varchar | 32 | Müşteri muhasebe hesabı |
| `accountancy_code_supplier_general` | varchar | 32 | Tedarikçi ana muhasebe hesabı |
| `code_compta_fournisseur` | varchar | 32 | Tedarikçi muhasebe hesabı |
| `address` | varchar | 255 | Adres |
| `zip` | varchar | 25 | Posta kodu |
| `town` | varchar | 50 | Şehir |
| `fk_departement` | integer |  | İl veya eyalet |
| `fk_pays` | integer |  | Ülke |
| `geolat` | double | 24,8 | Enlem |
| `geolong` | double | 24,8 | Boylam |
| `geopoint` | point |  | Konum |
| `phone` | varchar | 30 | Telefon |
| `phone_mobile` | varchar | 30 | Cep telefonu |
| `fax` | varchar | 30 | Faks |
| `url` | varchar | 255 | Web adresi |
| `email` | varchar | 128 | E-posta |
| `fk_account` | integer |  | Banka hesabı |
| `socialnetworks` | text |  | Sosyal medya hesapları (JSON) |
| `fk_effectif` | integer |  | Çalışan sayısı aralığı |
| `fk_typent` | integer |  | Cari tipi |
| `fk_forme_juridique` | integer |  | Hukuki yapı |
| `birth` | date |  | Doğum tarihi |
| `fk_currency` | varchar | 3 | Para birimi kodu |
| `siren` | varchar | 128 | Meslekî kimlik 1 (ülkeye göre değişir) |
| `siret` | varchar | 128 | Meslekî kimlik 2 (ülkeye göre değişir) |
| `ape` | varchar | 128 | Meslekî kimlik 3 (ülkeye göre değişir) |
| `idprof4` | varchar | 128 | Meslekî kimlik 4 (ülkeye göre değişir) |
| `idprof5` | varchar | 128 | Meslekî kimlik 5 (ülkeye göre değişir) |
| `idprof6` | varchar | 128 | Meslekî kimlik 6 (ülkeye göre değişir) |
| `tva_intra` | varchar | 20 | Vergi numarası |
| `capital` | double | 24,8 | Sermaye veya anapara |
| `fk_stcomm` | integer |  | Aday müşteri durumu |
| `note_private` | text |  | İç not |
| `note_public` | text |  | Belgede görünen not |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `last_main_doc` | varchar | 255 | Son oluşturulan belge dosyası |
| `client` | tinyint |  | Müşteri mi? (0 hayır, 1 müşteri, 2 aday, 3 ikisi) |
| `fournisseur` | tinyint |  | Tedarikçi mi? |
| `supplier_account` | varchar | 32 | Tedarikçideki hesap numaramız |
| `fk_prospectlevel` | varchar | 12 | Aday müşteri potansiyeli |
| `fk_incoterms` | integer |  | Teslim şekli (Incoterms) |
| `location_incoterms` | varchar | 255 | Teslim yeri |
| `customer_bad` | tinyint |  | Şüpheli müşteri tutarı |
| `customer_rate` | real |  | Müşteri değerlendirmesi |
| `supplier_rate` | real |  | Tedarikçi puanı |
| `remise_client` | real |  | Müşteri iskontosu yüzdesi |
| `remise_supplier` | real |  | Tedarikçi iskontosu yüzdesi |
| `mode_reglement` | integer |  | Müşterinin ödeme şekli |
| `cond_reglement` | tinyint |  | Müşterinin ödeme koşulu |
| `deposit_percent` | varchar | 63 | Avans yüzdesi |
| `transport_mode` | tinyint |  | Müşteri taşıma şekli |
| `mode_reglement_supplier` | tinyint |  | Tedarikçiye ödeme şekli |
| `cond_reglement_supplier` | tinyint |  | Tedarikçiye ödeme koşulu |
| `transport_mode_supplier` | tinyint |  | Tedarikçi taşıma şekli |
| `fk_shipping_method` | integer |  | Sevkiyat yöntemi |
| `tva_assuj` | tinyint |  | KDV mükellefi mi? |
| `vatexemptcode` | varchar | 24 | KDV istisna kodu |
| `vat_reverse_charge` | tinyint |  | KDV'yi alıcı mı öder? (sorumlu sıfatıyla) |
| `localtax1_assuj` | tinyint |  | Yerel vergi 1 uygulanıyor mu? |
| `localtax1_value` | double | 7,4 | Yerel vergi 1 değeri |
| `localtax2_assuj` | tinyint |  | Yerel vergi 2 uygulanıyor mu? |
| `localtax2_value` | double | 7,4 | Yerel vergi 2 değeri |
| `barcode` | varchar | 180 | Barkod |
| `fk_barcode_type` | integer |  | Barkod tipi |
| `price_level` | integer |  | Fiyat seviyesi |
| `outstanding_limit` | double | 24,8 | Açık hesap limiti |
| `order_min_amount` | double | 24,8 | En az sipariş tutarı |
| `supplier_order_min_amount` | double | 24,8 | Tedarikçinin en az sipariş tutarı |
| `default_lang` | varchar | 6 | Varsayılan dil |
| `logo` | varchar | 255 | Logo dosyası |
| `canvas` | varchar | 32 | Özel form adı |
| `fk_warehouse` | integer |  | Depo |
| `webservices_url` | varchar | 255 | Web servis adresi |
| `webservices_key` | varchar | 128 | Web servis anahtarı |
| `accountancy_code_sell` | varchar | 32 | Satış muhasebe hesabı |
| `accountancy_code_buy` | varchar | 32 | Alış muhasebe hesabı |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `fk_multicurrency` | integer |  | Para birimi |
| `multicurrency_code` | varchar | 3 | Belgenin para birimi |
| `ip` | varchar | 250 | IP adresi |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_departement` | [`llx_c_departements`](19-sozluk.md#llx_c_departements) | rowid ile eşleşir |
| `fk_pays` | [`llx_c_country`](19-sozluk.md#llx_c_country) | rowid ile eşleşir |
| `fk_account` | [`llx_bank_account`](08-banka.md#llx_bank_account) | rowid ile eşleşir |
| `fk_effectif` | [`llx_c_effectif`](19-sozluk.md#llx_c_effectif) | id ile eşleşir |
| `fk_typent` | [`llx_c_typent`](19-sozluk.md#llx_c_typent) | id ile eşleşir |
| `fk_forme_juridique` | [`llx_c_forme_juridique`](19-sozluk.md#llx_c_forme_juridique) | rowid ile eşleşir |
| `fk_stcomm` | [`llx_c_stcomm`](19-sozluk.md#llx_c_stcomm) | id ile eşleşir |
| `fk_incoterms` | [`llx_c_incoterms`](19-sozluk.md#llx_c_incoterms) | rowid ile eşleşir |
| `fk_shipping_method` | [`llx_c_shipment_mode`](19-sozluk.md#llx_c_shipment_mode) | rowid ile eşleşir |
| `fk_barcode_type` | [`llx_c_barcode_type`](19-sozluk.md#llx_c_barcode_type) | rowid ile eşleşir |
| `fk_warehouse` | [`llx_entrepot`](03-stok.md#llx_entrepot) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | rowid ile eşleşir |

## llx_socpeople

Kişiler ve teslim adresleri

> Ek alanlar `llx_socpeople_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_soc` | integer |  | Cari |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `ref_ext` | varchar | 255 | Dış sistemdeki numarası |
| `name_alias` | varchar | 255 | Diğer adı |
| `fk_parent` | integer |  | Üst kaydın numarası |
| `civility` | varchar | 6 | Hitap |
| `lastname` | varchar | 50 | Soyad |
| `firstname` | varchar | 50 | Kişinin adı |
| `address` | varchar | 255 | Adres |
| `zip` | varchar | 25 | Posta kodu |
| `town` | varchar | 255 | Şehir |
| `fk_departement` | integer |  | İl veya eyalet |
| `fk_pays` | integer |  | Ülke |
| `geolat` | double | 24,8 | Enlem |
| `geolong` | double | 24,8 | Boylam |
| `geopoint` | point |  | Konum |
| `birthday` | date |  | Doğum tarihi |
| `poste` | varchar | 255 | Görev unvanı |
| `phone` | varchar | 30 | Telefon |
| `phone_perso` | varchar | 30 | Kişisel telefon |
| `phone_mobile` | varchar | 30 | Cep telefonu |
| `fax` | varchar | 30 | Faks |
| `url` | varchar | 255 | Web adresi |
| `email` | varchar | 255 | E-posta |
| `socialnetworks` | text |  | Sosyal medya hesapları (JSON) |
| `photo` | varchar | 255 | Fotoğraf dosyası |
| `no_email` | smallint |  | E-posta gönderilmesin mi? |
| `priv` | smallint |  | Özel kişi mi? |
| `fk_prospectlevel` | varchar | 12 | Aday müşteri potansiyeli |
| `fk_stcommcontact` | integer |  | Aday kişi durumu |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `note_private` | text |  | İç not |
| `note_public` | text |  | Belgede görünen not |
| `default_lang` | varchar | 6 | Varsayılan dil |
| `canvas` | varchar | 32 | Özel form adı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `statut` | tinyint |  | Durum |
| `ip` | varchar | 250 | IP adresi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_soc` | [`llx_societe`](#llx_societe) | rowid ile eşleşir |
| `fk_departement` | [`llx_c_departements`](19-sozluk.md#llx_c_departements) | rowid ile eşleşir |
| `fk_pays` | [`llx_c_country`](19-sozluk.md#llx_c_country) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_societe_contacts

Carinin varsayılan ilgili kişileri

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `date_creation` | datetime |  | Kayıt zamanı |
| `fk_soc` | integer |  | Cari |
| `fk_c_type_contact` | int |  | İlgili kişinin rolü |
| `fk_socpeople` | integer |  | Kişi |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_soc` | [`llx_societe`](#llx_societe) | rowid ile eşleşir |
| `fk_c_type_contact` | [`llx_c_type_contact`](19-sozluk.md#llx_c_type_contact) | rowid ile eşleşir |
| `fk_socpeople` | [`llx_socpeople`](#llx_socpeople) | rowid ile eşleşir |

## llx_societe_commerciaux

Cariyle ilgilenen satış temsilcileri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_soc` | integer |  | Cari |
| `fk_user` | integer |  | Kullanıcı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_soc` | [`llx_societe`](#llx_societe) | rowid ile eşleşir |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_societe_account

Carinin portal ve ödeme sistemi hesapları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `login` | varchar | 128 | Kullanıcı adı |
| `pass_crypted` | varchar | 128 | Şifrenin özeti |
| `fk_soc` | integer |  | Cari |
| `fk_website` | integer |  | Web sitesi |
| `site` | varchar | 128 | Site adı |
| `site_account` | varchar | 128 | Dış sistemdeki hesabımız |
| `key_account` | varchar | 128 | Dış sistemdeki hesap kimliği |
| `note_private` | text |  | İç not |
| `date_last_login` | datetime |  | Son giriş zamanı |
| `date_previous_login` | datetime |  | Önceki giriş zamanı |
| `date_creation` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `ip` | varchar | 250 | IP adresi |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `status` | integer |  | Durum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_soc` | [`llx_societe`](#llx_societe) | rowid ile eşleşir |
| `fk_website` | [`llx_website`](20-sistem.md#llx_website) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_societe_rib

Carinin banka hesapları ve kartları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `type` | varchar | 32 | Tür |
| `label` | varchar | 180 | Ad |
| `fk_soc` | integer |  | Cari |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `bank` | varchar | 255 | Banka adı |
| `code_banque` | varchar | 128 | Banka kodu |
| `code_guichet` | varchar | 6 | Şube kodu |
| `number` | varchar | 255 | Numara |
| `cle_rib` | varchar | 5 | Hesap kontrol hanesi |
| `bic` | varchar | 20 | BIC (SWIFT) kodu |
| `iban_prefix` | varchar | 100 | IBAN |
| `domiciliation` | varchar | 255 | Banka adresi |
| `proprio` | varchar | 60 | Hesap sahibi |
| `owner_address` | varchar | 255 | Hesap sahibinin adresi |
| `default_rib` | smallint |  | Varsayılan hesap mı? |
| `state_id` | integer |  | İl veya eyalet |
| `fk_country` | integer |  | Ülke |
| `currency_code` | varchar | 3 | Para birimi kodu |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `last_main_doc` | varchar | 255 | Son oluşturulan belge dosyası |
| `rum` | varchar | 32 | Otomatik tahsilat yetki numarası (RUM) |
| `date_rum` | date |  | Yetki tarihi |
| `last_four` | varchar | 4 | Kartın son dört hanesi |
| `card_type` | varchar | 255 | Kart tipi |
| `exp_date_month` | integer |  | Kartın son kullanma ayı |
| `exp_date_year` | integer |  | Kartın son kullanma yılı |
| `country_code` | varchar | 10 | Ülke kodu |
| `approved` | integer |  | Onaylı mı? |
| `email` | varchar | 255 | E-posta |
| `ending_date` | date |  | Bitiş tarihi |
| `starting_date` | date |  | Başlangıç tarihi |
| `ext_payment_site` | varchar | 128 | Dış ödeme sistemi |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |
| `date_signature` | datetime |  | İmza tarihi |
| `online_sign_ip` | varchar | 48 | Çevrim içi imzanın IP adresi |
| `online_sign_name` | varchar | 64 | Çevrim içi imzalayanın adı |
| `comment` | varchar | 255 | Yorum |
| `status` | integer |  | Durum |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_soc` | [`llx_societe`](#llx_societe) | rowid ile eşleşir |
| `state_id` | [`llx_c_departements`](19-sozluk.md#llx_c_departements) | rowid ile eşleşir |
| `fk_country` | [`llx_c_country`](19-sozluk.md#llx_c_country) | rowid ile eşleşir |

## llx_societe_remise

Cariye verilen genel iskonto geçmişi

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `fk_soc` | integer |  | Cari |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `datec` | datetime |  | Kayıt zamanı |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `remise_client` | double | 7,4 | Müşteri iskontosu yüzdesi |
| `note` | text |  | Not |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_soc` | [`llx_societe`](#llx_societe) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_societe_remise_supplier

Tedarikçiden alınan genel iskonto geçmişi

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `fk_soc` | integer |  | Cari |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `datec` | datetime |  | Kayıt zamanı |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `remise_supplier` | double | 7,4 | Tedarikçi iskontosu yüzdesi |
| `note` | text |  | Not |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_soc` | [`llx_societe`](#llx_societe) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_societe_remise_except

Avans ve alacak dekontundan doğan iskontolar

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `fk_soc` | integer |  | Cari |
| `discount_type` | integer |  | İskonto yönü (0 müşteri, 1 tedarikçi) |
| `datec` | datetime |  | Kayıt zamanı |
| `amount_ht` | double | 24,8 | KDV hariç tutar |
| `amount_tva` | double | 24,8 | KDV tutarı |
| `amount_localtax1` | double | 24,8 | Yerel vergi 1 tutarı |
| `amount_localtax2` | double | 24,8 | Yerel vergi 2 tutarı |
| `amount_ttc` | double | 24,8 | KDV dahil tutar |
| `tva_tx` | double | 7,4 | KDV oranı |
| `localtax1_tx` | double | 7,4 | Yerel vergi 1 oranı |
| `localtax1_type` | varchar | 10 | Yerel vergi 1 türü |
| `localtax2_tx` | double | 7,4 | Yerel vergi 2 oranı |
| `localtax2_type` | varchar | 10 | Yerel vergi 2 türü |
| `vat_src_code` | varchar | 10 | KDV oranı kodu |
| `fk_user` | integer |  | Kullanıcı |
| `fk_facture_line` | integer |  | Müşteri faturası satırı |
| `fk_facture` | integer |  | Müşteri faturası |
| `fk_facture_source` | integer |  | İade veya düzeltme yapılan asıl fatura |
| `fk_invoice_supplier_line` | integer |  | Tedarikçi faturası satırı |
| `fk_invoice_supplier` | integer |  | Tedarikçi faturası |
| `fk_invoice_supplier_source` | integer |  | İskontoyu doğuran tedarikçi faturası |
| `description` | text |  | Açıklama |
| `multicurrency_code` | varchar | 3 | Belgenin para birimi |
| `multicurrency_tx` | double | 24,8 | Belge anındaki kur |
| `multicurrency_amount_ht` | double | 24,8 | KDV hariç tutar (dövizli) |
| `multicurrency_amount_tva` | double | 24,8 | KDV tutarı (dövizli) |
| `multicurrency_amount_ttc` | double | 24,8 | KDV dahil tutar (dövizli) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_soc` | [`llx_societe`](#llx_societe) | rowid ile eşleşir |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_facture_line` | [`llx_facturedet`](06-satis-fatura.md#llx_facturedet) | rowid ile eşleşir |
| `fk_facture` | [`llx_facture`](06-satis-fatura.md#llx_facture) | rowid ile eşleşir |
| `fk_facture_source` | [`llx_facture`](06-satis-fatura.md#llx_facture) | rowid ile eşleşir |
| `fk_invoice_supplier_line` | [`llx_facture_fourn_det`](07-satinalma.md#llx_facture_fourn_det) | rowid ile eşleşir |
| `fk_invoice_supplier` | [`llx_facture_fourn`](07-satinalma.md#llx_facture_fourn) | rowid ile eşleşir |
| `fk_invoice_supplier_source` | [`llx_facture_fourn`](07-satinalma.md#llx_facture_fourn) | rowid ile eşleşir |

## llx_societe_prices

Carinin fiyat seviyesi geçmişi

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_soc` | integer |  | Cari |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `datec` | datetime |  | Kayıt zamanı |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `price_level` | tinyint |  | Fiyat seviyesi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_soc` | [`llx_societe`](#llx_societe) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_societe_perentity

Carinin şirkete özel muhasebe hesapları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_soc` | integer |  | Cari |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `accountancy_code_customer_general` | varchar | 32 | Müşteri ana muhasebe hesabı |
| `accountancy_code_customer` | varchar | 32 | Müşteri muhasebe hesabı |
| `accountancy_code_supplier_general` | varchar | 32 | Tedarikçi ana muhasebe hesabı |
| `accountancy_code_supplier` | varchar | 32 | Tedarikçi muhasebe hesabı |
| `accountancy_code_sell` | varchar | 32 | Satış muhasebe hesabı |
| `accountancy_code_buy` | varchar | 32 | Alış muhasebe hesabı |
| `vat_reverse_charge` | tinyint |  | KDV'yi alıcı mı öder? (sorumlu sıfatıyla) |
| `fk_account` | integer |  | Banka hesabı |
| `mode_reglement` | integer |  | Müşterinin ödeme şekli |
| `cond_reglement` | tinyint |  | Müşterinin ödeme koşulu |
| `mode_reglement_supplier` | tinyint |  | Tedarikçiye ödeme şekli |
| `cond_reglement_supplier` | tinyint |  | Tedarikçiye ödeme koşulu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_soc` | [`llx_societe`](#llx_societe) | rowid ile eşleşir |
| `fk_account` | [`llx_bank_account`](08-banka.md#llx_bank_account) | rowid ile eşleşir |
