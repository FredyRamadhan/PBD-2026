select * from mata_kuliah;

DO $$ 
BEGIN

    BEGIN
        INSERT INTO mata_kuliah(kode_matkul, nama_matkul, is_smt_genap) 
        VALUES ('MK011', 'game theory', true);
        RAISE NOTICE 'Mata Kuliah baru berhasil ditambahkan';
      EXCEPTION
        WHEN unique_violation THEN
            RAISE NOTICE 'Error : Duplikasi Primary Key.';
        WHEN not_null_violation THEN
            RAISE NOTICE 'Error : Kolom tidak boleh kosong.';
    END;

  	 BEGIN
        INSERT INTO mata_kuliah(kode_matkul, nama_matkul, is_smt_genap) 
        VALUES ('MK011', 'game theory', false);
        RAISE NOTICE 'Mata Muliah baru berhasil ditambahkan';
      EXCEPTION
        WHEN unique_violation THEN
            RAISE NOTICE 'Error : Duplikasi Primary Key.';
        WHEN not_null_violation THEN
            RAISE NOTICE 'Error : Kolom tidak boleh kosong.';
    END;

    BEGIN
        INSERT INTO mata_kuliah(kode_matkul, nama_matkul, is_smt_genap) 
        VALUES ('MK012', null, null);
        RAISE NOTICE 'Mata Muliah baru berhasil ditambahkan';
      EXCEPTION
        WHEN unique_violation THEN
            RAISE NOTICE 'Error : Duplikasi Primary Key.';
        WHEN not_null_violation THEN
            RAISE NOTICE 'Error : Kolom tidak boleh kosong.';
    END;

    BEGIN
        INSERT INTO mata_kuliah(kode_matkul, nama_matkul, is_smt_genap) 
        VALUES ('MK012', 'game programing', false);
        RAISE NOTICE 'Mata Muliah baru berhasil ditambahkan';
      EXCEPTION
        WHEN unique_violation THEN
            RAISE NOTICE 'Error : Duplikasi Primary Key.';
        WHEN not_null_violation THEN
            RAISE NOTICE 'Error : Kolom tidak boleh kosong.';
    END;
END $$;