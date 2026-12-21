Drop Table Posta;


/* --------------------------------------------------   */
/* 			P O Š T A 			*/
/* --------------------------------------------------- */

Create Table Posta
 ( Posta_Id		varchar2( 9 )		not null,
   Nazivposta		varchar2( 40 )		null,
   Drzava_id		number( 7 )		null	) tablespace &tabele;

/*
Alter Table Posta add
 ( constraint PK00_Posta
	primary key ( Posta_Id )			);
*/
create unique index IN00_Posta on Posta
 ( Posta_Id ) tablespace &indeksi;
create index IN01_Posta on Posta (Nazivposta) tablespace &indeksi;
