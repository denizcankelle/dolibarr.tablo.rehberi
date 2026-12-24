# Banka ve Kasa Modülü

[← Ana sayfa](../README.md) · 11 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`llx_bank_account`](#llx_bank_account) | Banka ve kasa hesapları | 41 |
| [`llx_bank`](#llx_bank) | Banka ve kasa hareketleri | 25 |
| [`llx_bank_url`](#llx_bank_url) | Banka hareketinin bağlı kayıtları | 6 |
| [`llx_bank_record`](#llx_bank_record) | Banka ekstreleri | 8 |
| [`llx_bank_record_link`](#llx_bank_record_link) | Ekstre satırıyla banka hareketinin eşleşmesi | 3 |
| [`llx_bank_import`](#llx_bank_import) | Bankadan aktarılan hareketler | 21 |
| [`llx_category_bankline`](#llx_category_bankline) | Banka hareketinin kategorileri | 3 |
| [`llx_bordereau_cheque`](#llx_bordereau_cheque) | Bankaya verilen çek bordroları | 15 |
| [`llx_payment_various`](#llx_payment_various) | Çeşitli ödemeler ve tahsilatlar | 19 |
| [`llx_pos_cash_fence`](#llx_pos_cash_fence) | Kasa (POS) kapanışları | 25 |
| [`llx_takepos_floor_tables`](#llx_takepos_floor_tables) | TakePOS masa yerleşimi | 6 |

## llx_bank_account

Banka ve kasa hesapları

> Ek alanlar `llx_bank_account_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `ref` | varchar | 12 | Hesabın kısa kodu |
| `label` | varchar | 50 | Ad |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `bank` | varchar | 60 | Banka adı |
| `code_banque` | varchar | 128 | Banka kodu |
| `code_guichet` | varchar | 6 | Şube kodu |
| `number` | varchar | 255 | Numara |
| `cle_rib` | varchar | 5 | Hesap kontrol hanesi |
| `bic` | varchar | 11 | BIC (SWIFT) kodu |
| `iban_prefix` | varchar | 100 | IBAN |
| `country_iban` | varchar | 2 | IBAN ülke kodu |
| `cle_iban` | varchar | 2 | IBAN kontrol hanesi |
| `domiciliation` | varchar | 255 | Banka adresi |
| `state_id` | integer |  | İl veya eyalet |
| `fk_pays` | integer |  | Ülke |
| `proprio` | varchar | 60 | Hesap sahibi |
| `owner_address` | varchar | 255 | Hesap sahibinin adresi |
| `owner_zip` | varchar | 25 | Hesap sahibinin posta kodu |
| `owner_town` | varchar | 50 | Hesap sahibinin şehri |
| `owner_country_id` | integer |  | Hesap sahibinin ülkesi |
| `courant` | smallint |  | Hesap türü (1 vadesiz, 2 kasa, 0 vadeli) |
| `clos` | smallint |  | Hesap kapalı mı? |
| `rappro` | smallint |  | Mutabakat yapılıyor mu? |
| `url` | varchar | 128 | Web adresi |
| `account_number` | varchar | 32 | Muhasebe hesabı |
| `fk_accountancy_journal` | integer |  | Muhasebe günlüğü |
| `currency_code` | varchar | 3 | Para birimi kodu |
| `min_allowed` | integer |  | İzin verilen en düşük bakiye |
| `min_desired` | integer |  | İstenen en düşük bakiye |
| `comment` | text |  | Yorum |
| `note_public` | text |  | Belgede görünen not |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |
| `ics` | varchar | 32 | Otomatik tahsilat alacaklı kimliği (ICS) |
| `ics_transfer` | varchar | 32 | Havale alacaklı kimliği (ICS) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `state_id` | [`llx_c_departements`](19-sozluk.md#llx_c_departements) | rowid ile eşleşir |
| `fk_pays` | [`llx_c_country`](19-sozluk.md#llx_c_country) | rowid ile eşleşir |
| `owner_country_id` | [`llx_c_country`](19-sozluk.md#llx_c_country) | rowid ile eşleşir |
| `fk_accountancy_journal` | [`llx_accounting_journal`](09-muhasebe.md#llx_accounting_journal) | rowid ile eşleşir |

## llx_bank

Banka ve kasa hareketleri

> Ek alanlar `llx_bank_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `datev` | date |  | Değer tarihi |
| `dateo` | date |  | İşlem tarihi |
| `amount` | double | 24,8 | Tutar |
| `amount_main_currency` | double | 24,8 | Ana para biriminde tutar |
| `label` | varchar | 255 | Ad |
| `fk_account` | integer |  | Banka hesabı |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_rappro` | integer |  | Mutabakatı yapan kullanıcı |
| `fk_type` | varchar | 6 | Tür kodu |
| `num_releve` | varchar | 50 | Ekstre numarası |
| `num_chq` | varchar | 50 | Çek veya işlem numarası |
| `numero_compte` | varchar | 32 | Muhasebe hesabı |
| `rappro` | tinyint |  | Mutabakat yapılıyor mu? |
| `note` | text |  | Not |
| `fk_bordereau` | integer |  | Çek bordrosu |
| `position` | integer |  | Sıra |
| `banque` | varchar | 255 | Banka adı |
| `emetteur` | varchar | 255 | Çeki veren |
| `author` | varchar | 40 | Oluşturan |
| `origin_id` | integer |  | Kaynak kaydın numarası |
| `origin_type` | varchar | 64 | Kaynak kaydın türü |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_account` | [`llx_bank_account`](#llx_bank_account) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_rappro` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_bordereau` | [`llx_bordereau_cheque`](#llx_bordereau_cheque) | rowid ile eşleşir |

## llx_bank_url

Banka hareketinin bağlı kayıtları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_bank` | integer |  | Banka hareketi |
| `url_id` | integer |  | Bağlı kaydın numarası |
| `url` | varchar | 255 | Web adresi |
| `label` | varchar | 255 | Ad |
| `type` | varchar | 24 | Tür |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_bank` | [`llx_bank`](#llx_bank) | rowid ile eşleşir |

## llx_bank_record

Banka ekstreleri

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `ref` | varchar | 50 | Belge veya kayıt numarası |
| `fk_bank` | integer |  | Banka hareketi |
| `dt_from` | date |  | Dönem başlangıcı |
| `dt_to` | date |  | Dönem bitişi |
| `date_creation` | datetime |  | Kayıt zamanı |
| `date_valid` | datetime |  | Onay tarihi |
| `tms` | timestamp |  | Son değişiklik zamanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_bank` | [`llx_bank_account`](#llx_bank_account) | rowid ile eşleşir |

## llx_bank_record_link

Ekstre satırıyla banka hareketinin eşleşmesi

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_bank_record` | integer |  | Banka ekstresinin numarası |
| `fk_bank_import` | integer |  | Aktarılan hareketin numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_bank_record` | [`llx_bank_record`](#llx_bank_record) | rowid ile eşleşir |
| `fk_bank_import` | [`llx_bank_import`](#llx_bank_import) | rowid ile eşleşir |

## llx_bank_import

Bankadan aktarılan hareketler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `id_account` | integer |  | Banka hesabının numarası |
| `record_type` | varchar | 64 | İşlem türü |
| `label` | varchar | 255 | Ad |
| `label_origin` | varchar | 255 | Bankanın açıklaması |
| `comment` | text |  | Yorum |
| `note` | text |  | Not |
| `bdate` | date |  | İşlem tarihi |
| `vdate` | date |  | Valör tarihi |
| `date_scraped` | datetime |  | Aktarılma zamanı |
| `original_amount` | double | 24,8 | İşlemin asıl tutarı |
| `original_currency` | varchar | 255 | İşlemin asıl para birimi |
| `amount_debit` | double | 24,8 | Borç tutarı |
| `amount_credit` | double | 24,8 | Alacak tutarı |
| `deleted_date` | datetime |  | Silinme tarihi |
| `status` | smallint |  | Durum |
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

## llx_category_bankline

Banka hareketinin kategorileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `lineid` | integer |  | Banka hareketinin numarası |
| `fk_categ` | integer |  | Kategorinin numarası |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

## llx_bordereau_cheque

Bankaya verilen çek bordroları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `ref` | varchar | 30 | Belge veya kayıt numarası |
| `label` | varchar | 255 | Ad |
| `ref_ext` | varchar | 255 | Dış sistemdeki numarası |
| `type` | varchar | 6 | Tür |
| `datec` | datetime |  | Kayıt zamanı |
| `date_bordereau` | date |  | Bordro tarihi |
| `amount` | double | 24,8 | Tutar |
| `nbcheque` | smallint |  | Çek adedi |
| `fk_bank_account` | integer |  | Banka hesabı |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `statut` | smallint |  | Durum |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `note` | text |  | Not |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_bank_account` | [`llx_bank_account`](#llx_bank_account) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_payment_various

Çeşitli ödemeler ve tahsilatlar

> Ek alanlar `llx_payment_various_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `ref` | varchar | 30 | Belge veya kayıt numarası |
| `num_payment` | varchar | 50 | Ödeme veya çek numarası |
| `label` | varchar | 255 | Ad |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `datec` | datetime |  | Kayıt zamanı |
| `datep` | date |  | Tarih |
| `datev` | date |  | Değer tarihi |
| `sens` | smallint |  | Yön (0 borç, 1 alacak) |
| `amount` | double | 24,8 | Tutar |
| `fk_typepayment` | integer |  | Ödeme şekli |
| `accountancy_code` | varchar | 32 | Muhasebe hesabı |
| `subledger_account` | varchar | 32 | Yardımcı (muavin) hesap |
| `fk_projet` | integer |  | Proje |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `note` | text |  | Not |
| `fk_bank` | integer |  | Banka hareketi |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_typepayment` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | id ile eşleşir |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | rowid ile eşleşir |
| `fk_bank` | [`llx_bank`](#llx_bank) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_pos_cash_fence

Kasa (POS) kapanışları

> Ek alanlar `llx_pos_cash_fence_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `ref` | varchar | 64 | Belge veya kayıt numarası |
| `label` | varchar | 255 | Ad |
| `opening` | double | 24,8 | Açılış tutarı |
| `cash` | double | 24,8 | Nakit |
| `card` | double | 24,8 | Kart |
| `cheque` | double | 24,8 | Çek |
| `cash_declared` | double | 24,8 | Sayılan nakit |
| `card_declared` | double | 24,8 | Sayılan kart tutarı |
| `cheque_declared` | double | 24,8 | Sayılan çek tutarı |
| `status` | integer |  | Durum |
| `date_creation` | datetime |  | Kayıt zamanı |
| `date_valid` | datetime |  | Onay tarihi |
| `day_close` | integer |  | Kapanış günü |
| `month_close` | integer |  | Kapanış ayı |
| `year_close` | integer |  | Kapanış yılı |
| `hour_close` | integer |  | Kapanış saati |
| `min_close` | integer |  | Kapanış dakikası |
| `posmodule` | varchar | 30 | POS modülü |
| `posnumber` | varchar | 30 | POS terminal numarası |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_valid` | integer |  | Onaylayan kullanıcı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_takepos_floor_tables

TakePOS masa yerleşimi

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `label` | varchar | 255 | Ad |
| `leftpos` | float |  | Soldan konum |
| `toppos` | float |  | Üstten konum |
| `floor` | smallint |  | Kat |
