# Reports

[← Home](../README.md)

| Report | What it shows |
|---|---|
| [Customer ageing](01-musteri-yaslandirma.sql) | Open invoices by days overdue: 30/60/90 |
| [Payables](02-tedarikci-borclari.sql) | Unpaid vendor invoices and remaining amounts |
| [Stock on hand](03-stok-durumu.sql) | Quantity by warehouse and value at average cost |
| [Low stock](04-kritik-stok.sql) | Products below their alert level |
| [Open sales orders](05-acik-siparisler.sql) | Order lines not fully shipped |
| [Monthly sales](06-aylik-satis.sql) | Monthly sales net of credit notes |
| [Best-selling products](07-en-cok-satan-urunler.sql) | Quantity, amount and gross profit by product |
| [Slow-moving stock](08-hareketsiz-stok.sql) | Products with no issues for 180 days |
| [Bank and cash balances](09-banka-bakiyeleri.sql) | Current balance of accounts |
| [Trial balance](10-mizan.sql) | Debit, credit and balance by account from the ledger |
| [VAT summary](11-kdv-ozeti.sql) | Tax base and VAT by rate on sales and purchase invoices |
| [Open manufacturing orders](12-uretim-emirleri.sql) | Planned and produced quantity |

## Before you run them

- The queries are for **MySQL 8** and **MariaDB 10.2** or later.
- If your table prefix is not `llx_`, change it in the queries.
- `entity = 1` is the first company; in a multi-company installation use your own number.
- Change the dates inside the query.
- The queries do not apply Dolibarr's permissions. Use a database user with read-only rights.
