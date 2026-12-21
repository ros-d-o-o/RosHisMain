Drop Table Partner_popust;


/* ---------------------------------------------------------- */
/* 		Matrika	PARTNER  POPUST	 	      */
/* ---------------------------------------------------------- */

Create Table Partner_popust
( Partner_Id			number				not null,
  Popust_Id			number( 7 )			not null,
  Obrat_id			number( 7 )			null,  
  Odstotek			number( 5,2 )			null ) tablespace RCP0_data;


create unique index IN00_Partner_popust on Partner_popust
 ( Partner_Id, Popust_Id, Obrat_id ) tablespace RCP0_indx;


ALTER TABLE Partner_popust ADD (PART_GOST varchar2( 1 ) null);