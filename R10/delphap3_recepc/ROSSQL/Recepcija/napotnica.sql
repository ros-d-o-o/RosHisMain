Drop Table Napotnica;


/* ----------------------------------------------------------- */
/*                        N A P O T N I C A                    */ 
/* ----------------------------------------------------------- */

Create Table Napotnica
( NAPOTNICA_ID			NUMBER( 7 )			NOT NULL,
  STATUS			VARCHAR2( 1 )			NULL,  
  DAT_PREJEM			DATE				NULL,  
  DAT_IZDAJE			DATE				NULL,  
  PARTNER_ID			NUMBER( 12 )			NULL,  
  GOST_ID			NUMBER( 7 )			NULL,  
  NAZIV_OSEBA			VARCHAR2( 50 )			NULL,  
  NAS_ULICA			VARCHAR2( 30 )			NULL,  
  POSTA_ID			VARCHAR2( 9 )			NULL,  
  NAS_POSTA			VARCHAR2( 30 )			NULL,  
  DRZAVA_ID 			NUMBER(7) 			NULL,
  SPOL				VARCHAR2( 1 )			NULL,  
  OPOMBA			VARCHAR2( 150 )			NULL,  
  ZZZS_ZDRAV 			VARCHAR2(1) 			NULL,
  STAT_ZDRAV 			VARCHAR2(1) 			NULL, 
  OPIS_ZDRAV 			VARCHAR2(12) 			NULL, 
  PARTICIPAC 			VARCHAR2(1) 			NULL,
  STEVILO_DNI 			VARCHAR2(15) 			NULL,
  DEL_FAKT_1 			VARCHAR2(1) 			NULL,
  DEL_FAKT_2 			VARCHAR2(1) 			NULL, 
  DEL_FAKT_3 			VARCHAR2(1) 			NULL, 
  KONC_FAKT 			VARCHAR2(1) 			NULL,
  DAT_VELJAV			DATE				NULL,
  STANDARD 			VARCHAR2(3) 			NULL) tablespace RCP0_DATA;


create unique index IN00_Napotnica on Napotnica
 ( NAPOTNICA_ID ) tablespace RCP0_INDX;


---------------------------------------------

ALTER TABLE NAPOTNICA ADD (DAT_VELJAV DATE null);

---------------------------------------------

ALTER TABLE NAPOTNICA ADD (STANDARD VARCHAR2(3) NULL);

---------------------------------------------

ALTER TABLE NAPOTNICA ADD (DAT_ZDRAVNIK DATE null);
