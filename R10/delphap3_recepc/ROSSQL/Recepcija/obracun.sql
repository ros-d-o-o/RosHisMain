Drop Table Obracun;


/* ----------------------------------------------------------- */
/*                     O B R A C U N			        */ 
/* ----------------------------------------------------------- */

Create Table Obracun
( Obrat_id		number( 7 )			not null,
  Datum_ura_do		date				not null, 
  Datum_ura_od		date				null, 
  Datum			date				null, 
  zacetni_saldo		number( 14,2 )			null, 
  koncni_saldo		number( 14,2 )			null, 
  Oseba_id		number( 7 )			null  ) tablespace &tabele;

Alter Table Obracun add
 ( constraint PK00_Obracun
	primary key ( Obrat_id, Datum_ura_do )	);

create index IN01_Obracun on Obracun
 (obrat_id,datum) tablespace &indeksi;
