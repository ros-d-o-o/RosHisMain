Drop table Zasedba;


/* ------------------------------------------------------------ */
/*                                    Zasedba           */
/* ------------------------------------------------------------ */

Create Table Zasedba
 ( ZASEDBA_ID      	NUMBER(7)	not null,
   GOST_ID        	NUMBER(7)	not null,
   OBRAT_ID             NUMBER(4)	null,
   PRIJAVA_ID           NUMBER(7)	not null,
   PRIIMEKIME           VARCHAR2(40)	not null,
   SOBA                 NUMBER(7)	null,
   PLACNIK              VARCHAR2(3)	null,
   ZAZNAMEK             VARCHAR2(250)	null,
   SIF_STOR             NUMBER(7)	not null,
   SIFRADLM             VARCHAR2(5)	not null,
   URA_ZAC              VARCHAR2(4)	null,
   DATUMTER             DATE		not null,
   URA_KON              VARCHAR2(4)	null,
   H_STORITEV           VARCHAR2(30)	null,
   rezerv_id 		number(7)	null	) tablespace &tabele;

/* create unique index IN00_Zasedba on Zasedba
 ( Skupina_ZS_ID,ZStoritev_id ) tablespace &indeksi; */
create index IN01_Zasedba on Zasedba
 ( SIFRADLM,URA_ZAC,DATUMTER ) tablespace &indeksi;
