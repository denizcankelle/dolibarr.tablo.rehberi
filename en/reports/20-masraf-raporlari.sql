-- Expense reports by employee: 2 waiting for approval, 5 approved, 6 paid
SELECT u.login, TRIM(CONCAT(COALESCE(u.firstname, ''), ' ', COALESCE(u.lastname, ''))) AS employee,
       SUM(CASE WHEN x.fk_statut = 2 THEN x.total_ttc ELSE 0 END) AS waiting,
       SUM(CASE WHEN x.fk_statut = 5 THEN x.total_ttc ELSE 0 END) AS to_pay,
       SUM(CASE WHEN x.fk_statut = 6 THEN x.total_ttc ELSE 0 END) AS paid_amount
FROM llx_expensereport x
JOIN llx_user u ON u.rowid = x.fk_user_author
WHERE x.entity = 1 AND x.fk_statut IN (2, 5, 6)
  AND x.date_debut >= '2026-01-01' AND x.date_debut < '2027-01-01'
GROUP BY u.rowid, u.login, u.firstname, u.lastname
ORDER BY u.login;
