# Manufacturing

[← Home](../README.md) · [Türkçe](../../moduller/12-uretim.md) · 7 tables

| Table | Description |
|---|---|
| [`llx_bom_bom`](#llx_bom_bom) | Bills of materials |
| [`llx_bom_bomline`](#llx_bom_bomline) | Bill of materials lines |
| [`llx_mrp_mo`](#llx_mrp_mo) | Manufacturing orders |
| [`llx_mrp_production`](#llx_mrp_production) | Material and output lines of a manufacturing order |
| [`llx_workstation_workstation`](#llx_workstation_workstation) | Workstations |
| [`llx_workstation_workstation_resource`](#llx_workstation_workstation_resource) | Resources of a workstation |
| [`llx_workstation_workstation_usergroup`](#llx_workstation_workstation_usergroup) | User groups of a workstation |

## llx_bom_bom

Bills of materials

> Extra fields are in `llx_bom_bom_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `ref` | varchar | 128 | Reference number |
| `bomtype` | integer |  | Recipe type (0 manufacture, 1 disassemble) |
| `label` | varchar | 255 | Name |
| `fk_product` | integer |  | Product |
| `description` | text |  | Description |
| `note_public` | text |  | Public note |
| `note_private` | text |  | Private note |
| `fk_warehouse` | integer |  | Warehouse |
| `qty` | double | 24,8 | Quantity |
| `efficiency` | double | 24,8 | Efficiency |
| `duration` | double | 24,8 | Duration of the service |
| `date_creation` | datetime |  | Creation time |
| `date_valid` | datetime |  | Validation date |
| `tms` | timestamp |  | Last change time |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `fk_user_valid` | integer |  | User who validated it |
| `import_key` | varchar | 14 | Import ID |
| `model_pdf` | varchar | 255 | PDF template |
| `last_main_doc` | varchar | 255 | Last generated document file |
| `status` | integer |  | Status (0 draft, 1 enabled, 9 disabled) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | matches rowid |
| `fk_warehouse` | [`llx_entrepot`](03-stok.md#llx_entrepot) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_bom_bomline

Bill of materials lines

> Extra fields are in `llx_bom_bomline_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_bom` | integer |  | Bill of materials |
| `fk_product` | integer |  | Product |
| `fk_bom_child` | integer |  | Child bill of materials |
| `tms` | timestamp |  | Last change time |
| `description` | text |  | Description |
| `import_key` | varchar | 14 | Import ID |
| `qty` | double | 24,8 | Quantity |
| `qty_frozen` | smallint |  | Is the quantity independent of the quantity produced? |
| `disable_stock_change` | smallint |  | Make no stock movement? |
| `efficiency` | double | 24,8 | Efficiency |
| `fk_unit` | integer |  | Unit of measure |
| `position` | integer |  | Position |
| `fk_default_workstation` | integer |  | Default workstation |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_bom` | [`llx_bom_bom`](#llx_bom_bom) | matches rowid |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | matches rowid |
| `fk_bom_child` | [`llx_bom_bom`](#llx_bom_bom) | matches rowid |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | matches rowid |
| `fk_default_workstation` | [`llx_workstation_workstation`](#llx_workstation_workstation) | matches rowid |

## llx_mrp_mo

Manufacturing orders

> Extra fields are in `llx_mrp_mo_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `ref` | varchar | 128 | Reference number |
| `mrptype` | integer |  | Order type (0 manufacture, 1 disassemble) |
| `label` | varchar | 255 | Name |
| `qty` | real |  | Quantity |
| `fk_warehouse` | integer |  | Warehouse |
| `fk_soc` | integer |  | Third party |
| `note_public` | text |  | Public note |
| `note_private` | text |  | Private note |
| `date_creation` | datetime |  | Creation time |
| `date_valid` | datetime |  | Validation date |
| `tms` | timestamp |  | Last change time |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `fk_user_valid` | integer |  | User who validated it |
| `import_key` | varchar | 14 | Import ID |
| `model_pdf` | varchar | 255 | PDF template |
| `status` | integer |  | Status (0 draft, 1 validated, 2 in progress, 3 produced, 9 cancelled) |
| `fk_product` | integer |  | Product |
| `date_start_planned` | datetime |  | Planned start |
| `date_end_planned` | datetime |  | Planned end |
| `fk_bom` | integer |  | Bill of materials |
| `fk_project` | integer |  | Project |
| `last_main_doc` | varchar | 255 | Last generated document file |
| `fk_parent_line` | integer |  | Parent line |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_warehouse` | [`llx_entrepot`](03-stok.md#llx_entrepot) | matches rowid |
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | matches rowid |
| `fk_bom` | [`llx_bom_bom`](#llx_bom_bom) | matches rowid |
| `fk_project` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |

## llx_mrp_production

Material and output lines of a manufacturing order

> Extra fields are in `llx_mrp_production_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_mo` | integer |  | Manufacturing order number |
| `origin_id` | integer |  | Number of the source record |
| `origin_type` | varchar | 10 | Type of the source record |
| `position` | integer |  | Position |
| `fk_product` | integer |  | Product |
| `fk_warehouse` | integer |  | Warehouse |
| `qty` | real |  | Quantity |
| `qty_frozen` | smallint |  | Is the quantity independent of the quantity produced? |
| `disable_stock_change` | smallint |  | Make no stock movement? |
| `batch` | varchar | 128 | Lot or serial number |
| `role` | varchar | 10 | Role of the line (`toconsume`, `toproduce`, `consumed`, `produced`) |
| `fk_mrp_production` | integer |  | Production line the consumption belongs to |
| `fk_stock_movement` | integer |  | Stock movement |
| `date_creation` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `import_key` | varchar | 14 | Import ID |
| `fk_default_workstation` | integer |  | Default workstation |
| `fk_unit` | integer |  | Unit of measure |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_mo` | [`llx_mrp_mo`](#llx_mrp_mo) | matches rowid |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | matches rowid |
| `fk_warehouse` | [`llx_entrepot`](03-stok.md#llx_entrepot) | matches rowid |
| `fk_stock_movement` | [`llx_stock_mouvement`](03-stok.md#llx_stock_mouvement) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_default_workstation` | [`llx_workstation_workstation`](#llx_workstation_workstation) | matches rowid |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | matches rowid |

## llx_workstation_workstation

Workstations

> Extra fields are in `llx_workstation_workstation_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `ref` | varchar | 128 | Reference number |
| `label` | varchar | 255 | Name |
| `type` | varchar | 7 | Type |
| `note_public` | text |  | Public note |
| `entity` | int |  | Company number (multi-company use) |
| `note_private` | text |  | Private note |
| `date_creation` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `import_key` | varchar | 14 | Import ID |
| `status` | smallint |  | Status |
| `nb_operators_required` | integer |  | Operators required |
| `thm_operator_estimated` | double |  | Estimated hourly labour cost |
| `thm_machine_estimated` | double |  | Estimated hourly machine cost |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_workstation_workstation_resource

Resources of a workstation

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `tms` | timestamp |  | Last change time |
| `fk_resource` | integer |  | Resource |
| `fk_workstation` | integer |  | Workstation |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_resource` | [`llx_resource`](13-proje.md#llx_resource) | matches rowid |
| `fk_workstation` | [`llx_workstation_workstation`](#llx_workstation_workstation) | matches rowid |

## llx_workstation_workstation_usergroup

User groups of a workstation

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `tms` | timestamp |  | Last change time |
| `fk_usergroup` | integer |  | User group |
| `fk_workstation` | integer |  | Workstation |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_usergroup` | [`llx_usergroup`](20-sistem.md#llx_usergroup) | matches rowid |
| `fk_workstation` | [`llx_workstation_workstation`](#llx_workstation_workstation) | matches rowid |
