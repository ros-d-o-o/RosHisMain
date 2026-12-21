ALTER TABLE SINT_PRIJAVE ADD (STATUS varchar2(1) null);

---------------------

UPDATE SINT_PRIJAVE SP SET SP.STATUS=(select GOST.STALNOST
                                      from PRIJAVA,GOST
				      WHERE PRIJAVA.PRIJAVA_ID = SP.PRIJAVA_ID
					and PRIJAVA.OBRAT_ID = SP.OBRAT_ID
					and PRIJAVA.GOST_ID=GOST.GOST_ID 
 					and GOST.STALNOST=3)

where SP.OBRAT_ID=1001011
 and SP.DATUM>=to_date('01.10.2002','dd.mm.yyyy')
 
