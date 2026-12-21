Drop Table S_Tarifa;


/* ---------------------------------------------------------- */
/* 			T A R I F A		 	      */
/* ---------------------------------------------------------- */

CREATE TABLE S_TARIFA ( 
  TARIFA_ID   NUMBER(6)     NOT NULL, 
  NAZIV       VARCHAR2(50), 
  OZNAKA      VARCHAR2(8), 
  DAVEK_PROC  NUMBER(14,3), 
  TIP         VARCHAR2(1), 
  LASTNOSTI   VARCHAR2(30), 
  METODA_ID   NUMBER(7))  tablespace &tabele;


CREATE UNIQUE INDEX IN00_S_TARIFA ON 
  S_TARIFA(TARIFA_ID) tablespace &indeksi;
