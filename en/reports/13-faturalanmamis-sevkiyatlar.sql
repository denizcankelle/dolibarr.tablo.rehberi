-- Validated (1) or closed (2) shipments that are not billed
SELECT e.ref AS shipment, e.date_expedition, s.nom AS customer, COALESCE(SUM(ed.qty), 0) AS quantity
FROM llx_expedition e
JOIN llx_societe s ON s.rowid = e.fk_soc
LEFT JOIN llx_expeditiondet ed ON ed.fk_expedition = e.rowid
WHERE e.entity = 1 AND e.fk_statut IN (1, 2) AND COALESCE(e.billed, 0) = 0
GROUP BY e.rowid, e.ref, e.date_expedition, s.nom
ORDER BY e.date_expedition, e.ref;
