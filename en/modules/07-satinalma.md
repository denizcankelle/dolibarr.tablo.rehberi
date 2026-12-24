# Purchasing

[← Home](../README.md) · [Türkçe](../../moduller/07-satinalma.md) · 13 tables

| Table | Description |
|---|---|
| [`llx_supplier_proposal`](#llx_supplier_proposal) | Vendor price requests |
| [`llx_supplier_proposaldet`](#llx_supplier_proposaldet) | Price request lines |
| [`llx_commande_fournisseur`](#llx_commande_fournisseur) | Purchase orders |
| [`llx_commande_fournisseurdet`](#llx_commande_fournisseurdet) | Purchase order lines |
| [`llx_commande_fournisseur_log`](#llx_commande_fournisseur_log) | Status history of a purchase order |
| [`llx_reception`](#llx_reception) | Goods receipts |
| [`llx_receptiondet_batch`](#llx_receptiondet_batch) | Goods receipt lines (with lot details) |
| [`llx_facture_fourn`](#llx_facture_fourn) | Vendor invoices |
| [`llx_facture_fourn_det`](#llx_facture_fourn_det) | Vendor invoice lines |
| [`llx_facture_fourn_rec`](#llx_facture_fourn_rec) | Recurring vendor invoice templates |
| [`llx_facture_fourn_det_rec`](#llx_facture_fourn_det_rec) | Lines of a recurring vendor invoice template |
| [`llx_paiementfourn`](#llx_paiementfourn) | Vendor payments |
| [`llx_paiementfourn_facturefourn`](#llx_paiementfourn_facturefourn) | Allocation of a payment to vendor invoices |

## llx_supplier_proposal

Vendor price requests

> Extra fields are in `llx_supplier_proposal_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `ref` | varchar | 30 | Reference number |
| `entity` | integer |  | Company number (multi-company use) |
| `ref_ext` | varchar | 255 | Reference in an external system |
| `fk_soc` | integer |  | Third party |
| `fk_projet` | integer |  | Project |
| `tms` | timestamp |  | Last change time |
| `datec` | datetime |  | Creation time |
| `date_valid` | datetime |  | Validation date |
| `date_cloture` | datetime |  | Closing date |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `fk_user_valid` | integer |  | User who validated it |
| `fk_user_cloture` | integer |  | User who closed it |
| `fk_statut` | smallint |  | Status (0 draft, 1 validated, 2 accepted, 3 refused, 4 billed or closed) |
| `price` | double |  | Price |
| `remise_percent` | double |  | Discount percentage |
| `remise_absolue` | double |  | Discount as an amount (deprecated) |
| `remise` | double |  | Total discount |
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
| `note_private` | text |  | Private note |
| `note_public` | text |  | Public note |
| `model_pdf` | varchar | 255 | PDF template |
| `last_main_doc` | varchar | 255 | Last generated document file |
| `date_livraison` | date |  | Requested delivery date |
| `fk_shipping_method` | integer |  | Shipping method |
| `import_key` | varchar | 14 | Import ID |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |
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
| `fk_user_cloture` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_account` | [`llx_bank_account`](08-banka.md#llx_bank_account) | matches rowid |
| `fk_cond_reglement` | [`llx_c_payment_term`](19-sozluk.md#llx_c_payment_term) | matches rowid |
| `fk_mode_reglement` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | matches id |
| `fk_shipping_method` | [`llx_c_shipment_mode`](19-sozluk.md#llx_c_shipment_mode) | matches rowid |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | matches rowid |

## llx_supplier_proposaldet

Price request lines

> Extra fields are in `llx_supplier_proposaldet_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_supplier_proposal` | integer |  | Price request |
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
| `qty` | double |  | Quantity |
| `remise_percent` | double |  | Discount percentage |
| `remise` | double |  | Total discount |
| `price` | double |  | Price |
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
| `ref_fourn` | varchar | 128 | Vendor's product code |
| `fk_multicurrency` | integer |  | Currency |
| `multicurrency_code` | varchar | 3 | Currency of the document |
| `multicurrency_subprice` | double | 24,8 | Unit price (document currency) |
| `multicurrency_subprice_ttc` | double | 24,8 | Unit price including VAT (document currency) |
| `multicurrency_total_ht` | double | 24,8 | Total excluding VAT (document currency) |
| `multicurrency_total_tva` | double | 24,8 | Total VAT (document currency) |
| `multicurrency_total_ttc` | double | 24,8 | Total including VAT (document currency) |
| `fk_unit` | integer |  | Unit of measure |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_supplier_proposal` | [`llx_supplier_proposal`](#llx_supplier_proposal) | matches rowid |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | matches rowid |
| `fk_remise_except` | [`llx_societe_remise_except`](01-cari.md#llx_societe_remise_except) | matches rowid |
| `fk_product_fournisseur_price` | [`llx_product_fournisseur_price`](02-urun.md#llx_product_fournisseur_price) | matches rowid |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | matches rowid |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | matches rowid |

## llx_commande_fournisseur

Purchase orders

> Extra fields are in `llx_commande_fournisseur_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `ref` | varchar | 180 | Reference number |
| `entity` | integer |  | Company number (multi-company use) |
| `ref_ext` | varchar | 255 | Reference in an external system |
| `ref_supplier` | varchar | 255 | Vendor's reference |
| `fk_soc` | integer |  | Third party |
| `fk_projet` | integer |  | Project |
| `tms` | timestamp |  | Last change time |
| `date_creation` | datetime |  | Creation time |
| `date_valid` | datetime |  | Validation date |
| `date_approve` | datetime |  | Approval date |
| `date_approve2` | datetime |  | Second approval date |
| `date_commande` | date |  | Order date |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `fk_user_valid` | integer |  | User who validated it |
| `fk_user_approve` | integer |  | User who approved it |
| `fk_user_approve2` | integer |  | User who gave the second approval |
| `source` | smallint |  | Source of the role (`internal` user, `external` contact) |
| `fk_statut` | smallint |  | Status (0 draft, 1 validated, 2 approved, 3 ordered, 4 partly received, 5 fully received, 6 and 7 cancelled, 9 refused) |
| `billed` | smallint |  | Is billed? |
| `amount_ht` | double | 24,8 | Amount excluding VAT |
| `remise_percent` | real |  | Discount percentage |
| `remise` | real |  | Total discount |
| `total_tva` | double | 24,8 | Total VAT |
| `localtax1` | double | 24,8 | Local tax 1 |
| `localtax2` | double | 24,8 | Local tax 2 |
| `total_ht` | double | 24,8 | Total excluding VAT |
| `total_ttc` | double | 24,8 | Total including VAT |
| `note_private` | text |  | Private note |
| `note_public` | text |  | Public note |
| `model_pdf` | varchar | 255 | PDF template |
| `last_main_doc` | varchar | 255 | Last generated document file |
| `date_livraison` | datetime |  | Requested delivery date |
| `date_reception` | datetime |  | Receipt date |
| `fk_account` | integer |  | Bank account |
| `fk_cond_reglement` | integer |  | Payment term |
| `deposit_percent` | varchar | 63 | Deposit percentage |
| `fk_mode_reglement` | integer |  | Payment method |
| `fk_input_method` | integer |  | Ordering method |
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

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_approve` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_approve2` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_account` | [`llx_bank_account`](08-banka.md#llx_bank_account) | matches rowid |
| `fk_cond_reglement` | [`llx_c_payment_term`](19-sozluk.md#llx_c_payment_term) | matches rowid |
| `fk_mode_reglement` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | matches id |
| `fk_input_method` | [`llx_c_input_method`](19-sozluk.md#llx_c_input_method) | matches rowid |
| `fk_incoterms` | [`llx_c_incoterms`](19-sozluk.md#llx_c_incoterms) | matches rowid |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | matches rowid |

## llx_commande_fournisseurdet

Purchase order lines

> Extra fields are in `llx_commande_fournisseurdet_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_commande` | integer |  | Purchase order number |
| `fk_parent_line` | integer |  | Parent line |
| `fk_product` | integer |  | Product |
| `ref` | varchar | 128 | Reference number |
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
| `total_ht` | double | 24,8 | Total excluding VAT |
| `total_tva` | double | 24,8 | Total VAT |
| `total_localtax1` | double | 24,8 | Total local tax 1 |
| `total_localtax2` | double | 24,8 | Total local tax 2 |
| `total_ttc` | double | 24,8 | Total including VAT |
| `product_type` | integer |  | Line type (0 product, 1 service) |
| `date_start` | datetime |  | Start date |
| `date_end` | datetime |  | End date |
| `info_bits` | integer |  | VAT flag specific to France |
| `special_code` | integer |  | Special line code |
| `rang` | integer |  | Line position |
| `import_key` | varchar | 14 | Import ID |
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
| `fk_commande` | [`llx_commande_fournisseur`](#llx_commande_fournisseur) | matches rowid |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | matches rowid |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | matches rowid |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | matches rowid |

## llx_commande_fournisseur_log

Status history of a purchase order

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `tms` | timestamp |  | Last change time |
| `datelog` | datetime |  | Time of the event |
| `fk_commande` | integer |  | Purchase order number |
| `fk_statut` | smallint |  | Status |
| `fk_user` | integer |  | User |
| `comment` | varchar | 255 | Comment |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_commande` | [`llx_commande_fournisseur`](#llx_commande_fournisseur) | matches rowid |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_reception

Goods receipts

> Extra fields are in `llx_reception_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `tms` | timestamp |  | Last change time |
| `ref` | varchar | 30 | Reference number |
| `entity` | integer |  | Company number (multi-company use) |
| `fk_soc` | integer |  | Third party |
| `fk_projet` | integer |  | Project |
| `ref_ext` | varchar | 30 | Reference in an external system |
| `ref_supplier` | varchar | 255 | Vendor's reference |
| `date_creation` | datetime |  | Creation time |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `date_valid` | datetime |  | Validation date |
| `fk_user_valid` | integer |  | User who validated it |
| `date_delivery` | datetime |  | Planned delivery date |
| `date_reception` | datetime |  | Receipt date |
| `fk_shipping_method` | integer |  | Shipping method |
| `tracking_number` | varchar | 50 | Tracking number |
| `fk_statut` | smallint |  | Status (0 draft, 1 validated, 2 billed or closed) |
| `billed` | smallint |  | Is billed? |
| `height` | float |  | Height |
| `width` | float |  | Width |
| `size_units` | integer |  | Size unit |
| `size` | float |  | Size |
| `weight_units` | integer |  | Weight unit |
| `weight` | float |  | Weight |
| `note_private` | text |  | Private note |
| `note_public` | text |  | Public note |
| `model_pdf` | varchar | 255 | PDF template |
| `fk_incoterms` | integer |  | Incoterms |
| `location_incoterms` | varchar | 255 | Delivery place |
| `import_key` | varchar | 14 | Import ID |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_shipping_method` | [`llx_c_shipment_mode`](19-sozluk.md#llx_c_shipment_mode) | matches rowid |
| `fk_incoterms` | [`llx_c_incoterms`](19-sozluk.md#llx_c_incoterms) | matches rowid |

## llx_receptiondet_batch

Goods receipt lines (with lot details)

> Extra fields are in `llx_receptiondet_batch_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_reception` | integer |  | Goods receipt |
| `fk_element` | integer |  | Number of the linked record |
| `fk_elementdet` | integer |  | Line of the source document |
| `element_type` | varchar | 50 | Type of the linked record |
| `fk_product` | integer |  | Product |
| `description` | text |  | Description |
| `qty` | float |  | Quantity |
| `fk_unit` | integer |  | Unit of measure |
| `fk_entrepot` | integer |  | Warehouse |
| `fk_projet` | integer |  | Project |
| `comment` | varchar | 255 | Comment |
| `batch` | varchar | 128 | Lot or serial number |
| `eatby` | date |  | Best-before date |
| `sellby` | date |  | Sell-by date |
| `status` | integer |  | Status |
| `fk_user` | integer |  | User |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `cost_price` | double | 24,8 | Cost price |
| `rang` | integer |  | Line position |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_reception` | [`llx_reception`](#llx_reception) | matches rowid |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | matches rowid |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | matches rowid |
| `fk_entrepot` | [`llx_entrepot`](03-stok.md#llx_entrepot) | matches rowid |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_facture_fourn

Vendor invoices

> Extra fields are in `llx_facture_fourn_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `ref` | varchar | 180 | Reference number |
| `ref_supplier` | varchar | 180 | Vendor's reference |
| `entity` | integer |  | Company number (multi-company use) |
| `ref_ext` | varchar | 255 | Reference in an external system |
| `type` | smallint |  | Invoice type (0 standard, 1 replacement, 2 credit note, 3 deposit) |
| `subtype` | smallint |  | Subtype |
| `fk_soc` | integer |  | Third party |
| `datec` | datetime |  | Creation time |
| `datef` | date |  | Invoice date |
| `date_pointoftax` | date |  | Tax point date |
| `date_valid` | date |  | Validation date |
| `tms` | timestamp |  | Last change time |
| `date_closing` | datetime |  | Closing date |
| `libelle` | varchar | 255 | Name |
| `paye` | smallint |  | Is fully paid? |
| `amount` | double | 24,8 | Amount |
| `remise` | double | 24,8 | Total discount |
| `close_code` | varchar | 16 | Reason for closing without full payment |
| `close_missing_amount` | double | 24,8 | Missing amount |
| `close_note` | varchar | 128 | Closing note |
| `vat_reverse_charge` | tinyint |  | Reverse charge VAT? |
| `tva` | double | 24,8 | VAT amount |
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
| `fk_fac_rec_source` | integer |  | Recurring template it was generated from |
| `fk_facture_source` | integer |  | Original invoice of a credit note or replacement |
| `fk_projet` | integer |  | Project |
| `fk_account` | integer |  | Bank account |
| `fk_cond_reglement` | integer |  | Payment term |
| `fk_mode_reglement` | integer |  | Payment method |
| `date_lim_reglement` | date |  | Payment due date |
| `payment_reference` | varchar | 25 | Payment reference |
| `fk_thirdparty_rib_id` | integer |  | Bank account of the third party |
| `dispute_status` | integer |  | Is there an open dispute? |
| `note_private` | text |  | Private note |
| `note_public` | text |  | Public note |
| `fk_incoterms` | integer |  | Incoterms |
| `location_incoterms` | varchar | 255 | Delivery place |
| `fk_transport_mode` | integer |  | Transport mode |
| `model_pdf` | varchar | 255 | PDF template |
| `last_main_doc` | varchar | 255 | Last generated document file |
| `import_key` | varchar | 14 | Import ID |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |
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
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_closing` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_fac_rec_source` | [`llx_facture_rec`](06-satis-fatura.md#llx_facture_rec) | matches rowid |
| `fk_facture_source` | [`llx_facture`](06-satis-fatura.md#llx_facture) | matches rowid |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |
| `fk_account` | [`llx_bank_account`](08-banka.md#llx_bank_account) | matches rowid |
| `fk_cond_reglement` | [`llx_c_payment_term`](19-sozluk.md#llx_c_payment_term) | matches rowid |
| `fk_mode_reglement` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | matches id |
| `fk_thirdparty_rib_id` | [`llx_societe_rib`](01-cari.md#llx_societe_rib) | matches rowid |
| `fk_incoterms` | [`llx_c_incoterms`](19-sozluk.md#llx_c_incoterms) | matches rowid |
| `fk_transport_mode` | [`llx_c_transport_mode`](19-sozluk.md#llx_c_transport_mode) | matches rowid |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | matches rowid |

## llx_facture_fourn_det

Vendor invoice lines

> Extra fields are in `llx_facture_fourn_det_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_facture_fourn` | integer |  | Vendor invoice number |
| `fk_parent_line` | integer |  | Parent line |
| `fk_product` | integer |  | Product |
| `ref` | varchar | 128 | Reference number |
| `label` | varchar | 255 | Name |
| `description` | text |  | Description |
| `pu_ht` | double | 24,8 | Unit price excluding VAT |
| `pu_ttc` | double | 24,8 | Unit price including VAT |
| `qty` | real |  | Quantity |
| `remise_percent` | real |  | Discount percentage |
| `fk_remise_except` | integer |  | Discount applied |
| `vat_src_code` | varchar | 10 | VAT rate code |
| `tva_tx` | double | 7,4 | VAT rate |
| `localtax1_tx` | double | 7,4 | Local tax 1 rate |
| `localtax1_type` | varchar | 10 | Local tax 1 type |
| `localtax2_tx` | double | 7,4 | Local tax 2 rate |
| `localtax2_type` | varchar | 10 | Local tax 2 type |
| `total_ht` | double | 24,8 | Total excluding VAT |
| `tva` | double | 24,8 | VAT amount |
| `total_localtax1` | double | 24,8 | Total local tax 1 |
| `total_localtax2` | double | 24,8 | Total local tax 2 |
| `total_ttc` | double | 24,8 | Total including VAT |
| `product_type` | integer |  | Line type (0 product, 1 service) |
| `date_start` | datetime |  | Start date |
| `date_end` | datetime |  | End date |
| `info_bits` | integer |  | VAT flag specific to France |
| `fk_code_ventilation` | integer |  | Ledger account the line is bound to |
| `special_code` | integer |  | Special line code |
| `rang` | integer |  | Line position |
| `import_key` | varchar | 14 | Import ID |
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
| `fk_facture_fourn` | [`llx_facture_fourn`](#llx_facture_fourn) | matches rowid |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | matches rowid |
| `fk_remise_except` | [`llx_societe_remise_except`](01-cari.md#llx_societe_remise_except) | matches rowid |
| `fk_code_ventilation` | [`llx_accounting_account`](09-muhasebe.md#llx_accounting_account) | matches rowid |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | matches rowid |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | matches rowid |

## llx_facture_fourn_rec

Recurring vendor invoice templates

> Extra fields are in `llx_facture_fourn_rec_extrafields`; join with `fk_object = rowid`.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `titre` | varchar | 200 | Title |
| `ref_supplier` | varchar | 180 | Vendor's reference |
| `entity` | integer |  | Company number (multi-company use) |
| `subtype` | smallint |  | Subtype |
| `fk_soc` | integer |  | Third party |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `suspended` | integer |  | Is suspended? |
| `libelle` | varchar | 255 | Name |
| `amount` | double | 24,8 | Amount |
| `remise` | real |  | Total discount |
| `vat_src_code` | varchar | 10 | VAT rate code |
| `localtax1` | double | 24,8 | Local tax 1 |
| `localtax2` | double | 24,8 | Local tax 2 |
| `total_ht` | double | 24,8 | Total excluding VAT |
| `total_tva` | double | 24,8 | Total VAT |
| `total_ttc` | double | 24,8 | Total including VAT |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `fk_projet` | integer |  | Project |
| `fk_account` | integer |  | Bank account |
| `fk_cond_reglement` | integer |  | Payment term |
| `fk_mode_reglement` | integer |  | Payment method |
| `date_lim_reglement` | date |  | Payment due date |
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
| `date_when` | datetime |  | Next generation date |
| `date_last_gen` | datetime |  | Last generation date |
| `nb_gen_done` | integer |  | Number of documents generated |
| `nb_gen_max` | integer |  | Maximum number of documents to generate |
| `auto_validate` | integer |  | Validate the generated document? |
| `generate_pdf` | integer |  | Generate a PDF? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |
| `fk_account` | [`llx_bank_account`](08-banka.md#llx_bank_account) | matches rowid |
| `fk_cond_reglement` | [`llx_c_payment_term`](19-sozluk.md#llx_c_payment_term) | matches rowid |
| `fk_mode_reglement` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | matches id |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | matches rowid |

## llx_facture_fourn_det_rec

Lines of a recurring vendor invoice template

> Extra fields are in `llx_facture_fourn_det_rec_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_facture_fourn` | integer |  | Recurring vendor invoice template number |
| `fk_parent_line` | integer |  | Parent line |
| `fk_product` | integer |  | Product |
| `ref` | varchar | 50 | Reference number |
| `label` | varchar | 255 | Name |
| `description` | text |  | Description |
| `pu_ht` | double | 24,8 | Unit price excluding VAT |
| `pu_ttc` | double | 24,8 | Unit price including VAT |
| `qty` | real |  | Quantity |
| `remise_percent` | real |  | Discount percentage |
| `fk_remise_except` | integer |  | Discount applied |
| `vat_src_code` | varchar | 10 | VAT rate code |
| `tva_tx` | double | 7,4 | VAT rate |
| `localtax1_tx` | double | 7,4 | Local tax 1 rate |
| `localtax1_type` | varchar | 10 | Local tax 1 type |
| `localtax2_tx` | double | 7,4 | Local tax 2 rate |
| `localtax2_type` | varchar | 10 | Local tax 2 type |
| `total_ht` | double | 24,8 | Total excluding VAT |
| `total_tva` | double | 24,8 | Total VAT |
| `total_localtax1` | double | 24,8 | Total local tax 1 |
| `total_localtax2` | double | 24,8 | Total local tax 2 |
| `total_ttc` | double | 24,8 | Total including VAT |
| `product_type` | integer |  | Line type (0 product, 1 service) |
| `date_start` | integer |  | Start date |
| `date_end` | integer |  | End date |
| `info_bits` | integer |  | VAT flag specific to France |
| `special_code` | integer |  | Special line code |
| `rang` | integer |  | Line position |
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
| `fk_facture_fourn` | [`llx_facture_fourn_rec`](#llx_facture_fourn_rec) | matches rowid |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | matches rowid |
| `fk_remise_except` | [`llx_societe_remise_except`](01-cari.md#llx_societe_remise_except) | matches rowid |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | matches rowid |

## llx_paiementfourn

Vendor payments

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `ref` | varchar | 30 | Reference number |
| `entity` | integer |  | Company number (multi-company use) |
| `tms` | timestamp |  | Last change time |
| `datec` | datetime |  | Creation time |
| `datep` | datetime |  | Payment date |
| `amount` | double | 24,8 | Amount |
| `multicurrency_amount` | double | 24,8 | Amount (document currency) |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `fk_paiement` | integer |  | Payment method |
| `num_paiement` | varchar | 50 | Payment or cheque number |
| `note` | text |  | Note |
| `fk_bank` | integer |  | Bank movement |
| `statut` | smallint |  | Status |
| `model_pdf` | varchar | 255 | PDF template |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_paiement` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | matches id |
| `fk_bank` | [`llx_bank`](08-banka.md#llx_bank) | matches rowid |

## llx_paiementfourn_facturefourn

Allocation of a payment to vendor invoices

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_paiementfourn` | integer |  | Vendor payment |
| `fk_facturefourn` | integer |  | Vendor invoice |
| `amount` | double | 24,8 | Amount |
| `multicurrency_code` | varchar | 3 | Currency of the document |
| `multicurrency_tx` | double | 24,8 | Exchange rate at document time |
| `multicurrency_amount` | double | 24,8 | Amount (document currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_paiementfourn` | [`llx_paiementfourn`](#llx_paiementfourn) | matches rowid |
| `fk_facturefourn` | [`llx_facture_fourn`](#llx_facture_fourn) | matches rowid |
