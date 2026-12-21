Drop Table Autoinczdr;

Create Table Autoinczdr
 ( Zaporedna_stevilka	number( 7 )			not null,
   Urnik_ter_ai		number( 7 )			not null,
   Urnik_osn_ai		number( 7 )			not null	) tablespace &tabele;


create unique index IN00_Autoinczdr on Autoinczdr
 ( Zaporedna_stevilka ) tablespace &indeksi;
