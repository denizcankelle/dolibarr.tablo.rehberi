# Satınalma Modülü

[← Ana sayfa](../README.md) · 13 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`llx_supplier_proposal`](#llx_supplier_proposal) | Tedarikçi fiyat talepleri | 43 |
| [`llx_supplier_proposaldet`](#llx_supplier_proposaldet) | Fiyat talebi satırları | 42 |
| [`llx_commande_fournisseur`](#llx_commande_fournisseur) | Satınalma siparişleri | 50 |
| [`llx_commande_fournisseurdet`](#llx_commande_fournisseurdet) | Satınalma siparişi satırları | 39 |
| [`llx_commande_fournisseur_log`](#llx_commande_fournisseur_log) | Satınalma siparişinin durum geçmişi | 7 |
| [`llx_reception`](#llx_reception) | Mal kabuller | 32 |
| [`llx_receptiondet_batch`](#llx_receptiondet_batch) | Mal kabul satırları (lot bilgisiyle) | 22 |
| [`llx_facture_fourn`](#llx_facture_fourn) | Tedarikçi faturaları | 59 |
| [`llx_facture_fourn_det`](#llx_facture_fourn_det) | Tedarikçi faturası satırları | 40 |
| [`llx_facture_fourn_rec`](#llx_facture_fourn_rec) | Yinelenen tedarikçi faturası şablonları | 43 |
| [`llx_facture_fourn_det_rec`](#llx_facture_fourn_det_rec) | Yinelenen tedarikçi faturası şablonunun satırları | 41 |
| [`llx_paiementfourn`](#llx_paiementfourn) | Tedarikçi ödemeleri | 16 |
| [`llx_paiementfourn_facturefourn`](#llx_paiementfourn_facturefourn) | Ödemenin tedarikçi faturalarına dağılımı | 7 |

## llx_supplier_proposal

Tedarikçi fiyat talepleri

> Ek alanlar `llx_supplier_proposal_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `ref` | varchar | 30 | Belge veya kayıt numarası |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `ref_ext` | varchar | 255 | Dış sistemdeki numarası |
| `fk_soc` | integer |  | Cari |
| `fk_projet` | integer |  | Proje |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `datec` | datetime |  | Kayıt zamanı |
| `date_valid` | datetime |  | Onay tarihi |
| `date_cloture` | datetime |  | Kapanış tarihi |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `fk_user_valid` | integer |  | Onaylayan kullanıcı |
| `fk_user_cloture` | integer |  | Kapatan kullanıcı |
| `fk_statut` | smallint |  | Durum (0 taslak, 1 onaylı, 2 kabul edildi, 3 reddedildi, 4 faturalandı veya kapandı) |
| `price` | double |  | Fiyat |
| `remise_percent` | double |  | İskonto yüzdesi |
| `remise_absolue` | double |  | Tutar olarak iskonto (kullanım dışı) |
| `remise` | double |  | Toplam iskonto |
| `total_ht` | double | 24,8 | KDV hariç toplam |
| `total_tva` | double | 24,8 | Toplam KDV |
| `localtax1` | double | 24,8 | Yerel vergi 1 |
| `localtax2` | double | 24,8 | Yerel vergi 2 |
| `total_ttc` | double | 24,8 | KDV dahil toplam |
| `fk_account` | integer |  | Banka hesabı |
| `fk_currency` | varchar | 3 | Para birimi kodu |
| `fk_cond_reglement` | integer |  | Ödeme koşulu |
| `deposit_percent` | varchar | 63 | Avans yüzdesi |
| `fk_mode_reglement` | integer |  | Ödeme şekli |
| `note_private` | text |  | İç not |
| `note_public` | text |  | Belgede görünen not |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `last_main_doc` | varchar | 255 | Son oluşturulan belge dosyası |
| `date_livraison` | date |  | İstenen teslim tarihi |
| `fk_shipping_method` | integer |  | Sevkiyat yöntemi |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |
| `fk_multicurrency` | integer |  | Para birimi |
| `multicurrency_code` | varchar | 3 | Belgenin para birimi |
| `multicurrency_tx` | double | 24,8 | Belge anındaki kur |
| `multicurrency_total_ht` | double | 24,8 | KDV hariç toplam (belge para birimi) |
| `multicurrency_total_tva` | double | 24,8 | Toplam KDV (belge para birimi) |
| `multicurrency_total_ttc` | double | 24,8 | KDV dahil toplam (belge para birimi) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_cloture` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_account` | [`llx_bank_account`](08-banka.md#llx_bank_account) | rowid ile eşleşir |
| `fk_cond_reglement` | [`llx_c_payment_term`](19-sozluk.md#llx_c_payment_term) | rowid ile eşleşir |
| `fk_mode_reglement` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | id ile eşleşir |
| `fk_shipping_method` | [`llx_c_shipment_mode`](19-sozluk.md#llx_c_shipment_mode) | rowid ile eşleşir |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | rowid ile eşleşir |

## llx_supplier_proposaldet

Fiyat talebi satırları

> Ek alanlar `llx_supplier_proposaldet_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_supplier_proposal` | integer |  | Fiyat talebi |
| `fk_parent_line` | integer |  | Bağlı olduğu üst satır |
| `fk_product` | integer |  | Ürün |
| `label` | varchar | 255 | Ad |
| `description` | text |  | Açıklama |
| `fk_remise_except` | integer |  | Uygulanan iskonto |
| `vat_src_code` | varchar | 10 | KDV oranı kodu |
| `tva_tx` | double | 7,4 | KDV oranı |
| `localtax1_tx` | double | 7,4 | Yerel vergi 1 oranı |
| `localtax1_type` | varchar | 10 | Yerel vergi 1 türü |
| `localtax2_tx` | double | 7,4 | Yerel vergi 2 oranı |
| `localtax2_type` | varchar | 10 | Yerel vergi 2 türü |
| `qty` | double |  | Miktar |
| `remise_percent` | double |  | İskonto yüzdesi |
| `remise` | double |  | Toplam iskonto |
| `price` | double |  | Fiyat |
| `subprice` | double | 24,8 | KDV hariç birim fiyat |
| `subprice_ttc` | double | 24,8 | KDV dahil birim fiyat |
| `total_ht` | double | 24,8 | KDV hariç toplam |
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
| `special_code` | integer |  | Özel satır kodu |
| `rang` | integer |  | Satır sırası |
| `ref_fourn` | varchar | 128 | Tedarikçinin ürün kodu |
| `fk_multicurrency` | integer |  | Para birimi |
| `multicurrency_code` | varchar | 3 | Belgenin para birimi |
| `multicurrency_subprice` | double | 24,8 | Birim fiyat (belge para birimi) |
| `multicurrency_subprice_ttc` | double | 24,8 | KDV dahil birim fiyat (belge para birimi) |
| `multicurrency_total_ht` | double | 24,8 | KDV hariç toplam (belge para birimi) |
| `multicurrency_total_tva` | double | 24,8 | Toplam KDV (belge para birimi) |
| `multicurrency_total_ttc` | double | 24,8 | KDV dahil toplam (belge para birimi) |
| `fk_unit` | integer |  | Ölçü birimi |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_supplier_proposal` | [`llx_supplier_proposal`](#llx_supplier_proposal) | rowid ile eşleşir |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | rowid ile eşleşir |
| `fk_remise_except` | [`llx_societe_remise_except`](01-cari.md#llx_societe_remise_except) | rowid ile eşleşir |
| `fk_product_fournisseur_price` | [`llx_product_fournisseur_price`](02-urun.md#llx_product_fournisseur_price) | rowid ile eşleşir |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | rowid ile eşleşir |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | rowid ile eşleşir |

## llx_commande_fournisseur

Satınalma siparişleri

> Ek alanlar `llx_commande_fournisseur_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `ref` | varchar | 180 | Belge veya kayıt numarası |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `ref_ext` | varchar | 255 | Dış sistemdeki numarası |
| `ref_supplier` | varchar | 255 | Tedarikçinin numarası |
| `fk_soc` | integer |  | Cari |
| `fk_projet` | integer |  | Proje |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `date_creation` | datetime |  | Kayıt zamanı |
| `date_valid` | datetime |  | Onay tarihi |
| `date_approve` | datetime |  | Yetkili onayı tarihi |
| `date_approve2` | datetime |  | İkinci onay tarihi |
| `date_commande` | date |  | Sipariş tarihi |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `fk_user_valid` | integer |  | Onaylayan kullanıcı |
| `fk_user_approve` | integer |  | Onayı veren yetkili |
| `fk_user_approve2` | integer |  | İkinci onayı veren kullanıcı |
| `source` | smallint |  | Rolün kaynağı (`internal` kullanıcı, `external` cari kişisi) |
| `fk_statut` | smallint |  | Durum (0 taslak, 1 onaya gönderildi, 2 onaylandı, 3 sipariş verildi, 4 kısmen teslim alındı, 5 tamamı teslim alındı, 6 ve 7 iptal, 9 reddedildi) |
| `billed` | smallint |  | Faturalandı mı? |
| `amount_ht` | double | 24,8 | KDV hariç tutar |
| `remise_percent` | real |  | İskonto yüzdesi |
| `remise` | real |  | Toplam iskonto |
| `total_tva` | double | 24,8 | Toplam KDV |
| `localtax1` | double | 24,8 | Yerel vergi 1 |
| `localtax2` | double | 24,8 | Yerel vergi 2 |
| `total_ht` | double | 24,8 | KDV hariç toplam |
| `total_ttc` | double | 24,8 | KDV dahil toplam |
| `note_private` | text |  | İç not |
| `note_public` | text |  | Belgede görünen not |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `last_main_doc` | varchar | 255 | Son oluşturulan belge dosyası |
| `date_livraison` | datetime |  | İstenen teslim tarihi |
| `date_reception` | datetime |  | Teslim alma tarihi |
| `fk_account` | integer |  | Banka hesabı |
| `fk_cond_reglement` | integer |  | Ödeme koşulu |
| `deposit_percent` | varchar | 63 | Avans yüzdesi |
| `fk_mode_reglement` | integer |  | Ödeme şekli |
| `fk_input_method` | integer |  | Sipariş verme yöntemi |
| `fk_incoterms` | integer |  | Teslim şekli (Incoterms) |
| `location_incoterms` | varchar | 255 | Teslim yeri |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |
| `fk_multicurrency` | integer |  | Para birimi |
| `multicurrency_code` | varchar | 3 | Belgenin para birimi |
| `multicurrency_tx` | double | 24,8 | Belge anındaki kur |
| `multicurrency_total_ht` | double | 24,8 | KDV hariç toplam (belge para birimi) |
| `multicurrency_total_tva` | double | 24,8 | Toplam KDV (belge para birimi) |
| `multicurrency_total_ttc` | double | 24,8 | KDV dahil toplam (belge para birimi) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_approve` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_approve2` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_account` | [`llx_bank_account`](08-banka.md#llx_bank_account) | rowid ile eşleşir |
| `fk_cond_reglement` | [`llx_c_payment_term`](19-sozluk.md#llx_c_payment_term) | rowid ile eşleşir |
| `fk_mode_reglement` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | id ile eşleşir |
| `fk_input_method` | [`llx_c_input_method`](19-sozluk.md#llx_c_input_method) | rowid ile eşleşir |
| `fk_incoterms` | [`llx_c_incoterms`](19-sozluk.md#llx_c_incoterms) | rowid ile eşleşir |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | rowid ile eşleşir |

## llx_commande_fournisseurdet

Satınalma siparişi satırları

> Ek alanlar `llx_commande_fournisseurdet_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_commande` | integer |  | Satınalma siparişi numarası |
| `fk_parent_line` | integer |  | Bağlı olduğu üst satır |
| `fk_product` | integer |  | Ürün |
| `ref` | varchar | 128 | Belge veya kayıt numarası |
| `label` | varchar | 255 | Ad |
| `description` | text |  | Açıklama |
| `vat_src_code` | varchar | 10 | KDV oranı kodu |
| `tva_tx` | double | 7,4 | KDV oranı |
| `localtax1_tx` | double | 7,4 | Yerel vergi 1 oranı |
| `localtax1_type` | varchar | 10 | Yerel vergi 1 türü |
| `localtax2_tx` | double | 7,4 | Yerel vergi 2 oranı |
| `localtax2_type` | varchar | 10 | Yerel vergi 2 türü |
| `qty` | real |  | Miktar |
| `remise_percent` | real |  | İskonto yüzdesi |
| `remise` | real |  | Toplam iskonto |
| `subprice` | double | 24,8 | KDV hariç birim fiyat |
| `subprice_ttc` | double | 24,8 | KDV dahil birim fiyat |
| `total_ht` | double | 24,8 | KDV hariç toplam |
| `total_tva` | double | 24,8 | Toplam KDV |
| `total_localtax1` | double | 24,8 | Toplam yerel vergi 1 |
| `total_localtax2` | double | 24,8 | Toplam yerel vergi 2 |
| `total_ttc` | double | 24,8 | KDV dahil toplam |
| `product_type` | integer |  | Satır türü (0 ürün, 1 hizmet) |
| `date_start` | datetime |  | Başlangıç tarihi |
| `date_end` | datetime |  | Bitiş tarihi |
| `info_bits` | integer |  | Fransa'ya özgü KDV işareti |
| `special_code` | integer |  | Özel satır kodu |
| `rang` | integer |  | Satır sırası |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `fk_unit` | integer |  | Ölçü birimi |
| `fk_multicurrency` | integer |  | Para birimi |
| `multicurrency_code` | varchar | 3 | Belgenin para birimi |
| `multicurrency_subprice` | double | 24,8 | Birim fiyat (belge para birimi) |
| `multicurrency_subprice_ttc` | double | 24,8 | KDV dahil birim fiyat (belge para birimi) |
| `multicurrency_total_ht` | double | 24,8 | KDV hariç toplam (belge para birimi) |
| `multicurrency_total_tva` | double | 24,8 | Toplam KDV (belge para birimi) |
| `multicurrency_total_ttc` | double | 24,8 | KDV dahil toplam (belge para birimi) |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_commande` | [`llx_commande_fournisseur`](#llx_commande_fournisseur) | rowid ile eşleşir |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | rowid ile eşleşir |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | rowid ile eşleşir |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | rowid ile eşleşir |

## llx_commande_fournisseur_log

Satınalma siparişinin durum geçmişi

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `datelog` | datetime |  | İşlem zamanı |
| `fk_commande` | integer |  | Satınalma siparişi numarası |
| `fk_statut` | smallint |  | Durum |
| `fk_user` | integer |  | Kullanıcı |
| `comment` | varchar | 255 | Yorum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_commande` | [`llx_commande_fournisseur`](#llx_commande_fournisseur) | rowid ile eşleşir |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_reception

Mal kabuller

> Ek alanlar `llx_reception_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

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
| `ref_ext` | varchar | 30 | Dış sistemdeki numarası |
| `ref_supplier` | varchar | 255 | Tedarikçinin numarası |
| `date_creation` | datetime |  | Kayıt zamanı |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `date_valid` | datetime |  | Onay tarihi |
| `fk_user_valid` | integer |  | Onaylayan kullanıcı |
| `date_delivery` | datetime |  | Planlanan teslim tarihi |
| `date_reception` | datetime |  | Teslim alma tarihi |
| `fk_shipping_method` | integer |  | Sevkiyat yöntemi |
| `tracking_number` | varchar | 50 | Kargo takip numarası |
| `fk_statut` | smallint |  | Durum (0 taslak, 1 onaylı, 2 faturalandı veya kapandı) |
| `billed` | smallint |  | Faturalandı mı? |
| `height` | float |  | Yükseklik |
| `width` | float |  | Genişlik |
| `size_units` | integer |  | Boyut birimi |
| `size` | float |  | Boyut |
| `weight_units` | integer |  | Ağırlık birimi |
| `weight` | float |  | Ağırlık |
| `note_private` | text |  | İç not |
| `note_public` | text |  | Belgede görünen not |
| `model_pdf` | varchar | 255 | PDF şablonu |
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

## llx_receptiondet_batch

Mal kabul satırları (lot bilgisiyle)

> Ek alanlar `llx_receptiondet_batch_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_reception` | integer |  | Mal kabul |
| `fk_element` | integer |  | Bağlı kaydın numarası |
| `fk_elementdet` | integer |  | Kaynak belgenin satırı |
| `element_type` | varchar | 50 | Bağlı kaydın türü |
| `fk_product` | integer |  | Ürün |
| `description` | text |  | Açıklama |
| `qty` | float |  | Miktar |
| `fk_unit` | integer |  | Ölçü birimi |
| `fk_entrepot` | integer |  | Depo |
| `fk_projet` | integer |  | Proje |
| `comment` | varchar | 255 | Yorum |
| `batch` | varchar | 128 | Lot veya seri numarası |
| `eatby` | date |  | Son tüketim tarihi |
| `sellby` | date |  | Son satış tarihi |
| `status` | integer |  | Durum |
| `fk_user` | integer |  | Kullanıcı |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `cost_price` | double | 24,8 | Maliyet fiyatı |
| `rang` | integer |  | Satır sırası |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_reception` | [`llx_reception`](#llx_reception) | rowid ile eşleşir |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | rowid ile eşleşir |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | rowid ile eşleşir |
| `fk_entrepot` | [`llx_entrepot`](03-stok.md#llx_entrepot) | rowid ile eşleşir |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | rowid ile eşleşir |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_facture_fourn

Tedarikçi faturaları

> Ek alanlar `llx_facture_fourn_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `ref` | varchar | 180 | Belge veya kayıt numarası |
| `ref_supplier` | varchar | 180 | Tedarikçinin numarası |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `ref_ext` | varchar | 255 | Dış sistemdeki numarası |
| `type` | smallint |  | Fatura türü (0 normal, 1 düzeltme, 2 iade, 3 avans) |
| `subtype` | smallint |  | Alt tip |
| `fk_soc` | integer |  | Cari |
| `datec` | datetime |  | Kayıt zamanı |
| `datef` | date |  | Fatura tarihi |
| `date_pointoftax` | date |  | Vergiyi doğuran olay tarihi |
| `date_valid` | date |  | Onay tarihi |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `date_closing` | datetime |  | Kapanış tarihi |
| `libelle` | varchar | 255 | Ad |
| `paye` | smallint |  | Tamamı ödendi mi? |
| `amount` | double | 24,8 | Tutar |
| `remise` | double | 24,8 | Toplam iskonto |
| `close_code` | varchar | 16 | Ödenmeden kapatma nedeni |
| `close_missing_amount` | double | 24,8 | Eksik ödenen tutar |
| `close_note` | varchar | 128 | Kapatma notu |
| `vat_reverse_charge` | tinyint |  | KDV'yi alıcı mı öder? (sorumlu sıfatıyla) |
| `tva` | double | 24,8 | KDV tutarı |
| `total_tva` | double | 24,8 | Toplam KDV |
| `localtax1` | double | 24,8 | Yerel vergi 1 |
| `localtax2` | double | 24,8 | Yerel vergi 2 |
| `revenuestamp` | double | 24,8 | Damga vergisi tutarı |
| `total_ht` | double | 24,8 | KDV hariç toplam |
| `total_ttc` | double | 24,8 | KDV dahil toplam |
| `fk_statut` | smallint |  | Durum (0 taslak, 1 onaylı ve ödenmemiş, 2 kapalı, 3 terk edilmiş) |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `fk_user_valid` | integer |  | Onaylayan kullanıcı |
| `fk_user_closing` | integer |  | Kapatan kullanıcı |
| `fk_fac_rec_source` | integer |  | Üretildiği yinelenen fatura şablonu |
| `fk_facture_source` | integer |  | İade veya düzeltme yapılan asıl fatura |
| `fk_projet` | integer |  | Proje |
| `fk_account` | integer |  | Banka hesabı |
| `fk_cond_reglement` | integer |  | Ödeme koşulu |
| `fk_mode_reglement` | integer |  | Ödeme şekli |
| `date_lim_reglement` | date |  | Ödeme vadesi |
| `payment_reference` | varchar | 25 | Ödeme referansı |
| `fk_thirdparty_rib_id` | integer |  | Carinin banka hesabı |
| `dispute_status` | integer |  | İtiraz var mı? |
| `note_private` | text |  | İç not |
| `note_public` | text |  | Belgede görünen not |
| `fk_incoterms` | integer |  | Teslim şekli (Incoterms) |
| `location_incoterms` | varchar | 255 | Teslim yeri |
| `fk_transport_mode` | integer |  | Taşıma şekli |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `last_main_doc` | varchar | 255 | Son oluşturulan belge dosyası |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |
| `fk_multicurrency` | integer |  | Para birimi |
| `multicurrency_code` | varchar | 3 | Belgenin para birimi |
| `multicurrency_tx` | double | 24,8 | Belge anındaki kur |
| `multicurrency_total_ht` | double | 24,8 | KDV hariç toplam (belge para birimi) |
| `multicurrency_total_tva` | double | 24,8 | Toplam KDV (belge para birimi) |
| `multicurrency_total_ttc` | double | 24,8 | KDV dahil toplam (belge para birimi) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_closing` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_fac_rec_source` | [`llx_facture_rec`](06-satis-fatura.md#llx_facture_rec) | rowid ile eşleşir |
| `fk_facture_source` | [`llx_facture`](06-satis-fatura.md#llx_facture) | rowid ile eşleşir |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | rowid ile eşleşir |
| `fk_account` | [`llx_bank_account`](08-banka.md#llx_bank_account) | rowid ile eşleşir |
| `fk_cond_reglement` | [`llx_c_payment_term`](19-sozluk.md#llx_c_payment_term) | rowid ile eşleşir |
| `fk_mode_reglement` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | id ile eşleşir |
| `fk_thirdparty_rib_id` | [`llx_societe_rib`](01-cari.md#llx_societe_rib) | rowid ile eşleşir |
| `fk_incoterms` | [`llx_c_incoterms`](19-sozluk.md#llx_c_incoterms) | rowid ile eşleşir |
| `fk_transport_mode` | [`llx_c_transport_mode`](19-sozluk.md#llx_c_transport_mode) | rowid ile eşleşir |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | rowid ile eşleşir |

## llx_facture_fourn_det

Tedarikçi faturası satırları

> Ek alanlar `llx_facture_fourn_det_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_facture_fourn` | integer |  | Tedarikçi faturası numarası |
| `fk_parent_line` | integer |  | Bağlı olduğu üst satır |
| `fk_product` | integer |  | Ürün |
| `ref` | varchar | 128 | Belge veya kayıt numarası |
| `label` | varchar | 255 | Ad |
| `description` | text |  | Açıklama |
| `pu_ht` | double | 24,8 | KDV hariç birim fiyat |
| `pu_ttc` | double | 24,8 | KDV dahil birim fiyat |
| `qty` | real |  | Miktar |
| `remise_percent` | real |  | İskonto yüzdesi |
| `fk_remise_except` | integer |  | Uygulanan iskonto |
| `vat_src_code` | varchar | 10 | KDV oranı kodu |
| `tva_tx` | double | 7,4 | KDV oranı |
| `localtax1_tx` | double | 7,4 | Yerel vergi 1 oranı |
| `localtax1_type` | varchar | 10 | Yerel vergi 1 türü |
| `localtax2_tx` | double | 7,4 | Yerel vergi 2 oranı |
| `localtax2_type` | varchar | 10 | Yerel vergi 2 türü |
| `total_ht` | double | 24,8 | KDV hariç toplam |
| `tva` | double | 24,8 | KDV tutarı |
| `total_localtax1` | double | 24,8 | Toplam yerel vergi 1 |
| `total_localtax2` | double | 24,8 | Toplam yerel vergi 2 |
| `total_ttc` | double | 24,8 | KDV dahil toplam |
| `product_type` | integer |  | Satır türü (0 ürün, 1 hizmet) |
| `date_start` | datetime |  | Başlangıç tarihi |
| `date_end` | datetime |  | Bitiş tarihi |
| `info_bits` | integer |  | Fransa'ya özgü KDV işareti |
| `fk_code_ventilation` | integer |  | Satırın bağlandığı muhasebe hesabı |
| `special_code` | integer |  | Özel satır kodu |
| `rang` | integer |  | Satır sırası |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `fk_unit` | integer |  | Ölçü birimi |
| `fk_multicurrency` | integer |  | Para birimi |
| `multicurrency_code` | varchar | 3 | Belgenin para birimi |
| `multicurrency_subprice` | double | 24,8 | Birim fiyat (belge para birimi) |
| `multicurrency_subprice_ttc` | double | 24,8 | KDV dahil birim fiyat (belge para birimi) |
| `multicurrency_total_ht` | double | 24,8 | KDV hariç toplam (belge para birimi) |
| `multicurrency_total_tva` | double | 24,8 | Toplam KDV (belge para birimi) |
| `multicurrency_total_ttc` | double | 24,8 | KDV dahil toplam (belge para birimi) |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_facture_fourn` | [`llx_facture_fourn`](#llx_facture_fourn) | rowid ile eşleşir |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | rowid ile eşleşir |
| `fk_remise_except` | [`llx_societe_remise_except`](01-cari.md#llx_societe_remise_except) | rowid ile eşleşir |
| `fk_code_ventilation` | [`llx_accounting_account`](09-muhasebe.md#llx_accounting_account) | rowid ile eşleşir |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | rowid ile eşleşir |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | rowid ile eşleşir |

## llx_facture_fourn_rec

Yinelenen tedarikçi faturası şablonları

> Ek alanlar `llx_facture_fourn_rec_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `titre` | varchar | 200 | Başlık |
| `ref_supplier` | varchar | 180 | Tedarikçinin numarası |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `subtype` | smallint |  | Alt tip |
| `fk_soc` | integer |  | Cari |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `suspended` | integer |  | Askıda mı? |
| `libelle` | varchar | 255 | Ad |
| `amount` | double | 24,8 | Tutar |
| `remise` | real |  | Toplam iskonto |
| `vat_src_code` | varchar | 10 | KDV oranı kodu |
| `localtax1` | double | 24,8 | Yerel vergi 1 |
| `localtax2` | double | 24,8 | Yerel vergi 2 |
| `total_ht` | double | 24,8 | KDV hariç toplam |
| `total_tva` | double | 24,8 | Toplam KDV |
| `total_ttc` | double | 24,8 | KDV dahil toplam |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `fk_projet` | integer |  | Proje |
| `fk_account` | integer |  | Banka hesabı |
| `fk_cond_reglement` | integer |  | Ödeme koşulu |
| `fk_mode_reglement` | integer |  | Ödeme şekli |
| `date_lim_reglement` | date |  | Ödeme vadesi |
| `note_private` | text |  | İç not |
| `note_public` | text |  | Belgede görünen not |
| `modelpdf` | varchar | 255 | PDF şablonu |
| `fk_multicurrency` | integer |  | Para birimi |
| `multicurrency_code` | varchar | 3 | Belgenin para birimi |
| `multicurrency_tx` | double | 24,8 | Belge anındaki kur |
| `multicurrency_total_ht` | double | 24,8 | KDV hariç toplam (belge para birimi) |
| `multicurrency_total_tva` | double | 24,8 | Toplam KDV (belge para birimi) |
| `multicurrency_total_ttc` | double | 24,8 | KDV dahil toplam (belge para birimi) |
| `usenewprice` | integer |  | Güncel fiyat kullanılsın mı? |
| `frequency` | integer |  | Tekrar sıklığı |
| `unit_frequency` | varchar | 2 | Tekrar birimi (gün, ay, yıl) |
| `date_when` | datetime |  | Sonraki üretim tarihi |
| `date_last_gen` | datetime |  | Son üretim tarihi |
| `nb_gen_done` | integer |  | Üretilen belge sayısı |
| `nb_gen_max` | integer |  | En çok üretilecek belge sayısı |
| `auto_validate` | integer |  | Üretilen belge onaylansın mı? |
| `generate_pdf` | integer |  | PDF üretilsin mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | rowid ile eşleşir |
| `fk_account` | [`llx_bank_account`](08-banka.md#llx_bank_account) | rowid ile eşleşir |
| `fk_cond_reglement` | [`llx_c_payment_term`](19-sozluk.md#llx_c_payment_term) | rowid ile eşleşir |
| `fk_mode_reglement` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | id ile eşleşir |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | rowid ile eşleşir |

## llx_facture_fourn_det_rec

Yinelenen tedarikçi faturası şablonunun satırları

> Ek alanlar `llx_facture_fourn_det_rec_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_facture_fourn` | integer |  | Yinelenen tedarikçi faturası şablonu numarası |
| `fk_parent_line` | integer |  | Bağlı olduğu üst satır |
| `fk_product` | integer |  | Ürün |
| `ref` | varchar | 50 | Belge veya kayıt numarası |
| `label` | varchar | 255 | Ad |
| `description` | text |  | Açıklama |
| `pu_ht` | double | 24,8 | KDV hariç birim fiyat |
| `pu_ttc` | double | 24,8 | KDV dahil birim fiyat |
| `qty` | real |  | Miktar |
| `remise_percent` | real |  | İskonto yüzdesi |
| `fk_remise_except` | integer |  | Uygulanan iskonto |
| `vat_src_code` | varchar | 10 | KDV oranı kodu |
| `tva_tx` | double | 7,4 | KDV oranı |
| `localtax1_tx` | double | 7,4 | Yerel vergi 1 oranı |
| `localtax1_type` | varchar | 10 | Yerel vergi 1 türü |
| `localtax2_tx` | double | 7,4 | Yerel vergi 2 oranı |
| `localtax2_type` | varchar | 10 | Yerel vergi 2 türü |
| `total_ht` | double | 24,8 | KDV hariç toplam |
| `total_tva` | double | 24,8 | Toplam KDV |
| `total_localtax1` | double | 24,8 | Toplam yerel vergi 1 |
| `total_localtax2` | double | 24,8 | Toplam yerel vergi 2 |
| `total_ttc` | double | 24,8 | KDV dahil toplam |
| `product_type` | integer |  | Satır türü (0 ürün, 1 hizmet) |
| `date_start` | integer |  | Başlangıç tarihi |
| `date_end` | integer |  | Bitiş tarihi |
| `info_bits` | integer |  | Fransa'ya özgü KDV işareti |
| `special_code` | integer |  | Özel satır kodu |
| `rang` | integer |  | Satır sırası |
| `fk_unit` | integer |  | Ölçü birimi |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `fk_multicurrency` | integer |  | Para birimi |
| `multicurrency_code` | varchar | 3 | Belgenin para birimi |
| `multicurrency_subprice` | double | 24,8 | Birim fiyat (belge para birimi) |
| `multicurrency_subprice_ttc` | double | 24,8 | KDV dahil birim fiyat (belge para birimi) |
| `multicurrency_total_ht` | double | 24,8 | KDV hariç toplam (belge para birimi) |
| `multicurrency_total_tva` | double | 24,8 | Toplam KDV (belge para birimi) |
| `multicurrency_total_ttc` | double | 24,8 | KDV dahil toplam (belge para birimi) |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_facture_fourn` | [`llx_facture_fourn_rec`](#llx_facture_fourn_rec) | rowid ile eşleşir |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | rowid ile eşleşir |
| `fk_remise_except` | [`llx_societe_remise_except`](01-cari.md#llx_societe_remise_except) | rowid ile eşleşir |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | rowid ile eşleşir |

## llx_paiementfourn

Tedarikçi ödemeleri

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `ref` | varchar | 30 | Belge veya kayıt numarası |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `datec` | datetime |  | Kayıt zamanı |
| `datep` | datetime |  | Ödeme tarihi |
| `amount` | double | 24,8 | Tutar |
| `multicurrency_amount` | double | 24,8 | Tutar (belge para birimi) |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `fk_paiement` | integer |  | Ödeme şekli |
| `num_paiement` | varchar | 50 | Ödeme veya çek numarası |
| `note` | text |  | Not |
| `fk_bank` | integer |  | Banka hareketi |
| `statut` | smallint |  | Durum |
| `model_pdf` | varchar | 255 | PDF şablonu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_paiement` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | id ile eşleşir |
| `fk_bank` | [`llx_bank`](08-banka.md#llx_bank) | rowid ile eşleşir |

## llx_paiementfourn_facturefourn

Ödemenin tedarikçi faturalarına dağılımı

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_paiementfourn` | integer |  | Tedarikçi ödemesi |
| `fk_facturefourn` | integer |  | Tedarikçi faturası |
| `amount` | double | 24,8 | Tutar |
| `multicurrency_code` | varchar | 3 | Belgenin para birimi |
| `multicurrency_tx` | double | 24,8 | Belge anındaki kur |
| `multicurrency_amount` | double | 24,8 | Tutar (belge para birimi) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_paiementfourn` | [`llx_paiementfourn`](#llx_paiementfourn) | rowid ile eşleşir |
| `fk_facturefourn` | [`llx_facture_fourn`](#llx_facture_fourn) | rowid ile eşleşir |
