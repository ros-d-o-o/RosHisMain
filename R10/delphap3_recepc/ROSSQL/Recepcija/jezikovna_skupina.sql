Drop Table Jezikovna_skupina;


/* ----------------------------------------------------------- */
/* 		J E Z I K O V N A -SKUPINA			*/
/* ----------------------------------------------------------- */

Create Table Jezikovna_skupina
( Jezikovna_skupina		number( 7 )		not null,
  Naziv				varchar2( 30 )		not null ) tablespace &tabele;
/*
Alter Table Jezikovna_skupina add
 ( constraint PK00_Jezikovna_skupina
	primary key ( Jezikovna_skupina )	);
*/
create unique index IN00_Jezikovna_skupina on Jezikovna_skupina
 ( Jezikovna_skupina ) tablespace &indeksi;
create index IN01_Jezikovna_skupina on Jezikovna_skupina
 (Naziv) tablespace &indeksi;
