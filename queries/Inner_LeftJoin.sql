-- =============================================================================
-- Rafi Akmal 
-- L0125124
-- TUGAS 1: INNER JOIN
-- =============================================================================

SELECT 
    kd.nim,
    mk.nama_matkul,
    mk.sks,
    kd.nama_kelas
FROM 
    krs_detail kd
INNER JOIN 
    mata_kuliah mk ON kd.kode_matkul = mk.kode_matkul;


-- =============================================================================
-- Rafi Akmal 
-- L0125124
-- TUGAS 2: LEFT JOIN
-- =============================================================================

SELECT 
    m.nim,
    m.nama_mahasiswa,
    m.prodi,
    k.tahun AS tahun_krs,
    k.is_validated
FROM 
    mahasiswa m
LEFT JOIN 
    krs k ON m.nim = k.nim;