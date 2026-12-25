[Türkçe](../README.md)

# Dolibarr Table Guide

English reference for the database of the open source Dolibarr ERP and CRM (MySQL, MariaDB), split into modules. 314 tables and 4,715 fields with their types, descriptions, codes and relations. Based on version 24.

> **Note:** The descriptions were prepared with the help of AI. This is not official documentation and may contain mistakes. Tables vary by version and enabled modules. Check against your own database before use.

**[Search tables, fields and ready-made queries](https://denizcankelle.github.io/dolibarr.tablo.rehberi/en/)** (works on phones too).

## Modules

| Module | Tables |
|---|---|
| [Third Parties and Contacts](modules/01-cari.md) | 11 |
| [Products and Services](modules/02-urun.md) | 17 |
| [Stock and Warehouses](modules/03-stok.md) | 10 |
| [Quotations and Sales Orders](modules/04-satis.md) | 7 |
| [Shipping and Delivery](modules/05-sevkiyat.md) | 6 |
| [Customer Invoices](modules/06-satis-fatura.md) | 11 |
| [Purchasing](modules/07-satinalma.md) | 13 |
| [Bank and Cash](modules/08-banka.md) | 11 |
| [Accounting](modules/09-muhasebe.md) | 20 |
| [Taxes, Expenses and Loans](modules/10-vergi-gider.md) | 17 |
| [Fixed Assets](modules/11-varlik.md) | 7 |
| [Manufacturing](modules/12-uretim.md) | 7 |
| [Projects and Resources](modules/13-proje.md) | 5 |
| [Service and Support](modules/14-servis.md) | 6 |
| [Agenda and Communication](modules/15-ajanda.md) | 21 |
| [Human Resources](modules/16-ik.md) | 19 |
| [Membership, Events and Partnership](modules/17-uyelik.md) | 6 |
| [Categories and Links](modules/18-kategori.md) | 27 |
| [Dictionary Tables](modules/19-sozluk.md) | 63 |
| [System and Permissions](modules/20-sistem.md) | 30 |

## Other files

- [List of all tables](https://denizcankelle.github.io/dolibarr.tablo.rehberi/en/tablolar.html): a separate page for each table
- [Quick start: most used tables, basic concepts and codes](guide/tables.md)
- [Ready-made reports](reports/README.md): customer ageing, payables, stock, low stock, open orders, sales, profit, bank, trial balance, VAT, manufacturing, shipments not invoiced, sales representatives, proposals, customer statement, contracts, projects, expenses, support
- [Table relations](guide/relations.md) ([view on the site](https://denizcankelle.github.io/erp.tablo.rehberi/en/sema/dolibarr.html))
- [Common mistakes](guide/common-mistakes.md)
- [Checking against your own system](../dogrulama/README.md) (in Turkish)
- [Changelog](CHANGELOG.md)

Search all programs together and compare their tables: [ERP Table Guide](https://denizcankelle.github.io/erp.tablo.rehberi/en/)

AI tools such as Claude can read table and field names straight from this guide: [AI connection (MCP)](https://github.com/denizcankelle/erp.tablo.rehberi/blob/main/mcp/README.md#english)

## Reading notes

- **Table prefix:** your installation may use a prefix other than `llx_`. Type your own on the search page and the ready-made queries will use it.
- **Extra field tables:** tables ending in `_extrafields` are not listed separately; they hold the fields added by your company.
- **Not included:** AI logs, click-to-dial and Zapier tables, and tables of modules installed from outside.
- **PostgreSQL:** table and field names are the same; types and date functions differ.
- The sample queries only read data.

## How it was prepared

Tables, fields, types and foreign keys were read by a script from the installation files (SQL) of Dolibarr. The status and type codes were compared with the constants in the source code. The descriptions were written for this guide. The reports were run with made-up data on an empty MariaDB database created from the official installation files, and the results were compared with values worked out by hand.

## Sources

- [Dolibarr/dolibarr](https://github.com/Dolibarr/dolibarr), branch `24.0` (24.0.5), GNU GPL v3 or later

Only facts such as names, types, codes and relations were taken. No code, comments or translations were copied from the source.

## Contributing

If you see a missing or wrong description, fill in the [correction form](https://github.com/denizcankelle/dolibarr.tablo.rehberi/issues/new?template=fix-description.yml) or open a pull request. Do not share real company data, passwords or connection details. The English texts are in `ceviri/en.json`; after a change, run `python arac/veri_uret.py`, `python arac/en_uret.py`, `python arac/sayfa_uret.py` and `python arac/denetle.py` in this order. GitHub runs the same check automatically.

## License

[Apache 2.0](../LICENSE). Notices are in the [NOTICE](../NOTICE) file.

Dolibarr is a trademark of the Dolibarr Foundation. This project is not affiliated with the Dolibarr Foundation.
