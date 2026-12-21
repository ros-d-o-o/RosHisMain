Drop Table Sint_prijave;


/* ----------------------------------------------------------- */
/*                    Sint_prijave			        */ 
/* ----------------------------------------------------------- */

Create Table Sint_prijave
( Obrat_id		number( 7 )			not null,
  Datum			date				not null, 
  Prijava_id		number( 7 )			not null, 
  Prostor_id		number( 7 )			null, 
  Prijavljen		varchar2( 1 )			null, 
  Koristi		number( 14,2 )			null, 
  Placa			number( 14,2 )			null, 
  Popust		number( 14,2 )			null, 
  Dolg			number( 14,2 )			null  ) tablespace &tabele;

/*
Alter Table Sint_prijave add
 ( constraint PK00_Sint_prijave
  primary key ( Obrat_id,Datum,Prijava_id ) );
*/

create unique index IN00_Sint_prijave on Sint_prijave
 ( Obrat_id, Datum, Prijava_id ) tablespace &indeksi;
create index IN01_Sint_prijave on Sint_prijave
 ( Obrat_id, Datum, Prostor_id, Prijava_id ) tablespace &indeksi;

