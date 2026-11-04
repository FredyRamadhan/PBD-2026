-- Fredy Tri Ramdhan L0123057

CREATE OR REPLACE PROCEDURE sp_cari_krs_mahasiswa_proc(
    p_search VARCHAR,
    INOUT cur REFCURSOR
)
LANGUAGE plpgsql
AS $$
BEGIN
    OPEN cur FOR
    SELECT 
        m.nim,
        m.nama_mahasiswa,
        mk.nama_matkul,
        kd.nama_kelas,
        mk.sks
    FROM mahasiswa m
    JOIN krs_detail kd ON m.nim = kd.nim
    JOIN mata_kuliah mk ON kd.kode_matkul = mk.kode_matkul
    WHERE 
        m.nim ILIKE '%' || p_search || '%' 
        OR m.nama_mahasiswa ILIKE '%' || p_search || '%';
END;
$$

CALL sp_cari_krs_mahasiswa_proc('M0521001', 'fetch_result');
FETCH ALL FROM fetch_result;

CALL sp_cari_krs_mahasiswa_proc('fredy', 'fetch_result');
FETCH ALL FROM fetch_result;