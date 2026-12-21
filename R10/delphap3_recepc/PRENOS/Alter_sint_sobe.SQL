ALTER TABLE Sint_sobe ADD (Tip_prostor_id number(7) null);


drop index IN00_Sint_sobe;

create unique index IN00_Sint_sobe on Sint_sobe
 ( Obrat_id, Kategorija_id, Datum, Tip_prostor_id) tablespace &indeksi;
