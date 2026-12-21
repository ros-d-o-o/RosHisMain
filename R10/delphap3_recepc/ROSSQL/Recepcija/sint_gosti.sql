Drop Table Sint_gosti;


/* ----------------------------------------------------------- */
/*                    Sint_gosti 			        */ 
/* ----------------------------------------------------------- */

Create Table Sint_gosti
( Obrat_id		number( 7 )			not null,
  Kategorija_id		number( 7 )			null, 
  Datum			date				null, 
  Drzava_id		number( 7 )			null, 
  Tip_gost_id		number( 7 )			null, 
  Program_id		number( 7 )			null, 
  Tip_prostor_id	number( 7 )			null, 
  Bivanje_id		number( 7 )			null, 
  Stev_prijav		number( 7 )			null, 
  Stev_nocitev		number( 7 )			null,
  PROMET_H 		number(14,2) 			null, 
  PROMET_D 		number(14,2) 			null, 
  PROMET_Z 		number(14,2) 			null, 
  PROMET_T 		number(14,2) 			null ) tablespace &tabele;

/*
Alter Table Sint_gosti add
 ( constraint PK00_Sint_gosti
  primary key ( Obrat_id,Kategorija_id,Datum,Drzava_id,Tip_gost_id ) );
*/

create unique index IN00_Sint_gosti on Sint_gosti
 (Obrat_id, Kategorija_id, Datum, Drzava_id, Tip_gost_id, Program_id, Tip_prostor_id, Bivanje_id) tablespace &indeksi;
create index IN01_Sint_gosti on Sint_gosti
 ( Obrat_id, Datum, Drzava_id ) tablespace &indeksi;
create index IN02_Sint_gosti on Sint_gosti
 ( Obrat_id, Drzava_id, datum ) tablespace &indeksi;
create index IN03_Sint_gosti on Sint_gosti
 ( Obrat_id, Kategorija_id, Drzava_id, datum ) tablespace &indeksi;

