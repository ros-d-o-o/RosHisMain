Drop Table Cenik_sest;


/* ----------------------------------------------------------- */
/*			C E N I K _ S E S T                    */
/* ----------------------------------------------------------- */

Create Table Cenik_sest
 ( Cenik_ai			number( 7 )			not null,
   Vrsta_storitve		number( 2 )			not null,
   Storitev_id			number( 7 )			not null,
   Kolicina			number( 7,2 )			null,
   Izpis_dane			number( 1 )			null,
   Ses_Cenik_ai			number( 7 )			not null,
   DOVOLJEN_POPUST 		number(1) 			null	) tablespace &tabele;

/*
Alter Table Cenik_sest add
 ( constraint PK00_Cenik_sest 
	primary key (Cenik_ai, Vrsta_storitve, Storitev_Id )	);
*/

create unique index IN00_Cenik_sest on Cenik_sest 
  (Cenik_ai, Vrsta_storitve, Storitev_Id ) tablespace &indeksi;
