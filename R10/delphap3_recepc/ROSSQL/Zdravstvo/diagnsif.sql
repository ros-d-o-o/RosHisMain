DROP TABLE DIAGNSIF;

Create Table Diagnsif
 ( Sifra			varchar2( 6 )			not null,
   Opis			varchar2( 95 )			not null,
   Oproscen			varchar2( 1 )			null )tablespace &tabele;

create unique index IN00_Diagnsif on Diagnsif
 ( Sifra ) tablespace &indeksi;
create index IN01_Diagnsif on Diagnsif 
  ( Opis ) tablespace &indeksi;
