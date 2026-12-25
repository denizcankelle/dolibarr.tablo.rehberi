-- Open (statut 4) contract lines that end by the given date
SELECT c.ref AS contract, s.nom AS customer, COALESCE(p.ref, d.description) AS service,
       d.date_ouverture, d.date_fin_validite, d.total_ht AS amount
FROM llx_contratdet d
JOIN llx_contrat c ON c.rowid = d.fk_contrat
JOIN llx_societe s ON s.rowid = c.fk_soc
LEFT JOIN llx_product p ON p.rowid = d.fk_product
WHERE c.entity = 1 AND d.statut = 4 AND d.date_fin_validite < '2027-02-01'
ORDER BY d.date_fin_validite, c.ref;
