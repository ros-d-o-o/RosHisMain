Drop Table TipPartner;


/* ---------------------------------------------------------- */
/* 			T I P P A R T N E R	 	      */
/* ---------------------------------------------------------- */


CREATE TABLE TIPPARTNER (
  TIP_PARTNER    NUMBER( 4 ),
  NAZIV          VARCHAR2(30),
  OPOMBA         VARCHAR2(30)    ) tablespace &tabele;


create unique index IN00_TipPartner on TipPartner
 ( TIP_PARTNER ) tablespace &indeksi;
create index IN01_TipPartner on TipPartner (NAZIV) tablespace &indeksi;
