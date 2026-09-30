-- String Functions
select concat('Kelas ', mk.nama_matkul, ' kelas ', kls.nama_kelas, ' dilaksanakan setiap hari ', kls.hari, ' pukul ', kls.jam_mulai, ' hingga ', kls.jam_selesai) as "Informasi"
from kelas as kls join mata_kuliah as mk on kls.kode_matkul = mk.kode_matkul;

-- Date Functions
select concat('Waktu hingga yudisium tersisa',
age(
	current_date, 
	date  '2027-01-15'
), 
'lagi') as "Info info";

-- System functions
select mk.nama_matkul as "Matkul", kls.jam_mulai as "Jam", 
case
	when kls.jam_mulai > '13:00:00'::time then 'Nguwantuk'
	else 'Masih seger'
end as "Kondisi badan"
from kelas as kls join mata_kuliah as mk on mk.kode_matkul = kls.kode_matkul;

-- Bebas
select 
concat(mk.nama_matkul, '-', kls.nama_kelas) as "Nama Kelas", 
sks as "SKS",
case
	when mk.is_smt_genap = true then 'Genap'
	else 'Ganjil'
end as "Semester" 
	from kelas as kls
	join mata_kuliah as mk
	on mk.kode_matkul = kls.kode_matkul;