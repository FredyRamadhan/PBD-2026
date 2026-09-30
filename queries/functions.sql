-- String Functions 
SELECT CONCAT('Kelas ', mk.nama_matkul, ' kelas ', kls.nama_kelas, ' dilaksanakan setiap hari ', ci.hari, ' pukul ', ci.jam_mulai, ' hingga ', ci.jam_selesai) AS "Informasi"
FROM kelas AS kls
JOIN mata_kuliah AS mk ON kls.kode_matkul = mk.kode_matkul
JOIN class_instance AS ci ON kls.kode_matkul = ci.kode_matkul AND kls.nama_kelas = ci.nama_kelas;

-- Date Functions
SELECT CONCAT('Waktu hingga yudisium tersisa ',
AGE(
    DATE '2027-01-15',
    CURRENT_DATE
), 
' lagi') AS "Info info";

-- System functions
SELECT mk.nama_matkul AS "Matkul", ci.jam_mulai AS "Jam", 
CASE
    WHEN ci.jam_mulai > '13:00:00'::TIME THEN 'Nguwantuk'
    ELSE 'Masih seger'
END AS "Kondisi badan"
FROM kelas AS kls 
JOIN mata_kuliah AS mk ON mk.kode_matkul = kls.kode_matkul
JOIN class_instance AS ci ON kls.kode_matkul = ci.kode_matkul AND kls.nama_kelas = ci.nama_kelas;

-- Bebas
SELECT 
CONCAT(mk.nama_matkul, '-', kls.nama_kelas) AS "Nama Kelas", 
mk.sks AS "SKS",
CASE
    WHEN mk.is_smt_genap = TRUE THEN 'Genap'
    ELSE 'Ganjil'
END AS "Semester" 
FROM kelas AS kls
JOIN mata_kuliah AS mk ON mk.kode_matkul = kls.kode_matkul;