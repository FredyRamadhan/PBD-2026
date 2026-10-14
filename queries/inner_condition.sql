-- ============================================ --
-- ============================================ --
--        ABDILLAH JUNDAN SYAUQI L0125031       --
-- ============================================ --
-- ============================================ --
SELECT
	mahasiswa.nim AS "NIM",
	mahasiswa.nama_mahasiswa AS "Nama Mahasiswa",
	krs_detail.nama_kelas AS "Nama Kelas"
FROM mahasiswa
INNER JOIN krs_detail
	ON mahasiswa.nim = krs_detail.nim
WHERE krs_detail.nama_kelas = 'A';

SELECT
	mahasiswa.prodi,
	COUNT(mahasiswa.nim) AS "Jumlah Mahasiswa",
	COUNT(krs_detail.nama_kelas) AS "Jumlah Kelas"
FROM mahasiswa
INNER JOIN krs_detail
	ON mahasiswa.nim = krs_detail.nim
GROUP BY prodi 
HAVING COUNT(krs_detail.nama_kelas) > 1;
	
