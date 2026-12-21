update BUJENJE         set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update CENIK           set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update CENIK_ODBITEK   set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update DEPO            set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update KARTPRIJ        set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update KRONOLOGIJA     set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update OBRACUN         set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update OCENA_ALOTMA    set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update PARTNER_POPUST  set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update PLACANE_STOR    set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update POPUST_OBRAT    set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update POZABLJENI      set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update PREMESTITEV     set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update PRIJAVA         set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update PRIJAVA_OBROKI  set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update PROSTOR         set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update PROSTOR_TEL     set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update RACUNI          set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update RACUNI_PLACILA  set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update RACUN_DOKUM_ID  set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update RACUN_STORITVE  set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update REZERVACIJA     set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update REZERV_DOLOCILA set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update REZERV_STORITVE set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update SINT_GOSTI      set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update SINT_PLACILA    set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update SINT_POPUSTI    set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update SINT_PRIJAVE    set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update SINT_SOBE       set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update SINT_STORITVE   set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update SPOROCILA       set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update STORITEV_KRITERIJ set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update TIP_GOST_POPUST set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update ZAKUP           set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;
update ANALIZA_SALDA   set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;


update PREMESTITEV     set OSEBA_ID=61000 where OSEBA_ID=51060;
commit;
update RACUN_STORITVE  set STR_MESTO_ID=61000 where STR_MESTO_ID=51060;
commit;
update PLACANE_STOR    set STR_MESTO_ID=61000 where STR_MESTO_ID=51060;
commit;
update SINT_STORITVE   set STR_MESTO_ID=61000 where STR_MESTO_ID=51060;
commit;
update ANALIZA_SALDA   set STR_MESTO_ID=61000 where STR_MESTO_ID=51060;
commit;
update STR_MESTO_ID    set STR_MESTO_ID=61000 where STR_MESTO_ID=51060;
commit;


update POGODBA         set OCE_STRM_ID=1 where OCE_STRM_ID=1;
commit;




;delete INVERTI where DATUM<to_date('01.01.2003','DD.MM.YYYY') and PROSTOR_ID<>0;
;commit;


update ANALIZA_SALDA   set OBRAT_ID=61000 where OBRAT_ID=51060;
commit;

update INVERTI         set OBRAT_ID=1001012;
commit;


select KLJUCNO_POLJE, OBRAT_ID, TIP_PROSTOR_ID,
       trunc(obrat_id/10)*100000000000 +
	   mod(KLJUCNO_POLJE,100000000000) KP
from inverti
where datum=trunc(sysdate)
  and prostor_id=0
