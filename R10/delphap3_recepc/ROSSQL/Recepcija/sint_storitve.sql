Drop Table Sint_storitve;


/* ----------------------------------------------------------- */
/*                   Sint_storitve			        */ 
/* ----------------------------------------------------------- */

Create Table Sint_storitve
( Obrat_id		number( 7 )			not null,
  Datum			date				not null, 
  Pozicija		number( 7 )			not null, 
  Domaci_tuj		number( 1 )			null, 
  Vrsta_storitve	number( 2 )			null, 
  Storitev_id		number( 7 )			null, 
  Kolicina		number( 7 )			null, 
  Cena			number( 14,2 )			null, 
  Znesek		number( 14,2 )			null,  
  TARIFA_ID 		number(6) 			null, 
  DAVEK_PROC 		NUMBER(14,3) 			null   ) tablespace &tabele;

/*
Alter Table Sint_storitve add
 ( constraint PK00_Sint_storitve
  primary key ( Obrat_id,Datum,Prijava_id ) );
*/

create unique index IN00_Sint_storitve on Sint_storitve
 ( Obrat_id, Datum, Pozicija ) tablespace &indeksi;
create index IN01_Sint_storitve on Sint_storitve
 ( Obrat_id, Datum, Domaci_tuj, Vrsta_storitve, Storitev_id, Cena ) tablespace &indeksi;

