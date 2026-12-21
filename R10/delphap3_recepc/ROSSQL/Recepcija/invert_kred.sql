Drop Table Invert_kred;


/* ------------------------------------------------ */
/* 			I N V E R T _ K R E D  	    */
/* ------------------------------------------------ */

Create Table Invert_kred
 ( Kljucno_polje			number( 15 )		not null,
   Obrat_Id				number( 7 )		not null,
   Partner_Id				number( 7 )		not null,
   Tip_Prostor_Id			number( 3 )		not null,
   Oznaka				VARCHAR2(5)		not null,
   Datum				date			not null,
   Koliko_s				number( 3 )		null,
   Koliko_o				number( 3 )		null,
   Zakup				number( 3 )		null     	) tablespace &tabele;


/*
Alter Table Invert_kred add
 ( constraint PK00_Invert_kred
	primary key ( Kljucno_polje ) using index);
*/

create unique index IN00_Invert_kred on Invert_kred
 ( Kljucno_polje )
 tablespace &indeksi;
create index IN01_Invert_kred on Invert_kred
 ( Obrat_Id, Partner_id, Tip_Prostor_Id, Oznaka, Datum )
 tablespace &indeksi;
