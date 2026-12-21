Drop Table Rezerv_dolocila;


/* ----------------------------------------------------------- */
/*              D O L O È I L A -  R E Z E R V A C I J A        */ 
/* ----------------------------------------------------------- */

Create Table Rezerv_dolocila
( Rezervacija_id		number( 7 )			not null,
  Dolocilo_id			number( 7 )			not null,  
  Obrat_id			number( 7 )			null,  
  Datum_zac			date				null,  
  Datum_kon			date				null,  
  Partner_id			number( 7 )			null,  
  Pogodba_id			number( 7 )			null,  
  Gost_id			number( 7 )			null,  
  Naziv_oseba			varchar2( 50 )			null,  
  Ali_zaseda_lez		varchar2( 1 )			null,  
  Vrsta_prostora		number( 2 )			null,  
  Tip_prostora			number( 4 )			null,  
  Koliko_sob			number( 4 )			null,  
  Koliko_oseb			number( 4 )			null,  
  Koristi_oseb			number( 4 )			null,  
  Tip_obrok_p			varchar2( 1 )			null,  
  Tip_obrok_o			varchar2( 1 )			null,  
  Tip_gost_id			number( 4 )			null,  
  Popust_id			number( 7 )			null,  
  Popust_proc			number( 5,2 )			null,  
  Popust_znes			number( 14,2 )			null,  
  Pop_valuta_id			number( 7 )			null,  
  Akontacija			number( 14,2 )			null,  
  Akont_valuta_id		number( 7 )			null,  
  Datum_akont			date				null,  
  Tip_placilo_id		number( 7 )			null,  
  Oseba_id			number( 7 )			null,  
  Opomba			varchar2( 150 )			null,
  Status			varchar2(1)			null,
  Spol			 	varchar2(1)			null,
  datum_update			date				null,
  Tip_program_id		number( 4 )			null   ) tablespace &tabele;

/*
Alter Table Rezerv_dolocila add
 ( constraint PK00_Rezerv_dolocila
	primary key ( Rezervacija_id, Dolocilo_id )	);
*/

create unique index IN00_Rezerv_dolocila on Rezerv_dolocila
 ( Rezervacija_id, Dolocilo_id ) tablespace &indeksi;
create index IN01_Rezerv_dolocila on Rezerv_dolocila
 ( Obrat_id, Datum_zac, Naziv_oseba ) tablespace &indeksi;
create index IN02_Rezerv_dolocila on Rezerv_dolocila
 ( Obrat_id, Naziv_oseba ) tablespace &indeksi;
create index IN03_Rezerv_dolocila on Rezerv_dolocila
 ( obrat_id, Rezervacija_id, Dolocilo_id ) tablespace &indeksi;
