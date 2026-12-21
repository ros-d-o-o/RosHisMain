ALTER TABLE Sint_gosti ADD (Program_id number(7) null, Tip_prostor_id number(7) null, Bivanje_id number(7) null);


drop index IN00_Sint_gosti;

create unique index IN00_Sint_gosti on Sint_gosti
 (Obrat_id, Kategorija_id, Datum, Drzava_id, Tip_gost_id, Program_id, Tip_prostor_id, Bivanje_id) tablespace &indeksi;

------------------------------------------------------------

ALTER TABLE Sint_gosti ADD (PROMET_H number(14,2) null, PROMET_D number(14,2) null, PROMET_Z number(14,2) null, PROMET_T number(14,2) null);

update sint_gosti set PROMET_H=0 where PROMET_H is null;	

update sint_gosti set PROMET_D=0 where PROMET_D is null;

update sint_gosti set PROMET_Z=0 where PROMET_Z is null;

update sint_gosti set PROMET_T=0 where PROMET_T is null;