-- Praktikum Pertemuan 7
-- Abdillah Jundan Syauqi (L0125031)

-- No 3
-- Function
CREATE OR REPLACE FUNCTION func_kapasitas_tersisa (parameter_kelas VARCHAR)
RETURNS INT AS $$
DECLARE
	kapasitas_maksimal INT := 5; -- Misalkan kapasitas per kelas adalah 5
	jumlah_mahasiswa INT;
	kapasitas_tersisa INT;
BEGIN
	SELECT COUNT(nim)
	INTO jumlah_mahasiswa
	FROM krs_detail
	WHERE nama_kelas = parameter_kelas;

	kapasitas_tersisa := kapasitas_maksimal - jumlah_mahasiswa;
	RETURN kapasitas_tersisa;
END;
$$ LANGUAGE plpgsql;

-- Contoh pemanggilan fungsi pada kelas A
SELECT func_kapasitas_tersisa('A') AS "Jumlah kapasitas tersisa";

-- ==================================================================
-- No 4
-- Looping
DO $$
DECLARE
	kapasitas_maksimal INT := 5;
	data_kelas RECORD;
	status_kelas VARCHAR;
BEGIN
	FOR data_kelas IN
		SELECT 
			COUNT(nim) AS jumlah_mahasiswa,
			nama_kelas
		FROM krs_detail
		GROUP BY nama_kelas
	LOOP

		IF data_kelas.jumlah_mahasiswa < kapasitas_maksimal THEN
			status_kelas := 'Tersedia';
			
		ELSIF data_kelas.jumlah_mahasiswa = kapasitas_maksimal THEN
			status_kelas := 'Penuh';
			
		ELSE
			status_kelas := 'Melebihi Kapasitas';

		END IF;

		RAISE NOTICE '% | %/% | %',
			data_kelas.nama_kelas,
			data_kelas.jumlah_mahasiswa,
			kapasitas_maksimal,
			status_kelas;
	
	END LOOP;
END;
$$ LANGUAGE plpgsql;

-- =================================================================
-- No 5
-- pagination dengan OFFSET dan FETCH
SELECT *
FROM dosen
ORDER BY id_dosen DESC
OFFSET 3 ROWS
FETCH NEXT 5 ROWS ONLY;
