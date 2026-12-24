# Dictionary Tables

[← Home](../README.md) · [Türkçe](../../moduller/19-sozluk.md) · 63 tables

| Table | Description |
|---|---|
| [`llx_c_country`](#llx_c_country) | Countries |
| [`llx_c_regions`](#llx_c_regions) | Regions |
| [`llx_c_departements`](#llx_c_departements) | Provinces and states |
| [`llx_c_ziptown`](#llx_c_ziptown) | Postcodes and towns |
| [`llx_c_currencies`](#llx_c_currencies) | Currency list |
| [`llx_c_tva`](#llx_c_tva) | VAT rates |
| [`llx_c_revenuestamp`](#llx_c_revenuestamp) | Revenue stamp amounts |
| [`llx_c_ecotaxe`](#llx_c_ecotaxe) | Eco taxes |
| [`llx_c_payment_term`](#llx_c_payment_term) | Payment terms |
| [`llx_c_paiement`](#llx_c_paiement) | Payment methods |
| [`llx_c_units`](#llx_c_units) | Units of measure |
| [`llx_c_barcode_type`](#llx_c_barcode_type) | Barcode types |
| [`llx_c_civility`](#llx_c_civility) | Titles (Mr, Mrs) |
| [`llx_c_typent`](#llx_c_typent) | Third party types |
| [`llx_c_effectif`](#llx_c_effectif) | Staff size ranges |
| [`llx_c_forme_juridique`](#llx_c_forme_juridique) | Legal forms |
| [`llx_c_stcomm`](#llx_c_stcomm) | Prospect statuses |
| [`llx_c_stcommcontact`](#llx_c_stcommcontact) | Prospect contact statuses |
| [`llx_c_prospectlevel`](#llx_c_prospectlevel) | Prospect potential |
| [`llx_c_prospectcontactlevel`](#llx_c_prospectcontactlevel) | Prospect contact potential levels |
| [`llx_c_propalst`](#llx_c_propalst) | Quotation statuses |
| [`llx_c_lead_status`](#llx_c_lead_status) | Lead stages |
| [`llx_c_availability`](#llx_c_availability) | Delivery times |
| [`llx_c_input_reason`](#llx_c_input_reason) | Origin of quotations and orders |
| [`llx_c_input_method`](#llx_c_input_method) | Ordering methods |
| [`llx_c_shipment_mode`](#llx_c_shipment_mode) | Shipping methods |
| [`llx_c_shipment_package_type`](#llx_c_shipment_package_type) | Package types |
| [`llx_c_incoterms`](#llx_c_incoterms) | Incoterms |
| [`llx_c_transport_mode`](#llx_c_transport_mode) | Transport modes |
| [`llx_c_invoice_subtype`](#llx_c_invoice_subtype) | Invoice subtypes |
| [`llx_c_type_fees`](#llx_c_type_fees) | Expense types |
| [`llx_c_type_contact`](#llx_c_type_contact) | Contact roles |
| [`llx_c_type_resource`](#llx_c_type_resource) | Resource types |
| [`llx_c_type_container`](#llx_c_type_container) | Web page types |
| [`llx_c_actioncomm`](#llx_c_actioncomm) | Event types |
| [`llx_c_action_trigger`](#llx_c_action_trigger) | Triggers in the system |
| [`llx_c_chargesociales`](#llx_c_chargesociales) | Types of taxes and social contributions |
| [`llx_c_accounting_category`](#llx_c_accounting_category) | Financial report groups |
| [`llx_c_accounting_report`](#llx_c_accounting_report) | Financial reports |
| [`llx_c_asset_disposal_type`](#llx_c_asset_disposal_type) | Asset disposal types |
| [`llx_c_product_nature`](#llx_c_product_nature) | Nature of products (raw material, finished) |
| [`llx_c_product_thirdparty_relation_type`](#llx_c_product_thirdparty_relation_type) | Product and third party relation types |
| [`llx_c_productbatch_qcstatus`](#llx_c_productbatch_qcstatus) | Lot quality statuses |
| [`llx_c_price_expression`](#llx_c_price_expression) | Price formulas |
| [`llx_c_price_global_variable`](#llx_c_price_global_variable) | Price formula variables |
| [`llx_c_price_global_variable_updater`](#llx_c_price_global_variable_updater) | Price variable updaters |
| [`llx_c_ticket_type`](#llx_c_ticket_type) | Ticket types |
| [`llx_c_ticket_category`](#llx_c_ticket_category) | Ticket categories |
| [`llx_c_ticket_severity`](#llx_c_ticket_severity) | Ticket severities |
| [`llx_c_ticket_resolution`](#llx_c_ticket_resolution) | Ticket resolutions |
| [`llx_c_holiday_types`](#llx_c_holiday_types) | Leave types |
| [`llx_c_hrm_department`](#llx_c_hrm_department) | Departments |
| [`llx_c_hrm_function`](#llx_c_hrm_function) | Job functions |
| [`llx_c_hrm_public_holiday`](#llx_c_hrm_public_holiday) | Public holidays |
| [`llx_c_recruitment_origin`](#llx_c_recruitment_origin) | Application origins |
| [`llx_c_partnership_type`](#llx_c_partnership_type) | Partnership types |
| [`llx_c_exp_tax_cat`](#llx_c_exp_tax_cat) | Vehicle tax categories |
| [`llx_c_exp_tax_range`](#llx_c_exp_tax_range) | Mileage ranges |
| [`llx_c_email_templates`](#llx_c_email_templates) | E-mail templates |
| [`llx_c_email_senderprofile`](#llx_c_email_senderprofile) | E-mail sender profiles |
| [`llx_c_format_cards`](#llx_c_format_cards) | Label and card formats |
| [`llx_c_paper_format`](#llx_c_paper_format) | Paper formats |
| [`llx_c_socialnetworks`](#llx_c_socialnetworks) | Social networks |

## llx_c_country

Countries

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `code` | varchar | 2 | Code |
| `code_iso` | varchar | 3 | ISO code |
| `numeric_code` | varchar | 3 | Numeric code |
| `label` | varchar | 128 | Name |
| `eec` | tinyint |  | Is an EU member? |
| `active` | tinyint |  | Is active? |
| `favorite` | tinyint |  | Is a favourite? |
| `phone_code` | integer |  | Phone country code |

## llx_c_regions

Regions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `code_region` | integer |  | Region code |
| `fk_pays` | integer |  | Country |
| `nom` | varchar | 100 | Name |
| `active` | tinyint |  | Is active? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_pays` | [`llx_c_country`](#llx_c_country) | matches rowid |

## llx_c_departements

Provinces and states

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `code_departement` | varchar | 6 | Province or state code |
| `fk_region` | integer |  | Region |
| `nom` | varchar | 50 | Name |
| `active` | tinyint |  | Is active? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_region` | [`llx_c_regions`](#llx_c_regions) | matches code_region |

## llx_c_ziptown

Postcodes and towns

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `code` | varchar | 5 | Code |
| `fk_county` | integer |  | Number of the province or state |
| `fk_pays` | integer |  | Country |
| `zip` | varchar | 10 | Postcode |
| `town` | varchar | 180 | Town |
| `active` | tinyint |  | Is active? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_county` | [`llx_c_departements`](#llx_c_departements) | matches rowid |
| `fk_pays` | [`llx_c_country`](#llx_c_country) | matches rowid |

## llx_c_currencies

Currency list

**Primary key:** `code_iso`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `code_iso` | varchar | 3 | ISO code |
| `label` | varchar | 128 | Name |
| `unicode` | varchar | 32 | Symbol codes |
| `active` | tinyint |  | Is active? |
| `max_decimal_unit` | tinyint |  | Decimals in unit prices |
| `max_decimal_tot` | tinyint |  | Decimals in totals |

## llx_c_tva

VAT rates

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `fk_pays` | integer |  | Country |
| `code` | varchar | 10 | Code |
| `type_vat` | smallint |  | Where the VAT rate applies (0 all, 1 sales, 2 purchases) |
| `taux` | double |  | Rate |
| `localtax1` | varchar | 20 | Local tax 1 |
| `localtax1_type` | varchar | 10 | Local tax 1 type |
| `localtax2` | varchar | 20 | Local tax 2 |
| `localtax2_type` | varchar | 10 | Local tax 2 type |
| `use_default` | tinyint |  | Is the default? |
| `recuperableonly` | integer |  | VAT flag specific to France |
| `note` | varchar | 128 | Note |
| `active` | tinyint |  | Is active? |
| `accountancy_code_sell` | varchar | 32 | Sales ledger account |
| `accountancy_code_buy` | varchar | 32 | Purchase ledger account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_pays` | [`llx_c_country`](#llx_c_country) | matches rowid |

## llx_c_revenuestamp

Revenue stamp amounts

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_pays` | integer |  | Country |
| `taux` | double |  | Rate |
| `revenuestamp_type` | varchar | 16 | Revenue stamp type (fixed or percentage) |
| `note` | varchar | 128 | Note |
| `active` | tinyint |  | Is active? |
| `accountancy_code_sell` | varchar | 32 | Sales ledger account |
| `accountancy_code_buy` | varchar | 32 | Purchase ledger account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_pays` | [`llx_c_country`](#llx_c_country) | matches rowid |

## llx_c_ecotaxe

Eco taxes

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `code` | varchar | 64 | Code |
| `label` | varchar | 255 | Name |
| `price` | double | 24,8 | Price |
| `fk_pays` | integer |  | Country |
| `active` | tinyint |  | Is active? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_pays` | [`llx_c_country`](#llx_c_country) | matches rowid |

## llx_c_payment_term

Payment terms

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `code` | varchar | 16 | Code |
| `sortorder` | smallint |  | Sort order |
| `active` | tinyint |  | Is active? |
| `libelle` | varchar | 255 | Name |
| `libelle_facture` | text |  | Text on the invoice |
| `type_cdr` | tinyint |  | Calculation type (0 days, 1 end of month, 2 fixed day of the month) |
| `nbjour` | smallint |  | Number of days |
| `decalage` | smallint |  | Extra days |
| `deposit_percent` | varchar | 63 | Deposit percentage |
| `module` | varchar | 32 | Module |
| `position` | integer |  | Position |

## llx_c_paiement

Payment methods

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `id` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `code` | varchar | 6 | Code |
| `libelle` | varchar | 128 | Name |
| `type` | smallint |  | Direction (0 incoming, 1 outgoing, 2 both, 3 other) |
| `active` | tinyint |  | Is active? |
| `accountancy_code` | varchar | 32 | Ledger account |
| `module` | varchar | 32 | Module |
| `position` | integer |  | Position |

## llx_c_units

Units of measure

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `code` | varchar | 3 | Code |
| `sortorder` | smallint |  | Sort order |
| `scale` | integer |  | Scale (power of ten) |
| `label` | varchar | 128 | Name |
| `short_label` | varchar | 5 | Short name |
| `unit_type` | varchar | 10 | Unit type |
| `active` | tinyint |  | Is active? |

## llx_c_barcode_type

Barcode types

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `code` | varchar | 16 | Code |
| `entity` | integer |  | Company number (multi-company use) |
| `libelle` | varchar | 128 | Name |
| `coder` | varchar | 16 | Barcode generator |
| `example` | varchar | 16 | Example |

## llx_c_civility

Titles (Mr, Mrs)

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `code` | varchar | 6 | Code |
| `label` | varchar | 128 | Name |
| `active` | tinyint |  | Is active? |
| `module` | varchar | 32 | Module |

## llx_c_typent

Third party types

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `id` | integer |  | Record number (primary key) |
| `code` | varchar | 12 | Code |
| `libelle` | varchar | 128 | Name |
| `fk_country` | integer |  | Country |
| `active` | tinyint |  | Is active? |
| `module` | varchar | 32 | Module |
| `position` | integer |  | Position |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_country` | [`llx_c_country`](#llx_c_country) | matches rowid |

## llx_c_effectif

Staff size ranges

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `id` | integer |  | Record number (primary key) |
| `code` | varchar | 12 | Code |
| `libelle` | varchar | 128 | Name |
| `active` | tinyint |  | Is active? |
| `module` | varchar | 32 | Module |

## llx_c_forme_juridique

Legal forms

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `code` | integer |  | Code |
| `fk_pays` | integer |  | Country |
| `libelle` | varchar | 255 | Name |
| `active` | tinyint |  | Is active? |
| `module` | varchar | 32 | Module |
| `position` | integer |  | Position |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_pays` | [`llx_c_country`](#llx_c_country) | matches rowid |

## llx_c_stcomm

Prospect statuses

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `id` | integer |  | Record number (primary key) |
| `code` | varchar | 24 | Code |
| `libelle` | varchar | 128 | Name |
| `picto` | varchar | 128 | Icon |
| `sortorder` | smallint |  | Sort order |
| `active` | tinyint |  | Is active? |

## llx_c_stcommcontact

Prospect contact statuses

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `id` | integer |  | Record number (primary key) |
| `code` | varchar | 12 | Code |
| `libelle` | varchar | 128 | Name |
| `picto` | varchar | 128 | Icon |
| `active` | tinyint |  | Is active? |

## llx_c_prospectlevel

Prospect potential

**Primary key:** `code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `code` | varchar | 12 | Code |
| `label` | varchar | 128 | Name |
| `sortorder` | smallint |  | Sort order |
| `active` | smallint |  | Is active? |
| `module` | varchar | 32 | Module |

## llx_c_prospectcontactlevel

Prospect contact potential levels

**Primary key:** `code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `code` | varchar | 12 | Code |
| `label` | varchar | 128 | Name |
| `sortorder` | smallint |  | Sort order |
| `active` | smallint |  | Is active? |
| `module` | varchar | 32 | Module |

## llx_c_propalst

Quotation statuses

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `id` | smallint |  | Record number (primary key) |
| `code` | varchar | 12 | Code |
| `label` | varchar | 128 | Name |
| `sortorder` | smallint |  | Sort order |
| `active` | tinyint |  | Is active? |

## llx_c_lead_status

Lead stages

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `code` | varchar | 10 | Code |
| `label` | varchar | 128 | Name |
| `position` | integer |  | Position |
| `percent` | double | 5,2 | Completion percentage |
| `active` | tinyint |  | Is active? |

## llx_c_availability

Delivery times

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `code` | varchar | 30 | Code |
| `label` | varchar | 128 | Name |
| `type_duration` | varchar | 1 | Time unit |
| `qty` | real |  | Quantity |
| `active` | tinyint |  | Is active? |
| `position` | integer |  | Position |

## llx_c_input_reason

Origin of quotations and orders

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `code` | varchar | 30 | Code |
| `label` | varchar | 128 | Name |
| `active` | tinyint |  | Is active? |
| `module` | varchar | 32 | Module |

## llx_c_input_method

Ordering methods

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `code` | varchar | 30 | Code |
| `libelle` | varchar | 128 | Name |
| `active` | tinyint |  | Is active? |
| `module` | varchar | 32 | Module |

## llx_c_shipment_mode

Shipping methods

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `tms` | timestamp |  | Last change time |
| `code` | varchar | 30 | Code |
| `libelle` | varchar | 128 | Name |
| `description` | text |  | Description |
| `tracking` | varchar | 255 | Tracking link |
| `active` | tinyint |  | Is active? |
| `module` | varchar | 32 | Module |

## llx_c_shipment_package_type

Package types

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `label` | varchar | 128 | Name |
| `description` | varchar | 255 | Description |
| `active` | integer |  | Is active? |
| `entity` | integer |  | Company number (multi-company use) |

## llx_c_incoterms

Incoterms

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `code` | varchar | 8 | Code |
| `label` | varchar | 100 | Name |
| `libelle` | varchar | 255 | Name |
| `active` | tinyint |  | Is active? |

## llx_c_transport_mode

Transport modes

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `code` | varchar | 3 | Code |
| `label` | varchar | 255 | Name |
| `active` | tinyint |  | Is active? |

## llx_c_invoice_subtype

Invoice subtypes

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `fk_country` | integer |  | Country |
| `code` | varchar | 5 | Code |
| `label` | varchar | 200 | Name |
| `active` | tinyint |  | Is active? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_country` | [`llx_c_country`](#llx_c_country) | matches rowid |

## llx_c_type_fees

Expense types

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `id` | integer |  | Record number (primary key) |
| `code` | varchar | 12 | Code |
| `label` | varchar | 128 | Name |
| `type` | integer |  | Type |
| `accountancy_code` | varchar | 32 | Ledger account |
| `active` | tinyint |  | Is active? |
| `module` | varchar | 32 | Module |
| `position` | integer |  | Position |

## llx_c_type_contact

Contact roles

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `element` | varchar | 64 | Type of the linked record |
| `source` | varchar | 8 | Source of the role (`internal` user, `external` contact) |
| `code` | varchar | 32 | Code |
| `libelle` | varchar | 128 | Name |
| `active` | tinyint |  | Is active? |
| `module` | varchar | 32 | Module |
| `position` | integer |  | Position |

## llx_c_type_resource

Resource types

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `code` | varchar | 32 | Code |
| `label` | varchar | 128 | Name |
| `active` | tinyint |  | Is active? |

## llx_c_type_container

Web page types

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `code` | varchar | 32 | Code |
| `entity` | integer |  | Company number (multi-company use) |
| `label` | varchar | 128 | Name |
| `module` | varchar | 32 | Module |
| `position` | integer |  | Position |
| `active` | tinyint |  | Is active? |

## llx_c_actioncomm

Event types

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `id` | integer |  | Record number (primary key) |
| `code` | varchar | 50 | Code |
| `type` | varchar | 50 | Type |
| `libelle` | varchar | 128 | Name |
| `module` | varchar | 50 | Module |
| `active` | tinyint |  | Is active? |
| `color` | varchar | 9 | Colour |
| `picto` | varchar | 48 | Icon |
| `position` | integer |  | Position |

## llx_c_action_trigger

Triggers in the system

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `elementtype` | varchar | 64 | Type of the linked record |
| `code` | varchar | 128 | Code |
| `label` | varchar | 128 | Name |
| `description` | varchar | 255 | Description |
| `rang` | integer |  | Line position |

## llx_c_chargesociales

Types of taxes and social contributions

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `id` | integer |  | Record number (primary key) |
| `libelle` | varchar | 128 | Name |
| `deductible` | smallint |  | Is deductible? |
| `active` | tinyint |  | Is active? |
| `code` | varchar | 24 | Code |
| `accountancy_code` | varchar | 32 | Ledger account |
| `fk_pays` | integer |  | Country |
| `module` | varchar | 32 | Module |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_pays` | [`llx_c_country`](#llx_c_country) | matches rowid |

## llx_c_accounting_category

Financial report groups

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `code` | varchar | 16 | Code |
| `label` | varchar | 255 | Name |
| `range_account` | varchar | 255 | Account range |
| `sens` | tinyint |  | Direction (0 debit, 1 credit) |
| `category_type` | tinyint |  | Group type |
| `formula` | varchar | 255 | Formula |
| `position` | integer |  | Position |
| `fk_country` | integer |  | Country |
| `active` | integer |  | Is active? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_country` | [`llx_c_country`](#llx_c_country) | matches rowid |

## llx_c_accounting_report

Financial reports

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `code` | varchar | 16 | Code |
| `label` | varchar | 255 | Name |
| `fk_country` | integer |  | Country |
| `active` | integer |  | Is active? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_country` | [`llx_c_country`](#llx_c_country) | matches rowid |

## llx_c_asset_disposal_type

Asset disposal types

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `code` | varchar | 16 | Code |
| `label` | varchar | 50 | Name |
| `active` | integer |  | Is active? |

## llx_c_product_nature

Nature of products (raw material, finished)

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `code` | tinyint |  | Code |
| `label` | varchar | 128 | Name |
| `active` | tinyint |  | Is active? |

## llx_c_product_thirdparty_relation_type

Product and third party relation types

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `code` | varchar | 24 | Code |
| `label` | varchar | 128 | Name |
| `active` | tinyint |  | Is active? |

## llx_c_productbatch_qcstatus

Lot quality statuses

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `code` | varchar | 16 | Code |
| `label` | varchar | 128 | Name |
| `active` | integer |  | Is active? |

## llx_c_price_expression

Price formulas

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `title` | varchar | 20 | Title |
| `expression` | varchar | 255 | Formula |

## llx_c_price_global_variable

Price formula variables

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `code` | varchar | 20 | Code |
| `description` | text |  | Description |
| `value` | double | 24,8 | Value |

## llx_c_price_global_variable_updater

Price variable updaters

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `type` | integer |  | Type |
| `description` | text |  | Description |
| `fk_variable` | integer |  | Number of the variable |
| `update_interval` | integer |  | Update interval in minutes |
| `next_update` | integer |  | Next update |
| `last_status` | text |  | Result of the last update |

## llx_c_ticket_type

Ticket types

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `code` | varchar | 32 | Code |
| `pos` | varchar | 32 | Position |
| `label` | varchar | 128 | Name |
| `active` | integer |  | Is active? |
| `use_default` | integer |  | Is the default? |
| `description` | varchar | 255 | Description |

## llx_c_ticket_category

Ticket categories

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `code` | varchar | 32 | Code |
| `label` | varchar | 128 | Name |
| `public` | integer |  | Is public? |
| `use_default` | integer |  | Is the default? |
| `fk_parent` | integer |  | Number of the parent record |
| `description` | varchar | 255 | Description |
| `pos` | integer |  | Position |
| `active` | integer |  | Is active? |

## llx_c_ticket_severity

Ticket severities

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `code` | varchar | 32 | Code |
| `pos` | varchar | 32 | Position |
| `label` | varchar | 128 | Name |
| `color` | varchar | 10 | Colour |
| `active` | integer |  | Is active? |
| `use_default` | integer |  | Is the default? |
| `description` | varchar | 255 | Description |

## llx_c_ticket_resolution

Ticket resolutions

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `code` | varchar | 32 | Code |
| `pos` | varchar | 32 | Position |
| `label` | varchar | 128 | Name |
| `active` | integer |  | Is active? |
| `use_default` | integer |  | Is the default? |
| `description` | varchar | 255 | Description |

## llx_c_holiday_types

Leave types

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `code` | varchar | 16 | Code |
| `label` | varchar | 255 | Name |
| `affect` | integer |  | Does it reduce the balance? |
| `delay` | integer |  | Notice period in days |
| `newbymonth` | double | 8,5 | Days earned per month |
| `fk_country` | integer |  | Country |
| `block_if_negative` | integer |  | Block when the balance is negative? |
| `sortorder` | smallint |  | Sort order |
| `active` | integer |  | Is active? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_country` | [`llx_c_country`](#llx_c_country) | matches rowid |

## llx_c_hrm_department

Departments

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `pos` | tinyint |  | Position |
| `code` | varchar | 16 | Code |
| `label` | varchar | 128 | Name |
| `active` | tinyint |  | Is active? |

## llx_c_hrm_function

Job functions

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `pos` | tinyint |  | Position |
| `code` | varchar | 16 | Code |
| `label` | varchar | 128 | Name |
| `c_level` | tinyint |  | Level |
| `active` | tinyint |  | Is active? |

## llx_c_hrm_public_holiday

Public holidays

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `id` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `fk_country` | integer |  | Country |
| `fk_departement` | integer |  | Province or state |
| `code` | varchar | 62 | Code |
| `dayrule` | varchar | 64 | Day rule (such as Easter) |
| `day` | integer |  | Day |
| `month` | integer |  | Month |
| `year` | integer |  | Year |
| `active` | integer |  | Is active? |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_country` | [`llx_c_country`](#llx_c_country) | matches rowid |
| `fk_departement` | [`llx_c_departements`](#llx_c_departements) | matches rowid |

## llx_c_recruitment_origin

Application origins

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `code` | varchar | 32 | Code |
| `label` | varchar | 128 | Name |
| `active` | tinyint |  | Is active? |

## llx_c_partnership_type

Partnership types

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `code` | varchar | 32 | Code |
| `label` | varchar | 128 | Name |
| `keyword` | varchar | 128 | Keyword |
| `active` | tinyint |  | Is active? |

## llx_c_exp_tax_cat

Vehicle tax categories

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `label` | varchar | 128 | Name |
| `entity` | integer |  | Company number (multi-company use) |
| `active` | integer |  | Is active? |

## llx_c_exp_tax_range

Mileage ranges

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_c_exp_tax_cat` | integer |  | Vehicle tax category |
| `range_ik` | double |  | Mileage range |
| `entity` | integer |  | Company number (multi-company use) |
| `active` | integer |  | Is active? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_c_exp_tax_cat` | [`llx_c_exp_tax_cat`](#llx_c_exp_tax_cat) | matches rowid |

## llx_c_email_templates

E-mail templates

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `module` | varchar | 32 | Module |
| `type_template` | varchar | 32 | Template type |
| `lang` | varchar | 6 | Language |
| `private` | smallint |  | Is private? |
| `fk_user` | integer |  | User |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `label` | varchar | 180 | Name |
| `position` | smallint |  | Position |
| `defaultfortype` | smallint |  | Is the default for this type? |
| `enabled` | varchar | 255 | Is enabled? |
| `active` | tinyint |  | Is active? |
| `email_from` | varchar | 255 | Sender e-mail |
| `email_to` | varchar | 255 | Recipient e-mail |
| `email_tocc` | varchar | 255 | CC recipients |
| `email_tobcc` | varchar | 255 | BCC recipients |
| `topic` | text |  | Subject |
| `joinfiles` | text |  | Attach files? |
| `content` | mediumtext |  | Content |
| `content_lines` | text |  | Line text |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_c_email_senderprofile

E-mail sender profiles

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `private` | smallint |  | Is private? |
| `date_creation` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `label` | varchar | 255 | Name |
| `email` | varchar | 255 | E-mail |
| `signature` | text |  | Signature |
| `position` | smallint |  | Position |
| `active` | tinyint |  | Is active? |

## llx_c_format_cards

Label and card formats

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `code` | varchar | 50 | Code |
| `name` | varchar | 50 | Name |
| `paper_size` | varchar | 20 | Paper size |
| `width` | double | 24,8 | Width |
| `height` | double | 24,8 | Height |
| `active` | integer |  | Is active? |

## llx_c_paper_format

Paper formats

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `code` | varchar | 16 | Code |
| `label` | varchar | 128 | Name |
| `width` | float | 6,2 | Width |
| `height` | float | 6,2 | Height |
| `unit` | varchar | 5 | Unit |
| `active` | tinyint |  | Is active? |
| `module` | varchar | 32 | Module |

## llx_c_socialnetworks

Social networks

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `code` | varchar | 100 | Code |
| `label` | varchar | 150 | Name |
| `url` | text |  | Web address |
| `icon` | varchar | 20 | Icon |
| `active` | tinyint |  | Is active? |
