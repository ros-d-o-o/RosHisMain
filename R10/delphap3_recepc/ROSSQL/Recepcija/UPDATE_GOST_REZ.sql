ALTER TABLE GOST ADD (Tel varchar2(15) null, Fax varchar2(15) null, Email varchar2(30) null);

ALTER TABLE REZERVACIJA ADD (Tel varchar2(15) null, Fax varchar2(15) null, Email varchar2(30) null);

update INVERTI set REZERVIRANO=0, REZERVIRANO_M=0, REZERVIRANO_Z=0,
                   POTRJENO=0, POTRJENO_M=0, POTRJENO_Z=0
where DATUM<to_date('01.02.2000','dd.mm.yyyy') and
      (REZERVIRANO<>0 OR REZERVIRANO_M<>0 OR REZERVIRANO_Z<>0 OR 
       POTRJENO<>0 OR POTRJENO_M<>0 OR POTRJENO_Z<>0)


--------------------------------------------------------------

ALTER TABLE REZERV_STORITVE ADD 
(Pogodba_id number(7) null, Valuta_id number(7)	null, Ag_popust_Id number(7) null, Ag_popust_ods number(5,2) null);


---------------------------------------------------------------

ALTER TABLE PRIJAVA ADD (TIP_PROGRAM_ID	number(7) null);

ALTER TABLE REZERV_DOLOCILA ADD (TIP_PROGRAM_ID	number(7) null);


---------------------------------------------------------------

ALTER TABLE REZERVACIJA ADD (ZZZS_ZDRAV varchar2(1) null, STAT_ZDRAV varchar2(1) null, OPIS_ZDRAV varchar2(12) null, PARTICIPAC varchar2(1) null,STEVILO_DNI varchar2(15) null);
ALTER TABLE REZERVACIJA ADD (DEL_FAKT_1 varchar2(1) null, DEL_FAKT_2 varchar2(1) null, DEL_FAKT_3 varchar2(1) null, KONC_FAKT varchar2(1) null);

---------------------------------------------------------------

ALTER TABLE REZERV_PROSTORI ADD (Gost_id number(7) null, Naziv_oseba varchar2(50) null);

---------------------------------------------------------------

ALTER TABLE GOST ADD (ZZZSSTEV varchar2(9) null);