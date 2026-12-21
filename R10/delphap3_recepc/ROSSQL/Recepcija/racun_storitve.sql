Drop Table Racun_storitve;


/* ----------------------------------------------------------- */
/*                     R A C U N - storitve 			        */ 
/* ----------------------------------------------------------- */

Create Table Racun_storitve
( Racun_id		number( 7 )			not null,
  Racun_zap		number( 7 )			not null, 
  Pozicija		number( 7 )			not null, 
  vrsta_storitve	number( 2 )			null, 
  storitev_id		number( 7 )			null, 
  Cena_sit		number( 14,2 )			null, 
  cena_vlt		number( 14,2 )			null, 
  kolicina		number( 7 )			null, 
  valuta_id		number( 7 )			null, 
  cena_takse		number( 14,2 )			null, 
  obrat_id		number( 7 )			null, 
  status		number( 2 )			null, 
  Tip_placilo_id	number( 7 )			null,
  TARIFA_ID             number(6) 			null, 
  DAVEK_PROC 		NUMBER(14,3) 			null, 
  VREDNOST_POPUSTA 	number(14,2) 			null,
  CENIK_AI		number( 7 )			null   ) tablespace &tabele;

/*
Alter Table Racun_storitve add
 ( constraint PK00_Racun_storitve
	primary key ( Racun_id, Racun_zap, Pozicija )	);
*/

create unique index IN00_Racun_storitve on Racun_storitve
 ( Racun_id, Racun_zap, Pozicija );

create index IN01_Racun_storitve on Racun_storitve
  (Racun_id,vrsta_storitve,storitev_id,cena_sit) tablespace &indeksi;
create index IN02_Racun_storitve on Racun_storitve
  (Racun_id,racun_zap,vrsta_storitve,storitev_id,cena_sit) tablespace &indeksi;
