# Vergi, Masraf ve Borçlar Modülü

[← Ana sayfa](../README.md) · 17 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`llx_tva`](#llx_tva) | KDV beyan kayıtları | 16 |
| [`llx_payment_vat`](#llx_payment_vat) | KDV ödemeleri | 12 |
| [`llx_localtax`](#llx_localtax) | Yerel vergi ödemeleri | 12 |
| [`llx_chargesociales`](#llx_chargesociales) | Vergi ve sosyal giderler | 22 |
| [`llx_paiementcharge`](#llx_paiementcharge) | Vergi ve sosyal gider ödemeleri | 12 |
| [`llx_expensereport`](#llx_expensereport) | Masraf raporları | 44 |
| [`llx_expensereport_det`](#llx_expensereport_det) | Masraf raporu satırları | 39 |
| [`llx_expensereport_ik`](#llx_expensereport_ik) | Kilometre gideri hesaplama kuralları | 8 |
| [`llx_expensereport_rules`](#llx_expensereport_rules) | Masraf raporu kuralları | 12 |
| [`llx_payment_expensereport`](#llx_payment_expensereport) | Masraf raporu ödemeleri | 12 |
| [`llx_paymentexpensereport_expensereport`](#llx_paymentexpensereport_expensereport) | Ödemenin masraf raporlarına dağılımı | 7 |
| [`llx_deplacement`](#llx_deplacement) | Eski yolculuk ve gider kayıtları | 17 |
| [`llx_loan`](#llx_loan) | Krediler | 24 |
| [`llx_loan_schedule`](#llx_loan_schedule) | Kredi ödeme planı | 16 |
| [`llx_payment_loan`](#llx_payment_loan) | Kredi ödemeleri | 15 |
| [`llx_don`](#llx_don) | Bağışlar | 34 |
| [`llx_payment_donation`](#llx_payment_donation) | Bağış tahsilatları | 14 |

## llx_tva

KDV beyan kayıtları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `datec` | datetime |  | Kayıt zamanı |
| `datep` | date |  | Tarih |
| `datev` | date |  | Değer tarihi |
| `amount` | double | 24,8 | Tutar |
| `fk_typepayment` | integer |  | Ödeme şekli |
| `num_payment` | varchar | 50 | Ödeme veya çek numarası |
| `label` | varchar | 255 | Ad |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `note` | text |  | Not |
| `paye` | smallint |  | Tamamı ödendi mi? |
| `fk_account` | integer |  | Banka hesabı |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_typepayment` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | id ile eşleşir |
| `fk_account` | [`llx_bank_account`](08-banka.md#llx_bank_account) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_payment_vat

KDV ödemeleri

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_tva` | integer |  | KDV beyanı |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `datep` | datetime |  | Tarih |
| `amount` | double | 24,8 | Tutar |
| `fk_typepaiement` | integer |  | Ödeme şekli |
| `num_paiement` | varchar | 50 | Ödeme veya çek numarası |
| `note` | text |  | Not |
| `fk_bank` | integer |  | Banka hareketi |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_tva` | [`llx_tva`](#llx_tva) | rowid ile eşleşir |
| `fk_typepaiement` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | id ile eşleşir |
| `fk_bank` | [`llx_bank`](08-banka.md#llx_bank) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_localtax

Yerel vergi ödemeleri

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `localtaxtype` | tinyint |  | Yerel vergi türü |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `datep` | date |  | Tarih |
| `datev` | date |  | Değer tarihi |
| `amount` | double |  | Tutar |
| `label` | varchar | 255 | Ad |
| `note` | text |  | Not |
| `fk_bank` | integer |  | Banka hareketi |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_bank` | [`llx_bank`](08-banka.md#llx_bank) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_chargesociales

Vergi ve sosyal giderler

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `ref` | varchar | 16 | Belge veya kayıt numarası |
| `date_ech` | datetime |  | Ödeme vadesi |
| `libelle` | varchar | 80 | Ad |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `date_creation` | datetime |  | Kayıt zamanı |
| `date_valid` | datetime |  | Onay tarihi |
| `fk_user` | integer |  | Kullanıcı |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `fk_user_valid` | integer |  | Onaylayan kullanıcı |
| `fk_type` | integer |  | Tür kodu |
| `fk_account` | integer |  | Banka hesabı |
| `fk_mode_reglement` | integer |  | Ödeme şekli |
| `amount` | double | 24,8 | Tutar |
| `paye` | smallint |  | Tamamı ödendi mi? |
| `periode` | date |  | Ait olduğu dönem |
| `fk_projet` | integer |  | Proje |
| `note_private` | text |  | İç not |
| `note_public` | text |  | Belgede görünen not |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_account` | [`llx_bank_account`](08-banka.md#llx_bank_account) | rowid ile eşleşir |
| `fk_mode_reglement` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | id ile eşleşir |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | rowid ile eşleşir |

## llx_paiementcharge

Vergi ve sosyal gider ödemeleri

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_charge` | integer |  | Vergi veya sosyal gider numarası |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `datep` | datetime |  | Tarih |
| `amount` | double | 24,8 | Tutar |
| `fk_typepaiement` | integer |  | Ödeme şekli |
| `num_paiement` | varchar | 50 | Ödeme veya çek numarası |
| `note` | text |  | Not |
| `fk_bank` | integer |  | Banka hareketi |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_charge` | [`llx_chargesociales`](#llx_chargesociales) | rowid ile eşleşir |
| `fk_typepaiement` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | id ile eşleşir |
| `fk_bank` | [`llx_bank`](08-banka.md#llx_bank) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_expensereport

Masraf raporları

> Ek alanlar `llx_expensereport_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `ref` | varchar | 50 | Belge veya kayıt numarası |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `ref_ext` | integer |  | Dış sistemdeki numarası |
| `total_ht` | double | 24,8 | KDV hariç toplam |
| `total_tva` | double | 24,8 | Toplam KDV |
| `localtax1` | double | 24,8 | Yerel vergi 1 |
| `localtax2` | double | 24,8 | Yerel vergi 2 |
| `total_ttc` | double | 24,8 | KDV dahil toplam |
| `date_debut` | date |  | Başlangıç tarihi |
| `date_fin` | date |  | Bitiş tarihi |
| `date_create` | datetime |  | Kayıt zamanı |
| `date_valid` | datetime |  | Onay tarihi |
| `date_approve` | datetime |  | Yetkili onayı tarihi |
| `date_refuse` | datetime |  | Ret tarihi |
| `date_cancel` | datetime |  | İptal tarihi |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `fk_user_valid` | integer |  | Onaylayan kullanıcı |
| `fk_user_validator` | integer |  | Onaylayacak kullanıcı |
| `fk_user_approve` | integer |  | Onayı veren yetkili |
| `fk_user_refuse` | integer |  | Reddeden kullanıcı |
| `fk_user_cancel` | integer |  | İptal eden kullanıcı |
| `fk_statut` | integer |  | Durum (0 taslak, 2 onay bekliyor, 4 iptal, 5 onaylandı, 6 ödendi, 99 reddedildi) |
| `fk_c_paiement` | integer |  | Ödeme şekli |
| `paid` | smallint |  | Ödendi mi? |
| `note_public` | text |  | Belgede görünen not |
| `note_private` | text |  | İç not |
| `detail_refuse` | varchar | 255 | Ret nedeni |
| `detail_cancel` | varchar | 255 | İptal nedeni |
| `integration_compta` | integer |  | Muhasebeleşti mi? |
| `fk_bank_account` | integer |  | Banka hesabı |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `last_main_doc` | varchar | 255 | Son oluşturulan belge dosyası |
| `fk_multicurrency` | integer |  | Para birimi |
| `multicurrency_code` | varchar | 3 | Belgenin para birimi |
| `multicurrency_tx` | double | 24,8 | Belge anındaki kur |
| `multicurrency_total_ht` | double | 24,8 | KDV hariç toplam (belge para birimi) |
| `multicurrency_total_tva` | double | 24,8 | Toplam KDV (belge para birimi) |
| `multicurrency_total_ttc` | double | 24,8 | KDV dahil toplam (belge para birimi) |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_validator` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_approve` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_refuse` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_cancel` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_bank_account` | [`llx_bank_account`](08-banka.md#llx_bank_account) | rowid ile eşleşir |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | rowid ile eşleşir |

## llx_expensereport_det

Masraf raporu satırları

> Ek alanlar `llx_expensereport_det_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_expensereport` | integer |  | Masraf raporu |
| `docnumber` | varchar | 128 | Gider fişi numarası |
| `fk_c_type_fees` | integer |  | Masraf türü |
| `fk_c_exp_tax_cat` | integer |  | Araç vergi kategorisi |
| `fk_projet` | integer |  | Proje |
| `comments` | text |  | Açıklama |
| `product_type` | integer |  | Satır türü (0 ürün, 1 hizmet) |
| `qty` | real |  | Miktar |
| `subprice` | double | 24,8 | KDV hariç birim fiyat |
| `subprice_ttc` | double | 24,8 | KDV dahil birim fiyat |
| `value_unit` | double | 24,8 | KDV dahil birim tutar |
| `remise_percent` | real |  | İskonto yüzdesi |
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
| `date` | date |  | Tarih |
| `info_bits` | integer |  | Fransa'ya özgü KDV işareti |
| `special_code` | integer |  | Özel satır kodu |
| `fk_multicurrency` | integer |  | Para birimi |
| `multicurrency_code` | varchar | 3 | Belgenin para birimi |
| `multicurrency_subprice` | double | 24,8 | Birim fiyat (belge para birimi) |
| `multicurrency_subprice_ttc` | double | 24,8 | KDV dahil birim fiyat (belge para birimi) |
| `multicurrency_total_ht` | double | 24,8 | KDV hariç toplam (belge para birimi) |
| `multicurrency_total_tva` | double | 24,8 | Toplam KDV (belge para birimi) |
| `multicurrency_total_ttc` | double | 24,8 | KDV dahil toplam (belge para birimi) |
| `fk_facture` | integer |  | Müşteri faturası |
| `fk_ecm_files` | integer |  | Belge dosyası |
| `fk_code_ventilation` | integer |  | Satırın bağlandığı muhasebe hesabı |
| `rang` | integer |  | Satır sırası |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_expensereport` | [`llx_expensereport`](#llx_expensereport) | rowid ile eşleşir |
| `fk_c_exp_tax_cat` | [`llx_c_exp_tax_cat`](19-sozluk.md#llx_c_exp_tax_cat) | rowid ile eşleşir |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | rowid ile eşleşir |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | rowid ile eşleşir |
| `fk_facture` | [`llx_facture`](06-satis-fatura.md#llx_facture) | rowid ile eşleşir |
| `fk_ecm_files` | [`llx_ecm_files`](18-kategori.md#llx_ecm_files) | rowid ile eşleşir |
| `fk_code_ventilation` | [`llx_accounting_account`](09-muhasebe.md#llx_accounting_account) | rowid ile eşleşir |

## llx_expensereport_ik

Kilometre gideri hesaplama kuralları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_c_exp_tax_cat` | integer |  | Araç vergi kategorisi |
| `fk_range` | integer |  | Kilometre aralığının numarası |
| `coef` | double |  | Katsayı |
| `ikoffset` | double |  | Sabit ek tutar |
| `active` | integer |  | Aktif mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_c_exp_tax_cat` | [`llx_c_exp_tax_cat`](19-sozluk.md#llx_c_exp_tax_cat) | rowid ile eşleşir |

## llx_expensereport_rules

Masraf raporu kuralları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `datee` | datetime |  | Bitiş tarihi |
| `amount` | double | 24,8 | Tutar |
| `restrictive` | tinyint |  | Aşılamaz mı? |
| `fk_user` | integer |  | Kullanıcı |
| `fk_usergroup` | integer |  | Kullanıcı grubu |
| `fk_c_type_fees` | integer |  | Masraf türü |
| `code_expense_rules_type` | varchar | 50 | Kural türü |
| `is_for_all` | tinyint |  | Herkes için mi? |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_usergroup` | [`llx_usergroup`](20-sistem.md#llx_usergroup) | rowid ile eşleşir |

## llx_payment_expensereport

Masraf raporu ödemeleri

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_expensereport` | integer |  | Masraf raporu |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `datep` | datetime |  | Tarih |
| `amount` | double | 24,8 | Tutar |
| `fk_typepayment` | integer |  | Ödeme şekli |
| `num_payment` | varchar | 50 | Ödeme veya çek numarası |
| `note` | text |  | Not |
| `fk_bank` | integer |  | Banka hareketi |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_expensereport` | [`llx_expensereport`](#llx_expensereport) | rowid ile eşleşir |
| `fk_typepayment` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | id ile eşleşir |
| `fk_bank` | [`llx_bank`](08-banka.md#llx_bank) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_paymentexpensereport_expensereport

Ödemenin masraf raporlarına dağılımı

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_payment` | integer |  | Ödemenin numarası |
| `fk_expensereport` | integer |  | Masraf raporu |
| `amount` | double | 24,8 | Tutar |
| `multicurrency_code` | varchar | 3 | Belgenin para birimi |
| `multicurrency_tx` | double | 24,8 | Belge anındaki kur |
| `multicurrency_amount` | double | 24,8 | Tutar (belge para birimi) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_expensereport` | [`llx_expensereport`](#llx_expensereport) | rowid ile eşleşir |

## llx_deplacement

Eski yolculuk ve gider kayıtları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `ref` | varchar | 30 | Belge veya kayıt numarası |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `dated` | datetime |  | Başlangıç tarihi |
| `fk_user` | integer |  | Kullanıcı |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `type` | varchar | 12 | Tür |
| `fk_statut` | integer |  | Durum |
| `km` | real |  | Kilometre |
| `fk_soc` | integer |  | Cari |
| `fk_projet` | integer |  | Proje |
| `note_private` | text |  | İç not |
| `note_public` | text |  | Belgede görünen not |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | rowid ile eşleşir |

## llx_loan

Krediler

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `label` | varchar | 80 | Ad |
| `fk_bank` | integer |  | Banka hareketi |
| `capital` | double | 24,8 | Sermaye veya anapara |
| `insurance_amount` | double | 24,8 | Sigorta tutarı |
| `datestart` | date |  | Başlangıç tarihi |
| `dateend` | date |  | Bitiş tarihi |
| `nbterm` | real |  | Taksit sayısı |
| `rate` | double |  | Kur |
| `note_private` | text |  | İç not |
| `note_public` | text |  | Belgede görünen not |
| `capital_position` | double | 24,8 | Kalan anapara |
| `date_position` | date |  | Kalan anaparanın tarihi |
| `paid` | smallint |  | Ödendi mi? |
| `accountancy_account_capital` | varchar | 32 | Anapara muhasebe hesabı |
| `accountancy_account_insurance` | varchar | 32 | Sigorta muhasebe hesabı |
| `accountancy_account_interest` | varchar | 32 | Faiz muhasebe hesabı |
| `fk_projet` | integer |  | Proje |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `active` | tinyint |  | Aktif mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_bank` | [`llx_bank`](08-banka.md#llx_bank) | rowid ile eşleşir |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_loan_schedule

Kredi ödeme planı

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_loan` | integer |  | Kredi |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `datep` | datetime |  | Tarih |
| `amount_capital` | double | 24,8 | Anapara tutarı |
| `amount_insurance` | double | 24,8 | Sigorta tutarı |
| `amount_interest` | double | 24,8 | Faiz tutarı |
| `fk_typepayment` | integer |  | Ödeme şekli |
| `num_payment` | varchar | 50 | Ödeme veya çek numarası |
| `note_private` | text |  | İç not |
| `note_public` | text |  | Belgede görünen not |
| `fk_bank` | integer |  | Banka hareketi |
| `fk_payment_loan` | integer |  | Kredi ödemesi |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_loan` | [`llx_loan`](#llx_loan) | rowid ile eşleşir |
| `fk_typepayment` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | id ile eşleşir |
| `fk_bank` | [`llx_bank`](08-banka.md#llx_bank) | rowid ile eşleşir |
| `fk_payment_loan` | [`llx_payment_loan`](#llx_payment_loan) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_payment_loan

Kredi ödemeleri

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_loan` | integer |  | Kredi |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `datep` | datetime |  | Tarih |
| `amount_capital` | double | 24,8 | Anapara tutarı |
| `amount_insurance` | double | 24,8 | Sigorta tutarı |
| `amount_interest` | double | 24,8 | Faiz tutarı |
| `fk_typepayment` | integer |  | Ödeme şekli |
| `num_payment` | varchar | 50 | Ödeme veya çek numarası |
| `note_private` | text |  | İç not |
| `note_public` | text |  | Belgede görünen not |
| `fk_bank` | integer |  | Banka hareketi |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_loan` | [`llx_loan`](#llx_loan) | rowid ile eşleşir |
| `fk_typepayment` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | id ile eşleşir |
| `fk_bank` | [`llx_bank`](08-banka.md#llx_bank) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_don

Bağışlar

> Ek alanlar `llx_don_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `ref` | varchar | 30 | Belge veya kayıt numarası |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_statut` | smallint |  | Durum |
| `datedon` | datetime |  | Bağış tarihi |
| `amount` | double | 24,8 | Tutar |
| `fk_payment` | integer |  | Ödemenin numarası |
| `paid` | smallint |  | Ödendi mi? |
| `fk_soc` | integer |  | Cari |
| `firstname` | varchar | 50 | Kişinin adı |
| `lastname` | varchar | 50 | Soyad |
| `societe` | varchar | 50 | Kuruluş adı |
| `address` | text |  | Adres |
| `zip` | varchar | 30 | Posta kodu |
| `town` | varchar | 50 | Şehir |
| `country` | varchar | 50 | Ülke |
| `fk_country` | integer |  | Ülke |
| `email` | varchar | 255 | E-posta |
| `phone` | varchar | 24 | Telefon |
| `phone_mobile` | varchar | 24 | Cep telefonu |
| `public` | smallint |  | Herkese açık mı? |
| `fk_projet` | integer |  | Proje |
| `datec` | datetime |  | Kayıt zamanı |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `date_valid` | datetime |  | Onay tarihi |
| `fk_user_valid` | integer |  | Onaylayan kullanıcı |
| `note_private` | text |  | İç not |
| `note_public` | text |  | Belgede görünen not |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |
| `ip` | varchar | 250 | IP adresi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `country` | [`llx_c_country`](19-sozluk.md#llx_c_country) | rowid ile eşleşir |
| `fk_country` | [`llx_c_country`](19-sozluk.md#llx_c_country) | rowid ile eşleşir |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_payment_donation

Bağış tahsilatları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_donation` | integer |  | Bağış |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `datep` | datetime |  | Tarih |
| `amount` | double | 24,8 | Tutar |
| `fk_typepayment` | integer |  | Ödeme şekli |
| `num_payment` | varchar | 50 | Ödeme veya çek numarası |
| `note` | text |  | Not |
| `ext_payment_id` | varchar | 255 | Dış ödeme sistemi kimliği |
| `ext_payment_site` | varchar | 128 | Dış ödeme sistemi |
| `fk_bank` | integer |  | Banka hareketi |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_donation` | [`llx_don`](#llx_don) | rowid ile eşleşir |
| `fk_typepayment` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | id ile eşleşir |
| `fk_bank` | [`llx_bank`](08-banka.md#llx_bank) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
