Drop Table Ocena_alotma;


/* ------------------------------------------------------------ */
/* 			OCENA_ALOTMA  				*/
/* ------------------------------------------------------------ */

Create Table Ocena_alotma
( Pogodba_id			number( 7 )			not null,
  Obrat_id			number( 7 )			null,
  Tip_prostor_id		number( 7 )			null,
  Datum_od			date				null,
  Datum_do			date				null,
  Partner_id			number( 7 )			null,
  Stevilo			number( 7 )			null	) tablespace &tabele;



create unique index IN00_Ocena_alotma on Ocena_alotma
 ( Pogodba_id,Obrat_id,Tip_prostor_id,Datum_od,Datum_do ) tablespace &indeksi;
