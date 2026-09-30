-- =============================================== --
-- =============================================== --
-- Tugas Praktikum 04 Nomor 1
-- ABDILLAH JUNDAN SYAUQI L0125031
-- =============================================== --
-- =============================================== --

SELECT * FROM mata_kuliah; -- pengecekan data sebelum transaksi

BEGIN; -- mulai transaksi

-- data masuk
INSERT INTO mata_kuliah (kode_matkul, nama_matkul, is_smt_genap) VALUES
('MK011','Statistika & Probabilitas',FALSE),
('MK012','Aljabar Linear',TRUE),
('MK013','Metode Numerik',FALSE),
('MK014','Matematika Diskrit',TRUE),
('MK015','Sistem Digital',FALSE);

SELECT * FROM mata_kuliah; -- pengecekan data setelah ada data yang masuk

SAVEPOINT simpan_data; -- simpan data sebelum diperbarui dalam savepoint

-- ubah data yang dimasukkan sebelumnya
UPDATE mata_kuliah
SET kode_matkul =  LEFT(kode_matkul,2) || LPAD( (RIGHT(kode_matkul, 3)::int + 10)::text, 3, '0')
WHERE kode_matkul >= 'MK011';

SELECT * FROM mata_kuliah; -- pengecekan data setelah data diperbarui

ROLLBACK TO SAVEPOINT simpan_data; -- membatalkan update dengan rollback ke data saat savepoint disimpan

COMMIT; -- transaksi selesai
