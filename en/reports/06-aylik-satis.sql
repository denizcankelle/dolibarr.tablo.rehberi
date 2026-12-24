-- Monthly sales; credit note amounts are already negative
SELECT DATE_FORMAT(f.datef, '%Y-%m') AS mth, COUNT(*) AS invoices,
       SUM(f.total_ht) AS excl_vat, SUM(f.total_tva) AS vat, SUM(f.total_ttc) AS incl_vat
FROM llx_facture f
WHERE f.entity = 1 AND f.fk_statut IN (1, 2) AND f.type IN (0, 1, 2, 5)
  AND f.datef >= '2026-01-01' AND f.datef < '2027-01-01'
GROUP BY DATE_FORMAT(f.datef, '%Y-%m')
ORDER BY 1;
