ALTER TABLE RACUNI ADD (PARTNER_ID number( 7 ) null);

----------------------------------------------------

ALTER TABLE RACUNI ADD (NAZIV_GOST varchar2(30) null, DAVCNASTEVILKA number(8) null, NAZIV_PARTNER varchar2(40) null, NASLOV_PARTNER varchar2(30) null, KRAJ_PARTNER varchar2(40) null);

----------------------------------------------------

ALTER TABLE RACUNI ADD (SKUPINA_ID number( 7 ) null);


----------------------------------------------------

ALTER TABLE RACUNI ADD (OPOMBA varchar2(150) null);

ALTER TABLE RACUNI ADD (DOKUMENT_ID varchar2(20) null);