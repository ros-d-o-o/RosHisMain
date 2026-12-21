Drop Table Sint_placila;


/* ----------------------------------------------------------- */
/*                    Sint_placila			        */ 
/* ----------------------------------------------------------- */

Create Table Sint_placila
( Obrat_id		number( 7 )			not null,
  Datum			date				not null, 
  Tip_placilo_id	number( 7 )			not null, 
  Znesek		number( 14,2 )			null, 
  Neto_znesek		number( 14,2 )			null  ) tablespace &tabele;

/*
Alter Table Sint_placila add
 ( constraint PK00_Sint_placila
  primary key ( Obrat_id,Datum,Tip_placilo_id ) );
*/

create unique index IN00_Sint_placila on Sint_placila
 ( Obrat_id, Datum, Tip_placilo_id ) tablespace &indeksi;

