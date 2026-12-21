Drop Table Tecajnica;



/* ----------------------------------------------------------   */
/* 			T E C A J N I C A  		        */
/* ------------------------------------------------------------ */

Create Table Tecajnica
 ( Tecajnica_Id		        number( 7 )			not null,
   Tip_Tecajnica		varchar2( 2 )			not null,
   Dat_Velj_Od			date				not null,
   Dat_Velj_Do			date				null,
   Opomba			varchar2( 10 )			null,
   Tecajnicabanke		varchar2( 6 )			null	) tablespace &tabele;

/*
Alter Table Tecajnica add
 ( constraint PK00_Tecajnica
	primary key ( Tecajnica_Id ) );
*/
create unique index IN00_Tecajnica on Tecajnica
 ( Tecajnica_Id ) tablespace &indeksi;
create index IN01_Tecajnica on Tecajnica
 (Dat_velj_od,Tecajnica_id) tablespace &indeksi;
