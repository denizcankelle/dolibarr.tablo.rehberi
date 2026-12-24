# Shipping and Delivery

[← Home](../README.md) · [Türkçe](../../moduller/05-sevkiyat.md) · 6 tables

| Table | Description |
|---|---|
| [`llx_expedition`](#llx_expedition) | Shipments |
| [`llx_expeditiondet`](#llx_expeditiondet) | Shipment lines |
| [`llx_expeditiondet_batch`](#llx_expeditiondet_batch) | Lots and serial numbers of a shipment line |
| [`llx_expedition_package`](#llx_expedition_package) | Packages of a shipment |
| [`llx_delivery`](#llx_delivery) | Delivery receipts |
| [`llx_deliverydet`](#llx_deliverydet) | Delivery receipt lines |

## llx_expedition

Shipments

> Extra fields are in `llx_expedition_extrafields`; join with `fk_object = rowid`.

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
| `ref_ext` | varchar | 255 | Reference in an external system |
| `ref_customer` | varchar | 255 | Customer's reference |
| `date_creation` | datetime |  | Creation time |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `date_valid` | datetime |  | Validation date |
| `fk_user_valid` | integer |  | User who validated it |
| `date_delivery` | datetime |  | Planned delivery date |
| `date_expedition` | datetime |  | Shipping date |
| `fk_address` | integer |  | Address |
| `fk_shipping_method` | integer |  | Shipping method |
| `tracking_number` | varchar | 50 | Tracking number |
| `fk_statut` | smallint |  | Status (-1 cancelled, 0 draft, 1 validated, 2 closed, 3 in progress) |
| `billed` | smallint |  | Is billed? |
| `height` | float |  | Height |
| `width` | float |  | Width |
| `size_units` | integer |  | Size unit |
| `size` | float |  | Size |
| `weight_units` | integer |  | Weight unit |
| `weight` | float |  | Weight |
| `signed_status` | smallint |  | Signature status |
| `online_sign_ip` | varchar | 48 | IP address of the online signature |
| `online_sign_name` | varchar | 64 | Name of the online signer |
| `note_private` | text |  | Private note |
| `note_public` | text |  | Public note |
| `model_pdf` | varchar | 255 | PDF template |
| `last_main_doc` | varchar | 255 | Last generated document file |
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

## llx_expeditiondet

Shipment lines

> Extra fields are in `llx_expeditiondet_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_expedition` | integer |  | Shipment number |
| `fk_element` | integer |  | Number of the linked record |
| `fk_elementdet` | integer |  | Line of the source document |
| `element_type` | varchar | 50 | Type of the linked record |
| `fk_product` | integer |  | Product |
| `fk_parent` | integer |  | Number of the parent record |
| `qty` | real |  | Quantity |
| `fk_unit` | integer |  | Unit of measure |
| `fk_entrepot` | integer |  | Warehouse |
| `description` | text |  | Description |
| `rang` | integer |  | Line position |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_expedition` | [`llx_expedition`](#llx_expedition) | matches rowid |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | matches rowid |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | matches rowid |
| `fk_entrepot` | [`llx_entrepot`](03-stok.md#llx_entrepot) | matches rowid |

## llx_expeditiondet_batch

Lots and serial numbers of a shipment line

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_expeditiondet` | int |  | Shipment line |
| `eatby` | date |  | Best-before date |
| `sellby` | date |  | Sell-by date |
| `batch` | varchar | 128 | Lot or serial number |
| `qty` | double |  | Quantity |
| `fk_origin_stock` | integer |  | Stock record the lot was taken from |
| `fk_warehouse` | integer |  | Warehouse |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_expeditiondet` | [`llx_expeditiondet`](#llx_expeditiondet) | matches rowid |
| `fk_origin_stock` | [`llx_product_batch`](03-stok.md#llx_product_batch) | matches rowid |
| `fk_warehouse` | [`llx_entrepot`](03-stok.md#llx_entrepot) | matches rowid |

## llx_expedition_package

Packages of a shipment

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_expedition` | integer |  | Shipment |
| `description` | varchar | 255 | Description |
| `value` | double | 24,8 | Value |
| `fk_package_type` | integer |  | Package type |
| `height` | float |  | Height |
| `width` | float |  | Width |
| `size` | float |  | Size |
| `size_units` | integer |  | Size unit |
| `weight` | float |  | Weight |
| `weight_units` | integer |  | Weight unit |
| `dangerous_goods` | varchar | 20 | Dangerous goods class |
| `tail_lift` | smallint |  | Is a tail lift required? |
| `rang` | integer |  | Line position |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_expedition` | [`llx_expedition`](#llx_expedition) | matches rowid |
| `fk_package_type` | [`llx_c_shipment_package_type`](19-sozluk.md#llx_c_shipment_package_type) | matches rowid |

## llx_delivery

Delivery receipts

> Extra fields are in `llx_delivery_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `tms` | timestamp |  | Last change time |
| `ref` | varchar | 30 | Reference number |
| `entity` | integer |  | Company number (multi-company use) |
| `fk_soc` | integer |  | Third party |
| `ref_ext` | varchar | 255 | Reference in an external system |
| `ref_customer` | varchar | 255 | Customer's reference |
| `date_creation` | datetime |  | Creation time |
| `fk_user_author` | integer |  | User who created the record |
| `date_valid` | datetime |  | Validation date |
| `fk_user_valid` | integer |  | User who validated it |
| `date_delivery` | datetime |  | Planned delivery date |
| `fk_address` | integer |  | Address |
| `fk_statut` | smallint |  | Status |
| `total_ht` | double | 24,8 | Total excluding VAT |
| `note_private` | text |  | Private note |
| `note_public` | text |  | Public note |
| `model_pdf` | varchar | 255 | PDF template |
| `last_main_doc` | varchar | 255 | Last generated document file |
| `fk_incoterms` | integer |  | Incoterms |
| `location_incoterms` | varchar | 255 | Delivery place |
| `import_key` | varchar | 14 | Import ID |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_incoterms` | [`llx_c_incoterms`](19-sozluk.md#llx_c_incoterms) | matches rowid |

## llx_deliverydet

Delivery receipt lines

> Extra fields are in `llx_deliverydet_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_delivery` | integer |  | Delivery receipt |
| `fk_origin_line` | integer |  | Line of the source document |
| `fk_product` | integer |  | Product |
| `description` | text |  | Description |
| `qty` | real |  | Quantity |
| `subprice` | double | 24,8 | Unit price excluding VAT |
| `subprice_ttc` | double | 24,8 | Unit price including VAT |
| `total_ht` | double | 24,8 | Total excluding VAT |
| `rang` | integer |  | Line position |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_delivery` | [`llx_delivery`](#llx_delivery) | matches rowid |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | matches rowid |
