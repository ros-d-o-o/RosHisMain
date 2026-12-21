Drop Table Zakup;


/* ------------------------------------------------------------ */
/* 			Z A K U P  				*/
/* ------------------------------------------------------------ */

Create Table Zakup
( Pogodba_id			number( 7 )			not null,
  Obrat_id			number( 7 )			null,
  Tip_prostor_id		number( 7 )			null,
  Datum_od			date				null,
  Datum_do			date				null,
  Partner_id			number( 7 )			null,
  Stevilo			number( 7 )			null,
  Opcija			number( 7 )			null,
  PROSTOR_ID 			number(7) 			null) tablespace &tabele;



create unique index IN00_Zakup on Zakup
 ( Pogodba_id,Obrat_id,Tip_prostor_id,PROSTOR_ID,Datum_od,Datum_do ) tablespace &indeksi;
