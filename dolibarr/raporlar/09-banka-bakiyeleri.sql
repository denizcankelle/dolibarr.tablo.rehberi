-- Banka ve kasa hesaplarının bakiyesi. courant: 0 vadeli, 1 vadesiz, 2 kasa
SELECT a.ref, a.label, a.courant AS hesap_turu, a.currency_code, COALESCE(SUM(b.amount), 0) AS bakiye
FROM llx_bank_account a
LEFT JOIN llx_bank b ON b.fk_account = a.rowid
WHERE a.entity = 1 AND a.clos = 0
GROUP BY a.rowid, a.ref, a.label, a.courant, a.currency_code
ORDER BY a.ref;
