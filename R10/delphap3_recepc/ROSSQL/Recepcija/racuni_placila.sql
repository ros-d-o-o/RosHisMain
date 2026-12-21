Drop Table Racuni_placila;


/* ----------------------------------------------------------- */
/*                     R A C U N I -placila		       */ 
/* ----------------------------------------------------------- */

Create Table Racuni_placila
( Racun_id		number( 7 )			not null,
  Racun_zap		number( 7 )			not null, 
  Pozicija		number( 7 )			not null, 
  Tip_placilo_id	number( 7 )			null, 
  Partner_id		number( 7 )			null, 
  Stevilka		varchar2( 30 )			null, 
  znesek		number( 14,2 )			null, 
  neto_znesek		number( 14,2 )			null, 
  provizija		number( 14,2 )			null, 
  Status		number( 7 )			null, 
  Datum_plac		date				null, 
  Obrat_id		number( 7 )			null, 
  Oseba_id		number( 7 )			null,
  Rezervacija_id	number( 7 )			null, 
  Devizni_znesek	number( 14,2 )			null, 
  valuta_id		number( 7 )			null,
  datum_update		date			null ) tablespace &tabele;

/*
Alter Table Racuni_placila add
 ( constraint PK00_Racuni_placila
	primary key ( Racun_id, Racun_zap, Pozicija )	);
*/
create unique index IN00_Racuni_placila on Racuni_placila
 ( Racun_id, Racun_zap, Pozicija ) tablespace &indeksi;
create index IN01_Racuni_placila on Racuni_placila
  (racun_id,tip_placilo_id,partner_id) tablespace &indeksi;
create index IN02_Racuni_placila on Racuni_placila
  (obrat_id,datum_plac,tip_placilo_id,partner_id) tablespace &indeksi;
create index IN03_Racuni_placila on Racuni_placila
  (racun_id,racun_zap,tip_placilo_id,partner_id) tablespace &indeksi;
create index IN04_Racuni_placila on Racuni_placila
  (obrat_id,tip_placilo_id,datum_plac) tablespace &indeksi;
create index IN05_Racuni_placila on Racuni_placila
  (rezervacija_id) tablespace &indeksi;
create index IN06_Racuni_placila on Racuni_placila
  (obrat_id, oseba_id, tip_placilo_id, datum_plac) tablespace &indeksi;
