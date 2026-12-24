-- Products whose stock is below the alert level
SELECT p.ref, p.label, COALESCE(p.stock, 0) AS on_hand, p.seuil_stock_alerte AS alert_level, p.desiredstock AS desired_stock
FROM llx_product p
WHERE p.entity = 1 AND p.fk_product_type = 0 AND p.tosell = 1
  AND p.seuil_stock_alerte > 0 AND COALESCE(p.stock, 0) < p.seuil_stock_alerte
ORDER BY p.ref;
