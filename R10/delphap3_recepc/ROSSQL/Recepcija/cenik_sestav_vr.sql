Drop Table Cenik_sestav_vr;


/* ------------------------------------------------------------ */
/*	       		C E N I K _ S E S T A V _ V R           */
/* ------------------------------------------------------------ */

Create Table Cenik_sestav_vr
 ( Ses_cenik_ai			number( 7 )			not null,
   Valuta_id			number( 7 )			null,
   Cena				number( 14,2 )			null,
   Cenik_ai			number( 7 )			not null	) tablespace &tabele;

/*
Alter Table Cenik_sestav_vr add
 ( constraint PK00_Cenik_sestav_vr 
	primary key ( Ses_cenik_ai, Valuta_id )		);
*/

create unique index IN00_Cenik_sestav_vr on Cenik_sestav_vr 
  ( Ses_cenik_ai, Valuta_id ) tablespace &indeksi;
create index IN01_Cenik_sestav_vr on Cenik_sestav_vr 
 (Cenik_ai,valuta_id) tablespace &indeksi;
