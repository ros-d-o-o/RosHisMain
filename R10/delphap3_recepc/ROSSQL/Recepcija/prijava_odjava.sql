Drop Table Prijava_Odjava;


/* --------------------------------------------------   *
/* 		Prijava - odjava			*/
/* --------------------------------------------------- */

Create Table Prijava_Odjava
 ( PRIJAVA_ID		number( 7 )		not null,
   PRIJAVA_ID_ODJ	number( 7 )		not null,
   STATUS		number( 7 )		null  ) tablespace rcp0_data


create unique index IN00_Prijava_Odjava on Prijava_Odjava
 ( Prijava_id,Prijava_id_odj ) tablespace rcp0_indx
