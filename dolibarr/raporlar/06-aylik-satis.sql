-- Aylık satış; iade faturalarının tutarı zaten eksidir
SELECT DATE_FORMAT(f.datef, '%Y-%m') AS ay, COUNT(*) AS fatura_sayisi,
       SUM(f.total_ht) AS kdv_haric, SUM(f.total_tva) AS kdv, SUM(f.total_ttc) AS kdv_dahil
FROM llx_facture f
WHERE f.entity = 1 AND f.fk_statut IN (1, 2) AND f.type IN (0, 1, 2, 5)
  AND f.datef >= '2026-01-01' AND f.datef < '2027-01-01'
GROUP BY DATE_FORMAT(f.datef, '%Y-%m')
ORDER BY 1;
