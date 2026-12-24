# Most Used Tables and Codes

[← Home](../README.md)

## Where to start

| Looking for | Table |
|---|---|
| Customers, vendors | [`llx_societe`](../modules/01-cari.md#llx_societe) |
| Contacts | [`llx_socpeople`](../modules/01-cari.md#llx_socpeople) |
| Products, services | [`llx_product`](../modules/02-urun.md#llx_product) |
| Stock quantity | [`llx_product_stock`](../modules/03-stok.md#llx_product_stock), [`llx_product_batch`](../modules/03-stok.md#llx_product_batch) |
| Stock movements | [`llx_stock_mouvement`](../modules/03-stok.md#llx_stock_mouvement) |
| Warehouses | [`llx_entrepot`](../modules/03-stok.md#llx_entrepot) |
| Quotations | [`llx_propal`](../modules/04-satis.md#llx_propal), [`llx_propaldet`](../modules/04-satis.md#llx_propaldet) |
| Sales orders | [`llx_commande`](../modules/04-satis.md#llx_commande), [`llx_commandedet`](../modules/04-satis.md#llx_commandedet) |
| Shipments | [`llx_expedition`](../modules/05-sevkiyat.md#llx_expedition), [`llx_expeditiondet`](../modules/05-sevkiyat.md#llx_expeditiondet) |
| Customer invoices | [`llx_facture`](../modules/06-satis-fatura.md#llx_facture), [`llx_facturedet`](../modules/06-satis-fatura.md#llx_facturedet) |
| Customer payments | [`llx_paiement`](../modules/06-satis-fatura.md#llx_paiement), [`llx_paiement_facture`](../modules/06-satis-fatura.md#llx_paiement_facture) |
| Purchase orders | [`llx_commande_fournisseur`](../modules/07-satinalma.md#llx_commande_fournisseur), [`llx_commande_fournisseurdet`](../modules/07-satinalma.md#llx_commande_fournisseurdet) |
| Vendor invoices | [`llx_facture_fourn`](../modules/07-satinalma.md#llx_facture_fourn), [`llx_facture_fourn_det`](../modules/07-satinalma.md#llx_facture_fourn_det) |
| Vendor payments | [`llx_paiementfourn`](../modules/07-satinalma.md#llx_paiementfourn), [`llx_paiementfourn_facturefourn`](../modules/07-satinalma.md#llx_paiementfourn_facturefourn) |
| Bank and cash | [`llx_bank_account`](../modules/08-banka.md#llx_bank_account), [`llx_bank`](../modules/08-banka.md#llx_bank) |
| General ledger | [`llx_accounting_bookkeeping`](../modules/09-muhasebe.md#llx_accounting_bookkeeping), [`llx_accounting_account`](../modules/09-muhasebe.md#llx_accounting_account) |
| Manufacturing | [`llx_mrp_mo`](../modules/12-uretim.md#llx_mrp_mo), [`llx_mrp_production`](../modules/12-uretim.md#llx_mrp_production), [`llx_bom_bom`](../modules/12-uretim.md#llx_bom_bom) |
| Projects, time spent | [`llx_projet`](../modules/13-proje.md#llx_projet), [`llx_projet_task`](../modules/13-proje.md#llx_projet_task), [`llx_element_time`](../modules/13-proje.md#llx_element_time) |
| Support tickets | [`llx_ticket`](../modules/14-servis.md#llx_ticket) |
| Employees, leave | [`llx_user`](../modules/16-ik.md#llx_user), [`llx_holiday`](../modules/16-ik.md#llx_holiday) |
| Document links | [`llx_element_element`](../modules/18-kategori.md#llx_element_element) |
| Settings | [`llx_const`](../modules/20-sistem.md#llx_const) |

## Basic concepts

### Table prefix: `llx_`

The `llx_` at the start of table names can be changed during installation. If yours is different, look at `$dolibarr_main_db_prefix` in `conf/conf.php` and change it in the queries.

### French field names

Some tables and fields have French names: `facture` invoice, `commande` order, `societe` third party, `entrepot` warehouse, `paiement` payment, `fournisseur` vendor.

| Ending or name | Meaning |
|---|---|
| `_ht` | Excluding VAT |
| `_tva` | VAT |
| `_ttc` | Including VAT |
| `det` | Line table |
| `fk_` | Number of another record |
| `multicurrency_` | In the currency of the document |

### Company: `entity`

In multi-company installations the number of each company is in `entity`. With a single company the value is 1.

### Extra fields

Fields added by your company are in separate tables ending in `_extrafields`, joined by `fk_object`. Their definitions are in [`llx_extrafields`](../modules/20-sistem.md#llx_extrafields).

```sql
SELECT s.nom, x.*
FROM llx_societe s
LEFT JOIN llx_societe_extrafields x ON x.fk_object = s.rowid;
```

### Document chain

The link from quotation to order, shipment and invoice is in [`llx_element_element`](../modules/18-kategori.md#llx_element_element). The types of the source and target are in `sourcetype` and `targettype`.

## Code lists

### `llx_facture.fk_statut`: invoice status

| Code | Meaning |
|---|---|
| 0 | Draft |
| 1 | Validated, unpaid |
| 2 | Closed |
| 3 | Abandoned |

### `llx_facture.type`: invoice type

| Code | Meaning |
|---|---|
| 0 | Standard |
| 1 | Replacement |
| 2 | Credit note |
| 3 | Deposit |
| 4 | Proforma |
| 5 | Progress billing |

### `llx_propal.fk_statut`: quotation status

| Code | Meaning |
|---|---|
| -1 | Cancelled |
| 0 | Draft |
| 1 | Validated |
| 2 | Signed |
| 3 | Not signed |
| 4 | Billed |

### `llx_commande.fk_statut`: sales order status

| Code | Meaning |
|---|---|
| -1 | Cancelled |
| 0 | Draft |
| 1 | Validated |
| 2 | Shipment in process |
| 3 | Delivered |

### `llx_commande_fournisseur.fk_statut`: purchase order status

| Code | Meaning |
|---|---|
| 0 | Draft |
| 1 | Validated |
| 2 | Approved |
| 3 | Ordered |
| 4 | Partly received |
| 5 | Fully received |
| 6, 7 | Cancelled |
| 9 | Refused |

### `llx_expedition.fk_statut`: shipment status

| Code | Meaning |
|---|---|
| -1 | Cancelled |
| 0 | Draft |
| 1 | Validated |
| 2 | Closed |
| 3 | In progress |

### `llx_mrp_mo.status`: manufacturing order status

| Code | Meaning |
|---|---|
| 0 | Draft |
| 1 | Validated |
| 2 | In progress |
| 3 | Produced |
| 9 | Cancelled |

### `llx_stock_mouvement.type_mouvement`: stock movement type

| Code | Meaning |
|---|---|
| 0 | Manual receipt |
| 1 | Manual issue |
| 2 | Issue from a document |
| 3 | Receipt from a document |

### `llx_ticket.fk_statut`: ticket status

| Code | Meaning |
|---|---|
| 0 | Unread |
| 1 | Read |
| 2 | Assigned |
| 3 | In progress |
| 5 | Needs information |
| 7 | Waiting |
| 8 | Closed |
| 9 | Cancelled |

### `llx_holiday.statut`: leave status

| Code | Meaning |
|---|---|
| 1 | Draft |
| 2 | Waiting for approval |
| 3 | Approved |
| 4 | Cancelled |
| 5 | Refused |

### `llx_societe.client`: customer type

| Code | Meaning |
|---|---|
| 0 | Not a customer |
| 1 | Customer |
| 2 | Prospect |
| 3 | Customer and prospect |
