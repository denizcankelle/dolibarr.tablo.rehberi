-- Invoices, payments and running balance of a customer; change the customer code
WITH h AS (
    SELECT f.datef AS move_date, f.ref AS document, f.total_ttc AS debit, 0 AS credit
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
SELECT h.move_date, h.document, h.debit, h.credit,
       SUM(h.debit - h.credit) OVER (ORDER BY h.move_date, h.document) AS balance
FROM h
ORDER BY h.move_date, h.document;
