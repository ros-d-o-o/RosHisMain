Drop Table Kategorija;


/* ------------------------------------------------------ */
/* 			K A T E G O R I J A		  */
/* ------------------------------------------------------ */

Create Table Kategorija
 ( Kategorija_id		number( 3 )		not null,
   Naziv			varchar2( 30 )		null,
   Stroskovno_mesto		number( 7 )		null	) tablespace &tabele;
/*
Alter Table Kategorija add
 ( constraint PK00_Kategorija
	primary key ( Kategorija_Id ) 	);
*/
create unique index IN00_Kategorija on Kategorija
 ( Kategorija_id ) tablespace &indeksi;

