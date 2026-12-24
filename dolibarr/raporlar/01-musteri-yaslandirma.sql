-- Ödenmemiş müşteri faturaları ve yaşlandırma
-- Ödemeler ve faturaya uygulanan iade ile avanslar düşülür. fk_statut = 1 onaylı ve kapanmamış faturadır.
WITH k AS (
    SELECT f.rowid, f.fk_soc, DATEDIFF('2026-12-31', f.date_lim_reglement) AS gun,
           f.total_ttc
           - COALESCE((SELECT SUM(pf.amount) FROM llx_paiement_facture pf WHERE pf.fk_facture = f.rowid), 0)
           - COALESCE((SELECT SUM(re.amount_ttc) FROM llx_societe_remise_except re WHERE re.fk_facture = f.rowid), 0) AS kalan
    FROM llx_facture f
    WHERE f.entity = 1 AND f.fk_statut = 1 AND f.type IN (0, 1, 3, 5)
)
SELECT s.code_client, s.nom AS musteri,
       SUM(k.kalan) AS toplam,
       SUM(CASE WHEN k.gun <= 0 THEN k.kalan ELSE 0 END) AS vadesi_gelmeyen,
       SUM(CASE WHEN k.gun BETWEEN 1 AND 30 THEN k.kalan ELSE 0 END) AS gun_1_30,
       SUM(CASE WHEN k.gun BETWEEN 31 AND 60 THEN k.kalan ELSE 0 END) AS gun_31_60,
       SUM(CASE WHEN k.gun BETWEEN 61 AND 90 THEN k.kalan ELSE 0 END) AS gun_61_90,
       SUM(CASE WHEN k.gun > 90 THEN k.kalan ELSE 0 END) AS gun_90_ustu
FROM k
JOIN llx_societe s ON s.rowid = k.fk_soc
GROUP BY s.code_client, s.nom
HAVING SUM(k.kalan) <> 0
ORDER BY toplam DESC, s.nom;
