Drop Table Str_mesto;


/* ----------------------------------------------------------- */
/*                        Str_mesto		                */ 
/* ----------------------------------------------------------- */

Create Table Str_mesto
( Str_mesto_id			number				not null,
  Oce_str_mesto_id		number				null,  
  Tip_str_mesto			number( 7 )			null,  
  Naziv				varchar2( 30 )			null,  
  Pod_Naziv			varchar2( 30 )			null,  
  Nas_ulica			varchar2( 30 )			null,  
  Nas_posta			varchar2( 9 )			null,  
  Nas_kraj			varchar2( 30 )			null,  
  Tel				varchar2( 15 )			null,  
  Fax				varchar2( 15 )			null,  
  Kon_oseba			varchar2( 30 )			null,  
  Direktor			varchar2( 30 )			null,  
  Ziro				varchar2( 30 )			null,  
  Sklic				varchar2( 30 )			null,  
  Knjig_sifra			varchar2( 15 )			null,  
  Bpizd_id			number( 7 )			null,  
  Opomba			varchar2( 30 )			null  ) tablespace &tabele;

/*
Alter Table Str_mesto add
 ( constraint PK00_Str_mesto
	primary key ( Str_mesto_id )	);
*/
create unique index IN00_Str_mesto on Str_mesto
 ( Str_mesto_id ) tablespace &indeksi;
create index IN01_Str_mesto on Str_mesto
 ( Naziv ) tablespace &indeksi;
