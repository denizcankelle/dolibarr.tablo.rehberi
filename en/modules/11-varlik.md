# Fixed Assets

[← Home](../README.md) · [Türkçe](../../moduller/11-varlik.md) · 7 tables

| Table | Description |
|---|---|
| [`llx_asset`](#llx_asset) | Assets |
| [`llx_asset_model`](#llx_asset_model) | Asset models |
| [`llx_asset_depreciation`](#llx_asset_depreciation) | Depreciation schedule lines |
| [`llx_asset_depreciation_options_economic`](#llx_asset_depreciation_options_economic) | Economic depreciation options |
| [`llx_asset_depreciation_options_fiscal`](#llx_asset_depreciation_options_fiscal) | Fiscal depreciation options |
| [`llx_asset_accountancy_codes_economic`](#llx_asset_accountancy_codes_economic) | Ledger accounts for economic depreciation |
| [`llx_asset_accountancy_codes_fiscal`](#llx_asset_accountancy_codes_fiscal) | Ledger accounts for fiscal depreciation |

## llx_asset

Assets

> Extra fields are in `llx_asset_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `ref` | varchar | 128 | Reference number |
| `entity` | integer |  | Company number (multi-company use) |
| `label` | varchar | 255 | Name |
| `fk_asset_model` | integer |  | Asset model |
| `reversal_amount_ht` | double | 24,8 | Previous depreciation amount |
| `acquisition_value_ht` | double | 24,8 | Acquisition value excluding VAT |
| `recovered_vat` | double | 24,8 | Recovered VAT |
| `reversal_date` | date |  | Date previous depreciation was carried from |
| `date_acquisition` | date |  | Acquisition date |
| `date_start` | date |  | Start date |
| `qty` | real |  | Quantity |
| `acquisition_type` | smallint |  | Acquisition type (0 new, 1 used) |
| `asset_type` | smallint |  | Asset type |
| `not_depreciated` | boolean |  | Is it not depreciated? |
| `disposal_date` | date |  | Disposal date |
| `disposal_amount_ht` | double | 24,8 | Disposal amount excluding VAT |
| `fk_disposal_type` | integer |  | Disposal type |
| `disposal_depreciated` | boolean |  | Depreciate up to disposal? |
| `disposal_subject_to_vat` | boolean |  | Is the disposal subject to VAT? |
| `note_public` | text |  | Public note |
| `note_private` | text |  | Private note |
| `date_creation` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `date_valid` | datetime |  | Validation date |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `fk_user_valid` | integer |  | User who validated it |
| `last_main_doc` | varchar | 255 | Last generated document file |
| `import_key` | varchar | 14 | Import ID |
| `model_pdf` | varchar | 255 | PDF template |
| `status` | integer |  | Status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_asset_model` | [`llx_asset_model`](#llx_asset_model) | matches rowid |
| `fk_disposal_type` | [`llx_c_asset_disposal_type`](19-sozluk.md#llx_c_asset_disposal_type) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_asset_model

Asset models

> Extra fields are in `llx_asset_model_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `ref` | varchar | 128 | Reference number |
| `ref_ext` | varchar | 255 | Reference in an external system |
| `label` | varchar | 255 | Name |
| `asset_type` | smallint |  | Asset type |
| `fk_pays` | integer |  | Country |
| `note_public` | text |  | Public note |
| `note_private` | text |  | Private note |
| `date_creation` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `import_key` | varchar | 14 | Import ID |
| `status` | smallint |  | Status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_pays` | [`llx_c_country`](19-sozluk.md#llx_c_country) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_asset_depreciation

Depreciation schedule lines

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_asset` | integer |  | Asset |
| `depreciation_mode` | varchar | 255 | Depreciation plan (economic or fiscal) |
| `ref` | varchar | 255 | Reference number |
| `depreciation_date` | datetime |  | Depreciation date |
| `depreciation_ht` | double | 24,8 | Depreciation amount |
| `cumulative_depreciation_ht` | double | 24,8 | Cumulative depreciation |
| `accountancy_code_debit` | varchar | 32 | Debit account |
| `accountancy_code_credit` | varchar | 32 | Credit account |
| `tms` | timestamp |  | Last change time |
| `fk_user_modif` | integer |  | User who last changed the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_asset` | [`llx_asset`](#llx_asset) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_asset_depreciation_options_economic

Economic depreciation options

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_asset` | integer |  | Asset |
| `fk_asset_model` | integer |  | Asset model |
| `depreciation_type` | smallint |  | Depreciation method (0 linear, 1 declining, 2 exceptional) |
| `accelerated_depreciation_option` | boolean |  | Uses accelerated depreciation? |
| `degressive_coefficient` | double | 24,8 | Declining balance coefficient |
| `duration` | smallint |  | Duration of the service |
| `duration_type` | smallint |  | Duration unit (0 year, 1 month, 2 day) |
| `amount_base_depreciation_ht` | double | 24,8 | Depreciation base |
| `amount_base_deductible_ht` | double | 24,8 | Maximum deductible amount |
| `total_amount_last_depreciation_ht` | double | 24,8 | Total of previous depreciation |
| `tms` | timestamp |  | Last change time |
| `fk_user_modif` | integer |  | User who last changed the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_asset` | [`llx_asset`](#llx_asset) | matches rowid |
| `fk_asset_model` | [`llx_asset_model`](#llx_asset_model) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_asset_depreciation_options_fiscal

Fiscal depreciation options

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_asset` | integer |  | Asset |
| `fk_asset_model` | integer |  | Asset model |
| `depreciation_type` | smallint |  | Depreciation method (0 linear, 1 declining, 2 exceptional) |
| `degressive_coefficient` | double | 24,8 | Declining balance coefficient |
| `duration` | smallint |  | Duration of the service |
| `duration_type` | smallint |  | Duration unit (0 year, 1 month, 2 day) |
| `amount_base_depreciation_ht` | double | 24,8 | Depreciation base |
| `amount_base_deductible_ht` | double | 24,8 | Maximum deductible amount |
| `total_amount_last_depreciation_ht` | double | 24,8 | Total of previous depreciation |
| `tms` | timestamp |  | Last change time |
| `fk_user_modif` | integer |  | User who last changed the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_asset` | [`llx_asset`](#llx_asset) | matches rowid |
| `fk_asset_model` | [`llx_asset_model`](#llx_asset_model) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_asset_accountancy_codes_economic

Ledger accounts for economic depreciation

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_asset` | integer |  | Asset |
| `fk_asset_model` | integer |  | Asset model |
| `depreciation_asset` | varchar | 32 | Accumulated depreciation account |
| `depreciation_expense` | varchar | 32 | Depreciation expense account |
| `value_asset_sold` | varchar | 32 | Value of the asset sold account |
| `receivable_on_assignment` | varchar | 32 | Receivable on disposal account |
| `proceeds_from_sales` | varchar | 32 | Disposal proceeds account |
| `vat_collected` | varchar | 32 | Output VAT account |
| `vat_deductible` | varchar | 32 | Input VAT account |
| `tms` | timestamp |  | Last change time |
| `fk_user_modif` | integer |  | User who last changed the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_asset` | [`llx_asset`](#llx_asset) | matches rowid |
| `fk_asset_model` | [`llx_asset_model`](#llx_asset_model) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_asset_accountancy_codes_fiscal

Ledger accounts for fiscal depreciation

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_asset` | integer |  | Asset |
| `fk_asset_model` | integer |  | Asset model |
| `tms` | timestamp |  | Last change time |
| `fk_user_modif` | integer |  | User who last changed the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_asset` | [`llx_asset`](#llx_asset) | matches rowid |
| `fk_asset_model` | [`llx_asset_model`](#llx_asset_model) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
