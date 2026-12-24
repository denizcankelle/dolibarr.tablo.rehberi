# Third Parties and Contacts

[← Home](../README.md) · [Türkçe](../../moduller/01-cari.md) · 11 tables

| Table | Description |
|---|---|
| [`llx_societe`](#llx_societe) | Third parties (customers, vendors, prospects) |
| [`llx_socpeople`](#llx_socpeople) | Contacts and delivery addresses |
| [`llx_societe_contacts`](#llx_societe_contacts) | Default contacts of a third party |
| [`llx_societe_commerciaux`](#llx_societe_commerciaux) | Sales representatives of a third party |
| [`llx_societe_account`](#llx_societe_account) | Portal and payment system accounts of a third party |
| [`llx_societe_rib`](#llx_societe_rib) | Bank accounts and cards of a third party |
| [`llx_societe_remise`](#llx_societe_remise) | History of the general discount given to a customer |
| [`llx_societe_remise_supplier`](#llx_societe_remise_supplier) | History of the general discount from a vendor |
| [`llx_societe_remise_except`](#llx_societe_remise_except) | Discounts from deposits and credit notes |
| [`llx_societe_prices`](#llx_societe_prices) | Price level history of a third party |
| [`llx_societe_perentity`](#llx_societe_perentity) | Ledger accounts of a third party by company |

## llx_societe

Third parties (customers, vendors, prospects)

> Extra fields are in `llx_societe_extrafields`; join with `fk_object = rowid`.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `nom` | varchar | 128 | Name of the third party |
| `name_alias` | varchar | 128 | Alias |
| `entity` | integer |  | Company number (multi-company use) |
| `ref_ext` | varchar | 255 | Reference in an external system |
| `statut` | tinyint |  | Status (deprecated, use `status`) |
| `parent` | integer |  | Parent company |
| `status` | tinyint |  | Status (1 active, 0 closed) |
| `code_client` | varchar | 24 | Customer code |
| `code_fournisseur` | varchar | 24 | Vendor code |
| `accountancy_code_customer_general` | varchar | 32 | Customer general ledger account |
| `code_compta` | varchar | 32 | Customer ledger account |
| `accountancy_code_supplier_general` | varchar | 32 | Vendor general ledger account |
| `code_compta_fournisseur` | varchar | 32 | Vendor ledger account |
| `address` | varchar | 255 | Address |
| `zip` | varchar | 25 | Postcode |
| `town` | varchar | 50 | Town |
| `fk_departement` | integer |  | Province or state |
| `fk_pays` | integer |  | Country |
| `geolat` | double | 24,8 | Latitude |
| `geolong` | double | 24,8 | Longitude |
| `geopoint` | point |  | Geographic point |
| `phone` | varchar | 30 | Phone |
| `phone_mobile` | varchar | 30 | Mobile phone |
| `fax` | varchar | 30 | Fax |
| `url` | varchar | 255 | Web address |
| `email` | varchar | 128 | E-mail |
| `fk_account` | integer |  | Bank account |
| `socialnetworks` | text |  | Social network accounts (JSON) |
| `fk_effectif` | integer |  | Staff size range |
| `fk_typent` | integer |  | Third party type |
| `fk_forme_juridique` | integer |  | Legal form |
| `birth` | date |  | Date of birth |
| `fk_currency` | varchar | 3 | Currency code |
| `siren` | varchar | 128 | Professional ID 1 (varies by country) |
| `siret` | varchar | 128 | Professional ID 2 (varies by country) |
| `ape` | varchar | 128 | Professional ID 3 (varies by country) |
| `idprof4` | varchar | 128 | Professional ID 4 (varies by country) |
| `idprof5` | varchar | 128 | Professional ID 5 (varies by country) |
| `idprof6` | varchar | 128 | Professional ID 6 (varies by country) |
| `tva_intra` | varchar | 20 | VAT number |
| `capital` | double | 24,8 | Capital or principal |
| `fk_stcomm` | integer |  | Prospect status |
| `note_private` | text |  | Private note |
| `note_public` | text |  | Public note |
| `model_pdf` | varchar | 255 | PDF template |
| `last_main_doc` | varchar | 255 | Last generated document file |
| `client` | tinyint |  | Is a customer? (0 no, 1 customer, 2 prospect, 3 both) |
| `fournisseur` | tinyint |  | Is a vendor? |
| `supplier_account` | varchar | 32 | Our account number at the vendor |
| `fk_prospectlevel` | varchar | 12 | Prospect potential |
| `fk_incoterms` | integer |  | Incoterms |
| `location_incoterms` | varchar | 255 | Delivery place |
| `customer_bad` | tinyint |  | Bad debt amount |
| `customer_rate` | real |  | Customer rating |
| `supplier_rate` | real |  | Vendor rating |
| `remise_client` | real |  | Customer discount percentage |
| `remise_supplier` | real |  | Vendor discount percentage |
| `mode_reglement` | integer |  | Customer payment method |
| `cond_reglement` | tinyint |  | Customer payment term |
| `deposit_percent` | varchar | 63 | Deposit percentage |
| `transport_mode` | tinyint |  | Customer transport mode |
| `mode_reglement_supplier` | tinyint |  | Vendor payment method |
| `cond_reglement_supplier` | tinyint |  | Vendor payment term |
| `transport_mode_supplier` | tinyint |  | Vendor transport mode |
| `fk_shipping_method` | integer |  | Shipping method |
| `tva_assuj` | tinyint |  | Is subject to VAT? |
| `vatexemptcode` | varchar | 24 | VAT exemption code |
| `vat_reverse_charge` | tinyint |  | Reverse charge VAT? |
| `localtax1_assuj` | tinyint |  | Is local tax 1 used? |
| `localtax1_value` | double | 7,4 | Local tax 1 value |
| `localtax2_assuj` | tinyint |  | Is local tax 2 used? |
| `localtax2_value` | double | 7,4 | Local tax 2 value |
| `barcode` | varchar | 180 | Barcode |
| `fk_barcode_type` | integer |  | Barcode type |
| `price_level` | integer |  | Price level |
| `outstanding_limit` | double | 24,8 | Outstanding limit |
| `order_min_amount` | double | 24,8 | Minimum order amount |
| `supplier_order_min_amount` | double | 24,8 | Vendor's minimum order amount |
| `default_lang` | varchar | 6 | Default language |
| `logo` | varchar | 255 | Logo file |
| `canvas` | varchar | 32 | Custom form name |
| `fk_warehouse` | integer |  | Warehouse |
| `webservices_url` | varchar | 255 | Web service address |
| `webservices_key` | varchar | 128 | Web service key |
| `accountancy_code_sell` | varchar | 32 | Sales ledger account |
| `accountancy_code_buy` | varchar | 32 | Purchase ledger account |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `fk_multicurrency` | integer |  | Currency |
| `multicurrency_code` | varchar | 3 | Currency of the document |
| `ip` | varchar | 250 | IP address |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_departement` | [`llx_c_departements`](19-sozluk.md#llx_c_departements) | matches rowid |
| `fk_pays` | [`llx_c_country`](19-sozluk.md#llx_c_country) | matches rowid |
| `fk_account` | [`llx_bank_account`](08-banka.md#llx_bank_account) | matches rowid |
| `fk_effectif` | [`llx_c_effectif`](19-sozluk.md#llx_c_effectif) | matches id |
| `fk_typent` | [`llx_c_typent`](19-sozluk.md#llx_c_typent) | matches id |
| `fk_forme_juridique` | [`llx_c_forme_juridique`](19-sozluk.md#llx_c_forme_juridique) | matches rowid |
| `fk_stcomm` | [`llx_c_stcomm`](19-sozluk.md#llx_c_stcomm) | matches id |
| `fk_incoterms` | [`llx_c_incoterms`](19-sozluk.md#llx_c_incoterms) | matches rowid |
| `fk_shipping_method` | [`llx_c_shipment_mode`](19-sozluk.md#llx_c_shipment_mode) | matches rowid |
| `fk_barcode_type` | [`llx_c_barcode_type`](19-sozluk.md#llx_c_barcode_type) | matches rowid |
| `fk_warehouse` | [`llx_entrepot`](03-stok.md#llx_entrepot) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | matches rowid |

## llx_socpeople

Contacts and delivery addresses

> Extra fields are in `llx_socpeople_extrafields`; join with `fk_object = rowid`.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_soc` | integer |  | Third party |
| `entity` | integer |  | Company number (multi-company use) |
| `ref_ext` | varchar | 255 | Reference in an external system |
| `name_alias` | varchar | 255 | Alias |
| `fk_parent` | integer |  | Number of the parent record |
| `civility` | varchar | 6 | Title |
| `lastname` | varchar | 50 | Last name |
| `firstname` | varchar | 50 | First name |
| `address` | varchar | 255 | Address |
| `zip` | varchar | 25 | Postcode |
| `town` | varchar | 255 | Town |
| `fk_departement` | integer |  | Province or state |
| `fk_pays` | integer |  | Country |
| `geolat` | double | 24,8 | Latitude |
| `geolong` | double | 24,8 | Longitude |
| `geopoint` | point |  | Geographic point |
| `birthday` | date |  | Date of birth |
| `poste` | varchar | 255 | Job title |
| `phone` | varchar | 30 | Phone |
| `phone_perso` | varchar | 30 | Personal phone |
| `phone_mobile` | varchar | 30 | Mobile phone |
| `fax` | varchar | 30 | Fax |
| `url` | varchar | 255 | Web address |
| `email` | varchar | 255 | E-mail |
| `socialnetworks` | text |  | Social network accounts (JSON) |
| `photo` | varchar | 255 | Photo file |
| `no_email` | smallint |  | Do not send e-mail? |
| `priv` | smallint |  | Is a private contact? |
| `fk_prospectlevel` | varchar | 12 | Prospect potential |
| `fk_stcommcontact` | integer |  | Prospect contact status |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `note_private` | text |  | Private note |
| `note_public` | text |  | Public note |
| `default_lang` | varchar | 6 | Default language |
| `canvas` | varchar | 32 | Custom form name |
| `import_key` | varchar | 14 | Import ID |
| `statut` | tinyint |  | Status |
| `ip` | varchar | 250 | IP address |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_soc` | [`llx_societe`](#llx_societe) | matches rowid |
| `fk_departement` | [`llx_c_departements`](19-sozluk.md#llx_c_departements) | matches rowid |
| `fk_pays` | [`llx_c_country`](19-sozluk.md#llx_c_country) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_societe_contacts

Default contacts of a third party

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `date_creation` | datetime |  | Creation time |
| `fk_soc` | integer |  | Third party |
| `fk_c_type_contact` | int |  | Role of the contact |
| `fk_socpeople` | integer |  | Contact |
| `tms` | timestamp |  | Last change time |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_soc` | [`llx_societe`](#llx_societe) | matches rowid |
| `fk_c_type_contact` | [`llx_c_type_contact`](19-sozluk.md#llx_c_type_contact) | matches rowid |
| `fk_socpeople` | [`llx_socpeople`](#llx_socpeople) | matches rowid |

## llx_societe_commerciaux

Sales representatives of a third party

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_soc` | integer |  | Third party |
| `fk_user` | integer |  | User |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_soc` | [`llx_societe`](#llx_societe) | matches rowid |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_societe_account

Portal and payment system accounts of a third party

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `login` | varchar | 128 | Login name |
| `pass_crypted` | varchar | 128 | Password hash |
| `fk_soc` | integer |  | Third party |
| `fk_website` | integer |  | Web site |
| `site` | varchar | 128 | Site name |
| `site_account` | varchar | 128 | Our account in the external system |
| `key_account` | varchar | 128 | Account ID in the external system |
| `note_private` | text |  | Private note |
| `date_last_login` | datetime |  | Last login time |
| `date_previous_login` | datetime |  | Previous login time |
| `date_creation` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `ip` | varchar | 250 | IP address |
| `import_key` | varchar | 14 | Import ID |
| `status` | integer |  | Status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_soc` | [`llx_societe`](#llx_societe) | matches rowid |
| `fk_website` | [`llx_website`](20-sistem.md#llx_website) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_societe_rib

Bank accounts and cards of a third party

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `type` | varchar | 32 | Type |
| `label` | varchar | 180 | Name |
| `fk_soc` | integer |  | Third party |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `bank` | varchar | 255 | Bank name |
| `code_banque` | varchar | 128 | Bank code |
| `code_guichet` | varchar | 6 | Branch code |
| `number` | varchar | 255 | Number |
| `cle_rib` | varchar | 5 | Account check digit |
| `bic` | varchar | 20 | BIC (SWIFT) code |
| `iban_prefix` | varchar | 100 | IBAN |
| `domiciliation` | varchar | 255 | Bank address |
| `proprio` | varchar | 60 | Account owner |
| `owner_address` | varchar | 255 | Address of the account owner |
| `default_rib` | smallint |  | Is the default account? |
| `state_id` | integer |  | Province or state |
| `fk_country` | integer |  | Country |
| `currency_code` | varchar | 3 | Currency code |
| `model_pdf` | varchar | 255 | PDF template |
| `last_main_doc` | varchar | 255 | Last generated document file |
| `rum` | varchar | 32 | Direct debit mandate number (RUM) |
| `date_rum` | date |  | Mandate date |
| `last_four` | varchar | 4 | Last four digits of the card |
| `card_type` | varchar | 255 | Card type |
| `exp_date_month` | integer |  | Card expiry month |
| `exp_date_year` | integer |  | Card expiry year |
| `country_code` | varchar | 10 | Country code |
| `approved` | integer |  | Is approved? |
| `email` | varchar | 255 | E-mail |
| `ending_date` | date |  | End date |
| `starting_date` | date |  | Start date |
| `ext_payment_site` | varchar | 128 | External payment system |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |
| `date_signature` | datetime |  | Signature date |
| `online_sign_ip` | varchar | 48 | IP address of the online signature |
| `online_sign_name` | varchar | 64 | Name of the online signer |
| `comment` | varchar | 255 | Comment |
| `status` | integer |  | Status |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_soc` | [`llx_societe`](#llx_societe) | matches rowid |
| `state_id` | [`llx_c_departements`](19-sozluk.md#llx_c_departements) | matches rowid |
| `fk_country` | [`llx_c_country`](19-sozluk.md#llx_c_country) | matches rowid |

## llx_societe_remise

History of the general discount given to a customer

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `fk_soc` | integer |  | Third party |
| `tms` | timestamp |  | Last change time |
| `datec` | datetime |  | Creation time |
| `fk_user_author` | integer |  | User who created the record |
| `remise_client` | double | 7,4 | Customer discount percentage |
| `note` | text |  | Note |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_soc` | [`llx_societe`](#llx_societe) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_societe_remise_supplier

History of the general discount from a vendor

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `fk_soc` | integer |  | Third party |
| `tms` | timestamp |  | Last change time |
| `datec` | datetime |  | Creation time |
| `fk_user_author` | integer |  | User who created the record |
| `remise_supplier` | double | 7,4 | Vendor discount percentage |
| `note` | text |  | Note |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_soc` | [`llx_societe`](#llx_societe) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_societe_remise_except

Discounts from deposits and credit notes

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `fk_soc` | integer |  | Third party |
| `discount_type` | integer |  | Discount side (0 customer, 1 vendor) |
| `datec` | datetime |  | Creation time |
| `amount_ht` | double | 24,8 | Amount excluding VAT |
| `amount_tva` | double | 24,8 | VAT amount |
| `amount_localtax1` | double | 24,8 | Local tax 1 amount |
| `amount_localtax2` | double | 24,8 | Local tax 2 amount |
| `amount_ttc` | double | 24,8 | Amount including VAT |
| `tva_tx` | double | 7,4 | VAT rate |
| `localtax1_tx` | double | 7,4 | Local tax 1 rate |
| `localtax1_type` | varchar | 10 | Local tax 1 type |
| `localtax2_tx` | double | 7,4 | Local tax 2 rate |
| `localtax2_type` | varchar | 10 | Local tax 2 type |
| `vat_src_code` | varchar | 10 | VAT rate code |
| `fk_user` | integer |  | User |
| `fk_facture_line` | integer |  | Customer invoice line |
| `fk_facture` | integer |  | Customer invoice |
| `fk_facture_source` | integer |  | Original invoice of a credit note or replacement |
| `fk_invoice_supplier_line` | integer |  | Vendor invoice line |
| `fk_invoice_supplier` | integer |  | Vendor invoice |
| `fk_invoice_supplier_source` | integer |  | Vendor invoice the discount comes from |
| `description` | text |  | Description |
| `multicurrency_code` | varchar | 3 | Currency of the document |
| `multicurrency_tx` | double | 24,8 | Exchange rate at document time |
| `multicurrency_amount_ht` | double | 24,8 | Amount excluding VAT (foreign currency) |
| `multicurrency_amount_tva` | double | 24,8 | VAT amount (foreign currency) |
| `multicurrency_amount_ttc` | double | 24,8 | Amount including VAT (foreign currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_soc` | [`llx_societe`](#llx_societe) | matches rowid |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_facture_line` | [`llx_facturedet`](06-satis-fatura.md#llx_facturedet) | matches rowid |
| `fk_facture` | [`llx_facture`](06-satis-fatura.md#llx_facture) | matches rowid |
| `fk_facture_source` | [`llx_facture`](06-satis-fatura.md#llx_facture) | matches rowid |
| `fk_invoice_supplier_line` | [`llx_facture_fourn_det`](07-satinalma.md#llx_facture_fourn_det) | matches rowid |
| `fk_invoice_supplier` | [`llx_facture_fourn`](07-satinalma.md#llx_facture_fourn) | matches rowid |
| `fk_invoice_supplier_source` | [`llx_facture_fourn`](07-satinalma.md#llx_facture_fourn) | matches rowid |

## llx_societe_prices

Price level history of a third party

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_soc` | integer |  | Third party |
| `tms` | timestamp |  | Last change time |
| `datec` | datetime |  | Creation time |
| `fk_user_author` | integer |  | User who created the record |
| `price_level` | tinyint |  | Price level |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_soc` | [`llx_societe`](#llx_societe) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_societe_perentity

Ledger accounts of a third party by company

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_soc` | integer |  | Third party |
| `entity` | integer |  | Company number (multi-company use) |
| `accountancy_code_customer_general` | varchar | 32 | Customer general ledger account |
| `accountancy_code_customer` | varchar | 32 | Customer ledger account |
| `accountancy_code_supplier_general` | varchar | 32 | Vendor general ledger account |
| `accountancy_code_supplier` | varchar | 32 | Vendor ledger account |
| `accountancy_code_sell` | varchar | 32 | Sales ledger account |
| `accountancy_code_buy` | varchar | 32 | Purchase ledger account |
| `vat_reverse_charge` | tinyint |  | Reverse charge VAT? |
| `fk_account` | integer |  | Bank account |
| `mode_reglement` | integer |  | Customer payment method |
| `cond_reglement` | tinyint |  | Customer payment term |
| `mode_reglement_supplier` | tinyint |  | Vendor payment method |
| `cond_reglement_supplier` | tinyint |  | Vendor payment term |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_soc` | [`llx_societe`](#llx_societe) | matches rowid |
| `fk_account` | [`llx_bank_account`](08-banka.md#llx_bank_account) | matches rowid |
