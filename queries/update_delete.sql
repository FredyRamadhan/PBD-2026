SELECT * FROM class_instance; 
UPDATE class_instance ci
SET jam_mulai = '07:30:00', jam_selesai = '10:00:00'
FROM mata_kuliah mk
WHERE ci.kode_matkul = mk.kode_matkul 
    AND ci.jam_mulai = '08:00:00' 
    AND mk.sks = 3;
SELECT * FROM class_instance; 

SELECT * FROM ruangan; 
UPDATE ruangan
SET nama_ruangan = 'Daring/Online'
WHERE id_ruangan < 'R003';
SELECT * FROM ruangan; 

SELECT nama_dosen FROM dosen; 
UPDATE dosen
SET nama_dosen = 'Nama Orang, M.Si.'
WHERE id_dosen = 'D004';
SELECT nama_dosen FROM dosen; 


DELETE FROM mahasiswa
WHERE angkatan = 2022 AND prodi != 'Informatika';

DELETE FROM krs
WHERE is_validated = FALSE;

DELETE FROM dosen
WHERE nama_dosen = 'Rafi Akmal, S.Kom, M.Kom.';