# Agenda and Communication

[← Home](../README.md) · [Türkçe](../../moduller/15-ajanda.md) · 21 tables

| Table | Description |
|---|---|
| [`llx_actioncomm`](#llx_actioncomm) | Agenda events and communication history |
| [`llx_actioncomm_reminder`](#llx_actioncomm_reminder) | Event reminders |
| [`llx_actioncomm_resources`](#llx_actioncomm_resources) | People and resources of an event |
| [`llx_bookcal_calendar`](#llx_bookcal_calendar) | Booking calendars |
| [`llx_bookcal_availabilities`](#llx_bookcal_availabilities) | Booking availability ranges |
| [`llx_mailing`](#llx_mailing) | E-mail campaigns |
| [`llx_mailing_cibles`](#llx_mailing_cibles) | Recipients of a campaign |
| [`llx_mailing_unsubscribe`](#llx_mailing_unsubscribe) | Unsubscribed e-mail addresses |
| [`llx_mailing_advtarget`](#llx_mailing_advtarget) | Saved recipient filters |
| [`llx_emailcollector_emailcollector`](#llx_emailcollector_emailcollector) | E-mail collectors |
| [`llx_emailcollector_emailcollectoraction`](#llx_emailcollector_emailcollectoraction) | Actions of an e-mail collector |
| [`llx_emailcollector_emailcollectorfilter`](#llx_emailcollector_emailcollectorfilter) | Filters of an e-mail collector |
| [`llx_notify`](#llx_notify) | Notifications sent |
| [`llx_notify_def`](#llx_notify_def) | Notification definitions |
| [`llx_comment`](#llx_comment) | Comments on records |
| [`llx_quickmemo_memo`](#llx_quickmemo_memo) | Quick memos |
| [`llx_opensurvey_sondage`](#llx_opensurvey_sondage) | Surveys |
| [`llx_opensurvey_comments`](#llx_opensurvey_comments) | Survey comments |
| [`llx_opensurvey_formquestions`](#llx_opensurvey_formquestions) | Survey questions |
| [`llx_opensurvey_user_formanswers`](#llx_opensurvey_user_formanswers) | Survey answers |
| [`llx_opensurvey_user_studs`](#llx_opensurvey_user_studs) | Survey participants |

## llx_actioncomm

Agenda events and communication history

> Extra fields are in `llx_actioncomm_extrafields`; join with `fk_object = id`.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `id` | integer |  | Record number (primary key) |
| `ref` | varchar | 30 | Reference number |
| `ref_ext` | varchar | 255 | Reference in an external system |
| `entity` | integer |  | Company number (multi-company use) |
| `datep` | datetime |  | Start time |
| `datep2` | datetime |  | End time |
| `fk_action` | integer |  | Event type number |
| `code` | varchar | 50 | Code |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_mod` | integer |  | User who last changed the record |
| `fk_project` | integer |  | Project |
| `fk_task` | integer |  | Task |
| `fk_soc` | integer |  | Third party |
| `fk_contact` | integer |  | Contact |
| `fk_parent` | integer |  | Number of the parent record |
| `fk_user_action` | integer |  | User in charge of the event |
| `transparency` | integer |  | Show as busy? |
| `priority` | smallint |  | Priority |
| `visibility` | varchar | 12 | Visibility |
| `fulldayevent` | smallint |  | Is it an all-day event? |
| `percent` | smallint |  | Completion percentage |
| `location` | varchar | 128 | Location |
| `durationp` | real |  | Duration |
| `label` | varchar | 255 | Name |
| `note` | mediumtext |  | Note |
| `calling_duration` | integer |  | Call duration |
| `email_subject` | varchar | 255 | E-mail subject |
| `email_msgid` | varchar | 255 | E-mail message ID |
| `email_from` | varchar | 255 | Sender e-mail |
| `email_to` | varchar | 255 | Recipient e-mail |
| `email_tocc` | varchar | 255 | CC recipients |
| `email_tobcc` | varchar | 255 | BCC recipients |
| `recurid` | varchar | 128 | Recurring event ID |
| `recurrule` | varchar | 128 | Recurrence rule |
| `recurdateend` | datetime |  | End of the recurrence |
| `status` | smallint |  | Status |
| `max_participants` | integer |  | Maximum attendees |
| `fk_element` | integer |  | Number of the linked record |
| `elementtype` | varchar | 255 | Type of the linked record |
| `ip` | varchar | 250 | IP address |
| `fk_bookcal_calendar` | integer |  | Booking calendar |
| `import_key` | varchar | 14 | Import ID |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_action` | [`llx_c_actioncomm`](19-sozluk.md#llx_c_actioncomm) | matches id |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_mod` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_project` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |
| `fk_task` | [`llx_projet_task`](13-proje.md#llx_projet_task) | matches rowid |
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `fk_contact` | [`llx_socpeople`](01-cari.md#llx_socpeople) | matches rowid |
| `fk_user_action` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_bookcal_calendar` | [`llx_bookcal_calendar`](#llx_bookcal_calendar) | matches rowid |

## llx_actioncomm_reminder

Event reminders

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `dateremind` | datetime |  | Reminder time |
| `typeremind` | varchar | 32 | Reminder method |
| `fk_user` | integer |  | User |
| `fk_soc` | integer |  | Third party |
| `fk_contact` | integer |  | Contact |
| `offsetvalue` | integer |  | How many units before |
| `offsetunit` | varchar | 1 | Time unit |
| `status` | integer |  | Status |
| `datedone` | datetime |  | Time the reminder was sent |
| `lasterror` | varchar | 128 | Last error |
| `entity` | integer |  | Company number (multi-company use) |
| `fk_actioncomm` | integer |  | Agenda event |
| `fk_email_template` | integer |  | E-mail template |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `fk_contact` | [`llx_socpeople`](01-cari.md#llx_socpeople) | matches rowid |
| `fk_actioncomm` | [`llx_actioncomm`](#llx_actioncomm) | matches id |
| `fk_email_template` | [`llx_c_email_templates`](19-sozluk.md#llx_c_email_templates) | matches rowid |

## llx_actioncomm_resources

People and resources of an event

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_actioncomm` | integer |  | Agenda event |
| `element_type` | varchar | 50 | Type of the linked record |
| `fk_element` | integer |  | Number of the linked record |
| `answer_status` | varchar | 50 | Attendance answer |
| `mandatory` | smallint |  | Is mandatory? |
| `transparency` | smallint |  | Show as busy? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_actioncomm` | [`llx_actioncomm`](#llx_actioncomm) | matches id |

## llx_bookcal_calendar

Booking calendars

> Extra fields are in `llx_bookcal_calendar_extrafields`; join with `fk_object = rowid`.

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
| `description` | text |  | Description |
| `note_public` | text |  | Public note |
| `note_private` | text |  | Private note |
| `date_creation` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `import_key` | varchar | 14 | Import ID |
| `status` | integer |  | Status |
| `type` | integer |  | Type |
| `visibility` | integer |  | Visibility |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `fk_project` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_bookcal_availabilities

Booking availability ranges

> Extra fields are in `llx_bookcal_availabilities_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `label` | varchar | 255 | Name |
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
| `start` | date |  | Start date |
| `end` | date |  | End date |
| `duration` | integer |  | Duration of the service |
| `startHour` | integer |  | Start hour |
| `endHour` | integer |  | End hour |
| `fk_bookcal_calendar` | integer |  | Booking calendar |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_bookcal_calendar` | [`llx_bookcal_calendar`](#llx_bookcal_calendar) | matches rowid |

## llx_mailing

E-mail campaigns

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `titre` | varchar | 128 | Title |
| `entity` | integer |  | Company number (multi-company use) |
| `sujet` | varchar | 128 | Subject |
| `body` | mediumtext |  | Body |
| `cible` | varchar | 60 | Target audience |
| `nbemail` | integer |  | Number of recipients |
| `email_from` | varchar | 160 | Sender e-mail |
| `name_from` | varchar | 128 | Sender name |
| `email_replyto` | varchar | 160 | Reply address |
| `tag` | varchar | 128 | Tag |
| `date_creat` | datetime |  | Creation time |
| `date_valid` | datetime |  | Validation date |
| `date_appro` | datetime |  | Approval date |
| `date_envoi` | datetime |  | Sending date |
| `tms` | timestamp |  | Last change time |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `fk_user_valid` | integer |  | User who validated it |
| `fk_user_appro` | integer |  | User who approved it |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |
| `statut` | smallint |  | Status |
| `note_private` | text |  | Private note |
| `note_public` | text |  | Public note |
| `fk_project` | integer |  | Project |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_appro` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_project` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |

## llx_mailing_cibles

Recipients of a campaign

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_mailing` | integer |  | E-mail campaign |
| `fk_contact` | integer |  | Contact |
| `lastname` | varchar | 160 | Last name |
| `firstname` | varchar | 160 | First name |
| `email` | varchar | 160 | E-mail |
| `tag` | varchar | 64 | Tag |
| `statut` | smallint |  | Status |
| `source_url` | varchar | 255 | Source address |
| `source_id` | integer |  | Number of the source record |
| `source_type` | varchar | 32 | Type of the source record |
| `date_envoi` | datetime |  | Sending date |
| `tms` | timestamp |  | Last change time |
| `error_text` | varchar | 255 | Error text |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_mailing` | [`llx_mailing`](#llx_mailing) | matches rowid |
| `fk_contact` | [`llx_socpeople`](01-cari.md#llx_socpeople) | matches rowid |

## llx_mailing_unsubscribe

Unsubscribed e-mail addresses

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `email` | varchar | 255 | E-mail |
| `ip` | varchar | 128 | IP address |
| `date_creat` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |

## llx_mailing_advtarget

Saved recipient filters

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `name` | varchar | 180 | Name |
| `entity` | integer |  | Company number (multi-company use) |
| `fk_element` | integer |  | Number of the linked record |
| `type_element` | varchar | 180 | Type of the linked record |
| `fk_user_author` | integer |  | User who created the record |
| `datec` | datetime |  | Creation time |
| `fk_user_mod` | integer |  | User who last changed the record |
| `tms` | timestamp |  | Last change time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_mod` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_emailcollector_emailcollector

E-mail collectors

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `ref` | varchar | 128 | Reference number |
| `label` | varchar | 255 | Name |
| `description` | text |  | Description |
| `host` | varchar | 255 | Server address |
| `port` | varchar | 10 | Port |
| `login` | varchar | 128 | Login name |
| `datelastresult` | datetime |  | Last result time |
| `lastresult` | text |  | Last result code |
| `note_public` | text |  | Public note |
| `note_private` | text |  | Private note |
| `date_creation` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `position` | integer |  | Position |
| `import_key` | varchar | 14 | Import ID |
| `status` | integer |  | Status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_emailcollector_emailcollectoraction

Actions of an e-mail collector

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_emailcollector` | integer |  | E-mail collector |
| `type` | varchar | 128 | Type |
| `date_creation` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `position` | integer |  | Position |
| `import_key` | varchar | 14 | Import ID |
| `status` | integer |  | Status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_emailcollector` | [`llx_emailcollector_emailcollector`](#llx_emailcollector_emailcollector) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_emailcollector_emailcollectorfilter

Filters of an e-mail collector

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_emailcollector` | integer |  | E-mail collector |
| `type` | varchar | 128 | Type |
| `date_creation` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `import_key` | varchar | 14 | Import ID |
| `status` | integer |  | Status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_emailcollector` | [`llx_emailcollector_emailcollector`](#llx_emailcollector_emailcollector) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_notify

Notifications sent

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `tms` | timestamp |  | Last change time |
| `daten` | datetime |  | Sending time |
| `fk_action` | integer |  | Event type |
| `fk_soc` | integer |  | Third party |
| `fk_contact` | integer |  | Contact |
| `fk_user` | integer |  | User |
| `type` | varchar | 16 | Type |
| `type_target` | varchar | 16 | Recipient type |
| `objet_type` | varchar | 24 | Type of the linked record |
| `objet_id` | integer |  | Number of the linked record |
| `email` | varchar | 255 | E-mail |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_action` | [`llx_c_actioncomm`](19-sozluk.md#llx_c_actioncomm) | matches id |
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `fk_contact` | [`llx_socpeople`](01-cari.md#llx_socpeople) | matches rowid |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_notify_def

Notification definitions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `tms` | timestamp |  | Last change time |
| `datec` | date |  | Creation time |
| `fk_action` | integer |  | Event type |
| `fk_soc` | integer |  | Third party |
| `fk_contact` | integer |  | Contact |
| `fk_user` | integer |  | User |
| `email` | varchar | 255 | E-mail |
| `threshold` | double | 24,8 | Notification threshold |
| `type` | varchar | 16 | Type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_action` | [`llx_c_actioncomm`](19-sozluk.md#llx_c_actioncomm) | matches id |
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `fk_contact` | [`llx_socpeople`](01-cari.md#llx_socpeople) | matches rowid |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_comment

Comments on records

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `description` | text |  | Description |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `fk_element` | integer |  | Number of the linked record |
| `element_type` | varchar | 50 | Type of the linked record |
| `entity` | integer |  | Company number (multi-company use) |
| `import_key` | varchar | 125 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_quickmemo_memo

Quick memos

> Extra fields are in `llx_quickmemo_memo_extrafields`; join with `fk_object = rowid`.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `fk_element` | integer |  | Number of the linked record |
| `element_type` | varchar | 64 | Type of the linked record |
| `quick_note` | text |  | Note text |
| `date_creation` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `fk_user_archived` | integer |  | User who archived it |
| `date_archived` | datetime |  | Archive time |
| `import_key` | varchar | 14 | Import ID |
| `color` | varchar | 10 | Colour |
| `private` | tinyint |  | Is private? |
| `status` | integer |  | Status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_archived` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_opensurvey_sondage

Surveys

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `id_sondage`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `id_sondage` | varchar | 16 | ID of the survey |
| `entity` | integer |  | Company number (multi-company use) |
| `commentaires` | text |  | Description |
| `fk_user_creat` | integer |  | User who created the record |
| `titre` | text |  | Title |
| `date_fin` | datetime |  | End date |
| `status` | integer |  | Status |
| `tms` | timestamp |  | Last change time |
| `sujet` | text |  | Subject |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_opensurvey_comments

Survey comments

**Primary key:** `id_comment`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `id_comment` | integer |  | Number of the comment |
| `id_sondage` | char | 16 | ID of the survey |
| `comment` | text |  | Comment |
| `tms` | timestamp |  | Last change time |
| `usercomment` | text |  | Comment |
| `date_creation` | datetime |  | Creation time |
| `ip` | varchar | 250 | IP address |

## llx_opensurvey_formquestions

Survey questions

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `id_sondage` | varchar | 16 | ID of the survey |
| `question` | text |  | Question |
| `available_answers` | text |  | Answer options |

## llx_opensurvey_user_formanswers

Survey answers

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fk_user_survey` | integer |  | Number of the participant |
| `fk_question` | integer |  | Number of the question |
| `reponses` | text |  | Answers |

## llx_opensurvey_user_studs

Survey participants

**Primary key:** `id_users`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `id_users` | integer |  | Number of the participant |
| `nom` | varchar | 64 | Name |
| `id_sondage` | varchar | 16 | ID of the survey |
| `reponses` | varchar | 200 | Answers |
| `tms` | timestamp |  | Last change time |
| `date_creation` | datetime |  | Creation time |
| `ip` | varchar | 250 | IP address |
