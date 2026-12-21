Drop Table KartPrij;


/* ---------------------------------------------------- */
/*                        K A R T P R I J		*/
/* ---------------------------------------------------- */


Create Table KartPrij
 ( Kart_ai			number( 7 )			not null,
   Tip_kart			varchar2( 1 )			null,
   Obrat_Id			number( 7 )			null,
   Prijava_Id			number( 7 )			null,
   Placnik_id			number( 7 )			null,
   ImeGosta 			varchar2( 50 )			null,
   Prostor_id			number( 7 )			null,
   St_kartice			varchar2( 20 )			null,
   Dat_pri			date				null,
   Dat_odh			date				null,
   NazivStoritve		varchar2( 30 )			null,
   Cenik_ai			number( 7 )			null,
   Zac_saldo                    number( 14,2 )			null,	
   Saldo			number( 14,2 )			null) tablespace &tabele;


create unique index IN00_KartPrij on KartPrij
 ( Kart_ai ) tablespace &indeksi;

create index IN01_KartPrij on KartPrij
 ( Tip_kart, Prostor_id ) tablespace &indeksi;

create index IN02_KartPrij on KartPrij
 ( Tip_kart, ImeGosta ) tablespace &indeksi;

create index IN03_KartPrij on KartPrij
 ( St_kartice ) tablespace &indeksi;

create index IN04_KartPrij on KartPrij
 ( Prijava_id ) tablespace &indeksi;
