-- Sales by the representative assigned to the customer. A customer with two representatives counts for both
SELECT u.login, TRIM(CONCAT(COALESCE(u.firstname, ''), ' ', COALESCE(u.lastname, ''))) AS representative,
       COUNT(DISTINCT f.rowid) AS invoice_count, SUM(f.total_ht) AS net_sales
FROM llx_facture f
JOIN llx_societe_commerciaux sc ON sc.fk_soc = f.fk_soc
JOIN llx_user u ON u.rowid = sc.fk_user
WHERE f.entity = 1 AND f.fk_statut IN (1, 2)
  AND f.datef >= '2026-01-01' AND f.datef < '2027-01-01'
GROUP BY u.rowid, u.login, u.firstname, u.lastname
ORDER BY 4 DESC, u.login;
