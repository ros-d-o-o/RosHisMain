Drop Table Inverti;


/* ------------------------------------------------ */
/* 			I N V E R T I 		  */
/* ------------------------------------------------ */

Create Table Inverti
 ( Kljucno_polje			number( 15 )		not null,
   Obrat_Id				number( 7 )		not null,
   Tip_Prostor_Id			number( 3 )		not null,
   Prostor_Id				number( 7 )		not null,
   Datum				date			not null,
   Kapaciteta				number( 3 )		null,
   Zasedeno				number( 3 )		null,
   Kapaciteta_l				number( 3 )		null,
   Zasedeno_m				number( 3 )		null,
   Zasedeno_z				number( 3 )		null,
   Rezervirano				number( 3 )		null,
   Rezervirano_m			number( 3 )		null,
   Rezervirano_z			number( 3 )		null,
   Potrjeno				number( 3 )		null,
   Potrjeno_m			        number( 3 )		null,
   Potrjeno_z			        number( 3 )		null     	) tablespace &tabele;

/*
Alter Table Inverti add
 ( constraint PK00_Inverti
	primary key ( Kljucno_polje ) using index);
*/

create unique index IN00_Inverti on Inverti
 ( Kljucno_polje )
 tablespace &indeksi;
create index IN01_Inverti on Inverti
 ( Obrat_Id, Tip_Prostor_Id,Prostor_Id, Datum )
 tablespace &indeksi;
create index IN02_Inverti on Inverti
 ( Obrat_Id, Datum, Tip_Prostor_Id,Prostor_Id )
 tablespace &indeksi;
