Drop Table Prijava;


/* ---------------------------------------------------- */
/*                        P R I J A V A			*/
/* ---------------------------------------------------- */


Create Table Prijava
 ( Obrat_Id			number( 7 )			not null,
   Prijava_Id			number( 7 )			not null,
   Gost_Id			number( 7 )			not null,
   Skupina_Id			number( 7 )			null,
   Tip_gost_id			number( 7 )			not null,
   Rezervacija_id		number( 7 )			null,
   Postavka_id			number( 7 )			null,
   Dat_pri			date				not null,
   Dat_odh			date				null,
   Tip_obrok_p			varchar2( 1 )			null,
   Tip_obrok_o			varchar2( 1 )			null,
   Ali_zaseda_lez		varchar2( 1 )			null,
   Oseba_Id			number( 7 )			null,
   Prijavljen			varchar2( 1 )			null,
   Fiksna_cena			varchar2( 1 )			null,
   Tip_program_id		number( 7 )			null,
   Opomba			varchar2( 60 )			null ) tablespace &tabele;

/*
Alter Table Prijava add
 ( constraint PK00_Prijava
	primary key ( Obrat_id, Prijava_id ) using index);
*/

create unique index IN00_Prijava on Prijava
 ( Obrat_id, Prijava_id ) tablespace &indeksi;
create index IN01_Prijava on Prijava 
  (Obrat_id, Dat_odh) tablespace &indeksi;
create index IN02_Prijava on Prijava 
  (Obrat_id, Dat_pri) tablespace &indeksi;
create index IN03_Prijava on Prijava 
  (Prijavljen, Gost_id) tablespace &indeksi;
create index IN04_Prijava on Prijava 
  (Obrat_id, Prijavljen) tablespace &indeksi;
create index IN05_Prijava on Prijava 
  (Obrat_id, Skupina_id, Rezervacija_id) tablespace &indeksi;
