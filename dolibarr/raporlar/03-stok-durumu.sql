-- Depo bazında stok ve değeri
SELECT e.ref AS depo, p.ref, p.label, ps.reel AS miktar, p.pmp AS ortalama_maliyet,
       ps.reel * p.pmp AS deger
FROM llx_product_stock ps
JOIN llx_product p ON p.rowid = ps.fk_product
JOIN llx_entrepot e ON e.rowid = ps.fk_entrepot
WHERE ps.reel <> 0
ORDER BY e.ref, p.ref;
