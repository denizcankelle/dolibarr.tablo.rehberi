-- Sales order lines not fully shipped
SELECT c.ref AS order_ref, c.date_commande, c.date_livraison, s.nom AS customer,
       p.ref AS product, d.qty AS ordered, COALESCE(SUM(ed.qty), 0) AS shipped,
       d.qty - COALESCE(SUM(ed.qty), 0) AS remaining
FROM llx_commande c
JOIN llx_commandedet d ON d.fk_commande = c.rowid
JOIN llx_societe s ON s.rowid = c.fk_soc
LEFT JOIN llx_product p ON p.rowid = d.fk_product
LEFT JOIN llx_expeditiondet ed ON ed.fk_elementdet = d.rowid AND ed.element_type IN ('commande', 'order')
WHERE c.entity = 1 AND c.fk_statut IN (1, 2) AND d.product_type = 0
GROUP BY c.ref, c.date_commande, c.date_livraison, s.nom, p.ref, d.rowid, d.qty
HAVING d.qty - COALESCE(SUM(ed.qty), 0) > 0
ORDER BY c.date_livraison, c.ref;
