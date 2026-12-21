Drop Table Prijava_obroki;


/* --------------------------------------------------   *
/* 		Prijava obrokov 			*/
/* --------------------------------------------------- */

Create Table Prijava_obroki
 ( Obrat_Id		number( 7 )		not null,
   Datum		date			not null,
   Prijava_id		number( 7 )		not null,
   Prostor_id		number( 7 )		null,
   kolicina_z		number( 2 )		null,
   kolicina_k		number( 2 )		null,
   kolicina_v		number( 2 )		null,
   storitev_id_z	number( 7 )		null,
   storitev_id_k	number( 7 )		null,
   storitev_id_v	number( 7 )		null	) tablespace &tabele;

/*
Alter Table Prijava_obroki add
 ( constraint PK00_Prijava_obroki
	primary key ( Obrat_Id, Datum, Prijava_id )	);
*/
create unique index IN00_Prijava_obroki on Prijava_obroki
 ( Obrat_Id, Datum, Prijava_id ) tablespace &indeksi;
create index IN01_Prijava_obroki on Prijava_obroki
 ( Obrat_Id, Datum, Prostor_id ) tablespace &indeksi;
