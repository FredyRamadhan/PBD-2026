-- Query Update
SELECT * FROM kelas; -- Pengecekan sebelum update
UPDATE kelas
SET jam_mulai = '07:30:00', jam_selesai = '10:00:00'
WHERE jam_mulai = '08:00:00' AND sks = 3;
SELECT * FROM kelas; -- Pengecekan setelah update

SELECT * FROM ruangan; -- Pengecekan sebelum update
UPDATE ruangan
SET nama_ruangan = 'Daring/Online'
WHERE id_ruangan < 'R003';
SELECT * FROM ruangan; -- Pengecekan setelah update

SELECT nama_dosen FROM dosen; -- Pengecekan sebelum update
UPDATE dosen
SET nama_dosen = 'Nama Orang, M.Si.'
WHERE id_dosen = 'D004';
SELECT nama_dosen FROM dosen; -- Pengecekan setelah update

-- Query Delete
DELETE FROM mahasiswa
WHERE angkatan = 2022 AND prodi != 'Informatika';

DELETE FROM krs
WHERE is_validated = FALSE;

DELETE FROM dosen
WHERE nama_dosen = 'Rafi Akmal, S.Kom, M.Kom.';

