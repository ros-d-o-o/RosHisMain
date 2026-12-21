ALTER TABLE PRIJAVA ADD (Opomba	varchar2( 60 ) null);

----------------------------------------

ALTER TABLE PRIJAVA ADD (DATUM_PRIHODA DATE null);

----------------------------------------

alter table PRIJAVA add (ZAPORED_DT_ID number(7));

update PRIJAVA set ZAPORED_DT_ID=PRIJAVA_ID;
