# Accounting

[← Home](../README.md) · [Türkçe](../../moduller/09-muhasebe.md) · 20 tables

| Table | Description |
|---|---|
| [`llx_accounting_account`](#llx_accounting_account) | Chart of accounts |
| [`llx_accounting_bookkeeping`](#llx_accounting_bookkeeping) | General ledger (journal lines) |
| [`llx_accounting_bookkeeping_tmp`](#llx_accounting_bookkeeping_tmp) | Draft ledger lines |
| [`llx_accounting_bookkeeping_piece`](#llx_accounting_bookkeeping_piece) | Ledger entry numbers |
| [`llx_accounting_journal`](#llx_accounting_journal) | Accounting journals |
| [`llx_accounting_fiscalyear`](#llx_accounting_fiscalyear) | Fiscal years |
| [`llx_accounting_system`](#llx_accounting_system) | Chart of accounts models |
| [`llx_accounting_groups_account`](#llx_accounting_groups_account) | Account groups |
| [`llx_accounting_category_account`](#llx_accounting_category_account) | Accounts of a report group |
| [`llx_accounting_transaction_template`](#llx_accounting_transaction_template) | Ledger entry templates |
| [`llx_accounting_transaction_template_det`](#llx_accounting_transaction_template_det) | Lines of an entry template |
| [`llx_accounting_analytic_account`](#llx_accounting_analytic_account) | Analytic accounts |
| [`llx_accounting_analytic_axis`](#llx_accounting_analytic_axis) | Analytic axes |
| [`llx_accounting_analytic_distribution`](#llx_accounting_analytic_distribution) | Analytic distribution of lines |
| [`llx_accounting_balance_snapshot`](#llx_accounting_balance_snapshot) | Stored trial balance snapshots |
| [`llx_budget`](#llx_budget) | Budgets |
| [`llx_budget_lines`](#llx_budget_lines) | Budget lines |
| [`llx_intracommreport`](#llx_intracommreport) | Intra-EU trade reports |
| [`llx_multicurrency`](#llx_multicurrency) | Currencies |
| [`llx_multicurrency_rate`](#llx_multicurrency_rate) | Currency rates |

## llx_accounting_account

Chart of accounts

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | bigint |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_pcg_version` | varchar | 32 | Chart of accounts model |
| `pcg_type` | varchar | 60 | Account group |
| `account_number` | varchar | 32 | Ledger account |
| `account_parent` | integer |  | Parent account |
| `label` | varchar | 255 | Name |
| `labelshort` | varchar | 255 | Short name |
| `fk_accounting_category` | integer |  | Financial report group |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `active` | tinyint |  | Is active? |
| `centralized` | tinyint |  | Is it centralised in journals? |
| `reconcilable` | tinyint |  | Can it be matched? |
| `import_key` | varchar | 14 | Import ID |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_pcg_version` | [`llx_accounting_system`](#llx_accounting_system) | matches pcg_version |
| `fk_accounting_category` | [`llx_c_accounting_category`](19-sozluk.md#llx_c_accounting_category) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_accounting_bookkeeping

General ledger (journal lines)

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `ref` | varchar | 30 | Reference number |
| `piece_num` | integer |  | Entry number |
| `doc_date` | date |  | Document date |
| `doc_type` | varchar | 30 | Document type |
| `doc_ref` | varchar | 300 | Document reference |
| `fk_doc` | integer |  | Record number of the document |
| `fk_docdet` | integer |  | Record number of the document line |
| `thirdparty_code` | varchar | 32 | Third party code |
| `subledger_account` | varchar | 32 | Subledger account |
| `subledger_label` | varchar | 255 | Subledger label |
| `numero_compte` | varchar | 32 | Ledger account |
| `label_compte` | varchar | 255 | Account name |
| `label_operation` | varchar | 255 | Description of the operation |
| `debit` | double | 24,8 | Debit |
| `credit` | double | 24,8 | Credit |
| `montant` | double | 24,8 | Amount |
| `sens` | varchar | 1 | Direction (0 debit, 1 credit) |
| `multicurrency_amount` | double | 24,8 | Amount (document currency) |
| `multicurrency_code` | varchar | 255 | Currency of the document |
| `matching_general` | tinyint |  | General matching |
| `lettering_code` | varchar | 255 | Matching code |
| `date_lettering` | datetime |  | Matching date |
| `date_lim_reglement` | datetime |  | Payment due date |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `date_creation` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user` | integer |  | User |
| `code_journal` | varchar | 32 | Journal code |
| `journal_label` | varchar | 255 | Journal name |
| `date_validated` | datetime |  | Date it was locked |
| `date_export` | datetime |  | Export date |
| `import_key` | varchar | 14 | Import ID |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_accounting_bookkeeping_tmp

Draft ledger lines

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `ref` | varchar | 30 | Reference number |
| `entity` | integer |  | Company number (multi-company use) |
| `doc_date` | date |  | Document date |
| `doc_type` | varchar | 30 | Document type |
| `doc_ref` | varchar | 300 | Document reference |
| `fk_doc` | integer |  | Record number of the document |
| `fk_docdet` | integer |  | Record number of the document line |
| `thirdparty_code` | varchar | 32 | Third party code |
| `subledger_account` | varchar | 32 | Subledger account |
| `subledger_label` | varchar | 255 | Subledger label |
| `numero_compte` | varchar | 32 | Ledger account |
| `label_compte` | varchar | 255 | Account name |
| `label_operation` | varchar | 255 | Description of the operation |
| `debit` | double | 24,8 | Debit |
| `credit` | double | 24,8 | Credit |
| `montant` | double | 24,8 | Amount |
| `sens` | varchar | 1 | Direction (0 debit, 1 credit) |
| `multicurrency_amount` | double | 24,8 | Amount (document currency) |
| `multicurrency_code` | varchar | 255 | Currency of the document |
| `matching_general` | tinyint |  | General matching |
| `lettering_code` | varchar | 255 | Matching code |
| `date_lettering` | datetime |  | Matching date |
| `date_lim_reglement` | datetime |  | Payment due date |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `date_creation` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user` | integer |  | User |
| `code_journal` | varchar | 32 | Journal code |
| `journal_label` | varchar | 255 | Journal name |
| `piece_num` | integer |  | Entry number |
| `date_validated` | datetime |  | Date it was locked |
| `import_key` | varchar | 14 | Import ID |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_accounting_bookkeeping_piece

Ledger entry numbers

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `ref` | varchar | 128 | Reference number |
| `tms` | timestamp |  | Last change time |
| `datec` | datetime |  | Creation time |
| `datep` | date |  | Date |
| `statut` | smallint |  | Status |
| `note_private` | text |  | Private note |
| `note_public` | text |  | Public note |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `fk_user_valid` | integer |  | User who validated it |
| `fk_user_closing` | integer |  | User who closed it |
| `import_key` | varchar | 14 | Import ID |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_closing` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_accounting_journal

Accounting journals

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `code` | varchar | 32 | Code |
| `label` | varchar | 128 | Name |
| `nature` | smallint |  | Journal type |
| `active` | smallint |  | Is active? |

## llx_accounting_fiscalyear

Fiscal years

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `label` | varchar | 128 | Name |
| `date_start` | date |  | Start date |
| `date_end` | date |  | End date |
| `statut` | tinyint |  | Status |
| `entity` | integer |  | Company number (multi-company use) |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_accounting_system

Chart of accounts models

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_country` | integer |  | Country |
| `pcg_version` | varchar | 32 | Chart of accounts model |
| `label` | varchar | 128 | Name |
| `active` | smallint |  | Is active? |
| `date_creation` | datetime |  | Creation time |
| `fk_user_author` | integer |  | User who created the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_country` | [`llx_c_country`](19-sozluk.md#llx_c_country) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_accounting_groups_account

Account groups

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_accounting_account` | integer |  | Ledger account |
| `fk_c_accounting_category` | integer |  | Financial report group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_accounting_account` | [`llx_accounting_account`](#llx_accounting_account) | matches rowid |
| `fk_c_accounting_category` | [`llx_c_accounting_category`](19-sozluk.md#llx_c_accounting_category) | matches rowid |

## llx_accounting_category_account

Accounts of a report group

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_accounting_category` | integer |  | Financial report group |
| `fk_accounting_account` | bigint |  | Ledger account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_accounting_category` | [`llx_c_accounting_category`](19-sozluk.md#llx_c_accounting_category) | matches rowid |
| `fk_accounting_account` | [`llx_accounting_account`](#llx_accounting_account) | matches rowid |

## llx_accounting_transaction_template

Ledger entry templates

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `code` | varchar | 128 | Code |
| `label` | varchar | 255 | Name |
| `date_creation` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_accounting_transaction_template_det

Lines of an entry template

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_transaction_template` | integer |  | Ledger entry template |
| `general_account` | varchar | 32 | Ledger account |
| `general_label` | varchar | 255 | Account name |
| `subledger_account` | varchar | 32 | Subledger account |
| `subledger_label` | varchar | 255 | Subledger label |
| `operation_label` | varchar | 255 | Description of the operation |
| `debit` | double | 24,8 | Debit |
| `credit` | double | 24,8 | Credit |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_transaction_template` | [`llx_accounting_transaction_template`](#llx_accounting_transaction_template) | matches rowid |

## llx_accounting_analytic_account

Analytic accounts

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `label` | varchar | 255 | Name |
| `code` | varchar | 32 | Code |
| `description` | text |  | Description |
| `fk_axis` | integer |  | Analytic axis |
| `active` | integer |  | Is active? |
| `entity` | integer |  | Company number (multi-company use) |
| `date_start` | date |  | Start date |
| `date_end` | date |  | End date |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_axis` | [`llx_accounting_analytic_axis`](#llx_accounting_analytic_axis) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_accounting_analytic_axis

Analytic axes

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `label` | varchar | 255 | Name |
| `code` | varchar | 32 | Code |
| `active` | integer |  | Is active? |
| `entity` | integer |  | Company number (multi-company use) |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_accounting_analytic_distribution

Analytic distribution of lines

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_source_line` | integer |  | Ledger line |
| `sourcetype` | varchar | 32 | Type of the source record |
| `fk_analytic_account` | integer |  | Analytic account |
| `percentage` | real |  | Percentage |
| `amount` | double | 24,8 | Amount |
| `entity` | integer |  | Company number (multi-company use) |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_source_line` | [`llx_accounting_bookkeeping`](#llx_accounting_bookkeeping) | matches rowid |
| `fk_analytic_account` | [`llx_accounting_analytic_account`](#llx_accounting_analytic_account) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_accounting_balance_snapshot

Stored trial balance snapshots

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `fk_fiscalyear` | integer |  | Fiscal year |
| `account_number` | varchar | 32 | Ledger account |
| `account_label` | varchar | 255 | Account name |
| `subledger_account` | varchar | 32 | Subledger account |
| `subledger_label` | varchar | 255 | Subledger label |
| `debit` | double | 24,8 | Debit |
| `credit` | double | 24,8 | Credit |
| `date_snapshot` | datetime |  | Trial balance date |
| `tms` | timestamp |  | Last change time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_fiscalyear` | [`llx_accounting_fiscalyear`](#llx_accounting_fiscalyear) | matches rowid |

## llx_budget

Budgets

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `label` | varchar | 255 | Name |
| `status` | integer |  | Status |
| `note` | text |  | Note |
| `date_start` | date |  | Start date |
| `date_end` | date |  | End date |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `import_key` | integer |  | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_budget_lines

Budget lines

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_budget` | integer |  | Budget |
| `fk_project_ids` | varchar | 180 | Numbers of the projects |
| `amount` | double | 24,8 | Amount |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `import_key` | integer |  | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_budget` | [`llx_budget`](#llx_budget) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_intracommreport

Intra-EU trade reports

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `ref` | varchar | 30 | Reference number |
| `entity` | integer |  | Company number (multi-company use) |
| `type_declaration` | varchar | 32 | Declaration type |
| `periods` | varchar | 32 | Period |
| `mode` | varchar | 32 | Mode |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |

## llx_multicurrency

Currencies

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `date_create` | datetime |  | Creation time |
| `code` | varchar | 255 | Code |
| `name` | varchar | 255 | Name |
| `entity` | integer |  | Company number (multi-company use) |
| `fk_user` | integer |  | User |
| `tms` | timestamp |  | Last change time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_multicurrency_rate

Currency rates

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `date_sync` | datetime |  | Date of the rate |
| `rate` | double |  | Rate |
| `rate_direct` | double |  | Inverse rate |
| `fk_multicurrency` | integer |  | Currency |
| `entity` | integer |  | Company number (multi-company use) |
| `tms` | timestamp |  | Last change time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_multicurrency` | [`llx_multicurrency`](#llx_multicurrency) | matches rowid |
