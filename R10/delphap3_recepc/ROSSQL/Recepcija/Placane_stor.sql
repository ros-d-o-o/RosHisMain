Drop Table PLACANE_STOR;


/* ---------------------------------------------------------- */
/* 			PLACANE_STOR	 	      */
/* ---------------------------------------------------------- */

Create Table PLACANE_STOR
( OBRAT_ID		number( 7 )			not null,
  DATUM			date				not null,
  POZICIJA		number( 7 )			not null,  
  KATEGORIJA		number( 7 )			not null,
  GOT_NEGOT		number( 4 )			not null,
  VRSTA_STORITVE    	number( 2 )			not null,
  STORITEV_ID       	number( 7 )			not null,
  KOLICINA          	number( 14,2 )			null,
  CENA			number( 14,2 )			null,
  ZNESEK		number( 14,2 )			null,
  POPUST		number( 14,2 )			null,
  DAVEK			number( 14,2 )			null) tablespace rcp0_data


create unique index IN00_PLACANE_STOR on PLACANE_STOR
 ( OBRAT_ID, DATUM, POZICIJA ) tablespace rcp0_indx
