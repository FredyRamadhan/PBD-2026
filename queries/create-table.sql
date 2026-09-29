CREATE TABLE mahasiswa (
    nim VARCHAR(12) PRIMARY KEY,
    nama_mahasiswa VARCHAR(255) NOT NULL,
    prodi VARCHAR(255) NOT NULL,
    angkatan INT NOT NULL,
    jml_sks_maks INT DEFAULT 24
);

CREATE TABLE mata_kuliah (
    kode_matkul VARCHAR(32) PRIMARY KEY,
    nama_matkul VARCHAR(255) NOT NULL,
    is_smt_genap BOOLEAN NOT NULL
);

CREATE TABLE dosen (
    id_dosen VARCHAR(32) PRIMARY KEY,
    nama_dosen VARCHAR(255) NOT NULL
);

CREATE TABLE ruangan (
    id_ruangan VARCHAR(32) PRIMARY KEY,
    nama_ruangan VARCHAR(32) NOT NULL
);

CREATE TABLE kelas (
    kode_matkul VARCHAR(32) REFERENCES mata_kuliah(kode_matkul) ON DELETE CASCADE,
    nama_kelas VARCHAR(3),
    is_praktikum boolean not null default false,
    id_dosen VARCHAR(32) REFERENCES dosen(id_dosen) ON DELETE SET NULL,
    id_ruangan VARCHAR(32) REFERENCES ruangan(id_ruangan) ON DELETE SET NULL,
    sks INT NOT NULL CHECK (sks > 0),
    hari VARCHAR(12),
    jam_mulai TIME,
    jam_selesai TIME,
    PRIMARY KEY (kode_matkul, nama_kelas, is_praktikum)
);

CREATE TABLE krs (
    nim VARCHAR(12) REFERENCES mahasiswa(nim) ON DELETE CASCADE,
    smt_tahun_ajaran VARCHAR(12) NOT NULL,
    kode_matkul VARCHAR(32),
    nama_kelas VARCHAR(3),
    is_validated BOOLEAN NOT NULL DEFAULT FALSE,
    PRIMARY KEY (nim, smt_tahun_ajaran, kode_matkul),
    FOREIGN KEY (kode_matkul, nama_kelas, is_praktikum) REFERENCES kelas(kode_matkul, nama_kelas, is_praktikum) ON DELETE CASCADE
);
