# Üyelik, Etkinlik ve Ortaklık Modülü

[← Ana sayfa](../README.md) · 6 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`llx_adherent`](#llx_adherent) | Dernek üyeleri | 45 |
| [`llx_adherent_type`](#llx_adherent_type) | Üye tipleri | 12 |
| [`llx_adherent_type_lang`](#llx_adherent_type_lang) | Üye tipi çevirileri | 7 |
| [`llx_subscription`](#llx_subscription) | Üyelik aidatları | 15 |
| [`llx_eventorganization_conferenceorboothattendee`](#llx_eventorganization_conferenceorboothattendee) | Etkinlik katılımcıları | 23 |
| [`llx_partnership`](#llx_partnership) | İş ortaklıkları | 20 |

## llx_adherent

Dernek üyeleri

> Ek alanlar `llx_adherent_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `ref` | varchar | 30 | Belge veya kayıt numarası |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `ref_ext` | varchar | 128 | Dış sistemdeki numarası |
| `gender` | varchar | 10 | Cinsiyet |
| `civility` | varchar | 6 | Hitap |
| `lastname` | varchar | 50 | Soyad |
| `firstname` | varchar | 50 | Kişinin adı |
| `login` | varchar | 50 | Kullanıcı adı |
| `pass` | varchar | 50 | Şifre (eski alan) |
| `pass_crypted` | varchar | 128 | Şifrenin özeti |
| `fk_adherent_type` | integer |  | Üye tipi |
| `morphy` | varchar | 3 | Kişi mi kuruluş mu? (`phy` kişi, `mor` kuruluş) |
| `societe` | varchar | 128 | Kuruluş adı |
| `fk_soc` | integer |  | Cari |
| `address` | text |  | Adres |
| `zip` | varchar | 30 | Posta kodu |
| `town` | varchar | 50 | Şehir |
| `state_id` | integer |  | İl veya eyalet |
| `country` | integer |  | Ülke |
| `email` | varchar | 255 | E-posta |
| `url` | varchar | 255 | Web adresi |
| `socialnetworks` | text |  | Sosyal medya hesapları (JSON) |
| `phone` | varchar | 30 | Telefon |
| `phone_perso` | varchar | 30 | Kişisel telefon |
| `phone_mobile` | varchar | 30 | Cep telefonu |
| `birth` | date |  | Doğum tarihi |
| `birth_place` | varchar | 64 | Doğum yeri |
| `photo` | varchar | 255 | Fotoğraf dosyası |
| `statut` | smallint |  | Durum |
| `public` | smallint |  | Herkese açık mı? |
| `datefin` | datetime |  | Üyelik bitiş tarihi |
| `default_lang` | varchar | 6 | Varsayılan dil |
| `note_private` | text |  | İç not |
| `note_public` | text |  | Belgede görünen not |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `datevalid` | datetime |  | Onay tarihi |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_mod` | integer |  | Son değiştiren kullanıcı |
| `fk_user_valid` | integer |  | Onaylayan kullanıcı |
| `canvas` | varchar | 32 | Özel form adı |
| `ip` | varchar | 250 | IP adresi |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_adherent_type` | [`llx_adherent_type`](#llx_adherent_type) | rowid ile eşleşir |
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `state_id` | [`llx_c_departements`](19-sozluk.md#llx_c_departements) | rowid ile eşleşir |
| `country` | [`llx_c_country`](19-sozluk.md#llx_c_country) | rowid ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_mod` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_adherent_type

Üye tipleri

> Ek alanlar `llx_adherent_type_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `statut` | smallint |  | Durum |
| `libelle` | varchar | 50 | Ad |
| `morphy` | varchar | 3 | Kişi mi kuruluş mu? (`phy` kişi, `mor` kuruluş) |
| `duration` | varchar | 6 | Hizmet süresi |
| `subscription` | varchar | 3 | Aidat ödenecek mi? |
| `amount` | double | 24,8 | Tutar |
| `minimumamount` | double | 24,8 | En az aidat |
| `vote` | varchar | 3 | Oy hakkı var mı? |
| `note` | text |  | Not |

## llx_adherent_type_lang

Üye tipi çevirileri

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_type` | integer |  | Tür kodu |
| `lang` | varchar | 5 | Dil |
| `label` | varchar | 255 | Ad |
| `description` | text |  | Açıklama |
| `email` | text |  | E-posta |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

## llx_subscription

Üyelik aidatları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `datec` | datetime |  | Kayıt zamanı |
| `fk_adherent` | integer |  | Üye |
| `fk_type` | integer |  | Tür kodu |
| `dateadh` | datetime |  | Üyelik başlangıcı |
| `datef` | datetime |  | Fatura tarihi |
| `subscription` | double | 24,8 | Aidat ödenecek mi? |
| `fk_bank` | integer |  | Banka hareketi |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_valid` | integer |  | Onaylayan kullanıcı |
| `ref_ext` | varchar | 128 | Dış sistemdeki numarası |
| `note` | text |  | Not |
| `note_private` | text |  | İç not |
| `import_key` | varchar | 14 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_adherent` | [`llx_adherent`](#llx_adherent) | rowid ile eşleşir |
| `fk_bank` | [`llx_bank`](08-banka.md#llx_bank) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_eventorganization_conferenceorboothattendee

Etkinlik katılımcıları

> Ek alanlar `llx_eventorganization_conferenceorboothattendee_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `ref` | varchar | 128 | Belge veya kayıt numarası |
| `fk_soc` | integer |  | Cari |
| `fk_actioncomm` | integer |  | Ajanda olayı |
| `fk_project` | integer |  | Proje |
| `fk_invoice` | integer |  | Müşteri faturası |
| `email` | varchar | 128 | E-posta |
| `email_company` | varchar | 128 | Firmanın e-postası |
| `firstname` | varchar | 100 | Kişinin adı |
| `lastname` | varchar | 100 | Soyad |
| `date_subscription` | datetime |  | Kayıt tarihi |
| `amount` | double |  | Tutar |
| `note_public` | text |  | Belgede görünen not |
| `note_private` | text |  | İç not |
| `date_creation` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `last_main_doc` | varchar | 255 | Son oluşturulan belge dosyası |
| `ip` | varchar | 250 | IP adresi |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `status` | smallint |  | Durum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `fk_actioncomm` | [`llx_actioncomm`](15-ajanda.md#llx_actioncomm) | id ile eşleşir |
| `fk_project` | [`llx_projet`](13-proje.md#llx_projet) | rowid ile eşleşir |
| `fk_invoice` | [`llx_facture`](06-satis-fatura.md#llx_facture) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_partnership

İş ortaklıkları

> Ek alanlar `llx_partnership_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `ref` | varchar | 128 | Belge veya kayıt numarası |
| `status` | smallint |  | Durum |
| `fk_type` | integer |  | Tür kodu |
| `fk_soc` | integer |  | Cari |
| `fk_member` | integer |  | Üye |
| `date_partnership_start` | date |  | Ortaklık başlangıcı |
| `date_partnership_end` | date |  | Ortaklık bitişi |
| `reason_decline_or_cancel` | text |  | Ret veya iptal nedeni |
| `date_creation` | datetime |  | Kayıt zamanı |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `note_private` | text |  | İç not |
| `note_public` | text |  | Belgede görünen not |
| `last_main_doc` | varchar | 255 | Son oluşturulan belge dosyası |
| `ip` | varchar | 250 | IP adresi |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `model_pdf` | varchar | 255 | PDF şablonu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `fk_member` | [`llx_adherent`](#llx_adherent) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
