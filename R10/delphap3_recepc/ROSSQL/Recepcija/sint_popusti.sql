Drop Table Sint_popusti;


/* ----------------------------------------------------------- */
/*                    Sint_popusti		        */ 
/* ----------------------------------------------------------- */

Create Table Sint_popusti
( Obrat_id		number( 7 )			not null,
  Datum			date				not null, 
  Popust_id		number( 7 )			not null, 
  Stevilo_nocitev	number( 7 )			null, 
  Znesek		number( 14,2 )			null  ) tablespace &tabele;

/*
Alter Table Sint_popusti add
 ( constraint PK00_Sint_popusti
  primary key ( Obrat_id,Datum,Popust_id ) );
*/

create unique index IN00_Sint_popusti on Sint_popusti
 ( Obrat_id, Datum, Popust_id ) tablespace &indeksi;
