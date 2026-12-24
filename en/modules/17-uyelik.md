# Membership, Events and Partnership

[← Home](../README.md) · [Türkçe](../../moduller/17-uyelik.md) · 6 tables

| Table | Description |
|---|---|
| [`llx_adherent`](#llx_adherent) | Members of a foundation |
| [`llx_adherent_type`](#llx_adherent_type) | Member types |
| [`llx_adherent_type_lang`](#llx_adherent_type_lang) | Translations of member types |
| [`llx_subscription`](#llx_subscription) | Membership subscriptions |
| [`llx_eventorganization_conferenceorboothattendee`](#llx_eventorganization_conferenceorboothattendee) | Event attendees |
| [`llx_partnership`](#llx_partnership) | Partnerships |

## llx_adherent

Members of a foundation

> Extra fields are in `llx_adherent_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `ref` | varchar | 30 | Reference number |
| `entity` | integer |  | Company number (multi-company use) |
| `ref_ext` | varchar | 128 | Reference in an external system |
| `gender` | varchar | 10 | Gender |
| `civility` | varchar | 6 | Title |
| `lastname` | varchar | 50 | Last name |
| `firstname` | varchar | 50 | First name |
| `login` | varchar | 50 | Login name |
| `pass` | varchar | 50 | Password (old field) |
| `pass_crypted` | varchar | 128 | Password hash |
| `fk_adherent_type` | integer |  | Member type |
| `morphy` | varchar | 3 | Person or organisation? (`phy` person, `mor` organisation) |
| `societe` | varchar | 128 | Organisation name |
| `fk_soc` | integer |  | Third party |
| `address` | text |  | Address |
| `zip` | varchar | 30 | Postcode |
| `town` | varchar | 50 | Town |
| `state_id` | integer |  | Province or state |
| `country` | integer |  | Country |
| `email` | varchar | 255 | E-mail |
| `url` | varchar | 255 | Web address |
| `socialnetworks` | text |  | Social network accounts (JSON) |
| `phone` | varchar | 30 | Phone |
| `phone_perso` | varchar | 30 | Personal phone |
| `phone_mobile` | varchar | 30 | Mobile phone |
| `birth` | date |  | Date of birth |
| `birth_place` | varchar | 64 | Place of birth |
| `photo` | varchar | 255 | Photo file |
| `statut` | smallint |  | Status |
| `public` | smallint |  | Is public? |
| `datefin` | datetime |  | Membership end date |
| `default_lang` | varchar | 6 | Default language |
| `note_private` | text |  | Private note |
| `note_public` | text |  | Public note |
| `model_pdf` | varchar | 255 | PDF template |
| `datevalid` | datetime |  | Validation date |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_mod` | integer |  | User who last changed the record |
| `fk_user_valid` | integer |  | User who validated it |
| `canvas` | varchar | 32 | Custom form name |
| `ip` | varchar | 250 | IP address |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_adherent_type` | [`llx_adherent_type`](#llx_adherent_type) | matches rowid |
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `state_id` | [`llx_c_departements`](19-sozluk.md#llx_c_departements) | matches rowid |
| `country` | [`llx_c_country`](19-sozluk.md#llx_c_country) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_mod` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_adherent_type

Member types

> Extra fields are in `llx_adherent_type_extrafields`; join with `fk_object = rowid`.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `tms` | timestamp |  | Last change time |
| `statut` | smallint |  | Status |
| `libelle` | varchar | 50 | Name |
| `morphy` | varchar | 3 | Person or organisation? (`phy` person, `mor` organisation) |
| `duration` | varchar | 6 | Duration of the service |
| `subscription` | varchar | 3 | Is a subscription due? |
| `amount` | double | 24,8 | Amount |
| `minimumamount` | double | 24,8 | Minimum subscription |
| `vote` | varchar | 3 | Has voting rights? |
| `note` | text |  | Note |

## llx_adherent_type_lang

Translations of member types

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_type` | integer |  | Type code |
| `lang` | varchar | 5 | Language |
| `label` | varchar | 255 | Name |
| `description` | text |  | Description |
| `email` | text |  | E-mail |
| `import_key` | varchar | 14 | Import ID |

## llx_subscription

Membership subscriptions

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `tms` | timestamp |  | Last change time |
| `datec` | datetime |  | Creation time |
| `fk_adherent` | integer |  | Member |
| `fk_type` | integer |  | Type code |
| `dateadh` | datetime |  | Membership start |
| `datef` | datetime |  | Invoice date |
| `subscription` | double | 24,8 | Is a subscription due? |
| `fk_bank` | integer |  | Bank movement |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_valid` | integer |  | User who validated it |
| `ref_ext` | varchar | 128 | Reference in an external system |
| `note` | text |  | Note |
| `note_private` | text |  | Private note |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_adherent` | [`llx_adherent`](#llx_adherent) | matches rowid |
| `fk_bank` | [`llx_bank`](08-banka.md#llx_bank) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_eventorganization_conferenceorboothattendee

Event attendees

> Extra fields are in `llx_eventorganization_conferenceorboothattendee_extrafields`; join with `fk_object = rowid`.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `ref` | varchar | 128 | Reference number |
| `fk_soc` | integer |  | Third party |
| `fk_actioncomm` | integer |  | Agenda event |
| `fk_project` | integer |  | Project |
| `fk_invoice` | integer |  | Customer invoice |
| `email` | varchar | 128 | E-mail |
| `email_company` | varchar | 128 | E-mail of the company |
| `firstname` | varchar | 100 | First name |
| `lastname` | varchar | 100 | Last name |
| `date_subscription` | datetime |  | Registration date |
| `amount` | double |  | Amount |
| `note_public` | text |  | Public note |
| `note_private` | text |  | Private note |
| `date_creation` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `last_main_doc` | varchar | 255 | Last generated document file |
| `ip` | varchar | 250 | IP address |
| `import_key` | varchar | 14 | Import ID |
| `model_pdf` | varchar | 255 | PDF template |
| `status` | smallint |  | Status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `fk_actioncomm` | [`llx_actioncomm`](15-ajanda.md#llx_actioncomm) | matches id |
| `fk_project` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |
| `fk_invoice` | [`llx_facture`](06-satis-fatura.md#llx_facture) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_partnership

Partnerships

> Extra fields are in `llx_partnership_extrafields`; join with `fk_object = rowid`.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `ref` | varchar | 128 | Reference number |
| `status` | smallint |  | Status |
| `fk_type` | integer |  | Type code |
| `fk_soc` | integer |  | Third party |
| `fk_member` | integer |  | Member |
| `date_partnership_start` | date |  | Partnership start |
| `date_partnership_end` | date |  | Partnership end |
| `reason_decline_or_cancel` | text |  | Reason for refusal or cancellation |
| `date_creation` | datetime |  | Creation time |
| `fk_user_creat` | integer |  | User who created the record |
| `tms` | timestamp |  | Last change time |
| `fk_user_modif` | integer |  | User who last changed the record |
| `note_private` | text |  | Private note |
| `note_public` | text |  | Public note |
| `last_main_doc` | varchar | 255 | Last generated document file |
| `ip` | varchar | 250 | IP address |
| `import_key` | varchar | 14 | Import ID |
| `model_pdf` | varchar | 255 | PDF template |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `fk_member` | [`llx_adherent`](#llx_adherent) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
