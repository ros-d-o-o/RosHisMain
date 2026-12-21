Drop Table Racuni;


/* ----------------------------------------------------------- */
/*                     R A C U N I 			        */ 
/* ----------------------------------------------------------- */

Create Table Racuni
( Racun_id		number( 7 )			not null,
  Racun_zap		number( 7 )			not null, 
  Hotel_prost		number( 7 )			null, 
  Status		number( 7 )			null, 
  Prijava_id		number( 7 )			null, 
  Gost_id		number( 7 )			null, 
  Obrat_id		number( 7 )			null, 
  Oseba_id		number( 7 )			null, 
  Datum_od		date				null, 
  Datum_do		date				null, 
  Datum_racuna		date				null, 
  Popust_id_1		number( 7 )			null, 
  Proc_popust_1		number( 5,2 )			null, 
  Vr_proc_popust_1	number( 14,2 )			null, 
  Znesek_popust_1	number( 14,2 )			null, 
  Popust_id_2		number( 7 )			null, 
  Proc_popust_2		number( 5,2 )			null, 
  Vr_proc_popust_2	number( 14,2 )			null, 
  Znesek_popust_2	number( 14,2 )			null, 
  Popust_id_3		number( 7 )			null, 
  Proc_popust_3		number( 5,2 )			null, 
  Vr_proc_popust_3	number( 14,2 )			null, 
  Znesek_popust_3	number( 14,2 )			null, 
  Popust_id_4		number( 7 )			null, 
  Proc_popust_4		number( 5,2 )			null, 
  Vr_proc_popust_4	number( 14,2 )			null, 
  Znesek_popust_4	number( 14,2 )			null, 
  Vred_dajatev		number( 14,2 )			null, 
  Stari_dolg		number( 14,2 )			null, 
  Dolg_racuna		number( 14,2 )			null, 
  Znesek_racuna		number( 14,2 )			null,
  Tip_placilo_id	number( 1 )			null,
  Partner_id		number( 7 )			null   ) tablespace &tabele;

/*
Alter Table Racuni add
 ( constraint PK00_Racuni
	primary key ( Racun_id, Racun_zap )	);
*/
create unique index IN00_Racuni on Racuni
 ( Racun_id, Racun_zap ) tablespace &indeksi;
create index IN01_Racuni on Racuni
  (Obrat_id,datum_racuna) tablespace &indeksi;
create index IN02_Racuni on Racuni
  (Hotel_prost,prijava_id,status,racun_id,racun_zap) tablespace &indeksi;
create index IN03_Racuni on Racuni
  (Obrat_id,racun_id,racun_zap) tablespace &indeksi;
create index IN04_Racuni on Racuni
  (Prijava_id,racun_id,racun_zap) tablespace &indeksi;
create index IN05_Racuni on Racuni
  (Obrat_id,status,racun_id,racun_zap) tablespace &indeksi;

