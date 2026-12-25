-- Supplier orders placed (3) or partly received (4)
SELECT c.ref AS order_ref, c.date_commande, c.date_livraison, s.nom AS supplier,
       CASE c.fk_statut WHEN 3 THEN 'Ordered' ELSE 'Partly received' END AS order_status,
       c.total_ht AS amount
FROM llx_commande_fournisseur c
JOIN llx_societe s ON s.rowid = c.fk_soc
WHERE c.entity = 1 AND c.fk_statut IN (3, 4)
ORDER BY c.date_livraison, c.ref;
