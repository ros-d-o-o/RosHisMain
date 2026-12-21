Create Table REZ_PRO_OPOMBE
 ( rezerv_id	number( 7 )		not null,
   opomba	varchar2( 250 )		null) tablespace &tabele;

create unique index IN00_REZ_PRO_OPOMBE on REZ_PRO_OPOMBE
 ( rezerv_id ) tablespace &indeksi;

