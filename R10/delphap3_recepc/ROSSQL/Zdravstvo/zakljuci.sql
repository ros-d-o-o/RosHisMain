Drop table Zakljuci;


/* ------------------------------------------------------------ */
/*                                    Zakljuci           */
/* ------------------------------------------------------------ */

Create Table Zakljuci
 ( Tip_knj		varchar2( 3 )	not null,
   stev_knj		number( 7 )	not null,
   pacient		number( 7 )	null,
   obravnav		number( 7 )	not null,
   Datumzak		Date		null,
   Datumcen		Date		null,
   Datum_od		Date		null,
   Datum_do		Date		null,
   zavodobr		number( 7 )	null,
   zavarobr		number( 7 )	null,
   tdokzavod		varchar2( 3 )	null,
   stevzavod		varchar2( 12 )	null,
   tdokzavar		varchar2( 3 )	null,
   stevzavar		varchar2( 12 )	null,
   tdokgost		varchar2( 3 )	null,
   stevgost		varchar2( 12 )	null,
   Aizakljuc		number( 7 )	not null,
   status		varchar2( 1 )	not null,
   Stev_obrac		number( 7 )	null,
   Poslano		varchar2( 1 )	null,
   Akontacija		number( 14,2 )	null,
   letozavod 		varchar2( 4 )	null,
   letozavar		varchar2( 4 )	null,
   letogost		varchar2( 4 )	null,
   raz_obr		varchar2( 1 )	null,
   PARTNER 		number(7)	null	) tablespace &tabele;

create unique index IN00_Zakljuci on Zakljuci
 ( Tip_knj,stev_knj ) tablespace &indeksi;
create index IN01_Zakljuci on Zakljuci
 ( obravnav ) tablespace &indeksi;
create index IN02_Zakljuci on Zakljuci
 ( status,Tip_knj,stev_knj ) tablespace &indeksi;
create index IN03_Zakljuci on Zakljuci
 ( pacient ) tablespace &indeksi;
create index IN04_Zakljuci on Zakljuci
 ( stevzavod ) tablespace &indeksi;
create index IN05_Zakljuci on Zakljuci
 ( stevzavar ) tablespace &indeksi;
create index IN06_Zakljuci on Zakljuci
 ( stevgost ) tablespace &indeksi;

