Drop Table Tip_Gost;


/* ---------------------------------------------------------- */
/* 			T I P _ G O S T		 	      */
/* ---------------------------------------------------------- */

Create Table Tip_Gost
( Tip_Gost_Id			number( 4 )			not null,
  Naziv				varchar2( 30 )			not null,
  Nac_Obr_Storitev		number( 1 )			null,
  Vrsta_Cenik			number( 1 )			null,
  Preoblacenje			number( 2 )			null,
  MaxPop_H			number( 5,2 )			null,
  MaxPop_D			number( 5,2 )			null,
  MaxPop_Z			number( 5,2 )			null	) tablespace &tabele;
/*
Alter Table Tip_Gost add
 ( constraint PK00_Tip_Gost
	primary key ( Tip_Gost_Id )			);
*/
create unique index IN00_Tip_Gost on Tip_Gost
 ( Tip_Gost_Id ) tablespace &indeksi;
create index IN01_Tip_gost on Tip_gost (Naziv) tablespace &indeksi;
