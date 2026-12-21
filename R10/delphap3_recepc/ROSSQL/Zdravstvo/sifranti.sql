
Drop Table SkupinaZS;
Drop Table Paketi_PZZ;
Drop Table Tipi_zavarovanca;
Drop Table Kategorije_Z;
Drop Table Raz_Obravnave;
Drop Table Vse_Obravnave;
Drop Table Diagnoze;
Drop Table Napotitev;
Drop Table Stani;
Drop Table Izobrazbe;
Drop Table Poklici;
Drop Table Dejavnosti;
Drop Table Obcine;
Drop Table Podlage;
Drop Table Standardi;
Drop Table Vrste_preg;


/* *************************************************************************************************************************** */
/* --------------------------------------------------------------------------------------------------------------------------- */
/*	        			V S E _ O B R A V N A V E                                                              */
/* --------------------------------------------------------------------------------------------------------------------------- */

Create Table Vse_Obravnave
 ( Vse_Obr		varchar2( 1 )		not null,
   Naziv		varchar2( 40 )		not null   ) tablespace &tabele;

create unique index IN00_Vse_Obravnave on Vse_Obravnave
 ( Vse_Obr ) tablespace &indeksi;
create index IN01_Vse_Obravnave on Vse_Obravnave 
  ( naziv ) tablespace &indeksi;

/* --------------------------------------------------------------------------------------------------------------------------- */
/*	        			R A Z _ O B R A V N A V E                                                              */
/* --------------------------------------------------------------------------------------------------------------------------- */

Create Table Raz_Obravnave
 ( Raz_Obr		varchar2( 1 )		not null,
   Naziv		varchar2( 40 )		not null   ) tablespace &tabele;

create unique index IN00_Raz_Obravnave on Raz_Obravnave
 ( Raz_Obr ) tablespace &indeksi;
create index IN01_Raz_Obravnave on Raz_Obravnave 
  ( naziv ) tablespace &indeksi;

/* ------------------------------------------------------------------------------------- */
/*	        			N A P O T I T E V                                */
/* ------------------------------------------------------------------------------------- */

Create Table Napotitev
 ( Napoten		varchar2( 1 )		not null,
   Naziv		varchar2( 40 )		not null   ) tablespace &tabele;

create unique index IN00_Napotitev on Napotitev
 ( Napoten ) tablespace &indeksi;
create index IN01_Napotitev on Napotitev 
  ( naziv ) tablespace &indeksi;

/* ------------------------------------------------------------------------------------- */
/*	        			S T A N I                                 */
/* ------------------------------------------------------------------------------------- */

Create Table Stani
 ( Stan		varchar2( 1 )		not null,
   Naziv		varchar2( 40 )		not null   ) tablespace &tabele;

create unique index IN00_Stani on Stani
 ( Stan ) tablespace &indeksi;
create index IN01_Stani on Stani 
  ( naziv ) tablespace &indeksi;

/* ------------------------------------------------------------------------------------- */
/*	        			I Z O B R A Z B E                                */
/* ------------------------------------------------------------------------------------- */

Create Table Izobrazbe
 ( Izobrazba	varchar2( 2 )		not null,
   Naziv		varchar2( 40 )		not null   ) tablespace &tabele;

create unique index IN00_Izobrazbe on Izobrazbe
 ( Izobrazba ) tablespace &indeksi;
create index IN01_Izobrazbe on Izobrazbe 
  ( naziv ) tablespace &indeksi;

/* ------------------------------------------------------------------------------------- */
/*	        			P O K L I C I                                */
/* ------------------------------------------------------------------------------------- */

Create Table Poklici
 ( Poklic		varchar2( 6 )		not null,
   Naziv		varchar2( 80 )		not null   ) tablespace &tabele;

create unique index IN00_Poklici on Poklici
 ( Poklic ) tablespace &indeksi;
create index IN01_Poklici on Poklici 
  ( naziv ) tablespace &indeksi;

/* ------------------------------------------------------------------------------------- */
/*	        			D E J A V N O S T I                                */
/* ------------------------------------------------------------------------------------- */

Create Table Dejavnosti
 ( Dejavnost	varchar2( 6 )		not null,
   Naziv		varchar2( 80 )		not null   ) tablespace &tabele;

create unique index IN00_Dejavnosti on Dejavnosti
 ( Dejavnost ) tablespace &indeksi;
create index IN01_Dejavnosti on Dejavnosti 
  ( naziv ) tablespace &indeksi;

/* ------------------------------------------------------------------------------------- */
/*	        			O B C I N E                                */
/* ------------------------------------------------------------------------------------- */

Create Table Obcine
 ( Obcina		varchar2( 6 )		not null,
   Naziv		varchar2( 40 )		not null,
   Podrocje		varchar2( 1 )		null   ) tablespace &tabele;

create unique index IN00_Obcine on Obcine
 ( Obcina ) tablespace &indeksi;
create index IN01_Obcine on Obcine 
  ( naziv ) tablespace &indeksi;

/* ------------------------------------------------------------------------------ */
/*		T I P I _ Z A V A R O V A N C A                                    */
/* ------------------------------------------------------------------------------ */

Create Table Tipi_Zavarovanca
 ( Tip_Zavarovanca		varchar2( 1 )			not null,
   Naziv			varchar2( 40 )			not null ) tablespace &tabele;

create unique index IN00_Tipi_Zavarovanca on Tipi_Zavarovanca
 ( Tip_Zavarovanca ) tablespace &indeksi;
create index IN01_Tipi_Zavarovanca on Tipi_Zavarovanca 
  ( naziv ) tablespace &indeksi;

/* ------------------------------------------------------------------------------ */
/*		K A T E G O R I J E _ Z                                    */
/* ------------------------------------------------------------------------------ */

Create Table Kategorije_z
 ( Kategorija			varchar2( 1 )			not null,
   Naziv			varchar2( 40 )			not null ) tablespace &tabele;

create unique index IN00_Kategorije_z on Kategorije_z
 ( Kategorija ) tablespace &indeksi;
create index IN01_Kategorije_z on Kategorije_z 
  ( naziv ) tablespace &indeksi;

/* ------------------------------------------------------------------------------ */
/*			P O D L A G E                                    */
/* ------------------------------------------------------------------------------ */

Create Table Podlage
 ( Podlaga			varchar2( 4 )			not null,
   Naziv			varchar2( 40 )			not null,
   Kategorija		varchar2( 1 )			not null ) tablespace &tabele;

create unique index IN00_Podlage on Podlage
 ( Podlaga ) tablespace &indeksi;
create index IN01_Podlage on Podlage 
  ( naziv ) tablespace &indeksi;

/* ------------------------------------------------------------------------------ */
/*			S T A N D A R D I                                    */
/* ------------------------------------------------------------------------------ */

Create Table Standardi
 ( Standard			varchar2( 3 )			not null,
   Naziv			varchar2( 40 )			not null ) tablespace &tabele;

create unique index IN00_Standardi on Standardi
 ( Standard ) tablespace &indeksi;
create index IN01_Standardi on Standardi 
  ( naziv ) tablespace &indeksi;

/* ------------------------------------------------------------------------------ */
/*			V R S T E _ P R E G                                     */
/* ------------------------------------------------------------------------------ */

Create Table Vrste_preg
 ( VrstaPregleda		varchar2( 1 )			not null,
   Naziv			varchar2( 40 )			not null ) tablespace &tabele;

create unique index IN00_Vrste_preg on Vrste_preg
 ( VrstaPregleda ) tablespace &indeksi;
create index IN01_Vrste_preg on Vrste_preg 
  ( naziv ) tablespace &indeksi;

/* ------------------------------------------------------------------------------ */
/*			D I A G N O Z E                                     */
/* ------------------------------------------------------------------------------ */

Create Table Diagnoze
 ( Diagnoza			varchar2( 5 )			not null,
   Naziv			varchar2( 50 )			not null,
   Oproscen			varchar2( 1 )			null ) tablespace &tabele;

create unique index IN00_Diagnoze on Diagnoze
 ( Diagnoza ) tablespace &indeksi;
create index IN01_Diagnoze on Diagnoze 
  ( naziv ) tablespace &indeksi;

/* ------------------------------------------------------------------------------ */
/*			P A K E T I _ P Z Z                                     */
/* ------------------------------------------------------------------------------ */

Create Table Paketi_PZZ
 ( Sif_zav			number( 7 )			null,
   Paket			varchar2( 7 )		not null,
   paket_id		varchar2( 2 )		null    ) tablespace &tabele;

create unique index IN00_Paketi_PZZ on Paketi_PZZ
 ( Sif_zav, Paket ) tablespace &indeksi;
create index IN01_Paketi_PZZ on Paketi_PZZ
  ( Paket ) tablespace &indeksi;


/* --------------------------------------------------------------------------------------------------------------------------- */
/*	        		Skupinazs 	                                                       */
/* --------------------------------------------------------------------------------------------------------------------------- */

Create Table Skupinazs 
 ( Skupina_zs_id		number( 9 )		not null,
   Naziv			varchar2( 50 )	not null   ) tablespace &tabele;

create unique index IN00_Skupinazs on Skupinazs
 ( Skupina_zs_id ) tablespace &indeksi;
create index IN01_Skupinazs on Skupinazs
 ( Naziv ) tablespace &indeksi;

