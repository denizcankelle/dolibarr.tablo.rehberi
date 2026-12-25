-- Kapanmamış (8) ve iptal edilmemiş (9) destek talepleri
SELECT t.ref, t.subject, s.nom AS musteri, u.login AS sorumlu, t.severity_code,
       t.datec, DATEDIFF('2026-12-31', t.datec) AS gun
FROM llx_ticket t
LEFT JOIN llx_societe s ON s.rowid = t.fk_soc
LEFT JOIN llx_user u ON u.rowid = t.fk_user_assign
WHERE t.entity = 1 AND t.fk_statut NOT IN (8, 9)
ORDER BY t.datec, t.ref;
