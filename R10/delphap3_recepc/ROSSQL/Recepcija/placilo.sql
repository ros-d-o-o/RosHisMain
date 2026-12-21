Drop Table Placilo;


/* --------------------------------------------------   */
/* 			 P L A C I L O		        */
/* ----------------------------------------------------- */

Create Table Placilo
 ( Tip_Placilo_Id		number( 3 )		not null,
   Tip_Placilo			varchar2( 20 )		not null,
   Knj_sifra			varchar2( 15 )		not null,
   Metoda			number( 1 )		not null,
   Tip_partner			number( 3 )		null,
   ZAVEZANEC 			number(1) 		null   ) tablespace &tabele;

/*
Alter Table Placilo add
 ( constraint PK00_Placilo
	primary key ( Tip_Placilo_Id ) 				);
*/
create unique index IN00_Placilo on Placilo
 ( Tip_Placilo_Id ) tablespace &indeksi;
