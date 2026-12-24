# Proje ve Kaynak Modülü

[← Ana sayfa](../README.md) · 5 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`llx_projet`](#llx_projet) | Projeler ve fırsatlar | 42 |
| [`llx_projet_task`](#llx_projet_task) | Proje görevleri | 27 |
| [`llx_element_time`](#llx_element_time) | Harcanan süre kayıtları | 18 |
| [`llx_resource`](#llx_resource) | Kaynaklar (oda, araç gibi) | 26 |
| [`llx_element_resources`](#llx_element_resources) | Kaynağın kullanıldığı kayıtlar | 10 |

## llx_projet

Projeler ve fırsatlar

> Ek alanlar `llx_projet_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_project` | integer |  | Proje |
| `fk_soc` | integer |  | Cari |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `dateo` | date |  | İşlem tarihi |
| `datee` | date |  | Bitiş tarihi |
| `ref` | varchar | 50 | Belge veya kayıt numarası |
| `ref_ext` | varchar | 50 | Dış sistemdeki numarası |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `title` | varchar | 255 | Başlık |
| `description` | text |  | Açıklama |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `public` | integer |  | Herkese açık mı? |
| `fk_statut` | integer |  | Durum (0 taslak, 1 açık, 2 kapalı) |
| `fk_opp_status` | integer |  | Fırsat aşaması |
| `opp_percent` | double | 5,2 | Fırsat olasılığı (yüzde) |
| `fk_opp_status_end` | integer |  | Kapanıştaki fırsat aşaması |
| `date_close` | datetime |  | Kapanış tarihi |
| `fk_user_close` | integer |  | Kapatan kullanıcı |
| `note_private` | text |  | İç not |
| `note_public` | text |  | Belgede görünen not |
| `email_msgid` | varchar | 175 | E-posta mesaj kimliği |
| `email_date` | datetime |  | E-posta tarihi |
| `opp_amount` | double | 24,8 | Fırsat tutarı |
| `budget_amount` | double | 24,8 | Bütçe |
| `usage_opportunity` | integer |  | Fırsat takibinde kullanılıyor mu? |
| `usage_task` | integer |  | Görev takibinde kullanılıyor mu? |
| `usage_bill_time` | integer |  | Harcanan süre faturalanıyor mu? |
| `usage_organize_event` | integer |  | Etkinlik düzenlemede kullanılıyor mu? |
| `date_start_event` | datetime |  | Etkinliğin başlangıcı |
| `date_end_event` | datetime |  | Etkinliğin bitişi |
| `location` | varchar | 255 | Yer |
| `max_attendees` | integer |  | En çok katılımcı |
| `price_registration` | double | 24,8 | Kayıt ücreti |
| `price_booth` | double | 24,8 | Stant ücreti |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `ip` | varchar | 250 | IP adresi |
| `last_main_doc` | varchar | 255 | Son oluşturulan belge dosyası |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_opp_status` | [`llx_c_lead_status`](19-sozluk.md#llx_c_lead_status) | rowid ile eşleşir |
| `fk_opp_status_end` | [`llx_c_lead_status`](19-sozluk.md#llx_c_lead_status) | rowid ile eşleşir |
| `fk_user_close` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_projet_task

Proje görevleri

> Ek alanlar `llx_projet_task_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `ref` | varchar | 50 | Belge veya kayıt numarası |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `fk_projet` | integer |  | Proje |
| `fk_task_parent` | integer |  | Üst görev |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `dateo` | datetime |  | İşlem tarihi |
| `datee` | datetime |  | Bitiş tarihi |
| `datev` | datetime |  | Değer tarihi |
| `label` | varchar | 255 | Ad |
| `description` | text |  | Açıklama |
| `duration_effective` | real |  | Harcanan süre (saniye) |
| `planned_workload` | real |  | Planlanan iş yükü (saniye) |
| `progress` | integer |  | İlerleme yüzdesi |
| `priority` | integer |  | Öncelik |
| `budget_amount` | double | 24,8 | Bütçe |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `fk_user_valid` | integer |  | Onaylayan kullanıcı |
| `fk_statut` | smallint |  | Durum |
| `note_private` | text |  | İç not |
| `note_public` | text |  | Belgede görünen not |
| `rang` | integer |  | Satır sırası |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `billable` | smallint |  | Faturalanabilir mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_projet` | [`llx_projet`](#llx_projet) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_element_time

Harcanan süre kayıtları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `ref_ext` | varchar | 32 | Dış sistemdeki numarası |
| `fk_element` | integer |  | Bağlı kaydın numarası |
| `elementtype` | varchar | 32 | Bağlı kaydın türü |
| `element_date` | date |  | Tarih |
| `element_datehour` | datetime |  | Tarih ve saat |
| `element_duration` | double |  | Süre (saniye) |
| `fk_product` | integer |  | Ürün |
| `fk_user` | integer |  | Kullanıcı |
| `thm` | double | 24,8 | Saatlik ücret |
| `invoice_id` | integer |  | Faturanın numarası |
| `invoice_line_id` | integer |  | Fatura satırının numarası |
| `intervention_id` | integer |  | Servis müdahalesinin numarası |
| `intervention_line_id` | integer |  | Servis müdahalesi satırının numarası |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `note` | text |  | Not |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_product` | [`llx_product`](02-urun.md#llx_product) | rowid ile eşleşir |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_resource

Kaynaklar (oda, araç gibi)

> Ek alanlar `llx_resource_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `ref` | varchar | 255 | Belge veya kayıt numarası |
| `asset_number` | varchar | 255 | Seri numarası |
| `description` | text |  | Açıklama |
| `fk_code_type_resource` | varchar | 32 | Kaynak tipinin kodu |
| `address` | varchar | 255 | Adres |
| `zip` | varchar | 25 | Posta kodu |
| `town` | varchar | 50 | Şehir |
| `max_users` | integer |  | En çok kullanıcı sayısı |
| `phone` | varchar | 30 | Telefon |
| `email` | varchar | 255 | E-posta |
| `url` | varchar | 255 | Web adresi |
| `datec` | datetime |  | Kayıt zamanı |
| `date_valid` | datetime |  | Onay tarihi |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `fk_user_valid` | integer |  | Onaylayan kullanıcı |
| `fk_statut` | smallint |  | Durum |
| `note_public` | text |  | Belgede görünen not |
| `note_private` | text |  | İç not |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |
| `fk_country` | integer |  | Ülke |
| `fk_state` | integer |  | İl veya eyalet |
| `tms` | timestamp |  | Son değişiklik zamanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_country` | [`llx_c_country`](19-sozluk.md#llx_c_country) | rowid ile eşleşir |
| `fk_state` | [`llx_c_departements`](19-sozluk.md#llx_c_departements) | rowid ile eşleşir |

## llx_element_resources

Kaynağın kullanıldığı kayıtlar

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `element_id` | integer |  | Bağlı kaydın numarası |
| `element_type` | varchar | 64 | Bağlı kaydın türü |
| `resource_id` | integer |  | Kaynağın numarası |
| `resource_type` | varchar | 64 | Kaynağın türü |
| `busy` | integer |  | Meşgul mü? |
| `mandatory` | integer |  | Zorunlu mu? |
| `duree` | real |  | Süre (saniye) |
| `fk_user_create` | integer |  | Kaydı açan kullanıcı |
| `tms` | timestamp |  | Son değişiklik zamanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_create` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
