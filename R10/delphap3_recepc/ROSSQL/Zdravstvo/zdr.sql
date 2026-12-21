
Drop Table Tip_Zdravljenja;
Drop Table Tip_Obravnave;


/* ------------------------------------------------------------------------------------------------------- */
/*	        			T I P _ Z D R A V L J E N J A                                      */
/* ------------------------------------------------------------------------------------------------------- */

Create Table Tip_Zdravljenja
 ( Tip_Zdravljenja_Id		number( 22 )		not null,
   Naziv				varchar2( 40 )		not null ) tablespace &tabele;

create unique index IN00_Tip_Zdravljenja on Tip_Zdravljenja
 ( Tip_Zdravljenja_id ) tablespace &indeksi;
create index IN01_Tip_Zdravljenja on Tip_Zdravljenja 
  ( naziv ) tablespace &indeksi;

/* ******************************************************************************************************* */


/* --------------------------------------------------------------------------- */
/*                           TIP - O B R A V N A V E                        */
/* --------------------------------------------------------------------------- */

Create Table Tip_Obravnave
 ( Tip_Obravnave_Id	number( 2 )			not null,
   Naziv			varchar2( 40 )		null	) tablespace &tabele;

create unique index IN00_Tip_Obravnave on Tip_Obravnave
 ( Tip_Obravnave_id ) tablespace &indeksi;
create index IN01_Tip_Obravnave on Tip_Obravnave 
  ( naziv ) tablespace &indeksi;

/* ************************************************************************************************** */
