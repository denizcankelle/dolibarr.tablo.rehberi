# Projects and Resources

[← Home](../README.md) · [Türkçe](../../moduller/13-proje.md) · 5 tables

| Table | Description |
|---|---|
| [`llx_projet`](#llx_projet) | Projects and opportunities |
| [`llx_projet_task`](#llx_projet_task) | Project tasks |
| [`llx_element_time`](#llx_element_time) | Time spent records |
| [`llx_resource`](#llx_resource) | Resources (rooms, vehicles and so on) |
| [`llx_element_resources`](#llx_element_resources) | Records a resource is used on |

## llx_projet

Projects and opportunities

> Extra fields are in `llx_projet_extrafields`; join with `fk_object = rowid`.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_project` | integer |  | Project |
| `fk_soc` | integer |  | Third party |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `dateo` | date |  | Operation date |
| `datee` | date |  | End date |
| `ref` | varchar | 50 | Reference number |
| `ref_ext` | varchar | 50 | Reference in an external system |
| `entity` | integer |  | Company number (multi-company use) |
| `title` | varchar | 255 | Title |
| `description` | text |  | Description |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `public` | integer |  | Is public? |
| `fk_statut` | integer |  | Status (0 draft, 1 open, 2 closed) |
| `fk_opp_status` | integer |  | Lead stage |
| `opp_percent` | double | 5,2 | Opportunity probability (percentage) |
| `fk_opp_status_end` | integer |  | Lead stage at closing |
| `date_close` | datetime |  | Closing date |
| `fk_user_close` | integer |  | User who closed it |
| `note_private` | text |  | Private note |
| `note_public` | text |  | Public note |
| `email_msgid` | varchar | 175 | E-mail message ID |
| `email_date` | datetime |  | E-mail date |
| `opp_amount` | double | 24,8 | Opportunity amount |
| `budget_amount` | double | 24,8 | Budget |
| `usage_opportunity` | integer |  | Used to follow an opportunity? |
| `usage_task` | integer |  | Used to follow tasks? |
| `usage_bill_time` | integer |  | Is time spent billed? |
| `usage_organize_event` | integer |  | Used to organise an event? |
| `date_start_event` | datetime |  | Start of the event |
| `date_end_event` | datetime |  | End of the event |
| `location` | varchar | 255 | Location |
| `max_attendees` | integer |  | Maximum attendees |
| `price_registration` | double | 24,8 | Registration fee |
| `price_booth` | double | 24,8 | Booth fee |
| `model_pdf` | varchar | 255 | PDF template |
| `ip` | varchar | 250 | IP address |
| `last_main_doc` | varchar | 255 | Last generated document file |
| `import_key` | varchar | 14 | Import ID |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_opp_status` | [`llx_c_lead_status`](19-sozluk.md#llx_c_lead_status) | matches rowid |
| `fk_opp_status_end` | [`llx_c_lead_status`](19-sozluk.md#llx_c_lead_status) | matches rowid |
| `fk_user_close` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_projet_task

Project tasks

> Extra fields are in `llx_projet_task_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `ref` | varchar | 50 | Reference number |
| `entity` | integer |  | Company number (multi-company use) |
| `fk_projet` | integer |  | Project |
| `fk_task_parent` | integer |  | Parent task |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `dateo` | datetime |  | Operation date |
| `datee` | datetime |  | End date |
| `datev` | datetime |  | Value date |
| `label` | varchar | 255 | Name |
| `description` | text |  | Description |
| `duration_effective` | real |  | Time spent (seconds) |
| `planned_workload` | real |  | Planned workload (seconds) |
| `progress` | integer |  | Progress percentage |
| `priority` | integer |  | Priority |
| `budget_amount` | double | 24,8 | Budget |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `fk_user_valid` | integer |  | User who validated it |
| `fk_statut` | smallint |  | Status |
| `note_private` | text |  | Private note |
| `note_public` | text |  | Public note |
| `rang` | integer |  | Line position |
| `model_pdf` | varchar | 255 | PDF template |
| `import_key` | varchar | 14 | Import ID |
| `billable` | smallint |  | Is billable? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_projet` | [`llx_projet`](#llx_projet) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_element_time

Time spent records

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `ref_ext` | varchar | 32 | Reference in an external system |
| `fk_element` | integer |  | Number of the linked record |
| `elementtype` | varchar | 32 | Type of the linked record |
| `element_date` | date |  | Date |
| `element_datehour` | datetime |  | Date and time |
| `element_duration` | double |  | Duration (seconds) |
| `fk_product` | integer |  | Product |
| `fk_user` | integer |  | User |
| `thm` | double | 24,8 | Hourly rate |
| `invoice_id` | integer |  | Number of the invoice |
| `invoice_line_id` | integer |  | Number of the invoice line |
| `intervention_id` | integer |  | Number of the intervention |
| `intervention_line_id` | integer |  | Number of the intervention line |
| `import_key` | varchar | 14 | Import ID |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `note` | text |  | Note |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | matches rowid |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_resource

Resources (rooms, vehicles and so on)

> Extra fields are in `llx_resource_extrafields`; join with `fk_object = rowid`.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `ref` | varchar | 255 | Reference number |
| `asset_number` | varchar | 255 | Serial number |
| `description` | text |  | Description |
| `fk_code_type_resource` | varchar | 32 | Code of the resource type |
| `address` | varchar | 255 | Address |
| `zip` | varchar | 25 | Postcode |
| `town` | varchar | 50 | Town |
| `max_users` | integer |  | Maximum number of users |
| `phone` | varchar | 30 | Phone |
| `email` | varchar | 255 | E-mail |
| `url` | varchar | 255 | Web address |
| `datec` | datetime |  | Creation time |
| `date_valid` | datetime |  | Validation date |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `fk_user_valid` | integer |  | User who validated it |
| `fk_statut` | smallint |  | Status |
| `note_public` | text |  | Public note |
| `note_private` | text |  | Private note |
| `import_key` | varchar | 14 | Import ID |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |
| `fk_country` | integer |  | Country |
| `fk_state` | integer |  | Province or state |
| `tms` | timestamp |  | Last change time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_country` | [`llx_c_country`](19-sozluk.md#llx_c_country) | matches rowid |
| `fk_state` | [`llx_c_departements`](19-sozluk.md#llx_c_departements) | matches rowid |

## llx_element_resources

Records a resource is used on

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `element_id` | integer |  | Number of the linked record |
| `element_type` | varchar | 64 | Type of the linked record |
| `resource_id` | integer |  | Number of the resource |
| `resource_type` | varchar | 64 | Type of the resource |
| `busy` | integer |  | Is busy? |
| `mandatory` | integer |  | Is mandatory? |
| `duree` | real |  | Duration (seconds) |
| `fk_user_create` | integer |  | User who created the record |
| `tms` | timestamp |  | Last change time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_create` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
