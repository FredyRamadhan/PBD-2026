-- Rafi Akmal
-- L0125124
-- Nomor 1

CREATE OR REPLACE PROCEDURE prcdr_tambah_mahasiswa(
    pr_nim VARCHAR(12),
    pr_nama VARCHAR(255),
    pr_prodi VARCHAR(255),
    pr_angkatan INT,
    pr_jml_sks INT
)
LANGUAGE plpgsql AS $$
BEGIN
	-- Cek nilai input
    IF pr_jml_sks <= 0
	THEN
    RAISE EXCEPTION 'Input tidak valid: Jumlah SKS maksimal harus lebih dari 0.';
    END IF;
	
 	-- Menyimpan data
    INSERT INTO mahasiswa (nim, nama_mahasiswa, prodi, angkatan, jml_sks_maks)
    VALUES (pr_nim, pr_nama, pr_prodi, pr_angkatan, pr_jml_sks);

    RAISE NOTICE 'Mahasiswa % berhasil ditambahkan.', pr_nama;
    
	EXCEPTION 
    	WHEN unique_violation THEN
        RAISE EXCEPTION 'Gagal: NIM % sudah terdaftar.', pr_nim;
END;
$$;

CALL prcdr_tambah_mahasiswa('M0521010', 'Ahmad Dahlan', 'Informatika', 2026, 20);
CALL prcdr_tambah_mahasiswa('M0521010', 'Budi Gunawan', 'Sistem Informasi', 2026, 20);

SELECT * FROM mahasiswa;

-- Rafi Akmal
-- L0125124
-- Nomor 2

CREATE OR REPLACE PROCEDURE prcdr_tambah_kelas(
    pr_kode_matkul VARCHAR(32),
    pr_nama_kelas VARCHAR(3),
    pr_id_dosen VARCHAR(32)
)
LANGUAGE plpgsql AS $$
BEGIN

-- Periksa ketersediaan referensi mata kuliah
IF NOT EXISTS (SELECT 1 FROM mata_kuliah WHERE kode_matkul = pr_kode_matkul) THEN
	RAISE EXCEPTION 'Gagal: Mata kuliah dengan kode % tidak ditemukan.', pr_kode_matkul;
END IF;
-- Periksa ketersediaan referensi dosen
IF pr_id_dosen IS NOT NULL AND NOT EXISTS (SELECT 1 FROM dosen WHERE id_dosen = pr_id_dosen) THEN
    RAISE EXCEPTION 'Gagal: Dosen dengan ID % tidak ditemukan.', pr_id_dosen;
END IF;

-- Menyimpan data
INSERT INTO kelas (kode_matkul, nama_kelas, id_dosen)
VALUES (pr_kode_matkul, pr_nama_kelas, pr_id_dosen);

RAISE NOTICE 'Kelas % untuk id MK % berhasil ditambahkan.', pr_nama_kelas, pr_kode_matkul;
EXCEPTION
    WHEN unique_violation THEN 
	RAISE EXCEPTION 'Gagal: Kombinasi kelas dan mata kuliah sudah ada.';
END;
$$;

CALL prcdr_tambah_kelas('MK010', 'B', 'D005');
CALL prcdr_tambah_kelas('MK010', 'A', 'D010');

select * from kelas;
