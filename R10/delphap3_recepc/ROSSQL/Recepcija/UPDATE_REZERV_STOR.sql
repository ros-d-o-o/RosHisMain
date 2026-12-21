ALTER TABLE REZERV_STORITVE ADD 
(CENA number(14,2) null, CENIK_AI number(7) null, OBLIKA_STORITVE number(1) null, KOLICINA number(7) null);

-------------------------------------------------------------

ALTER TABLE REZERV_STORITVE ADD (PLACNIK varchar2(3) null);

-------------------------------------------------------------

ALTER TABLE REZERV_STORITVE ADD (OBRAT_ID NUMBER(7) null);

update....

update rezerv_storitve set rezerv_storitve.obrat_id=
(select REZERV_DOLOCILA.OBRAT_ID 
 from REZERV_DOLOCILA 
 where REZERV_DOLOCILA.REZERVACIJA_ID=rezerv_storitve.REZERVACIJA_ID
   and REZERV_DOLOCILA.DOLOCILO_ID=rezerv_storitve.DOLOCILO_ID);

---------------------------------------------------------------

ALTER TABLE KARTPRIJ ADD (REZERVACIJA_ID NUMBER(7) null, DOLOCILO_ID NUMBER(7) null)