ALTER TABLE Sint_gosti ADD (Program_id number(7) null, Tip_prostor_id number(7) null, Bivanje_id number(7) null);


drop index IN00_Sint_gosti;

create unique index IN00_Sint_gosti on Sint_gosti
 (Obrat_id, Kategorija_id, Datum, Drzava_id, Tip_gost_id, Program_id, Tip_prostor_id, Bivanje_id) tablespace &indeksi;
