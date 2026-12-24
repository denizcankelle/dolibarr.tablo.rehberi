-- Totals by VAT rate on sales and purchase invoices
SELECT 'Sales' AS side, d.tva_tx AS rate, SUM(d.total_ht) AS tax_base, SUM(d.total_tva) AS vat
FROM llx_facturedet d
JOIN llx_facture f ON f.rowid = d.fk_facture
WHERE f.entity = 1 AND f.fk_statut IN (1, 2) AND f.datef >= '2026-01-01' AND f.datef < '2027-01-01'
GROUP BY d.tva_tx
UNION ALL
SELECT 'Purchases', a.tva_tx, SUM(a.total_ht), SUM(a.tva)
FROM llx_facture_fourn_det a
JOIN llx_facture_fourn f ON f.rowid = a.fk_facture_fourn
WHERE f.entity = 1 AND f.fk_statut IN (1, 2) AND f.datef >= '2026-01-01' AND f.datef < '2027-01-01'
GROUP BY a.tva_tx;
