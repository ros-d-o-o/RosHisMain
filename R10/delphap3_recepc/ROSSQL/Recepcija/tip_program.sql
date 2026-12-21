Drop Table Tip_program;


/* ---------------------------------------------------------- */
/* 			T I P _ P R O G R A M	 	      */
/* ---------------------------------------------------------- */

Create Table Tip_program
( Tip_program_Id		number( 4 )			not null,
  Naziv				varchar2( 30 )			not null,
  Storitev_Id_zdr		number( 7 )			null) tablespace &tabele;
/*
Alter Table Tip_program add
 ( constraint PK00_Tip_program
	primary key ( Tip_program_Id )			);
*/
create unique index IN00_Tip_program on Tip_program
 ( Tip_program_Id ) tablespace &indeksi;
create index IN01_Tip_program on Tip_program (Naziv) tablespace &indeksi;
