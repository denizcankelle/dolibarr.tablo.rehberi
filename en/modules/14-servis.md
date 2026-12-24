# Service and Support

[← Home](../README.md) · [Türkçe](../../moduller/14-servis.md) · 6 tables

| Table | Description |
|---|---|
| [`llx_fichinter`](#llx_fichinter) | Service interventions |
| [`llx_fichinterdet`](#llx_fichinterdet) | Lines of an intervention |
| [`llx_fichinter_rec`](#llx_fichinter_rec) | Recurring intervention templates |
| [`llx_fichinterdet_rec`](#llx_fichinterdet_rec) | Lines of a recurring intervention template |
| [`llx_ticket`](#llx_ticket) | Support tickets |
| [`llx_knowledgemanagement_knowledgerecord`](#llx_knowledgemanagement_knowledgerecord) | Knowledge base records |

## llx_fichinter

Service interventions

> Extra fields are in `llx_fichinter_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_soc` | integer |  | Third party |
| `fk_projet` | integer |  | Project |
| `fk_contrat` | integer |  | Contract |
| `ref` | varchar | 30 | Reference number |
| `ref_ext` | varchar | 255 | Reference in an external system |
| `ref_client` | varchar | 255 | Customer's reference |
| `entity` | integer |  | Company number (multi-company use) |
| `tms` | timestamp |  | Last change time |
| `datec` | datetime |  | Creation time |
| `date_valid` | datetime |  | Validation date |
| `datei` | date |  | Intervention date |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `fk_user_valid` | integer |  | User who validated it |
| `fk_statut` | smallint |  | Status (0 draft, 1 validated, 2 billed, 3 closed, 9 cancelled) |
| `dateo` | date |  | Operation date |
| `datee` | date |  | End date |
| `datet` | date |  | End date |
| `duree` | real |  | Duration (seconds) |
| `description` | text |  | Description |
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
| `fk_contrat` | [`llx_contrat`](04-satis.md#llx_contrat) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_fichinterdet

Lines of an intervention

> Extra fields are in `llx_fichinterdet_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_fichinter` | integer |  | Service intervention |
| `fk_parent_line` | integer |  | Parent line |
| `special_code` | integer |  | Special line code |
| `product_type` | integer |  | Line type (0 product, 1 service) |
| `date` | datetime |  | Date |
| `description` | text |  | Description |
| `duree` | integer |  | Duration (seconds) |
| `rang` | integer |  | Line position |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_fichinter` | [`llx_fichinter`](#llx_fichinter) | matches rowid |

## llx_fichinter_rec

Recurring intervention templates

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `title` | varchar | 50 | Title |
| `entity` | integer |  | Company number (multi-company use) |
| `fk_soc` | integer |  | Third party |
| `datec` | datetime |  | Creation time |
| `fk_contrat` | integer |  | Contract |
| `fk_user_author` | integer |  | User who created the record |
| `fk_projet` | integer |  | Project |
| `duree` | real |  | Duration (seconds) |
| `description` | text |  | Description |
| `modelpdf` | varchar | 255 | PDF template |
| `note_private` | text |  | Private note |
| `note_public` | text |  | Public note |
| `frequency` | integer |  | Frequency |
| `unit_frequency` | varchar | 2 | Frequency unit (day, month, year) |
| `date_when` | datetime |  | Next generation date |
| `date_last_gen` | datetime |  | Last generation date |
| `nb_gen_done` | integer |  | Number of documents generated |
| `nb_gen_max` | integer |  | Maximum number of documents to generate |
| `auto_validate` | integer |  | Validate the generated document? |
| `status` | smallint |  | Status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `fk_contrat` | [`llx_contrat`](04-satis.md#llx_contrat) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |

## llx_fichinterdet_rec

Lines of a recurring intervention template

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_fichinter` | integer |  | Recurring intervention template number |
| `date` | datetime |  | Date |
| `description` | text |  | Description |
| `duree` | integer |  | Duration (seconds) |
| `rang` | integer |  | Line position |
| `total_ht` | double | 24,8 | Total excluding VAT |
| `subprice` | double | 24,8 | Unit price excluding VAT |
| `subprice_ttc` | double | 24,8 | Unit price including VAT |
| `fk_parent_line` | integer |  | Parent line |
| `fk_product` | integer |  | Product |
| `label` | varchar | 255 | Name |
| `tva_tx` | double | 6,3 | VAT rate |
| `localtax1_tx` | double | 6,3 | Local tax 1 rate |
| `localtax1_type` | varchar | 1 | Local tax 1 type |
| `localtax2_tx` | double | 6,3 | Local tax 2 rate |
| `localtax2_type` | varchar | 1 | Local tax 2 type |
| `qty` | double |  | Quantity |
| `remise_percent` | double |  | Discount percentage |
| `fk_remise_except` | integer |  | Discount applied |
| `price` | double | 24,8 | Price |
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
| `fk_code_ventilation` | integer |  | Ledger account the line is bound to |
| `special_code` | integer |  | Special line code |
| `fk_unit` | integer |  | Unit of measure |
| `import_key` | varchar | 14 | Import ID |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_fichinter` | [`llx_fichinter_rec`](#llx_fichinter_rec) | matches rowid |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | matches rowid |
| `fk_remise_except` | [`llx_societe_remise_except`](01-cari.md#llx_societe_remise_except) | matches rowid |
| `fk_product_fournisseur_price` | [`llx_product_fournisseur_price`](02-urun.md#llx_product_fournisseur_price) | matches rowid |
| `fk_code_ventilation` | [`llx_accounting_account`](09-muhasebe.md#llx_accounting_account) | matches rowid |
| `fk_unit` | [`llx_c_units`](19-sozluk.md#llx_c_units) | matches rowid |

## llx_ticket

Support tickets

> Extra fields are in `llx_ticket_extrafields`; join with `fk_object = rowid`.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `ref` | varchar | 128 | Reference number |
| `track_id` | varchar | 128 | Tracking ID |
| `fk_soc` | integer |  | Third party |
| `fk_project` | integer |  | Project |
| `fk_contract` | integer |  | Contract |
| `origin_email` | varchar | 128 | E-mail that opened the ticket |
| `fk_user_create` | integer |  | User who created the record |
| `fk_user_assign` | integer |  | Assigned user |
| `subject` | varchar | 255 | Subject |
| `message` | mediumtext |  | Message |
| `fk_statut` | integer |  | Status (0 unread, 1 read, 2 assigned, 3 in progress, 5 needs information, 7 waiting, 8 closed, 9 cancelled) |
| `note_public` | text |  | Public note |
| `note_private` | text |  | Private note |
| `fk_user_modif` | integer |  | User who last changed the record |
| `resolution` | integer |  | Resolution |
| `progress` | integer |  | Progress percentage |
| `timing` | varchar | 20 | Time spent |
| `type_code` | varchar | 32 | Type code |
| `category_code` | varchar | 32 | Category code |
| `severity_code` | varchar | 32 | Severity code |
| `datec` | datetime |  | Creation time |
| `date_read` | datetime |  | First read date |
| `date_last_msg_sent` | datetime |  | Last message date |
| `date_close` | datetime |  | Closing date |
| `notify_tiers_at_create` | tinyint |  | Notify the third party on creation? |
| `email_msgid` | varchar | 255 | E-mail message ID |
| `email_date` | datetime |  | E-mail date |
| `ip` | varchar | 250 | IP address |
| `tms` | timestamp |  | Last change time |
| `model_pdf` | varchar | 255 | PDF template |
| `last_main_doc` | varchar | 255 | Last generated document file |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |
| `barcode` | varchar | 255 | Barcode |
| `fk_barcode_type` | integer |  | Barcode type |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `fk_project` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |
| `fk_contract` | [`llx_contrat`](04-satis.md#llx_contrat) | matches rowid |
| `fk_user_create` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_assign` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_barcode_type` | [`llx_c_barcode_type`](19-sozluk.md#llx_c_barcode_type) | matches rowid |

## llx_knowledgemanagement_knowledgerecord

Knowledge base records

> Extra fields are in `llx_knowledgemanagement_knowledgerecord_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `ref` | varchar | 128 | Reference number |
| `date_creation` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `last_main_doc` | varchar | 255 | Last generated document file |
| `lang` | varchar | 6 | Language |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `fk_user_valid` | integer |  | User who validated it |
| `import_key` | varchar | 14 | Import ID |
| `model_pdf` | varchar | 255 | PDF template |
| `question` | text |  | Question |
| `answer` | longtext |  | Answer |
| `url` | varchar | 255 | Web address |
| `fk_ticket` | integer |  | Support ticket |
| `fk_c_ticket_category` | integer |  | Ticket category |
| `status` | integer |  | Status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_ticket` | [`llx_ticket`](#llx_ticket) | matches rowid |
| `fk_c_ticket_category` | [`llx_c_ticket_category`](19-sozluk.md#llx_c_ticket_category) | matches rowid |
