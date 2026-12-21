Drop Table Tip_Gost_Tip_Gost;


/* ---------------------------------------------------------- */
/* 		Matrika	TIP_GOST  TIP_GOST	 	      */
/* ---------------------------------------------------------- */

Create Table Tip_Gost_Tip_Gost
( Tip_Gost_Id			number( 4 )			not null,
  PTip_Gost_Id			number( 4 )			not null ) tablespace &tabele;


create unique index IN00_Tip_Gost_Tip_Gost on Tip_Gost_Tip_Gost
 ( Tip_Gost_Id, PTip_Gost_Id ) tablespace &indeksi;
