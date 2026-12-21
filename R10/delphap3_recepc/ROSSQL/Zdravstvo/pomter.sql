Drop table PomTer;


/* ------------------------------------------------------------ */
/*                                    PomTer           */
/* ------------------------------------------------------------ */

Create Table PomTer
 ( SifraDlm			varchar2( 5 )	not null,
   Hkr__ter			number( 7 )		null,
   DatumTer			varchar2( 8 )	not null,
   Uraz_ter			varchar2( 4 )	not null   		) tablespace &tabele;

create unique index IN00_PomTer on PomTer
 ( SifraDlm,DatumTer,Uraz_ter ) tablespace &indeksi;
create index IN01_PomTer on PomTer
 ( DatumTer,SifraDlm,Uraz_ter ) tablespace &indeksi;
