-- Fredy Tri Ramadhan L0123057

-- menghapus constraint dulu karena tabel kami ada "on delete cascade atau on delete set null"
-- jadi kemungkinan bakal ttp valid

ALTER TABLE kelas 
    DROP CONSTRAINT IF EXISTS kelas_kode_matkul_fkey,
    ADD CONSTRAINT kelas_kode_matkul_fkey 
        FOREIGN KEY (kode_matkul) REFERENCES mata_kuliah(kode_matkul);

-- transaksi
DO $$
BEGIN
    DELETE FROM mahasiswa 
    WHERE nim = 'M0522010';
    RAISE NOTICE 'Mahasiswa M0522010 berhasil dihapus.';

    DELETE FROM ruangan 
    WHERE id_ruangan = 'R001';
    RAISE NOTICE 'Ruangan R001 berhasil dihapus.';

    -- Simulasi eror
    BEGIN
        DELETE FROM mata_kuliah 
        WHERE kode_matkul = 'MK001';

        RAISE NOTICE 'MK001 dihapus';
    EXCEPTION
        WHEN foreign_key_violation THEN
            RAISE NOTICE 'Tidak dapat menghapus MK001: MK masih direferensi oleh kelas!';
    END;
END $$;

-- output:
-- NOTICE:  Mahasiswa M0522010 berhasil dihapus.
-- NOTICE:  Ruangan R001 berhasil dihapus.
-- NOTICE:  Tidak dapat menghapus MK001: MK masih direferensi oleh kelas!
-- DO