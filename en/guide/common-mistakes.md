# Common Mistakes

[← Home](../README.md)

## Drafts are counted in the total

Draft invoices are in the same table. Filter with `fk_statut IN (1, 2)` in sales reports.

## Credit notes are deducted twice

The amounts of credit notes (`type = 2`) are already negative in the table. Do not change the sign again when adding them up.

## The remaining amount is wrong

Deducting payments is not enough. Credit notes and deposits applied to the invoice are in [`llx_societe_remise_except`](../modules/01-cari.md#llx_societe_remise_except).

```sql
SELECT f.ref, f.total_ttc
       - COALESCE((SELECT SUM(p.amount) FROM llx_paiement_facture p WHERE p.fk_facture = f.rowid), 0)
       - COALESCE((SELECT SUM(r.amount_ttc) FROM llx_societe_remise_except r WHERE r.fk_facture = f.rowid), 0) AS kalan
FROM llx_facture f
WHERE f.fk_statut = 1;
```

## Table not found

Your table prefix may not be `llx_`. Some tables are created only when the module is enabled; manufacturing tables, for example, come with the manufacturing module.

```sql
SELECT TABLE_NAME FROM information_schema.TABLES
WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME LIKE '%societe';
```

## Total stock differs from the warehouses

`llx_product.stock` is a calculated and stored value. For an exact result add up `reel` in [`llx_product_stock`](../modules/03-stok.md#llx_product_stock).

## The trial balance is empty

[`llx_accounting_bookkeeping`](../modules/09-muhasebe.md#llx_accounting_bookkeeping) is filled only when journals are transferred to the ledger in the accounting module. Creating an invoice does not add rows by itself.

## Companies are mixed up

In a multi-company installation add an `entity` condition to every query.
