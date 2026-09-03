# Simple Student Class Enrollment System with PostgreSQL

A simple class enrollment (Kartu Rencana Studi / KRS) system where students can enroll in class schedules, which are then validated by the system. The data model is defined in [`queries/tables.sql`](queries/tables.sql).

## Directory structure
```
Root
|--frontend/
|   |-Vue / React        # User interface (student view, admin view)
|--server/
|   |-Express / Flask    # REST API that talks to the database
|--queries/
    |-tables.sql         # PostgreSQL schema (DDL) for all tables
    |-...                # Template / example queries for the database
```

## Architecture

```
|------------|      |------------|      |------------|
| Database   | ---> | Server     | ---> | Frontend   |
|------------|      |------------|      |------------|
| PostgreSQL |      | ExpressJS  |      | React/Vue  |
|------------|      |------------|      |------------|

   queries/
   tables.sql
```

The frontend (React/Vue) sends HTTP requests to the server (Express/Flask). The server runs the SQL queries defined under `queries/` against the PostgreSQL database, and returns results to the frontend.

## Database schema (from `queries/tables.sql`)

The system is built around **six entities**, managed by five core tables plus one `ENROLLMENT` (KRS) table that links students to their chosen classes.

| Table | Role | Key fields |
|-------|------|-----------|
| `MAHASISWA` | Students who enroll in classes | `NIM` (PK), `Nama_Mhs`, `Angkatan` |
| `DOSEN` | Lecturers who teach classes | `ID_Dosen` (PK), `Nama_Dosen` |
| `MATA_KULIAH` | Courses (subjects) available for enrollment | `Kode_Matkul` (PK), `Nama_Matkul`, `SKS`, `Semester` |
| `RUANGAN` | Classrooms where sessions are held | `ID_Ruang` (PK), `Nama_Ruang`, `Kapasitas` |
| `KELAS` | A scheduled class session (course + lecturer + room + time) | `ID_Kelas` (PK), FKs to course/lecturer/room, `Hari`, `Jam_Mulai`, `Jam_Selesai`, `Nama_Kelas` |
| `KRS` | Enrollment records linking a student to a class | `ID_KRS` (PK), `NIM` (FK), `ID_Jadwal` (FK), `Tanggal_Isi`, `Semester_Enrollment`, `Status_Validasi` |

### Relationships

```
MAHASISWA (NIM) ──< KRS >── (ID_Jadwal) KELAS ──> MATA_KULIAH (Kode_Matkul)
                                     ├──> DOSEN (ID_Dosen)
                                     └──> RUANGAN (ID_Ruang)
```

- **KELAS** is the central scheduling table. Each class references exactly one course, one lecturer, one room, and defines a weekly time slot (`Hari`, `Jam_Mulai`, `Jam_Selesai`).
- **KRS** is a many-to-many join between `MAHASISWA` and `KELAS`: one student has many enrollments, and one class has many enrolled students. Each enrollment is unique per `(NIM, ID_Jadwal)`.

### Key constraints & business rules

- **Referential integrity (FKs)**
  - `KELAS` → `MATA_KULIAH`, `DOSEN`, `RUANGAN`: `ON DELETE RESTRICT ON UPDATE CASCADE` — a course, lecturer, or room cannot be deleted while classes reference it.
  - `KRS` → `MAHASISWA`: `ON DELETE CASCADE` — deleting a student removes their enrollments.
  - `KRS` → `KELAS`: `ON DELETE RESTRICT`.
- **Time sanity** (`CHK`): `Jam_Mulai < Jam_Selesai`, enforced on `KELAS`.
- **No double-booking**: `UNIQUE (ID_Ruang, Hari, Jam_Mulai)` prevents a room from being scheduled twice at the same time.
- **No duplicate enrollment**: `UNIQUE (NIM, ID_Jadwal)` prevents a student from enrolling in the same class twice.
- **Data validity checks**: `SKS > 0`, `Semester` between 1 and 14, `Kapasitas > 0`.
- **Enrollment lifecycle**: `Status_Validasi` transitions through `Pending` → `Approved` / `Rejected` / `Canceled`, defaulting to `Pending`.

### Envisioned flow

1. An admin defines courses, lecturers, rooms, and schedules (creating `MATA_KULIAH`, `DOSEN`, `RUANGAN`, `KELAS`).
2. A student enrolls in a scheduled class, creating a `KRS` record with `Status_Validasi = 'Pending'`.
3. The enrollment is validated (approved/rejected), updating the `KRS` status.
