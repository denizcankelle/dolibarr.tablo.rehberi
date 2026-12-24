# Üretim Modülü

[← Ana sayfa](../README.md) · 7 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`llx_bom_bom`](#llx_bom_bom) | Ürün ağaçları (reçeteler) | 23 |
| [`llx_bom_bomline`](#llx_bom_bomline) | Ürün ağacı satırları | 14 |
| [`llx_mrp_mo`](#llx_mrp_mo) | Üretim emirleri | 27 |
| [`llx_mrp_production`](#llx_mrp_production) | Üretim emrinin malzeme ve çıktı satırları | 21 |
| [`llx_workstation_workstation`](#llx_workstation_workstation) | İş istasyonları | 16 |
| [`llx_workstation_workstation_resource`](#llx_workstation_workstation_resource) | İş istasyonunun kaynakları | 4 |
| [`llx_workstation_workstation_usergroup`](#llx_workstation_workstation_usergroup) | İş istasyonunda çalışan gruplar | 4 |

## llx_bom_bom

Ürün ağaçları (reçeteler)

> Ek alanlar `llx_bom_bom_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `ref` | varchar | 128 | Belge veya kayıt numarası |
| `bomtype` | integer |  | Reçete türü (0 üretim, 1 sökme) |
| `label` | varchar | 255 | Ad |
| `fk_product` | integer |  | Ürün |
| `description` | text |  | Açıklama |
| `note_public` | text |  | Belgede görünen not |
| `note_private` | text |  | İç not |
| `fk_warehouse` | integer |  | Depo |
| `qty` | double | 24,8 | Miktar |
| `efficiency` | double | 24,8 | Verim |
| `duration` | double | 24,8 | Hizmet süresi |
| `date_creation` | datetime |  | Kayıt zamanı |
| `date_valid` | datetime |  | Onay tarihi |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `fk_user_valid` | integer |  | Onaylayan kullanıcı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `last_main_doc` | varchar | 255 | Son oluşturulan belge dosyası |
| `status` | integer |  | Durum (0 taslak, 1 etkin, 9 pasif) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | rowid ile eşleşir |
| `fk_warehouse` | [`llx_entrepot`](03-stok.md#llx_entrepot) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_bom_bomline

Ürün ağacı satırları

> Ek alanlar `llx_bom_bomline_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_bom` | integer |  | Ürün ağacı |
| `fk_product` | integer |  | Ürün |
| `fk_bom_child` | integer |  | Alt ürün ağacı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `description` | text |  | Açıklama |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `qty` | double | 24,8 | Miktar |
| `qty_frozen` | smallint |  | Miktar üretim miktarından bağımsız mı? |
| `disable_stock_change` | smallint |  | Stok hareketi yapılmasın mı? |
| `efficiency` | double | 24,8 | Verim |
| `fk_unit` | integer |  | Ölçü birimi |
| `position` | integer |  | Sıra |
| `fk_default_workstation` | integer |  | Varsayılan iş istasyonu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_bom` | [`llx_bom_bom`](#llx_bom_bom) | rowid ile eşleşir |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | rowid ile eşleşir |
| `fk_bom_child` | [`llx_bom_bom`](#llx_bom_bom) | rowid ile eşleşir |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | rowid ile eşleşir |
| `fk_default_workstation` | [`llx_workstation_workstation`](#llx_workstation_workstation) | rowid ile eşleşir |

## llx_mrp_mo

Üretim emirleri

> Ek alanlar `llx_mrp_mo_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `ref` | varchar | 128 | Belge veya kayıt numarası |
| `mrptype` | integer |  | Emir türü (0 üretim, 1 sökme) |
| `label` | varchar | 255 | Ad |
| `qty` | real |  | Miktar |
| `fk_warehouse` | integer |  | Depo |
| `fk_soc` | integer |  | Cari |
| `note_public` | text |  | Belgede görünen not |
| `note_private` | text |  | İç not |
| `date_creation` | datetime |  | Kayıt zamanı |
| `date_valid` | datetime |  | Onay tarihi |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `fk_user_valid` | integer |  | Onaylayan kullanıcı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `status` | integer |  | Durum (0 taslak, 1 onaylı, 2 üretimde, 3 üretildi, 9 iptal) |
| `fk_product` | integer |  | Ürün |
| `date_start_planned` | datetime |  | Planlanan başlangıç |
| `date_end_planned` | datetime |  | Planlanan bitiş |
| `fk_bom` | integer |  | Ürün ağacı |
| `fk_project` | integer |  | Proje |
| `last_main_doc` | varchar | 255 | Son oluşturulan belge dosyası |
| `fk_parent_line` | integer |  | Bağlı olduğu üst satır |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_warehouse` | [`llx_entrepot`](03-stok.md#llx_entrepot) | rowid ile eşleşir |
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | rowid ile eşleşir |
| `fk_bom` | [`llx_bom_bom`](#llx_bom_bom) | rowid ile eşleşir |
| `fk_project` | [`llx_projet`](13-proje.md#llx_projet) | rowid ile eşleşir |

## llx_mrp_production

Üretim emrinin malzeme ve çıktı satırları

> Ek alanlar `llx_mrp_production_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_mo` | integer |  | Üretim emri numarası |
| `origin_id` | integer |  | Kaynak kaydın numarası |
| `origin_type` | varchar | 10 | Kaynak kaydın türü |
| `position` | integer |  | Sıra |
| `fk_product` | integer |  | Ürün |
| `fk_warehouse` | integer |  | Depo |
| `qty` | real |  | Miktar |
| `qty_frozen` | smallint |  | Miktar üretim miktarından bağımsız mı? |
| `disable_stock_change` | smallint |  | Stok hareketi yapılmasın mı? |
| `batch` | varchar | 128 | Lot veya seri numarası |
| `role` | varchar | 10 | Satırın rolü (`toconsume` tüketilecek, `toproduce` üretilecek, `consumed` tüketildi, `produced` üretildi) |
| `fk_mrp_production` | integer |  | Tüketilen satırın bağlı olduğu üretim satırı |
| `fk_stock_movement` | integer |  | Stok hareketi |
| `date_creation` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `fk_default_workstation` | integer |  | Varsayılan iş istasyonu |
| `fk_unit` | integer |  | Ölçü birimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_mo` | [`llx_mrp_mo`](#llx_mrp_mo) | rowid ile eşleşir |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | rowid ile eşleşir |
| `fk_warehouse` | [`llx_entrepot`](03-stok.md#llx_entrepot) | rowid ile eşleşir |
| `fk_stock_movement` | [`llx_stock_mouvement`](03-stok.md#llx_stock_mouvement) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_default_workstation` | [`llx_workstation_workstation`](#llx_workstation_workstation) | rowid ile eşleşir |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | rowid ile eşleşir |

## llx_workstation_workstation

İş istasyonları

> Ek alanlar `llx_workstation_workstation_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `ref` | varchar | 128 | Belge veya kayıt numarası |
| `label` | varchar | 255 | Ad |
| `type` | varchar | 7 | Tür |
| `note_public` | text |  | Belgede görünen not |
| `entity` | int |  | Şirket numarası (çok şirketli kullanımda) |
| `note_private` | text |  | İç not |
| `date_creation` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `status` | smallint |  | Durum |
| `nb_operators_required` | integer |  | Gereken çalışan sayısı |
| `thm_operator_estimated` | double |  | Tahmini işçilik saat ücreti |
| `thm_machine_estimated` | double |  | Tahmini makine saat ücreti |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_workstation_workstation_resource

İş istasyonunun kaynakları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_resource` | integer |  | Kaynak |
| `fk_workstation` | integer |  | İş istasyonu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_resource` | [`llx_resource`](13-proje.md#llx_resource) | rowid ile eşleşir |
| `fk_workstation` | [`llx_workstation_workstation`](#llx_workstation_workstation) | rowid ile eşleşir |

## llx_workstation_workstation_usergroup

İş istasyonunda çalışan gruplar

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_usergroup` | integer |  | Kullanıcı grubu |
| `fk_workstation` | integer |  | İş istasyonu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_usergroup` | [`llx_usergroup`](20-sistem.md#llx_usergroup) | rowid ile eşleşir |
| `fk_workstation` | [`llx_workstation_workstation`](#llx_workstation_workstation) | rowid ile eşleşir |
