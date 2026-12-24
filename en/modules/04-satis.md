# Quotations and Sales Orders

[← Home](../README.md) · [Türkçe](../../moduller/04-satis.md) · 7 tables

| Table | Description |
|---|---|
| [`llx_propal`](#llx_propal) | Customer quotations |
| [`llx_propaldet`](#llx_propaldet) | Quotation lines |
| [`llx_propal_merge_pdf_product`](#llx_propal_merge_pdf_product) | Product documents attached to a quotation |
| [`llx_commande`](#llx_commande) | Sales orders |
| [`llx_commandedet`](#llx_commandedet) | Sales order lines |
| [`llx_contrat`](#llx_contrat) | Contracts and subscriptions |
| [`llx_contratdet`](#llx_contratdet) | Contract lines |

## llx_propal

Customer quotations

> Extra fields are in `llx_propal_extrafields`; join with `fk_object = rowid`.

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
| `fk_soc` | integer |  | Third party |
| `fk_projet` | integer |  | Project |
| `tms` | timestamp |  | Last change time |
| `datec` | datetime |  | Creation time |
| `datep` | date |  | Date |
| `fin_validite` | datetime |  | Valid until |
| `date_valid` | datetime |  | Validation date |
| `date_signature` | datetime |  | Signature date |
| `date_cloture` | datetime |  | Closing date |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `fk_user_valid` | integer |  | User who validated it |
| `fk_user_signature` | integer |  | User who signed it |
| `fk_user_cloture` | integer |  | User who closed it |
| `fk_statut` | smallint |  | Status (0 draft, 1 validated, 2 accepted, 3 refused, 4 billed or closed) |
| `price` | real |  | Price |
| `remise_percent` | real |  | Discount percentage |
| `remise_absolue` | real |  | Discount as an amount (deprecated) |
| `remise` | real |  | Total discount |
| `total_ht` | double | 24,8 | Total excluding VAT |
| `total_tva` | double | 24,8 | Total VAT |
| `localtax1` | double | 24,8 | Local tax 1 |
| `localtax2` | double | 24,8 | Local tax 2 |
| `total_ttc` | double | 24,8 | Total including VAT |
| `fk_account` | integer |  | Bank account |
| `fk_currency` | varchar | 3 | Currency code |
| `fk_cond_reglement` | integer |  | Payment term |
| `deposit_percent` | varchar | 63 | Deposit percentage |
| `fk_mode_reglement` | integer |  | Payment method |
| `online_sign_ip` | varchar | 48 | IP address of the online signature |
| `online_sign_name` | varchar | 64 | Name of the online signer |
| `note_private` | text |  | Private note |
| `note_public` | text |  | Public note |
| `model_pdf` | varchar | 255 | PDF template |
| `last_main_doc` | varchar | 255 | Last generated document file |
| `date_livraison` | date |  | Requested delivery date |
| `fk_shipping_method` | integer |  | Shipping method |
| `fk_warehouse` | integer |  | Warehouse |
| `fk_availability` | integer |  | Delivery time |
| `fk_input_reason` | integer |  | Origin (web, phone, campaign and so on) |
| `fk_incoterms` | integer |  | Incoterms |
| `location_incoterms` | varchar | 255 | Delivery place |
| `import_key` | varchar | 14 | Import ID |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |
| `fk_delivery_address` | integer |  | Delivery address |
| `fk_multicurrency` | integer |  | Currency |
| `multicurrency_code` | varchar | 3 | Currency of the document |
| `multicurrency_tx` | double | 24,8 | Exchange rate at document time |
| `multicurrency_total_ht` | double | 24,8 | Total excluding VAT (document currency) |
| `multicurrency_total_tva` | double | 24,8 | Total VAT (document currency) |
| `multicurrency_total_ttc` | double | 24,8 | Total including VAT (document currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_signature` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_cloture` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_account` | [`llx_bank_account`](08-banka.md#llx_bank_account) | matches rowid |
| `fk_cond_reglement` | [`llx_c_payment_term`](19-sozluk.md#llx_c_payment_term) | matches rowid |
| `fk_mode_reglement` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | matches id |
| `fk_shipping_method` | [`llx_c_shipment_mode`](19-sozluk.md#llx_c_shipment_mode) | matches rowid |
| `fk_warehouse` | [`llx_entrepot`](03-stok.md#llx_entrepot) | matches rowid |
| `fk_availability` | [`llx_c_availability`](19-sozluk.md#llx_c_availability) | matches rowid |
| `fk_input_reason` | [`llx_c_input_reason`](19-sozluk.md#llx_c_input_reason) | matches rowid |
| `fk_incoterms` | [`llx_c_incoterms`](19-sozluk.md#llx_c_incoterms) | matches rowid |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | matches rowid |

## llx_propaldet

Quotation lines

> Extra fields are in `llx_propaldet_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_propal` | integer |  | Customer quotation number |
| `fk_parent_line` | integer |  | Parent line |
| `fk_product` | integer |  | Product |
| `label` | varchar | 255 | Name |
| `description` | text |  | Description |
| `fk_remise_except` | integer |  | Discount applied |
| `vat_src_code` | varchar | 10 | VAT rate code |
| `tva_tx` | double | 7,4 | VAT rate |
| `localtax1_tx` | double | 7,4 | Local tax 1 rate |
| `localtax1_type` | varchar | 10 | Local tax 1 type |
| `localtax2_tx` | double | 7,4 | Local tax 2 rate |
| `localtax2_type` | varchar | 10 | Local tax 2 type |
| `qty` | real |  | Quantity |
| `remise_percent` | real |  | Discount percentage |
| `remise` | real |  | Total discount |
| `price` | real |  | Price |
| `subprice` | double | 24,8 | Unit price excluding VAT |
| `subprice_ttc` | double | 24,8 | Unit price including VAT |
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
| `special_code` | integer |  | Special line code |
| `rang` | integer |  | Line position |
| `fk_unit` | integer |  | Unit of measure |
| `fk_multicurrency` | integer |  | Currency |
| `multicurrency_code` | varchar | 3 | Currency of the document |
| `multicurrency_subprice` | double | 24,8 | Unit price (document currency) |
| `multicurrency_subprice_ttc` | double | 24,8 | Unit price including VAT (document currency) |
| `multicurrency_total_ht` | double | 24,8 | Total excluding VAT (document currency) |
| `multicurrency_total_tva` | double | 24,8 | Total VAT (document currency) |
| `multicurrency_total_ttc` | double | 24,8 | Total including VAT (document currency) |
| `import_key` | varchar | 14 | Import ID |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_propal` | [`llx_propal`](#llx_propal) | matches rowid |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | matches rowid |
| `fk_remise_except` | [`llx_societe_remise_except`](01-cari.md#llx_societe_remise_except) | matches rowid |
| `fk_product_fournisseur_price` | [`llx_product_fournisseur_price`](02-urun.md#llx_product_fournisseur_price) | matches rowid |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | matches rowid |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | matches rowid |

## llx_propal_merge_pdf_product

Product documents attached to a quotation

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_product` | integer |  | Product |
| `file_name` | varchar | 200 | File name |
| `lang` | varchar | 5 | Language |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_mod` | integer |  | User who last changed the record |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_mod` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_commande

Sales orders

> Extra fields are in `llx_commande_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `ref` | varchar | 30 | Reference number |
| `entity` | integer |  | Company number (multi-company use) |
| `ref_ext` | varchar | 255 | Reference in an external system |
| `ref_client` | varchar | 255 | Customer's reference |
| `fk_soc` | integer |  | Third party |
| `fk_projet` | integer |  | Project |
| `tms` | timestamp |  | Last change time |
| `date_creation` | datetime |  | Creation time |
| `date_valid` | datetime |  | Validation date |
| `date_cloture` | datetime |  | Closing date |
| `date_commande` | date |  | Order date |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `fk_user_valid` | integer |  | User who validated it |
| `fk_user_cloture` | integer |  | User who closed it |
| `source` | smallint |  | Source of the role (`internal` user, `external` contact) |
| `fk_statut` | smallint |  | Status (-1 cancelled, 0 draft, 1 validated, 2 shipment in process, 3 delivered) |
| `amount_ht` | double | 24,8 | Amount excluding VAT |
| `remise_percent` | real |  | Discount percentage |
| `remise_absolue` | real |  | Discount as an amount (deprecated) |
| `remise` | real |  | Total discount |
| `total_tva` | double | 24,8 | Total VAT |
| `localtax1` | double | 24,8 | Local tax 1 |
| `localtax2` | double | 24,8 | Local tax 2 |
| `revenuestamp` | double | 24,8 | Revenue stamp amount |
| `total_ht` | double | 24,8 | Total excluding VAT |
| `total_ttc` | double | 24,8 | Total including VAT |
| `signed_status` | smallint |  | Signature status |
| `note_private` | text |  | Private note |
| `note_public` | text |  | Public note |
| `model_pdf` | varchar | 255 | PDF template |
| `last_main_doc` | varchar | 255 | Last generated document file |
| `module_source` | varchar | 32 | Module that created the document (such as POS) |
| `pos_source` | varchar | 32 | POS terminal |
| `facture` | tinyint |  | Is billed? |
| `fk_account` | integer |  | Bank account |
| `fk_currency` | varchar | 3 | Currency code |
| `fk_cond_reglement` | integer |  | Payment term |
| `deposit_percent` | varchar | 63 | Deposit percentage |
| `fk_mode_reglement` | integer |  | Payment method |
| `date_livraison` | datetime |  | Requested delivery date |
| `fk_shipping_method` | integer |  | Shipping method |
| `fk_warehouse` | integer |  | Warehouse |
| `fk_availability` | integer |  | Delivery time |
| `fk_input_reason` | integer |  | Origin (web, phone, campaign and so on) |
| `fk_delivery_address` | integer |  | Delivery address |
| `fk_incoterms` | integer |  | Incoterms |
| `location_incoterms` | varchar | 255 | Delivery place |
| `import_key` | varchar | 14 | Import ID |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |
| `fk_multicurrency` | integer |  | Currency |
| `multicurrency_code` | varchar | 3 | Currency of the document |
| `multicurrency_tx` | double | 24,8 | Exchange rate at document time |
| `multicurrency_total_ht` | double | 24,8 | Total excluding VAT (document currency) |
| `multicurrency_total_tva` | double | 24,8 | Total VAT (document currency) |
| `multicurrency_total_ttc` | double | 24,8 | Total including VAT (document currency) |
| `ip` | varchar | 250 | IP address |
| `user_agent` | varchar | 255 | Browser information |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_cloture` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_account` | [`llx_bank_account`](08-banka.md#llx_bank_account) | matches rowid |
| `fk_cond_reglement` | [`llx_c_payment_term`](19-sozluk.md#llx_c_payment_term) | matches rowid |
| `fk_mode_reglement` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | matches id |
| `fk_shipping_method` | [`llx_c_shipment_mode`](19-sozluk.md#llx_c_shipment_mode) | matches rowid |
| `fk_warehouse` | [`llx_entrepot`](03-stok.md#llx_entrepot) | matches rowid |
| `fk_availability` | [`llx_c_availability`](19-sozluk.md#llx_c_availability) | matches rowid |
| `fk_input_reason` | [`llx_c_input_reason`](19-sozluk.md#llx_c_input_reason) | matches rowid |
| `fk_incoterms` | [`llx_c_incoterms`](19-sozluk.md#llx_c_incoterms) | matches rowid |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | matches rowid |

## llx_commandedet

Sales order lines

> Extra fields are in `llx_commandedet_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_commande` | integer |  | Order number |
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
| `price` | real |  | Price |
| `subprice` | double | 24,8 | Unit price excluding VAT |
| `subprice_ttc` | double | 24,8 | Unit price including VAT |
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
| `special_code` | integer |  | Special line code |
| `rang` | integer |  | Line position |
| `fk_unit` | integer |  | Unit of measure |
| `import_key` | varchar | 14 | Import ID |
| `ref_ext` | varchar | 255 | Reference in an external system |
| `fk_commandefourndet` | integer |  | Number of the purchase order line |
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
| `fk_commande` | [`llx_commande`](#llx_commande) | matches rowid |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | matches rowid |
| `fk_remise_except` | [`llx_societe_remise_except`](01-cari.md#llx_societe_remise_except) | matches rowid |
| `fk_product_fournisseur_price` | [`llx_product_fournisseur_price`](02-urun.md#llx_product_fournisseur_price) | matches rowid |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | matches rowid |
| `fk_commandefourndet` | [`llx_commande_fournisseurdet`](07-satinalma.md#llx_commande_fournisseurdet) | matches rowid |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | matches rowid |

## llx_contrat

Contracts and subscriptions

> Extra fields are in `llx_contrat_extrafields`; join with `fk_object = rowid`.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `ref` | varchar | 255 | Reference number |
| `ref_customer` | varchar | 255 | Customer's reference |
| `ref_supplier` | varchar | 255 | Vendor's reference |
| `ref_ext` | varchar | 255 | Reference in an external system |
| `entity` | integer |  | Company number (multi-company use) |
| `tms` | timestamp |  | Last change time |
| `datec` | datetime |  | Creation time |
| `date_contrat` | datetime |  | Contract date |
| `statut` | smallint |  | Status |
| `fin_validite` | datetime |  | Valid until |
| `date_cloture` | datetime |  | Closing date |
| `fk_soc` | integer |  | Third party |
| `fk_projet` | integer |  | Project |
| `fk_commercial_signature` | integer |  | Representative who signed the contract |
| `fk_commercial_suivi` | integer |  | Representative who follows the contract |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `fk_user_cloture` | integer |  | User who closed it |
| `total_tva` | double | 24,8 | Total VAT |
| `localtax1` | double | 24,8 | Local tax 1 |
| `localtax2` | double | 24,8 | Local tax 2 |
| `revenuestamp` | double | 24,8 | Revenue stamp amount |
| `total_ht` | double | 24,8 | Total excluding VAT |
| `total_ttc` | double | 24,8 | Total including VAT |
| `signed_status` | smallint |  | Signature status |
| `online_sign_ip` | varchar | 48 | IP address of the online signature |
| `online_sign_name` | varchar | 64 | Name of the online signer |
| `note_private` | text |  | Private note |
| `note_public` | text |  | Public note |
| `model_pdf` | varchar | 255 | PDF template |
| `last_main_doc` | varchar | 255 | Last generated document file |
| `import_key` | varchar | 14 | Import ID |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |
| `fk_commercial_signature` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_commercial_suivi` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_cloture` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_contratdet

Contract lines

> Extra fields are in `llx_contratdet_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `tms` | timestamp |  | Last change time |
| `fk_contrat` | integer |  | Contract |
| `fk_product` | integer |  | Product |
| `statut` | smallint |  | Status of the service (0 not started, 4 open, 5 closed) |
| `label` | text |  | Name |
| `description` | text |  | Description |
| `fk_remise_except` | integer |  | Discount applied |
| `date_commande` | datetime |  | Order date |
| `date_ouverture_prevue` | datetime |  | Planned start date |
| `date_ouverture` | datetime |  | Actual start date |
| `date_fin_validite` | datetime |  | Planned end date |
| `date_cloture` | datetime |  | Closing date |
| `vat_src_code` | varchar | 10 | VAT rate code |
| `tva_tx` | double | 7,4 | VAT rate |
| `localtax1_tx` | double | 7,4 | Local tax 1 rate |
| `localtax1_type` | varchar | 10 | Local tax 1 type |
| `localtax2_tx` | double | 7,4 | Local tax 2 rate |
| `localtax2_type` | varchar | 10 | Local tax 2 type |
| `qty` | real |  | Quantity |
| `remise_percent` | real |  | Discount percentage |
| `subprice` | double | 24,8 | Unit price excluding VAT |
| `subprice_ttc` | double | 24,8 | Unit price including VAT |
| `total_ht` | double | 24,8 | Total excluding VAT |
| `total_tva` | double | 24,8 | Total VAT |
| `total_localtax1` | double | 24,8 | Total local tax 1 |
| `total_localtax2` | double | 24,8 | Total local tax 2 |
| `total_ttc` | double | 24,8 | Total including VAT |
| `product_type` | integer |  | Line type (0 product, 1 service) |
| `info_bits` | integer |  | VAT flag specific to France |
| `rang` | integer |  | Line position |
| `buy_price_ht` | double | 24,8 | Purchase or cost price excluding VAT |
| `fk_product_fournisseur_price` | integer |  | Vendor price |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_ouverture` | integer |  | User who opened the service |
| `fk_user_cloture` | integer |  | User who closed it |
| `commentaire` | text |  | Description |
| `fk_unit` | integer |  | Unit of measure |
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
| `fk_contrat` | [`llx_contrat`](#llx_contrat) | matches rowid |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | matches rowid |
| `fk_remise_except` | [`llx_societe_remise_except`](01-cari.md#llx_societe_remise_except) | matches rowid |
| `fk_product_fournisseur_price` | [`llx_product_fournisseur_price`](02-urun.md#llx_product_fournisseur_price) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_ouverture` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_cloture` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | matches rowid |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | matches rowid |
