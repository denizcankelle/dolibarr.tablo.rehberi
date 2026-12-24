# Customer Invoices

[← Home](../README.md) · [Türkçe](../../moduller/06-satis-fatura.md) · 11 tables

| Table | Description |
|---|---|
| [`llx_facture`](#llx_facture) | Customer invoices |
| [`llx_facturedet`](#llx_facturedet) | Customer invoice lines |
| [`llx_facture_rec`](#llx_facture_rec) | Recurring invoice templates |
| [`llx_facturedet_rec`](#llx_facturedet_rec) | Lines of a recurring invoice template |
| [`llx_paiement`](#llx_paiement) | Customer payments |
| [`llx_paiement_facture`](#llx_paiement_facture) | Allocation of a payment to invoices |
| [`llx_prelevement`](#llx_prelevement) | Direct debit and credit transfer records |
| [`llx_prelevement_bons`](#llx_prelevement_bons) | Direct debit and credit transfer orders |
| [`llx_prelevement_demande`](#llx_prelevement_demande) | Direct debit and credit transfer requests |
| [`llx_prelevement_lignes`](#llx_prelevement_lignes) | Lines of a direct debit order |
| [`llx_prelevement_rejet`](#llx_prelevement_rejet) | Rejected direct debits |

## llx_facture

Customer invoices

> Extra fields are in `llx_facture_extrafields`; join with `fk_object = rowid`.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `ref` | varchar | 30 | Reference number |
| `entity` | integer |  | Company number (multi-company use) |
| `ref_ext` | varchar | 255 | Reference in an external system |
| `ref_client` | varchar | 255 | Customer's reference |
| `type` | smallint |  | Invoice type (0 standard, 1 replacement, 2 credit note, 3 deposit, 4 proforma, 5 progress billing) |
| `subtype` | smallint |  | Subtype |
| `fk_soc` | integer |  | Third party |
| `datec` | datetime |  | Creation time |
| `datef` | date |  | Invoice date |
| `date_pointoftax` | date |  | Tax point date |
| `date_valid` | date |  | Validation date |
| `tms` | timestamp |  | Last change time |
| `date_closing` | datetime |  | Closing date |
| `paye` | smallint |  | Is fully paid? |
| `remise_percent` | real |  | Discount percentage |
| `remise_absolue` | real |  | Discount as an amount (deprecated) |
| `remise` | real |  | Total discount |
| `close_code` | varchar | 16 | Reason for closing without full payment |
| `close_missing_amount` | double | 24,8 | Missing amount |
| `close_note` | varchar | 128 | Closing note |
| `total_tva` | double | 24,8 | Total VAT |
| `localtax1` | double | 24,8 | Local tax 1 |
| `localtax2` | double | 24,8 | Local tax 2 |
| `revenuestamp` | double | 24,8 | Revenue stamp amount |
| `total_ht` | double | 24,8 | Total excluding VAT |
| `total_ttc` | double | 24,8 | Total including VAT |
| `fk_statut` | smallint |  | Status (0 draft, 1 validated and unpaid, 2 closed, 3 abandoned) |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `fk_user_valid` | integer |  | User who validated it |
| `fk_user_closing` | integer |  | User who closed it |
| `module_source` | varchar | 32 | Module that created the document (such as POS) |
| `pos_source` | varchar | 32 | POS terminal |
| `pos_print_counter` | integer |  | Number of times printed |
| `email_sent_counter` | integer |  | Number of times sent by e-mail |
| `fk_fac_rec_source` | integer |  | Recurring template it was generated from |
| `fk_facture_source` | integer |  | Original invoice of a credit note or replacement |
| `fk_projet` | integer |  | Project |
| `increment` | varchar | 10 | Number in the recurring series |
| `fk_account` | integer |  | Bank account |
| `fk_currency` | varchar | 3 | Currency code |
| `fk_cond_reglement` | integer |  | Payment term |
| `fk_mode_reglement` | integer |  | Payment method |
| `date_lim_reglement` | date |  | Payment due date |
| `payment_reference` | varchar | 25 | Payment reference |
| `fk_thirdparty_rib_id` | integer |  | Bank account of the third party |
| `dispute_status` | integer |  | Is there an open dispute? |
| `note_private` | text |  | Private note |
| `note_public` | text |  | Public note |
| `model_pdf` | varchar | 255 | PDF template |
| `last_main_doc` | varchar | 255 | Last generated document file |
| `fk_input_reason` | integer |  | Origin (web, phone, campaign and so on) |
| `fk_incoterms` | integer |  | Incoterms |
| `location_incoterms` | varchar | 255 | Delivery place |
| `fk_transport_mode` | integer |  | Transport mode |
| `situation_cycle_ref` | integer |  | Number of the progress billing series |
| `situation_counter` | smallint |  | Progress billing number |
| `situation_final` | smallint |  | Is it the final progress invoice? |
| `retained_warranty` | real |  | Retained warranty percentage |
| `retained_warranty_amount` | double | 24,8 | Retained warranty amount |
| `retained_warranty_date_limit` | date |  | Date the retained warranty is due |
| `retained_warranty_fk_cond_reglement` | integer |  | Payment term of the retained warranty |
| `import_key` | varchar | 14 | Import ID |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |
| `is_also_delivery_note` | tinyint |  | Does it also act as a delivery note? |
| `fk_multicurrency` | integer |  | Currency |
| `multicurrency_code` | varchar | 3 | Currency of the document |
| `multicurrency_tx` | double | 24,8 | Exchange rate at document time |
| `multicurrency_total_ht` | double | 24,8 | Total excluding VAT (document currency) |
| `multicurrency_total_tva` | double | 24,8 | Total VAT (document currency) |
| `multicurrency_total_ttc` | double | 24,8 | Total including VAT (document currency) |
| `ip` | varchar | 250 | IP address |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_closing` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_fac_rec_source` | [`llx_facture_rec`](#llx_facture_rec) | matches rowid |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |
| `fk_account` | [`llx_bank_account`](08-banka.md#llx_bank_account) | matches rowid |
| `fk_cond_reglement` | [`llx_c_payment_term`](19-sozluk.md#llx_c_payment_term) | matches rowid |
| `fk_mode_reglement` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | matches id |
| `fk_thirdparty_rib_id` | [`llx_societe_rib`](01-cari.md#llx_societe_rib) | matches rowid |
| `fk_input_reason` | [`llx_c_input_reason`](19-sozluk.md#llx_c_input_reason) | matches rowid |
| `fk_incoterms` | [`llx_c_incoterms`](19-sozluk.md#llx_c_incoterms) | matches rowid |
| `fk_transport_mode` | [`llx_c_transport_mode`](19-sozluk.md#llx_c_transport_mode) | matches rowid |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | matches rowid |

## llx_facturedet

Customer invoice lines

> Extra fields are in `llx_facturedet_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_facture` | integer |  | Customer invoice number |
| `fk_parent_line` | integer |  | Parent line |
| `fk_product` | integer |  | Product |
| `label` | varchar | 255 | Name |
| `description` | text |  | Description |
| `vat_src_code` | varchar | 10 | VAT rate code |
| `tva_tx` | double | 7,4 | VAT rate |
| `localtax1_tx` | double | 7,4 | Local tax 1 rate |
| `localtax1_type` | varchar | 10 | Local tax 1 type |
| `localtax2_tx` | double | 7,4 | Local tax 2 rate |
| `localtax2_type` | varchar | 10 | Local tax 2 type |
| `qty` | real |  | Quantity |
| `remise_percent` | real |  | Discount percentage |
| `remise` | real |  | Total discount |
| `fk_remise_except` | integer |  | Discount applied |
| `subprice` | double | 24,8 | Unit price excluding VAT |
| `subprice_ttc` | double | 24,8 | Unit price including VAT |
| `price` | double | 24,8 | Price |
| `total_ht` | double | 24,8 | Total excluding VAT |
| `total_tva` | double | 24,8 | Total VAT |
| `total_localtax1` | double | 24,8 | Total local tax 1 |
| `total_localtax2` | double | 24,8 | Total local tax 2 |
| `total_ttc` | double | 24,8 | Total including VAT |
| `product_type` | integer |  | Line type (0 product, 1 service) |
| `date_start` | datetime |  | Start date |
| `date_end` | datetime |  | End date |
| `info_bits` | integer |  | VAT flag specific to France |
| `buy_price_ht` | double | 24,8 | Purchase or cost price excluding VAT |
| `fk_product_fournisseur_price` | integer |  | Vendor price |
| `batch` | varchar | 128 | Lot or serial number |
| `fk_warehouse` | integer |  | Warehouse |
| `special_code` | integer |  | Special line code |
| `rang` | integer |  | Line position |
| `fk_contract_line` | integer |  | Contract line |
| `fk_unit` | integer |  | Unit of measure |
| `import_key` | varchar | 14 | Import ID |
| `fk_code_ventilation` | integer |  | Ledger account the line is bound to |
| `situation_percent` | real |  | Completion percentage |
| `fk_prev_id` | integer |  | Line in the previous progress invoice |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `fk_multicurrency` | integer |  | Currency |
| `multicurrency_code` | varchar | 3 | Currency of the document |
| `multicurrency_subprice` | double | 24,8 | Unit price (document currency) |
| `multicurrency_subprice_ttc` | double | 24,8 | Unit price including VAT (document currency) |
| `multicurrency_total_ht` | double | 24,8 | Total excluding VAT (document currency) |
| `multicurrency_total_tva` | double | 24,8 | Total VAT (document currency) |
| `multicurrency_total_ttc` | double | 24,8 | Total including VAT (document currency) |
| `ref_ext` | varchar | 255 | Reference in an external system |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_facture` | [`llx_facture`](#llx_facture) | matches rowid |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | matches rowid |
| `fk_remise_except` | [`llx_societe_remise_except`](01-cari.md#llx_societe_remise_except) | matches rowid |
| `fk_product_fournisseur_price` | [`llx_product_fournisseur_price`](02-urun.md#llx_product_fournisseur_price) | matches rowid |
| `fk_warehouse` | [`llx_entrepot`](03-stok.md#llx_entrepot) | matches rowid |
| `fk_contract_line` | [`llx_contratdet`](04-satis.md#llx_contratdet) | matches rowid |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | matches rowid |
| `fk_code_ventilation` | [`llx_accounting_account`](09-muhasebe.md#llx_accounting_account) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | matches rowid |

## llx_facture_rec

Recurring invoice templates

> Extra fields are in `llx_facture_rec_extrafields`; join with `fk_object = rowid`.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `titre` | varchar | 200 | Title |
| `entity` | integer |  | Company number (multi-company use) |
| `subtype` | smallint |  | Subtype |
| `fk_soc` | integer |  | Third party |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `suspended` | integer |  | Is suspended? |
| `amount` | double | 24,8 | Amount |
| `remise` | real |  | Total discount |
| `remise_percent` | real |  | Discount percentage |
| `remise_absolue` | real |  | Discount as an amount (deprecated) |
| `vat_src_code` | varchar | 10 | VAT rate code |
| `total_tva` | double | 24,8 | Total VAT |
| `localtax1` | double | 24,8 | Local tax 1 |
| `localtax2` | double | 24,8 | Local tax 2 |
| `revenuestamp` | double | 24,8 | Revenue stamp amount |
| `total_ht` | double | 24,8 | Total excluding VAT |
| `total_ttc` | double | 24,8 | Total including VAT |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `fk_projet` | integer |  | Project |
| `fk_cond_reglement` | integer |  | Payment term |
| `fk_mode_reglement` | integer |  | Payment method |
| `date_lim_reglement` | date |  | Payment due date |
| `fk_account` | integer |  | Bank account |
| `fk_societe_rib` | integer |  | Bank account of the third party |
| `note_private` | text |  | Private note |
| `note_public` | text |  | Public note |
| `modelpdf` | varchar | 255 | PDF template |
| `fk_multicurrency` | integer |  | Currency |
| `multicurrency_code` | varchar | 3 | Currency of the document |
| `multicurrency_tx` | double | 24,8 | Exchange rate at document time |
| `multicurrency_total_ht` | double | 24,8 | Total excluding VAT (document currency) |
| `multicurrency_total_tva` | double | 24,8 | Total VAT (document currency) |
| `multicurrency_total_ttc` | double | 24,8 | Total including VAT (document currency) |
| `usenewprice` | integer |  | Use the current price? |
| `frequency` | integer |  | Frequency |
| `unit_frequency` | varchar | 2 | Frequency unit (day, month, year) |
| `rule_for_lines_dates` | varchar | 255 | Rule for filling line dates |
| `date_when` | datetime |  | Next generation date |
| `date_last_gen` | datetime |  | Last generation date |
| `nb_gen_done` | integer |  | Number of documents generated |
| `nb_gen_max` | integer |  | Maximum number of documents to generate |
| `auto_validate` | integer |  | Validate the generated document? |
| `fk_email_template` | integer |  | E-mail template |
| `generate_pdf` | integer |  | Generate a PDF? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |
| `fk_cond_reglement` | [`llx_c_payment_term`](19-sozluk.md#llx_c_payment_term) | matches rowid |
| `fk_mode_reglement` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | matches id |
| `fk_account` | [`llx_bank_account`](08-banka.md#llx_bank_account) | matches rowid |
| `fk_societe_rib` | [`llx_societe_rib`](01-cari.md#llx_societe_rib) | matches rowid |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | matches rowid |
| `fk_email_template` | [`llx_c_email_templates`](19-sozluk.md#llx_c_email_templates) | matches rowid |

## llx_facturedet_rec

Lines of a recurring invoice template

> Extra fields are in `llx_facturedet_rec_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_facture` | integer |  | Recurring invoice template number |
| `fk_parent_line` | integer |  | Parent line |
| `fk_product` | integer |  | Product |
| `product_type` | integer |  | Line type (0 product, 1 service) |
| `label` | varchar | 255 | Name |
| `description` | text |  | Description |
| `vat_src_code` | varchar | 10 | VAT rate code |
| `tva_tx` | double | 7,4 | VAT rate |
| `localtax1_tx` | double | 7,4 | Local tax 1 rate |
| `localtax1_type` | varchar | 10 | Local tax 1 type |
| `localtax2_tx` | double | 7,4 | Local tax 2 rate |
| `localtax2_type` | varchar | 10 | Local tax 2 type |
| `qty` | real |  | Quantity |
| `remise_percent` | real |  | Discount percentage |
| `remise` | real |  | Total discount |
| `subprice` | double | 24,8 | Unit price excluding VAT |
| `subprice_ttc` | double | 24,8 | Unit price including VAT |
| `price` | double | 24,8 | Price |
| `total_ht` | double | 24,8 | Total excluding VAT |
| `total_tva` | double | 24,8 | Total VAT |
| `total_localtax1` | double | 24,8 | Total local tax 1 |
| `total_localtax2` | double | 24,8 | Total local tax 2 |
| `total_ttc` | double | 24,8 | Total including VAT |
| `date_start_fill` | integer |  | Fill the start date automatically? |
| `date_end_fill` | integer |  | Fill the end date automatically? |
| `info_bits` | integer |  | VAT flag specific to France |
| `buy_price_ht` | double | 24,8 | Purchase or cost price excluding VAT |
| `fk_product_fournisseur_price` | integer |  | Vendor price |
| `special_code` | integer |  | Special line code |
| `rang` | integer |  | Line position |
| `fk_contract_line` | integer |  | Contract line |
| `fk_unit` | integer |  | Unit of measure |
| `import_key` | varchar | 14 | Import ID |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `fk_multicurrency` | integer |  | Currency |
| `multicurrency_code` | varchar | 3 | Currency of the document |
| `multicurrency_subprice` | double | 24,8 | Unit price (document currency) |
| `multicurrency_subprice_ttc` | double | 24,8 | Unit price including VAT (document currency) |
| `multicurrency_total_ht` | double | 24,8 | Total excluding VAT (document currency) |
| `multicurrency_total_tva` | double | 24,8 | Total VAT (document currency) |
| `multicurrency_total_ttc` | double | 24,8 | Total including VAT (document currency) |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_facture` | [`llx_facture_rec`](#llx_facture_rec) | matches rowid |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | matches rowid |
| `fk_product_fournisseur_price` | [`llx_product_fournisseur_price`](02-urun.md#llx_product_fournisseur_price) | matches rowid |
| `fk_contract_line` | [`llx_contratdet`](04-satis.md#llx_contratdet) | matches rowid |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | matches rowid |

## llx_paiement

Customer payments

> Extra fields are in `llx_paiement_extrafields`; join with `fk_object = rowid`.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `ref` | varchar | 30 | Reference number |
| `ref_ext` | varchar | 255 | Reference in an external system |
| `entity` | integer |  | Company number (multi-company use) |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `datep` | datetime |  | Payment date |
| `amount` | double | 24,8 | Amount |
| `multicurrency_amount` | double | 24,8 | Amount (document currency) |
| `fk_paiement` | integer |  | Payment method |
| `num_paiement` | varchar | 50 | Payment or cheque number |
| `note` | text |  | Note |
| `ext_payment_id` | varchar | 255 | External payment ID |
| `ext_payment_site` | varchar | 128 | External payment system |
| `fk_bank` | integer |  | Bank movement |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `statut` | smallint |  | Status |
| `pos_change` | double | 24,8 | Change given |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_paiement` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | matches id |
| `fk_bank` | [`llx_bank`](08-banka.md#llx_bank) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_paiement_facture

Allocation of a payment to invoices

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_paiement` | integer |  | Number of the linked record: payment |
| `fk_facture` | integer |  | Customer invoice |
| `amount` | double | 24,8 | Amount |
| `multicurrency_code` | varchar | 3 | Currency of the document |
| `multicurrency_tx` | double | 24,8 | Exchange rate at document time |
| `multicurrency_amount` | double | 24,8 | Amount (document currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_paiement` | [`llx_paiement`](#llx_paiement) | matches rowid |
| `fk_facture` | [`llx_facture`](#llx_facture) | matches rowid |

## llx_prelevement

Direct debit and credit transfer records

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_facture` | integer |  | Customer invoice |
| `fk_facture_fourn` | integer |  | Vendor invoice |
| `fk_salary` | integer |  | Salary record |
| `fk_prelevement_lignes` | integer |  | Direct debit line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_facture` | [`llx_facture`](#llx_facture) | matches rowid |
| `fk_facture_fourn` | [`llx_facture_fourn`](07-satinalma.md#llx_facture_fourn) | matches rowid |
| `fk_salary` | [`llx_salary`](16-ik.md#llx_salary) | matches rowid |
| `fk_prelevement_lignes` | [`llx_prelevement_lignes`](#llx_prelevement_lignes) | matches rowid |

## llx_prelevement_bons

Direct debit and credit transfer orders

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `type` | varchar | 16 | Type |
| `ref` | varchar | 12 | Reference number |
| `entity` | integer |  | Company number (multi-company use) |
| `datec` | datetime |  | Creation time |
| `amount` | double | 24,8 | Amount |
| `statut` | smallint |  | Status |
| `credite` | smallint |  | Has it been credited? |
| `note` | text |  | Note |
| `date_trans` | datetime |  | Date sent to the bank |
| `method_trans` | smallint |  | Sending method |
| `fk_user_trans` | integer |  | User who sent it to the bank |
| `date_credit` | datetime |  | Date credited |
| `fk_user_credit` | integer |  | User who recorded the credit |
| `fk_bank_account` | integer |  | Bank account |
| `fk_user_modif` | integer |  | User who last changed the record |
| `tms` | timestamp |  | Last change time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_trans` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_credit` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_bank_account` | [`llx_bank_account`](08-banka.md#llx_bank_account) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_prelevement_demande

Direct debit and credit transfer requests

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `fk_facture` | integer |  | Customer invoice |
| `fk_facture_fourn` | integer |  | Vendor invoice |
| `fk_salary` | integer |  | Salary record |
| `sourcetype` | varchar | 32 | Type of the source record |
| `amount` | double | 24,8 | Amount |
| `date_demande` | datetime |  | Request date |
| `traite` | smallint |  | Has it been processed? |
| `date_traite` | datetime |  | Processing date |
| `fk_prelevement_bons` | integer |  | Direct debit order |
| `fk_user_demande` | integer |  | User who made the request |
| `fk_societe_rib` | integer |  | Bank account of the third party |
| `code_banque` | varchar | 128 | Bank code |
| `code_guichet` | varchar | 6 | Branch code |
| `number` | varchar | 255 | Number |
| `cle_rib` | varchar | 5 | Account check digit |
| `type` | varchar | 12 | Type |
| `ext_payment_id` | varchar | 255 | External payment ID |
| `ext_payment_site` | varchar | 128 | External payment system |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_facture` | [`llx_facture`](#llx_facture) | matches rowid |
| `fk_facture_fourn` | [`llx_facture_fourn`](07-satinalma.md#llx_facture_fourn) | matches rowid |
| `fk_salary` | [`llx_salary`](16-ik.md#llx_salary) | matches rowid |
| `fk_prelevement_bons` | [`llx_prelevement_bons`](#llx_prelevement_bons) | matches rowid |
| `fk_user_demande` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_societe_rib` | [`llx_societe_rib`](01-cari.md#llx_societe_rib) | matches rowid |

## llx_prelevement_lignes

Lines of a direct debit order

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_prelevement_bons` | integer |  | Direct debit order |
| `fk_soc` | integer |  | Third party |
| `fk_user` | integer |  | User |
| `statut` | smallint |  | Status |
| `client_nom` | varchar | 255 | Customer name |
| `amount` | double | 24,8 | Amount |
| `fk_prelevement_demande` | integer |  | Direct debit request |
| `note` | text |  | Note |
| `tms` | timestamp |  | Last change time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_prelevement_bons` | [`llx_prelevement_bons`](#llx_prelevement_bons) | matches rowid |
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_prelevement_demande` | [`llx_prelevement_demande`](#llx_prelevement_demande) | matches rowid |

## llx_prelevement_rejet

Rejected direct debits

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_prelevement_lignes` | integer |  | Direct debit line |
| `date_rejet` | datetime |  | Rejection date |
| `motif` | integer |  | Rejection reason |
| `date_creation` | datetime |  | Creation time |
| `fk_user_creation` | integer |  | User who created the record |
| `note` | text |  | Note |
| `afacturer` | tinyint |  | Will the fee be invoiced? |
| `fk_facture` | integer |  | Customer invoice |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_prelevement_lignes` | [`llx_prelevement_lignes`](#llx_prelevement_lignes) | matches rowid |
| `fk_user_creation` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_facture` | [`llx_facture`](#llx_facture) | matches rowid |
