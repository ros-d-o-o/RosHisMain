Drop Table Valuta;


/* --------------------------------------------------   */
/* 			V A L U T A 			*/
/* ---------------------------------------------------- */

Create Table Valuta
 ( Valuta_Id		number( 7 )		not null,
   Oznaka		varchar2( 5 )		not null,
   Naziv		varchar2( 40 )		null,
   EM			number( 3 )		null,
   Tip_placilo_id	number( 3 )		null	) tablespace &tabele;

/*
Alter Table Valuta add
 ( constraint PK00_Valuta
	primary key ( Valuta_Id )			);
*/
create unique index IN00_Valuta on Valuta
 ( Valuta_Id );
create index IN01_Valuta on Valuta (Naziv) tablespace &indeksi;
create index IN02_Valuta on Valuta (Oznaka) tablespace &indeksi;
create index IN03_Valuta on Valuta
 (Tip_placilo_id,valuta_id) tablespace &indeksi;
