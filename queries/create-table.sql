CREATE TABLE mahasiswa (
    nim             VARCHAR(12)  PRIMARY KEY,
    nama_mahasiswa  VARCHAR(255) NOT NULL,
    prodi           VARCHAR(255) NOT NULL,
    angkatan        INT          NOT NULL,
    jml_sks_maks    INT          DEFAULT 24 CHECK (jml_sks_maks > 0)
);

CREATE TABLE mata_kuliah (
    kode_matkul   VARCHAR(32)  PRIMARY KEY,
    nama_matkul   VARCHAR(255) NOT NULL,
    sks           INT          NOT NULL CHECK (sks > 0),
    is_smt_genap  BOOLEAN      NOT NULL
);

CREATE TABLE dosen (
    id_dosen    VARCHAR(32)  PRIMARY KEY,
    nama_dosen  VARCHAR(255) NOT NULL
);

CREATE TABLE ruangan (
    id_ruangan    VARCHAR(32) PRIMARY KEY,
    nama_ruangan  VARCHAR(32) NOT NULL
);

CREATE TABLE krs (
    nim           VARCHAR(12) REFERENCES mahasiswa(nim) ON DELETE CASCADE,
    tahun         INT         NOT NULL CHECK (tahun >= 2000),
    is_smt_genap  BOOLEAN     NOT NULL,
    is_validated  BOOLEAN     NOT NULL DEFAULT FALSE,
    date_created  TIMESTAMP   NOT NULL DEFAULT NOW(),
    PRIMARY KEY (nim, tahun, is_smt_genap)
);


CREATE TABLE kelas (
    kode_matkul  VARCHAR(32) REFERENCES mata_kuliah(kode_matkul) ON DELETE CASCADE,
    nama_kelas   VARCHAR(3)  NOT NULL,
    id_dosen     VARCHAR(32) REFERENCES dosen(id_dosen) ON DELETE SET NULL,
    PRIMARY KEY (kode_matkul, nama_kelas)
);

CREATE TABLE krs_detail (
    nim           VARCHAR(12),
    tahun         INT,
    is_smt_genap  BOOLEAN,
    kode_matkul   VARCHAR(32),
    nama_kelas    VARCHAR(3) NOT NULL,
    PRIMARY KEY (nim, tahun, is_smt_genap, kode_matkul),
    FOREIGN KEY (nim, tahun, is_smt_genap)
        REFERENCES krs(nim, tahun, is_smt_genap) ON DELETE CASCADE,
    FOREIGN KEY (kode_matkul, nama_kelas)
        REFERENCES kelas(kode_matkul, nama_kelas) ON DELETE CASCADE
);

CREATE TABLE class_instance (
    kode_matkul   VARCHAR(32),
    nama_kelas    VARCHAR(3),
    is_praktikum  BOOLEAN     NOT NULL DEFAULT FALSE,
    hari          VARCHAR(12) NOT NULL,
    jam_mulai     TIME        NOT NULL,
    jam_selesai   TIME        NOT NULL,
    id_ruangan    VARCHAR(32) REFERENCES ruangan(id_ruangan) ON DELETE SET NULL,
    PRIMARY KEY (kode_matkul, nama_kelas, is_praktikum),
    FOREIGN KEY (kode_matkul, nama_kelas)
        REFERENCES kelas(kode_matkul, nama_kelas) ON DELETE CASCADE,
    CONSTRAINT chk_jam_valid CHECK (jam_selesai > jam_mulai)
);




-- Trigger 1: Validate Course Semester Type (Odd / Even)

CREATE OR REPLACE FUNCTION check_semester_type_match()
RETURNS TRIGGER AS $$
DECLARE
    v_course_is_genap BOOLEAN;
BEGIN
    SELECT is_smt_genap INTO v_course_is_genap
    FROM mata_kuliah
    WHERE kode_matkul = NEW.kode_matkul;
    
    IF v_course_is_genap <> NEW.is_smt_genap THEN
        RAISE EXCEPTION 'Semester type mismatch: Course % (is_smt_genap = %) cannot be added to a % semester KRS.',
            NEW.kode_matkul, 
            v_course_is_genap, 
            CASE WHEN NEW.is_smt_genap THEN 'Even (Genap)' ELSE 'Odd (Ganjil)' END;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_check_semester_type_match
BEFORE INSERT OR UPDATE ON krs_detail
FOR EACH ROW
EXECUTE FUNCTION check_semester_type_match();



-- Trigger 2: Prevent Maximum SKS Exceeded

CREATE OR REPLACE FUNCTION check_max_sks_limit()
RETURNS TRIGGER AS $$
DECLARE
    v_max_sks INT;
    v_new_course_sks INT;
    v_current_total_sks INT;
BEGIN
    SELECT jml_sks_maks INTO v_max_sks
    FROM mahasiswa
    WHERE nim = NEW.nim;

    SELECT sks INTO v_new_course_sks
    FROM mata_kuliah
    WHERE kode_matkul = NEW.kode_matkul;

    SELECT COALESCE(SUM(mk.sks), 0) INTO v_current_total_sks
    FROM krs_detail kd
    JOIN mata_kuliah mk ON kd.kode_matkul = mk.kode_matkul
    WHERE kd.nim = NEW.nim
        AND kd.tahun = NEW.tahun
        AND kd.is_smt_genap = NEW.is_smt_genap
        AND kd.kode_matkul <> NEW.kode_matkul;

    IF (v_current_total_sks + v_new_course_sks) > v_max_sks THEN
        RAISE EXCEPTION 'Maximum SKS limit exceeded: Student % has % existing SKS. Adding course % (% SKS) exceeds maximum limit of % SKS for year % (is_smt_genap = %).',
            NEW.nim, v_current_total_sks, NEW.kode_matkul, v_new_course_sks, v_max_sks, NEW.tahun, NEW.is_smt_genap;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_check_max_sks_limit
BEFORE INSERT OR UPDATE ON krs_detail
FOR EACH ROW
EXECUTE FUNCTION check_max_sks_limit();

-- Trigger 3: Prevent Room Double-Booking

CREATE OR REPLACE FUNCTION check_room_conflict()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.id_ruangan IS NULL THEN
        RETURN NEW;
    END IF;

    IF EXISTS (
        SELECT 1 
        FROM class_instance 
        WHERE id_ruangan = NEW.id_ruangan
            AND LOWER(hari) = LOWER(NEW.hari)
            AND (NEW.jam_mulai < jam_selesai AND NEW.jam_selesai > jam_mulai)
            AND NOT (kode_matkul = NEW.kode_matkul 
                    AND nama_kelas = NEW.nama_kelas 
                    AND is_praktikum = NEW.is_praktikum)
    ) THEN
        RAISE EXCEPTION 'Room collision: Room % is already booked on % between % and %.', 
            NEW.id_ruangan, NEW.hari, NEW.jam_mulai, NEW.jam_selesai;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_check_room_conflict
BEFORE INSERT OR UPDATE ON class_instance
FOR EACH ROW
EXECUTE FUNCTION check_room_conflict();

-- 8. Trigger 4: Prevent Student Schedule Overlap

CREATE OR REPLACE FUNCTION check_student_schedule_conflict()
RETURNS TRIGGER AS $$
BEGIN
    IF EXISTS (
        SELECT 1
        FROM krs_detail kd
        JOIN class_instance ci_existing 
            ON kd.kode_matkul = ci_existing.kode_matkul 
            AND kd.nama_kelas = ci_existing.nama_kelas
        JOIN class_instance ci_new 
            ON ci_new.kode_matkul = NEW.kode_matkul 
            AND ci_new.nama_kelas = NEW.nama_kelas
        WHERE kd.nim = NEW.nim
            AND kd.tahun = NEW.tahun
            AND kd.is_smt_genap = NEW.is_smt_genap
            AND LOWER(ci_existing.hari) = LOWER(ci_new.hari)
            AND (ci_new.jam_mulai < ci_existing.jam_selesai 
                AND ci_new.jam_selesai > ci_existing.jam_mulai)
            AND kd.kode_matkul <> NEW.kode_matkul
    ) THEN
        RAISE EXCEPTION 'Schedule conflict: Student % already has a class overlapping with % (Section %) in year % (is_smt_genap = %).',
            NEW.nim, NEW.kode_matkul, NEW.nama_kelas, NEW.tahun, NEW.is_smt_genap;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_check_student_schedule_conflict
BEFORE INSERT OR UPDATE ON krs_detail
FOR EACH ROW
EXECUTE FUNCTION check_student_schedule_conflict();
