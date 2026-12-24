-- Products in stock with no issues for 180 days
SELECT p.ref, p.label, p.stock, MAX(CASE WHEN m.value < 0 THEN m.datem END) AS last_issue
FROM llx_product p
LEFT JOIN llx_stock_mouvement m ON m.fk_product = p.rowid
WHERE p.entity = 1 AND p.stock > 0
GROUP BY p.rowid, p.ref, p.label, p.stock
HAVING COALESCE(MAX(CASE WHEN m.value < 0 THEN m.datem END), '1900-01-01') < DATE_SUB('2026-12-31', INTERVAL 180 DAY)
ORDER BY p.stock DESC, p.ref;
