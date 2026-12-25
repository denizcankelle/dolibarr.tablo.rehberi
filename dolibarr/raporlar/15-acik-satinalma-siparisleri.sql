-- Verilmiş (3) veya kısmen teslim alınmış (4) tedarikçi siparişleri
SELECT c.ref AS siparis, c.date_commande, c.date_livraison, s.nom AS tedarikci,
       CASE c.fk_statut WHEN 3 THEN 'Sipariş verildi' ELSE 'Kısmen teslim alındı' END AS durum,
       c.total_ht AS tutar
FROM llx_commande_fournisseur c
JOIN llx_societe s ON s.rowid = c.fk_soc
WHERE c.entity = 1 AND c.fk_statut IN (3, 4)
ORDER BY c.date_livraison, c.ref;
