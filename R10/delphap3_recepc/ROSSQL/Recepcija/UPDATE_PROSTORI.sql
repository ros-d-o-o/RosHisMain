ALTER TABLE TIP_PROSTOR ADD (NAZIV_POTRD varchar2( 40 ) null);

ALTER TABLE PROSTOR ADD (RAJON varchar2( 5 ) null);

update prostor set rajon=1

-------------------------

ALTER TABLE KATEGORIJA MODIFY (KATEGORIJA_ID NUMBER(7));

ALTER TABLE PROSTOR ADD (OBRACUN_SOBE varchar2( 1 ) null);

insert into kategorija  
select prostor_id,'Lastnik',null from prostor where obracun_sobe is not null

-------------------------

ALTER TABLE PROSTOR ADD (OPOMBA varchar2( 100 ) null);
