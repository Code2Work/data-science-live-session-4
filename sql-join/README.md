# SQL JOIN: Bağlantıyı Bulmak

**Code2Work Data Science — Canlı Ders**
📅 17 Aralık 2026
🎥 Ders kaydı: [vimeo.com/1256236907](https://vimeo.com/1256236907)

---

## Bu Derste Neler İşledik?

- Hata mesajını okumak: hangi mesaj nereye bakmanı söylüyor
- Tablolar arasındaki bağlantı: `<tablo>_id` → o tablonun `id`'si
- Kolon adını uydurmamak, sorudaki şemadan kopyalamak
- Takma ad (`AS`): tabloya verilen kısa ad ile kolona verilen başlığın farkı
- `JOIN` ile `LEFT JOIN` farkı ve hangisini ne zaman yazacağımız
- 3-4 tabloyu sırayla bağlamak
- Hata vermeyen ama yanlış sonuç döndüren sorgular

> **Akılda kalacak cümle:** "Tüm X'ler gelsin" deniyorsa X'in tablosu FROM'a, diğeri LEFT JOIN'e.

---

## Dosyalar

| Dosya | İçerik |
|-------|--------|
| `setup.sql` | Örnek tablolar (`joinler` şemasına kurulur) |
| `sorgular.sql` | Dersteki tüm sorgular, adım adım |
| `sunum.html` | Sunum (indirip tarayıcıda aç, ← → ile gez) |

---

## Nasıl Çalıştırılır?

1. `setup.sql` dosyasını bir kez çalıştır.
2. `sorgular.sql` içindeki sorguları **tek tek** çalıştır. ❌ işaretli olanlar bilerek hatalı, hata mesajını okumak için.
3. Tablolar bozulursa `DROP SCHEMA joinler CASCADE;` çalıştırıp `setup.sql`'i yeniden kur.
