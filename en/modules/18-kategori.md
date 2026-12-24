# Categories and Links

[← Home](../README.md) · [Türkçe](../../moduller/18-kategori.md) · 27 tables

| Table | Description |
|---|---|
| [`llx_categorie`](#llx_categorie) | Tags and categories |
| [`llx_categorie_lang`](#llx_categorie_lang) | Category translations |
| [`llx_categorie_product`](#llx_categorie_product) | Categories of a product |
| [`llx_categorie_societe`](#llx_categorie_societe) | Categories of a customer |
| [`llx_categorie_fournisseur`](#llx_categorie_fournisseur) | Categories of a vendor |
| [`llx_categorie_contact`](#llx_categorie_contact) | Categories of a contact |
| [`llx_categorie_member`](#llx_categorie_member) | Categories of a member |
| [`llx_categorie_project`](#llx_categorie_project) | Categories of a project |
| [`llx_categorie_user`](#llx_categorie_user) | Categories of a user |
| [`llx_categorie_account`](#llx_categorie_account) | Categories of a bank account |
| [`llx_categorie_warehouse`](#llx_categorie_warehouse) | Categories of a warehouse |
| [`llx_categorie_actioncomm`](#llx_categorie_actioncomm) | Categories of an event |
| [`llx_categorie_ticket`](#llx_categorie_ticket) | Categories of a ticket |
| [`llx_categorie_order`](#llx_categorie_order) | Categories of a sales order |
| [`llx_categorie_invoice`](#llx_categorie_invoice) | Categories of a customer invoice |
| [`llx_categorie_supplier_order`](#llx_categorie_supplier_order) | Categories of a purchase order |
| [`llx_categorie_supplier_invoice`](#llx_categorie_supplier_invoice) | Categories of a vendor invoice |
| [`llx_categorie_website_page`](#llx_categorie_website_page) | Categories of a web page |
| [`llx_categorie_knowledgemanagement`](#llx_categorie_knowledgemanagement) | Categories of a knowledge record |
| [`llx_element_element`](#llx_element_element) | Links between documents (order, shipment, invoice) |
| [`llx_element_contact`](#llx_element_contact) | Contacts of documents and projects |
| [`llx_element_categorie`](#llx_element_categorie) | General category links |
| [`llx_links`](#llx_links) | Web links attached to records |
| [`llx_ecm_directories`](#llx_ecm_directories) | Document folders |
| [`llx_ecm_files`](#llx_ecm_files) | Document files |
| [`llx_onlinesignature`](#llx_onlinesignature) | Online signatures |
| [`llx_object_lang`](#llx_object_lang) | Translations of other records |

## llx_categorie

Tags and categories

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `fk_parent` | integer |  | Number of the parent record |
| `label` | varchar | 180 | Name |
| `ref_ext` | varchar | 255 | Reference in an external system |
| `type` | integer |  | Category type (0 product, 1 vendor, 2 customer, 3 member, 4 contact, 5 bank account, 6 project, 7 user) |
| `description` | text |  | Description |
| `color` | varchar | 8 | Colour |
| `fk_soc` | integer |  | Third party |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |
| `date_creation` | datetime |  | Creation time |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `tms` | timestamp |  | Last change time |
| `visible` | tinyint |  | Is visible? |
| `position` | integer |  | Position |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_categorie_lang

Category translations

> Extra fields are in `llx_categorie_lang_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_category` | integer |  | Number of the category |
| `lang` | varchar | 5 | Language |
| `label` | varchar | 255 | Name |
| `description` | text |  | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_category` | [`llx_categorie`](#llx_categorie) | matches rowid |

## llx_categorie_product

Categories of a product

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fk_categorie` | integer |  | Category |
| `fk_product` | integer |  | Product |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | matches rowid |
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | matches rowid |

## llx_categorie_societe

Categories of a customer

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fk_categorie` | integer |  | Category |
| `fk_soc` | integer |  | Third party |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | matches rowid |
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |

## llx_categorie_fournisseur

Categories of a vendor

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fk_categorie` | integer |  | Category |
| `fk_soc` | integer |  | Third party |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | matches rowid |
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |

## llx_categorie_contact

Categories of a contact

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fk_categorie` | integer |  | Category |
| `fk_socpeople` | integer |  | Contact |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | matches rowid |
| `fk_socpeople` | [`llx_socpeople`](01-cari.md#llx_socpeople) | matches rowid |

## llx_categorie_member

Categories of a member

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fk_categorie` | integer |  | Category |
| `fk_member` | integer |  | Member |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | matches rowid |
| `fk_member` | [`llx_adherent`](17-uyelik.md#llx_adherent) | matches rowid |

## llx_categorie_project

Categories of a project

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fk_categorie` | integer |  | Category |
| `fk_project` | integer |  | Project |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | matches rowid |
| `fk_project` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |

## llx_categorie_user

Categories of a user

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fk_categorie` | integer |  | Category |
| `fk_user` | integer |  | User |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | matches rowid |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_categorie_account

Categories of a bank account

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fk_categorie` | integer |  | Category |
| `fk_account` | integer |  | Bank account |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | matches rowid |
| `fk_account` | [`llx_bank_account`](08-banka.md#llx_bank_account) | matches rowid |

## llx_categorie_warehouse

Categories of a warehouse

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fk_categorie` | integer |  | Category |
| `fk_warehouse` | integer |  | Warehouse |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | matches rowid |
| `fk_warehouse` | [`llx_entrepot`](03-stok.md#llx_entrepot) | matches rowid |

## llx_categorie_actioncomm

Categories of an event

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fk_categorie` | integer |  | Category |
| `fk_actioncomm` | integer |  | Agenda event |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | matches rowid |
| `fk_actioncomm` | [`llx_actioncomm`](15-ajanda.md#llx_actioncomm) | matches id |

## llx_categorie_ticket

Categories of a ticket

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fk_categorie` | integer |  | Category |
| `fk_ticket` | integer |  | Support ticket |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | matches rowid |
| `fk_ticket` | [`llx_ticket`](14-servis.md#llx_ticket) | matches rowid |

## llx_categorie_order

Categories of a sales order

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fk_categorie` | integer |  | Category |
| `fk_order` | integer |  | Number of the sales order |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | matches rowid |
| `fk_order` | [`llx_commande`](04-satis.md#llx_commande) | matches rowid |

## llx_categorie_invoice

Categories of a customer invoice

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fk_categorie` | integer |  | Category |
| `fk_invoice` | integer |  | Customer invoice |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | matches rowid |
| `fk_invoice` | [`llx_facture`](06-satis-fatura.md#llx_facture) | matches rowid |

## llx_categorie_supplier_order

Categories of a purchase order

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fk_categorie` | integer |  | Category |
| `fk_supplier_order` | integer |  | Purchase order |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | matches rowid |
| `fk_supplier_order` | [`llx_commande_fournisseur`](07-satinalma.md#llx_commande_fournisseur) | matches rowid |

## llx_categorie_supplier_invoice

Categories of a vendor invoice

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fk_categorie` | integer |  | Category |
| `fk_supplier_invoice` | integer |  | Vendor invoice |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | matches rowid |
| `fk_supplier_invoice` | [`llx_facture_fourn`](07-satinalma.md#llx_facture_fourn) | matches rowid |

## llx_categorie_website_page

Categories of a web page

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fk_categorie` | integer |  | Category |
| `fk_website_page` | integer |  | Web page |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | matches rowid |
| `fk_website_page` | [`llx_website_page`](20-sistem.md#llx_website_page) | matches rowid |

## llx_categorie_knowledgemanagement

Categories of a knowledge record

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fk_categorie` | integer |  | Category |
| `fk_knowledgemanagement` | integer |  | Number of the knowledge record |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | matches rowid |
| `fk_knowledgemanagement` | [`llx_knowledgemanagement_knowledgerecord`](14-servis.md#llx_knowledgemanagement_knowledgerecord) | matches rowid |

## llx_element_element

Links between documents (order, shipment, invoice)

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_source` | integer |  | Number of the source record |
| `sourcetype` | varchar | 64 | Type of the source record |
| `fk_target` | integer |  | Number of the target record |
| `targettype` | varchar | 64 | Type of the target record |
| `relationtype` | varchar | 64 | Link type |

## llx_element_contact

Contacts of documents and projects

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `datecreate` | datetime |  | Creation time |
| `statut` | smallint |  | Status (4 enabled, 5 disabled) |
| `element_id` | int |  | Number of the document or project |
| `fk_c_type_contact` | int |  | Role of the contact |
| `fk_socpeople` | integer |  | Contact |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_c_type_contact` | [`llx_c_type_contact`](19-sozluk.md#llx_c_type_contact) | matches rowid |
| `fk_socpeople` | [`llx_socpeople`](01-cari.md#llx_socpeople) | matches rowid |

## llx_element_categorie

General category links

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_categorie` | integer |  | Category |
| `fk_element` | integer |  | Number of the linked record |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_categorie` | [`llx_categorie`](#llx_categorie) | matches rowid |

## llx_links

Web links attached to records

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `datea` | datetime |  | Time it was added |
| `url` | varchar | 255 | Web address |
| `label` | varchar | 255 | Name |
| `objecttype` | varchar | 255 | Type of the linked record |
| `objectid` | integer |  | Number of the linked record |
| `share` | varchar | 128 | Sharing code |

## llx_ecm_directories

Document folders

> Extra fields are in `llx_ecm_directories_extrafields`; join with `fk_object = rowid`.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `label` | varchar | 64 | Name |
| `entity` | integer |  | Company number (multi-company use) |
| `fk_parent` | integer |  | Number of the parent record |
| `description` | varchar | 255 | Description |
| `cachenbofdoc` | integer |  | Number of documents in the folder |
| `fullpath` | varchar | 750 | Full path |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |
| `date_c` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user_c` | integer |  | User who created the record |
| `fk_user_m` | integer |  | User who last changed the record |
| `note_private` | text |  | Private note |
| `note_public` | text |  | Public note |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_c` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_m` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_ecm_files

Document files

> Extra fields are in `llx_ecm_files_extrafields`; join with `fk_object = rowid`.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `ref` | varchar | 128 | Reference number |
| `label` | varchar | 128 | Name |
| `share` | varchar | 128 | Sharing code |
| `entity` | integer |  | Company number (multi-company use) |
| `filepath` | varchar | 255 | File path |
| `filename` | varchar | 255 | File name |
| `src_object_type` | varchar | 64 | Type of the linked record |
| `src_object_id` | integer |  | Number of the linked record |
| `description` | varchar | 255 | Description |
| `keywords` | varchar | 750 | Keywords |
| `content` | text |  | Content |
| `cover` | varchar | 32 | Is it the main file? |
| `position` | integer |  | Position |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |
| `date_c` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user_c` | integer |  | User who created the record |
| `fk_user_m` | integer |  | User who last changed the record |
| `note_private` | text |  | Private note |
| `note_public` | text |  | Public note |
| `geolat` | double | 24,8 | Latitude |
| `geolong` | double | 24,8 | Longitude |
| `geopoint` | point |  | Geographic point |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_c` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_m` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_onlinesignature

Online signatures

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `object_type` | varchar | 32 | Type of the linked record |
| `object_id` | integer |  | Number of the linked record |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `name` | varchar | 255 | Name |
| `ip` | varchar | 128 | IP address |

## llx_object_lang

Translations of other records

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_object` | integer |  | Number of the linked record |
| `type_object` | varchar | 32 | Type of the record |
| `property` | varchar | 32 | Translated field |
| `lang` | varchar | 5 | Language |
| `value` | text |  | Value |
| `import_key` | varchar | 14 | Import ID |
