Drop table ZbirPodatkov;


/* ------------------------------------------------------------ */
/*                                    ZbirPodatkov           */
/* ------------------------------------------------------------ */

Create Table ZbirPodatkov
 ( vrs_dok		varchar2( 1 )		not null,
   leto_zaj		varchar2( 2 )		not null,
   obd_zaj		varchar2( 1 )		not null,
   sif_izv		varchar2( 5 )		not null,
   zap_st		varchar2( 6 )		not null,
   intsifra		varchar2( 10 )		not null,
   ident		varchar2( 13 )		null,
   spol			varchar2( 1 )		null,
   dat_roj		varchar2( 8 )		null,
   obcina		varchar2( 3 )		null,
   stan			varchar2( 1 )		null,
   izobrazba		varchar2( 2 )		null,
   poklic		varchar2( 6 )		null,
   dejavnost		varchar2( 6 )		null,
   podlaga		varchar2( 4 )		null,
   pr_dela		varchar2( 8 )		null,
   diagnoza		varchar2( 4 )		null,
   kon_dela		varchar2( 8 )		null,
   napoten		varchar2( 1 )		null,
   dia_smrt		varchar2( 1 )		null,
   vzrok_sm		varchar2( 4 )		null,
   zak_reh		varchar2( 1 )		null,
   odpust		varchar2( 1 )		null,
   id_zavod		number( 7 )		null,
   id_izpos		varchar2( 4 )		null,
   id_oe		number( 7 )		null,
   id_oznaka		varchar2( 1 )		null,
   placnik		varchar2( 3 )		null  ) tablespace &tabele;

create index IN01_ZbirPodatkov on ZbirPodatkov
 ( id_izpos ) tablespace &indeksi;

