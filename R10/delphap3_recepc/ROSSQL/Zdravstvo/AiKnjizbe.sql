Drop Table AiKnjizbe;

/* ---------------------------------------------------- */
/*                AiKnjizbe		*/
/* ---------------------------------------------------- */

Create Table AiKnjizbe
 ( skupina		VARCHAR2( 7 )		not null,
   Zaporedna_stevilka	number( 7 )		not null	) tablespace &tabele;


create unique index IN00_AiKnjizbe on AiKnjizbe
 ( skupina ) tablespace &indeksi;
