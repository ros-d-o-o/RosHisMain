Drop Table Drzava;


/* --------------------------------------------------   */
/* 			D R Z A V A			*/
/* ---------------------------------------------------- */
Create Table Drzava
 ( Drzava_Id		number( 7 )		not null,
   Oznaka		varchar2( 5 )		not null,
   Naziv		varchar2( 40 )		null,
   Privzet_jezik_sk	number( 7 )		not null,
   Valuta_id		number( 7 )		not null,
   Drzava_Id_SURS	number( 7 )		null,
   Naziv_SURS		varchar2( 40 )		null	) tablespace &tabele;

/*
Alter Table Drzava add
 ( constraint PK00_Drzava
	primary key ( Drzava_Id )			);
*/

create unique index IN00_Drzava on Drzava ( Drzava_id ) tablespace &indeksi;
create index IN01_Drzava on Drzava (Naziv) tablespace &indeksi;
create index IN02_Drzava on Drzava (Drzava_id,Naziv) tablespace &indeksi;
