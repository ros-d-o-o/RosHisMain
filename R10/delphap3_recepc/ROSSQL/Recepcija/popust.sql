Drop Table Popust;


/* ----------------------------------------------------- */
/*                           P O P U S T	         */
/* ----------------------------------------------------  */

Create Table Popust
 ( Popust_Id			number( 7 )			not null,
   Naziv			varchar2( 30 )			not null,
   Odstotek			number( 5,2 )			null,
   Znesek			number( 14,2 )			null,
   Status 			number( 2 ) 			null	) tablespace &tabele;
/*
Alter Table Popust add
 ( constraint PK00_Popust
	primary key ( Popust_Id ) using index			);
*/
create unique index IN00_Popust on Popust
 ( Popust_Id ) tablespace &indeksi;
create index IN01_Popust on Popust
 ( Naziv ) tablespace &indeksi;
