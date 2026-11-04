BEGIN;

INSERT INTO "ruangan" ("id_ruangan", "nama_ruangan") VALUES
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

INSERT INTO "dosen" ("id_dosen", "nama_dosen") VALUES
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

INSERT INTO "mahasiswa" ("nim", "nama_mahasiswa", "prodi", "angkatan", "jml_sks_maks") VALUES
  ('M0521001', 'Rafi Akmal', 'Informatika', 2025, 24),
  ('M0521002', 'Abdillah Jundan Syauqi', 'Informatika', 2025, 24),
  ('M0521009', 'Iwan False', 'Informatika', 2022, 22),
  ('M0522003', 'Fredy Tri Ramadhan', 'Informatika', 2023, 24),
  ('M0522004', 'Dewi Maharani', 'Sistem Informasi', 2022, 24),
  ('M0522010', 'Joko Widodo', 'Sistem Informasi', 2022, 24),
  ('M0523005', 'Eko Prasetyo', 'Ilmu Komputer', 2023, 20),
  ('M0523006', 'Fajar Nugroho', 'Ilmu Komputer', 2023, 24),
  ('M0524007', 'Gita Gutawa', 'Sains Data', 2024, 24),
  ('M0524008', 'Hadi Sucipto', 'Sains Data', 2024, 24);

INSERT INTO "mata_kuliah" ("kode_matkul", "nama_matkul", "sks", "is_smt_genap") VALUES
  ('MK001', 'Basis Data', 3, false),
  ('MK002', 'Struktur Data', 3, false),
  ('MK003', 'Pemrograman Web', 3, true),
  ('MK004', 'Algoritma Pemrograman', 4, false),
  ('MK005', 'Jaringan Komputer', 3, true),
  ('MK006', 'Sistem Operasi', 3, true),
  ('MK007', 'Kecerdasan Buatan', 3, false),
  ('MK008', 'Rekayasa Perangkat Lunak', 3, true),
  ('MK009', 'Keamanan Siber', 2, false),
  ('MK010', 'Kalkulus Dasar', 3, true);

INSERT INTO "kelas" ("kode_matkul", "nama_kelas", "id_dosen") VALUES
  ('MK001', 'A', 'D001'),
  ('MK002', 'A', 'D002'),
  ('MK003', 'B', 'D003'),
  ('MK004', 'A', 'D004'),
  ('MK005', 'C', 'D005'),
  ('MK006', 'A', 'D006'),
  ('MK007', 'B', 'D007'),
  ('MK008', 'A', 'D008'),
  ('MK009', 'C', 'D009'),
  ('MK010', 'A', 'D010');

INSERT INTO "class_instance" ("kode_matkul", "nama_kelas", "is_praktikum", "hari", "jam_mulai", "jam_selesai", "id_ruangan") OVERRIDING SYSTEM VALUE VALUES
  ('MK001', 'A', false, 'Senin', '08:00:00', '10:30:00', 'R001'),
  ('MK002', 'A', false, 'Selasa', '13:00:00', '15:30:00', 'R002'),
  ('MK003', 'B', false, 'Rabu', '08:00:00', '10:30:00', 'R003'),
  ('MK004', 'A', false, 'Kamis', '07:30:00', '11:00:00', 'R005'),
  ('MK005', 'C', false, 'Jumat', '14:00:00', '16:30:00', 'R006'),
  ('MK006', 'A', false, 'Senin', '13:00:00', '15:30:00', 'R007'),
  ('MK007', 'B', false, 'Selasa', '09:00:00', '11:30:00', 'R008'),
  ('MK008', 'A', false, 'Rabu', '13:00:00', '15:30:00', 'R004'),
  ('MK009', 'C', false, 'Kamis', '14:00:00', '15:40:00', 'R009'),
  ('MK010', 'A', false, 'Jumat', '08:00:00', '10:30:00', 'R010');

INSERT INTO "krs" ("nim", "tahun", "is_smt_genap", "is_validated", "date_created") VALUES
  ('M0521001', 2026, false, true, '2026-10-09 11:54:26.923327'),
  ('M0521002', 2026, false, true, '2026-10-09 11:54:26.923327'),
  ('M0521009', 2026, false, false, '2026-10-09 11:54:26.923327'),
  ('M0522003', 2026, true, true, '2026-10-09 11:54:26.923327'),
  ('M0522004', 2026, false, true, '2026-10-09 11:54:26.923327'),
  ('M0522010', 2026, true, true, '2026-10-09 11:54:26.923327'),
  ('M0523005', 2026, true, false, '2026-10-09 11:54:26.923327'),
  ('M0523006', 2026, true, true, '2026-10-09 11:54:26.923327'),
  ('M0524007', 2026, false, true, '2026-10-09 11:54:26.923327'),
  ('M0524008', 2026, true, false, '2026-10-09 11:54:26.923327');

INSERT INTO "krs_detail" ("nim", "tahun", "is_smt_genap", "kode_matkul", "nama_kelas") VALUES
  ('M0521001', 2026, false, 'MK001', 'A'),
  ('M0521002', 2026, false, 'MK002', 'A'),
  ('M0521009', 2026, false, 'MK009', 'C'),
  ('M0522003', 2026, true, 'MK003', 'B'),
  ('M0522004', 2026, false, 'MK004', 'A'),
  ('M0522010', 2026, true, 'MK010', 'A'),
  ('M0523005', 2026, true, 'MK005', 'C'),
  ('M0523006', 2026, true, 'MK006', 'A'),
  ('M0524007', 2026, false, 'MK007', 'B'),
  ('M0524008', 2026, true, 'MK008', 'A');

COMMIT;
