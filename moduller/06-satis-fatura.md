# Müşteri Faturaları Modülü

[← Ana sayfa](../README.md) · 11 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`llx_facture`](#llx_facture) | Müşteri faturaları | 73 |
| [`llx_facturedet`](#llx_facturedet) | Müşteri faturası satırları | 51 |
| [`llx_facture_rec`](#llx_facture_rec) | Yinelenen fatura şablonları | 47 |
| [`llx_facturedet_rec`](#llx_facturedet_rec) | Yinelenen fatura şablonunun satırları | 44 |
| [`llx_paiement`](#llx_paiement) | Müşteri tahsilatları | 19 |
| [`llx_paiement_facture`](#llx_paiement_facture) | Tahsilatın faturalara dağılımı | 7 |
| [`llx_prelevement`](#llx_prelevement) | Otomatik tahsilat ve havale kayıtları | 5 |
| [`llx_prelevement_bons`](#llx_prelevement_bons) | Otomatik tahsilat ve havale emirleri | 17 |
| [`llx_prelevement_demande`](#llx_prelevement_demande) | Otomatik tahsilat ve havale talepleri | 20 |
| [`llx_prelevement_lignes`](#llx_prelevement_lignes) | Otomatik tahsilat emrinin satırları | 10 |
| [`llx_prelevement_rejet`](#llx_prelevement_rejet) | Reddedilen otomatik tahsilatlar | 9 |

## llx_facture

Müşteri faturaları

> Ek alanlar `llx_facture_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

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
| `type` | smallint |  | Fatura türü (0 normal, 1 düzeltme, 2 iade, 3 avans, 4 proforma, 5 hakediş) |
| `subtype` | smallint |  | Alt tip |
| `fk_soc` | integer |  | Cari |
| `datec` | datetime |  | Kayıt zamanı |
| `datef` | date |  | Fatura tarihi |
| `date_pointoftax` | date |  | Vergiyi doğuran olay tarihi |
| `date_valid` | date |  | Onay tarihi |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `date_closing` | datetime |  | Kapanış tarihi |
| `paye` | smallint |  | Tamamı ödendi mi? |
| `remise_percent` | real |  | İskonto yüzdesi |
| `remise_absolue` | real |  | Tutar olarak iskonto (kullanım dışı) |
| `remise` | real |  | Toplam iskonto |
| `close_code` | varchar | 16 | Ödenmeden kapatma nedeni |
| `close_missing_amount` | double | 24,8 | Eksik ödenen tutar |
| `close_note` | varchar | 128 | Kapatma notu |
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
| `module_source` | varchar | 32 | Belgeyi oluşturan modül (POS gibi) |
| `pos_source` | varchar | 32 | POS terminali |
| `pos_print_counter` | integer |  | Yazdırılma sayısı |
| `email_sent_counter` | integer |  | E-postayla gönderilme sayısı |
| `fk_fac_rec_source` | integer |  | Üretildiği yinelenen fatura şablonu |
| `fk_facture_source` | integer |  | İade veya düzeltme yapılan asıl fatura |
| `fk_projet` | integer |  | Proje |
| `increment` | varchar | 10 | Yinelenen faturanın sırası |
| `fk_account` | integer |  | Banka hesabı |
| `fk_currency` | varchar | 3 | Para birimi kodu |
| `fk_cond_reglement` | integer |  | Ödeme koşulu |
| `fk_mode_reglement` | integer |  | Ödeme şekli |
| `date_lim_reglement` | date |  | Ödeme vadesi |
| `payment_reference` | varchar | 25 | Ödeme referansı |
| `fk_thirdparty_rib_id` | integer |  | Carinin banka hesabı |
| `dispute_status` | integer |  | İtiraz var mı? |
| `note_private` | text |  | İç not |
| `note_public` | text |  | Belgede görünen not |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `last_main_doc` | varchar | 255 | Son oluşturulan belge dosyası |
| `fk_input_reason` | integer |  | Kaynağı (web, telefon, kampanya gibi) |
| `fk_incoterms` | integer |  | Teslim şekli (Incoterms) |
| `location_incoterms` | varchar | 255 | Teslim yeri |
| `fk_transport_mode` | integer |  | Taşıma şekli |
| `situation_cycle_ref` | integer |  | Hakediş serisinin numarası |
| `situation_counter` | smallint |  | Hakediş sırası |
| `situation_final` | smallint |  | Son hakediş mi? |
| `retained_warranty` | real |  | Teminat kesintisi yüzdesi |
| `retained_warranty_amount` | double | 24,8 | Teminat kesintisi tutarı |
| `retained_warranty_date_limit` | date |  | Teminatın ödenme tarihi |
| `retained_warranty_fk_cond_reglement` | integer |  | Teminatın ödeme koşulu |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |
| `is_also_delivery_note` | tinyint |  | İrsaliye yerine de geçiyor mu? |
| `fk_multicurrency` | integer |  | Para birimi |
| `multicurrency_code` | varchar | 3 | Belgenin para birimi |
| `multicurrency_tx` | double | 24,8 | Belge anındaki kur |
| `multicurrency_total_ht` | double | 24,8 | KDV hariç toplam (belge para birimi) |
| `multicurrency_total_tva` | double | 24,8 | Toplam KDV (belge para birimi) |
| `multicurrency_total_ttc` | double | 24,8 | KDV dahil toplam (belge para birimi) |
| `ip` | varchar | 250 | IP adresi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_closing` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_fac_rec_source` | [`llx_facture_rec`](#llx_facture_rec) | rowid ile eşleşir |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | rowid ile eşleşir |
| `fk_account` | [`llx_bank_account`](08-banka.md#llx_bank_account) | rowid ile eşleşir |
| `fk_cond_reglement` | [`llx_c_payment_term`](19-sozluk.md#llx_c_payment_term) | rowid ile eşleşir |
| `fk_mode_reglement` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | id ile eşleşir |
| `fk_thirdparty_rib_id` | [`llx_societe_rib`](01-cari.md#llx_societe_rib) | rowid ile eşleşir |
| `fk_input_reason` | [`llx_c_input_reason`](19-sozluk.md#llx_c_input_reason) | rowid ile eşleşir |
| `fk_incoterms` | [`llx_c_incoterms`](19-sozluk.md#llx_c_incoterms) | rowid ile eşleşir |
| `fk_transport_mode` | [`llx_c_transport_mode`](19-sozluk.md#llx_c_transport_mode) | rowid ile eşleşir |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | rowid ile eşleşir |

## llx_facturedet

Müşteri faturası satırları

> Ek alanlar `llx_facturedet_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_facture` | integer |  | Müşteri faturası numarası |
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
| `subprice` | double | 24,8 | KDV hariç birim fiyat |
| `subprice_ttc` | double | 24,8 | KDV dahil birim fiyat |
| `price` | double | 24,8 | Fiyat |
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
| `batch` | varchar | 128 | Lot veya seri numarası |
| `fk_warehouse` | integer |  | Depo |
| `special_code` | integer |  | Özel satır kodu |
| `rang` | integer |  | Satır sırası |
| `fk_contract_line` | integer |  | Sözleşme satırı |
| `fk_unit` | integer |  | Ölçü birimi |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `fk_code_ventilation` | integer |  | Satırın bağlandığı muhasebe hesabı |
| `situation_percent` | real |  | Tamamlanma yüzdesi |
| `fk_prev_id` | integer |  | Önceki hakedişteki satır |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `fk_multicurrency` | integer |  | Para birimi |
| `multicurrency_code` | varchar | 3 | Belgenin para birimi |
| `multicurrency_subprice` | double | 24,8 | Birim fiyat (belge para birimi) |
| `multicurrency_subprice_ttc` | double | 24,8 | KDV dahil birim fiyat (belge para birimi) |
| `multicurrency_total_ht` | double | 24,8 | KDV hariç toplam (belge para birimi) |
| `multicurrency_total_tva` | double | 24,8 | Toplam KDV (belge para birimi) |
| `multicurrency_total_ttc` | double | 24,8 | KDV dahil toplam (belge para birimi) |
| `ref_ext` | varchar | 255 | Dış sistemdeki numarası |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_facture` | [`llx_facture`](#llx_facture) | rowid ile eşleşir |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | rowid ile eşleşir |
| `fk_remise_except` | [`llx_societe_remise_except`](01-cari.md#llx_societe_remise_except) | rowid ile eşleşir |
| `fk_product_fournisseur_price` | [`llx_product_fournisseur_price`](02-urun.md#llx_product_fournisseur_price) | rowid ile eşleşir |
| `fk_warehouse` | [`llx_entrepot`](03-stok.md#llx_entrepot) | rowid ile eşleşir |
| `fk_contract_line` | [`llx_contratdet`](04-satis.md#llx_contratdet) | rowid ile eşleşir |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | rowid ile eşleşir |
| `fk_code_ventilation` | [`llx_accounting_account`](09-muhasebe.md#llx_accounting_account) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | rowid ile eşleşir |

## llx_facture_rec

Yinelenen fatura şablonları

> Ek alanlar `llx_facture_rec_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `titre` | varchar | 200 | Başlık |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `subtype` | smallint |  | Alt tip |
| `fk_soc` | integer |  | Cari |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `suspended` | integer |  | Askıda mı? |
| `amount` | double | 24,8 | Tutar |
| `remise` | real |  | Toplam iskonto |
| `remise_percent` | real |  | İskonto yüzdesi |
| `remise_absolue` | real |  | Tutar olarak iskonto (kullanım dışı) |
| `vat_src_code` | varchar | 10 | KDV oranı kodu |
| `total_tva` | double | 24,8 | Toplam KDV |
| `localtax1` | double | 24,8 | Yerel vergi 1 |
| `localtax2` | double | 24,8 | Yerel vergi 2 |
| `revenuestamp` | double | 24,8 | Damga vergisi tutarı |
| `total_ht` | double | 24,8 | KDV hariç toplam |
| `total_ttc` | double | 24,8 | KDV dahil toplam |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `fk_projet` | integer |  | Proje |
| `fk_cond_reglement` | integer |  | Ödeme koşulu |
| `fk_mode_reglement` | integer |  | Ödeme şekli |
| `date_lim_reglement` | date |  | Ödeme vadesi |
| `fk_account` | integer |  | Banka hesabı |
| `fk_societe_rib` | integer |  | Carinin banka hesabı |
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
| `rule_for_lines_dates` | varchar | 255 | Satır tarihlerini doldurma kuralı |
| `date_when` | datetime |  | Sonraki üretim tarihi |
| `date_last_gen` | datetime |  | Son üretim tarihi |
| `nb_gen_done` | integer |  | Üretilen belge sayısı |
| `nb_gen_max` | integer |  | En çok üretilecek belge sayısı |
| `auto_validate` | integer |  | Üretilen belge onaylansın mı? |
| `fk_email_template` | integer |  | E-posta şablonu |
| `generate_pdf` | integer |  | PDF üretilsin mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | rowid ile eşleşir |
| `fk_cond_reglement` | [`llx_c_payment_term`](19-sozluk.md#llx_c_payment_term) | rowid ile eşleşir |
| `fk_mode_reglement` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | id ile eşleşir |
| `fk_account` | [`llx_bank_account`](08-banka.md#llx_bank_account) | rowid ile eşleşir |
| `fk_societe_rib` | [`llx_societe_rib`](01-cari.md#llx_societe_rib) | rowid ile eşleşir |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | rowid ile eşleşir |
| `fk_email_template` | [`llx_c_email_templates`](19-sozluk.md#llx_c_email_templates) | rowid ile eşleşir |

## llx_facturedet_rec

Yinelenen fatura şablonunun satırları

> Ek alanlar `llx_facturedet_rec_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_facture` | integer |  | Yinelenen fatura şablonu numarası |
| `fk_parent_line` | integer |  | Bağlı olduğu üst satır |
| `fk_product` | integer |  | Ürün |
| `product_type` | integer |  | Satır türü (0 ürün, 1 hizmet) |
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
| `price` | double | 24,8 | Fiyat |
| `total_ht` | double | 24,8 | KDV hariç toplam |
| `total_tva` | double | 24,8 | Toplam KDV |
| `total_localtax1` | double | 24,8 | Toplam yerel vergi 1 |
| `total_localtax2` | double | 24,8 | Toplam yerel vergi 2 |
| `total_ttc` | double | 24,8 | KDV dahil toplam |
| `date_start_fill` | integer |  | Başlangıç tarihi otomatik dolsun mu? |
| `date_end_fill` | integer |  | Bitiş tarihi otomatik dolsun mu? |
| `info_bits` | integer |  | Fransa'ya özgü KDV işareti |
| `buy_price_ht` | double | 24,8 | KDV hariç alış veya maliyet fiyatı |
| `fk_product_fournisseur_price` | integer |  | Tedarikçi fiyatı |
| `special_code` | integer |  | Özel satır kodu |
| `rang` | integer |  | Satır sırası |
| `fk_contract_line` | integer |  | Sözleşme satırı |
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
| `fk_facture` | [`llx_facture_rec`](#llx_facture_rec) | rowid ile eşleşir |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | rowid ile eşleşir |
| `fk_product_fournisseur_price` | [`llx_product_fournisseur_price`](02-urun.md#llx_product_fournisseur_price) | rowid ile eşleşir |
| `fk_contract_line` | [`llx_contratdet`](04-satis.md#llx_contratdet) | rowid ile eşleşir |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | rowid ile eşleşir |

## llx_paiement

Müşteri tahsilatları

> Ek alanlar `llx_paiement_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `ref` | varchar | 30 | Belge veya kayıt numarası |
| `ref_ext` | varchar | 255 | Dış sistemdeki numarası |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `datep` | datetime |  | Tahsilat tarihi |
| `amount` | double | 24,8 | Tutar |
| `multicurrency_amount` | double | 24,8 | Tutar (belge para birimi) |
| `fk_paiement` | integer |  | Ödeme şekli |
| `num_paiement` | varchar | 50 | Ödeme veya çek numarası |
| `note` | text |  | Not |
| `ext_payment_id` | varchar | 255 | Dış ödeme sistemi kimliği |
| `ext_payment_site` | varchar | 128 | Dış ödeme sistemi |
| `fk_bank` | integer |  | Banka hareketi |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `statut` | smallint |  | Durum |
| `pos_change` | double | 24,8 | Para üstü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_paiement` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | id ile eşleşir |
| `fk_bank` | [`llx_bank`](08-banka.md#llx_bank) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_paiement_facture

Tahsilatın faturalara dağılımı

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_paiement` | integer |  | Bağlı kaydın numarası: tahsilat |
| `fk_facture` | integer |  | Müşteri faturası |
| `amount` | double | 24,8 | Tutar |
| `multicurrency_code` | varchar | 3 | Belgenin para birimi |
| `multicurrency_tx` | double | 24,8 | Belge anındaki kur |
| `multicurrency_amount` | double | 24,8 | Tutar (belge para birimi) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_paiement` | [`llx_paiement`](#llx_paiement) | rowid ile eşleşir |
| `fk_facture` | [`llx_facture`](#llx_facture) | rowid ile eşleşir |

## llx_prelevement

Otomatik tahsilat ve havale kayıtları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_facture` | integer |  | Müşteri faturası |
| `fk_facture_fourn` | integer |  | Tedarikçi faturası |
| `fk_salary` | integer |  | Maaş kaydı |
| `fk_prelevement_lignes` | integer |  | Otomatik tahsilat satırı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_facture` | [`llx_facture`](#llx_facture) | rowid ile eşleşir |
| `fk_facture_fourn` | [`llx_facture_fourn`](07-satinalma.md#llx_facture_fourn) | rowid ile eşleşir |
| `fk_salary` | [`llx_salary`](16-ik.md#llx_salary) | rowid ile eşleşir |
| `fk_prelevement_lignes` | [`llx_prelevement_lignes`](#llx_prelevement_lignes) | rowid ile eşleşir |

## llx_prelevement_bons

Otomatik tahsilat ve havale emirleri

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `type` | varchar | 16 | Tür |
| `ref` | varchar | 12 | Belge veya kayıt numarası |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `datec` | datetime |  | Kayıt zamanı |
| `amount` | double | 24,8 | Tutar |
| `statut` | smallint |  | Durum |
| `credite` | smallint |  | Hesaba geçti mi? |
| `note` | text |  | Not |
| `date_trans` | datetime |  | Bankaya gönderim tarihi |
| `method_trans` | smallint |  | Gönderim yöntemi |
| `fk_user_trans` | integer |  | Bankaya gönderen kullanıcı |
| `date_credit` | datetime |  | Hesaba geçiş tarihi |
| `fk_user_credit` | integer |  | Tahsilatı işleyen kullanıcı |
| `fk_bank_account` | integer |  | Banka hesabı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `tms` | timestamp |  | Son değişiklik zamanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_trans` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_credit` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_bank_account` | [`llx_bank_account`](08-banka.md#llx_bank_account) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_prelevement_demande

Otomatik tahsilat ve havale talepleri

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `fk_facture` | integer |  | Müşteri faturası |
| `fk_facture_fourn` | integer |  | Tedarikçi faturası |
| `fk_salary` | integer |  | Maaş kaydı |
| `sourcetype` | varchar | 32 | Kaynak kaydın türü |
| `amount` | double | 24,8 | Tutar |
| `date_demande` | datetime |  | Talep tarihi |
| `traite` | smallint |  | İşlendi mi? |
| `date_traite` | datetime |  | İşlenme tarihi |
| `fk_prelevement_bons` | integer |  | Otomatik tahsilat emri |
| `fk_user_demande` | integer |  | Talep eden kullanıcı |
| `fk_societe_rib` | integer |  | Carinin banka hesabı |
| `code_banque` | varchar | 128 | Banka kodu |
| `code_guichet` | varchar | 6 | Şube kodu |
| `number` | varchar | 255 | Numara |
| `cle_rib` | varchar | 5 | Hesap kontrol hanesi |
| `type` | varchar | 12 | Tür |
| `ext_payment_id` | varchar | 255 | Dış ödeme sistemi kimliği |
| `ext_payment_site` | varchar | 128 | Dış ödeme sistemi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_facture` | [`llx_facture`](#llx_facture) | rowid ile eşleşir |
| `fk_facture_fourn` | [`llx_facture_fourn`](07-satinalma.md#llx_facture_fourn) | rowid ile eşleşir |
| `fk_salary` | [`llx_salary`](16-ik.md#llx_salary) | rowid ile eşleşir |
| `fk_prelevement_bons` | [`llx_prelevement_bons`](#llx_prelevement_bons) | rowid ile eşleşir |
| `fk_user_demande` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_societe_rib` | [`llx_societe_rib`](01-cari.md#llx_societe_rib) | rowid ile eşleşir |

## llx_prelevement_lignes

Otomatik tahsilat emrinin satırları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_prelevement_bons` | integer |  | Otomatik tahsilat emri |
| `fk_soc` | integer |  | Cari |
| `fk_user` | integer |  | Kullanıcı |
| `statut` | smallint |  | Durum |
| `client_nom` | varchar | 255 | Müşteri adı |
| `amount` | double | 24,8 | Tutar |
| `fk_prelevement_demande` | integer |  | Otomatik tahsilat talebi |
| `note` | text |  | Not |
| `tms` | timestamp |  | Son değişiklik zamanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_prelevement_bons` | [`llx_prelevement_bons`](#llx_prelevement_bons) | rowid ile eşleşir |
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_prelevement_demande` | [`llx_prelevement_demande`](#llx_prelevement_demande) | rowid ile eşleşir |

## llx_prelevement_rejet

Reddedilen otomatik tahsilatlar

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_prelevement_lignes` | integer |  | Otomatik tahsilat satırı |
| `date_rejet` | datetime |  | Ret tarihi |
| `motif` | integer |  | Ret nedeni |
| `date_creation` | datetime |  | Kayıt zamanı |
| `fk_user_creation` | integer |  | Kaydı açan kullanıcı |
| `note` | text |  | Not |
| `afacturer` | tinyint |  | Masraf faturalanacak mı? |
| `fk_facture` | integer |  | Müşteri faturası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_prelevement_lignes` | [`llx_prelevement_lignes`](#llx_prelevement_lignes) | rowid ile eşleşir |
| `fk_user_creation` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_facture` | [`llx_facture`](#llx_facture) | rowid ile eşleşir |
