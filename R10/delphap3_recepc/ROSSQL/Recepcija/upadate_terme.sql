CONNECT SYSTEM/MANAGER@----;
DROP PUBLIC SYNONYM TARIFA;
commit;

CREATE PUBLIC SYNONYM TARIFA FOR "GAST0"."TARIFA";
commit;


------------------------------------------------------
ALTER TABLE PRIJAVA ADD (TIP_PROGRAM_ID	number(7) null);

ALTER TABLE REZERV_DOLOCILA ADD (TIP_PROGRAM_ID	number(7) null);


Drop Table Tip_program;

Create Table Tip_program
( Tip_program_Id		number( 4 )			not null,
  Naziv				varchar2( 30 )			not null) tablespace RCP0_DATA;

create unique index IN00_Tip_program on Tip_program
 ( Tip_program_Id ) tablespace &indeksi;
create index IN01_Tip_program on Tip_program (Naziv) tablespace RCP0_INDX;
------------------------------------------------------
ALTER TABLE REZERVACIJA ADD (ZZZS_ZDRAV varchar2(1) null, STAT_ZDRAV varchar2(1) null, OPIS_ZDRAV varchar2(12) null, PARTICIPAC varchar2(1) null,STEVILO_DNI varchar2(15) null);
ALTER TABLE REZERVACIJA ADD (DEL_FAKT_1 varchar2(1) null, DEL_FAKT_2 varchar2(1) null, DEL_FAKT_3 varchar2(1) null, KONC_FAKT varchar2(1) null);
------------------------------------------------------
ALTER TABLE REZERV_PROSTORI ADD (Gost_id number(7) null, Naziv_oseba varchar2(50) null);
------------------------------------------------------
CREATE INDEX IN01_IMPULZI ON IMPULZI(TELEFON_ID) tablespace RCP0_INDX;
------------------------------------------------------
Drop Table Invert_kred;

Create Table Invert_kred
 ( Kljucno_polje			number( 15 )		not null,
   Obrat_Id				number( 7 )		not null,
   Partner_Id				number( 7 )		not null,
   Tip_Prostor_Id			number( 3 )		not null,
   Oznaka				VARCHAR2(5)		not null,
   Datum				date			not null,
   Koliko_s				number( 3 )		null,
   Koliko_o				number( 3 )		null,
   Zakup				number( 3 )		null     	) tablespace RCP0_DATA;

create unique index IN00_Invert_kred on Invert_kred
 ( Kljucno_polje )
 tablespace RCP0_INDX;
create index IN01_Invert_kred on Invert_kred
 ( Obrat_Id, Partner_id, Tip_Prostor_Id, Oznaka, Datum )
 tablespace RCP0_INDX;
------------------------------------------------------
Drop Table Zakup;

Create Table Zakup
( Pogodba_id			number( 7 )			not null,
  Obrat_id			number( 7 )			null,
  Tip_prostor_id		number( 7 )			null,
  Datum_od			date				null,
  Datum_do			date				null,
  Partner_id			number( 7 )			null,
  Stevilo			number( 7 )			null,
  Opcija			number( 7 )			null	) tablespace RC0_DATA;

create unique index IN00_Zakup on Zakup
 ( Pogodba_id,Obrat_id,Tip_prostor_id,Datum_od,Datum_do ) tablespace RCP0_INDX;
------------------------------------------------------
