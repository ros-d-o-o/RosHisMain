Drop Table OSN__TAB;

/* ---------------------------------------------------- */
/*                OSNOVA ZA TABELO			*/
/* ---------------------------------------------------- */

Create Table OSN__TAB
 ( izracotb			varchar2( 1 )		not null,
   sifradlm			varchar2( 5 )		not null,
   traj_otb			number( 3 )		null,
   mesecotb			varchar2( 6 )		not null,
   casz_otb			varchar2( 4 )		null,
   cazk_otb			varchar2( 4 )		null,
   caspzotb			varchar2( 4 )		null,
   caspkotb			varchar2( 4 )		null,
   sob__otb			varchar2( 1 )		null,
   ned__otb			varchar2( 1 )		null,
   hkratotb			number( 3 )		null,
   dat__knj			date			null,
   pon__otb			varchar2( 1 )		null,
   tor__otb			varchar2( 1 )		null,
   sre__otb			varchar2( 1 )		null,
   cet__otb			varchar2( 1 )		null,
   pet__otb			varchar2( 1 )		null	) tablespace &tabele;


create unique index IN00_OSN__TAB on OSN__TAB
 ( izracotb,sifradlm,mesecotb,casz_otb ) tablespace &indeksi;
create index IN01_OSN__TAB on OSN__TAB
 ( mesecotb,sifradlm ) tablespace &indeksi;

