Drop Table Rezerv_storitve;


/* ----------------------------------------------------------- */
/*            S T O R I T V E -  R E Z E R V A C I J A        */ 
/* ----------------------------------------------------------- */

Create Table Rezerv_storitve
( Rezervacija_id		number( 7 )		not null,
  Dolocilo_id			number( 7 )		not null,  
  Vrsta_storitve		number( 2 )		not null,  
  Storitev_id			number( 7 )		not null,
  datum_update			date			null ,
  Pogodba_id			number( 7 )		null,  
  Valuta_id			number( 7 )		null,
  Ag_popust_Id			number( 7 )		null,
  Ag_popust_ods			number( 5,2 )		null ) tablespace &tabele;

/*
Alter Table Rezerv_storitve add
 ( constraint PK00_Rezerv_storitve
	primary key ( Rezervacija_id, Dolocilo_id, Vrsta_storitve,
	              Storitev_id )	);
*/

create unique index IN00_Rezerv_storitve on Rezerv_storitve
 ( Rezervacija_id, Dolocilo_id, Vrsta_storitve, Storitev_id ) tablespace &indeksi;
