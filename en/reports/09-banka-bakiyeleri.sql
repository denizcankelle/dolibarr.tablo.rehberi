-- Balance of bank and cash accounts. courant: 0 savings, 1 current, 2 cash
SELECT a.ref, a.label, a.courant AS account_type, a.currency_code, COALESCE(SUM(b.amount), 0) AS balance
FROM llx_bank_account a
LEFT JOIN llx_bank b ON b.fk_account = a.rowid
WHERE a.entity = 1 AND a.clos = 0
GROUP BY a.rowid, a.ref, a.label, a.courant, a.currency_code
ORDER BY a.ref;
