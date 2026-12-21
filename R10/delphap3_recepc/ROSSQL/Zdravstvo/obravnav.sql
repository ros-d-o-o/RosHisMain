Drop table Obravnav;

/* ------------------------------------------------------------ */
/*                                    O B R A V N A V           */
/* ------------------------------------------------------------ */

Create Table Obravnav
 ( Obravnava_Id		number( 7 )		not null,
   Gost_Id			number( 7 )		not null,
   Obrat_Id			number( 7 )		null,
   Prijava_Id		number( 7 )		not null,
   PriimekIme		varchar2( 40 )	not null,
   Soba			number( 7 )		null,
   Placnik			varchar2( 3 )	null,
   Standard			varchar2( 3 )	null,
   Diagnoza			varchar2( 5 )	null,
   Zdr_lec			number( 7 )		null,
   Vrstapregleda		varchar2( 1 )	null,
   Dat_preg			date			null,
   Dat_zobr			date			null,
   Dat_kobr			date			null,
   Dat_prij			date			null,
   Dat_zakl			date			null,
   Stat_obr			varchar2( 1 )	not null,
   Akon_obr			number( 14,2 )	null,
   Popust			number( 5,2 )	null,
   Anamneza			varchar2( 250 )	null,
   Odpust			varchar2( 250 )	null,
   Zaznamek			varchar2( 250 )	null,
   H_storitev		varchar2( 30 )	null,
   H_cenik_ai		number( 7 )		null,
   jezikovnaSK		number( 2 )	null,
   PARTNER_ID 		number(7)	null	) tablespace &tabele;

create unique index IN00_Obravnav on Obravnav
 ( Obravnava_id, Gost_id ) tablespace &indeksi;
create index IN01_Obravnav on Obravnav 
  ( Stat_obr, PriimekIme ) tablespace &indeksi;
create index IN02_Obravnav on Obravnav 
  ( Stat_obr ,Obravnava_id ) tablespace &indeksi;
create index IN03_Obravnav on Obravnav 
  ( Stat_obr, Soba ) tablespace &indeksi;

