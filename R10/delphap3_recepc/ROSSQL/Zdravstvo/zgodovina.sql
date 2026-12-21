Drop Table Zgodovina;

/* ---------------------------------------------------- */
/*                TABELA zgodovine		*/
/* ---------------------------------------------------- */

Create Table Zgodovina
 ( Dan				varchar2( 8 )		not null,
   Mesec			varchar2( 6 )		not null,
   sifradlm			varchar2( 5 )		not null,
   zasedeno			number( 7 )		null,
   prosto			number( 7 )		null,
   terminov			number( 7 )		null	) tablespace &tabele;

create unique index IN00_Zgodovina on Zgodovina
 ( Dan,sifradlm ) tablespace &indeksi;
create index IN01_Zgodovina on Zgodovina
 ( Mesec ) tablespace &indeksi;
