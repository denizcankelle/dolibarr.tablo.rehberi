# Ürün ve Hizmetler Modülü

[← Ana sayfa](../README.md) · 17 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`llx_product`](#llx_product) | Ürün ve hizmet kartları | 81 |
| [`llx_product_lang`](#llx_product_lang) | Ürün adı ve açıklamasının çevirileri | 7 |
| [`llx_product_association`](#llx_product_association) | Ürün paketlerinin (kit) bileşenleri | 7 |
| [`llx_product_perentity`](#llx_product_perentity) | Ürünün şirkete özel muhasebe hesapları ve maliyeti | 10 |
| [`llx_product_price`](#llx_product_price) | Ürün satış fiyatı geçmişi | 29 |
| [`llx_product_price_by_qty`](#llx_product_price_by_qty) | Miktara göre fiyatlar | 17 |
| [`llx_product_pricerules`](#llx_product_pricerules) | Fiyat seviyesi hesaplama kuralları | 5 |
| [`llx_product_customer_price`](#llx_product_customer_price) | Müşteriye özel fiyatlar | 25 |
| [`llx_product_customer_price_log`](#llx_product_customer_price_log) | Müşteriye özel fiyat geçmişi | 24 |
| [`llx_product_fournisseur_price`](#llx_product_fournisseur_price) | Tedarikçi fiyatları | 36 |
| [`llx_product_fournisseur_price_log`](#llx_product_fournisseur_price_log) | Tedarikçi fiyat geçmişi | 11 |
| [`llx_product_thirdparty`](#llx_product_thirdparty) | Ürünle cari arasındaki ilişkiler | 18 |
| [`llx_product_attribute`](#llx_product_attribute) | Varyant özellikleri (renk, beden gibi) | 6 |
| [`llx_product_attribute_value`](#llx_product_attribute_value) | Varyant özelliğinin değerleri | 6 |
| [`llx_product_attribute_combination`](#llx_product_attribute_combination) | Ürün varyantları | 7 |
| [`llx_product_attribute_combination2val`](#llx_product_attribute_combination2val) | Varyantın özellik değerleri | 4 |
| [`llx_product_attribute_combination_price_level`](#llx_product_attribute_combination_price_level) | Varyantın fiyat seviyesi farkları | 5 |

## llx_product

Ürün ve hizmet kartları

> Ek alanlar `llx_product_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `ref` | varchar | 128 | Belge veya kayıt numarası |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `ref_ext` | varchar | 128 | Dış sistemdeki numarası |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_parent` | integer |  | Üst kaydın numarası |
| `label` | varchar | 255 | Ad |
| `description` | text |  | Açıklama |
| `note_public` | mediumtext |  | Belgede görünen not |
| `note` | mediumtext |  | Not |
| `customcode` | varchar | 32 | GTİP numarası |
| `fk_country` | integer |  | Ülke |
| `fk_state` | integer |  | İl veya eyalet |
| `price` | double | 24,8 | Fiyat |
| `price_ttc` | double | 24,8 | KDV dahil fiyat |
| `price_min` | double | 24,8 | En düşük satış fiyatı (KDV hariç) |
| `price_min_ttc` | double | 24,8 | En düşük satış fiyatı (KDV dahil) |
| `price_base_type` | varchar | 3 | Fiyatın esası (`HT` KDV hariç, `TTC` KDV dahil) |
| `price_label` | varchar | 255 | Fiyat etiketi |
| `cost_price` | double | 24,8 | Maliyet fiyatı |
| `default_vat_code` | varchar | 10 | Varsayılan KDV kodu |
| `tva_tx` | double | 7,4 | KDV oranı |
| `recuperableonly` | integer |  | Fransa'ya özgü KDV işareti |
| `localtax1_tx` | double | 7,4 | Yerel vergi 1 oranı |
| `localtax1_type` | varchar | 10 | Yerel vergi 1 türü |
| `localtax2_tx` | double | 7,4 | Yerel vergi 2 oranı |
| `localtax2_type` | varchar | 10 | Yerel vergi 2 türü |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `tosell` | tinyint |  | Satışta mı? |
| `tobuy` | tinyint |  | Satın alınıyor mu? |
| `tobatch` | tinyint |  | Lot veya seri takibi (0 yok, 1 lot, 2 seri) |
| `batch_mask` | varchar | 32 | Lot veya seri numarası kalıbı |
| `fk_product_type` | integer |  | Tür (0 ürün, 1 hizmet) |
| `duration` | varchar | 6 | Hizmet süresi |
| `seuil_stock_alerte` | float |  | Uyarı verilecek stok |
| `url` | varchar | 255 | Web adresi |
| `barcode` | varchar | 180 | Barkod |
| `fk_barcode_type` | integer |  | Barkod tipi |
| `accountancy_code_sell` | varchar | 32 | Satış muhasebe hesabı |
| `accountancy_code_sell_intra` | varchar | 32 | AB içi satış muhasebe hesabı |
| `accountancy_code_sell_export` | varchar | 32 | İhracat muhasebe hesabı |
| `accountancy_code_buy` | varchar | 32 | Alış muhasebe hesabı |
| `accountancy_code_buy_intra` | varchar | 32 | AB içi alış muhasebe hesabı |
| `accountancy_code_buy_export` | varchar | 32 | İthalat muhasebe hesabı |
| `partnumber` | varchar | 32 | Parça numarası |
| `net_measure` | float |  | Net miktar |
| `net_measure_units` | tinyint |  | Net miktar birimi |
| `weight` | float |  | Ağırlık |
| `weight_units` | tinyint |  | Ağırlık birimi |
| `length` | float |  | Uzunluk |
| `length_units` | tinyint |  | Uzunluk birimi |
| `width` | float |  | Genişlik |
| `width_units` | tinyint |  | Genişlik birimi |
| `height` | float |  | Yükseklik |
| `height_units` | tinyint |  | Yükseklik birimi |
| `surface` | float |  | Alan |
| `surface_units` | tinyint |  | Alan birimi |
| `volume` | float |  | Hacim |
| `volume_units` | tinyint |  | Hacim birimi |
| `stockable_product` | integer |  | Stok takibi yapılıyor mu? |
| `stock` | real |  | Eldeki toplam stok (hesaplanıp saklanır) |
| `pmp` | double | 24,8 | Ağırlıklı ortalama maliyet |
| `fk_default_warehouse` | integer |  | Varsayılan depo |
| `fk_default_bom` | integer |  | Varsayılan ürün ağacı |
| `fk_default_workstation` | integer |  | Varsayılan iş istasyonu |
| `canvas` | varchar | 32 | Özel form adı |
| `finished` | tinyint |  | Ürün yapısı (0 ham madde, 1 mamul) |
| `lifetime` | integer |  | Ömür |
| `qc_frequency` | integer |  | Kalite kontrol sıklığı |
| `hidden` | tinyint |  | Gizli mi? |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `fk_price_expression` | integer |  | Fiyat formülü |
| `desiredstock` | float |  | Hedef stok |
| `fk_unit` | integer |  | Ölçü birimi |
| `fk_project` | integer |  | Proje |
| `mandatory_period` | tinyint |  | Dönem zorunlu mu? |
| `last_main_doc` | varchar | 255 | Son oluşturulan belge dosyası |
| `packaging` | float | 24,8 | Paket miktarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_country` | [`llx_c_country`](19-sozluk.md#llx_c_country) | rowid ile eşleşir |
| `fk_state` | [`llx_c_departements`](19-sozluk.md#llx_c_departements) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_barcode_type` | [`llx_c_barcode_type`](19-sozluk.md#llx_c_barcode_type) | rowid ile eşleşir |
| `fk_default_warehouse` | [`llx_entrepot`](03-stok.md#llx_entrepot) | rowid ile eşleşir |
| `fk_default_bom` | [`llx_bom_bom`](12-uretim.md#llx_bom_bom) | rowid ile eşleşir |
| `fk_default_workstation` | [`llx_workstation_workstation`](12-uretim.md#llx_workstation_workstation) | rowid ile eşleşir |
| `finished` | [`llx_c_product_nature`](19-sozluk.md#llx_c_product_nature) | code ile eşleşir |
| `fk_price_expression` | [`llx_c_price_expression`](19-sozluk.md#llx_c_price_expression) | rowid ile eşleşir |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | rowid ile eşleşir |
| `fk_project` | [`llx_projet`](13-proje.md#llx_projet) | rowid ile eşleşir |

## llx_product_lang

Ürün adı ve açıklamasının çevirileri

> Ek alanlar `llx_product_lang_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_product` | integer |  | Ürün |
| `lang` | varchar | 5 | Dil |
| `label` | varchar | 255 | Ad |
| `description` | text |  | Açıklama |
| `note` | mediumtext |  | Not |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_product` | [`llx_product`](#llx_product) | rowid ile eşleşir |

## llx_product_association

Ürün paketlerinin (kit) bileşenleri

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_product_pere` | integer |  | Ana ürün (paket) |
| `fk_product_fils` | integer |  | Paketteki ürün |
| `qty` | double |  | Miktar |
| `incdec` | integer |  | Ana ürünle birlikte stoktan düşsün mü? |
| `rang` | integer |  | Satır sırası |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_product_pere` | [`llx_product`](#llx_product) | rowid ile eşleşir |
| `fk_product_fils` | [`llx_product`](#llx_product) | rowid ile eşleşir |

## llx_product_perentity

Ürünün şirkete özel muhasebe hesapları ve maliyeti

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_product` | integer |  | Ürün |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `accountancy_code_sell` | varchar | 32 | Satış muhasebe hesabı |
| `accountancy_code_sell_intra` | varchar | 32 | AB içi satış muhasebe hesabı |
| `accountancy_code_sell_export` | varchar | 32 | İhracat muhasebe hesabı |
| `accountancy_code_buy` | varchar | 32 | Alış muhasebe hesabı |
| `accountancy_code_buy_intra` | varchar | 32 | AB içi alış muhasebe hesabı |
| `accountancy_code_buy_export` | varchar | 32 | İthalat muhasebe hesabı |
| `pmp` | double | 24,8 | Ağırlıklı ortalama maliyet |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_product` | [`llx_product`](#llx_product) | rowid ile eşleşir |

## llx_product_price

Ürün satış fiyatı geçmişi

> Ek alanlar `llx_product_price_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_product` | integer |  | Ürün |
| `date_price` | datetime |  | Fiyatın geçerlilik tarihi |
| `price_level` | smallint |  | Fiyat seviyesi |
| `price` | double | 24,8 | Fiyat |
| `price_ttc` | double | 24,8 | KDV dahil fiyat |
| `price_min` | double | 24,8 | En düşük satış fiyatı (KDV hariç) |
| `price_min_ttc` | double | 24,8 | En düşük satış fiyatı (KDV dahil) |
| `price_base_type` | varchar | 3 | Fiyatın esası (`HT` KDV hariç, `TTC` KDV dahil) |
| `default_vat_code` | varchar | 10 | Varsayılan KDV kodu |
| `tva_tx` | double | 7,4 | KDV oranı |
| `recuperableonly` | integer |  | Fransa'ya özgü KDV işareti |
| `localtax1_tx` | double | 7,4 | Yerel vergi 1 oranı |
| `localtax1_type` | varchar | 10 | Yerel vergi 1 türü |
| `localtax2_tx` | double | 7,4 | Yerel vergi 2 oranı |
| `localtax2_type` | varchar | 10 | Yerel vergi 2 türü |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `price_label` | varchar | 255 | Fiyat etiketi |
| `tosell` | tinyint |  | Satışta mı? |
| `price_by_qty` | integer |  | Miktara göre fiyat var mı? |
| `fk_price_expression` | integer |  | Fiyat formülü |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `fk_multicurrency` | integer |  | Para birimi |
| `multicurrency_code` | varchar | 3 | Belgenin para birimi |
| `multicurrency_tx` | double | 24,8 | Belge anındaki kur |
| `multicurrency_price` | double | 24,8 | Fiyat (dövizli) |
| `multicurrency_price_ttc` | double | 24,8 | KDV dahil fiyat (dövizli) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_product` | [`llx_product`](#llx_product) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_price_expression` | [`llx_c_price_expression`](19-sozluk.md#llx_c_price_expression) | rowid ile eşleşir |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | rowid ile eşleşir |

## llx_product_price_by_qty

Miktara göre fiyatlar

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_product_price` | integer |  | Ürün fiyatı |
| `price` | double | 24,8 | Fiyat |
| `price_base_type` | varchar | 3 | Fiyatın esası (`HT` KDV hariç, `TTC` KDV dahil) |
| `quantity` | double |  | Miktar |
| `remise_percent` | double |  | İskonto yüzdesi |
| `remise` | double |  | Toplam iskonto |
| `unitprice` | double | 24,8 | Birim fiyat |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `fk_multicurrency` | integer |  | Para birimi |
| `multicurrency_code` | varchar | 3 | Belgenin para birimi |
| `multicurrency_tx` | double | 24,8 | Belge anındaki kur |
| `multicurrency_price` | double | 24,8 | Fiyat (dövizli) |
| `multicurrency_price_ttc` | double | 24,8 | KDV dahil fiyat (dövizli) |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_product_price` | [`llx_product_price`](#llx_product_price) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | rowid ile eşleşir |

## llx_product_pricerules

Fiyat seviyesi hesaplama kuralları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `level` | integer |  | Esas alınan fiyat seviyesi |
| `fk_level` | integer |  | Hesaplanan fiyat seviyesi |
| `var_percent` | real |  | Fiyat farkı yüzdesi |
| `var_min_percent` | real |  | En düşük fiyat farkı yüzdesi |

## llx_product_customer_price

Müşteriye özel fiyatlar

> Ek alanlar `llx_product_customer_price_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_product` | integer |  | Ürün |
| `fk_soc` | integer |  | Cari |
| `ref_customer` | varchar | 128 | Müşterinin numarası |
| `date_begin` | date |  | Başlangıç tarihi |
| `date_end` | date |  | Bitiş tarihi |
| `price` | double | 24,8 | Fiyat |
| `price_ttc` | double | 24,8 | KDV dahil fiyat |
| `price_min` | double | 24,8 | En düşük satış fiyatı (KDV hariç) |
| `price_min_ttc` | double | 24,8 | En düşük satış fiyatı (KDV dahil) |
| `price_base_type` | varchar | 3 | Fiyatın esası (`HT` KDV hariç, `TTC` KDV dahil) |
| `default_vat_code` | varchar | 10 | Varsayılan KDV kodu |
| `tva_tx` | double | 7,4 | KDV oranı |
| `recuperableonly` | integer |  | Fransa'ya özgü KDV işareti |
| `localtax1_tx` | varchar | 20 | Yerel vergi 1 oranı |
| `localtax1_type` | varchar | 10 | Yerel vergi 1 türü |
| `localtax2_tx` | varchar | 20 | Yerel vergi 2 oranı |
| `localtax2_type` | varchar | 10 | Yerel vergi 2 türü |
| `discount_percent` | real |  | İskonto yüzdesi |
| `fk_user` | integer |  | Kullanıcı |
| `price_label` | varchar | 255 | Fiyat etiketi |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_product` | [`llx_product`](#llx_product) | rowid ile eşleşir |
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_product_customer_price_log

Müşteriye özel fiyat geçmişi

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `datec` | datetime |  | Kayıt zamanı |
| `fk_product` | integer |  | Ürün |
| `fk_soc` | integer |  | Cari |
| `ref_customer` | varchar | 30 | Müşterinin numarası |
| `date_begin` | date |  | Başlangıç tarihi |
| `date_end` | date |  | Bitiş tarihi |
| `price` | double | 24,8 | Fiyat |
| `price_ttc` | double | 24,8 | KDV dahil fiyat |
| `price_min` | double | 24,8 | En düşük satış fiyatı (KDV hariç) |
| `price_min_ttc` | double | 24,8 | En düşük satış fiyatı (KDV dahil) |
| `price_base_type` | varchar | 3 | Fiyatın esası (`HT` KDV hariç, `TTC` KDV dahil) |
| `default_vat_code` | varchar | 10 | Varsayılan KDV kodu |
| `tva_tx` | double | 7,4 | KDV oranı |
| `recuperableonly` | integer |  | Fransa'ya özgü KDV işareti |
| `localtax1_tx` | varchar | 20 | Yerel vergi 1 oranı |
| `localtax1_type` | varchar | 10 | Yerel vergi 1 türü |
| `localtax2_tx` | varchar | 20 | Yerel vergi 2 oranı |
| `localtax2_type` | varchar | 10 | Yerel vergi 2 türü |
| `discount_percent` | real |  | İskonto yüzdesi |
| `fk_user` | integer |  | Kullanıcı |
| `price_label` | varchar | 255 | Fiyat etiketi |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_product` | [`llx_product`](#llx_product) | rowid ile eşleşir |
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_product_fournisseur_price

Tedarikçi fiyatları

> Ek alanlar `llx_product_fournisseur_price_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_product` | integer |  | Ürün |
| `fk_soc` | integer |  | Cari |
| `ref_fourn` | varchar | 128 | Tedarikçinin ürün kodu |
| `desc_fourn` | text |  | Tedarikçinin ürün açıklaması |
| `fk_availability` | integer |  | Teslim süresi |
| `price` | double | 24,8 | Fiyat |
| `quantity` | double |  | Miktar |
| `remise_percent` | double |  | İskonto yüzdesi |
| `remise` | double |  | Toplam iskonto |
| `unitprice` | double | 24,8 | Birim fiyat |
| `charges` | double | 24,8 | Ek masraf |
| `default_vat_code` | varchar | 10 | Varsayılan KDV kodu |
| `barcode` | varchar | 180 | Barkod |
| `fk_barcode_type` | integer |  | Barkod tipi |
| `tva_tx` | double | 7,4 | KDV oranı |
| `localtax1_tx` | double | 7,4 | Yerel vergi 1 oranı |
| `localtax1_type` | varchar | 10 | Yerel vergi 1 türü |
| `localtax2_tx` | double | 7,4 | Yerel vergi 2 oranı |
| `localtax2_type` | varchar | 10 | Yerel vergi 2 türü |
| `info_bits` | integer |  | Fransa'ya özgü KDV işareti |
| `fk_user` | integer |  | Kullanıcı |
| `fk_supplier_price_expression` | integer |  | Tedarikçi fiyat formülü |
| `delivery_time_days` | integer |  | Teslim süresi (gün) |
| `supplier_reputation` | varchar | 10 | Tedarikçi değerlendirmesi |
| `packaging` | real |  | Paket miktarı |
| `fk_multicurrency` | integer |  | Para birimi |
| `multicurrency_code` | varchar | 3 | Belgenin para birimi |
| `multicurrency_tx` | double | 24,8 | Belge anındaki kur |
| `multicurrency_unitprice` | double | 24,8 | Birim fiyat (dövizli) |
| `multicurrency_price` | double | 24,8 | Fiyat (dövizli) |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `status` | integer |  | Durum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_product` | [`llx_product`](#llx_product) | rowid ile eşleşir |
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `fk_availability` | [`llx_c_availability`](19-sozluk.md#llx_c_availability) | rowid ile eşleşir |
| `fk_barcode_type` | [`llx_c_barcode_type`](19-sozluk.md#llx_c_barcode_type) | rowid ile eşleşir |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_supplier_price_expression` | [`llx_c_price_expression`](19-sozluk.md#llx_c_price_expression) | rowid ile eşleşir |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | rowid ile eşleşir |

## llx_product_fournisseur_price_log

Tedarikçi fiyat geçmişi

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `datec` | datetime |  | Kayıt zamanı |
| `fk_product_fournisseur` | integer |  | Tedarikçi fiyatının numarası |
| `price` | double | 24,8 | Fiyat |
| `quantity` | double |  | Miktar |
| `fk_user` | integer |  | Kullanıcı |
| `fk_multicurrency` | integer |  | Para birimi |
| `multicurrency_code` | varchar | 3 | Belgenin para birimi |
| `multicurrency_tx` | double | 24,8 | Belge anındaki kur |
| `multicurrency_unitprice` | double | 24,8 | Birim fiyat (dövizli) |
| `multicurrency_price` | double | 24,8 | Fiyat (dövizli) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | rowid ile eşleşir |

## llx_product_thirdparty

Ürünle cari arasındaki ilişkiler

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_product` | integer |  | Ürün |
| `fk_soc` | integer |  | Cari |
| `fk_product_thirdparty_relation_type` | integer |  | İlişki türünün numarası |
| `date_start` | datetime |  | Başlangıç tarihi |
| `date_end` | datetime |  | Bitiş tarihi |
| `fk_project` | integer |  | Proje |
| `description` | text |  | Açıklama |
| `note_public` | text |  | Belgede görünen not |
| `note_private` | text |  | İç not |
| `date_creation` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `last_main_doc` | varchar | 255 | Son oluşturulan belge dosyası |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `status` | integer |  | Durum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_product` | [`llx_product`](#llx_product) | rowid ile eşleşir |
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `fk_project` | [`llx_projet`](13-proje.md#llx_projet) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_product_attribute

Varyant özellikleri (renk, beden gibi)

> Ek alanlar `llx_product_attribute_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `ref` | varchar | 255 | Belge veya kayıt numarası |
| `ref_ext` | varchar | 255 | Dış sistemdeki numarası |
| `label` | varchar | 255 | Ad |
| `position` | integer |  | Sıra |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |

## llx_product_attribute_value

Varyant özelliğinin değerleri

> Ek alanlar `llx_product_attribute_value_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_product_attribute` | integer |  | Varyant özelliği |
| `ref` | varchar | 180 | Belge veya kayıt numarası |
| `value` | varchar | 255 | Değer |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `position` | integer |  | Sıra |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_product_attribute` | [`llx_product_attribute`](#llx_product_attribute) | rowid ile eşleşir |

## llx_product_attribute_combination

Ürün varyantları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_product_parent` | integer |  | Ana ürün |
| `fk_product_child` | integer |  | Varyant ürün |
| `variation_price` | double | 24,8 | Fiyat farkı |
| `variation_price_percentage` | integer |  | Fiyat farkı yüzde mi? |
| `variation_weight` | real |  | Ağırlık farkı |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_product_parent` | [`llx_product`](#llx_product) | rowid ile eşleşir |
| `fk_product_child` | [`llx_product`](#llx_product) | rowid ile eşleşir |

## llx_product_attribute_combination2val

Varyantın özellik değerleri

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | int |  | Kaydın numarası (birincil anahtar) |
| `fk_prod_combination` | int |  | Ürün varyantı |
| `fk_prod_attr` | int |  | Varyant özelliği |
| `fk_prod_attr_val` | int |  | Varyant özelliğinin değeri |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_prod_combination` | [`llx_product_attribute_combination`](#llx_product_attribute_combination) | rowid ile eşleşir |
| `fk_prod_attr` | [`llx_product_attribute`](#llx_product_attribute) | rowid ile eşleşir |
| `fk_prod_attr_val` | [`llx_product_attribute_value`](#llx_product_attribute_value) | rowid ile eşleşir |

## llx_product_attribute_combination_price_level

Varyantın fiyat seviyesi farkları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_product_attribute_combination` | integer |  | Ürün varyantı |
| `fk_price_level` | integer |  | Fiyat seviyesi |
| `variation_price` | double | 24,8 | Fiyat farkı |
| `variation_price_percentage` | integer |  | Fiyat farkı yüzde mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_product_attribute_combination` | [`llx_product_attribute_combination`](#llx_product_attribute_combination) | rowid ile eşleşir |
