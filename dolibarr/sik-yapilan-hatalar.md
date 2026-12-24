# Sık Yapılan Hatalar

[← Ana sayfa](../README.md)

## Taslak belgeler toplama giriyor

Taslak faturalar da aynı tablodadır. Satış raporunda `fk_statut IN (1, 2)` süzün.

## İadeler iki kez düşülüyor

İade faturalarının (`type = 2`) tutarı tabloda zaten eksidir. Toplarken işaretini yeniden çevirmeyin.

## Kalan tutar yanlış çıkıyor

Yalnızca ödemeleri düşmek yetmez. Faturaya uygulanan iade ve avanslar [`llx_societe_remise_except`](../moduller/01-cari.md#llx_societe_remise_except) tablosundadır.

```sql
SELECT f.ref, f.total_ttc
       - COALESCE((SELECT SUM(p.amount) FROM llx_paiement_facture p WHERE p.fk_facture = f.rowid), 0)
       - COALESCE((SELECT SUM(r.amount_ttc) FROM llx_societe_remise_except r WHERE r.fk_facture = f.rowid), 0) AS kalan
FROM llx_facture f
WHERE f.fk_statut = 1;
```

## Tablo bulunamadı

Tablo ön ekiniz `llx_` olmayabilir. Bazı tablolar da ancak modül açılınca oluşur; örneğin üretim tabloları üretim modülüyle gelir.

```sql
SELECT TABLE_NAME FROM information_schema.TABLES
WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME LIKE '%societe';
```

## Stok toplamı depolardan farklı

`llx_product.stock` hesaplanıp saklanan bir değerdir. Kesin sonuç için [`llx_product_stock`](../moduller/03-stok.md#llx_product_stock) tablosundaki `reel` alanını toplayın.

## Mizan boş geliyor

[`llx_accounting_bookkeeping`](../moduller/09-muhasebe.md#llx_accounting_bookkeeping) yalnızca muhasebe modülünde günlükler deftere aktarılınca dolar. Fatura kesmek tek başına kayıt oluşturmaz.

## Şirketler karışıyor

Çok şirketli kurulumda her sorguya `entity` koşulu ekleyin.
