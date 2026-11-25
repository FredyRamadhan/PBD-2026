-- Abdillah Jundan Syauqi (L0125031)

-- No 1
-- Membuat User dan Memberikan Hak Akses (CREATE USER & GRANT)

-- Buat User
CREATE USER admin_fakultas
WITH PASSWORD 'fakultas123';

CREATE USER admin_prodi
WITH PASSWORD 'prodi123';

-- Memberikan hak akses ke User 
GRANT SELECT, INSERT, UPDATE, DELETE ON mahasiswa TO admin_fakultas;
GRANT SELECT, UPDATE ON class_instance TO admin_prodi;

-- Query Untuk Uji Hak Akses

DELETE FROM mahasiswa
WHERE nim = 'M0521002';

SELECT * FROM class_instance
WHERE nama_kelas = 'A';

DELETE FROM class_instance
WHERE kode_matkul = 'MK002';

-- No 2
-- Mencabut Hak Akses (REVOKE)

REVOKE INSERT, UPDATE, DELETE ON mahasiswa FROM admin_fakultas

-- Query Untuk Uji Hak Akses
DELETE FROM mahasiswa
WHERE prodi = 'Informatika'

SELECT * FROM mahasiswa
WHERE prodi = 'Informatika'
