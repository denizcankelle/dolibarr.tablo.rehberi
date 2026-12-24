# Products and Services

[← Home](../README.md) · [Türkçe](../../moduller/02-urun.md) · 17 tables

| Table | Description |
|---|---|
| [`llx_product`](#llx_product) | Product and service cards |
| [`llx_product_lang`](#llx_product_lang) | Translations of product names and descriptions |
| [`llx_product_association`](#llx_product_association) | Components of product kits |
| [`llx_product_perentity`](#llx_product_perentity) | Ledger accounts and cost of a product by company |
| [`llx_product_price`](#llx_product_price) | Sales price history of a product |
| [`llx_product_price_by_qty`](#llx_product_price_by_qty) | Prices by quantity |
| [`llx_product_pricerules`](#llx_product_pricerules) | Rules for calculating price levels |
| [`llx_product_customer_price`](#llx_product_customer_price) | Customer-specific prices |
| [`llx_product_customer_price_log`](#llx_product_customer_price_log) | History of customer-specific prices |
| [`llx_product_fournisseur_price`](#llx_product_fournisseur_price) | Vendor prices |
| [`llx_product_fournisseur_price_log`](#llx_product_fournisseur_price_log) | History of vendor prices |
| [`llx_product_thirdparty`](#llx_product_thirdparty) | Relations between products and third parties |
| [`llx_product_attribute`](#llx_product_attribute) | Variant attributes (colour, size and so on) |
| [`llx_product_attribute_value`](#llx_product_attribute_value) | Values of a variant attribute |
| [`llx_product_attribute_combination`](#llx_product_attribute_combination) | Product variants |
| [`llx_product_attribute_combination2val`](#llx_product_attribute_combination2val) | Attribute values of a variant |
| [`llx_product_attribute_combination_price_level`](#llx_product_attribute_combination_price_level) | Price level differences of a variant |

## llx_product

Product and service cards

> Extra fields are in `llx_product_extrafields`; join with `fk_object = rowid`.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `ref` | varchar | 128 | Reference number |
| `entity` | integer |  | Company number (multi-company use) |
| `ref_ext` | varchar | 128 | Reference in an external system |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_parent` | integer |  | Number of the parent record |
| `label` | varchar | 255 | Name |
| `description` | text |  | Description |
| `note_public` | mediumtext |  | Public note |
| `note` | mediumtext |  | Note |
| `customcode` | varchar | 32 | Customs code |
| `fk_country` | integer |  | Country |
| `fk_state` | integer |  | Province or state |
| `price` | double | 24,8 | Price |
| `price_ttc` | double | 24,8 | Price including VAT |
| `price_min` | double | 24,8 | Minimum sales price (excluding VAT) |
| `price_min_ttc` | double | 24,8 | Minimum sales price (including VAT) |
| `price_base_type` | varchar | 3 | Price basis (`HT` excluding VAT, `TTC` including VAT) |
| `price_label` | varchar | 255 | Price label |
| `cost_price` | double | 24,8 | Cost price |
| `default_vat_code` | varchar | 10 | Default VAT code |
| `tva_tx` | double | 7,4 | VAT rate |
| `recuperableonly` | integer |  | VAT flag specific to France |
| `localtax1_tx` | double | 7,4 | Local tax 1 rate |
| `localtax1_type` | varchar | 10 | Local tax 1 type |
| `localtax2_tx` | double | 7,4 | Local tax 2 rate |
| `localtax2_type` | varchar | 10 | Local tax 2 type |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `tosell` | tinyint |  | Is for sale? |
| `tobuy` | tinyint |  | Is for purchase? |
| `tobatch` | tinyint |  | Lot or serial tracking (0 none, 1 lot, 2 serial) |
| `batch_mask` | varchar | 32 | Lot or serial number pattern |
| `fk_product_type` | integer |  | Type (0 product, 1 service) |
| `duration` | varchar | 6 | Duration of the service |
| `seuil_stock_alerte` | float |  | Stock alert level |
| `url` | varchar | 255 | Web address |
| `barcode` | varchar | 180 | Barcode |
| `fk_barcode_type` | integer |  | Barcode type |
| `accountancy_code_sell` | varchar | 32 | Sales ledger account |
| `accountancy_code_sell_intra` | varchar | 32 | Intra-EU sales ledger account |
| `accountancy_code_sell_export` | varchar | 32 | Export sales ledger account |
| `accountancy_code_buy` | varchar | 32 | Purchase ledger account |
| `accountancy_code_buy_intra` | varchar | 32 | Intra-EU purchase ledger account |
| `accountancy_code_buy_export` | varchar | 32 | Import ledger account |
| `partnumber` | varchar | 32 | Part number |
| `net_measure` | float |  | Net measure |
| `net_measure_units` | tinyint |  | Net measure unit |
| `weight` | float |  | Weight |
| `weight_units` | tinyint |  | Weight unit |
| `length` | float |  | Length |
| `length_units` | tinyint |  | Length unit |
| `width` | float |  | Width |
| `width_units` | tinyint |  | Width unit |
| `height` | float |  | Height |
| `height_units` | tinyint |  | Height unit |
| `surface` | float |  | Surface area |
| `surface_units` | tinyint |  | Surface unit |
| `volume` | float |  | Volume |
| `volume_units` | tinyint |  | Volume unit |
| `stockable_product` | integer |  | Is stock tracked? |
| `stock` | real |  | Total stock on hand (calculated and stored) |
| `pmp` | double | 24,8 | Weighted average cost |
| `fk_default_warehouse` | integer |  | Default warehouse |
| `fk_default_bom` | integer |  | Default bill of materials |
| `fk_default_workstation` | integer |  | Default workstation |
| `canvas` | varchar | 32 | Custom form name |
| `finished` | tinyint |  | Nature of the product (0 raw material, 1 finished) |
| `lifetime` | integer |  | Lifetime |
| `qc_frequency` | integer |  | Quality control frequency |
| `hidden` | tinyint |  | Is hidden? |
| `import_key` | varchar | 14 | Import ID |
| `model_pdf` | varchar | 255 | PDF template |
| `fk_price_expression` | integer |  | Price formula |
| `desiredstock` | float |  | Desired stock |
| `fk_unit` | integer |  | Unit of measure |
| `fk_project` | integer |  | Project |
| `mandatory_period` | tinyint |  | Is a period required? |
| `last_main_doc` | varchar | 255 | Last generated document file |
| `packaging` | float | 24,8 | Packaging quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_country` | [`llx_c_country`](19-sozluk.md#llx_c_country) | matches rowid |
| `fk_state` | [`llx_c_departements`](19-sozluk.md#llx_c_departements) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_barcode_type` | [`llx_c_barcode_type`](19-sozluk.md#llx_c_barcode_type) | matches rowid |
| `fk_default_warehouse` | [`llx_entrepot`](03-stok.md#llx_entrepot) | matches rowid |
| `fk_default_bom` | [`llx_bom_bom`](12-uretim.md#llx_bom_bom) | matches rowid |
| `fk_default_workstation` | [`llx_workstation_workstation`](12-uretim.md#llx_workstation_workstation) | matches rowid |
| `finished` | [`llx_c_product_nature`](19-sozluk.md#llx_c_product_nature) | matches code |
| `fk_price_expression` | [`llx_c_price_expression`](19-sozluk.md#llx_c_price_expression) | matches rowid |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | matches rowid |
| `fk_project` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |

## llx_product_lang

Translations of product names and descriptions

> Extra fields are in `llx_product_lang_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_product` | integer |  | Product |
| `lang` | varchar | 5 | Language |
| `label` | varchar | 255 | Name |
| `description` | text |  | Description |
| `note` | mediumtext |  | Note |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_product` | [`llx_product`](#llx_product) | matches rowid |

## llx_product_association

Components of product kits

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_product_pere` | integer |  | Parent product (kit) |
| `fk_product_fils` | integer |  | Component product |
| `qty` | double |  | Quantity |
| `incdec` | integer |  | Move stock together with the parent product? |
| `rang` | integer |  | Line position |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_product_pere` | [`llx_product`](#llx_product) | matches rowid |
| `fk_product_fils` | [`llx_product`](#llx_product) | matches rowid |

## llx_product_perentity

Ledger accounts and cost of a product by company

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_product` | integer |  | Product |
| `entity` | integer |  | Company number (multi-company use) |
| `accountancy_code_sell` | varchar | 32 | Sales ledger account |
| `accountancy_code_sell_intra` | varchar | 32 | Intra-EU sales ledger account |
| `accountancy_code_sell_export` | varchar | 32 | Export sales ledger account |
| `accountancy_code_buy` | varchar | 32 | Purchase ledger account |
| `accountancy_code_buy_intra` | varchar | 32 | Intra-EU purchase ledger account |
| `accountancy_code_buy_export` | varchar | 32 | Import ledger account |
| `pmp` | double | 24,8 | Weighted average cost |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_product` | [`llx_product`](#llx_product) | matches rowid |

## llx_product_price

Sales price history of a product

> Extra fields are in `llx_product_price_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `tms` | timestamp |  | Last change time |
| `fk_product` | integer |  | Product |
| `date_price` | datetime |  | Date the price takes effect |
| `price_level` | smallint |  | Price level |
| `price` | double | 24,8 | Price |
| `price_ttc` | double | 24,8 | Price including VAT |
| `price_min` | double | 24,8 | Minimum sales price (excluding VAT) |
| `price_min_ttc` | double | 24,8 | Minimum sales price (including VAT) |
| `price_base_type` | varchar | 3 | Price basis (`HT` excluding VAT, `TTC` including VAT) |
| `default_vat_code` | varchar | 10 | Default VAT code |
| `tva_tx` | double | 7,4 | VAT rate |
| `recuperableonly` | integer |  | VAT flag specific to France |
| `localtax1_tx` | double | 7,4 | Local tax 1 rate |
| `localtax1_type` | varchar | 10 | Local tax 1 type |
| `localtax2_tx` | double | 7,4 | Local tax 2 rate |
| `localtax2_type` | varchar | 10 | Local tax 2 type |
| `fk_user_author` | integer |  | User who created the record |
| `price_label` | varchar | 255 | Price label |
| `tosell` | tinyint |  | Is for sale? |
| `price_by_qty` | integer |  | Has prices by quantity? |
| `fk_price_expression` | integer |  | Price formula |
| `import_key` | varchar | 14 | Import ID |
| `fk_multicurrency` | integer |  | Currency |
| `multicurrency_code` | varchar | 3 | Currency of the document |
| `multicurrency_tx` | double | 24,8 | Exchange rate at document time |
| `multicurrency_price` | double | 24,8 | Price (foreign currency) |
| `multicurrency_price_ttc` | double | 24,8 | Price including VAT (foreign currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_product` | [`llx_product`](#llx_product) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_price_expression` | [`llx_c_price_expression`](19-sozluk.md#llx_c_price_expression) | matches rowid |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | matches rowid |

## llx_product_price_by_qty

Prices by quantity

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_product_price` | integer |  | Product price |
| `price` | double | 24,8 | Price |
| `price_base_type` | varchar | 3 | Price basis (`HT` excluding VAT, `TTC` including VAT) |
| `quantity` | double |  | Quantity |
| `remise_percent` | double |  | Discount percentage |
| `remise` | double |  | Total discount |
| `unitprice` | double | 24,8 | Unit price |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `fk_multicurrency` | integer |  | Currency |
| `multicurrency_code` | varchar | 3 | Currency of the document |
| `multicurrency_tx` | double | 24,8 | Exchange rate at document time |
| `multicurrency_price` | double | 24,8 | Price (foreign currency) |
| `multicurrency_price_ttc` | double | 24,8 | Price including VAT (foreign currency) |
| `tms` | timestamp |  | Last change time |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_product_price` | [`llx_product_price`](#llx_product_price) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | matches rowid |

## llx_product_pricerules

Rules for calculating price levels

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `level` | integer |  | Source price level |
| `fk_level` | integer |  | Calculated price level |
| `var_percent` | real |  | Price difference percentage |
| `var_min_percent` | real |  | Minimum price difference percentage |

## llx_product_customer_price

Customer-specific prices

> Extra fields are in `llx_product_customer_price_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_product` | integer |  | Product |
| `fk_soc` | integer |  | Third party |
| `ref_customer` | varchar | 128 | Customer's reference |
| `date_begin` | date |  | Start date |
| `date_end` | date |  | End date |
| `price` | double | 24,8 | Price |
| `price_ttc` | double | 24,8 | Price including VAT |
| `price_min` | double | 24,8 | Minimum sales price (excluding VAT) |
| `price_min_ttc` | double | 24,8 | Minimum sales price (including VAT) |
| `price_base_type` | varchar | 3 | Price basis (`HT` excluding VAT, `TTC` including VAT) |
| `default_vat_code` | varchar | 10 | Default VAT code |
| `tva_tx` | double | 7,4 | VAT rate |
| `recuperableonly` | integer |  | VAT flag specific to France |
| `localtax1_tx` | varchar | 20 | Local tax 1 rate |
| `localtax1_type` | varchar | 10 | Local tax 1 type |
| `localtax2_tx` | varchar | 20 | Local tax 2 rate |
| `localtax2_type` | varchar | 10 | Local tax 2 type |
| `discount_percent` | real |  | Discount percentage |
| `fk_user` | integer |  | User |
| `price_label` | varchar | 255 | Price label |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_product` | [`llx_product`](#llx_product) | matches rowid |
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_product_customer_price_log

History of customer-specific prices

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `datec` | datetime |  | Creation time |
| `fk_product` | integer |  | Product |
| `fk_soc` | integer |  | Third party |
| `ref_customer` | varchar | 30 | Customer's reference |
| `date_begin` | date |  | Start date |
| `date_end` | date |  | End date |
| `price` | double | 24,8 | Price |
| `price_ttc` | double | 24,8 | Price including VAT |
| `price_min` | double | 24,8 | Minimum sales price (excluding VAT) |
| `price_min_ttc` | double | 24,8 | Minimum sales price (including VAT) |
| `price_base_type` | varchar | 3 | Price basis (`HT` excluding VAT, `TTC` including VAT) |
| `default_vat_code` | varchar | 10 | Default VAT code |
| `tva_tx` | double | 7,4 | VAT rate |
| `recuperableonly` | integer |  | VAT flag specific to France |
| `localtax1_tx` | varchar | 20 | Local tax 1 rate |
| `localtax1_type` | varchar | 10 | Local tax 1 type |
| `localtax2_tx` | varchar | 20 | Local tax 2 rate |
| `localtax2_type` | varchar | 10 | Local tax 2 type |
| `discount_percent` | real |  | Discount percentage |
| `fk_user` | integer |  | User |
| `price_label` | varchar | 255 | Price label |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_product` | [`llx_product`](#llx_product) | matches rowid |
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_product_fournisseur_price

Vendor prices

> Extra fields are in `llx_product_fournisseur_price_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_product` | integer |  | Product |
| `fk_soc` | integer |  | Third party |
| `ref_fourn` | varchar | 128 | Vendor's product code |
| `desc_fourn` | text |  | Vendor's product description |
| `fk_availability` | integer |  | Delivery time |
| `price` | double | 24,8 | Price |
| `quantity` | double |  | Quantity |
| `remise_percent` | double |  | Discount percentage |
| `remise` | double |  | Total discount |
| `unitprice` | double | 24,8 | Unit price |
| `charges` | double | 24,8 | Extra charges |
| `default_vat_code` | varchar | 10 | Default VAT code |
| `barcode` | varchar | 180 | Barcode |
| `fk_barcode_type` | integer |  | Barcode type |
| `tva_tx` | double | 7,4 | VAT rate |
| `localtax1_tx` | double | 7,4 | Local tax 1 rate |
| `localtax1_type` | varchar | 10 | Local tax 1 type |
| `localtax2_tx` | double | 7,4 | Local tax 2 rate |
| `localtax2_type` | varchar | 10 | Local tax 2 type |
| `info_bits` | integer |  | VAT flag specific to France |
| `fk_user` | integer |  | User |
| `fk_supplier_price_expression` | integer |  | Vendor price formula |
| `delivery_time_days` | integer |  | Delivery time in days |
| `supplier_reputation` | varchar | 10 | Vendor reputation |
| `packaging` | real |  | Packaging quantity |
| `fk_multicurrency` | integer |  | Currency |
| `multicurrency_code` | varchar | 3 | Currency of the document |
| `multicurrency_tx` | double | 24,8 | Exchange rate at document time |
| `multicurrency_unitprice` | double | 24,8 | Unit price (foreign currency) |
| `multicurrency_price` | double | 24,8 | Price (foreign currency) |
| `import_key` | varchar | 14 | Import ID |
| `status` | integer |  | Status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_product` | [`llx_product`](#llx_product) | matches rowid |
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `fk_availability` | [`llx_c_availability`](19-sozluk.md#llx_c_availability) | matches rowid |
| `fk_barcode_type` | [`llx_c_barcode_type`](19-sozluk.md#llx_c_barcode_type) | matches rowid |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_supplier_price_expression` | [`llx_c_price_expression`](19-sozluk.md#llx_c_price_expression) | matches rowid |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | matches rowid |

## llx_product_fournisseur_price_log

History of vendor prices

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `datec` | datetime |  | Creation time |
| `fk_product_fournisseur` | integer |  | Number of the vendor price |
| `price` | double | 24,8 | Price |
| `quantity` | double |  | Quantity |
| `fk_user` | integer |  | User |
| `fk_multicurrency` | integer |  | Currency |
| `multicurrency_code` | varchar | 3 | Currency of the document |
| `multicurrency_tx` | double | 24,8 | Exchange rate at document time |
| `multicurrency_unitprice` | double | 24,8 | Unit price (foreign currency) |
| `multicurrency_price` | double | 24,8 | Price (foreign currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | matches rowid |

## llx_product_thirdparty

Relations between products and third parties

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_product` | integer |  | Product |
| `fk_soc` | integer |  | Third party |
| `fk_product_thirdparty_relation_type` | integer |  | Number of the relation type |
| `date_start` | datetime |  | Start date |
| `date_end` | datetime |  | End date |
| `fk_project` | integer |  | Project |
| `description` | text |  | Description |
| `note_public` | text |  | Public note |
| `note_private` | text |  | Private note |
| `date_creation` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `last_main_doc` | varchar | 255 | Last generated document file |
| `import_key` | varchar | 14 | Import ID |
| `model_pdf` | varchar | 255 | PDF template |
| `status` | integer |  | Status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_product` | [`llx_product`](#llx_product) | matches rowid |
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `fk_project` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_product_attribute

Variant attributes (colour, size and so on)

> Extra fields are in `llx_product_attribute_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `ref` | varchar | 255 | Reference number |
| `ref_ext` | varchar | 255 | Reference in an external system |
| `label` | varchar | 255 | Name |
| `position` | integer |  | Position |
| `entity` | integer |  | Company number (multi-company use) |

## llx_product_attribute_value

Values of a variant attribute

> Extra fields are in `llx_product_attribute_value_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_product_attribute` | integer |  | Variant attribute |
| `ref` | varchar | 180 | Reference number |
| `value` | varchar | 255 | Value |
| `entity` | integer |  | Company number (multi-company use) |
| `position` | integer |  | Position |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_product_attribute` | [`llx_product_attribute`](#llx_product_attribute) | matches rowid |

## llx_product_attribute_combination

Product variants

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_product_parent` | integer |  | Parent product |
| `fk_product_child` | integer |  | Variant product |
| `variation_price` | double | 24,8 | Price difference |
| `variation_price_percentage` | integer |  | Is the price difference a percentage? |
| `variation_weight` | real |  | Weight difference |
| `entity` | integer |  | Company number (multi-company use) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_product_parent` | [`llx_product`](#llx_product) | matches rowid |
| `fk_product_child` | [`llx_product`](#llx_product) | matches rowid |

## llx_product_attribute_combination2val

Attribute values of a variant

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | int |  | Record number (primary key) |
| `fk_prod_combination` | int |  | Product variant |
| `fk_prod_attr` | int |  | Variant attribute |
| `fk_prod_attr_val` | int |  | Value of the variant attribute |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_prod_combination` | [`llx_product_attribute_combination`](#llx_product_attribute_combination) | matches rowid |
| `fk_prod_attr` | [`llx_product_attribute`](#llx_product_attribute) | matches rowid |
| `fk_prod_attr_val` | [`llx_product_attribute_value`](#llx_product_attribute_value) | matches rowid |

## llx_product_attribute_combination_price_level

Price level differences of a variant

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_product_attribute_combination` | integer |  | Product variant |
| `fk_price_level` | integer |  | Price level |
| `variation_price` | double | 24,8 | Price difference |
| `variation_price_percentage` | integer |  | Is the price difference a percentage? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_product_attribute_combination` | [`llx_product_attribute_combination`](#llx_product_attribute_combination) | matches rowid |
