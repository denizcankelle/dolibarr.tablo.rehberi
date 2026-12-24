-- Open manufacturing orders. status: 1 validated, 2 in progress
SELECT o.ref, p.ref AS product, p.label, o.qty AS planned,
       COALESCE(SUM(CASE WHEN r.role = 'produced' THEN r.qty ELSE 0 END), 0) AS produced_qty, o.date_end_planned
FROM llx_mrp_mo o
JOIN llx_product p ON p.rowid = o.fk_product
LEFT JOIN llx_mrp_production r ON r.fk_mo = o.rowid
WHERE o.entity = 1 AND o.status IN (1, 2)
GROUP BY o.rowid, o.ref, p.ref, p.label, o.qty, o.date_end_planned
ORDER BY o.date_end_planned, o.ref;
