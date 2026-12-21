Drop Table Prijava_TipGost;


/* --------------------------------------------------   *
/* 		Prijava - tip gosta 			*/
/* --------------------------------------------------- */

Create Table Prijava_TipGost
 ( Prijava_id		number( 7 )		not null,
   Tip_Gost_Id		number( 4 )		not null  ) tablespace &tabele;


create unique index IN00_Prijava_TipGost on Prijava_TipGost
 ( Prijava_id,Tip_Gost_Id ) tablespace &indeksi;
