Drop Table AUTOINCNAPOT;


/* --------------------------------------------------   */
/* 			A U T O I N C - napot  	        */
/* ---------------------------------------------------- */
CREATE TABLE AUTOINCNAPOT ( 
  ZAPOREDNA_STEVILKA  NUMBER (7)    NOT NULL, 
  NAPOTNICA_ID          NUMBER (7)    NOT NULL ) tablespace rcp0_data;

CREATE UNIQUE INDEX IN00_AUTOINCNAPOT ON 
  AUTOINCNAPOT(ZAPOREDNA_STEVILKA) tablespace rcp0_indx;
