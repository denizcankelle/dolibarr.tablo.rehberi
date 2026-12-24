# Sevkiyat ve Teslimat Modülü

[← Ana sayfa](../README.md) · 6 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`llx_expedition`](#llx_expedition) | Sevkiyatlar | 37 |
| [`llx_expeditiondet`](#llx_expeditiondet) | Sevkiyat satırları | 13 |
| [`llx_expeditiondet_batch`](#llx_expeditiondet_batch) | Sevkiyat satırının lot ve seri numaraları | 8 |
| [`llx_expedition_package`](#llx_expedition_package) | Sevkiyatın paketleri | 14 |
| [`llx_delivery`](#llx_delivery) | Teslim belgeleri | 23 |
| [`llx_deliverydet`](#llx_deliverydet) | Teslim belgesi satırları | 11 |

## llx_expedition

Sevkiyatlar

> Ek alanlar `llx_expedition_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `ref` | varchar | 30 | Belge veya kayıt numarası |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `fk_soc` | integer |  | Cari |
| `fk_projet` | integer |  | Proje |
| `ref_ext` | varchar | 255 | Dış sistemdeki numarası |
| `ref_customer` | varchar | 255 | Müşterinin numarası |
| `date_creation` | datetime |  | Kayıt zamanı |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `date_valid` | datetime |  | Onay tarihi |
| `fk_user_valid` | integer |  | Onaylayan kullanıcı |
| `date_delivery` | datetime |  | Planlanan teslim tarihi |
| `date_expedition` | datetime |  | Sevk tarihi |
| `fk_address` | integer |  | Adres |
| `fk_shipping_method` | integer |  | Sevkiyat yöntemi |
| `tracking_number` | varchar | 50 | Kargo takip numarası |
| `fk_statut` | smallint |  | Durum (-1 iptal, 0 taslak, 1 onaylı, 2 kapandı, 3 yolda) |
| `billed` | smallint |  | Faturalandı mı? |
| `height` | float |  | Yükseklik |
| `width` | float |  | Genişlik |
| `size_units` | integer |  | Boyut birimi |
| `size` | float |  | Boyut |
| `weight_units` | integer |  | Ağırlık birimi |
| `weight` | float |  | Ağırlık |
| `signed_status` | smallint |  | İmza durumu |
| `online_sign_ip` | varchar | 48 | Çevrim içi imzanın IP adresi |
| `online_sign_name` | varchar | 64 | Çevrim içi imzalayanın adı |
| `note_private` | text |  | İç not |
| `note_public` | text |  | Belgede görünen not |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `last_main_doc` | varchar | 255 | Son oluşturulan belge dosyası |
| `fk_incoterms` | integer |  | Teslim şekli (Incoterms) |
| `location_incoterms` | varchar | 255 | Teslim yeri |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_shipping_method` | [`llx_c_shipment_mode`](19-sozluk.md#llx_c_shipment_mode) | rowid ile eşleşir |
| `fk_incoterms` | [`llx_c_incoterms`](19-sozluk.md#llx_c_incoterms) | rowid ile eşleşir |

## llx_expeditiondet

Sevkiyat satırları

> Ek alanlar `llx_expeditiondet_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_expedition` | integer |  | Sevkiyat numarası |
| `fk_element` | integer |  | Bağlı kaydın numarası |
| `fk_elementdet` | integer |  | Kaynak belgenin satırı |
| `element_type` | varchar | 50 | Bağlı kaydın türü |
| `fk_product` | integer |  | Ürün |
| `fk_parent` | integer |  | Üst kaydın numarası |
| `qty` | real |  | Miktar |
| `fk_unit` | integer |  | Ölçü birimi |
| `fk_entrepot` | integer |  | Depo |
| `description` | text |  | Açıklama |
| `rang` | integer |  | Satır sırası |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_expedition` | [`llx_expedition`](#llx_expedition) | rowid ile eşleşir |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | rowid ile eşleşir |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | rowid ile eşleşir |
| `fk_entrepot` | [`llx_entrepot`](03-stok.md#llx_entrepot) | rowid ile eşleşir |

## llx_expeditiondet_batch

Sevkiyat satırının lot ve seri numaraları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_expeditiondet` | int |  | Sevkiyat satırı |
| `eatby` | date |  | Son tüketim tarihi |
| `sellby` | date |  | Son satış tarihi |
| `batch` | varchar | 128 | Lot veya seri numarası |
| `qty` | double |  | Miktar |
| `fk_origin_stock` | integer |  | Lotun alındığı stok kaydı |
| `fk_warehouse` | integer |  | Depo |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_expeditiondet` | [`llx_expeditiondet`](#llx_expeditiondet) | rowid ile eşleşir |
| `fk_origin_stock` | [`llx_product_batch`](03-stok.md#llx_product_batch) | rowid ile eşleşir |
| `fk_warehouse` | [`llx_entrepot`](03-stok.md#llx_entrepot) | rowid ile eşleşir |

## llx_expedition_package

Sevkiyatın paketleri

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_expedition` | integer |  | Sevkiyat |
| `description` | varchar | 255 | Açıklama |
| `value` | double | 24,8 | Değer |
| `fk_package_type` | integer |  | Paket tipi |
| `height` | float |  | Yükseklik |
| `width` | float |  | Genişlik |
| `size` | float |  | Boyut |
| `size_units` | integer |  | Boyut birimi |
| `weight` | float |  | Ağırlık |
| `weight_units` | integer |  | Ağırlık birimi |
| `dangerous_goods` | varchar | 20 | Tehlikeli madde sınıfı |
| `tail_lift` | smallint |  | Yük asansörü gerekli mi? |
| `rang` | integer |  | Satır sırası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_expedition` | [`llx_expedition`](#llx_expedition) | rowid ile eşleşir |
| `fk_package_type` | [`llx_c_shipment_package_type`](19-sozluk.md#llx_c_shipment_package_type) | rowid ile eşleşir |

## llx_delivery

Teslim belgeleri

> Ek alanlar `llx_delivery_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `ref` | varchar | 30 | Belge veya kayıt numarası |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `fk_soc` | integer |  | Cari |
| `ref_ext` | varchar | 255 | Dış sistemdeki numarası |
| `ref_customer` | varchar | 255 | Müşterinin numarası |
| `date_creation` | datetime |  | Kayıt zamanı |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `date_valid` | datetime |  | Onay tarihi |
| `fk_user_valid` | integer |  | Onaylayan kullanıcı |
| `date_delivery` | datetime |  | Planlanan teslim tarihi |
| `fk_address` | integer |  | Adres |
| `fk_statut` | smallint |  | Durum |
| `total_ht` | double | 24,8 | KDV hariç toplam |
| `note_private` | text |  | İç not |
| `note_public` | text |  | Belgede görünen not |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `last_main_doc` | varchar | 255 | Son oluşturulan belge dosyası |
| `fk_incoterms` | integer |  | Teslim şekli (Incoterms) |
| `location_incoterms` | varchar | 255 | Teslim yeri |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_incoterms` | [`llx_c_incoterms`](19-sozluk.md#llx_c_incoterms) | rowid ile eşleşir |

## llx_deliverydet

Teslim belgesi satırları

> Ek alanlar `llx_deliverydet_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_delivery` | integer |  | Teslim belgesi |
| `fk_origin_line` | integer |  | Kaynak belgenin satırı |
| `fk_product` | integer |  | Ürün |
| `description` | text |  | Açıklama |
| `qty` | real |  | Miktar |
| `subprice` | double | 24,8 | KDV hariç birim fiyat |
| `subprice_ttc` | double | 24,8 | KDV dahil birim fiyat |
| `total_ht` | double | 24,8 | KDV hariç toplam |
| `rang` | integer |  | Satır sırası |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_delivery` | [`llx_delivery`](#llx_delivery) | rowid ile eşleşir |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | rowid ile eşleşir |
