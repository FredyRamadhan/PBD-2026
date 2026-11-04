-- Fredy Tri Ramadhan L0123057
-- DEFINISI STORED PROCEDURE: sp_cari_krs_mahasiswa_proc

-- Prosedur ini digunakan untuk mencari data KRS (Kartu Rencana Studi) mahasiswa
-- berdasarkan parameter pencarian (NIM atau nama mahasiswa) dengan menggabungkan

-- 3 tabel berelasi: mahasiswa, krs_detail, dan mata_kuliah.

CREATE OR REPLACE PROCEDURE sp_cari_krs_mahasiswa_proc(
    -- Parameter 1 (Input): Kata kunci pencarian berupa NIM atau nama mahasiswa
    p_search VARCHAR,
    
    -- Parameter 2 (Input/Output): Cursor yang digunakan untuk menampung dan
    -- mengembalikan baris data result ke pemanggil prosedur
    INOUT cur REFCURSOR
)
LANGUAGE plpgsql -- Menggunakan bahasa prosedural PL/pgSQL
AS $$
BEGIN
    -- Membuka cursor dan mengisinya dengan hasil query SELECT di bawah ini
    OPEN cur FOR
    SELECT 
        -- 5 kolom yang ditampilkan pada hasil query:
        m.nim,             -- NIM mahasiswa (dari tabel mahasiswa)
        m.nama_mahasiswa,  -- Nama lengkap mahasiswa (dari tabel mahasiswa)
        mk.nama_matkul,    -- Nama mata kuliah yang diambil (dari tabel mata_kuliah)
        kd.nama_kelas,     -- Kelas mata kuliah, misal: 'A' (dari tabel krs_detail)
        mk.sks             -- Bobot SKS mata kuliah (dari tabel mata_kuliah)
    FROM mahasiswa m
    -- JOIN pertama: Menghubungkan tabel mahasiswa dengan tabel krs_detail melalui kolom nim
    JOIN krs_detail kd ON m.nim = kd.nim
    -- JOIN kedua: Menghubungkan krs_detail dengan mata_kuliah melalui kolom kode_matkul
    JOIN mata_kuliah mk ON kd.kode_matkul = mk.kode_matkul
    -- Filter hasil: Mencari kecocokan sebagian teks (substring) secara case-insensitive (ILIKE)
    -- baik pada kolom nim maupun kolom nama_mahasiswa
    WHERE 
        m.nim ILIKE '%' || p_search || '%' 
        OR m.nama_mahasiswa ILIKE '%' || p_search || '%';
END;
$$;


-- EKSEKUSI / PEMANGGILAN STORED PROCEDURE

-- 1. Memulai transaksi
BEGIN;

-- 2. Memanggil prosedur dengan parameter:
--    - 'M0521001': nilai parameter p_search (kata kunci pencarian)
--    - 'hasil_krs': nama cursor yang akan dibuat dan diisi datanya
CALL sp_cari_krs_mahasiswa_proc('M0521001', 'hasil_krs');

-- 3. Mengambil dan menampilkan semua baris data dari cursor 'hasil_krs'
FETCH ALL FROM hasil_krs;

-- 4. Mengakhiri transaksi
COMMIT;

-- PENJELASAN OUTPUT (HASIL QUERY):

-- Perintah "FETCH ALL FROM hasil_krs;" akan menghasilkan tabel dengan kolom:
-- 1. nim            : Nomor Induk Mahasiswa yang cocok dengan pencarian (contoh: 'M0521001')
-- 2. nama_mahasiswa : Nama mahasiswa yang bersangkutan (contoh: 'Rafi Akmal')
-- 3. nama_matkul    : Daftar mata kuliah yang diambil di KRS (contoh: 'Basis Data')
-- 4. nama_kelas     : Kelas yang diikuti untuk mata kuliah tersebut (contoh: 'A')
-- 5. sks            : Jumlah SKS untuk mata kuliah tersebut (contoh: 3)

-- Jika data mahasiswa mengambil beberapa mata kuliah, maka akan tampil beberapa baris
-- data sesuai dengan mata kuliah yang terdaftar pada tabel krs_detail.


-- Contoh 2: Pencarian berdasarkan Nama Mahasiswa
-- 1. Memulai transaksi
BEGIN;

-- 2. Memanggil prosedur dengan parameter nama mahasiswa:
--    - 'Rafi': kata kunci nama mahasiswa )
--    - 'hasil_krs_nama': nama cursor yang akan dibuat
CALL sp_cari_krs_mahasiswa_proc('Rafi', 'hasil_krs_nama');

-- 3. Mengambil dan menampilkan semua baris data dari cursor 'hasil_krs_nama'
FETCH ALL FROM hasil_krs_nama;

-- 4. Mengakhiri transaksi
COMMIT;

-- =============================================================================
-- PENJELASAN OUTPUT (HASIL QUERY):
-- =============================================================================
-- Perintah "FETCH ALL FROM hasil_krs;" akan menghasilkan tabel dengan kolom:
-- 1. nim            : Nomor Induk Mahasiswa yang cocok dengan pencarian (contoh: 'M0521001')
-- 2. nama_mahasiswa : Nama mahasiswa yang bersangkutan (contoh: 'Rafi Akmal')
-- 3. nama_matkul    : Daftar mata kuliah yang diambil di KRS (contoh: 'Basis Data')
-- 4. nama_kelas     : Kelas yang diikuti untuk mata kuliah tersebut (contoh: 'A')
-- 5. sks            : Jumlah SKS untuk mata kuliah tersebut (contoh: 3)
--
-- Jika data mahasiswa mengambil beberapa mata kuliah, maka akan tampil beberapa baris
-- data sesuai dengan mata kuliah yang terdaftar pada tabel krs_detail.
