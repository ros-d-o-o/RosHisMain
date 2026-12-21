Drop Table Prostor;


/* ------------------------------------------------------ */
/* 			 P R O S T O R			  */
/* ------------------------------------------------------ */

Create Table Prostor
 ( Obrat_Id			number( 7 )		not null,
   Vrsta_Prostora		number( 2 )		not null,
   Prostor_Id			number( 7 )		not null,
   Tip_Prostor_Id		number( 4 )		not null,
   Status_Prostor		number( 2 )		null,
   Nadstropje			number( 3 )		null,
   Opis_Lege			varchar2( 30 )		null,
   Oprema			varchar2( 30 )		null,
   Bivanje			number( 7 )		null,
   Tel				number( 7 )		null,
   Kapaciteta			number( 3 )		null	) tablespace &tabele;

/*
Alter Table Prostor add
 ( constraint PK00_Prostor
	primary key ( Obrat_Id, Vrsta_Prostora, Prostor_Id ) using index 
*/
create unique index IN00_Prostor on Prostor
 ( Obrat_Id, Vrsta_Prostora, Prostor_Id ) tablespace &indeksi;
create index IN01_prostor on prostor
  (Obrat_id,vrsta_prostora,status_prostor,prostor_id) tablespace &indeksi;
create index IN02_prostor on prostor
  (Obrat_id,vrsta_prostora,tip_prostor_id,prostor_id) tablespace &indeksi;
