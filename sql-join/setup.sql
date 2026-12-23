-- ================================================================
--   JOIN dersi — örnek tablolar
--   Bir kez çalıştırın. Her şey ayrı bir şemaya (joinler) kurulur.
--   Bozulursa: DROP SCHEMA joinler CASCADE;  → bu dosyayı tekrar çalıştır.
-- ================================================================

CREATE SCHEMA IF NOT EXISTS joinler;
SET search_path TO joinler;

-- ---------- 1) OKUL: öğrenci → kayıt → ders → profesör ----------
CREATE TABLE professors (
    id   INT PRIMARY KEY,
    name TEXT
);

CREATE TABLE courses (
    id           INT PRIMARY KEY,
    name         TEXT,
    professor_id INT REFERENCES professors(id)
);

CREATE TABLE students (
    id   INT PRIMARY KEY,
    name TEXT
);

-- ara tablo: hangi öğrenci hangi dersi alıyor
CREATE TABLE enrollments (
    id         INT PRIMARY KEY,
    student_id INT REFERENCES students(id),
    course_id  INT REFERENCES courses(id)
);

INSERT INTO professors VALUES (1, 'Prof. Demir'), (2, 'Prof. Kaya'),
    (3, 'Prof. Yıldız');      -- henüz hiç ders vermiyor

INSERT INTO courses VALUES
    (1, 'SQL',        1),
    (2, 'Python',     2),
    (3, 'İstatistik', 1),
    (4, 'Excel',      2);      -- bu derse kimse kayıtlı değil

INSERT INTO students VALUES
    (1, 'Ali'), (2, 'Ayşe'), (3, 'Can'),
    (4, 'Zeynep');             -- hiçbir derse kayıtlı değil

INSERT INTO enrollments VALUES
    (1, 1, 1),   -- Ali    → SQL
    (2, 1, 2),   -- Ali    → Python
    (3, 2, 1),   -- Ayşe   → SQL
    (4, 3, 3);   -- Can    → İstatistik

