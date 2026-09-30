CREATE TABLE mahasiswa (
    nim VARCHAR(12) PRIMARY KEY,
    nama_mahasiswa VARCHAR(255) NOT NULL,
    prodi VARCHAR(255) NOT NULL,
    angkatan INT NOT NULL,
    jml_sks_maks INT DEFAULT 24
);

CREATE TABLE mata_kuliah (
    kode_matkul VARCHAR(32) PRIMARY KEY,
    nama_matkul VARCHAR(255) NOT NULL,
    is_smt_genap BOOLEAN NOT NULL
);

CREATE TABLE dosen (
    id_dosen VARCHAR(32) PRIMARY KEY,
    nama_dosen VARCHAR(255) NOT NULL
);

CREATE TABLE ruangan (
    id_ruangan VARCHAR(32) PRIMARY KEY,
    nama_ruangan VARCHAR(32) NOT NULL
);

CREATE TABLE kelas (
    kode_matkul VARCHAR(32) REFERENCES mata_kuliah(kode_matkul) ON DELETE CASCADE,
    nama_kelas VARCHAR(3),
    id_dosen VARCHAR(32) REFERENCES dosen(id_dosen) ON DELETE SET NULL,
    id_ruangan VARCHAR(32) REFERENCES ruangan(id_ruangan) ON DELETE SET NULL,
    sks INT NOT NULL CHECK (sks > 0),
    hari VARCHAR(12),
    jam_mulai TIME,
    jam_selesai TIME,
    PRIMARY KEY (kode_matkul, nama_kelas)
);

CREATE TABLE krs (
    nim VARCHAR(12) REFERENCES mahasiswa(nim) ON DELETE CASCADE,
    smt_tahun_ajaran VARCHAR(12) NOT NULL,
    kode_matkul VARCHAR(32),
    nama_kelas VARCHAR(3),
    is_validated BOOLEAN NOT NULL DEFAULT FALSE,
    PRIMARY KEY (nim, smt_tahun_ajaran, kode_matkul),
    FOREIGN KEY (kode_matkul, nama_kelas) REFERENCES kelas(kode_matkul, nama_kelas) ON DELETE CASCADE
);

-- ============================================================================================================ --
-- ============================================================================================================ --
-- 1. Insert Data ke dalam tabel Mahasiswa
-- RAFI AKMAL L0125124
-- ============================================================================================================ --
-- ============================================================================================================ --
INSERT INTO mahasiswa (nim, nama_mahasiswa, prodi, angkatan, jml_sks_maks) VALUES
('M0521001', 'Rafi Akmal', 'Informatika', 2025, 24),
('M0521002', 'Abdillah Jundan Syauqi', 'Informatika', 2025, 24),
('M0522003', 'Fredy Tri Ramadhan  ', 'Informatika', 2023, 24),
('M0522004', 'Dewi Maharani', 'Sistem Informasi', 2022, 24),
('M0523005', 'Eko Prasetyo', 'Ilmu Komputer', 2023, 20),
('M0523006', 'Fajar Nugroho', 'Ilmu Komputer', 2023, 24),
('M0524007', 'Gita Gutawa', 'Sains Data', 2024, 24),
('M0524008', 'Hadi Sucipto', 'Sains Data', 2024, 24),
('M0521009', 'Iwan False', 'Informatika', 2022, 22),
('M0522010', 'Joko Widodo', 'Sistem Informasi', 2022, 24);

-- 2. Insert Data ke dalam tabel Mata Kuliah
INSERT INTO mata_kuliah (kode_matkul, nama_matkul, is_smt_genap) VALUES
('MK001', 'Basis Data', FALSE),
('MK002', 'Struktur Data', FALSE),
('MK003', 'Pemrograman Web', TRUE),
('MK004', 'Algoritma Pemrograman', FALSE),
('MK005', 'Jaringan Komputer', TRUE),
('MK006', 'Sistem Operasi', TRUE),
('MK007', 'Kecerdasan Buatan', FALSE),
('MK008', 'Rekayasa Perangkat Lunak', TRUE),
('MK009', 'Keamanan Siber', FALSE),
('MK010', 'Kalkulus Dasar', TRUE);

-- 3. Insert Data ke dalam tabel Dosen
INSERT INTO dosen (id_dosen, nama_dosen) VALUES
('D001', 'Dr. Antonius, S.Kom., M.Kom.'),
('D002', 'Prof. Budi Rahardjo, Ph.D.'),
('D003', 'Cynthia Damayanti, M.T.'),
('D004', 'Seseorang, M.Sc.'),
('D005', 'Rafi Akmal, S.Kom, M.Kom.'),
('D006', 'Fahmi Idris, S.T., M.Eng.'),
('D007', 'Dr. Gunawan Setiadi'),
('D008', 'Hendra Kusuma, M.Cs.'),
('D009', 'Irfan Hakim, M.Kom.'),
('D010', 'Jamilah, S.Kom., M.T.');

-- 4. Insert Data ke dalam tabel Ruangan
INSERT INTO ruangan (id_ruangan, nama_ruangan) VALUES
('R001', 'Lab Komputer Dasar 1'),
('R002', 'Lab Komputer Dasar 2'),
('R003', 'Lab Jaringan'),
('R004', 'Lab Rekayasa Perangkat Lunak'),
('R005', 'Ruang Teori A'),
('R006', 'Ruang Teori B'),
('R007', 'Ruang Teori C'),
('R008', 'Auditorium 1'),
('R009', 'Lab Sistem Operasi'),
('R010', 'Lab Kecerdasan Buatan');

-- 5. Insert Data kedalam tabel Kelas (Membutuhkan Matkul, Dosen, dan Ruangan)
INSERT INTO kelas (kode_matkul, nama_kelas, id_dosen, id_ruangan, sks, hari, jam_mulai, jam_selesai) VALUES
('MK001', 'A', 'D001', 'R001', 3, 'Senin', '08:00:00', '10:30:00'),
('MK002', 'A', 'D002', 'R002', 3, 'Selasa', '13:00:00', '15:30:00'),
('MK003', 'B', 'D003', 'R003', 3, 'Rabu', '08:00:00', '10:30:00'),
('MK004', 'A', 'D004', 'R005', 4, 'Kamis', '07:30:00', '11:00:00'),
('MK005', 'C', 'D005', 'R006', 3, 'Jumat', '14:00:00', '16:30:00'),
('MK006', 'A', 'D006', 'R007', 3, 'Senin', '13:00:00', '15:30:00'),
('MK007', 'B', 'D007', 'R008', 3, 'Selasa', '09:00:00', '11:30:00'),
('MK008', 'A', 'D008', 'R004', 3, 'Rabu', '13:00:00', '15:30:00'),
('MK009', 'C', 'D009', 'R009', 2, 'Kamis', '14:00:00', '15:40:00'),
('MK010', 'A', 'D010', 'R010', 3, 'Jumat', '08:00:00', '10:30:00');

-- 6. Insert Data KRS (Membutuhkan Mahasiswa dan Kelas)
INSERT INTO krs (nim, smt_tahun_ajaran, kode_matkul, nama_kelas, is_validated) VALUES
('M0521001', 'Gasal 26/27', 'MK001', 'A', TRUE),
('M0521002', 'Gasal 26/27', 'MK002', 'A', TRUE),
('M0522003', 'Genap 26/27', 'MK003', 'B', TRUE),
('M0522004', 'Gasal 26/27', 'MK004', 'A', TRUE),
('M0523005', 'Genap 26/27', 'MK005', 'C', FALSE),
('M0523006', 'Gasal 26/27', 'MK006', 'A', TRUE),
('M0524007', 'Gasal 26/27', 'MK007', 'B', TRUE),
('M0524008', 'Genap 26/27', 'MK008', 'A', FALSE),
('M0521009', 'Gasal 26/27', 'MK009', 'C', FALSE),
('M0522010', 'Genap 26/27', 'MK010', 'A', TRUE);

SELECT * FROM kelas;

SELECT nim AS "NIM NIM mahasiswa", nama_mahasiswa AS "Mahasigma", prodi, angkatan FROM mahasiswa;

SELECT id_dosen, nama_dosen FROM dosen ORDER BY nama_dosen desc;

SELECT nim, smt_tahun_ajaran, kode_matkul, nama_kelas FROM krs ORDER BY nama_kelas ASC;

SELECT kode_matkul, id_ruangan, id_dosen from kelas;

-- ============================================================================================================ --
-- ============================================================================================================ --
-- 2. update delete 
-- ABDILLAH JUNDAN SYAUQI L0125031
-- ============================================================================================================ --
-- ============================================================================================================ --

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

-- ============================================================================================================ --
-- ============================================================================================================ --
-- 3. functions
-- FREDY TRI RAMADHAN L0123057
-- ============================================================================================================ --
-- ============================================================================================================ --

-- String Functions
select concat('Kelas ', mk.nama_matkul, ' kelas ', kls.nama_kelas, ' dilaksanakan setiap hari ', kls.hari, ' pukul ', kls.jam_mulai, ' hingga ', kls.jam_selesai) as "Informasi"
from kelas as kls join mata_kuliah as mk on kls.kode_matkul = mk.kode_matkul;

-- Date Functions
select concat('Waktu hingga yudisium tersisa',
age(
	current_date, 
	date  '2027-01-15'
), 
'lagi') as "Info info";

-- System functions
select mk.nama_matkul as "Matkul", kls.jam_mulai as "Jam", 
case
	when kls.jam_mulai > '13:00:00'::time then 'Nguwantuk'
	else 'Masih seger'
end as "Kondisi badan"
from kelas as kls join mata_kuliah as mk on mk.kode_matkul = kls.kode_matkul;

-- Bebas
select 
concat(mk.nama_matkul, '-', kls.nama_kelas) as "Nama Kelas", 
sks as "SKS",
case
	when mk.is_smt_genap = true then 'Genap'
	else 'Ganjil'
end as "Semester" 
	from kelas as kls
	join mata_kuliah as mk
	on mk.kode_matkul = kls.kode_matkul;