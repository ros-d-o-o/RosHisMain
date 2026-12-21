
ALTER TABLE ZAKUP ADD (PROSTOR_ID number(7) null);

drop index IN00_Zakup

create unique index IN00_Zakup on Zakup
 ( Pogodba_id,Obrat_id,Tip_prostor_id,PROSTOR_ID,Datum_od,Datum_do ) tablespace RCP0_INDX

---------------

update ZAKUP set ZAKUP.PARTNER_ID=
(select POGODBA.POG_PARTNER_ID 
 from POGODBA 
 where POGODBA.POGODBA_ID=ZAKUP.POGODBA_ID)
