-- Stock by warehouse and its value
SELECT e.ref AS warehouse, p.ref, p.label, ps.reel AS quantity, p.pmp AS average_cost,
       ps.reel * p.pmp AS stock_value
FROM llx_product_stock ps
JOIN llx_product p ON p.rowid = ps.fk_product
JOIN llx_entrepot e ON e.rowid = ps.fk_entrepot
WHERE ps.reel <> 0
ORDER BY e.ref, p.ref;
