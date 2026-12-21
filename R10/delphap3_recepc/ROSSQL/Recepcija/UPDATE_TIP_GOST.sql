ALTER TABLE TIP_GOST ADD (MaxPop_H number( 5,2 ) null, MaxPop_D	number( 5,2 ) null, MaxPop_Z number( 5,2 ) null);


ALTER TABLE TIP_PROGRAM ADD (STORITEV_ID_ZDR number( 7 ) null);


ALTER TABLE TIP_GOST ADD (OPROSCEN varchar2(1) null);

ALTER TABLE TIP_PROGRAM ADD (OPROSCEN varchar2(1) null);

---------------------------------------------

ALTER TABLE TIP_PROGRAM ADD (CENIK_ID  NUMBER(7));