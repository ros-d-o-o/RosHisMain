Drop Table Rezervacija;


/* ----------------------------------------------------------- */
/*                        R E Z E R V A C I J A                */ 
/* ----------------------------------------------------------- */

Create Table Rezervacija
( Rezervacija_id		number( 7 )			not null,
  Obrat_id			number( 7 )			null,  
  Status			varchar2( 1 )			null,  
  Dat_rezervacija		date				null,  
  Dat_opcija			date				null,  
  Partner_id			number( 7 )			null,  
  Pogodba_id			number( 7 )			null,  
  Naziv_oseba			varchar2( 50 )			null,  
  Nas_ulica			varchar2( 30 )			null,  
  Posta_id			varchar2( 9 )			null,  
  Nas_posta			varchar2( 30 )			null,  
  Spol				varchar2( 1 )			null,  
  Oseba_id			number( 7 )			null,  
  Opomba			varchar2( 150 )			null,  
  Nac_obrac_pro			varchar2( 3 )			null,  
  Zne_provizija1		number( 14,2 )			null,  
  Zne_provizija2		number( 14,2 )			null,
  datum_update			date				null,
  Tel				varchar2( 15 )			null,
  Fax				varchar2( 15 )			null,
  Email				varchar2( 30 )			null,
  ZZZS_ZDRAV 			varchar2(1) 			null,
  STAT_ZDRAV 			varchar2(1) 			null, 
  OPIS_ZDRAV 			varchar2(12) 			null, 
  PARTICIPAC 			varchar2(1) 			null,
  STEVILO_DNI 			varchar2(15) 			null,
  DEL_FAKT_1 			varchar2(1) 			null,
  DEL_FAKT_2 			varchar2(1) 			null, 
  DEL_FAKT_3 			varchar2(1) 			null, 
  KONC_FAKT 			varchar2(1) 			null) tablespace &tabele;


/*
Alter Table Rezervacija add
 ( constraint PK00_Rezervacija
	primary key ( Rezervacija_id )	);
*/
create unique index IN00_Rezervacija on Rezervacija
 ( Rezervacija_id ) tablespace &indeksi;
create index IN01_Rezervacija on Rezervacija 
  (Obrat_id, Rezervacija_id ) tablespace &indeksi;
create index IN02_Rezervacija on Rezervacija 
  (Pogodba_id, Rezervacija_id ) tablespace &indeksi;
