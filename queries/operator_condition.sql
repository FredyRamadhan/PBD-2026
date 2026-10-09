SELECT 
    nim, 
    nama_mahasiswa, 
    prodi, 
    angkatan, 
    jml_sks_maks
FROM mahasiswa 
WHERE (prodi = 'Informatika' OR prodi = 'Sistem Informasi') AND jml_sks_maks >= 22;

SELECT 
    kode_matkul, 
    nama_matkul, 
    sks, 
    is_smt_genap
FROM mata_kuliah
WHERE nama_matkul ILIKE '%pemrograman%';

SELECT 
    nim, 
    nama_mahasiswa, 
    prodi, 
    angkatan
FROM mahasiswa
WHERE prodi IN ('Informatika', 'Sistem Informasi', 'Teknik Komputer') AND angkatan BETWEEN 2021 AND 2024;