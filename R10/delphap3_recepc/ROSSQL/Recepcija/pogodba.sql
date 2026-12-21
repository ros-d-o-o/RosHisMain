Drop Table Pogodba;


/* ------------------------------------------------------------ */
/* 			P O G O D B A 				*/
/* ------------------------------------------------------------ */

Create Table Pogodba
( Pogodba_id			number( 7 )			not null,
  Pog_partner_id		number( 7 )			null,
  Nar_partner_id		number( 7 )			null,
  Dat_pogodba			date				null,
  Dat_velj_od			date				null,
  Dat_velj_do			date				null,
  Nac_obrac_pro			varchar2( 3 )			null,
  Zne_provizija1		number( 14,2 )			null,
  Zne_provizija2		number( 14,2 )			null,
  Kon_oseba			varchar2( 30 )			null,
  Status			varchar2( 1 )			null,
  Opombe			varchar2( 240 )			null	) tablespace &tabele;
/*
Alter Table Pogodba add
 ( constraint PK00_Pogodba
	primary key ( Pogodba_id )		);
*/

create unique index IN00_Pogodba on Pogodba
 ( Pogodba_id ) tablespace &indeksi;
