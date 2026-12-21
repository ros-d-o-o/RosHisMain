Drop Table Kronologija;

Create Table Kronologija
 ( Kronolog_ai		number( 7 )		not null,
   Obrat_id		number( 7 )		null,
   Datum_ura		date			null,
   Oseba_id		number( 7 )		null,
   Opis_operacije	varchar2( 100 )		null	) tablespace &tabele;

create unique index IN00_Kronologija on Kronologija
  ( Kronolog_ai ) tablespace &indeksi;


Drop Table Autoinc_kron;

Create Table Autoinc_kron
 ( Zaporedna_stevilka	number( 7 )		not null,
   kronolog_ai		number( 7 )		not null     ) tablespace &tabele;

create unique index IN00_Autoinc_kron on Autoinc_kron
   ( Zaporedna_stevilka ) tablespace &indeksi;

