Drop Table Autoinc_rac;


/* --------------------------------------------------   */
/* 			A U T O I N C 			*/
/* ---------------------------------------------------- */
Create Table Autoinc_rac
 ( Zaporedna_stevilka	number( 7 )		not null,
   cenik_ai		number( 7 )		not null,
   gost_id		number( 7 )		not null,
   prijava_id		number( 7 )		not null,
   racun_id		number( 7 )		not null,
   ses_cenik_ai		number( 7 )		not null,
   menjlist_id		number( 7 )		not null,
   blagdnevnik_id	number( 7 )		not null,
   tecajnica_id		number( 7 )		not null,
   oseba_id		number( 7 )		not null,
   partner_id		number( 7 )		not null,
   temeljnica_id	number( 7 )		not null,
   obravnava_id		number( 7 )		not null,
   rezervacija_id 	number(7)		null,
   dolocilo_id		number(7)		null,
   menjalnica_id	number(7)		null,
   faktura_id		number(7)		null,
   faktvr_ai		number(7)		null,
   faktvrs_ai		varchar2(1)		null,
   pogodba_id		number(7)		null  ) tablespace &tabele;

/*
Alter Table Autoinc add
 ( constraint PK00_Autoinc
	primary key ( Zaporedna_stevilka )			);
*/
create unique index IN00_Autoinc_rac on Autoinc_rac
 ( Zaporedna_stevilka ) tablespace &indeksi;
