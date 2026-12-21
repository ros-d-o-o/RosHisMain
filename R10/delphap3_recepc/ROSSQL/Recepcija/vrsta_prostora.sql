Drop Table Vrsta_prostora;


/* ------------------------------------------------------ */
/* 			VRSTA_PROSTORA			  */
/* ------------------------------------------------------ */

Create Table Vrsta_prostora
 ( Vrsta_prostora		number( 2 )		not null,
   Naziv			varchar2( 30 )		null	) tablespace &tabele;
/*
Alter Table Vrsta_prostora add
 ( constraint PK00_Vrsta_prostora
	primary key ( Vrsta_prostora ) 	);
*/
create unique index IN00_Vrsta_prostora on Vrsta_prostora
 ( Vrsta_prostora ) tablespace &indeksi;
create index IN01_Vrsta_prostora on Vrsta_prostora
 (Naziv) tablespace &indeksi;
