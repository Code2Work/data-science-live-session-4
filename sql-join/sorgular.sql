-- ================================================================
--   JOIN — BAĞLANTI · TAKMA AD · "HEPSİ GELSİN" · ZİNCİR
--   Önce setup.sql'i bir kez çalıştırın, sonra her sorguyu AYRI çalıştırın.
-- ================================================================
SET search_path TO joinler;


-- ── ADIM 0 — Hata mesajı bir ipucu ─────────────────────────────
--   column "..." does not exist                → o kolon o tabloda yok, şemaya bak
--   missing FROM-clause entry for table "..."  → o takma ad sorguda tanımlı değil
--   column reference "..." is ambiguous        → aynı ad iki tabloda, başına takma ad yaz


-- ── ADIM 1 — Tablolar ve OKLAR ─────────────────────────────────
-- Soru: Tablolarda hangi kolonlar var, tablolar birbirine nasıl bağlanıyor?
SELECT * FROM students;      -- id, name
SELECT * FROM enrollments;   -- id, student_id, course_id
SELECT * FROM courses;       -- id, name, professor_id
SELECT * FROM professors;    -- id, name   (Prof. Yıldız'ın dersi yok)

--  KURAL: <tablo>_id → o tablonun id'si
--     enrollments.student_id → students.id
--     enrollments.course_id  → courses.id
--     courses.professor_id   → professors.id
--  ON koşulu HEP bu oklardan biri. İsimle (name = name) bağlanmaz.


-- ── ADIM 2 — Adı UYDURMA, sorudaki şemadan KOPYALA ─────────────
-- Soru: Her öğrencinin adını ve aldığı derslerin adını listeleyin.
-- students(id, name)  enrollments(id, student_id, course_id)  courses(id, name, professor_id)
SELECT s.name AS ogrenci, c.name AS ders
FROM students AS s
JOIN enrollments AS e ON e.student_id = s.id
JOIN courses     AS c ON e.course_id  = c.id;

-- ❌ 2a) Olmayan kolon
-- Soru: Öğrencilerin adlarını listeleyin.
SELECT s.student_name 
FROM students AS s;
--  students(id, name) → sadece name

-- ❌ 2b) Noktadan sonra iki şey
-- Soru: Öğrencilerin kayıtlı olduğu derslerin numaralarını listeleyin.
SELECT e.course_id 
FROM students AS s
JOIN enrollments AS e 
ON e.student.id = s.id;
--  e.student.id ❌   e.student_id ✅   (takma_ad.kolon → tek nokta)

-- ❌ 2c) Kolonu yanlış tabloda aramak
-- Soru: Derse kaydı olan öğrencilerin adlarını listeleyin.
SELECT s.name 
FROM students AS s
JOIN enrollments AS e 
ON s.student_id = e.id;
--  student_id enrollments'ta → e.student_id = s.id


-- ⚠️ 2d) Hata VERMEYEN yanlış: isimle bağlamak
-- Soru: Her öğrencinin adını ve aldığı dersin adını listeleyin.
SELECT s.name, c.name 
FROM students AS s
JOIN courses AS c 
ON s.name = c.name;
--  Sonuç boş. Boş/tuhaf sonuç → ON satırına bak: bir OK mu?


-- ── ADIM 3 — Takma ad: ver, sonra HEP o adla çağır ─────────────
--   FROM students AS s   → TABLOYA kısa ad
--   s.name AS ogrenci    → KOLONA sonuç başlığı
--   SQL önce FROM/JOIN'i okur, SELECT'i en son → önce FROM/JOIN'i yaz.

-- ❌ 3a) Başka harfle çağırmak
-- Soru: Öğrencilerin adlarını listeleyin (students tablosuna s adını verin).
SELECT ch.name 
FROM students AS s;

-- ❌ 3b) Ad verip tam adı kullanmak
-- Soru: Öğrencilerin adlarını listeleyin (students tablosuna s adını verin).
SELECT students.name 
FROM students AS s;
--  Ad verdiysen tam ad geçersiz.


-- ── ADIM 4 — INNER / LEFT: "hepsi gelsin" denen tablo FROM'a ───
-- 4a) JOIN: sadece eşleşenler → Zeynep YOK
-- Soru: Derse kaydı olan öğrencileri ve kayıtlı oldukları ders numaralarını listeleyin.
SELECT s.name, e.course_id
FROM students AS s
JOIN enrollments AS e
ON e.student_id = s.id;

-- 4b) LEFT JOIN: FROM'dakilerin hepsi → Zeynep | NULL
-- Soru: Tüm öğrencileri ve kayıtlı oldukları ders numaralarını listeleyin.
--       Hiç derse kaydolmamış öğrenci de gelsin.
SELECT s.name, e.course_id
FROM students AS s
LEFT JOIN enrollments AS e
ON e.student_id = s.id;

--  KARAR: "tüm X'ler", "X olmasa da", "bazı X'lerin Y'si olmayabilir"
--         → X FROM'a, diğeri LEFT JOIN.  "Sadece ... olanlar" → düz JOIN.

-- Soru: Tüm dersleri ve o derse kayıtlı öğrenci numaralarını listeleyin.
--       Öğrencisi olmayan ders de gelsin.   → X = ders
SELECT c.name, e.student_id
FROM courses AS c
LEFT JOIN enrollments AS e 
ON e.course_id = c.id;
--  Excel | NULL ✅   (RIGHT JOIN ile de olur; tek kalıp için hep "X FROM'da + LEFT")

-- ⚠️ 4c) Hata VERMEYEN yanlış: tabloları ters yazmak
-- Soru: Her öğrenciyi ve kayıtlı olduğu ders numarasını listeleyin.
--       Bazı öğrenciler hiç kaydolmamış olabilir.
SELECT s.name, e.course_id
FROM enrollments AS e
LEFT JOIN students AS s
ON e.student_id = s.id;
--  Zeynep YOK → students FROM'da olmalıydı (4b).


-- ── ADIM 5 — Zincir: okları sırayla takip et ───────────────────
--   students → enrollments → courses → professors

-- ❌ 5a) Atlamak: öğrenciden hocaya doğrudan ok yok
-- Soru: Her öğrencinin adını ve dersini aldığı hocanın adını listeleyin.
SELECT s.name, p.name
FROM students AS s
JOIN professors AS p
ON s.professor_id = p.id;

-- 5b) Bir kez LEFT dediysen devamı da LEFT → Zeynep | NULL | NULL
-- Soru: Tüm öğrencileri, aldıkları dersleri ve o dersin hocasını listeleyin.
--       Hiç derse kaydolmamış öğrenci de gelsin.
SELECT s.name AS ogrenci, c.name AS ders, p.name AS hoca
FROM students AS s
LEFT JOIN enrollments AS e ON e.student_id   = s.id
LEFT JOIN courses     AS c ON e.course_id    = c.id
LEFT JOIN professors  AS p ON c.professor_id = p.id;

