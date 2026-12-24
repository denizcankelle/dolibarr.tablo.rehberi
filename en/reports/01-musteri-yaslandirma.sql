-- Unpaid customer invoices and ageing
-- Payments, applied credit notes and deposits are deducted. fk_statut = 1 is validated and not closed.
WITH k AS (
    SELECT f.rowid, f.fk_soc, DATEDIFF('2026-12-31', f.date_lim_reglement) AS days,
           f.total_ttc
           - COALESCE((SELECT SUM(pf.amount) FROM llx_paiement_facture pf WHERE pf.fk_facture = f.rowid), 0)
           - COALESCE((SELECT SUM(re.amount_ttc) FROM llx_societe_remise_except re WHERE re.fk_facture = f.rowid), 0) AS remaining
    FROM llx_facture f
    WHERE f.entity = 1 AND f.fk_statut = 1 AND f.type IN (0, 1, 3, 5)
)
SELECT s.code_client, s.nom AS customer,
       SUM(k.remaining) AS total,
       SUM(CASE WHEN k.days <= 0 THEN k.remaining ELSE 0 END) AS not_due,
       SUM(CASE WHEN k.days BETWEEN 1 AND 30 THEN k.remaining ELSE 0 END) AS days_1_30,
       SUM(CASE WHEN k.days BETWEEN 31 AND 60 THEN k.remaining ELSE 0 END) AS days_31_60,
       SUM(CASE WHEN k.days BETWEEN 61 AND 90 THEN k.remaining ELSE 0 END) AS days_61_90,
       SUM(CASE WHEN k.days > 90 THEN k.remaining ELSE 0 END) AS over_90_days
FROM k
JOIN llx_societe s ON s.rowid = k.fk_soc
GROUP BY s.code_client, s.nom
HAVING SUM(k.remaining) <> 0
ORDER BY total DESC, s.nom;
