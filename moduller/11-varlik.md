# Duran Varlık Modülü

[← Ana sayfa](../README.md) · 7 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`llx_asset`](#llx_asset) | Duran varlıklar | 32 |
| [`llx_asset_model`](#llx_asset_model) | Varlık modelleri | 15 |
| [`llx_asset_depreciation`](#llx_asset_depreciation) | Amortisman planı satırları | 11 |
| [`llx_asset_depreciation_options_economic`](#llx_asset_depreciation_options_economic) | Ekonomik amortisman ayarları | 13 |
| [`llx_asset_depreciation_options_fiscal`](#llx_asset_depreciation_options_fiscal) | Mali amortisman ayarları | 12 |
| [`llx_asset_accountancy_codes_economic`](#llx_asset_accountancy_codes_economic) | Ekonomik amortisman muhasebe hesapları | 12 |
| [`llx_asset_accountancy_codes_fiscal`](#llx_asset_accountancy_codes_fiscal) | Mali amortisman muhasebe hesapları | 5 |

## llx_asset

Duran varlıklar

> Ek alanlar `llx_asset_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `ref` | varchar | 128 | Belge veya kayıt numarası |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `label` | varchar | 255 | Ad |
| `fk_asset_model` | integer |  | Varlık modeli |
| `reversal_amount_ht` | double | 24,8 | Önceki amortisman tutarı |
| `acquisition_value_ht` | double | 24,8 | KDV hariç edinme değeri |
| `recovered_vat` | double | 24,8 | İndirilen KDV |
| `reversal_date` | date |  | Önceki amortismanların alındığı tarih |
| `date_acquisition` | date |  | Edinme tarihi |
| `date_start` | date |  | Başlangıç tarihi |
| `qty` | real |  | Miktar |
| `acquisition_type` | smallint |  | Edinme türü (0 yeni, 1 ikinci el) |
| `asset_type` | smallint |  | Varlık türü |
| `not_depreciated` | boolean |  | Amortisman ayrılmıyor mu? |
| `disposal_date` | date |  | Çıkış tarihi |
| `disposal_amount_ht` | double | 24,8 | KDV hariç çıkış tutarı |
| `fk_disposal_type` | integer |  | Çıkış türü |
| `disposal_depreciated` | boolean |  | Çıkışta amortisman ayrılsın mı? |
| `disposal_subject_to_vat` | boolean |  | Çıkış KDV'ye tabi mi? |
| `note_public` | text |  | Belgede görünen not |
| `note_private` | text |  | İç not |
| `date_creation` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `date_valid` | datetime |  | Onay tarihi |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `fk_user_valid` | integer |  | Onaylayan kullanıcı |
| `last_main_doc` | varchar | 255 | Son oluşturulan belge dosyası |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `status` | integer |  | Durum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_asset_model` | [`llx_asset_model`](#llx_asset_model) | rowid ile eşleşir |
| `fk_disposal_type` | [`llx_c_asset_disposal_type`](19-sozluk.md#llx_c_asset_disposal_type) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_asset_model

Varlık modelleri

> Ek alanlar `llx_asset_model_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `ref` | varchar | 128 | Belge veya kayıt numarası |
| `ref_ext` | varchar | 255 | Dış sistemdeki numarası |
| `label` | varchar | 255 | Ad |
| `asset_type` | smallint |  | Varlık türü |
| `fk_pays` | integer |  | Ülke |
| `note_public` | text |  | Belgede görünen not |
| `note_private` | text |  | İç not |
| `date_creation` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `status` | smallint |  | Durum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_pays` | [`llx_c_country`](19-sozluk.md#llx_c_country) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_asset_depreciation

Amortisman planı satırları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_asset` | integer |  | Duran varlık |
| `depreciation_mode` | varchar | 255 | Amortisman planı (ekonomik veya mali) |
| `ref` | varchar | 255 | Belge veya kayıt numarası |
| `depreciation_date` | datetime |  | Amortisman tarihi |
| `depreciation_ht` | double | 24,8 | Amortisman tutarı |
| `cumulative_depreciation_ht` | double | 24,8 | Birikmiş amortisman |
| `accountancy_code_debit` | varchar | 32 | Borç hesabı |
| `accountancy_code_credit` | varchar | 32 | Alacak hesabı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_asset` | [`llx_asset`](#llx_asset) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_asset_depreciation_options_economic

Ekonomik amortisman ayarları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_asset` | integer |  | Duran varlık |
| `fk_asset_model` | integer |  | Varlık modeli |
| `depreciation_type` | smallint |  | Amortisman yöntemi (0 normal, 1 azalan, 2 istisnai) |
| `accelerated_depreciation_option` | boolean |  | Hızlandırılmış amortisman var mı? |
| `degressive_coefficient` | double | 24,8 | Azalan bakiyeler katsayısı |
| `duration` | smallint |  | Hizmet süresi |
| `duration_type` | smallint |  | Süre birimi (0 yıl, 1 ay, 2 gün) |
| `amount_base_depreciation_ht` | double | 24,8 | Amortismana esas tutar |
| `amount_base_deductible_ht` | double | 24,8 | İndirilebilir en yüksek tutar |
| `total_amount_last_depreciation_ht` | double | 24,8 | Önceki amortismanların toplamı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_asset` | [`llx_asset`](#llx_asset) | rowid ile eşleşir |
| `fk_asset_model` | [`llx_asset_model`](#llx_asset_model) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_asset_depreciation_options_fiscal

Mali amortisman ayarları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_asset` | integer |  | Duran varlık |
| `fk_asset_model` | integer |  | Varlık modeli |
| `depreciation_type` | smallint |  | Amortisman yöntemi (0 normal, 1 azalan, 2 istisnai) |
| `degressive_coefficient` | double | 24,8 | Azalan bakiyeler katsayısı |
| `duration` | smallint |  | Hizmet süresi |
| `duration_type` | smallint |  | Süre birimi (0 yıl, 1 ay, 2 gün) |
| `amount_base_depreciation_ht` | double | 24,8 | Amortismana esas tutar |
| `amount_base_deductible_ht` | double | 24,8 | İndirilebilir en yüksek tutar |
| `total_amount_last_depreciation_ht` | double | 24,8 | Önceki amortismanların toplamı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_asset` | [`llx_asset`](#llx_asset) | rowid ile eşleşir |
| `fk_asset_model` | [`llx_asset_model`](#llx_asset_model) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_asset_accountancy_codes_economic

Ekonomik amortisman muhasebe hesapları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_asset` | integer |  | Duran varlık |
| `fk_asset_model` | integer |  | Varlık modeli |
| `depreciation_asset` | varchar | 32 | Birikmiş amortisman hesabı |
| `depreciation_expense` | varchar | 32 | Amortisman gideri hesabı |
| `value_asset_sold` | varchar | 32 | Satılan varlığın değeri hesabı |
| `receivable_on_assignment` | varchar | 32 | Varlık satışı alacak hesabı |
| `proceeds_from_sales` | varchar | 32 | Varlık satış geliri hesabı |
| `vat_collected` | varchar | 32 | Hesaplanan KDV hesabı |
| `vat_deductible` | varchar | 32 | İndirilecek KDV hesabı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_asset` | [`llx_asset`](#llx_asset) | rowid ile eşleşir |
| `fk_asset_model` | [`llx_asset_model`](#llx_asset_model) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_asset_accountancy_codes_fiscal

Mali amortisman muhasebe hesapları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_asset` | integer |  | Duran varlık |
| `fk_asset_model` | integer |  | Varlık modeli |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_asset` | [`llx_asset`](#llx_asset) | rowid ile eşleşir |
| `fk_asset_model` | [`llx_asset_model`](#llx_asset_model) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
