-- Sales and gross profit by product (the purchase or cost price is stored on the line)
SELECT p.ref, p.label, SUM(d.qty) AS quantity, SUM(d.total_ht) AS amount,
       SUM(d.total_ht) - SUM(d.qty * COALESCE(d.buy_price_ht, 0)) AS gross_profit
FROM llx_facturedet d
JOIN llx_facture f ON f.rowid = d.fk_facture
JOIN llx_product p ON p.rowid = d.fk_product
WHERE f.entity = 1 AND f.fk_statut IN (1, 2) AND f.type IN (0, 1, 5)
  AND f.datef >= '2026-01-01' AND f.datef < '2027-01-01'
GROUP BY p.ref, p.label
ORDER BY amount DESC, p.ref;
