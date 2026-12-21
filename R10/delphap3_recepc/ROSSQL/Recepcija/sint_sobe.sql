Drop Table Sint_sobe;


/* ----------------------------------------------------------- */
/*                    Sint_sobe			        */ 
/* ----------------------------------------------------------- */

Create Table Sint_sobe
( Obrat_id		number( 7 )			not null,
  Kategorija_id		number( 7 )			not null, 
  Datum			date				not null, 
  Tip_prostor_id	number( 7 )			not null, 
  Zasedene_sobe		number( 7 )			null  ) tablespace &tabele;

/*
Alter Table Sint_sobe add
 ( constraint PK00_Sint_sobe
  primary key ( Obrat_id,Kategorija_id,Datum ) );
*/

create unique index IN00_Sint_sobe on Sint_sobe
 ( Obrat_id, Kategorija_id, Datum, Tip_prostor_id) tablespace &indeksi;
