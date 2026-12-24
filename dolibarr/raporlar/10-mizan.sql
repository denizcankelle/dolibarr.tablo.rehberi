-- Mizan (muhasebe defteri modülü açıksa dolar)
SELECT b.numero_compte AS hesap, MAX(b.label_compte) AS hesap_adi,
       SUM(b.debit) AS borc, SUM(b.credit) AS alacak, SUM(b.debit) - SUM(b.credit) AS bakiye
FROM llx_accounting_bookkeeping b
WHERE b.entity = 1 AND b.doc_date >= '2026-01-01' AND b.doc_date < '2027-01-01'
GROUP BY b.numero_compte
ORDER BY b.numero_compte;
