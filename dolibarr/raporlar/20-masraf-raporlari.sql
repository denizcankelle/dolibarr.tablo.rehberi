-- Çalışan bazında masraf raporları: 2 onay bekliyor, 5 onaylandı, 6 ödendi
SELECT u.login, TRIM(CONCAT(COALESCE(u.firstname, ''), ' ', COALESCE(u.lastname, ''))) AS calisan,
       SUM(CASE WHEN x.fk_statut = 2 THEN x.total_ttc ELSE 0 END) AS onay_bekleyen,
       SUM(CASE WHEN x.fk_statut = 5 THEN x.total_ttc ELSE 0 END) AS odenecek,
       SUM(CASE WHEN x.fk_statut = 6 THEN x.total_ttc ELSE 0 END) AS odenen
FROM llx_expensereport x
JOIN llx_user u ON u.rowid = x.fk_user_author
WHERE x.entity = 1 AND x.fk_statut IN (2, 5, 6)
  AND x.date_debut >= '2026-01-01' AND x.date_debut < '2027-01-01'
GROUP BY u.rowid, u.login, u.firstname, u.lastname
ORDER BY u.login;
