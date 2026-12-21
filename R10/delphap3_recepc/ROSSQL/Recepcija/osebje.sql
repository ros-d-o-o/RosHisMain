Drop Table Osebje;


/* ---------------------------------------------------- */
/*                        O S E B J E    		*/
/* -------------------------------------------------- */

Create Table Osebje
( Oseba_Id			number( 7 )			not null,
  Naziv				varchar2( 50 )			not null,
  Nas_Ulica			varchar2( 30 )			null,
  Nas_Posta			varchar2( 30 )			null,
  Nas_Kraj			varchar2( 30 )			null,
  Funkcija			number( 4 )			null,
  Str_Mesto_Id			number( 7  )			null,
  Kad_Normativ			varchar2( 5 )			null,
  Reg_St_Zdravnik		number( 7 )			null,
  Sis_Konto			varchar2( 20 )			null,
  Knjig_Sifra			varchar2( 15 )			null,
  Uporabnisko_ime		varchar2( 10 )			null,
  Geslo				varchar2( 10 )			null,
  Prioriteta			number( 3 )			null,
  Privilegiji			varchar2( 40 )			null	) tablespace &tabele;

/*
Alter Table Osebje add
 ( constraint PK00_Osebje
	primary key ( Oseba_Id ) );
*/
create unique index IN00_Osebje on Osebje
 ( Oseba_Id ) tablespace &indeksi;
create index IN01_Osebje on Osebje (Naziv) tablespace &indeksi;
create index IN02_Osebje on Osebje (Kad_normativ) tablespace &indeksi;
create index IN03_Osebje on Osebje (Uporabnisko_ime) tablespace &indeksi;