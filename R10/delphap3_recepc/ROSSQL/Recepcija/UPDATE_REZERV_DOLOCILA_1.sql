ALTER TABLE REZERV_DOLOCILA MODIFY (OPOMBA varchar2(255));

msSql: ALTER TABLE REZERV_DOLOCILA ALTER COLUMN OPOMBA VARCHAR(255)


-----------------------------

update rezervacija r set 
oseba_id = (select min(OSEBA_ID) from rezerv_dolocila where rezervacija_id=r.rezervacija_id) 
where oseba_id is null


------------------------------

ALTER TABLE REZERV_DOLOCILA ADD (KOLIKO_OTROK NUMBER(4));
