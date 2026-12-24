-- Ödenmemiş tedarikçi faturaları
SELECT s.nom AS tedarikci, f.ref, f.ref_supplier, f.datef, f.date_lim_reglement, f.total_ttc,
       f.total_ttc
       - COALESCE((SELECT SUM(pf.amount) FROM llx_paiementfourn_facturefourn pf WHERE pf.fk_facturefourn = f.rowid), 0)
       - COALESCE((SELECT SUM(re.amount_ttc) FROM llx_societe_remise_except re WHERE re.fk_invoice_supplier = f.rowid), 0) AS kalan
FROM llx_facture_fourn f
JOIN llx_societe s ON s.rowid = f.fk_soc
WHERE f.entity = 1 AND f.fk_statut = 1 AND f.type IN (0, 1, 3)
ORDER BY f.date_lim_reglement, s.nom;
