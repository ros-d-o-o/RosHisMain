Drop Table Tip_Prostor_Storitev;


/* ---------------------------------------------------------- */
/* 		Matrika	Tip_Prostor  Storitev	 	      */
/* ---------------------------------------------------------- */

Create Table Tip_Prostor_Storitev
( TIP_PROSTOR_ID		number( 7 )			not null,
  STORITEV_ID			number( 10 )			not null,
CONSTRAINT PK01_Tip_Prostor_Storitev
  PRIMARY KEY ( TIP_PROSTOR_ID,STORITEV_ID ) ) tablespace RCP0_DATA;

