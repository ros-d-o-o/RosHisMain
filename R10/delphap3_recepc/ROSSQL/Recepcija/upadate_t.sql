CONNECT SYSTEM/MANAGER@----;
DROP PUBLIC SYNONYM TARIFA;
commit;

CREATE PUBLIC SYNONYM TARIFA FOR "GAST0"."TARIFA";
commit;



ALTER TABLE PRIJAVA ADD (TIP_PROGRAM_ID	number(7) null);

ALTER TABLE REZERV_DOLOCILA ADD (TIP_PROGRAM_ID	number(7) null);


Drop Table Tip_program;


/* ---------------------------------------------------------- */
/* 			T I P _ P R O G R A M	 	      */
/* ---------------------------------------------------------- */

Create Table Tip_program
( Tip_program_Id		number( 4 )			not null,
  Naziv				varchar2( 30 )			not null) tablespace &tabele;
/*
Alter Table Tip_program add
 ( constraint PK00_Tip_program
	primary key ( Tip_program_Id )			);
*/
create unique index IN00_Tip_program on Tip_program
 ( Tip_program_Id ) tablespace &indeksi;
create index IN01_Tip_program on Tip_program (Naziv) tablespace &indeksi;
