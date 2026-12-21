Drop Table BLOKIRANE_SOBE;


/* ----------------------------------------------------------- */
/*                        BLOKIRANE SOBE                       */ 
/* ----------------------------------------------------------- */

Create Table BLOKIRANE_SOBE
( BLOKIRANA_AI			NUMBER( 7 )			NOT NULL,
  OBRAT_ID			NUMBER( 7 )			NOT NULL,
  VRSTA_PROSTORA		NUMBER( 2 )			NULL,  
  TIP_PROSTOR_ID		NUMBER( 4 )			NULL,  
  PROSTOR_ID			NUMBER( 7 )			NULL,  
  DATUM_ZAC			DATE				NULL,  
  DATUM_KON			DATE				NULL,  
  GOST_ID			NUMBER( 7 )			NULL,  
  NAZIV_OSEBA			VARCHAR2( 50 )			NULL,  
  OPOMBA			VARCHAR2( 150 )			NULL) tablespace RCP0_DATA;


create unique index IN00_BLOKIRANE_SOBE on BLOKIRANE_SOBE
 ( BLOKIRANA_AI ) tablespace RCP0_INDX;
