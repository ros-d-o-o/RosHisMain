Drop Table TAB__TER;

/* ---------------------------------------------------- */
/*                TABELA PROSTIH TERMINOV		*/
/* ---------------------------------------------------- */

Create Table TAB__TER
 ( flag_ter			varchar2( 1 )		not null,
   sifradlm			varchar2( 5 )		not null,
   datumter			varchar2( 8 )		not null,
   hkr__ter			number( 7 )			null,
   uraz_ter			varchar2( 4 )		null,
   kreirter			varchar2( 1 )		null	) tablespace &tabele;


create unique index IN00_TAB__TER on TAB__TER
 ( flag_ter,sifradlm,datumter,uraz_ter ) tablespace &indeksi;
create index IN01_TAB__TER on TAB__TER
 ( flag_ter,sifradlm,uraz_ter,datumter ) tablespace &indeksi;
create index IN02_TAB__TER on TAB__TER
 ( sifradlm,datumter,uraz_ter ) tablespace &indeksi;

