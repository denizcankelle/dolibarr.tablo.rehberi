# Stok ve Depo Modülü

[← Ana sayfa](../README.md) · 10 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`llx_entrepot`](#llx_entrepot) | Depolar | 23 |
| [`llx_product_stock`](#llx_product_stock) | Ürünün depodaki miktarı | 6 |
| [`llx_product_batch`](#llx_product_batch) | Stokun lot veya seri numarasına göre miktarı | 8 |
| [`llx_product_lot`](#llx_product_lot) | Lot ve seri numaraları | 22 |
| [`llx_product_warehouse_properties`](#llx_product_warehouse_properties) | Ürünün depo bazındaki uyarı ve hedef stoku | 7 |
| [`llx_stock_mouvement`](#llx_stock_mouvement) | Stok hareketleri | 19 |
| [`llx_stocktransfer_stocktransfer`](#llx_stocktransfer_stocktransfer) | Depolar arası transferler | 26 |
| [`llx_stocktransfer_stocktransferline`](#llx_stocktransfer_stocktransferline) | Depo transferinin satırları | 11 |
| [`llx_inventory`](#llx_inventory) | Stok sayımları | 16 |
| [`llx_inventorydet`](#llx_inventorydet) | Stok sayımının satırları | 13 |

## llx_entrepot

Depolar

> Ek alanlar `llx_entrepot_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `ref` | varchar | 255 | Belge veya kayıt numarası |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `fk_project` | integer |  | Proje |
| `description` | text |  | Açıklama |
| `lieu` | varchar | 64 | Kısa adres veya konum adı |
| `address` | varchar | 255 | Adres |
| `zip` | varchar | 10 | Posta kodu |
| `town` | varchar | 50 | Şehir |
| `fk_departement` | integer |  | İl veya eyalet |
| `fk_pays` | integer |  | Ülke |
| `phone` | varchar | 30 | Telefon |
| `fax` | varchar | 30 | Faks |
| `barcode` | varchar | 180 | Barkod |
| `fk_barcode_type` | integer |  | Barkod tipi |
| `warehouse_usage` | integer |  | Deponun kullanımı |
| `statut` | tinyint |  | Durum (0 kapalı, 1 açık, 2 yalnızca iç hareketlere açık) |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `fk_parent` | integer |  | Üst kaydın numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_project` | [`llx_projet`](13-proje.md#llx_projet) | rowid ile eşleşir |
| `fk_departement` | [`llx_c_departements`](19-sozluk.md#llx_c_departements) | rowid ile eşleşir |
| `fk_pays` | [`llx_c_country`](19-sozluk.md#llx_c_country) | rowid ile eşleşir |
| `fk_barcode_type` | [`llx_c_barcode_type`](19-sozluk.md#llx_c_barcode_type) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_product_stock

Ürünün depodaki miktarı

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_product` | integer |  | Ürün |
| `fk_entrepot` | integer |  | Depo |
| `reel` | real |  | Eldeki fiilî miktar |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | rowid ile eşleşir |
| `fk_entrepot` | [`llx_entrepot`](#llx_entrepot) | rowid ile eşleşir |

## llx_product_batch

Stokun lot veya seri numarasına göre miktarı

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_product_stock` | integer |  | Depodaki stok kaydı |
| `eatby` | datetime |  | Son tüketim tarihi |
| `sellby` | datetime |  | Son satış tarihi |
| `batch` | varchar | 128 | Lot veya seri numarası |
| `qty` | double |  | Miktar |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_product_stock` | [`llx_product_stock`](#llx_product_stock) | rowid ile eşleşir |

## llx_product_lot

Lot ve seri numaraları

> Ek alanlar `llx_product_lot_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `fk_product` | integer |  | Ürün |
| `batch` | varchar | 128 | Lot veya seri numarası |
| `note_public` | text |  | Belgede görünen not |
| `note_private` | text |  | İç not |
| `eatby` | date |  | Son tüketim tarihi |
| `sellby` | date |  | Son satış tarihi |
| `eol_date` | datetime |  | Kullanım ömrünün bitişi |
| `manufacturing_date` | datetime |  | Üretim tarihi |
| `scrapping_date` | datetime |  | Hurdaya ayrılma tarihi |
| `qc_frequency` | integer |  | Kalite kontrol sıklığı |
| `lifetime` | integer |  | Ömür |
| `barcode` | varchar | 180 | Barkod |
| `fk_barcode_type` | integer |  | Barkod tipi |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `last_main_doc` | varchar | 255 | Son oluşturulan belge dosyası |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `import_key` | integer |  | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | rowid ile eşleşir |
| `fk_barcode_type` | [`llx_c_barcode_type`](19-sozluk.md#llx_c_barcode_type) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_product_warehouse_properties

Ürünün depo bazındaki uyarı ve hedef stoku

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_product` | integer |  | Ürün |
| `fk_entrepot` | integer |  | Depo |
| `seuil_stock_alerte` | float |  | Uyarı verilecek stok |
| `desiredstock` | float |  | Hedef stok |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | rowid ile eşleşir |
| `fk_entrepot` | [`llx_entrepot`](#llx_entrepot) | rowid ile eşleşir |

## llx_stock_mouvement

Stok hareketleri

> Ek alanlar `llx_stock_mouvement_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `datem` | datetime |  | Hareket zamanı |
| `fk_product` | integer |  | Ürün |
| `batch` | varchar | 128 | Lot veya seri numarası |
| `eatby` | date |  | Son tüketim tarihi |
| `sellby` | date |  | Son satış tarihi |
| `fk_entrepot` | integer |  | Depo |
| `value` | real |  | Hareket miktarı (giriş artı, çıkış eksi) |
| `price` | double | 24,8 | Hareket anındaki ağırlıklı ortalama maliyet |
| `type_mouvement` | smallint |  | Hareket türü (0 elle giriş, 1 elle çıkış, 2 çıkış, 3 giriş) |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `label` | varchar | 255 | Ad |
| `inventorycode` | varchar | 128 | Hareket veya sayım kodu |
| `fk_project` | integer |  | Proje |
| `fk_origin` | integer |  | Kaynak kaydın numarası |
| `origintype` | varchar | 64 | Kaynak kaydın türü |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `fk_projet` | integer |  | Proje |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | rowid ile eşleşir |
| `fk_entrepot` | [`llx_entrepot`](#llx_entrepot) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_project` | [`llx_projet`](13-proje.md#llx_projet) | rowid ile eşleşir |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | rowid ile eşleşir |

## llx_stocktransfer_stocktransfer

Depolar arası transferler

> Ek alanlar `llx_stocktransfer_stocktransfer_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `ref` | varchar | 128 | Belge veya kayıt numarası |
| `label` | varchar | 255 | Ad |
| `fk_soc` | integer |  | Cari |
| `fk_project` | integer |  | Proje |
| `fk_warehouse_source` | integer |  | Çıkış deposu |
| `fk_warehouse_destination` | integer |  | Giriş deposu |
| `description` | text |  | Açıklama |
| `note_public` | text |  | Belgede görünen not |
| `note_private` | text |  | İç not |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `date_creation` | datetime |  | Kayıt zamanı |
| `date_prevue_depart` | date |  | Planlanan çıkış tarihi |
| `date_reelle_depart` | date |  | Gerçek çıkış tarihi |
| `date_prevue_arrivee` | date |  | Planlanan varış tarihi |
| `date_reelle_arrivee` | date |  | Gerçek varış tarihi |
| `lead_time_for_warning` | integer |  | Uyarı süresi (gün) |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `last_main_doc` | varchar | 255 | Son oluşturulan belge dosyası |
| `status` | smallint |  | Durum |
| `fk_incoterms` | integer |  | Teslim şekli (Incoterms) |
| `location_incoterms` | varchar | 255 | Teslim yeri |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `fk_project` | [`llx_projet`](13-proje.md#llx_projet) | rowid ile eşleşir |
| `fk_warehouse_source` | [`llx_entrepot`](#llx_entrepot) | rowid ile eşleşir |
| `fk_warehouse_destination` | [`llx_entrepot`](#llx_entrepot) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_incoterms` | [`llx_c_incoterms`](19-sozluk.md#llx_c_incoterms) | rowid ile eşleşir |

## llx_stocktransfer_stocktransferline

Depo transferinin satırları

> Ek alanlar `llx_stocktransfer_stocktransferline_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `amount` | double |  | Tutar |
| `qty` | real |  | Miktar |
| `fk_warehouse_source` | integer |  | Çıkış deposu |
| `fk_warehouse_destination` | integer |  | Giriş deposu |
| `fk_stocktransfer` | integer |  | Depo transferi |
| `fk_product` | integer |  | Ürün |
| `batch` | varchar | 128 | Lot veya seri numarası |
| `pmp` | double |  | Ağırlıklı ortalama maliyet |
| `rang` | integer |  | Satır sırası |
| `fk_parent_line` | integer |  | Bağlı olduğu üst satır |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_warehouse_source` | [`llx_entrepot`](#llx_entrepot) | rowid ile eşleşir |
| `fk_warehouse_destination` | [`llx_entrepot`](#llx_entrepot) | rowid ile eşleşir |
| `fk_stocktransfer` | [`llx_stocktransfer_stocktransfer`](#llx_stocktransfer_stocktransfer) | rowid ile eşleşir |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | rowid ile eşleşir |

## llx_inventory

Stok sayımları

> Ek alanlar `llx_inventory_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `ref` | varchar | 48 | Belge veya kayıt numarası |
| `date_creation` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `fk_user_valid` | integer |  | Onaylayan kullanıcı |
| `fk_warehouse` | integer |  | Depo |
| `fk_product` | integer |  | Ürün |
| `categories_product` | varchar | 255 | Sayılan ürün kategorileri |
| `status` | integer |  | Durum |
| `title` | varchar | 255 | Başlık |
| `date_inventory` | datetime |  | Sayım tarihi |
| `date_validation` | datetime |  | Onay tarihi |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_warehouse` | [`llx_entrepot`](#llx_entrepot) | rowid ile eşleşir |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | rowid ile eşleşir |

## llx_inventorydet

Stok sayımının satırları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_inventory` | integer |  | Stok sayımı |
| `fk_warehouse` | integer |  | Depo |
| `fk_product` | integer |  | Ürün |
| `batch` | varchar | 128 | Lot veya seri numarası |
| `qty_stock` | double |  | Kayıttaki miktar |
| `qty_view` | double |  | Sayılan miktar |
| `qty_regulated` | double |  | Düzeltilen miktar |
| `pmp_real` | double |  | Gerçek ortalama maliyet |
| `pmp_expected` | double |  | Beklenen ortalama maliyet |
| `fk_movement` | integer |  | Stok hareketi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_inventory` | [`llx_inventory`](#llx_inventory) | rowid ile eşleşir |
| `fk_warehouse` | [`llx_entrepot`](#llx_entrepot) | rowid ile eşleşir |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | rowid ile eşleşir |
| `fk_movement` | [`llx_stock_mouvement`](#llx_stock_mouvement) | rowid ile eşleşir |
