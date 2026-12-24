# Stock and Warehouses

[← Home](../README.md) · [Türkçe](../../moduller/03-stok.md) · 10 tables

| Table | Description |
|---|---|
| [`llx_entrepot`](#llx_entrepot) | Warehouses |
| [`llx_product_stock`](#llx_product_stock) | Quantity of a product in a warehouse |
| [`llx_product_batch`](#llx_product_batch) | Stock quantity by lot or serial number |
| [`llx_product_lot`](#llx_product_lot) | Lots and serial numbers |
| [`llx_product_warehouse_properties`](#llx_product_warehouse_properties) | Alert and desired stock of a product by warehouse |
| [`llx_stock_mouvement`](#llx_stock_mouvement) | Stock movements |
| [`llx_stocktransfer_stocktransfer`](#llx_stocktransfer_stocktransfer) | Stock transfers |
| [`llx_stocktransfer_stocktransferline`](#llx_stocktransfer_stocktransferline) | Lines of a stock transfer |
| [`llx_inventory`](#llx_inventory) | Stock counts |
| [`llx_inventorydet`](#llx_inventorydet) | Lines of a stock count |

## llx_entrepot

Warehouses

> Extra fields are in `llx_entrepot_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `ref` | varchar | 255 | Reference number |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `entity` | integer |  | Company number (multi-company use) |
| `fk_project` | integer |  | Project |
| `description` | text |  | Description |
| `lieu` | varchar | 64 | Short name of the location |
| `address` | varchar | 255 | Address |
| `zip` | varchar | 10 | Postcode |
| `town` | varchar | 50 | Town |
| `fk_departement` | integer |  | Province or state |
| `fk_pays` | integer |  | Country |
| `phone` | varchar | 30 | Phone |
| `fax` | varchar | 30 | Fax |
| `barcode` | varchar | 180 | Barcode |
| `fk_barcode_type` | integer |  | Barcode type |
| `warehouse_usage` | integer |  | Use of the warehouse |
| `statut` | tinyint |  | Status (0 closed, 1 open, 2 open for internal movements only) |
| `fk_user_author` | integer |  | User who created the record |
| `model_pdf` | varchar | 255 | PDF template |
| `import_key` | varchar | 14 | Import ID |
| `fk_parent` | integer |  | Number of the parent record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_project` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |
| `fk_departement` | [`llx_c_departements`](19-sozluk.md#llx_c_departements) | matches rowid |
| `fk_pays` | [`llx_c_country`](19-sozluk.md#llx_c_country) | matches rowid |
| `fk_barcode_type` | [`llx_c_barcode_type`](19-sozluk.md#llx_c_barcode_type) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_product_stock

Quantity of a product in a warehouse

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `tms` | timestamp |  | Last change time |
| `fk_product` | integer |  | Product |
| `fk_entrepot` | integer |  | Warehouse |
| `reel` | real |  | Physical quantity on hand |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | matches rowid |
| `fk_entrepot` | [`llx_entrepot`](#llx_entrepot) | matches rowid |

## llx_product_batch

Stock quantity by lot or serial number

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `tms` | timestamp |  | Last change time |
| `fk_product_stock` | integer |  | Stock record in the warehouse |
| `eatby` | datetime |  | Best-before date |
| `sellby` | datetime |  | Sell-by date |
| `batch` | varchar | 128 | Lot or serial number |
| `qty` | double |  | Quantity |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_product_stock` | [`llx_product_stock`](#llx_product_stock) | matches rowid |

## llx_product_lot

Lots and serial numbers

> Extra fields are in `llx_product_lot_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `fk_product` | integer |  | Product |
| `batch` | varchar | 128 | Lot or serial number |
| `note_public` | text |  | Public note |
| `note_private` | text |  | Private note |
| `eatby` | date |  | Best-before date |
| `sellby` | date |  | Sell-by date |
| `eol_date` | datetime |  | End of life date |
| `manufacturing_date` | datetime |  | Manufacturing date |
| `scrapping_date` | datetime |  | Scrapping date |
| `qc_frequency` | integer |  | Quality control frequency |
| `lifetime` | integer |  | Lifetime |
| `barcode` | varchar | 180 | Barcode |
| `fk_barcode_type` | integer |  | Barcode type |
| `model_pdf` | varchar | 255 | PDF template |
| `last_main_doc` | varchar | 255 | Last generated document file |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `import_key` | integer |  | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | matches rowid |
| `fk_barcode_type` | [`llx_c_barcode_type`](19-sozluk.md#llx_c_barcode_type) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_product_warehouse_properties

Alert and desired stock of a product by warehouse

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `tms` | timestamp |  | Last change time |
| `fk_product` | integer |  | Product |
| `fk_entrepot` | integer |  | Warehouse |
| `seuil_stock_alerte` | float |  | Stock alert level |
| `desiredstock` | float |  | Desired stock |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | matches rowid |
| `fk_entrepot` | [`llx_entrepot`](#llx_entrepot) | matches rowid |

## llx_stock_mouvement

Stock movements

> Extra fields are in `llx_stock_mouvement_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `tms` | timestamp |  | Last change time |
| `datem` | datetime |  | Movement time |
| `fk_product` | integer |  | Product |
| `batch` | varchar | 128 | Lot or serial number |
| `eatby` | date |  | Best-before date |
| `sellby` | date |  | Sell-by date |
| `fk_entrepot` | integer |  | Warehouse |
| `value` | real |  | Movement quantity (receipts positive, issues negative) |
| `price` | double | 24,8 | Weighted average cost at the time of the movement |
| `type_mouvement` | smallint |  | Movement type (0 manual in, 1 manual out, 2 out, 3 in) |
| `fk_user_author` | integer |  | User who created the record |
| `label` | varchar | 255 | Name |
| `inventorycode` | varchar | 128 | Movement or count code |
| `fk_project` | integer |  | Project |
| `fk_origin` | integer |  | Number of the source record |
| `origintype` | varchar | 64 | Type of the source record |
| `model_pdf` | varchar | 255 | PDF template |
| `fk_projet` | integer |  | Project |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | matches rowid |
| `fk_entrepot` | [`llx_entrepot`](#llx_entrepot) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_project` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |

## llx_stocktransfer_stocktransfer

Stock transfers

> Extra fields are in `llx_stocktransfer_stocktransfer_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `ref` | varchar | 128 | Reference number |
| `label` | varchar | 255 | Name |
| `fk_soc` | integer |  | Third party |
| `fk_project` | integer |  | Project |
| `fk_warehouse_source` | integer |  | Source warehouse |
| `fk_warehouse_destination` | integer |  | Destination warehouse |
| `description` | text |  | Description |
| `note_public` | text |  | Public note |
| `note_private` | text |  | Private note |
| `tms` | timestamp |  | Last change time |
| `date_creation` | datetime |  | Creation time |
| `date_prevue_depart` | date |  | Planned departure date |
| `date_reelle_depart` | date |  | Actual departure date |
| `date_prevue_arrivee` | date |  | Planned arrival date |
| `date_reelle_arrivee` | date |  | Actual arrival date |
| `lead_time_for_warning` | integer |  | Warning lead time in days |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `import_key` | varchar | 14 | Import ID |
| `model_pdf` | varchar | 255 | PDF template |
| `last_main_doc` | varchar | 255 | Last generated document file |
| `status` | smallint |  | Status |
| `fk_incoterms` | integer |  | Incoterms |
| `location_incoterms` | varchar | 255 | Delivery place |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `fk_project` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |
| `fk_warehouse_source` | [`llx_entrepot`](#llx_entrepot) | matches rowid |
| `fk_warehouse_destination` | [`llx_entrepot`](#llx_entrepot) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_incoterms` | [`llx_c_incoterms`](19-sozluk.md#llx_c_incoterms) | matches rowid |

## llx_stocktransfer_stocktransferline

Lines of a stock transfer

> Extra fields are in `llx_stocktransfer_stocktransferline_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `amount` | double |  | Amount |
| `qty` | real |  | Quantity |
| `fk_warehouse_source` | integer |  | Source warehouse |
| `fk_warehouse_destination` | integer |  | Destination warehouse |
| `fk_stocktransfer` | integer |  | Stock transfer |
| `fk_product` | integer |  | Product |
| `batch` | varchar | 128 | Lot or serial number |
| `pmp` | double |  | Weighted average cost |
| `rang` | integer |  | Line position |
| `fk_parent_line` | integer |  | Parent line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_warehouse_source` | [`llx_entrepot`](#llx_entrepot) | matches rowid |
| `fk_warehouse_destination` | [`llx_entrepot`](#llx_entrepot) | matches rowid |
| `fk_stocktransfer` | [`llx_stocktransfer_stocktransfer`](#llx_stocktransfer_stocktransfer) | matches rowid |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | matches rowid |

## llx_inventory

Stock counts

> Extra fields are in `llx_inventory_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `ref` | varchar | 48 | Reference number |
| `date_creation` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `fk_user_valid` | integer |  | User who validated it |
| `fk_warehouse` | integer |  | Warehouse |
| `fk_product` | integer |  | Product |
| `categories_product` | varchar | 255 | Product categories to count |
| `status` | integer |  | Status |
| `title` | varchar | 255 | Title |
| `date_inventory` | datetime |  | Count date |
| `date_validation` | datetime |  | Validation date |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_warehouse` | [`llx_entrepot`](#llx_entrepot) | matches rowid |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | matches rowid |

## llx_inventorydet

Lines of a stock count

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_inventory` | integer |  | Stock count |
| `fk_warehouse` | integer |  | Warehouse |
| `fk_product` | integer |  | Product |
| `batch` | varchar | 128 | Lot or serial number |
| `qty_stock` | double |  | Quantity in the system |
| `qty_view` | double |  | Counted quantity |
| `qty_regulated` | double |  | Corrected quantity |
| `pmp_real` | double |  | Actual average cost |
| `pmp_expected` | double |  | Expected average cost |
| `fk_movement` | integer |  | Stock movement |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_inventory` | [`llx_inventory`](#llx_inventory) | matches rowid |
| `fk_warehouse` | [`llx_entrepot`](#llx_entrepot) | matches rowid |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | matches rowid |
| `fk_movement` | [`llx_stock_mouvement`](#llx_stock_mouvement) | matches rowid |
