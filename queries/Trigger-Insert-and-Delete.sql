-- Abdillah Jundan Syauqi (L0125031)

-- No 4
-- Trigger untuk Validasi INSERT atau UPDATE

-- Membuat function untuk mengecek ruangan tidak bertabrakan
CREATE OR REPLACE FUNCTION check_room_conflict()
-- Kembalikan sebagai trigger
RETURNS TRIGGER AS $$
BEGIN
	-- Jika ID ruangan yang ditambahkan masih baru atau tidak memiliki duplikasi, langsung mengembalikan ID ruangan yang baru
    IF NEW.id_ruangan IS NULL THEN
        RETURN NEW;
    END IF;

	-- Jika ID ruangan yang ditambahkan sudah memiliki kelas 
    IF EXISTS (
		-- Pilih satu dari ruangan yang memiliki ID ruangan, hari, jam mulai, dan jam selesai yang sama dari yang ditambahkan
        SELECT 1 
        FROM class_instance 
        WHERE id_ruangan = NEW.id_ruangan
            AND LOWER(hari) = LOWER(NEW.hari)
            AND (NEW.jam_mulai < jam_selesai AND NEW.jam_selesai > jam_mulai)
			-- Pilih yang memiliki kode matkul, nama kelas, dan tipe kelas (praktikum atau bukan) yang berbeda dari yang ditambahkan
            AND NOT (kode_matkul = NEW.kode_matkul 
                    AND nama_kelas = NEW.nama_kelas 
                    AND is_praktikum = NEW.is_praktikum)
    ) THEN
		-- Munculkan exception dengan notice berisi ruangan sudah dipesan atau dibooking pada hari, jam mulai, dan jam selesai sebagai berikut
        RAISE EXCEPTION 'Room collision: Room % is already booked on % between % and %.', 
            NEW.id_ruangan, NEW.hari, NEW.jam_mulai, NEW.jam_selesai;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Buat trigger yang aktif saat sebelum menambahkan atau memperbarui data di class_instance
CREATE OR REPLACE TRIGGER trg_check_room_conflict
BEFORE INSERT OR UPDATE ON class_instance
FOR EACH ROW
-- trigger mengaktifkan function saat aktif
EXECUTE FUNCTION check_room_conflict();

-- Contoh transaksi saat menambahkan data ke tabel dengan value yang sama
BEGIN;
INSERT INTO mata_kuliah (kode_matkul, nama_matkul, sks, is_smt_genap) VALUES
('MK011', 'Matematika Diskrit II', 2, FALSE);

INSERT INTO kelas (kode_matkul, nama_kelas, id_dosen) VALUES
('MK011', 'B', 'D004');

INSERT INTO class_instance (kode_matkul, nama_kelas, is_praktikum, hari, jam_mulai, jam_selesai, id_ruangan) VALUES
('MK011', 'B', TRUE, 'Selasa',  '13:00:00', '15:30:00', 'R002');

ROLLBACK;

-- No 5
-- TRIGGER untuk DELETE atau AFTER INSERT

-- Membuat function untuk mengecek dosen masih mengajar di suatu kelas atau tidak
CREATE OR REPLACE FUNCTION cek_kelas_dosen()
RETURNS TRIGGER AS $$
-- Mendeklarasi jumlah kelas yang diampu oleh dosen yang dipilih
DECLARE
    jumlah_kelas INT;
BEGIN
	-- Masukkan jumlah kelas yang diampu oleh dosen ke jumlah_kelas
    SELECT COUNT(*)
    INTO jumlah_kelas
    FROM kelas
    WHERE id_dosen = OLD.id_dosen;

	-- Mengecek apakah kelas yang diampu lebih dari nol (dosen mengajar di suatu kelas)
    IF jumlah_kelas > 0 THEN
		-- Munculkan exception yang menunjukkan jumlah kelas yang diampu oleh dosen tersebut
        RAISE EXCEPTION
            'Dosen tidak dapat dihapus karena masih mengajar di % kelas.',
            jumlah_kelas;
    END IF;

	-- Kembalikan data dosen yang lama
    RETURN OLD;
END;
$$ LANGUAGE plpgsql;

-- Buat sebuah trigger yang aktif sebelum menghapus suatu data dosen dari tabel dosen
CREATE OR REPLACE TRIGGER trg_cek_kelas_dosen
BEFORE DELETE ON dosen
FOR EACH ROW
-- Trigger mengeksekusi fungsi tadi
EXECUTE FUNCTION cek_kelas_dosen();

-- Contoh transaksi saat ingin menghapus dosen dengan id D001.
-- D001 masih mengajar di kelas A dengan id mata kuliah MK001
BEGIN;
	DELETE FROM dosen
	WHERE id_dosen = 'D001';
ROLLBACK;
