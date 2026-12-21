Drop Table Autoinc_obr;


/* -------------------------------------------------- */
/*                A U T O I N C _ O B R  			*/
/* -------------------------------------------------- */

Create Table Autoinc_obr
 ( Zaporedna_stevilka	number( 7 )			not null,
   obravnava_id		number( 7 )			not null,
   stev_knj			number( 7 )			not null,
   stevzavod		number( 7 )			not null,
   stevzavar		number( 7 )			not null,
   stevgost			number( 7 )			not null,
   analitika		number( 7 )			not null	) tablespace &tabele;


create unique index IN00_Autoinc_obr on Autoinc_obr
 ( Zaporedna_stevilka ) tablespace &indeksi;
