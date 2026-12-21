ALTER TABLE RACUNI ADD (Tip_placilo_id number( 1 ) null);

ALTER TABLE POPUST ADD (Status number( 2 ) null);

ALTER TABLE GOST ADD (STEVILO_BIVANJ number( 5 ) null);

ALTER TABLE PRIJAVA ADD (FIKSNA_CENA varchar2( 1 ) null);

update racuni set racuni.tip_placilo_id=
(select distinct racun_storitve.tip_placilo_id from racun_storitve
 where racun_storitve.RACUN_ID=racuni.RACUN_ID and 
       racun_storitve.RACUN_ZAP=racuni.RACUN_ZAP);

update racuni set tip_placilo_id=0 where tip_placilo_id is null;

update popust set status=3;

update GOST set GOST.STEVILO_BIVANJ=
(select COUNT(PRIJAVA.PRIJAVA_ID) from PRIJAVA 
 where PRIJAVA.GOST_ID=GOST.GOST_ID and
       PRIJAVA.PRIJAVLJEN<>'S')

update PRIJAVA set FIKSNA_CENA='N';

------------------------------------------------

ALTER TABLE RACUN_STORITVE ADD (Datum date null);

update racun_storitve set racun_storitve.DATUM=
(select racuni.DATUM_DO from racuni
 where racun_storitve.RACUN_ID=racuni.RACUN_ID and 
       racun_storitve.RACUN_ZAP=racuni.RACUN_ZAP);

