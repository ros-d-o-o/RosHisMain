Drop Table Autoincpog;


/* --------------------------------------------------   */
/* 			A U T O I N C - pog  	        */
/* ---------------------------------------------------- */
Create Table AutoincPog
 ( Zaporedna_stevilka	number( 7 )		not null,
   pogodba_id		number( 7 )		not null  ) tablespace &tabele;

/*
Alter Table Autoinc add
 ( constraint PK00_Autoinc
	primary key ( Zaporedna_stevilka )			);
*/
create unique index IN00_Autoincpog on Autoincpog
 ( Zaporedna_stevilka ) tablespace &indeksi;
