ALTER TABLE REZERVACIJA ADD (DRZAVA_ID number(7) null);

update REZERVACIJA set DRZAVA_ID=1 where DRZAVA_ID is null;


ALTER TABLE REZERVACIJA ADD (DOKUMENT varchar2(30) null);

ALTER TABLE REZERVACIJA ADD (PLACILO_ID number(7) null);


insert into REZERV_POPUSTI 
(select distinct rezerv_dolocila.REZERVACIJA_ID as POG_REZ_ID,
                 rezerv_dolocila.POPUST_ID,rezerv_dolocila.POPUST_PROC as ODSTOTEK,
            	rezerv_dolocila.POPUST_ZNES as ZNESEK,rezerv_dolocila.POP_VALUTA_ID as VALUTA_ID 
 from rezerv_dolocila
 where rezerv_dolocila.POPUST_ID is not null 
   and rezerv_dolocila.POPUST_ID<>0)


---------------------------------------------------------

ALTER TABLE REZERVACIJA ADD (NAS_ZNAK varchar2(20) null);

ALTER TABLE REZERVACIJA MODIFY (EMAIL varchar2(50));

--------------------------------------------------

ALTER TABLE REZERVACIJA ADD PROC_AVANS number(3) null;

ALTER table REZERVACIJA ADD DAVCNASTEVILKA varchar2(24);

ALTER table REZERVACIJA ADD DAT_ZDRAVNIK DATE null;


