Drop Table Tip_Gost_popust;


/* ---------------------------------------------------------- */
/* 		Matrika	TIP_GOST  POPUST	 	      */
/* ---------------------------------------------------------- */

Create Table Tip_Gost_popust
( Tip_Gost_Id			number( 4 )			not null,
  Popust_Id			number( 7 )			not null,
  Obrat_id			number( 7 )			null,  
  Odstotek			number( 5,2 )			null ) tablespace RCP0_DATA;


create unique index IN00_Tip_Gost_popust on Tip_Gost_popust
 ( Tip_Gost_Id, Popust_Id, Obrat_id ) tablespace RCP0_INDX;


----------------------------

ALTER TABLE Tip_Gost_popust ADD (Obrat_id number(7) null, Odstotek number(5,2) null);