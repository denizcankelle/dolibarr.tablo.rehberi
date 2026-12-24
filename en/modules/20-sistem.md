# System and Permissions

[← Home](../README.md) · [Türkçe](../../moduller/20-sistem.md) · 30 tables

| Table | Description |
|---|---|
| [`llx_const`](#llx_const) | Program settings |
| [`llx_usergroup`](#llx_usergroup) | User groups |
| [`llx_usergroup_user`](#llx_usergroup_user) | Users of a group |
| [`llx_user_rights`](#llx_user_rights) | Permissions given to a user |
| [`llx_usergroup_rights`](#llx_usergroup_rights) | Permissions given to a group |
| [`llx_rights_def`](#llx_rights_def) | Permission definitions |
| [`llx_user_param`](#llx_user_param) | User settings |
| [`llx_user_alert`](#llx_user_alert) | User alerts |
| [`llx_extrafields`](#llx_extrafields) | Extra field definitions |
| [`llx_events`](#llx_events) | Security event log |
| [`llx_blockedlog`](#llx_blockedlog) | Unalterable transaction log |
| [`llx_cronjob`](#llx_cronjob) | Scheduled jobs |
| [`llx_document_model`](#llx_document_model) | Document templates |
| [`llx_export_model`](#llx_export_model) | Saved export profiles |
| [`llx_import_model`](#llx_import_model) | Saved import profiles |
| [`llx_default_values`](#llx_default_values) | Default values of lists and forms |
| [`llx_menu`](#llx_menu) | Menu entries |
| [`llx_boxes`](#llx_boxes) | Dashboard boxes |
| [`llx_boxes_def`](#llx_boxes_def) | Dashboard box definitions |
| [`llx_bookmark`](#llx_bookmark) | Bookmarks |
| [`llx_overwrite_trans`](#llx_overwrite_trans) | Custom translations |
| [`llx_session`](#llx_session) | User sessions |
| [`llx_oauth_token`](#llx_oauth_token) | OAuth access records |
| [`llx_printing`](#llx_printing) | Printing records |
| [`llx_printer_receipt`](#llx_printer_receipt) | Receipt printers |
| [`llx_printer_receipt_template`](#llx_printer_receipt_template) | Receipt templates |
| [`llx_webhook_target`](#llx_webhook_target) | Webhook targets |
| [`llx_webhook_history`](#llx_webhook_history) | Webhook sending history |
| [`llx_website`](#llx_website) | Web sites |
| [`llx_website_page`](#llx_website_page) | Web pages |

## llx_const

Program settings

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `name` | varchar | 180 | Name of the setting |
| `entity` | integer |  | Company number (multi-company use) |
| `value` | text |  | Value of the setting |
| `type` | varchar | 64 | Type |
| `visible` | tinyint |  | Is visible? |
| `note` | text |  | Note |
| `tms` | timestamp |  | Last change time |

## llx_usergroup

User groups

> Extra fields are in `llx_usergroup_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `nom` | varchar | 180 | Name |
| `entity` | integer |  | Company number (multi-company use) |
| `fk_parent` | integer |  | Number of the parent record |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `color` | varchar | 6 | Colour |
| `note` | text |  | Note |
| `model_pdf` | varchar | 255 | PDF template |

## llx_usergroup_user

Users of a group

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `fk_user` | integer |  | User |
| `fk_usergroup` | integer |  | User group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_usergroup` | [`llx_usergroup`](#llx_usergroup) | matches rowid |

## llx_user_rights

Permissions given to a user

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `fk_user` | integer |  | User |
| `fk_id` | integer |  | Permission definition number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_id` | [`llx_rights_def`](#llx_rights_def) | matches id |

## llx_usergroup_rights

Permissions given to a group

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `fk_usergroup` | integer |  | User group |
| `fk_id` | integer |  | Permission definition number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_usergroup` | [`llx_usergroup`](#llx_usergroup) | matches rowid |
| `fk_id` | [`llx_rights_def`](#llx_rights_def) | matches id |

## llx_rights_def

Permission definitions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `id` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `libelle` | varchar | 255 | Name |
| `module` | varchar | 64 | Module |
| `module_origin` | varchar | 64 | Module the permission comes from |
| `family` | varchar | 64 | Permission family |
| `perms` | varchar | 50 | Permission name |
| `subperms` | varchar | 50 | Sub-permission name |
| `type` | varchar | 1 | Type |
| `bydefault` | tinyint |  | Is given by default? |
| `enabled` | text |  | Is enabled? |

## llx_user_param

User settings

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fk_user` | integer |  | User |
| `entity` | integer |  | Company number (multi-company use) |
| `param` | varchar | 180 | Parameters |
| `value` | text |  | Value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_user_alert

User alerts

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `type` | integer |  | Type |
| `fk_contact` | integer |  | Contact |
| `fk_user` | integer |  | User |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_contact` | [`llx_socpeople`](01-cari.md#llx_socpeople) | matches rowid |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_extrafields

Extra field definitions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `name` | varchar | 64 | Name |
| `entity` | integer |  | Company number (multi-company use) |
| `elementtype` | varchar | 64 | Type of the linked record |
| `label` | varchar | 255 | Name |
| `type` | varchar | 8 | Type |
| `size` | varchar | 8 | Size |
| `fieldcomputed` | text |  | Calculation formula |
| `fielddefault` | text |  | Default value |
| `fieldunique` | integer |  | Is unique? |
| `fieldrequired` | integer |  | Is mandatory? |
| `perms` | varchar | 255 | Permission name |
| `enabled` | varchar | 255 | Is enabled? |
| `module` | varchar | 64 | Module |
| `pos` | integer |  | Position |
| `alwayseditable` | integer |  | Always editable? |
| `param` | text |  | Parameters |
| `list` | varchar | 255 | Visibility in lists |
| `printable` | integer |  | Print on documents? |
| `totalizable` | boolean |  | Show a total? |
| `langs` | varchar | 64 | Language file |
| `help` | text |  | Help text |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_events

Security event log

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `tms` | timestamp |  | Last change time |
| `type` | varchar | 32 | Type |
| `entity` | integer |  | Company number (multi-company use) |
| `dateevent` | datetime |  | Event time |
| `fk_user` | integer |  | User |
| `description` | varchar | 250 | Description |
| `ip` | varchar | 250 | IP address |
| `user_agent` | varchar | 255 | Browser information |
| `fk_object` | integer |  | Number of the linked record |
| `authentication_method` | varchar | 64 | Authentication method |
| `fk_oauth_token` | integer |  | OAuth record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_oauth_token` | [`llx_oauth_token`](#llx_oauth_token) | matches rowid |

## llx_blockedlog

Unalterable transaction log

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `module_source` | varchar | 32 | Module that created the document (such as POS) |
| `pos_source` | varchar | 32 | POS terminal |
| `action` | varchar | 50 | Action |
| `entity` | integer |  | Company number (multi-company use) |
| `date_creation` | datetime |  | Creation time |
| `amounts` | double | 24,8 | Recorded amount |
| `amounts_taxexcl` | double | 24,8 | Amount excluding VAT |
| `ref_object` | varchar | 255 | Reference of the related record |
| `date_object` | datetime |  | Date of the related record |
| `type_code` | varchar | 8 | Type code |
| `user_fullname` | varchar | 255 | Full name of the user |
| `linktype` | varchar | 16 | Link type |
| `object_data` | mediumtext |  | Content of the record |
| `signature` | varchar | 100 | Signature |
| `element` | varchar | 50 | Type of the linked record |
| `fk_user` | integer |  | User |
| `fk_object` | integer |  | Number of the linked record |
| `certified` | integer |  | Is a certified record? |
| `tms` | timestamp |  | Last change time |
| `note` | varchar | 128 | Note |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_cronjob

Scheduled jobs

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `tms` | timestamp |  | Last change time |
| `datec` | datetime |  | Creation time |
| `jobtype` | varchar | 10 | Job type (`method` or `command`) |
| `label` | varchar | 255 | Name |
| `command` | varchar | 255 | Command to run |
| `classesname` | varchar | 255 | Class file |
| `objectname` | varchar | 255 | Class name |
| `methodename` | varchar | 255 | Method name |
| `params` | text |  | Parameters |
| `module_name` | varchar | 255 | Module name |
| `priority` | integer |  | Priority |
| `datelastrun` | datetime |  | Last run time |
| `datenextrun` | datetime |  | Next run time |
| `datestart` | datetime |  | Start date |
| `dateend` | datetime |  | End date |
| `datelastresult` | datetime |  | Last result time |
| `lastresult` | text |  | Last result code |
| `lastoutput` | text |  | Last output |
| `unitfrequency` | varchar | 255 | Frequency unit |
| `frequency` | integer |  | Frequency |
| `maxrun` | integer |  | Maximum number of runs |
| `nbrun` | integer |  | Number of runs |
| `autodelete` | integer |  | Delete when finished? |
| `status` | integer |  | Status |
| `processing` | integer |  | Is it running now? |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_mod` | integer |  | User who last changed the record |
| `fk_mailing` | integer |  | E-mail campaign |
| `note` | text |  | Note |
| `entity` | integer |  | Company number (multi-company use) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_mod` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_mailing` | [`llx_mailing`](15-ajanda.md#llx_mailing) | matches rowid |

## llx_document_model

Document templates

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `nom` | varchar | 50 | Name |
| `entity` | integer |  | Company number (multi-company use) |
| `type` | varchar | 64 | Type |
| `libelle` | varchar | 255 | Name |
| `tms` | timestamp |  | Last change time |
| `description` | text |  | Description |

## llx_export_model

Saved export profiles

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `fk_user` | integer |  | User |
| `label` | varchar | 50 | Name |
| `type` | varchar | 64 | Type |
| `field` | text |  | Surface area |
| `filter` | text |  | Filter |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_import_model

Saved import profiles

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `fk_user` | integer |  | User |
| `label` | varchar | 50 | Name |
| `type` | varchar | 64 | Type |
| `field` | text |  | Surface area |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_default_values

Default values of lists and forms

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `type` | varchar | 10 | Type |
| `user_id` | integer |  | Number of the user |
| `page` | varchar | 255 | Page |
| `param` | varchar | 255 | Parameters |
| `value` | varchar | 128 | Value |

## llx_menu

Menu entries

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `menu_handler` | varchar | 16 | Menu manager |
| `entity` | integer |  | Company number (multi-company use) |
| `module` | varchar | 255 | Module |
| `type` | varchar | 4 | Type |
| `mainmenu` | varchar | 100 | Main menu |
| `leftmenu` | varchar | 100 | Left menu |
| `fk_menu` | integer |  | Number of the parent menu |
| `position` | integer |  | Position |
| `url` | text |  | Web address |
| `target` | varchar | 100 | Target |
| `titre` | varchar | 255 | Title |
| `langs` | varchar | 100 | Language file |
| `level` | smallint |  | Source price level |
| `perms` | text |  | Permission name |
| `enabled` | text |  | Is enabled? |
| `tms` | timestamp |  | Last change time |

## llx_boxes

Dashboard boxes

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `box_id` | integer |  | Dashboard box |
| `position` | smallint |  | Position |
| `box_order` | varchar | 3 | Order of the box |
| `fk_user` | integer |  | User |
| `maxline` | integer |  | Maximum number of lines |
| `params` | varchar | 255 | Parameters |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `box_id` | [`llx_boxes_def`](#llx_boxes_def) | matches rowid |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_boxes_def

Dashboard box definitions

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `file` | varchar | 200 | File name |
| `entity` | integer |  | Company number (multi-company use) |
| `fk_user` | integer |  | User |
| `tms` | timestamp |  | Last change time |
| `note` | varchar | 130 | Note |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_bookmark

Bookmarks

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_user` | integer |  | User |
| `dateb` | datetime |  | Date |
| `url` | text |  | Web address |
| `target` | varchar | 16 | Target |
| `title` | varchar | 64 | Title |
| `favicon` | varchar | 24 | Icon |
| `position` | integer |  | Position |
| `entity` | integer |  | Company number (multi-company use) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_overwrite_trans

Custom translations

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `lang` | varchar | 5 | Language |
| `transkey` | varchar | 128 | Translation key |
| `transvalue` | text |  | Translation |

## llx_session

User sessions

**Primary key:** `session_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `session_id` | varchar | 50 | Session ID |
| `session_variable` | text |  | Session data |
| `date_creation` | datetime |  | Creation time |
| `last_accessed` | datetime |  | Last access |
| `fk_user` | integer |  | User |
| `remote_ip` | varchar | 64 | IP address |
| `user_agent` | varchar | 255 | Browser information |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_oauth_token

OAuth access records

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `service` | varchar | 36 | Service |
| `token` | text |  | Access token |
| `expire_at` | datetime |  | Valid until |
| `state` | text |  | Status |
| `fk_soc` | integer |  | Third party |
| `fk_user` | integer |  | User |
| `fk_adherent` | integer |  | Member |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `entity` | integer |  | Company number (multi-company use) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_adherent` | [`llx_adherent`](17-uyelik.md#llx_adherent) | matches rowid |

## llx_printing

Printing records

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `tms` | timestamp |  | Last change time |
| `datec` | datetime |  | Creation time |
| `printer_name` | text |  | Printer name |
| `printer_location` | text |  | Printing method |
| `printer_id` | varchar | 255 | Number of the printer |
| `copy` | integer |  | Number of copies |
| `module` | varchar | 16 | Module |
| `driver` | varchar | 16 | Printer driver |
| `userid` | integer |  | Number of the user |

## llx_printer_receipt

Receipt printers

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `name` | varchar | 128 | Name |
| `fk_type` | integer |  | Type code |
| `entity` | integer |  | Company number (multi-company use) |

## llx_printer_receipt_template

Receipt templates

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `name` | varchar | 128 | Name |
| `template` | text |  | Template |
| `entity` | integer |  | Company number (multi-company use) |

## llx_webhook_target

Webhook targets

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `ref` | varchar | 128 | Reference number |
| `label` | varchar | 255 | Name |
| `type` | integer |  | Type |
| `description` | text |  | Description |
| `note_public` | text |  | Public note |
| `note_private` | text |  | Private note |
| `date_creation` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `import_key` | varchar | 14 | Import ID |
| `status` | integer |  | Status |
| `url` | varchar | 255 | Web address |
| `connection_method` | varchar | 255 | Connection method |
| `trigger_codes` | text |  | Trigger codes |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_webhook_history

Webhook sending history

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `trigger_code` | varchar | 128 | Trigger code |
| `trigger_data` | text |  | Data sent |
| `fk_target` | integer |  | Number of the target record |
| `url` | varchar | 255 | Web address |
| `error_message` | text |  | Error message |
| `note_private` | text |  | Private note |
| `date_creation` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user_creat` | integer |  | User who created the record |
| `import_key` | varchar | 14 | Import ID |
| `status` | integer |  | Status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_website

Web sites

> Extra fields are in `llx_website_extrafields`; join with `fk_object = rowid`.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `type_container` | varchar | 16 | Page type |
| `entity` | integer |  | Company number (multi-company use) |
| `ref` | varchar | 128 | Reference number |
| `description` | varchar | 255 | Description |
| `lang` | varchar | 8 | Language |
| `status` | integer |  | Status |
| `virtualhost` | varchar | 255 | Address of the site |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `date_creation` | datetime |  | Creation time |
| `position` | integer |  | Position |
| `pageviews_month` | bigint |  | Page views this month |
| `pageviews_total` | bigint |  | Total page views |
| `tms` | timestamp |  | Last change time |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_website_page

Web pages

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_website` | integer |  | Web site |
| `type_container` | varchar | 16 | Page type |
| `pageurl` | varchar | 255 | Page address |
| `title` | varchar | 255 | Title |
| `description` | varchar | 255 | Description |
| `image` | varchar | 255 | Image |
| `keywords` | varchar | 255 | Keywords |
| `lang` | varchar | 6 | Language |
| `fk_page` | integer |  | Number of the parent page |
| `content` | mediumtext |  | Content |
| `status` | integer |  | Status |
| `grabbed_from` | varchar | 255 | Address the page was taken from |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `date_creation` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `import_key` | varchar | 14 | Import ID |
| `object_type` | varchar | 255 | Type of the linked record |
| `fk_object` | varchar | 255 | Number of the linked record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_website` | [`llx_website`](#llx_website) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
