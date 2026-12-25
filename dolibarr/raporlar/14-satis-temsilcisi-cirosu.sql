-- Müşteriye atanan satış temsilcisi bazında satış. Bir müşterinin iki temsilcisi varsa satış ikisinde de görünür
SELECT u.login, TRIM(CONCAT(COALESCE(u.firstname, ''), ' ', COALESCE(u.lastname, ''))) AS temsilci,
       COUNT(DISTINCT f.rowid) AS fatura_sayisi, SUM(f.total_ht) AS net_satis
FROM llx_facture f
JOIN llx_societe_commerciaux sc ON sc.fk_soc = f.fk_soc
JOIN llx_user u ON u.rowid = sc.fk_user
WHERE f.entity = 1 AND f.fk_statut IN (1, 2)
  AND f.datef >= '2026-01-01' AND f.datef < '2027-01-01'
GROUP BY u.rowid, u.login, u.firstname, u.lastname
ORDER BY 4 DESC, u.login;
