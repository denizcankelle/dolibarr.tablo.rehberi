-- Onaylanmış ama henüz kabul veya ret almamış teklifler
SELECT p.ref AS teklif, p.datep, p.fin_validite, s.nom AS musteri, p.total_ht AS tutar,
       CASE WHEN p.fin_validite < '2026-12-31' THEN DATEDIFF('2026-12-31', p.fin_validite) ELSE 0 END AS suresi_gecen_gun
FROM llx_propal p
JOIN llx_societe s ON s.rowid = p.fk_soc
WHERE p.entity = 1 AND p.fk_statut = 1
ORDER BY p.fin_validite, p.ref;
