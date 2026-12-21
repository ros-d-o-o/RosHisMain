Drop Table Storitev_nazivi;


/* ----------------------------------------------------------- */
/*                     S T O R I T E V - NAZIVI		       */ 
/* ----------------------------------------------------------- */

Create Table Storitev_nazivi
( Jezikovna_skupina		number( 7 )			not null,
  Vrsta_Storitve		number( 2 )			not null,
  Storitev_id			number( 7 )			not null,
  Naziv				varchar2( 30 )			not null  ) tablespace &tabele;

/*
Alter Table Storitev_nazivi add
 ( constraint PK00_Storitev_nazivi
	primary key ( Jezikovna_skupina, Vrsta_Storitve, Storitev_id )	);
*/
create unique index IN00_Storitev_nazivi on Storitev_nazivi
 ( Jezikovna_skupina, Vrsta_Storitve, Storitev_id ) tablespace &indeksi;
create index IN01_Storitev_nazivi on Storitev_nazivi
  (Jezikovna_skupina,Naziv) tablespace &indeksi;
create index IN02_Storitev_nazivi on Storitev_nazivi
  (Jezikovna_skupina,Storitev_id) tablespace &indeksi;
