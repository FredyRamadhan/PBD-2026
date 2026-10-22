--RAFI AKMAL, L0125124--

SELECT nim, nama_mahasiswa
FROM mahasiswa
WHERE nim IN (SELECT nim FROM krs);

CREATE VIEW view_jadwal_mahasiswa AS
	SELECT mhsw.nama_mahasiswa, matkul.nama_matkul, krsd.tahun
FROM krs_detail krsd
JOIN mahasiswa mhsw ON krsd.nim = mhsw.nim
JOIN mata_kuliah matkul ON krsd.kode_matkul = matkul.kode_matkul;

SELECT * FROM view_jadwal_mahasiswa;



