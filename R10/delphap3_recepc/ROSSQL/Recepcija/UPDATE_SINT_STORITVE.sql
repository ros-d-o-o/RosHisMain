ALTER TABLE SINT_STORITVE ADD (KATEGORIJA_ID number( 7 ) null);

------------------------------------ 15.12.2003

ALTER TABLE SINT_STORITVE ADD (DRZAVA_ID number(7) null,TIP_GOST_ID number(7) null,TIP_PROGRAM_ID number(7) null,SKUPINA_ID number(12) null);


ALTER TABLE PLACANE_STOR ADD (DRZAVA_ID number(7) null,TIP_GOST_ID number(7) null,TIP_PROGRAM_ID number(7) null,SKUPINA_ID number(12) null,PARTNER_ID number(12) null);

---------
ALTER TABLE SINT_STORITVE ADD DRZAVA_ID float null,TIP_GOST_ID float null,TIP_PROGRAM_ID float null,SKUPINA_ID float null

ALTER TABLE PLACANE_STOR ADD DRZAVA_ID float null,TIP_GOST_ID float null,TIP_PROGRAM_ID float null,SKUPINA_ID float null,PARTNER_ID float null

---------

ALTER TABLE PLACANE_STOR ADD (RACUN_ID number(7) null, RACUN_ZAP number(7) null);