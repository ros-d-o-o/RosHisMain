Drop Table Cenik_vr;


/* ---------------------------------------------------------- */
/*	    		C E N I K _ V R                       */
/* ---------------------------------------------------------- */

Create Table Cenik_vr
 ( Ses_cenik_ai			number( 7 )			not null,
   Valuta_id			number( 7 )			    null,
   Cena				number( 14,2 )			null	) tablespace &tabele;

/*
Alter Table Cenik_vr add
 ( constraint PK00_Cenik_vr 
	primary key ( Ses_cenik_ai, Valuta_id )		);
*/

create unique index IN00_Cenik_vr on Cenik_vr 
  ( Ses_cenik_ai, Valuta_id ) tablespace &indeksi;
