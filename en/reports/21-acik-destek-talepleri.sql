-- Support tickets that are not closed (8) or cancelled (9)
SELECT t.ref, t.subject, s.nom AS customer, u.login AS assigned_to, t.severity_code,
       t.datec, DATEDIFF('2026-12-31', t.datec) AS days_open
FROM llx_ticket t
LEFT JOIN llx_societe s ON s.rowid = t.fk_soc
LEFT JOIN llx_user u ON u.rowid = t.fk_user_assign
WHERE t.entity = 1 AND t.fk_statut NOT IN (8, 9)
ORDER BY t.datec, t.ref;
