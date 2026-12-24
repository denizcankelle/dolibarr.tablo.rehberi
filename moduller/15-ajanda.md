# Ajanda ve İletişim Modülü

[← Ana sayfa](../README.md) · 21 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`llx_actioncomm`](#llx_actioncomm) | Ajanda olayları ve cari görüşmeleri | 45 |
| [`llx_actioncomm_reminder`](#llx_actioncomm_reminder) | Olay hatırlatmaları | 14 |
| [`llx_actioncomm_resources`](#llx_actioncomm_resources) | Olaya katılan kişi ve kaynaklar | 7 |
| [`llx_bookcal_calendar`](#llx_bookcal_calendar) | Randevu takvimleri | 17 |
| [`llx_bookcal_availabilities`](#llx_bookcal_availabilities) | Randevu uygunluk aralıkları | 19 |
| [`llx_mailing`](#llx_mailing) | E-posta kampanyaları | 25 |
| [`llx_mailing_cibles`](#llx_mailing_cibles) | Kampanyanın alıcıları | 14 |
| [`llx_mailing_unsubscribe`](#llx_mailing_unsubscribe) | E-posta listesinden çıkanlar | 6 |
| [`llx_mailing_advtarget`](#llx_mailing_advtarget) | Kaydedilmiş alıcı süzgeçleri | 9 |
| [`llx_emailcollector_emailcollector`](#llx_emailcollector_emailcollector) | E-posta toplayıcılar | 19 |
| [`llx_emailcollector_emailcollectoraction`](#llx_emailcollector_emailcollectoraction) | E-posta toplayıcının işlemleri | 10 |
| [`llx_emailcollector_emailcollectorfilter`](#llx_emailcollector_emailcollectorfilter) | E-posta toplayıcının süzgeçleri | 9 |
| [`llx_notify`](#llx_notify) | Gönderilen bildirimler | 12 |
| [`llx_notify_def`](#llx_notify_def) | Bildirim tanımları | 11 |
| [`llx_comment`](#llx_comment) | Kayıtlara yazılan yorumlar | 10 |
| [`llx_quickmemo_memo`](#llx_quickmemo_memo) | Hızlı notlar | 15 |
| [`llx_opensurvey_sondage`](#llx_opensurvey_sondage) | Anketler | 9 |
| [`llx_opensurvey_comments`](#llx_opensurvey_comments) | Anket yorumları | 7 |
| [`llx_opensurvey_formquestions`](#llx_opensurvey_formquestions) | Anket soruları | 4 |
| [`llx_opensurvey_user_formanswers`](#llx_opensurvey_user_formanswers) | Anket cevapları | 3 |
| [`llx_opensurvey_user_studs`](#llx_opensurvey_user_studs) | Ankete katılanlar | 7 |

## llx_actioncomm

Ajanda olayları ve cari görüşmeleri

> Ek alanlar `llx_actioncomm_extrafields` tablosundadır; `fk_object = id` ile bağlanır.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `id` | integer |  | Kaydın numarası (birincil anahtar) |
| `ref` | varchar | 30 | Belge veya kayıt numarası |
| `ref_ext` | varchar | 255 | Dış sistemdeki numarası |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `datep` | datetime |  | Başlangıç zamanı |
| `datep2` | datetime |  | Bitiş zamanı |
| `fk_action` | integer |  | Olay tipi numarası |
| `code` | varchar | 50 | Kod |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_mod` | integer |  | Son değiştiren kullanıcı |
| `fk_project` | integer |  | Proje |
| `fk_task` | integer |  | Görev |
| `fk_soc` | integer |  | Cari |
| `fk_contact` | integer |  | Kişi |
| `fk_parent` | integer |  | Üst kaydın numarası |
| `fk_user_action` | integer |  | Olayın sorumlusu |
| `transparency` | integer |  | Takvimde meşgul gösterilsin mi? |
| `priority` | smallint |  | Öncelik |
| `visibility` | varchar | 12 | Görünürlük |
| `fulldayevent` | smallint |  | Tüm gün mü? |
| `percent` | smallint |  | Tamamlanma yüzdesi |
| `location` | varchar | 128 | Yer |
| `durationp` | real |  | Süre |
| `label` | varchar | 255 | Ad |
| `note` | mediumtext |  | Not |
| `calling_duration` | integer |  | Görüşme süresi |
| `email_subject` | varchar | 255 | E-postanın konusu |
| `email_msgid` | varchar | 255 | E-posta mesaj kimliği |
| `email_from` | varchar | 255 | Gönderen e-posta |
| `email_to` | varchar | 255 | Alıcı e-posta |
| `email_tocc` | varchar | 255 | Bilgi (CC) alıcıları |
| `email_tobcc` | varchar | 255 | Gizli (BCC) alıcılar |
| `recurid` | varchar | 128 | Yinelenen olay kimliği |
| `recurrule` | varchar | 128 | Yineleme kuralı |
| `recurdateend` | datetime |  | Yineleme bitişi |
| `status` | smallint |  | Durum |
| `max_participants` | integer |  | En çok katılımcı |
| `fk_element` | integer |  | Bağlı kaydın numarası |
| `elementtype` | varchar | 255 | Bağlı kaydın türü |
| `ip` | varchar | 250 | IP adresi |
| `fk_bookcal_calendar` | integer |  | Randevu takvimi |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_action` | [`llx_c_actioncomm`](19-sozluk.md#llx_c_actioncomm) | id ile eşleşir |
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_mod` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_project` | [`llx_projet`](13-proje.md#llx_projet) | rowid ile eşleşir |
| `fk_task` | [`llx_projet_task`](13-proje.md#llx_projet_task) | rowid ile eşleşir |
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `fk_contact` | [`llx_socpeople`](01-cari.md#llx_socpeople) | rowid ile eşleşir |
| `fk_user_action` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_bookcal_calendar` | [`llx_bookcal_calendar`](#llx_bookcal_calendar) | rowid ile eşleşir |

## llx_actioncomm_reminder

Olay hatırlatmaları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `dateremind` | datetime |  | Hatırlatma zamanı |
| `typeremind` | varchar | 32 | Hatırlatma yolu |
| `fk_user` | integer |  | Kullanıcı |
| `fk_soc` | integer |  | Cari |
| `fk_contact` | integer |  | Kişi |
| `offsetvalue` | integer |  | Kaç birim önce |
| `offsetunit` | varchar | 1 | Süre birimi |
| `status` | integer |  | Durum |
| `datedone` | datetime |  | Hatırlatmanın gönderildiği zaman |
| `lasterror` | varchar | 128 | Son hata |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `fk_actioncomm` | integer |  | Ajanda olayı |
| `fk_email_template` | integer |  | E-posta şablonu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `fk_contact` | [`llx_socpeople`](01-cari.md#llx_socpeople) | rowid ile eşleşir |
| `fk_actioncomm` | [`llx_actioncomm`](#llx_actioncomm) | id ile eşleşir |
| `fk_email_template` | [`llx_c_email_templates`](19-sozluk.md#llx_c_email_templates) | rowid ile eşleşir |

## llx_actioncomm_resources

Olaya katılan kişi ve kaynaklar

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_actioncomm` | integer |  | Ajanda olayı |
| `element_type` | varchar | 50 | Bağlı kaydın türü |
| `fk_element` | integer |  | Bağlı kaydın numarası |
| `answer_status` | varchar | 50 | Katılım cevabı |
| `mandatory` | smallint |  | Zorunlu mu? |
| `transparency` | smallint |  | Takvimde meşgul gösterilsin mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_actioncomm` | [`llx_actioncomm`](#llx_actioncomm) | id ile eşleşir |

## llx_bookcal_calendar

Randevu takvimleri

> Ek alanlar `llx_bookcal_calendar_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `ref` | varchar | 128 | Belge veya kayıt numarası |
| `label` | varchar | 255 | Ad |
| `fk_soc` | integer |  | Cari |
| `fk_project` | integer |  | Proje |
| `description` | text |  | Açıklama |
| `note_public` | text |  | Belgede görünen not |
| `note_private` | text |  | İç not |
| `date_creation` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `status` | integer |  | Durum |
| `type` | integer |  | Tür |
| `visibility` | integer |  | Görünürlük |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `fk_project` | [`llx_projet`](13-proje.md#llx_projet) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_bookcal_availabilities

Randevu uygunluk aralıkları

> Ek alanlar `llx_bookcal_availabilities_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `label` | varchar | 255 | Ad |
| `description` | text |  | Açıklama |
| `note_public` | text |  | Belgede görünen not |
| `note_private` | text |  | İç not |
| `date_creation` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `last_main_doc` | varchar | 255 | Son oluşturulan belge dosyası |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `model_pdf` | varchar | 255 | PDF şablonu |
| `status` | integer |  | Durum |
| `start` | date |  | Başlangıç tarihi |
| `end` | date |  | Bitiş tarihi |
| `duration` | integer |  | Hizmet süresi |
| `startHour` | integer |  | Başlangıç saati |
| `endHour` | integer |  | Bitiş saati |
| `fk_bookcal_calendar` | integer |  | Randevu takvimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_bookcal_calendar` | [`llx_bookcal_calendar`](#llx_bookcal_calendar) | rowid ile eşleşir |

## llx_mailing

E-posta kampanyaları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `titre` | varchar | 128 | Başlık |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `sujet` | varchar | 128 | Konu |
| `body` | mediumtext |  | Metin |
| `cible` | varchar | 60 | Hedef kitle |
| `nbemail` | integer |  | Alıcı sayısı |
| `email_from` | varchar | 160 | Gönderen e-posta |
| `name_from` | varchar | 128 | Gönderen adı |
| `email_replyto` | varchar | 160 | Cevap adresi |
| `tag` | varchar | 128 | Etiket |
| `date_creat` | datetime |  | Kayıt zamanı |
| `date_valid` | datetime |  | Onay tarihi |
| `date_appro` | datetime |  | Yetkili onayı tarihi |
| `date_envoi` | datetime |  | Gönderim tarihi |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `fk_user_valid` | integer |  | Onaylayan kullanıcı |
| `fk_user_appro` | integer |  | Onayı veren yetkili |
| `extraparams` | varchar | 255 | Ek parametreler (JSON) |
| `statut` | smallint |  | Durum |
| `note_private` | text |  | İç not |
| `note_public` | text |  | Belgede görünen not |
| `fk_project` | integer |  | Proje |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_valid` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_appro` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_project` | [`llx_projet`](13-proje.md#llx_projet) | rowid ile eşleşir |

## llx_mailing_cibles

Kampanyanın alıcıları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_mailing` | integer |  | E-posta kampanyası |
| `fk_contact` | integer |  | Kişi |
| `lastname` | varchar | 160 | Soyad |
| `firstname` | varchar | 160 | Kişinin adı |
| `email` | varchar | 160 | E-posta |
| `tag` | varchar | 64 | Etiket |
| `statut` | smallint |  | Durum |
| `source_url` | varchar | 255 | Kaynak adresi |
| `source_id` | integer |  | Kaynak kaydın numarası |
| `source_type` | varchar | 32 | Kaynak kaydın türü |
| `date_envoi` | datetime |  | Gönderim tarihi |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `error_text` | varchar | 255 | Hata metni |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_mailing` | [`llx_mailing`](#llx_mailing) | rowid ile eşleşir |
| `fk_contact` | [`llx_socpeople`](01-cari.md#llx_socpeople) | rowid ile eşleşir |

## llx_mailing_unsubscribe

E-posta listesinden çıkanlar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `email` | varchar | 255 | E-posta |
| `ip` | varchar | 128 | IP adresi |
| `date_creat` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |

## llx_mailing_advtarget

Kaydedilmiş alıcı süzgeçleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `name` | varchar | 180 | Ad |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `fk_element` | integer |  | Bağlı kaydın numarası |
| `type_element` | varchar | 180 | Bağlı kaydın türü |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `datec` | datetime |  | Kayıt zamanı |
| `fk_user_mod` | integer |  | Son değiştiren kullanıcı |
| `tms` | timestamp |  | Son değişiklik zamanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_mod` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_emailcollector_emailcollector

E-posta toplayıcılar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `ref` | varchar | 128 | Belge veya kayıt numarası |
| `label` | varchar | 255 | Ad |
| `description` | text |  | Açıklama |
| `host` | varchar | 255 | Sunucu adresi |
| `port` | varchar | 10 | Port |
| `login` | varchar | 128 | Kullanıcı adı |
| `datelastresult` | datetime |  | Son sonuç zamanı |
| `lastresult` | text |  | Son sonuç kodu |
| `note_public` | text |  | Belgede görünen not |
| `note_private` | text |  | İç not |
| `date_creation` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `position` | integer |  | Sıra |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `status` | integer |  | Durum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_emailcollector_emailcollectoraction

E-posta toplayıcının işlemleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_emailcollector` | integer |  | E-posta toplayıcı |
| `type` | varchar | 128 | Tür |
| `date_creation` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `position` | integer |  | Sıra |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `status` | integer |  | Durum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_emailcollector` | [`llx_emailcollector_emailcollector`](#llx_emailcollector_emailcollector) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_emailcollector_emailcollectorfilter

E-posta toplayıcının süzgeçleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `fk_emailcollector` | integer |  | E-posta toplayıcı |
| `type` | varchar | 128 | Tür |
| `date_creation` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `status` | integer |  | Durum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_emailcollector` | [`llx_emailcollector_emailcollector`](#llx_emailcollector_emailcollector) | rowid ile eşleşir |
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_notify

Gönderilen bildirimler

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `daten` | datetime |  | Gönderim zamanı |
| `fk_action` | integer |  | Olay tipi |
| `fk_soc` | integer |  | Cari |
| `fk_contact` | integer |  | Kişi |
| `fk_user` | integer |  | Kullanıcı |
| `type` | varchar | 16 | Tür |
| `type_target` | varchar | 16 | Alıcı türü |
| `objet_type` | varchar | 24 | Bağlı kaydın türü |
| `objet_id` | integer |  | Bağlı kaydın numarası |
| `email` | varchar | 255 | E-posta |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_action` | [`llx_c_actioncomm`](19-sozluk.md#llx_c_actioncomm) | id ile eşleşir |
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `fk_contact` | [`llx_socpeople`](01-cari.md#llx_socpeople) | rowid ile eşleşir |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_notify_def

Bildirim tanımları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `datec` | date |  | Kayıt zamanı |
| `fk_action` | integer |  | Olay tipi |
| `fk_soc` | integer |  | Cari |
| `fk_contact` | integer |  | Kişi |
| `fk_user` | integer |  | Kullanıcı |
| `email` | varchar | 255 | E-posta |
| `threshold` | double | 24,8 | Bildirim eşiği |
| `type` | varchar | 16 | Tür |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_action` | [`llx_c_actioncomm`](19-sozluk.md#llx_c_actioncomm) | id ile eşleşir |
| `fk_soc` | [`llx_societe`](01-cari.md#llx_societe) | rowid ile eşleşir |
| `fk_contact` | [`llx_socpeople`](01-cari.md#llx_socpeople) | rowid ile eşleşir |
| `fk_user` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_comment

Kayıtlara yazılan yorumlar

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `datec` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `description` | text |  | Açıklama |
| `fk_user_author` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `fk_element` | integer |  | Bağlı kaydın numarası |
| `element_type` | varchar | 50 | Bağlı kaydın türü |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `import_key` | varchar | 125 | İçe aktarma kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_author` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_quickmemo_memo

Hızlı notlar

> Ek alanlar `llx_quickmemo_memo_extrafields` tablosundadır; `fk_object = rowid` ile bağlanır.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `fk_element` | integer |  | Bağlı kaydın numarası |
| `element_type` | varchar | 64 | Bağlı kaydın türü |
| `quick_note` | text |  | Not metni |
| `date_creation` | datetime |  | Kayıt zamanı |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `fk_user_modif` | integer |  | Son değiştiren kullanıcı |
| `fk_user_archived` | integer |  | Arşivleyen kullanıcı |
| `date_archived` | datetime |  | Arşivlenme zamanı |
| `import_key` | varchar | 14 | İçe aktarma kimliği |
| `color` | varchar | 10 | Renk |
| `private` | tinyint |  | Özel mi? |
| `status` | integer |  | Durum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_modif` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |
| `fk_user_archived` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_opensurvey_sondage

Anketler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `id_sondage`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `id_sondage` | varchar | 16 | Anketin kimliği |
| `entity` | integer |  | Şirket numarası (çok şirketli kullanımda) |
| `commentaires` | text |  | Açıklama |
| `fk_user_creat` | integer |  | Kaydı açan kullanıcı |
| `titre` | text |  | Başlık |
| `date_fin` | datetime |  | Bitiş tarihi |
| `status` | integer |  | Durum |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `sujet` | text |  | Konu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fk_user_creat` | [`llx_user`](16-ik.md#llx_user) | rowid ile eşleşir |

## llx_opensurvey_comments

Anket yorumları

**Birincil anahtar:** `id_comment`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `id_comment` | integer |  | Yorumun numarası |
| `id_sondage` | char | 16 | Anketin kimliği |
| `comment` | text |  | Yorum |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `usercomment` | text |  | Yorum |
| `date_creation` | datetime |  | Kayıt zamanı |
| `ip` | varchar | 250 | IP adresi |

## llx_opensurvey_formquestions

Anket soruları

**Birincil anahtar:** `rowid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rowid` | integer |  | Kaydın numarası (birincil anahtar) |
| `id_sondage` | varchar | 16 | Anketin kimliği |
| `question` | text |  | Soru |
| `available_answers` | text |  | Cevap seçenekleri |

## llx_opensurvey_user_formanswers

Anket cevapları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fk_user_survey` | integer |  | Katılımcının numarası |
| `fk_question` | integer |  | Sorunun numarası |
| `reponses` | text |  | Cevaplar |

## llx_opensurvey_user_studs

Ankete katılanlar

**Birincil anahtar:** `id_users`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `id_users` | integer |  | Katılımcının numarası |
| `nom` | varchar | 64 | Ad |
| `id_sondage` | varchar | 16 | Anketin kimliği |
| `reponses` | varchar | 200 | Cevaplar |
| `tms` | timestamp |  | Son değişiklik zamanı |
| `date_creation` | datetime |  | Kayıt zamanı |
| `ip` | varchar | 250 | IP adresi |
