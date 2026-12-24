# En Çok Kullanılan Tablolar ve Kodlar

[← Ana sayfa](../README.md)

## Nereden başlamalı?

| Aradığınız | Tablo |
|---|---|
| Müşteri, tedarikçi | [`llx_societe`](../moduller/01-cari.md#llx_societe) |
| Kişi | [`llx_socpeople`](../moduller/01-cari.md#llx_socpeople) |
| Ürün, hizmet | [`llx_product`](../moduller/02-urun.md#llx_product) |
| Stok miktarı | [`llx_product_stock`](../moduller/03-stok.md#llx_product_stock), [`llx_product_batch`](../moduller/03-stok.md#llx_product_batch) |
| Stok hareketi | [`llx_stock_mouvement`](../moduller/03-stok.md#llx_stock_mouvement) |
| Depo | [`llx_entrepot`](../moduller/03-stok.md#llx_entrepot) |
| Teklif | [`llx_propal`](../moduller/04-satis.md#llx_propal), [`llx_propaldet`](../moduller/04-satis.md#llx_propaldet) |
| Müşteri siparişi | [`llx_commande`](../moduller/04-satis.md#llx_commande), [`llx_commandedet`](../moduller/04-satis.md#llx_commandedet) |
| Sevkiyat | [`llx_expedition`](../moduller/05-sevkiyat.md#llx_expedition), [`llx_expeditiondet`](../moduller/05-sevkiyat.md#llx_expeditiondet) |
| Müşteri faturası | [`llx_facture`](../moduller/06-satis-fatura.md#llx_facture), [`llx_facturedet`](../moduller/06-satis-fatura.md#llx_facturedet) |
| Tahsilat | [`llx_paiement`](../moduller/06-satis-fatura.md#llx_paiement), [`llx_paiement_facture`](../moduller/06-satis-fatura.md#llx_paiement_facture) |
| Satınalma siparişi | [`llx_commande_fournisseur`](../moduller/07-satinalma.md#llx_commande_fournisseur), [`llx_commande_fournisseurdet`](../moduller/07-satinalma.md#llx_commande_fournisseurdet) |
| Tedarikçi faturası | [`llx_facture_fourn`](../moduller/07-satinalma.md#llx_facture_fourn), [`llx_facture_fourn_det`](../moduller/07-satinalma.md#llx_facture_fourn_det) |
| Tedarikçi ödemesi | [`llx_paiementfourn`](../moduller/07-satinalma.md#llx_paiementfourn), [`llx_paiementfourn_facturefourn`](../moduller/07-satinalma.md#llx_paiementfourn_facturefourn) |
| Banka ve kasa | [`llx_bank_account`](../moduller/08-banka.md#llx_bank_account), [`llx_bank`](../moduller/08-banka.md#llx_bank) |
| Muhasebe defteri | [`llx_accounting_bookkeeping`](../moduller/09-muhasebe.md#llx_accounting_bookkeeping), [`llx_accounting_account`](../moduller/09-muhasebe.md#llx_accounting_account) |
| Üretim | [`llx_mrp_mo`](../moduller/12-uretim.md#llx_mrp_mo), [`llx_mrp_production`](../moduller/12-uretim.md#llx_mrp_production), [`llx_bom_bom`](../moduller/12-uretim.md#llx_bom_bom) |
| Proje, süre | [`llx_projet`](../moduller/13-proje.md#llx_projet), [`llx_projet_task`](../moduller/13-proje.md#llx_projet_task), [`llx_element_time`](../moduller/13-proje.md#llx_element_time) |
| Destek kaydı | [`llx_ticket`](../moduller/14-servis.md#llx_ticket) |
| Çalışan, izin | [`llx_user`](../moduller/16-ik.md#llx_user), [`llx_holiday`](../moduller/16-ik.md#llx_holiday) |
| Belge bağlantıları | [`llx_element_element`](../moduller/18-kategori.md#llx_element_element) |
| Ayarlar | [`llx_const`](../moduller/20-sistem.md#llx_const) |

## Temel kavramlar

### Tablo ön eki: `llx_`

Tablo adlarının başındaki `llx_` kurulumda değiştirilebilir. Sizinki farklıysa `conf/conf.php` dosyasındaki `$dolibarr_main_db_prefix` değerine bakın ve sorgularda değiştirin.

### Fransızca alan adları

Tablo ve alanların bir kısmının adı Fransızcadır: `facture` fatura, `commande` sipariş, `societe` cari, `entrepot` depo, `paiement` tahsilat, `fournisseur` tedarikçi.

| Ek veya ad | Anlamı |
|---|---|
| `_ht` | KDV hariç |
| `_tva` | KDV |
| `_ttc` | KDV dahil |
| `det` | Satır tablosu |
| `fk_` | Başka bir kaydın numarası |
| `multicurrency_` | Belgenin para biriminde |

### Şirket: `entity`

Çok şirketli kurulumlarda her şirketin numarası `entity` alanındadır. Tek şirket kullanılıyorsa değer 1'dir.

### Ek alanlar

Şirketinizin eklediği alanlar, adı `_extrafields` ile biten ayrı tablolardadır ve `fk_object` ile bağlanır. Tanımları [`llx_extrafields`](../moduller/20-sistem.md#llx_extrafields) tablosundadır.

```sql
SELECT s.nom, x.*
FROM llx_societe s
LEFT JOIN llx_societe_extrafields x ON x.fk_object = s.rowid;
```

### Belge zinciri

Tekliften siparişe, sevkiyata ve faturaya giden bağlantı [`llx_element_element`](../moduller/18-kategori.md#llx_element_element) tablosundadır. Kaynak ve hedefin türü `sourcetype` ve `targettype` alanlarında yazar.

## Kod listeleri

### `llx_facture.fk_statut`: fatura durumu

| Kod | Anlamı |
|---|---|
| 0 | Taslak |
| 1 | Onaylı, ödenmemiş |
| 2 | Kapalı |
| 3 | Terk edilmiş |

### `llx_facture.type`: fatura türü

| Kod | Anlamı |
|---|---|
| 0 | Normal |
| 1 | Düzeltme |
| 2 | İade |
| 3 | Avans |
| 4 | Proforma |
| 5 | Hakediş |

### `llx_propal.fk_statut`: teklif durumu

| Kod | Anlamı |
|---|---|
| -1 | İptal |
| 0 | Taslak |
| 1 | Onaylı |
| 2 | Kabul edildi |
| 3 | Reddedildi |
| 4 | Faturalandı |

### `llx_commande.fk_statut`: müşteri siparişi durumu

| Kod | Anlamı |
|---|---|
| -1 | İptal |
| 0 | Taslak |
| 1 | Onaylı |
| 2 | Sevk sürecinde |
| 3 | Teslim edildi |

### `llx_commande_fournisseur.fk_statut`: satınalma siparişi durumu

| Kod | Anlamı |
|---|---|
| 0 | Taslak |
| 1 | Onaya gönderildi |
| 2 | Onaylandı |
| 3 | Sipariş verildi |
| 4 | Kısmen teslim alındı |
| 5 | Tamamı teslim alındı |
| 6, 7 | İptal |
| 9 | Reddedildi |

### `llx_expedition.fk_statut`: sevkiyat durumu

| Kod | Anlamı |
|---|---|
| -1 | İptal |
| 0 | Taslak |
| 1 | Onaylı |
| 2 | Kapandı |
| 3 | Yolda |

### `llx_mrp_mo.status`: üretim emri durumu

| Kod | Anlamı |
|---|---|
| 0 | Taslak |
| 1 | Onaylı |
| 2 | Üretimde |
| 3 | Üretildi |
| 9 | İptal |

### `llx_stock_mouvement.type_mouvement`: stok hareketi türü

| Kod | Anlamı |
|---|---|
| 0 | Elle giriş |
| 1 | Elle çıkış |
| 2 | Belgeden çıkış |
| 3 | Belgeden giriş |

### `llx_ticket.fk_statut`: destek kaydı durumu

| Kod | Anlamı |
|---|---|
| 0 | Okunmadı |
| 1 | Okundu |
| 2 | Atandı |
| 3 | İşlemde |
| 5 | Bilgi bekliyor |
| 7 | Beklemede |
| 8 | Kapandı |
| 9 | İptal |

### `llx_holiday.statut`: izin durumu

| Kod | Anlamı |
|---|---|
| 1 | Taslak |
| 2 | Onay bekliyor |
| 3 | Onaylandı |
| 4 | İptal |
| 5 | Reddedildi |

### `llx_societe.client`: müşteri türü

| Kod | Anlamı |
|---|---|
| 0 | Müşteri değil |
| 1 | Müşteri |
| 2 | Aday müşteri |
| 3 | Müşteri ve aday |
