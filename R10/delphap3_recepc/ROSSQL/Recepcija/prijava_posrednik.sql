Drop Table Prijava_Posrednik;


/* ---------------------------------------------------------- */
/* 		Prijava - posrednik   	 	              */
/* ---------------------------------------------------------- */

Create Table Prijava_Posrednik
( PRIJAVA_ID	   	number( 7 )			not null,
  REZERVACIJA_ID	number( 7 )			not null,
  GOST_ID		number( 7 )			not null,
CONSTRAINT PK01_Prijava_Posrednik
  PRIMARY KEY ( PRIJAVA_ID,REZERVACIJA_ID,GOST_ID ) ) tablespace RCP0_DATA;

-----------------------------


ALTER TABLE GOST ADD (BONUS NUMBER(14,2) null);