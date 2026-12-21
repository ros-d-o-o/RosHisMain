update PRIJAVA set TIP_PROGRAM_ID = TIP_GOST_ID;

update REZERV_DOLOCILA set TIP_PROGRAM_ID = TIP_GOST_ID;

update PLACANE_STOR set TIP_PROGRAM_ID = TIP_GOST_ID;

update SINT_GOSTI set PROGRAM_ID = TIP_GOST_ID;

update SINT_STORITVE set TIP_PROGRAM_ID = TIP_GOST_ID;


update PRIJAVA set TIP_GOST_ID = decode(TIP_PROGRAM_ID, 2,2, 9,2, 11,2, 13,2, 14,2, 15,2, 16,2, 12,3, 1);

update REZERV_DOLOCILA set TIP_GOST_ID = decode(TIP_PROGRAM_ID, 2,2, 9,2, 11,2, 13,2, 14,2, 15,2, 16,2, 12,3, 1);

update PLACANE_STOR set TIP_GOST_ID = decode(TIP_PROGRAM_ID, 2,2, 9,2, 11,2, 13,2, 14,2, 15,2, 16,2, 12,3, 1); 

update SINT_GOSTI set TIP_GOST_ID = decode(PROGRAM_ID, 2,2, 9,2, 11,2, 13,2, 14,2, 15,2, 16,2, 12,3, 1); 

update SINT_STORITVE set TIP_GOST_ID = decode(TIP_PROGRAM_ID, 2,2, 9,2, 11,2, 13,2, 14,2, 15,2, 16,2, 12,3, 1); 



update PRIJAVA set TIP_PROGRAM_ID = decode(TIP_PROGRAM_ID, ? )
where PRIJAVLJEN = 'D';

update REZERV_DOLOCILA set TIP_PROGRAM_ID = decode(TIP_PROGRAM_ID, ? )
where DATUM_ZAC>=Trunc(SysDate);



update PRIJAVA set TIP_PK_ID = ?
where PRIJAVLJEN = 'D';

update REZERV_DOLOCILA set TIP_PK_ID = ?
where DATUM_ZAC>=Trunc(SysDate);


insert into TIP_PROGRAM (TIP_PROGRAM_ID, NAZIV,NEAKTIVNO)
(select TIP_GOST_ID, NAZIV from TIP_GOST, 1);


truncate table TIP_GOST;



- roèni vpis TIP_GOST

- roèni vpis novih vrstic TIP_PROGRAM

- roèni vpis TIP_PRODKANAL


------------------------------------------------------------

update TIP_GOST set NEAKTIVNO=1 where TIP_GOST_ID not in (1,2,12)


update PRIJAVA set TIP_PROGRAM_ID = decode(TIP_GOST_ID, 3,3, 4,19, 5,18, 6,2, 7,6, 8,7, 9,3, 
                   		           10,1, 11,5, 12,1, 13,1, 14,1, 15,2, 16,2, 17,2, 18,13, 19,1, 
				   	   20,16, 21,7, 22,2, 23,2, 1)
where PRIJAVLJEN = 'D';



update PRIJAVA set TIP_PK_ID = decode(TIP_GOST_ID, 8,20, 9,19, 10,1, 12,16, 14,26, 15,22, 16,23, 25)
where PRIJAVLJEN = 'D';



update PRIJAVA set TIP_GOST_ID = decode(TIP_GOST_ID, 2,2, 9,2, 11,2, 13,2, 14,2, 15,2, 16,2, 12,3, 1)
where PRIJAVLJEN = 'D';





update REZERV_DOLOCILA set TIP_PROGRAM_ID = decode(TIP_GOST_ID, 3,3, 4,19, 5,18, 6,2, 7,6, 8,7, 9,3, 
                   		           10,1, 11,5, 12,1, 13,1, 14,1, 15,2, 16,2, 17,2, 18,13, 19,1, 
				   	   20,16, 21,7, 22,2, 23,2, 1)
where DATUM_ZAC>=Trunc(SysDate);


update REZERV_DOLOCILA set TIP_PK_ID = decode(TIP_GOST_ID, 8,20, 9,19, 10,1, 12,16, 14,26, 15,22, 16,23, 25)
where DATUM_ZAC>=Trunc(SysDate);


update REZERV_DOLOCILA set TIP_GOST_ID = decode(TIP_GOST_ID, 2,2, 9,2, 11,2, 13,2, 14,2, 15,2, 16,2, 12,3, 1)
where DATUM_ZAC>=Trunc(SysDate);






