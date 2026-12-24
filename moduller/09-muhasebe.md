# Muhasebe Modülü

[← Ana sayfa](../README.md) · 20 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`llx_accounting_account`](#llx_accounting_account) | Hesap planı | 18 |
| [`llx_accounting_bookkeeping`](#llx_accounting_bookkeeping) | Muhasebe defteri (yevmiye satırları) | 36 |
| [`llx_accounting_bookkeeping_tmp`](#llx_accounting_bookkeeping_tmp) | Taslak muhasebe satırları | 35 |
| [`llx_accounting_bookkeeping_piece`](#llx_accounting_bookkeeping_piece) | Muhasebe fişi numaraları | 15 |
| [`llx_accounting_journal`](#llx_accounting_journal) | Muhasebe günlükleri | 6 |
| [`llx_accounting_fiscalyear`](#llx_accounting_fiscalyear) | Mali yıllar | 10 |
| [`llx_accounting_system`](#llx_accounting_system) | Hesap planı modelleri | 7 |
| [`llx_accounting_groups_account`](#llx_accounting_groups_account) | Hesap grupları | 3 |
| [`llx_accounting_category_account`](#llx_accounting_category_account) | Rapor grubundaki hesaplar | 3 |
| [`llx_accounting_transaction_template`](#llx_accounting_transaction_template) | Muhasebe fişi şablonları | 9 |
| [`llx_accounting_transaction_template_det`](#llx_accounting_transaction_template_det) | Fiş şablonunun satırları | 9 |
| [`llx_accounting_analytic_account`](#llx_accounting_analytic_account) | Analitik hesaplar | 14 |
| [`llx_accounting_analytic_axis`](#llx_accounting_analytic_axis) | Analitik eksenler | 10 |
| [`llx_accounting_analytic_distribution`](#llx_accounting_analytic_distribution) | Satırların analitik dağılımı | 12 |
| [`llx_accounting_balance_snapshot`](#llx_accounting_balance_snapshot) | Saklanan mizan kayıtları | 11 |
| [`llx_budget`](#llx_budget) | Bütçeler | 12 |
| [`llx_budget_lines`](#llx_budget_lines) | Bütçe satırları | 9 |
| [`llx_intracommreport`](#llx_intracommreport) | AB içi ticaret bildirimleri | 8 |
| [`llx_multicurrency`](#llx_multicurrency) | Para birimleri | 7 |
| [`llx_multicurrency_rate`](#llx_multicurrency_rate) | Para birimi kurları | 7 |

## llx_accounting_account

Hesap planı

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | bigint |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_pcg_version` | varchar | 32 | Hesap planı modeli |
| `pcg_type` | varchar | 60 | Hesap grubu |
| `account_number` | varchar | 32 | Muhasebe hesabı |
| `account_parent` | integer |  | Üst hesap |
| `label` | varchar | 255 | Ad |
| `labelshort` | varchar | 255 | Kısa ad |
| `fk_accounting_category` | integer |  | Mali rapor grubu |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `active` | tinyint |  | Aktif mi? |
| `centralized` | tinyint |  | Günlükte toplu mu gösterilir? |
| `reconcilable` | tinyint |  | Eşleştirme yapılıyor mu? |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_pcg_version` | [`llx_accounting_system`](#llx_accounting_system) | pcg_version ile eşleşir |
| `fk_accounting_category` | [`llx_c_accounting_category`](19-sozluk.md#llx_c_accounting_category) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_accounting_bookkeeping

Muhasebe defteri (yevmiye satırları)

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `ref` | varchar | 30 | Belge veya kayıt numarası |
| `piece_num` | integer |  | Fiş numarası |
| `doc_date` | date |  | Belge tarihi |
| `doc_type` | varchar | 30 | Belge türü |
| `doc_ref` | varchar | 300 | Belge numarası |
| `fk_doc` | integer |  | Belgenin kayıt numarası |
| `fk_docdet` | integer |  | Belge satırının kayıt numarası |
| `thirdparty_code` | varchar | 32 | Cari kodu |
| `subledger_account` | varchar | 32 | Yardımcı (muavin) hesap |
| `subledger_label` | varchar | 255 | Yardımcı hesap adı |
| `numero_compte` | varchar | 32 | Muhasebe hesabı |
| `label_compte` | varchar | 255 | Hesap adı |
| `label_operation` | varchar | 255 | İşlem açıklaması |
| `debit` | double | 24,8 | Borç |
| `credit` | double | 24,8 | Alacak |
| `montant` | double | 24,8 | Tutar |
| `sens` | varchar | 1 | Yön (0 borç, 1 alacak) |
| `multicurrency_amount` | double | 24,8 | Tutar (belge para birimi) |
| `multicurrency_code` | varchar | 255 | Belgenin para birimi |
| `matching_general` | tinyint |  | Genel eşleştirme |
| `lettering_code` | varchar | 255 | Hareket eşleştirme kodu |
| `date_lettering` | datetime |  | Eşleştirme tarihi |
| `date_lim_reglement` | datetime |  | Ödeme vadesi |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `date_creation` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user` | integer |  | Kullanıcı |
| `code_journal` | varchar | 32 | Günlük kodu |
| `journal_label` | varchar | 255 | Günlük adı |
| `date_validated` | datetime |  | Kilitlenme tarihi |
| `date_export` | datetime |  | Dışa aktarma tarihi |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_accounting_bookkeeping_tmp

Taslak muhasebe satırları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `ref` | varchar | 30 | Belge veya kayıt numarası |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `doc_date` | date |  | Belge tarihi |
| `doc_type` | varchar | 30 | Belge türü |
| `doc_ref` | varchar | 300 | Belge numarası |
| `fk_doc` | integer |  | Belgenin kayıt numarası |
| `fk_docdet` | integer |  | Belge satırının kayıt numarası |
| `thirdparty_code` | varchar | 32 | Cari kodu |
| `subledger_account` | varchar | 32 | Yardımcı (muavin) hesap |
| `subledger_label` | varchar | 255 | Yardımcı hesap adı |
| `numero_compte` | varchar | 32 | Muhasebe hesabı |
| `label_compte` | varchar | 255 | Hesap adı |
| `label_operation` | varchar | 255 | İşlem açıklaması |
| `debit` | double | 24,8 | Borç |
| `credit` | double | 24,8 | Alacak |
| `montant` | double | 24,8 | Tutar |
| `sens` | varchar | 1 | Yön (0 borç, 1 alacak) |
| `multicurrency_amount` | double | 24,8 | Tutar (belge para birimi) |
| `multicurrency_code` | varchar | 255 | Belgenin para birimi |
| `matching_general` | tinyint |  | Genel eşleştirme |
| `lettering_code` | varchar | 255 | Hareket eşleştirme kodu |
| `date_lettering` | datetime |  | Eşleştirme tarihi |
| `date_lim_reglement` | datetime |  | Ödeme vadesi |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `date_creation` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user` | integer |  | Kullanıcı |
| `code_journal` | varchar | 32 | Günlük kodu |
| `journal_label` | varchar | 255 | Günlük adı |
| `piece_num` | integer |  | Fiş numarası |
| `date_validated` | datetime |  | Kilitlenme tarihi |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_accounting_bookkeeping_piece

Muhasebe fişi numaraları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `ref` | varchar | 128 | Belge veya kayıt numarası |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `datec` | datetime |  | Kayıt zamanı |
| `datep` | date |  | Tarih |
| `statut` | smallint |  | Durum |
| `note_private` | text |  | İç not |
| `note_public` | text |  | Belgede görünen not |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `fk_user_valid` | integer |  | Onaylayan kullanıcı |
| `fk_user_closing` | integer |  | Kapatan kullanıcı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_closing` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_accounting_journal

Muhasebe günlükleri

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `code` | varchar | 32 | Kod |
| `label` | varchar | 128 | Ad |
| `nature` | smallint |  | Günlük türü |
| `active` | smallint |  | Aktif mi? |

## llx_accounting_fiscalyear

Mali yıllar

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `label` | varchar | 128 | Ad |
| `date_start` | date |  | Başlangıç tarihi |
| `date_end` | date |  | Bitiş tarihi |
| `statut` | tinyint |  | Durum |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_accounting_system

Hesap planı modelleri

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_country` | integer |  | Ülke |
| `pcg_version` | varchar | 32 | Hesap planı modeli |
| `label` | varchar | 128 | Ad |
| `active` | smallint |  | Aktif mi? |
| `date_creation` | datetime |  | Kayıt zamanı |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_country` | [`llx_c_country`](19-sozluk.md#llx_c_country) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_accounting_groups_account

Hesap grupları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_accounting_account` | integer |  | Muhasebe hesabı |
| `fk_c_accounting_category` | integer |  | Mali rapor grubu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_accounting_account` | [`llx_accounting_account`](#llx_accounting_account) | rowid ile eşleşir |
| `fk_c_accounting_category` | [`llx_c_accounting_category`](19-sozluk.md#llx_c_accounting_category) | rowid ile eşleşir |

## llx_accounting_category_account

Rapor grubundaki hesaplar

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_accounting_category` | integer |  | Mali rapor grubu |
| `fk_accounting_account` | bigint |  | Muhasebe hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_accounting_category` | [`llx_c_accounting_category`](19-sozluk.md#llx_c_accounting_category) | rowid ile eşleşir |
| `fk_accounting_account` | [`llx_accounting_account`](#llx_accounting_account) | rowid ile eşleşir |

## llx_accounting_transaction_template

Muhasebe fişi şablonları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `code` | varchar | 128 | Kod |
| `label` | varchar | 255 | Ad |
| `date_creation` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_accounting_transaction_template_det

Fiş şablonunun satırları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_transaction_template` | integer |  | Muhasebe fişi şablonu |
| `general_account` | varchar | 32 | Muhasebe hesabı |
| `general_label` | varchar | 255 | Hesap adı |
| `subledger_account` | varchar | 32 | Yardımcı (muavin) hesap |
| `subledger_label` | varchar | 255 | Yardımcı hesap adı |
| `operation_label` | varchar | 255 | İşlem açıklaması |
| `debit` | double | 24,8 | Borç |
| `credit` | double | 24,8 | Alacak |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_transaction_template` | [`llx_accounting_transaction_template`](#llx_accounting_transaction_template) | rowid ile eşleşir |

## llx_accounting_analytic_account

Analitik hesaplar

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `label` | varchar | 255 | Ad |
| `code` | varchar | 32 | Kod |
| `description` | text |  | Açıklama |
| `fk_axis` | integer |  | Analitik eksen |
| `active` | integer |  | Aktif mi? |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `date_start` | date |  | Başlangıç tarihi |
| `date_end` | date |  | Bitiş tarihi |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_axis` | [`llx_accounting_analytic_axis`](#llx_accounting_analytic_axis) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_accounting_analytic_axis

Analitik eksenler

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `label` | varchar | 255 | Ad |
| `code` | varchar | 32 | Kod |
| `active` | integer |  | Aktif mi? |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_accounting_analytic_distribution

Satırların analitik dağılımı

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_source_line` | integer |  | Muhasebe satırı |
| `sourcetype` | varchar | 32 | Kaynak kaydın türü |
| `fk_analytic_account` | integer |  | Analitik hesap |
| `percentage` | real |  | Yüzde |
| `amount` | double | 24,8 | Tutar |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_source_line` | [`llx_accounting_bookkeeping`](#llx_accounting_bookkeeping) | rowid ile eşleşir |
| `fk_analytic_account` | [`llx_accounting_analytic_account`](#llx_accounting_analytic_account) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_accounting_balance_snapshot

Saklanan mizan kayıtları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `fk_fiscalyear` | integer |  | Mali yıl |
| `account_number` | varchar | 32 | Muhasebe hesabı |
| `account_label` | varchar | 255 | Hesap adı |
| `subledger_account` | varchar | 32 | Yardımcı (muavin) hesap |
| `subledger_label` | varchar | 255 | Yardımcı hesap adı |
| `debit` | double | 24,8 | Borç |
| `credit` | double | 24,8 | Alacak |
| `date_snapshot` | datetime |  | Mizan tarihi |
| `tms` | timestamp |  | Son değişiklik zamanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_fiscalyear` | [`llx_accounting_fiscalyear`](#llx_accounting_fiscalyear) | rowid ile eşleşir |

## llx_budget

Bütçeler

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `label` | varchar | 255 | Ad |
| `status` | integer |  | Durum |
| `note` | text |  | Not |
| `date_start` | date |  | Başlangıç tarihi |
| `date_end` | date |  | Bitiş tarihi |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `import_key` | integer |  | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_budget_lines

Bütçe satırları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_budget` | integer |  | Bütçe |
| `fk_project_ids` | varchar | 180 | Projelerin numaraları |
| `amount` | double | 24,8 | Tutar |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `import_key` | integer |  | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_budget` | [`llx_budget`](#llx_budget) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_intracommreport

AB içi ticaret bildirimleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `ref` | varchar | 30 | Belge veya kayıt numarası |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `type_declaration` | varchar | 32 | Bildirim türü |
| `periods` | varchar | 32 | Dönem |
| `mode` | varchar | 32 | Mod |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |

## llx_multicurrency

Para birimleri

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `date_create` | datetime |  | Kayıt zamanı |
| `code` | varchar | 255 | Kod |
| `name` | varchar | 255 | Ad |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `fk_user` | integer |  | Kullanıcı |
| `tms` | timestamp |  | Son değişiklik zamanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_multicurrency_rate

Para birimi kurları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `date_sync` | datetime |  | Kurun tarihi |
| `rate` | double |  | Kur |
| `rate_direct` | double |  | Ters kur |
| `fk_multicurrency` | integer |  | Para birimi |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `tms` | timestamp |  | Son değişiklik zamanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_multicurrency` | [`llx_multicurrency`](#llx_multicurrency) | rowid ile eşleşir |
