ALTER TABLE STORITEV ADD (TARIFA_ID number(6) null);

ALTER TABLE RACUN_STORITVE ADD (TARIFA_ID number(6) null, DAVEK_PROC NUMBER(14,3) null, VREDNOST_POPUSTA number(14,2) null, CENIK_AI number(7) null);

/*ALTER TABLE PRIJAVA ADD (TIP_PLACNIKA_ID number(7) null);*/

/*ALTER TABLE PREMESTITEV ADD (TIP_PLACNIKA_ID number(7) null);*/

ALTER TABLE SINT_STORITVE ADD (TARIFA_ID number(6) null, DAVEK_PROC NUMBER(14,3) null);

ALTER TABLE PLACILO ADD (ZAVEZANEC number(1) null);



update racun_storitve set tip_placilo_id=0 where tip_placilo_id is null


insert into tarifa values(5,'Pavšalno nadomestilo','DDV 4%',4,null,null,null)
insert into tarifa values(10,'Znižana davèna stopnja','DDV 8%',8,null,null,null)
insert into tarifa values(15,'Splošna davèna stopnja','DDV 19%',19,null,null,null)
insert into tarifa values(100,'Oprošèeno po 26. èlenu','DDV 0%',0,null,null,null)