# Tablo İlişki Şeması

[← Ana sayfa](../README.md)

Bağlantıların bir kısmı veritabanında yabancı anahtar olarak tanımlıdır, kalanı alan adlarından çıkarıldı.

## Satış

```mermaid
erDiagram
    llx_societe ||--o{ llx_propal : "fk_soc"
    llx_propal ||--o{ llx_propaldet : "fk_propal"
    llx_societe ||--o{ llx_commande : "fk_soc"
    llx_commande ||--o{ llx_commandedet : "fk_commande"
    llx_commandedet ||--o{ llx_expeditiondet : "fk_elementdet"
    llx_expedition ||--o{ llx_expeditiondet : "fk_expedition"
    llx_societe ||--o{ llx_facture : "fk_soc"
    llx_facture ||--o{ llx_facturedet : "fk_facture"
    llx_facture ||--o{ llx_paiement_facture : "fk_facture"
    llx_paiement ||--o{ llx_paiement_facture : "fk_paiement"
```

## Satınalma

```mermaid
erDiagram
    llx_societe ||--o{ llx_commande_fournisseur : "fk_soc"
    llx_commande_fournisseur ||--o{ llx_commande_fournisseurdet : "fk_commande"
    llx_societe ||--o{ llx_facture_fourn : "fk_soc"
    llx_facture_fourn ||--o{ llx_facture_fourn_det : "fk_facture_fourn"
    llx_facture_fourn ||--o{ llx_paiementfourn_facturefourn : "fk_facturefourn"
    llx_paiementfourn ||--o{ llx_paiementfourn_facturefourn : "fk_paiementfourn"
```

## Stok ve üretim

```mermaid
erDiagram
    llx_product ||--o{ llx_product_stock : "fk_product"
    llx_entrepot ||--o{ llx_product_stock : "fk_entrepot"
    llx_product_stock ||--o{ llx_product_batch : "fk_product_stock"
    llx_product ||--o{ llx_stock_mouvement : "fk_product"
    llx_bom_bom ||--o{ llx_bom_bomline : "fk_bom"
    llx_bom_bom ||--o{ llx_mrp_mo : "fk_bom"
    llx_mrp_mo ||--o{ llx_mrp_production : "fk_mo"
```

## Banka ve muhasebe

```mermaid
erDiagram
    llx_bank_account ||--o{ llx_bank : "fk_account"
    llx_bank ||--o{ llx_bank_url : "fk_bank"
    llx_bank ||--o{ llx_paiement : "fk_bank"
    llx_accounting_account ||--o{ llx_facturedet : "fk_code_ventilation"
```
