-- Bir müşterinin faturaları, tahsilatları ve yürüyen bakiyesi; müşteri kodunu değiştirin
WITH h AS (
    SELECT f.datef AS tarih, f.ref AS belge, f.total_ttc AS borc, 0 AS alacak
    FROM llx_facture f
    JOIN llx_societe s ON s.rowid = f.fk_soc
    WHERE s.code_client = 'CU0001' AND f.entity = 1 AND f.fk_statut IN (1, 2)
    UNION ALL
    SELECT CAST(p.datep AS DATE), p.ref, 0, SUM(pf.amount)
    FROM llx_paiement p
    JOIN llx_paiement_facture pf ON pf.fk_paiement = p.rowid
    JOIN llx_facture f ON f.rowid = pf.fk_facture
    JOIN llx_societe s ON s.rowid = f.fk_soc
    WHERE s.code_client = 'CU0001' AND f.entity = 1
    GROUP BY p.rowid, p.datep, p.ref
)
SELECT h.tarih, h.belge, h.borc, h.alacak,
       SUM(h.borc - h.alacak) OVER (ORDER BY h.tarih, h.belge) AS bakiye
FROM h
ORDER BY h.tarih, h.belge;
