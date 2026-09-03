CREATE TABLE MAHASISWA (
    NIM VARCHAR(20) PRIMARY KEY,
    Nama_Mhs VARCHAR(100) NOT NULL,
    Angkatan INTEGER NOT NULL
);

CREATE TABLE DOSEN (
    ID_Dosen VARCHAR(20) PRIMARY KEY,
    Nama_Dosen VARCHAR(100) NOT NULL
);

CREATE TABLE MATA_KULIAH (
    Kode_Matkul VARCHAR(20) PRIMARY KEY,
    Nama_Matkul VARCHAR(100) NOT NULL,
    SKS INTEGER NOT NULL CHECK (SKS > 0),
    Semester INTEGER NOT NULL CHECK (Semester BETWEEN 1 AND 14)
);

CREATE TABLE RUANGAN (
    ID_Ruang VARCHAR(20) PRIMARY KEY,
    Nama_Ruang VARCHAR(50) NOT NULL,
    Kapasitas INTEGER NOT NULL CHECK (Kapasitas > 0)
--     Gedung VARCHAR(50),
--     Lokasi VARCHAR(100)
);

CREATE TABLE KELAS (
    ID_Kelas VARCHAR(20) PRIMARY KEY,
    Kode_Matkul VARCHAR(20) NOT NULL,
    ID_Dosen VARCHAR(20) NOT NULL,
    ID_Ruang VARCHAR(20) NOT NULL,
    Nama_Kelas VARCHAR(10) NOT NULL,
    Hari VARCHAR(10) NOT NULL,
    Jam_Mulai TIME NOT NULL,
    Jam_Selesai TIME NOT NULL,
    
    CONSTRAINT fk_jadwal_matkul 
        FOREIGN KEY (Kode_Matkul) 
        REFERENCES MATA_KULIAH(Kode_Matkul)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    
    CONSTRAINT fk_jadwal_dosen 
        FOREIGN KEY (ID_Dosen) 
        REFERENCES DOSEN(ID_Dosen)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    
    CONSTRAINT fk_jadwal_ruang 
        FOREIGN KEY (ID_Ruang) 
        REFERENCES RUANGAN(ID_Ruang)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    
    CONSTRAINT chk_jadwal_time CHECK (Jam_Mulai < Jam_Selesai),
    CONSTRAINT unique_ruang_hour UNIQUE (ID_Ruang, Hari, Jam_Mulai)
);

CREATE TABLE KRS (
    ID_KRS VARCHAR(20) PRIMARY KEY,
    NIM VARCHAR(20) NOT NULL,
    ID_Jadwal VARCHAR(20) NOT NULL,
    Tanggal_Isi DATE NOT NULL DEFAULT CURRENT_DATE,
    Semester_Enrollment VARCHAR(10) NOT NULL,
    Status_Validasi VARCHAR(20) NOT NULL DEFAULT 'Pending' 
        CHECK (Status_Validasi IN ('Pending', 'Approved', 'Rejected', 'Canceled')),
    
    CONSTRAINT fk_krs_mahasiswa 
        FOREIGN KEY (NIM) 
        REFERENCES MAHASISWA(NIM)
        ON DELETE CASCADE ON UPDATE CASCADE,
        FOREIGN KEY (ID_Jadwal) 
        REFERENCES JADWAL_KELAS(ID_Jadwal)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    
    CONSTRAINT unique_krs_student_class UNIQUE (NIM, ID_Jadwal)
);

-- CREATE INDEX idx_krs_nim ON KRS(NIM);
-- CREATE INDEX idx_krs_jadwal ON KRS(ID_Jadwal);
-- CREATE INDEX idx_krs_status ON KRS(Status_Validasi);
-- CREATE INDEX idx_jadwal_dosen ON JADWAL_KELAS(ID_Dosen);
-- CREATE INDEX idx_jadwal_matkul ON JADWAL_KELAS(Kode_Matkul);
-- CREATE INDEX idx_jadwal_ruang ON JADWAL_KELAS(ID_Ruang);
-- CREATE INDEX idx_mahasiswa_prodi ON MAHASISWA(ID_Prodi);
-- CREATE INDEX idx_dosen_prodi ON DOSEN(ID_Prodi);