Drop Table VRSTA_CENIKA;


/* ---------------------------------------------------------- */
/* 		VRSTA_CENIKA 			 	      */
/* ---------------------------------------------------------- */

Create Table VRSTA_CENIKA 
( CENIK_ID		    number			not null, 
  NAZIV			    varchar2( 30 )		not null,   
  VRSTA			    number( 1 )			not null,
  REC_ZDR		    number( 1 )			not null ) tablespace RCP0_data;

create unique index IN00_VRSTA_CENIKA on VRSTA_CENIKA 
( CENIK_ID,REC_ZDR ) tablespace RCP0_indx;

