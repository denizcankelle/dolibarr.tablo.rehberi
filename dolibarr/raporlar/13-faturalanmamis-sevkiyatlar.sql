-- Onaylı (1) veya kapanmış (2) ama faturalanmamış sevkiyatlar
SELECT e.ref AS sevkiyat, e.date_expedition, s.nom AS musteri, COALESCE(SUM(ed.qty), 0) AS miktar
FROM llx_expedition e
JOIN llx_societe s ON s.rowid = e.fk_soc
LEFT JOIN llx_expeditiondet ed ON ed.fk_expedition = e.rowid
WHERE e.entity = 1 AND e.fk_statut IN (1, 2) AND COALESCE(e.billed, 0) = 0
GROUP BY e.rowid, e.ref, e.date_expedition, s.nom
ORDER BY e.date_expedition, e.ref;
