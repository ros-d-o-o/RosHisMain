select tablespace_name from user_tablespaces;
accept tabele prompt 'vpisi table space za tabele: '
accept indeksi prompt 'vpisi table space za indekse: '

alter table zasedba add (rezerv_id number(7));
update zasedba set rezerv_id=0;

Create Table REZ_PRO_OPOMBE
 ( rezerv_id	number( 7 )		not null,
   opomba	varchar2( 250 )		null) tablespace &tabele;

create unique index IN00_REZ_PRO_OPOMBE on REZ_PRO_OPOMBE
 ( rezerv_id ) tablespace &indeksi;

