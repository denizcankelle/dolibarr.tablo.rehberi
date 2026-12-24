# Taxes, Expenses and Loans

[← Home](../README.md) · [Türkçe](../../moduller/10-vergi-gider.md) · 17 tables

| Table | Description |
|---|---|
| [`llx_tva`](#llx_tva) | VAT declarations |
| [`llx_payment_vat`](#llx_payment_vat) | VAT payments |
| [`llx_localtax`](#llx_localtax) | Local tax payments |
| [`llx_chargesociales`](#llx_chargesociales) | Taxes and social contributions |
| [`llx_paiementcharge`](#llx_paiementcharge) | Payments of taxes and social contributions |
| [`llx_expensereport`](#llx_expensereport) | Expense reports |
| [`llx_expensereport_det`](#llx_expensereport_det) | Expense report lines |
| [`llx_expensereport_ik`](#llx_expensereport_ik) | Mileage allowance rules |
| [`llx_expensereport_rules`](#llx_expensereport_rules) | Expense report rules |
| [`llx_payment_expensereport`](#llx_payment_expensereport) | Expense report payments |
| [`llx_paymentexpensereport_expensereport`](#llx_paymentexpensereport_expensereport) | Allocation of a payment to expense reports |
| [`llx_deplacement`](#llx_deplacement) | Old trip and expense records |
| [`llx_loan`](#llx_loan) | Loans |
| [`llx_loan_schedule`](#llx_loan_schedule) | Loan schedule |
| [`llx_payment_loan`](#llx_payment_loan) | Loan payments |
| [`llx_don`](#llx_don) | Donations |
| [`llx_payment_donation`](#llx_payment_donation) | Donation payments |

## llx_tva

VAT declarations

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `tms` | timestamp |  | Last change time |
| `datec` | datetime |  | Creation time |
| `datep` | date |  | Date |
| `datev` | date |  | Value date |
| `amount` | double | 24,8 | Amount |
| `fk_typepayment` | integer |  | Payment method |
| `num_payment` | varchar | 50 | Payment or cheque number |
| `label` | varchar | 255 | Name |
| `entity` | integer |  | Company number (multi-company use) |
| `note` | text |  | Note |
| `paye` | smallint |  | Is fully paid? |
| `fk_account` | integer |  | Bank account |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_typepayment` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | matches id |
| `fk_account` | [`llx_bank_account`](08-banka.md#llx_bank_account) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_payment_vat

VAT payments

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_tva` | integer |  | VAT declaration |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `datep` | datetime |  | Date |
| `amount` | double | 24,8 | Amount |
| `fk_typepaiement` | integer |  | Payment method |
| `num_paiement` | varchar | 50 | Payment or cheque number |
| `note` | text |  | Note |
| `fk_bank` | integer |  | Bank movement |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_tva` | [`llx_tva`](#llx_tva) | matches rowid |
| `fk_typepaiement` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | matches id |
| `fk_bank` | [`llx_bank`](08-banka.md#llx_bank) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_localtax

Local tax payments

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `localtaxtype` | tinyint |  | Local tax type |
| `tms` | timestamp |  | Last change time |
| `datep` | date |  | Date |
| `datev` | date |  | Value date |
| `amount` | double |  | Amount |
| `label` | varchar | 255 | Name |
| `note` | text |  | Note |
| `fk_bank` | integer |  | Bank movement |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_bank` | [`llx_bank`](08-banka.md#llx_bank) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_chargesociales

Taxes and social contributions

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `ref` | varchar | 16 | Reference number |
| `date_ech` | datetime |  | Payment due date |
| `libelle` | varchar | 80 | Name |
| `entity` | integer |  | Company number (multi-company use) |
| `tms` | timestamp |  | Last change time |
| `date_creation` | datetime |  | Creation time |
| `date_valid` | datetime |  | Validation date |
| `fk_user` | integer |  | User |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `fk_user_valid` | integer |  | User who validated it |
| `fk_type` | integer |  | Type code |
| `fk_account` | integer |  | Bank account |
| `fk_mode_reglement` | integer |  | Payment method |
| `amount` | double | 24,8 | Amount |
| `paye` | smallint |  | Is fully paid? |
| `periode` | date |  | Period it belongs to |
| `fk_projet` | integer |  | Project |
| `note_private` | text |  | Private note |
| `note_public` | text |  | Public note |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_account` | [`llx_bank_account`](08-banka.md#llx_bank_account) | matches rowid |
| `fk_mode_reglement` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | matches id |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |

## llx_paiementcharge

Payments of taxes and social contributions

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_charge` | integer |  | Tax or social contribution number |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `datep` | datetime |  | Date |
| `amount` | double | 24,8 | Amount |
| `fk_typepaiement` | integer |  | Payment method |
| `num_paiement` | varchar | 50 | Payment or cheque number |
| `note` | text |  | Note |
| `fk_bank` | integer |  | Bank movement |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_charge` | [`llx_chargesociales`](#llx_chargesociales) | matches rowid |
| `fk_typepaiement` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | matches id |
| `fk_bank` | [`llx_bank`](08-banka.md#llx_bank) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_expensereport

Expense reports

> Extra fields are in `llx_expensereport_extrafields`; join with `fk_object = rowid`.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `ref` | varchar | 50 | Reference number |
| `entity` | integer |  | Company number (multi-company use) |
| `ref_ext` | integer |  | Reference in an external system |
| `total_ht` | double | 24,8 | Total excluding VAT |
| `total_tva` | double | 24,8 | Total VAT |
| `localtax1` | double | 24,8 | Local tax 1 |
| `localtax2` | double | 24,8 | Local tax 2 |
| `total_ttc` | double | 24,8 | Total including VAT |
| `date_debut` | date |  | Start date |
| `date_fin` | date |  | End date |
| `date_create` | datetime |  | Creation time |
| `date_valid` | datetime |  | Validation date |
| `date_approve` | datetime |  | Approval date |
| `date_refuse` | datetime |  | Rejection date |
| `date_cancel` | datetime |  | Cancellation date |
| `tms` | timestamp |  | Last change time |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `fk_user_valid` | integer |  | User who validated it |
| `fk_user_validator` | integer |  | User who will approve it |
| `fk_user_approve` | integer |  | User who approved it |
| `fk_user_refuse` | integer |  | User who refused it |
| `fk_user_cancel` | integer |  | User who cancelled it |
| `fk_statut` | integer |  | Status (0 draft, 2 waiting for approval, 4 cancelled, 5 approved, 6 paid, 99 refused) |
| `fk_c_paiement` | integer |  | Payment method |
| `paid` | smallint |  | Is paid? |
| `note_public` | text |  | Public note |
| `note_private` | text |  | Private note |
| `detail_refuse` | varchar | 255 | Rejection reason |
| `detail_cancel` | varchar | 255 | Reason for cancellation |
| `integration_compta` | integer |  | Has it been posted? |
| `fk_bank_account` | integer |  | Bank account |
| `model_pdf` | varchar | 255 | PDF template |
| `last_main_doc` | varchar | 255 | Last generated document file |
| `fk_multicurrency` | integer |  | Currency |
| `multicurrency_code` | varchar | 3 | Currency of the document |
| `multicurrency_tx` | double | 24,8 | Exchange rate at document time |
| `multicurrency_total_ht` | double | 24,8 | Total excluding VAT (document currency) |
| `multicurrency_total_tva` | double | 24,8 | Total VAT (document currency) |
| `multicurrency_total_ttc` | double | 24,8 | Total including VAT (document currency) |
| `import_key` | varchar | 14 | Import ID |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_validator` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_approve` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_refuse` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_cancel` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_bank_account` | [`llx_bank_account`](08-banka.md#llx_bank_account) | matches rowid |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | matches rowid |

## llx_expensereport_det

Expense report lines

> Extra fields are in `llx_expensereport_det_extrafields`; join with `fk_object = rowid`.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_expensereport` | integer |  | Expense report |
| `docnumber` | varchar | 128 | Receipt number |
| `fk_c_type_fees` | integer |  | Expense type |
| `fk_c_exp_tax_cat` | integer |  | Vehicle tax category |
| `fk_projet` | integer |  | Project |
| `comments` | text |  | Description |
| `product_type` | integer |  | Line type (0 product, 1 service) |
| `qty` | real |  | Quantity |
| `subprice` | double | 24,8 | Unit price excluding VAT |
| `subprice_ttc` | double | 24,8 | Unit price including VAT |
| `value_unit` | double | 24,8 | Unit amount including VAT |
| `remise_percent` | real |  | Discount percentage |
| `vat_src_code` | varchar | 10 | VAT rate code |
| `tva_tx` | double | 7,4 | VAT rate |
| `localtax1_tx` | double | 7,4 | Local tax 1 rate |
| `localtax1_type` | varchar | 10 | Local tax 1 type |
| `localtax2_tx` | double | 7,4 | Local tax 2 rate |
| `localtax2_type` | varchar | 10 | Local tax 2 type |
| `total_ht` | double | 24,8 | Total excluding VAT |
| `total_tva` | double | 24,8 | Total VAT |
| `total_localtax1` | double | 24,8 | Total local tax 1 |
| `total_localtax2` | double | 24,8 | Total local tax 2 |
| `total_ttc` | double | 24,8 | Total including VAT |
| `date` | date |  | Date |
| `info_bits` | integer |  | VAT flag specific to France |
| `special_code` | integer |  | Special line code |
| `fk_multicurrency` | integer |  | Currency |
| `multicurrency_code` | varchar | 3 | Currency of the document |
| `multicurrency_subprice` | double | 24,8 | Unit price (document currency) |
| `multicurrency_subprice_ttc` | double | 24,8 | Unit price including VAT (document currency) |
| `multicurrency_total_ht` | double | 24,8 | Total excluding VAT (document currency) |
| `multicurrency_total_tva` | double | 24,8 | Total VAT (document currency) |
| `multicurrency_total_ttc` | double | 24,8 | Total including VAT (document currency) |
| `fk_facture` | integer |  | Customer invoice |
| `fk_ecm_files` | integer |  | Document file |
| `fk_code_ventilation` | integer |  | Ledger account the line is bound to |
| `rang` | integer |  | Line position |
| `import_key` | varchar | 14 | Import ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_expensereport` | [`llx_expensereport`](#llx_expensereport) | matches rowid |
| `fk_c_exp_tax_cat` | [`llx_c_exp_tax_cat`](19-sozluk.md#llx_c_exp_tax_cat) | matches rowid |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |
| `fk_multicurrency` | [`llx_multicurrency`](09-muhasebe.md#llx_multicurrency) | matches rowid |
| `fk_facture` | [`llx_facture`](06-satis-fatura.md#llx_facture) | matches rowid |
| `fk_ecm_files` | [`llx_ecm_files`](18-kategori.md#llx_ecm_files) | matches rowid |
| `fk_code_ventilation` | [`llx_accounting_account`](09-muhasebe.md#llx_accounting_account) | matches rowid |

## llx_expensereport_ik

Mileage allowance rules

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `fk_c_exp_tax_cat` | integer |  | Vehicle tax category |
| `fk_range` | integer |  | Number of the mileage range |
| `coef` | double |  | Coefficient |
| `ikoffset` | double |  | Fixed extra amount |
| `active` | integer |  | Is active? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_c_exp_tax_cat` | [`llx_c_exp_tax_cat`](19-sozluk.md#llx_c_exp_tax_cat) | matches rowid |

## llx_expensereport_rules

Expense report rules

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `datee` | datetime |  | End date |
| `amount` | double | 24,8 | Amount |
| `restrictive` | tinyint |  | Is it a hard limit? |
| `fk_user` | integer |  | User |
| `fk_usergroup` | integer |  | User group |
| `fk_c_type_fees` | integer |  | Expense type |
| `code_expense_rules_type` | varchar | 50 | Rule type |
| `is_for_all` | tinyint |  | Does it apply to everyone? |
| `entity` | integer |  | Company number (multi-company use) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_usergroup` | [`llx_usergroup`](20-sistem.md#llx_usergroup) | matches rowid |

## llx_payment_expensereport

Expense report payments

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_expensereport` | integer |  | Expense report |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `datep` | datetime |  | Date |
| `amount` | double | 24,8 | Amount |
| `fk_typepayment` | integer |  | Payment method |
| `num_payment` | varchar | 50 | Payment or cheque number |
| `note` | text |  | Note |
| `fk_bank` | integer |  | Bank movement |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_expensereport` | [`llx_expensereport`](#llx_expensereport) | matches rowid |
| `fk_typepayment` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | matches id |
| `fk_bank` | [`llx_bank`](08-banka.md#llx_bank) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_paymentexpensereport_expensereport

Allocation of a payment to expense reports

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_payment` | integer |  | Number of the payment |
| `fk_expensereport` | integer |  | Expense report |
| `amount` | double | 24,8 | Amount |
| `multicurrency_code` | varchar | 3 | Currency of the document |
| `multicurrency_tx` | double | 24,8 | Exchange rate at document time |
| `multicurrency_amount` | double | 24,8 | Amount (document currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_expensereport` | [`llx_expensereport`](#llx_expensereport) | matches rowid |

## llx_deplacement

Old trip and expense records

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `ref` | varchar | 30 | Reference number |
| `entity` | integer |  | Company number (multi-company use) |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `dated` | datetime |  | Start date |
| `fk_user` | integer |  | User |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `type` | varchar | 12 | Type |
| `fk_statut` | integer |  | Status |
| `km` | real |  | Kilometres |
| `fk_soc` | integer |  | Third party |
| `fk_projet` | integer |  | Project |
| `note_private` | text |  | Private note |
| `note_public` | text |  | Public note |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |

## llx_loan

Loans

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `entity` | integer |  | Company number (multi-company use) |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `label` | varchar | 80 | Name |
| `fk_bank` | integer |  | Bank movement |
| `capital` | double | 24,8 | Capital or principal |
| `insurance_amount` | double | 24,8 | Insurance amount |
| `datestart` | date |  | Start date |
| `dateend` | date |  | End date |
| `nbterm` | real |  | Number of instalments |
| `rate` | double |  | Rate |
| `note_private` | text |  | Private note |
| `note_public` | text |  | Public note |
| `capital_position` | double | 24,8 | Remaining principal |
| `date_position` | date |  | Date of the remaining principal |
| `paid` | smallint |  | Is paid? |
| `accountancy_account_capital` | varchar | 32 | Principal ledger account |
| `accountancy_account_insurance` | varchar | 32 | Insurance ledger account |
| `accountancy_account_interest` | varchar | 32 | Interest ledger account |
| `fk_projet` | integer |  | Project |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `active` | tinyint |  | Is active? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_bank` | [`llx_bank`](08-banka.md#llx_bank) | matches rowid |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_loan_schedule

Loan schedule

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_loan` | integer |  | Loan |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `datep` | datetime |  | Date |
| `amount_capital` | double | 24,8 | Principal amount |
| `amount_insurance` | double | 24,8 | Insurance amount |
| `amount_interest` | double | 24,8 | Interest amount |
| `fk_typepayment` | integer |  | Payment method |
| `num_payment` | varchar | 50 | Payment or cheque number |
| `note_private` | text |  | Private note |
| `note_public` | text |  | Public note |
| `fk_bank` | integer |  | Bank movement |
| `fk_payment_loan` | integer |  | Loan payment |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_loan` | [`llx_loan`](#llx_loan) | matches rowid |
| `fk_typepayment` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | matches id |
| `fk_bank` | [`llx_bank`](08-banka.md#llx_bank) | matches rowid |
| `fk_payment_loan` | [`llx_payment_loan`](#llx_payment_loan) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_payment_loan

Loan payments

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_loan` | integer |  | Loan |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `datep` | datetime |  | Date |
| `amount_capital` | double | 24,8 | Principal amount |
| `amount_insurance` | double | 24,8 | Insurance amount |
| `amount_interest` | double | 24,8 | Interest amount |
| `fk_typepayment` | integer |  | Payment method |
| `num_payment` | varchar | 50 | Payment or cheque number |
| `note_private` | text |  | Private note |
| `note_public` | text |  | Public note |
| `fk_bank` | integer |  | Bank movement |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_loan` | [`llx_loan`](#llx_loan) | matches rowid |
| `fk_typepayment` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | matches id |
| `fk_bank` | [`llx_bank`](08-banka.md#llx_bank) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_don

Donations

> Extra fields are in `llx_don_extrafields`; join with `fk_object = rowid`.

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `ref` | varchar | 30 | Reference number |
| `entity` | integer |  | Company number (multi-company use) |
| `tms` | timestamp |  | Last change time |
| `fk_statut` | smallint |  | Status |
| `datedon` | datetime |  | Donation date |
| `amount` | double | 24,8 | Amount |
| `fk_payment` | integer |  | Number of the payment |
| `paid` | smallint |  | Is paid? |
| `fk_soc` | integer |  | Third party |
| `firstname` | varchar | 50 | First name |
| `lastname` | varchar | 50 | Last name |
| `societe` | varchar | 50 | Organisation name |
| `address` | text |  | Address |
| `zip` | varchar | 30 | Postcode |
| `town` | varchar | 50 | Town |
| `country` | varchar | 50 | Country |
| `fk_country` | integer |  | Country |
| `email` | varchar | 255 | E-mail |
| `phone` | varchar | 24 | Phone |
| `phone_mobile` | varchar | 24 | Mobile phone |
| `public` | smallint |  | Is public? |
| `fk_projet` | integer |  | Project |
| `datec` | datetime |  | Creation time |
| `fk_user_author` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |
| `date_valid` | datetime |  | Validation date |
| `fk_user_valid` | integer |  | User who validated it |
| `note_private` | text |  | Private note |
| `note_public` | text |  | Public note |
| `model_pdf` | varchar | 255 | PDF template |
| `import_key` | varchar | 14 | Import ID |
| `extraparams` | varchar | 255 | Extra parameters (JSON) |
| `ip` | varchar | 250 | IP address |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | matches rowid |
| `country` | [`llx_c_country`](19-sozluk.md#llx_c_country) | matches rowid |
| `fk_country` | [`llx_c_country`](19-sozluk.md#llx_c_country) | matches rowid |
| `fk_projet` | [`llx_projet`](13-proje.md#llx_projet) | matches rowid |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | matches rowid |

## llx_payment_donation

Donation payments

**Primary key:** `rowid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rowid` | integer |  | Record number (primary key) |
| `fk_donation` | integer |  | Donation |
| `datec` | datetime |  | Creation time |
| `tms` | timestamp |  | Last change time |
| `datep` | datetime |  | Date |
| `amount` | double | 24,8 | Amount |
| `fk_typepayment` | integer |  | Payment method |
| `num_payment` | varchar | 50 | Payment or cheque number |
| `note` | text |  | Note |
| `ext_payment_id` | varchar | 255 | External payment ID |
| `ext_payment_site` | varchar | 128 | External payment system |
| `fk_bank` | integer |  | Bank movement |
| `fk_user_creat` | integer |  | User who created the record |
| `fk_user_modif` | integer |  | User who last changed the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fk_donation` | [`llx_don`](#llx_don) | matches rowid |
| `fk_typepayment` | [`llx_c_paiement`](19-sozluk.md#llx_c_paiement) | matches id |
| `fk_bank` | [`llx_bank`](08-banka.md#llx_bank) | matches rowid |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | matches rowid |
