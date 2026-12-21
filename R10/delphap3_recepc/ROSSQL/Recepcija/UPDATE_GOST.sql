ALTER TABLE GOST ADD (ZZZSSTEV varchar2(9) null);


ALTER TABLE GOST ADD (TITULA varchar2(20) null, KREDIT_KARD varchar2(20) null);

ALTER TABLE DRZAVA ADD (TITULA_M varchar2(20) null, TITULA_Z varchar2(20) null);

update drzava set TITULA_M='Mr.'
update drzava set TITULA_Z='Mrs.'


ALTER TABLE GOST ADD (PRIPADNOST varchar2(20) null);

-------------------------------------------------------

ALTER TABLE GOST ADD (POPUST_ID number(7) null, ODSTOTEK number(5,2) null);

-------------------------------------------------------

ALTER TABLE GOST ADD (PRIIMEK varchar2(40) null, IME varchar2(40) null);


-------------------------------------------------------

ALTER TABLE GOST MODIFY (EMAIL varchar2(50));

ALTER TABLE GOST MODIFY (OPOMBA varchar2(255));

-------------------------------------------------------

ALTER TABLE GOST MODIFY KRAJ_ROJSTVA varchar2(60);

-------------------------------------------------------

ALTER TABLE GOST ADD (DRZAVLJAN_ID number(7) null, 
                      NASLOV_PODJETJE varchar2(40) null,
                      KRAJ_PODJETJE varchar2(40) null,
                      DAVCNAST_PODJETJE varchar2(24) null);

UPDATE GOST SET DRZAVLJAN_ID=DRZAVA_ID