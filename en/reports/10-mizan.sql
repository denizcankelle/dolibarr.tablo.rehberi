-- Trial balance (filled if the accounting module is used)
SELECT b.numero_compte AS account, MAX(b.label_compte) AS account_name,
       SUM(b.debit) AS debit_total, SUM(b.credit) AS credit_total, SUM(b.debit) - SUM(b.credit) AS balance
FROM llx_accounting_bookkeeping b
WHERE b.entity = 1 AND b.doc_date >= '2026-01-01' AND b.doc_date < '2027-01-01'
GROUP BY b.numero_compte
ORDER BY b.numero_compte;
