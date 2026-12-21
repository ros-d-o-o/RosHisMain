Drop Table STOR_DLM;


/* ---------------------------------------------------- */
/*                STORITVE - DELOVNA MESTA		*/
/* ---------------------------------------------------- */

Create Table STOR_DLM
 ( sif_stor			number( 5 )			not null,
   prazno			varchar2( 1 )		null,
   sifradlm			varchar2( 5 )		not null	) tablespace &tabele;


create unique index IN00_STOR_DLM on STOR_DLM
 ( sif_stor,sifradlm ) tablespace &indeksi;
create index IN01_STOR_DLM on STOR_DLM
 ( sifradlm,sif_stor ) tablespace &indeksi;

