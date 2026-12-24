-- Satış ve alış faturalarında KDV oranına göre toplamlar
SELECT 'Satış' AS yon, d.tva_tx AS oran, SUM(d.total_ht) AS matrah, SUM(d.total_tva) AS kdv
FROM llx_facturedet d
JOIN llx_facture f ON f.rowid = d.fk_facture
WHERE f.entity = 1 AND f.fk_statut IN (1, 2) AND f.datef >= '2026-01-01' AND f.datef < '2027-01-01'
GROUP BY d.tva_tx
UNION ALL
SELECT 'Alış', a.tva_tx, SUM(a.total_ht), SUM(a.tva)
FROM llx_facture_fourn_det a
JOIN llx_facture_fourn f ON f.rowid = a.fk_facture_fourn
WHERE f.entity = 1 AND f.fk_statut IN (1, 2) AND f.datef >= '2026-01-01' AND f.datef < '2027-01-01'
GROUP BY a.tva_tx;
