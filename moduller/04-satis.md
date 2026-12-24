# Teklif ve Satış Siparişi Modülü

[← Ana sayfa](../README.md) · 7 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`llx_propal`](#llx_propal) | Müşteri teklifleri | 56 |
| [`llx_propaldet`](#llx_propaldet) | Teklif satırları | 42 |
| [`llx_propal_merge_pdf_product`](#llx_propal_merge_pdf_product) | Teklife eklenen ürün belgeleri | 9 |
| [`llx_commande`](#llx_commande) | Müşteri siparişleri | 59 |
| [`llx_commandedet`](#llx_commandedet) | Müşteri siparişi satırları | 44 |
| [`llx_contrat`](#llx_contrat) | Sözleşmeler ve abonelikler | 34 |
| [`llx_contratdet`](#llx_contratdet) | Sözleşme satırları | 46 |

## llx_propal

Müşteri teklifleri

> Ek alanlar `llx_propal_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `ref` | varchar | 30 | Belge veya kayıt numarası |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `ref_ext` | varchar | 255 | Dış sistemdeki numarası |
| `ref_client` | varchar | 255 | Müşterinin numarası |
| `fk_soc` | integer |  | Cari |
| `fk_projet` | integer |  | Proje |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `datec` | datetime |  | Kayıt zamanı |
| `datep` | date |  | Tarih |
| `fin_validite` | datetime |  | Geçerlilik bitişi |
| `date_valid` | datetime |  | Onay tarihi |
| `date_signature` | datetime |  | İmza tarihi |
| `date_cloture` | datetime |  | Kapanış tarihi |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `fk_user_valid` | integer |  | Onaylayan kullanıcı |
| `fk_user_signature` | integer |  | İmzalayan kullanıcı |
| `fk_user_cloture` | integer |  | Kapatan kullanıcı |
| `fk_statut` | smallint |  | Durum (0 taslak, 1 onaylı, 2 kabul edildi, 3 reddedildi, 4 faturalandı veya kapandı) |
| `price` | real |  | Fiyat |
| `remise_percent` | real |  | İskonto yüzdesi |
| `remise_absolue` | real |  | Tutar olarak iskonto (kullanım dışı) |
| `remise` | real |  | Toplam iskonto |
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
| `online_sign_ip` | varchar | 48 | Çevrim içi imzanın IP adresi |
| `online_sign_name` | varchar | 64 | Çevrim içi imzalayanın adı |
| `note_private` | text |  | İç not |
| `note_public` | text |  | Belgede görünen not |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `last_main_doc` | varchar | 255 | Son oluşturulan belge dosyası |
| `date_livraison` | date |  | İstenen teslim tarihi |
| `fk_shipping_method` | integer |  | Sevkiyat yöntemi |
| `fk_warehouse` | integer |  | Depo |
| `fk_availability` | integer |  | Teslim süresi |
| `fk_input_reason` | integer |  | Kaynağı (web, telefon, kampanya gibi) |
| `fk_incoterms` | integer |  | Teslim şekli (Incoterms) |
| `location_incoterms` | varchar | 255 | Teslim yeri |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |
| `fk_delivery_address` | integer |  | Teslim adresi |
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
| `fk_user_signature` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_cloture` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_account` | [`llx_bank_account`](08-banka.md#llx_bank_account) | rowid ile eşleşir |
| `fk_cond_reglement` | [`llx_c_payment_term`](19-sozluk.md#llx_c_payment_term) | rowid ile eşleşir |
| `fk_mode_reglement` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | id ile eşleşir |
| `fk_shipping_method` | [`llx_c_shipment_mode`](19-sozluk.md#llx_c_shipment_mode) | rowid ile eşleşir |
| `fk_warehouse` | [`llx_entrepot`](03-stok.md#llx_entrepot) | rowid ile eşleşir |
| `fk_availability` | [`llx_c_availability`](19-sozluk.md#llx_c_availability) | rowid ile eşleşir |
| `fk_input_reason` | [`llx_c_input_reason`](19-sozluk.md#llx_c_input_reason) | rowid ile eşleşir |
| `fk_incoterms` | [`llx_c_incoterms`](19-sozluk.md#llx_c_incoterms) | rowid ile eşleşir |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | rowid ile eşleşir |

## llx_propaldet

Teklif satırları

> Ek alanlar `llx_propaldet_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_propal` | integer |  | Müşteri teklifi numarası |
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
| `qty` | real |  | Miktar |
| `remise_percent` | real |  | İskonto yüzdesi |
| `remise` | real |  | Toplam iskonto |
| `price` | real |  | Fiyat |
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
| `fk_unit` | integer |  | Ölçü birimi |
| `fk_multicurrency` | integer |  | Para birimi |
| `multicurrency_code` | varchar | 3 | Belgenin para birimi |
| `multicurrency_subprice` | double | 24,8 | Birim fiyat (belge para birimi) |
| `multicurrency_subprice_ttc` | double | 24,8 | KDV dahil birim fiyat (belge para birimi) |
| `multicurrency_total_ht` | double | 24,8 | KDV hariç toplam (belge para birimi) |
| `multicurrency_total_tva` | double | 24,8 | Toplam KDV (belge para birimi) |
| `multicurrency_total_ttc` | double | 24,8 | KDV dahil toplam (belge para birimi) |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_propal` | [`llx_propal`](#llx_propal) | rowid ile eşleşir |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | rowid ile eşleşir |
| `fk_remise_except` | [`llx_societe_remise_except`](01-cari.md#llx_societe_remise_except) | rowid ile eşleşir |
| `fk_product_fournisseur_price` | [`llx_product_fournisseur_price`](02-urun.md#llx_product_fournisseur_price) | rowid ile eşleşir |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | rowid ile eşleşir |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | rowid ile eşleşir |

## llx_propal_merge_pdf_product

Teklife eklenen ürün belgeleri

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_product` | integer |  | Ürün |
| `file_name` | varchar | 200 | Dosya adı |
| `lang` | varchar | 5 | Dil |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_mod` | integer |  | Son değiştiren kullanıcı |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_mod` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_commande

Müşteri siparişleri

> Ek alanlar `llx_commande_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `ref` | varchar | 30 | Belge veya kayıt numarası |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `ref_ext` | varchar | 255 | Dış sistemdeki numarası |
| `ref_client` | varchar | 255 | Müşterinin numarası |
| `fk_soc` | integer |  | Cari |
| `fk_projet` | integer |  | Proje |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `date_creation` | datetime |  | Kayıt zamanı |
| `date_valid` | datetime |  | Onay tarihi |
| `date_cloture` | datetime |  | Kapanış tarihi |
| `date_commande` | date |  | Sipariş tarihi |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `fk_user_valid` | integer |  | Onaylayan kullanıcı |
| `fk_user_cloture` | integer |  | Kapatan kullanıcı |
| `source` | smallint |  | Rolün kaynağı (`internal` kullanıcı, `external` cari kişisi) |
| `fk_statut` | smallint |  | Durum (-1 iptal, 0 taslak, 1 onaylı, 2 sevk sürecinde, 3 teslim edildi) |
| `amount_ht` | double | 24,8 | KDV hariç tutar |
| `remise_percent` | real |  | İskonto yüzdesi |
| `remise_absolue` | real |  | Tutar olarak iskonto (kullanım dışı) |
| `remise` | real |  | Toplam iskonto |
| `total_tva` | double | 24,8 | Toplam KDV |
| `localtax1` | double | 24,8 | Yerel vergi 1 |
| `localtax2` | double | 24,8 | Yerel vergi 2 |
| `revenuestamp` | double | 24,8 | Damga vergisi tutarı |
| `total_ht` | double | 24,8 | KDV hariç toplam |
| `total_ttc` | double | 24,8 | KDV dahil toplam |
| `signed_status` | smallint |  | İmza durumu |
| `note_private` | text |  | İç not |
| `note_public` | text |  | Belgede görünen not |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `last_main_doc` | varchar | 255 | Son oluşturulan belge dosyası |
| `module_source` | varchar | 32 | Belgeyi oluşturan modül (POS gibi) |
| `pos_source` | varchar | 32 | POS terminali |
| `facture` | tinyint |  | Faturalandı mı? |
| `fk_account` | integer |  | Banka hesabı |
| `fk_currency` | varchar | 3 | Para birimi kodu |
| `fk_cond_reglement` | integer |  | Ödeme koşulu |
| `deposit_percent` | varchar | 63 | Avans yüzdesi |
| `fk_mode_reglement` | integer |  | Ödeme şekli |
| `date_livraison` | datetime |  | İstenen teslim tarihi |
| `fk_shipping_method` | integer |  | Sevkiyat yöntemi |
| `fk_warehouse` | integer |  | Depo |
| `fk_availability` | integer |  | Teslim süresi |
| `fk_input_reason` | integer |  | Kaynağı (web, telefon, kampanya gibi) |
| `fk_delivery_address` | integer |  | Teslim adresi |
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
| `ip` | varchar | 250 | IP adresi |
| `user_agent` | varchar | 255 | Tarayıcı bilgisi |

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
| `fk_warehouse` | [`llx_entrepot`](03-stok.md#llx_entrepot) | rowid ile eşleşir |
| `fk_availability` | [`llx_c_availability`](19-sozluk.md#llx_c_availability) | rowid ile eşleşir |
| `fk_input_reason` | [`llx_c_input_reason`](19-sozluk.md#llx_c_input_reason) | rowid ile eşleşir |
| `fk_incoterms` | [`llx_c_incoterms`](19-sozluk.md#llx_c_incoterms) | rowid ile eşleşir |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | rowid ile eşleşir |

## llx_commandedet

Müşteri siparişi satırları

> Ek alanlar `llx_commandedet_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_commande` | integer |  | Sipariş numarası |
| `fk_parent_line` | integer |  | Bağlı olduğu üst satır |
| `fk_product` | integer |  | Ürün |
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
| `fk_remise_except` | integer |  | Uygulanan iskonto |
| `price` | real |  | Fiyat |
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
| `fk_unit` | integer |  | Ölçü birimi |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `ref_ext` | varchar | 255 | Dış sistemdeki numarası |
| `fk_commandefourndet` | integer |  | Satınalma siparişi satırının numarası |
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
| `fk_commande` | [`llx_commande`](#llx_commande) | rowid ile eşleşir |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | rowid ile eşleşir |
| `fk_remise_except` | [`llx_societe_remise_except`](01-cari.md#llx_societe_remise_except) | rowid ile eşleşir |
| `fk_product_fournisseur_price` | [`llx_product_fournisseur_price`](02-urun.md#llx_product_fournisseur_price) | rowid ile eşleşir |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | rowid ile eşleşir |
| `fk_commandefourndet` | [`llx_commande_fournisseurdet`](07-satinalma.md#llx_commande_fournisseurdet) | rowid ile eşleşir |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | rowid ile eşleşir |

## llx_contrat

Sözleşmeler ve abonelikler

> Ek alanlar `llx_contrat_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `ref` | varchar | 255 | Belge veya kayıt numarası |
| `ref_customer` | varchar | 255 | Müşterinin numarası |
| `ref_supplier` | varchar | 255 | Tedarikçinin numarası |
| `ref_ext` | varchar | 255 | Dış sistemdeki numarası |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `datec` | datetime |  | Kayıt zamanı |
| `date_contrat` | datetime |  | Sözleşme tarihi |
| `statut` | smallint |  | Durum |
| `fin_validite` | datetime |  | Geçerlilik bitişi |
| `date_cloture` | datetime |  | Kapanış tarihi |
| `fk_soc` | integer |  | Cari |
| `fk_projet` | integer |  | Proje |
| `fk_commercial_signature` | integer |  | Sözleşmeyi imzalayan temsilci |
| `fk_commercial_suivi` | integer |  | Sözleşmeyi izleyen temsilci |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `fk_user_cloture` | integer |  | Kapatan kullanıcı |
| `total_tva` | double | 24,8 | Toplam KDV |
| `localtax1` | double | 24,8 | Yerel vergi 1 |
| `localtax2` | double | 24,8 | Yerel vergi 2 |
| `revenuestamp` | double | 24,8 | Damga vergisi tutarı |
| `total_ht` | double | 24,8 | KDV hariç toplam |
| `total_ttc` | double | 24,8 | KDV dahil toplam |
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
| `fk_commercial_signature` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_commercial_suivi` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_cloture` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_contratdet

Sözleşme satırları

> Ek alanlar `llx_contratdet_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_contrat` | integer |  | Sözleşme |
| `fk_product` | integer |  | Ürün |
| `statut` | smallint |  | Hizmetin durumu (0 başlamadı, 4 açık, 5 kapalı) |
| `label` | text |  | Ad |
| `description` | text |  | Açıklama |
| `fk_remise_except` | integer |  | Uygulanan iskonto |
| `date_commande` | datetime |  | Sipariş tarihi |
| `date_ouverture_prevue` | datetime |  | Planlanan başlangıç tarihi |
| `date_ouverture` | datetime |  | Gerçek başlangıç tarihi |
| `date_fin_validite` | datetime |  | Planlanan bitiş tarihi |
| `date_cloture` | datetime |  | Kapanış tarihi |
| `vat_src_code` | varchar | 10 | KDV oranı kodu |
| `tva_tx` | double | 7,4 | KDV oranı |
| `localtax1_tx` | double | 7,4 | Yerel vergi 1 oranı |
| `localtax1_type` | varchar | 10 | Yerel vergi 1 türü |
| `localtax2_tx` | double | 7,4 | Yerel vergi 2 oranı |
| `localtax2_type` | varchar | 10 | Yerel vergi 2 türü |
| `qty` | real |  | Miktar |
| `remise_percent` | real |  | İskonto yüzdesi |
| `subprice` | double | 24,8 | KDV hariç birim fiyat |
| `subprice_ttc` | double | 24,8 | KDV dahil birim fiyat |
| `total_ht` | double | 24,8 | KDV hariç toplam |
| `total_tva` | double | 24,8 | Toplam KDV |
| `total_localtax1` | double | 24,8 | Toplam yerel vergi 1 |
| `total_localtax2` | double | 24,8 | Toplam yerel vergi 2 |
| `total_ttc` | double | 24,8 | KDV dahil toplam |
| `product_type` | integer |  | Satır türü (0 ürün, 1 hizmet) |
| `info_bits` | integer |  | Fransa'ya özgü KDV işareti |
| `rang` | integer |  | Satır sırası |
| `buy_price_ht` | double | 24,8 | KDV hariç alış veya maliyet fiyatı |
| `fk_product_fournisseur_price` | integer |  | Tedarikçi fiyatı |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_ouverture` | integer |  | Hizmeti açan kullanıcı |
| `fk_user_cloture` | integer |  | Kapatan kullanıcı |
| `commentaire` | text |  | Açıklama |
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
| `fk_contrat` | [`llx_contrat`](#llx_contrat) | rowid ile eşleşir |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | rowid ile eşleşir |
| `fk_remise_except` | [`llx_societe_remise_except`](01-cari.md#llx_societe_remise_except) | rowid ile eşleşir |
| `fk_product_fournisseur_price` | [`llx_product_fournisseur_price`](02-urun.md#llx_product_fournisseur_price) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_ouverture` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_cloture` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | rowid ile eşleşir |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | rowid ile eşleşir |
