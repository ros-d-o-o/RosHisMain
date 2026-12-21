Drop Table Vrsta_Storitve;


/* ---------------------------------------------------------- */
/*                        V R S T A  _ S T O R I T V E        */ 
/* ---------------------------------------------------------- */

Create Table Vrsta_Storitve
( Vrsta_Storitve		number( 2 )		not null,
  Naziv				varchar2( 30 )		not null  ) tablespace &tabele;
/*
Alter Table Vrsta_Storitve add
 ( constraint PK00_Vrsta_Storitve
	primary key ( Vrsta_Storitve )	);
*/
create unique index IN00_Vrsta_Storitve on Vrsta_Storitve
 ( Vrsta_Storitve ) tablespace &indeksi;
create index IN01_Vrsta_storitve on Vrsta_storitve
 (Naziv) tablespace &indeksi;
