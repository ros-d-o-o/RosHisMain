Drop table Obravzav;

/* ------------------------------------------------------------ */
/*                                    O B R A V Z A V           */
/* ------------------------------------------------------------ */

Create Table Obravzav
 ( Obravnava_Id		number( 7 )	not null,
   Gost_Id		number( 7 )	not null,
   Zavodobr		number( 7 )	null,
   reg_stev		varchar2( 15 )	null,
   Podlaga		varchar2( 4 )	null,
   Kategorija		varchar2( 1 )	null,
   Tip_zavarovanca	varchar2( 1 )	null,
   ZavarObr		number( 7 )	null,
   Paket		varchar2( 7 )	null,
   Stev_pol		varchar2( 15 )	null,
   Dat_zav		date		null,
   Zdr_dom		varchar2( 7 )	null,
   Zdr_nap		varchar2( 6 )	null,
   vse_obr		varchar2( 1 )	null,
   raz_obr		varchar2( 1 )	null,
   napoten		varchar2( 1 )	null,
   stan			varchar2( 1 )	null,
   izobrazba		varchar2( 2 )	null,
   poklic		varchar2( 6 )	null,
   dejavnost		varchar2( 6 )	null,
   obcina		varchar2( 6 )	null,
   emso			varchar2( 13 )	null,
   dia_smrt		varchar2( 1 )	null,
   vzrok_sm		varchar2( 4 )	null,
   zak_reh		varchar2( 1 )	null,
   odpust		varchar2( 1 )	null	) tablespace &tabele;

create unique index IN00_Obravzav on Obravzav
 ( Obravnava_id ) tablespace &indeksi;
