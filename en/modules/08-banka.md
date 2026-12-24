# Bank and Cash

[← Home](../README.md) · [Türkçe](../../moduller/08-banka.md) · 11 tables

| Table | Description |
|---|---|
| [`llx_bank_account`](#llx_bank_account) | Bank and cash accounts |
| [`llx_bank`](#llx_bank) | Bank and cash movements |
| [`llx_bank_url`](#llx_bank_url) | Records linked to a bank movement |
| [`llx_bank_record`](#llx_bank_record) | Bank statements |
| [`llx_bank_record_link`](#llx_bank_record_link) | Matching of statement lines and bank movements |
| [`llx_bank_import`](#llx_bank_import) | Movements imported from the bank |
| [`llx_category_bankline`](#llx_category_bankline) | Categories of a bank movement |
| [`llx_bordereau_cheque`](#llx_bordereau_cheque) | Cheque deposit slips |
| [`llx_payment_various`](#llx_payment_various) | Various payments |
| [`llx_pos_cash_fence`](#llx_pos_cash_fence) | Cash register closings |
| [`llx_takepos_floor_tables`](#llx_takepos_floor_tables) | TakePOS table layout |

## llx_bank_account

Bank and cash accounts

> Extra fields are in `llx_bank_account_extrafields`; join with `fk_object = rowid`.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `ref` | varchar | 12 | Short code of the account |
| `label` | varchar | 50 | Name |
| `entity` | integer |  | Company number (multi-company use) |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `bank` | varchar | 60 | Bank name |
| `code_banque` | varchar | 128 | Bank code |
| `code_guichet` | varchar | 6 | Branch code |
| `number` | varchar | 255 | Number |
| `cle_rib` | varchar | 5 | Account check digit |
| `bic` | varchar | 11 | BIC (SWIFT) code |
| `iban_prefix` | varchar | 100 | IBAN |
| `country_iban` | varchar | 2 | IBAN country code |
| `cle_iban` | varchar | 2 | IBAN check digits |
| `domiciliation` | varchar | 255 | Bank address |
| `state_id` | integer |  | Province or state |
| `fk_pays` | integer |  | Country |
| `proprio` | varchar | 60 | Account owner |
| `owner_address` | varchar | 255 | Address of the account owner |
| `owner_zip` | varchar | 25 | Postcode of the account owner |
| `owner_town` | varchar | 50 | Town of the account owner |
| `owner_country_id` | integer |  | Country of the account owner |
| `courant` | smallint |  | Account type (1 current, 2 cash, 0 savings) |
| `clos` | smallint |  | Is the account closed? |
| `rappro` | smallint |  | Is it reconciled? |
| `url` | varchar | 128 | Web address |
| `account_number` | varchar | 32 | Ledger account |
| `fk_accountancy_journal` | integer |  | Accounting journal |
| `currency_code` | varchar | 3 | Currency code |
| `min_allowed` | integer |  | Minimum allowed balance |
| `min_desired` | integer |  | Minimum desired balance |
| `comment` | text |  | Comment |
| `note_public` | text |  | Public note |
| `model_pdf` | varchar | 255 | PDF template |
| `import_key` | varchar | 14 | Import ID |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |
| `ics` | varchar | 32 | Direct debit creditor ID (ICS) |
| `ics_transfer` | varchar | 32 | Credit transfer creditor ID (ICS) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `state_id` | [`llx_c_departements`](19-sozluk.md#llx_c_departements) | matches rowid |
| `fk_pays` | [`llx_c_country`](19-sozluk.md#llx_c_country) | matches rowid |
| `owner_country_id` | [`llx_c_country`](19-sozluk.md#llx_c_country) | matches rowid |
| `fk_accountancy_journal` | [`llx_accounting_journal`](09-muhasebe.md#llx_accounting_journal) | matches rowid |

## llx_bank

Bank and cash movements

> Extra fields are in `llx_bank_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `datev` | date |  | Value date |
| `dateo` | date |  | Operation date |
| `amount` | double | 24,8 | Amount |
| `amount_main_currency` | double | 24,8 | Amount in the main currency |
| `label` | varchar | 255 | Name |
| `fk_account` | integer |  | Bank account |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_rappro` | integer |  | User who reconciled it |
| `fk_type` | varchar | 6 | Type code |
| `num_releve` | varchar | 50 | Statement number |
| `num_chq` | varchar | 50 | Cheque or transfer number |
| `numero_compte` | varchar | 32 | Ledger account |
| `rappro` | tinyint |  | Is it reconciled? |
| `note` | text |  | Note |
| `fk_bordereau` | integer |  | Cheque deposit slip |
| `position` | integer |  | Position |
| `banque` | varchar | 255 | Bank name |
| `emetteur` | varchar | 255 | Issuer of the cheque |
| `author` | varchar | 40 | Author |
| `origin_id` | integer |  | Number of the source record |
| `origin_type` | varchar | 64 | Type of the source record |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_account` | [`llx_bank_account`](#llx_bank_account) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_rappro` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_bordereau` | [`llx_bordereau_cheque`](#llx_bordereau_cheque) | matches rowid |

## llx_bank_url

Records linked to a bank movement

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_bank` | integer |  | Bank movement |
| `url_id` | integer |  | Number of the linked record |
| `url` | varchar | 255 | Web address |
| `label` | varchar | 255 | Name |
| `type` | varchar | 24 | Type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_bank` | [`llx_bank`](#llx_bank) | matches rowid |

## llx_bank_record

Bank statements

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `ref` | varchar | 50 | Reference number |
| `fk_bank` | integer |  | Bank movement |
| `dt_from` | date |  | Period start |
| `dt_to` | date |  | Period end |
| `date_creation` | datetime |  | Creation time |
| `date_valid` | datetime |  | Validation date |
| `tms` | timestamp |  | Last change time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_bank` | [`llx_bank_account`](#llx_bank_account) | matches rowid |

## llx_bank_record_link

Matching of statement lines and bank movements

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_bank_record` | integer |  | Number of the bank statement |
| `fk_bank_import` | integer |  | Number of the imported movement |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_bank_record` | [`llx_bank_record`](#llx_bank_record) | matches rowid |
| `fk_bank_import` | [`llx_bank_import`](#llx_bank_import) | matches rowid |

## llx_bank_import

Movements imported from the bank

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `id_account` | integer |  | Number of the bank account |
| `record_type` | varchar | 64 | Transaction type |
| `label` | varchar | 255 | Name |
| `label_origin` | varchar | 255 | Description from the bank |
| `comment` | text |  | Comment |
| `note` | text |  | Note |
| `bdate` | date |  | Operation date |
| `vdate` | date |  | Value date |
| `date_scraped` | datetime |  | Import time |
| `original_amount` | double | 24,8 | Original amount |
| `original_currency` | varchar | 255 | Original currency |
| `amount_debit` | double | 24,8 | Debit amount |
| `amount_credit` | double | 24,8 | Credit amount |
| `deleted_date` | datetime |  | Deletion date |
| `status` | smallint |  | Status |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_category_bankline

Categories of a bank movement

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `lineid` | integer |  | Number of the bank movement |
| `fk_categ` | integer |  | Number of the category |
| `import_key` | varchar | 14 | Import ID |

## llx_bordereau_cheque

Cheque deposit slips

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `ref` | varchar | 30 | Reference number |
| `label` | varchar | 255 | Name |
| `ref_ext` | varchar | 255 | Reference in an external system |
| `type` | varchar | 6 | Type |
| `datec` | datetime |  | Creation time |
| `date_bordereau` | date |  | Deposit slip date |
| `amount` | double | 24,8 | Amount |
| `nbcheque` | smallint |  | Number of cheques |
| `fk_bank_account` | integer |  | Bank account |
| `fk_user_author` | integer |  | User who created the record |
| `statut` | smallint |  | Status |
| `tms` | timestamp |  | Last change time |
| `note` | text |  | Note |
| `entity` | integer |  | Company number (multi-company use) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_bank_account` | [`llx_bank_account`](#llx_bank_account) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_payment_various

Various payments

> Extra fields are in `llx_payment_various_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `ref` | varchar | 30 | Reference number |
| `num_payment` | varchar | 50 | Payment or cheque number |
| `label` | varchar | 255 | Name |
| `tms` | timestamp |  | Last change time |
| `datec` | datetime |  | Creation time |
| `datep` | date |  | Date |
| `datev` | date |  | Value date |
| `sens` | smallint |  | Direction (0 debit, 1 credit) |
| `amount` | double | 24,8 | Amount |
| `fk_typepayment` | integer |  | Payment method |
| `accountancy_code` | varchar | 32 | Ledger account |
| `subledger_account` | varchar | 32 | Subledger account |
| `fk_projet` | integer |  | Project |
| `entity` | integer |  | Company number (multi-company use) |
| `note` | text |  | Note |
| `fk_bank` | integer |  | Bank movement |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_typepayment` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | matches id |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |
| `fk_bank` | [`llx_bank`](#llx_bank) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_pos_cash_fence

Cash register closings

> Extra fields are in `llx_pos_cash_fence_extrafields`; join with `fk_object = rowid`.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `ref` | varchar | 64 | Reference number |
| `label` | varchar | 255 | Name |
| `opening` | double | 24,8 | Opening amount |
| `cash` | double | 24,8 | Cash |
| `card` | double | 24,8 | Card |
| `cheque` | double | 24,8 | Cheque |
| `cash_declared` | double | 24,8 | Cash counted |
| `card_declared` | double | 24,8 | Card amount counted |
| `cheque_declared` | double | 24,8 | Cheque amount counted |
| `status` | integer |  | Status |
| `date_creation` | datetime |  | Creation time |
| `date_valid` | datetime |  | Validation date |
| `day_close` | integer |  | Closing day |
| `month_close` | integer |  | Closing month |
| `year_close` | integer |  | Closing year |
| `hour_close` | integer |  | Closing hour |
| `min_close` | integer |  | Closing minute |
| `posmodule` | varchar | 30 | POS module |
| `posnumber` | varchar | 30 | POS terminal number |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_valid` | integer |  | User who validated it |
| `tms` | timestamp |  | Last change time |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_takepos_floor_tables

TakePOS table layout

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `label` | varchar | 255 | Name |
| `leftpos` | float |  | Left position |
| `toppos` | float |  | Top position |
| `floor` | smallint |  | Floor |
