-- Source Code
SELECT
	nama_kelas,
	COUNT(*) AS "jumlah_kelas",
	MIN(jam_mulai) AS "kelas_paling_awal",
	MAX(jam_mulai) AS "kelas_paling_akhir"
FROM class_instance
WHERE is_praktikum = FALSE
GROUP BY nama_kelas
HAVING MAX(jam_selesai) < TIME '12:00:00';

SELECT
	prodi,
	COUNT(nim) AS "jumlah_mahasiswa",
	AVG(jml_sks_maks) AS "rata-rata_sks_diambil",
	MAX(jml_sks_maks) AS "jumlah_maks_sks_paling_besar"
FROM mahasiswa
GROUP BY prodi 
HAVING COUNT(prodi) > 2;

SELECT
	COUNT(kode_matkul) AS "jumlah_mata_kuliah_per_semester",
	MAX(sks) AS "sks_mata_kuliah_terbanyak",
	MIN(sks) AS "sks_mata_kuliah_terkecil"
FROM mata_kuliah
GROUP BY is_smt_genap;