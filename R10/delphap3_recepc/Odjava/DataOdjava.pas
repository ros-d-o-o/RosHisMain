unit DataOdjava;

interface

uses
  SysUtils, Windows, Variants, Classes, Graphics, Controls, Forms, Dialogs, DB,
  DBGrids, wwidlg, Wwdatsrc, wwDialog, DBClient, wwclient,
  Provider, StrUtils, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, system.Math;

//{$DEFINE HIT_GOST}

type
  { element paketa - odbitek }
  TElPaketa = class
    Kol    : Integer;
    C_SIT  : Double;
    C_VLT  : Double;
    constructor Create(K:Integer; C1,C2:double);
  end;

//type Tklubski_nivo= (Gold,Silver,Platinum);

type
  TRprize = class(TObject)
    TranID:     Integer;
    Naziv:      ShortString;
    Porabljena_obracunska_vrednost: Double;
    stevilo_porabljenih_tock: Double;
    vrsta_stroska: ShortString;
    Likvidator: ShortString;
    stat_nalog: ShortString;
  end;

type
  TAwardi = class(TObject)
    awardi:      array of TRprize;
    st_awardov:  integer;
    napaka:      Boolean;
    koda_napake: ShortString;
    napaka_opis: ShortString;
    zahteva:WideString;
    odgovor:WideString;
    cas_z:TDateTime;
    cas_o:TdateTime;
  end;

type
  Tgost = class(TObject)
    Ime:      ShortString;
    Priimek:  ShortString;
    Stanje_tock: Double;
    C_Stanje: Double;
    Klubski_nivo: ShortString;
    Prepoved: boolean;
    Status:   ShortString;
    Statusopis: ShortString;
    Napaka:   boolean;
    koda_napake: ShortString;
    napaka_opis: ShortString;
    zahteva:WideString;
    odgovor:WideString;
    cas_z:TDateTime;
    cas_o:TdateTime;
  end;

type
  Tstatus = class(TObject)
    Napaka:      Boolean;
    koda_napake: ShortString;
    napaka_opis: WideString;
    zahteva:WideString;
    odgovor:WideString;
    cas_z:TDateTime;
    cas_o:TdateTime;
  end;

type
  TPrize = class(TObject)
    prizeID: ShortString;
    naziv:   ShortString;
    Autosettled: boolean;
    Izdana_obracunska_cena: double;
    Prodajna_cena: double;
  end;

type
  Taward = class(TObject)
    JeStorniran: boolean;
    izkoriscen: boolean;
    CMP_ST_GOSTA: ShortString;
    stevilkaAwarda: ShortString;
    nazivawarda: ShortString;
    prize:  TPrize;
    Izdana_obracunska_cena: double;
    Izdaja_kolicina: double;
    ST_tock: double;
    DAtum_Izdaje: TDAte;
    Izdajatelj: ShortString;
    OPIS:   ShortString;
    vrsta_stroska: ShortString;
    strm:   ShortString;
    likvidator: ShortString;
    Stat_nalog: ShortString;
    Napaka: boolean;
    koda_napake: ShortString;
    napaka_opis: ShortString;
    zahteva:WideString;
    odgovor:WideString;
    cas_z:TDateTime;
    cas_o:TdateTime;
    PRIZE_ID:ShortString;
    constructor Create;
  end;

  Tsettleaward = class(TObject)
    SettlePts:Double;
    SettlePromo1:Double;
    SettlePromo2:Double;
    SettleStubs:Double;
    Napaka:Boolean;
    koda_napake: ShortString;
    napaka_opis:ShortString;
    zahteva:WideString;
    odgovor:WideString;
    cas_z:TDateTime;
    cas_o:TdateTime;
  end;


  TdmOdjava = class(TDataModule)
    dsRacuni_stor: TDataSource;
    dsRacuni_plac: TDataSource;
    ListaRacunov: TwwLookupDialog;
    ListaGostov: TwwLookupDialog;
    ListaZasedenihSob: TwwLookupDialog;
    dsRacuni: TDataSource;
    sqlPovezane_prij: TFDQuery;
    sqlPrijave_v_sobi: TFDQuery;
    sqlPrijave_v_sobiPRIJAVA_ID: TFloatField;
    sqlStorVRacunu: TFDQuery;
    sqlStorVRacunuVRSTA_STORITVE: TFloatField;
    sqlStorVRacunuSTORITEV_ID: TFloatField;
    sqlStorVRacunuKOLICINA: TFloatField;
    sqlStorVRacunuCENA_SIT: TFloatField;
    sqlPrijave_v_skupini: TFDQuery;
    sqlPrijave_v_skupiniPRIJAVA_ID: TFloatField;
    wsqlRacuni: TFDQuery;
    wsqlRacuniRACUN_ID: TFloatField;
    wsqlRacuniRACUN_ZAP: TFloatField;
    wsqlRacuniPRIJAVA_ID: TFloatField;
    wsqlRacuniDATUM_RACUNA: TDateTimeField;
    wsqlRacuniSTATUS: TFloatField;
    wsqlRacuniHOTEL_PROST: TFloatField;
    wsqlRacuniOpis_zapored: TStringField;
    wsqlRacuniImeGosta: TStringField;
    wsqlRacuniOpis_status: TStringField;
    wsqlRacuniOpis_vrsta: TStringField;
    wsqlRacuniGOST_ID: TFloatField;
    sqlStorRacuna: TFDQuery;
    sqlStorRacunaVRSTA_STORITVE: TFloatField;
    sqlStorRacunaSTORITEV_ID: TFloatField;
    sqlStorRacunaKOLICINA: TFloatField;
    sqlStorRacunaCENA_SIT: TFloatField;
    sqlStorRacunaCENA_TAKSE: TFloatField;
    sqlStorRacunaPOZICIJA: TFloatField;
    sqlAutoOdjava: TFDQuery;
    sqlAutoOdjavaPRIJAVA_ID: TFloatField;
    sqlAutoOdjavaRACUN_ID: TFloatField;
    sqlAutoOdjavaDolg: TFloatField;
    sqlPrijava: TFDQuery;
    sqlPrijavaVRSTA_STORITVE: TFloatField;
    sqlPrijavaPRIJAVLJEN: TStringField;
    sqlPrijavaSTATUS: TStringField;
    sqlPrijavaNAC_OBR_STORITEV: TFloatField;
    sqlPrijavaDAT_ZAC: TDateTimeField;
    sqlPrijavaDAT_KON: TDateTimeField;
    sqlPrijavaCENA_SIT: TFloatField;
    sqlPrijavaKOLICINA: TFloatField;
    sqlPrijavaCENA_VLT: TFloatField;
    sqlPrijavaVALUTA_ID: TFloatField;
    sqlRacun: TFDQuery;
    sqlRacunRACUN_ID: TFloatField;
    sqlRacunDATUM_RACUNA: TDateTimeField;
    sqlRacunZNESEK_RACUNA: TFloatField;
    sqlRacunDOLG_RACUNA: TFloatField;
    sqlRacunVR_PROC_POPUST_1: TFloatField;
    sqlRacunVR_PROC_POPUST_2: TFloatField;
    sqlRacunVR_PROC_POPUST_3: TFloatField;
    sqlRacunVR_PROC_POPUST_4: TFloatField;
    sqlRacunZNESEK_POPUST_1: TFloatField;
    sqlRacunZNESEK_POPUST_2: TFloatField;
    sqlRacunZNESEK_POPUST_3: TFloatField;
    sqlRacunZNESEK_POPUST_4: TFloatField;
    wsqlGosti: TFDQuery;
    wsqlGostiPrijavaGosta: TStringField;
    wsqlGostiGOST_ID: TFloatField;
    wsqlGostiTIP_GOST: TStringField;
    wsqlGostiSTALNOST: TStringField;
    wsqlGostiNAZIV: TStringField;
    wsqlGostiSPOL: TStringField;
    wsqlGostiDAT_ROJSTVA: TDateTimeField;
    wsqlGostiEMSO: TStringField;
    wsqlGostiKRAJ_ROJSTVA: TStringField;
    wsqlGostiNAS_ULICA: TStringField;
    wsqlGostiNAS_POSTA: TStringField;
    wsqlGostiNAS_KRAJ: TStringField;
    wsqlGostiOBCINA_ID: TFloatField;
    wsqlGostiDRZAVA_ID: TFloatField;
    wsqlGostiPODJETJE: TStringField;
    wsqlGostiPOKLIC_ID: TStringField;
    wsqlGostiDEJAVNOST_ID: TStringField;
    wsqlGostiSTOPNJA_IZOB: TFloatField;
    wsqlGostiSTAN: TFloatField;
    wsqlGostiTIP_OS_DOK: TStringField;
    wsqlGostiID_OS_DOK: TStringField;
    wsqlGostiIZD_OS_DOK: TStringField;
    wsqlGostiDAT_IZD_OS_DOK: TDateTimeField;
    wsqlGostiDAT_VELJ_OS_DOK: TDateTimeField;
    wsqlGostiSPOROCILA: TStringField;
    wsqlGostiINTERES: TFloatField;
    wsqlGostiOPOMBA: TStringField;
    wsqlGostiSTEVILO_BIVANJ: TFloatField;
    wsqlGostiTEL: TStringField;
    wsqlGostiFAX: TStringField;
    wsqlGostiEMAIL: TStringField;
    wsqlGostiOZNAKADRZAVE: TStringField;
    wsqlGostiSKUPINAGOSTA: TStringField;
    wsqlGostiOBRAT_ID: TFloatField;
    wsqlGostiPRIJAVA_ID: TFloatField;
    wsqlGostiPRIJAVLJEN: TStringField;
    wsqlGostiObratGosta: TStringField;
    wsqlRacuniImeSkupine: TStringField;
    wsqlRacuniPARTNER_ID: TFloatField;
    wsqlRacuniNAZIV_GOST: TStringField;
    sqlPrijavaOBLIKA_STORITVE: TFloatField;
    sqlAkontacija: TFDQuery;
    sqlRezerv_popusti: TFDQuery;
    sqlNePrijave_v_sobi: TFDQuery;
    sqlNePrijave_v_sobiNAZIV: TStringField;
    sqlNePrijave_v_sobiSOBA: TStringField;
    sqlNePrijave_v_sobiPRIHOD: TDateTimeField;
    sqlNePrijave_v_sobiODHOD: TDateTimeField;
    sqlNePrijave_v_sobiPRIJAVLEN: TStringField;
    sqlNePrijave_v_sobiPRIJAVA_ID: TFloatField;
    sqlNePrijave_v_sobiGOST_ID: TFloatField;
    sqlNePrijave_v_sobiCNT: TFloatField;
    sqlAutoOdjAgenc: TFDQuery;
    sqlAutoOdjAgencPRIJAVA_ID: TFloatField;
    sqlAutoOdjAgencREZERVACIJA_ID: TFloatField;
    sqlAutoOdjAgencSKUPINA_ID: TFloatField;
    sqlAutoOdjAgencDOKUMENT: TStringField;
    sqlAutoOdjAgencRACUN_ID: TFloatField;
    sqlAutoOdjAgencPLACILO_ID: TFloatField;
    sqlPrijave_v_skupiniDAT_PRI: TDateTimeField;
    sqlPrijave_v_skupiniDAT_ODH: TDateTimeField;
    wtblPopusti: TFDQuery;
    wtblPopustiPOPUST_ID: TFloatField;
    wtblPopustiNAZIV: TStringField;
    wtblPopustiODSTOTEK: TFloatField;
    wtblPopustiSTATUS: TStringField;
    tblP_tip: TFDQuery;
    sqlLomljenCenik: TFDQuery;
    sqlLomljenCenikCENIK_AI: TFloatField;
    sqlLomljenCenikDAT_VELJ_OD: TDateTimeField;
    sqlLomljenCenikCENA: TFloatField;
    tblRacuni_stor: TFDQuery;
    tblRacuni_storRACUN_ID: TFloatField;
    tblRacuni_storRACUN_ZAP: TFloatField;
    tblRacuni_storSTATUS: TFloatField;
    tblRacuni_storVRSTA_STORITVE: TFloatField;
    tblRacuni_storSTORITEV_ID: TFloatField;
    tblRacuni_storCENA_SIT: TFloatField;
    tblRacuni_storCENA_VLT: TFloatField;
    tblRacuni_storKOLICINA: TFloatField;
    tblRacuni_storVALUTA_ID: TFloatField;
    tblRacuni_storCENA_TAKSE: TFloatField;
    tblRacuni_storOBRAT_ID: TFloatField;
    tblRacuni_storPOZICIJA: TFloatField;
    tblRacuni_storTIP_PLACILO_ID: TFloatField;
    tblRacuni_storNazivStoritve: TStringField;
    tblRacuni_storZnesekStoritve: TFloatField;
    tblRacuni_storZnesekStor_VLT: TFloatField;
    tblRacuni_storTARIFA_ID: TFloatField;
    tblRacuni_storDAVEK_PROC: TFloatField;
    tblRacuni_storVREDNOST_POPUSTA: TFloatField;
    tblRacuni_storCENIK_AI: TFloatField;
    tblRacuni_storDATUM: TDateTimeField;
    tblPrijave: TFDQuery;
    tblPrijaveOBRAT_ID: TFloatField;
    tblPrijavePRIJAVA_ID: TFloatField;
    tblPrijaveGOST_ID: TFloatField;
    tblPrijaveSKUPINA_ID: TFloatField;
    tblPrijaveTIP_GOST_ID: TFloatField;
    tblPrijaveREZERVACIJA_ID: TFloatField;
    tblPrijavePOSTAVKA_ID: TFloatField;
    tblPrijaveDAT_PRI: TDateTimeField;
    tblPrijaveDAT_ODH: TDateTimeField;
    tblPrijaveTIP_OBROK_P: TStringField;
    tblPrijaveTIP_OBROK_O: TStringField;
    tblPrijaveALI_ZASEDA_LEZ: TStringField;
    tblPrijaveOSEBA_ID: TFloatField;
    tblPrijavePRIJAVLJEN: TStringField;
    tblPrijaveFIKSNA_CENA: TStringField;
    tblPrijaveTIP_PROGRAM_ID: TFloatField;
    tblPrijaveOPOMBA: TStringField;
    tblPrijave_gib: TFDQuery;
    tblPrijave_gibPRIJAVA_ID: TFloatField;
    tblPrijave_gibPREMESTITEV_ID: TFloatField;
    tblPrijave_gibOBRAT_ID: TFloatField;
    tblPrijave_gibVRSTA_PROSTORA: TFloatField;
    tblPrijave_gibTIP_PROSTOR_ID: TFloatField;
    tblPrijave_gibPROSTOR_ID: TFloatField;
    tblPrijave_gibSTATUS: TStringField;
    tblPrijave_gibDAT_ZAC: TDateTimeField;
    tblPrijave_gibDAT_KON: TDateTimeField;
    tblPrijave_gibVRSTA_STORITVE: TFloatField;
    tblPrijave_gibSTORITEV_ID: TFloatField;
    tblPrijave_gibCENIK_AI: TFloatField;
    tblPrijave_gibCENA_SIT: TFloatField;
    tblPrijave_gibCENA_VLT: TFloatField;
    tblPrijave_gibJEZIKOVNA_SKUPINA: TFloatField;
    tblPrijave_gibVALUTA_ID: TFloatField;
    tblPrijave_gibPOPUST_ID: TFloatField;
    tblPrijave_gibPOPUST_ODS: TFloatField;
    tblPrijave_gibAG_POPUST_ID: TFloatField;
    tblPrijave_gibAG_POPUST_ODS: TFloatField;
    tblPrijave_gibDAT_PLACILO: TDateTimeField;
    tblPrijave_gibPRIJAVLJEN: TStringField;
    tblPrijave_gibKOLICINA: TFloatField;
    tblPrijave_gibIZPIS_DANE: TFloatField;
    tblPrijave_gibNAC_OBR_STORITEV: TFloatField;
    tblPrijave_gibRACUN_ID_PLACILO: TFloatField;
    tblPrijave_gibRACUN_ZAP_PLACILO: TFloatField;
    tblPrijave_gibPOGODBA_ID: TFloatField;
    tblPrijave_gibOSEBA_ID: TFloatField;
    tblPrijave_gibOBLIKA_STORITVE: TFloatField;
    tblPrijave_gibOBROKI: TStringField;
    wtblTip_placil: TFDQuery;
    wstblProstori: TFDQuery;
    wstblProstoriPROSTOR_ID: TFloatField;
    wstblProstoriNazivTipa: TStringField;
    wstblProstoriStevGostov: TIntegerField;
    wstblProstoriImeGosta: TStringField;
    wstblProstoriImeSkupine: TStringField;
    wstblProstoriSTATUS_PROSTOR: TFloatField;
    wstblProstoriTIP_PROSTOR_ID: TFloatField;
    wstblProstoriOBRAT_ID: TFloatField;
    wstblProstoriVRSTA_PROSTORA: TFloatField;
    wstblProstoriNADSTROPJE: TFloatField;
    wstblProstoriOPIS_LEGE: TStringField;
    wstblProstoriOPREMA: TStringField;
    wstblProstoriBIVANJE: TFloatField;
    wstblProstoriTEL: TFloatField;
    wstblProstoriKAPACITETA: TFloatField;
    sqlStorRacunaPOPUST_VRSTA: TStringField;
    tblRacuni_plac: TFDQuery;
    tblRacuni_placRACUN_ID: TFloatField;
    tblRacuni_placRACUN_ZAP: TFloatField;
    tblRacuni_placPOZICIJA: TFloatField;
    tblRacuni_placTIP_PLACILO_ID: TFloatField;
    tblRacuni_placPARTNER_ID: TFloatField;
    tblRacuni_placSTEVILKA: TStringField;
    tblRacuni_placZNESEK: TFloatField;
    tblRacuni_placNETO_ZNESEK: TFloatField;
    tblRacuni_placPROVIZIJA: TFloatField;
    tblRacuni_placSTATUS: TFloatField;
    tblRacuni_placDATUM_PLAC: TDateTimeField;
    tblRacuni_placOBRAT_ID: TFloatField;
    tblRacuni_placOSEBA_ID: TFloatField;
    tblRacuni_placREZERVACIJA_ID: TFloatField;
    tblRacuni_placDEVIZNI_ZNESEK: TFloatField;
    tblRacuni_placVALUTA_ID: TFloatField;
    tblRacuni_placDATUM_UPDATE: TDateTimeField;
    tblRacuni_placNazivPlacila: TStringField;
    tblRacuni_placNazivPartnerja: TStringField;
    tblRacuni_placOznakaValute: TStringField;
    tblRacuni_placPopust_id: TIntegerField;
    tblRacuni_placSTEVILKA_RACUNA_EMA: TFloatField;
    tblRacuni_placDEVIZNI_NETO_ZNESEK: TFloatField;
    tblRacuni_placDatumObroka: TDateField;
    tblRacuni_storVEZA_ID: TFloatField;
    tblPrijave_gibRECEPTOR_ID: TFloatField;
    tblRacuni_storSTR_MESTO_ID: TFloatField;
    sqlStorRacunaNI_POPUST: TFloatField;
    tblRacuni_storStrMesto: TStringField;
    tblRacuni_placPREJEMEK: TFloatField;
    sqlStorRacunaVREDNOST: TFloatField;
    tblRacuni_placTECAJ: TFloatField;
    sqlTaksa: TFDQuery;
    sqlTaksaSTORITEV_ID: TFloatField;
    sqlTaksaLETO_OD: TFloatField;
    sqlTaksaLETO_DO: TFloatField;
    sqlTaksaCENASTORITVE: TFloatField;
    sqlTaksaOPROSCEN: TFloatField;
    sqlSR_MsSql: TFDQuery;
    tblRacuni_storBON_ID: TStringField;
    tblRacuni_pom: TFDQuery;
    tblRacuni_pomRACUN_ID: TFloatField;
    tblRacuni_pomRACUN_ZAP: TFloatField;
    tblRacuni_pomHOTEL_PROST: TFloatField;
    tblRacuni_pomSTATUS: TFloatField;
    tblRacuni_pomPRIJAVA_ID: TFloatField;
    tblRacuni_pomGOST_ID: TFloatField;
    tblRacuni_pomOBRAT_ID: TFloatField;
    tblRacuni_pomOSEBA_ID: TFloatField;
    tblRacuni_pomDATUM_OD: TDateTimeField;
    tblRacuni_pomDATUM_DO: TDateTimeField;
    tblRacuni_pomDATUM_RACUNA: TDateTimeField;
    tblRacuni_pomPOPUST_ID_1: TFloatField;
    tblRacuni_pomPROC_POPUST_1: TFloatField;
    tblRacuni_pomVR_PROC_POPUST_1: TFloatField;
    tblRacuni_pomZNESEK_POPUST_1: TFloatField;
    tblRacuni_pomPOPUST_ID_2: TFloatField;
    tblRacuni_pomPROC_POPUST_2: TFloatField;
    tblRacuni_pomVR_PROC_POPUST_2: TFloatField;
    tblRacuni_pomZNESEK_POPUST_2: TFloatField;
    tblRacuni_pomPOPUST_ID_3: TFloatField;
    tblRacuni_pomPROC_POPUST_3: TFloatField;
    tblRacuni_pomVR_PROC_POPUST_3: TFloatField;
    tblRacuni_pomZNESEK_POPUST_3: TFloatField;
    tblRacuni_pomPOPUST_ID_4: TFloatField;
    tblRacuni_pomPROC_POPUST_4: TFloatField;
    tblRacuni_pomVR_PROC_POPUST_4: TFloatField;
    tblRacuni_pomZNESEK_POPUST_4: TFloatField;
    tblRacuni_pomVRED_DAJATEV: TFloatField;
    tblRacuni_pomSTARI_DOLG: TFloatField;
    tblRacuni_pomDOLG_RACUNA: TFloatField;
    tblRacuni_pomZNESEK_RACUNA: TFloatField;
    tblRacuni_pomTIP_PLACILO_ID: TFloatField;
    tblRacuni_pomPARTNER_ID: TFloatField;
    tblRacuni_pomSKUPINA_ID: TFloatField;
    tblRacuni_pomOPOMBA: TStringField;
    tblRacuni_pomDOKUMENT_ID: TStringField;
    tblRacuni_pomNOSILEC_ID: TFloatField;
    tblRacuni_pomROK_PLACILA: TFloatField;
    tblRacuni_placRCP_PLACILO_ID: TFloatField;
    tblRacuni_placVRSTA_REKLAME: TFloatField;
    tblRacuni_placSTR_MESTO: TFloatField;
    tblRacuni_placLIKVIDATOR: TFloatField;
    tblRacuni_placSTAT_NALOG: TFloatField;
    tblRacuni_placNazivVrstaReklame: TStringField;
    tblRacuni_placNazivStrMesto: TStringField;
    tblRacuni_placNazivLikvidator: TStringField;
    tblRacuni_placNazivStatNalog: TStringField;
    tblP_obr: TFDQuery;
    tblRacuni_placPOGODBA_ID: TFloatField;
    sqlAutoPavsal: TFDQuery;
    sqlAutoPavsalPOGODBA_ID: TFloatField;
    sqlAutoPavsalPARTNER_ID: TFloatField;
    sqlAutoPavsalNAZIV: TStringField;
    sqlAutoPavsalDAT_VELJ_OD: TDateTimeField;
    sqlAutoPavsalDAT_VELJ_DO: TDateTimeField;
    sqlAutoPavsalZNESEK: TFloatField;
    sqlAutoPavsalNAC_OBR: TFloatField;
    sqlAutoPavsalINTERVAL_OBR: TFloatField;
    sqlAutoPavsalPROSTOR_ID: TFloatField;
    tblRacuni_storCENA_ORG: TFloatField;
    tblPrijaveDATUM_SPREMEMBE: TDateTimeField;
    tblPrijaveDATUM_ODHODA: TDateTimeField;
    sqlStorVRacunuBON_ID: TStringField;
    sqlPremest_obr: TFDQuery;
    sqlPremest_obrPRIJAVA_ID: TFloatField;
    sqlPremest_obrPREMESTITEV_ID: TFloatField;
    sqlPremest_obrVRSTA_STORITVE: TFloatField;
    sqlPremest_obrSTORITEV_ID: TFloatField;
    sqlPremest_obrCENIK_AI: TFloatField;
    sqlPremest_obrCENA_SIT: TFloatField;
    sqlPremest_obrCENA_VLT: TFloatField;
    sqlPremest_obrPOPUST_ODS: TFloatField;
    sqlPremest_obrVALUTA_ID: TFloatField;
    sqlPremest_obrKOLICINA: TFloatField;
    sqlPremest_obrDAT_ZAC: TDateTimeField;
    sqlPremest_obrDAT_KON: TDateTimeField;
    sqlPremest_obrSTATUS: TStringField;
    sqlPremest_obrPRIJAVLJEN: TStringField;
    sqlPremest_obrOBLIKA_STORITVE: TFloatField;
    sqlPremest_obrIZPIS_DANE: TFloatField;
    sqlPremest_obrNAC_OBR_STORITEV: TFloatField;
    sqlPremest_obrRACUN_ID_PLACILO: TFloatField;
    sqlPremest_obrRACUN_ZAP_PLACILO: TFloatField;
    sqlPremest_obrOSEBA_ID: TFloatField;
    tblRacuni_storDRZAVA_ID: TFloatField;
    tblRacuni_storTIP_GOST_ID: TFloatField;
    tblRacuni_storTIP_PROGRAM_ID: TFloatField;
    tblRacuni_storTIP_PK_ID: TFloatField;
    sqlStorVRacunuWLAN_ID: TFloatField;
    tblPrijavePLACILO_ID: TFloatField;
    sql_Kor_CRM: TFDQuery;
    sql_Kor_CRMRACUN_ID: TFloatField;
    sql_Kor_CRMRACUN_ZAP: TFloatField;
    sql_Kor_CRMPOZICIJA: TFloatField;
    sql_Kor_CRMVRSTA_STORITVE: TFloatField;
    sql_Kor_CRMSTORITEV_ID: TFloatField;
    sql_Kor_CRMCENA_SIT: TFloatField;
    sql_Kor_CRMKOLICINA: TFloatField;
    sql_Kor_CRMVREDNOST_POPUSTA: TFloatField;
    sql_Kor_CRMCENIK_AI: TFloatField;
    sql_Kor_CRMVALUTA_ID: TFloatField;
    sql_Kor_CRMCENA_CRM: TFloatField;
    tblRacuni_storVRED_CRM: TFloatField;
    tblRacuni_storKORISTI_CRM: TFloatField;
    tblRacuni_storCENA_CRM: TFloatField;
    sqlPremest_obrPOGODBA_ID: TFloatField;
    sqlPremest_obrRECEPTOR_ID: TFloatField;
    sqlZdrPaket: TFDQuery;
    sqlZdrPaketVRSTA_STORITVE: TFloatField;
    sqlZdrPaketSTORITEV_ID: TFloatField;
    sqlZdrPaketTARIFA_ID: TFloatField;
    sqlZdrPaketCENA: TFloatField;
    sqlZdrPaketDAVEK_PROC: TFloatField;
    sqlZ_P_osn: TFDQuery;
    sqlD_P_osn: TFDQuery;
    sqlSR_PaketBiv: TFDQuery;
    sqlSR_MsS_PaketBiv: TFDQuery;
    tblRacuni_placZNESEK_1: TFloatField;
    tblRacuni_placMetoda: TIntegerField;
    sqlStorRacunaVREDNOSTALL: TFloatField;
    sqlSR_SM5: TFDQuery;
    sqlStorRacunaVREDNOSTSM5: TFloatField;
    sqlStorRacunaINTERNI_POPUST_L: TStringField;
    tblRacuni_placCMP_GOST_ID: TFloatField;
    sqlSlikaGosta: TFDQuery;
    sqlSlikaGostaSLIKA_OSEBE: TBlobField;
    dsSlikaGosta: TDataSource;
    tblRacuni_storWLAN_ID: TFloatField;
    tblRacuni_placRACUN_AVANSI_ID: TFloatField;
    tblRacuni_placF_PLAC: TStringField;
    sqlTockeSM5_osn: TFDQuery;
    sqlTockeSM5: TFDQuery;
    sqlStorRacunaVREDNOSTSM5_ID: TFloatField;
    sqlStorRacunaPLACBU: TFloatField;
    sqlStorRacunaPOP_BU: TFloatField;
    sqlStorRacunaPLACBU_ALL: TFloatField;
    tblRacuni_placNazivAkcije: TStringField;
    tblRacuni_storPRIJAVA_ID: TFloatField;
    sqlPrijave_v_sobi_ZaOdjavo: TFDQuery;
    sqlStor_prize_osn: TFDQuery;
    sqlStor_prize: TFDQuery;
    tblRacuni: TFDQuery;
    tblRacuniRACUN_ID: TFloatField;
    tblRacuniRACUN_ZAP: TFloatField;
    tblRacuniSTATUS: TFloatField;
    tblRacuniHOTEL_PROST: TFloatField;
    tblRacuniPRIJAVA_ID: TFloatField;
    tblRacuniGOST_ID: TFloatField;
    tblRacuniOBRAT_ID: TFloatField;
    tblRacuniOSEBA_ID: TFloatField;
    tblRacuniDATUM_OD: TDateTimeField;
    tblRacuniDATUM_DO: TDateTimeField;
    tblRacuniDATUM_RACUNA: TDateTimeField;
    tblRacuniPOPUST_ID_1: TFloatField;
    tblRacuniPROC_POPUST_1: TFloatField;
    tblRacuniVR_PROC_POPUST_1: TFloatField;
    tblRacuniZNESEK_POPUST_1: TFloatField;
    tblRacuniPOPUST_ID_2: TFloatField;
    tblRacuniPROC_POPUST_2: TFloatField;
    tblRacuniVR_PROC_POPUST_2: TFloatField;
    tblRacuniZNESEK_POPUST_2: TFloatField;
    tblRacuniPOPUST_ID_3: TFloatField;
    tblRacuniPROC_POPUST_3: TFloatField;
    tblRacuniVR_PROC_POPUST_3: TFloatField;
    tblRacuniZNESEK_POPUST_3: TFloatField;
    tblRacuniPOPUST_ID_4: TFloatField;
    tblRacuniPROC_POPUST_4: TFloatField;
    tblRacuniVR_PROC_POPUST_4: TFloatField;
    tblRacuniZNESEK_POPUST_4: TFloatField;
    tblRacuniVRED_DAJATEV: TFloatField;
    tblRacuniSTARI_DOLG: TFloatField;
    tblRacuniDOLG_RACUNA: TFloatField;
    tblRacuniZNESEK_RACUNA: TFloatField;
    tblRacuniTIP_PLACILO_ID: TFloatField;
    tblRacuniImeGosta: TStringField;
    tblRacuniSobaGosta: TFloatField;
    tblRacuniPlacano: TFloatField;
    tblRacuniSkupajStoritve: TFloatField;
    tblRacuniVmesZn_Pop_1: TFloatField;
    tblRacuniVmesZn_Pop_2: TFloatField;
    tblRacuniVmesZn_Pop_3: TFloatField;
    tblRacuniVmesZn_Pop_4: TFloatField;
    tblRacuniNazivPopusta_1: TStringField;
    tblRacuniNazivPopusta_2: TStringField;
    tblRacuniNazivPopusta_3: TStringField;
    tblRacuniNazivPopusta_4: TStringField;
    tblRacuniStatusPopusta_1: TIntegerField;
    tblRacuniStatusPopusta_2: TIntegerField;
    tblRacuniStatusPopusta_3: TIntegerField;
    tblRacuniStatusPopusta_4: TIntegerField;
    tblRacuniBivaOd: TDateTimeField;
    tblRacuniBivaDo: TDateTimeField;
    tblRacuniJezikovnaSkupina: TIntegerField;
    tblRacuniValutaObracuna: TIntegerField;
    tblRacuniOpisRac_Dob: TStringField;
    tblRacuniOpisGosta: TStringField;
    tblRacuniPARTNER_ID: TFloatField;
    tblRacuniImeSkupine: TStringField;
    tblRacuniOpombaGosta: TStringField;
    tblRacuniDAVCNASTEVILKA: TFloatField;
    tblRacuniNAZIV_PARTNER: TStringField;
    tblRacuniNASLOV_PARTNER: TStringField;
    tblRacuniKRAJ_PARTNER: TStringField;
    tblRacuniNAZIV_GOST: TStringField;
    tblRacuniSKUPINA_ID: TFloatField;
    tblRacuniTipGosta: TIntegerField;
    tblRacuniOPOMBA: TStringField;
    tblRacuniDOKUMENT_ID: TStringField;
    tblRacuniTipPrograma: TIntegerField;
    tblRacuniDAVCNAST: TStringField;
    tblRacuniNOSILEC_ID: TFloatField;
    tblRacuniROK_PLACILA: TFloatField;
    tblRacuniVRSTA: TStringField;
    tblRacuniDATUM_DDV: TDateTimeField;
    tblRacuniDATUM_OD_IZP: TDateTimeField;
    tblRacuniDATUM_DO_IZP: TDateTimeField;
    tblRacuniPROSTOR_ID: TFloatField;
    tblRacuniCRM_ID: TStringField;
    tblRacuniVRSTA_PROMETA_ID: TFloatField;
    tblRacuniProdajniKanal: TIntegerField;
    tblRacuniDrzava: TIntegerField;
    tblRacuniJeCRM: TIntegerField;
    tblRacuniCrmRazred: TIntegerField;
    tblRacuniJEZIK_SK: TFloatField;
    tblRacuniF_POS_ID: TFloatField;
    tblRacuniF_OZNAKA_DU: TStringField;
    tblRacuniF_POSLOVNI_PROSTOR_ID: TFloatField;
    tblRacuniF_PODPIS: TStringField;
    tblRacuniF_STEVILKA_RACUNA: TFloatField;
    tblRacuniLYONESS_ID: TStringField;
    tblRacuniF_DATUMIZDAJE_VKR: TDateTimeField;
    tblRacuniF_STEVILKA_VKR: TStringField;
    tblRacuniF_SET_VKR: TStringField;
    tblRacuniF_SERIAL_VKR: TStringField;
    tblRacuniFISKALIZACIJA: TFloatField;
    tblRacuniSTORNO_RACUN_ID: TFloatField;
    tblRacuniSTORNO_RACUN_ZAP: TFloatField;
    tblRacuniCMP_TOCKE: TFloatField;
    tblRacuni_placTRAN_ID: TFloatField;
    sqlSR_TockeCRM: TFDQuery;
    FloatField1: TFloatField;
    FloatField2: TFloatField;
    FloatField3: TFloatField;
    FloatField4: TFloatField;
    FloatField5: TFloatField;
    FloatField6: TFloatField;
    StringField1: TStringField;
    FloatField7: TFloatField;
    FloatField8: TFloatField;
    FloatField9: TFloatField;
    FloatField10: TFloatField;
    StringField2: TStringField;
    FloatField11: TFloatField;
    FloatField12: TFloatField;
    FloatField13: TFloatField;
    FloatField14: TFloatField;
    tblRacuniF_STATUS: TStringField;
    tblRacuniF_VEZA: TStringField;
    tblRacuniF_AI: TFloatField;
    tblRacuniSTKOPIJ: TFloatField;
    tblPrijave_gibWLAN_ID: TFloatField;
    tblRacuni_storIZPIS_DANE: TFloatField;
    tblRacuni_storHK_RACUN_ID: TFloatField;
    tblRacuni_storOBLIKA_STORITVE: TFloatField;
    tblRacuni_storVREDNOST_POPUSTA_1: TFloatField;
    tblPrijaveDATUM_PRIHODA: TDateTimeField;
    tblPrijaveZAPORED_DT_ID: TFloatField;
    tblPrijaveTIP_PK_ID: TFloatField;
    tblPrijaveSTOP_PAY_TV: TStringField;
    tblPrijaveSTOP_VIEW_BILL: TStringField;
    tblPrijavePRIPADNOST: TStringField;
    tblPrijaveNOSILEC_ID: TFloatField;
    tblPrijaveKK_1: TStringField;
    tblPrijaveKK_2: TStringField;
    tblPrijaveKK_VELJ: TStringField;
    tblPrijavePOGODBA_ID: TFloatField;
    tblRacuni_placF_STATUS: TStringField;
    tblRacuni_placF_VEZA: TStringField;
    tblRacuni_placCMP_GOST_NAZIV: TStringField;
    tblRacuni_placCMP_VR_AWARD: TFloatField;
    tblRacuni_placCMP_TOCKE: TFloatField;
    tblRacuni_placPRIZE_ID: TStringField;
    tblRacuni_placM_REF: TStringField;
    tblRacuniTUJA_SIFRA: TStringField;
    sqlNeplacDS: TFDQuery;
    dsNeplacDS: TDataSource;
    sqlNeplacDSPRIJAVA_ID: TFloatField;
    sqlNeplacDSNAZIV: TStringField;
    sqlNeplacDSPROSTOR_ID: TFloatField;
    sqlNeplacDS_ms: TFDQuery;
    SQLEMA: TFDQuery;
    sqlPremest_obrPAKET_DS: TFloatField;
    sqlPremest_obrKUHINJA_ID: TFloatField;
    sqlPremest_obrKUHINJA_ID_K: TFloatField;
    sqlPremest_obrKUHINJA_ID_V: TFloatField;
    sqlRazbijPaket: TFDQuery;
    sqlRazbijPaketN: TFloatField;
    sqlRazbijPaketTARIFA_B: TFloatField;
    sqlRazbijPaketKOL_PAKET: TFloatField;
    sqlRazbijPaketVRSTA_STORITVE: TFloatField;
    sqlRazbijPaketSTORITEV_ID: TFloatField;
    sqlRazbijPaketKOLICINA: TFloatField;
    sqlRazbijPaketPER_STAY: TFloatField;
    sqlRazbijPaketCENA: TFloatField;
    sqlRazbijPaketTARIFA_ID: TFloatField;
    sqlRazbijPaketX: TFloatField;
    tblRS_org: TFDQuery;
    tblRS_sint: TFDQuery;
    tblGostiTB1: TFDMemTable;
    StringField3: TStringField;
    StringField4: TStringField;
    StringField5: TStringField;
    CurrencyField1: TCurrencyField;
    CurrencyField2: TCurrencyField;
    StringField6: TStringField;
    BooleanField1: TBooleanField;
    IntegerField1: TIntegerField;
    FloatField15: TFloatField;
    IntegerField2: TIntegerField;
    tblGostiTB1DatOd: TDateField;
    tblGostiTB1DatDo: TDateField;
    tblGostiTB1master_id: TIntegerField;
    tblGostiTB2: TFDMemTable;
    StringField7: TStringField;
    StringField8: TStringField;
    StringField9: TStringField;
    CurrencyField3: TCurrencyField;
    CurrencyField4: TCurrencyField;
    StringField10: TStringField;
    BooleanField2: TBooleanField;
    IntegerField3: TIntegerField;
    FloatField16: TFloatField;
    IntegerField4: TIntegerField;
    tblGostiTB2DatOd: TDateField;
    tblGostiTB2DatDo: TDateField;
    tblGostiTB2master_id: TIntegerField;
    dsGostiTB: TDataSource;
    tblGostiTB1Vr_TB21: TCurrencyField;
    tblGostiTB1znesek21: TCurrencyField;
    tblGostiTB1docnumber21: TStringField;
    tblGostiTB2Vr_TB21: TCurrencyField;
    tblGostiTB2znesek21: TCurrencyField;
    tblGostiTB2docnumber21: TStringField;
    tblRacuniOpisH_P: TStringField;
    tblRacuniCRM_TOCKE: TFloatField;
    tblRacuniCRM_KORISTI: TFloatField;
    tblRacuniCRM_STANJE: TFloatField;
    tblP_obr_save: TFDQuery;
    sqlRazbijPaket_org: TFDQuery;
    tblRacuniCRM_DELITEV_TOCK: TFloatField;
    sqlRazbijPaketPAKET: TFloatField;
    sqlRazbijPaketIZPIS_DANE: TFloatField;
    tblRacuniN_DATUMURA: TDateTimeField;
    tblRacuniN_ZNESEK: TFloatField;
    tblRacuniN_PLACILO: TStringField;
    tblRacuniN_POTRDITEV: TStringField;
    tblRacuni_placNAPITNINA: TFloatField;
    procedure DataModuleCreate(Sender: TObject);
    procedure tblRacuniCalcFields(DataSet: TDataSet);
    procedure wstblProstoriCalcFields(DataSet: TDataSet);
    procedure ListaRacunovInitDialog(Dialog: TwwLookupDlg);
    procedure ListaZasedenihSobInitDialog(Dialog: TwwLookupDlg);
    procedure IzracunajSkupajStoritve;
    procedure IzracunajSkupajPlacila;
    procedure IzracunVrednostiPopusta;
    procedure DolociZnesekSkupajRacuna;
    function VrednostTock(status : integer) : Double;
    function DiskontVrednost : Double;
    procedure tblRacuniPostError(DataSet: TDataSet; E: EDatabaseError;
      var Action: TDataAction);
    procedure tblRacuniNewRecord(DataSet: TDataSet);
    procedure ListaGostovInitDialog(Dialog: TwwLookupDlg);
    procedure wsqlRacuniCalcFields(DataSet: TDataSet);
    procedure sqlAutoOdjavaCalcFields(DataSet: TDataSet);
    procedure wsqlGostiCalcFields(DataSet: TDataSet);
    procedure tblRacuni_storCalcFields(DataSet: TDataSet);
    procedure tblRacuni_placCalcFields(DataSet: TDataSet);
    procedure tblRacuni_placBeforeCancel(DataSet: TDataSet);
    procedure tblRacuni_placBeforeDelete(DataSet: TDataSet);
    procedure tblRacuniBeforePost(DataSet: TDataSet);
    procedure tblGostiTBNewRecord(DataSet: TDataSet);
  private
    { private declarations }
    FTekociObrat : Integer;
    Oblika : integer;
  public
    { public declarations }
    TekocaOseba : LongInt;
    ImeTekoceOsebe : String;
    SeznamObratov : TStringList;
    Kartica_str : string;

    DatumUraObracuna : TDateTime;
    Hotelski_prosti : LongInt;  { 0-hotelski racun; 1-prosti racun; 2-zunanji }
    AutoInfoRacun,PosameznaStoritev, BlokadaNPL : boolean;
    PrviRacun,PrvicDeljeni : boolean;
    Pavsal, Predplacilo : boolean;
    ZaporedniRacun,TipRacuna : LongInt;
    Sostanovalci,Sostanovalci_odj : boolean;
    StPogodbe,StSkupine,StRezerv,StDolocila,StPlacnik,Nosilec,DelovniNalogPog, Dni_gostov : LongInt;
    ProvizijaPog : double;
    Provizija_BN_Pog : integer;

    OdjaviGosta,OdjavaInPrenos : boolean;
    Prijava_id_nosilec,Prijava_id_odjavi : LongInt;

    Deljeni,InfoRacun,AutoOdjava : boolean;
    StRacuna_1,StRacuna_2,StRacuna_zap : LongInt;
    //Bookmark_1,Bookmark_2 : TBookmarkStr;
    Bookmark_1,Bookmark_2 : TBookmark;
    ImeGosta_1,ImeGosta_2 : String;

    SkupajStoritve,SkupajDajatve,SkupajPlacila : Double;
    ZnesekBonus : Double;
    PlacBrezPop : boolean;

    DeviznaCena,PrikazDeviznaCena : boolean;
    Valuta_id,Valuta_id_osn : integer;
    OznakaValute : string;
    Tecaj : Double;
    {CurrZavezanec : integer;}
    OrgZavezanec, OrgStatus, OrgCRM_placilo : integer;

    KolikoPTT,VredPTT : Double;

    CrmGosti : Array of Double;
    KoristiCRM : boolean;
    CRM_Stanje, CRM_Vred_obr, CRM_VrKoristi_all,CRM_VrPopust_all : double;
    StevOsebRacuna, StevSobRacuna : integer;
    BlokadaPetSob : boolean;

    JeReprezentanca : boolean;

    OpombaStorno : string;

    BallyGost_id,BallyGost_id_Old : double;
    BallyGost_Ime : string;
    BallyGost_Klub : string;
    BallyGost_Stanje : double;
    BallyInterniPop : string;

    Def_IdNO : integer;

    function OdpriRacun(R1,R2, RZ : LongInt) : boolean;
    function LocateRacun(Rac_id : LongInt) : boolean;
    function DeleteRacun(Rac_id,Zap_id : LongInt) : boolean;
    procedure OdpriRacunStoritve;
    property TekociObrat:Integer read FTekociObrat write FTekociObrat;
    procedure KreirajSeznamObratov;
    function PozicijaObrata(Obrat:Integer):Integer;
    function SifraObrataIzPozicije(Pozicija:Integer):Integer;

    function IzberiRacun(ID : LongInt; var Racun,Zapored : LongInt;
                                       var Hotel_prost : LongInt) : boolean;
    function H_P_Racuna(Racun : LongInt) : LongInt;
    function StatusRacuna(Racun,Zapored : LongInt) : LongInt;
    function PrijavaJePovezana(Prijava : LongInt) : boolean;
    function PrijavaJeNosilec(Prijava : LongInt) : boolean;
    function JeNosilecRacuna(Prijava : LongInt; var Dat_do : TDateTime) : boolean;
    function DodatnaKontrolaPovezave(Prijava : LongInt) : boolean;
    procedure VpisiPovezavo(Racun,Prijava : LongInt);
    procedure VpisiPovezavoPrijava_odjava(Racun,Prijava : LongInt; Vpisi : boolean);
    function NovaPozicija_gib(Prijava : Integer)  : Integer;
    function NovaPozicija_plac(Racun,Zapored:Integer):Integer;
    function Placilo_Zavezanec(tip_plac : integer) : integer;
    function JePlaciloRacuna(R_id,Z_id, Plac : LongInt) : boolean;
    function PlaciloRacuna_CRM(R_id,Z_id : LongInt) : integer;
    function MetodaPlacila(tip_plac : integer) : integer;
    function PopustPlacila(tip_plac : integer) : integer;
    function VrstaPromete : Integer;
    function NovaPozicija(Racun,Zapored:Integer):Integer;
    procedure VpisiStoritevPrijavi(Vrsta,Stor_id,Cen_AI : LongInt;
                                   Kolicina,Cena : Double;
                                   R_id,R_zap,SM_id : LongInt);
    procedure BrisiStoritevPrijave(Prijava, Vrsta, Storitev : LongInt;
                                   Kolicina,Cena : Double);
    procedure BrisiStoritevPrijaveNic(R_id,R_zap, Vrsta, Storitev : LongInt;
                                      Kolicina,Cena : Double);
    procedure PostaviStoritvePrijaveVRacun(Prijava : LongInt; Prvi_vpis,Up_down : boolean; StatPrij : Integer);
    function StatusPopustaOK(VrstaStor,NiPopusta, StatPop : integer) : boolean;
    function PodajStevDokumentaIzRezervacije : string;
    procedure SpremeniTG_prijave(Prijava,SifraTG,SifraTP : Integer);
    procedure KontrolaTipGostaPrijavi(Prijava : Integer; var Enoti : boolean);
    procedure KontrolaEnakihTipovGostov;
    function ObdelajStorno_EMA(Racun_ema,Pozicija,Oseba : Integer; Znesek : Double) : boolean;

    function PoisciKupon(Akcija : integer; St : string; Zn : Double; Check : Integer; var Znesek,Koriscen : Double; var Obstaja : boolean) : boolean;
    function KoristiKupon(Akcija : integer; St : string; Zn : Double; Check : Integer; Obrat,Oseba,R_id,R_zap : LongInt) : boolean;
    function Storno_KoristiKupon(Akcija : integer; St : string; Zn : Double) : boolean;

    function PoisciBon_kartica(St : string; Zn : Double; var Znesek,Koriscen : Double; var Obstaja : boolean) : boolean;
    function KoristiBon_kartica(St : string; Zn : Double; Obrat,Oseba,R_id,R_zap : LongInt) : boolean;
    function Storno_KoristiBon_kartica(St : string; Zn : Double) : boolean;

    function PoisciDobroimetje(St : string; Zn : Double; var Znesek : Double; var Obstaja : boolean; var Naziv : string) : boolean;
    function KoristiDobroimetje(St : string; Zn : Double; Obrat,Oseba,R_id,R_zap : LongInt) : boolean;
    function  Storno_KoristiDobroimetje(St : string; Zn : Double) : boolean;
    {function PoisciBallyGosta(ID : Integer;
                              var Ime,Nivo : string;
                              var Stanje : Double) : boolean;}
    function BallyGostOK(G_id : double; Pozor,Slika,JePopust : boolean) : boolean;
    function JePrivilegePopust(pop_id : integer; var K_Nivo : string) : boolean;
    function JeBallyPlacilo(R,Z : LongInt) : boolean;
    function BallyUporabniskoIme : string;
    procedure BallyLog(zahteva,odgovor: WideString;d1,d2:TdateTime;napaka_koda,napaka_opis,metoda:String);
    function get_bally_napaka(id: string): string;
    function ParsajPlacnika(str: string):String;
    procedure OdpriTabeloPlacil(DZ : string);

    procedure RazdeliRacun;
    function Podaj_SobOseb_racuna(R_ID : integer; var Sob,Oseb : integer) : boolean;
    function Je_M_REF_placilo(R_id,R_zap, metoda : integer) : boolean;
    procedure PreveriInPosljiNaFurs(R_id,R_zap : integer);
  end;

var
  dmOdjava : TdmOdjava;
  ReadOnly, VpogledRacuna : boolean;
  PrazenRacun : boolean;
  StornoPlacila : boolean;
  Preracunaj : boolean;



{$IFDEF HIT_GOST}
function ReturnPlayersData(GOSTID: double): Tgost; external 'BALLY.DLL';
function SettleAward(TRID: integer; login, lokacija: ShortString; stracuna: Double;
  Znesek: double): Tsettleaward; external 'BALLY.DLL';
function IssueAwards(Gost: double; login, lokacija:ShortString;stracuna:Double): TAwardi;
  external 'BALLY.DLL';
function DodajPrize(PrizeCode, qty: ShortString; Specified: boolean): boolean;
  external 'BALLY.DLL';
function GetAwardsData(TRID: integer): Taward; external 'BALLY.DLL';
function InsertPOSRating(gost_id: double; znesek: double;
  GameCode, Login, Lokacija: ShortString; stracuna: Double): Tstatus; external 'BALLY.DLL';
function GetXml: ShortString; external 'BALLY.DLL';
function CancelPOSBill( login, lokacija:ShortString; stracuna: Double): Tstatus;external 'BALLY.DLL';

procedure setprojekt_id(projektid:ShortString); external 'BALLY.DLL';
{$ENDIF}


procedure IzvediPreracun(OK : boolean);
function TitulaGosta(Sifra : double) : string;
function NazivGosta_prijava(Prijava : LongInt) : string;
function NazivGosta_IzRacuna(Racun : LongInt) : string;
function StevilkaSobeGosta(Prijava : LongInt) : LongInt;
function Tolarska_Cena(Cena_VLT : Double; Valuta : LongInt) : Double;
function Devizna_Cena(Cena_SIT : Double; Valuta : LongInt) : Double;
{function NazivDrzave(Sifra : LongInt) : string;}
function NazivParterja(Sifra : LongInt) : string;
function RokPlacilaPartnerja(Sifra : LongInt) : Integer;
function NazivObrata(Sifra : LongInt) : string;

implementation

uses
  IniFiles, AppGlob, DataStor_Cenik, DataProstori, DataSQL, OdjavaGlob,
  Global_params, FormOdjava, DataTecaji, DialogGosti, DataGosti, RecError,
  UnitListeREC, UnitKonvertSQL, EmaConst, DataReta, StrFunc, UnitPrevod,
  DataKronologija, DataAI_Rac, UmBills, RecpGlob, FormPlacila, U_TB;

{$R *.DFM}

constructor Taward.Create;
begin
  prize:=TPrize.Create;
end;


constructor TElPaketa.Create(K:Integer; C1,C2:double);
begin
  Kol   := K;
  C_SIT := C1;
  C_VLT := C2;
end;


(*function TdmOdjava.PoisciBallyGosta(ID : Integer;
                                    var Ime,Nivo : string;
                                    var Stanje : Double) : boolean;
var rezultat:Tgost;
  r : string;
begin
(*  rezultat:=Tgost.Create;
  rezultat:=ReturnPlayersData(ID {2010});

  Ime := rezultat.Ime + ' ' + rezultat.Priimek;
  Nivo := rezultat.Klubski_nivo;
  Stanje := rezultat.Stanje_tock;

r:=(rezultat.Ime);
r:=(rezultat.Priimek);
r:=(FloatToStr(rezultat.Stanje_tock));
r:=(rezultat.Klubski_nivo);
//r:=(BoolToStr(rezultat.Prepoved));
r:=(rezultat.Statusopis);
r:=(rezultat.napaka_opis);

rezultat.Free;
  result := true;
end;*)



procedure TdmOdjava.KreirajSeznamObratov;
var
  TipSTRM,OceObrat : Integer;
  KontrolaOce_prm,KontrolaFirma_prm : boolean;
  Stavek : string;
  Params : array[0..0] of Variant;
begin
  dmOdjava.TekociObrat := RecpGlob.TekociObrat;
  dmOdjava.SeznamObratov := RecpGlob.SeznamObratov;

//  TekociObrat := 1;
//  OceObrat := 1;
//  TipSTRM := 14;
//  KontrolaOce_prm := true;
//  Recepcija_prm := '';
//
//  if IniFileName<>'' then
//    with TIniFile.Create(IniFileName) do
//      begin
//        TekociObrat := ReadInteger('PARAMETRI','TekociObrat',1);
//        OceObrat    := ReadInteger('PARAMETRI','OceObrat',1);
//        TipSTRM     := ReadInteger('PARAMETRI','TipSTRM',14);
//        KontrolaOce_prm   := ReadString('PARAMETRI','KontrolaOce','1') = '1';
//        KontrolaFirma_prm := ReadString('PARAMETRI','KontrolaFirma','0') = '1';
//        Recepcija_prm := ReadString('PARAMETRI','RECEPCIJA','XX');
//        Free;
//      end;
//
//  SeznamObratov := TStringList.Create;
//  SeznamObratov.Clear;
//
//{  if KontrolaOce_prm then
//    dmSQL.Query('select STR_MESTO_ID,NAZIV from STR_MESTO ' +
//                 'where TIP_STR_MESTO='+IntToStr(TipSTRM) +
//                  ' and OCE_STR_MESTO_ID='+IntToStr(OceObrat) +
//                  ' order by STR_MESTO_ID', 'dbRecepc')
//  else
//    dmSQL.Query('select STR_MESTO_ID,NAZIV from STR_MESTO ' +
//                 'where TIP_STR_MESTO='+IntToStr(TipSTRM) +
//                 ' order by STR_MESTO_ID', 'dbRecepc');
//}
//
//
//  Stavek := 'select SM.STR_MESTO_ID, SM.NAZIV '+
//             ' from STR_MESTO SM, STR_MESTO T_SM '+
//            ' where T_SM.STR_MESTO_ID = :Obrat ';//+IntToStr(TekociObrat);
//
//  if TipSTRM <> 0 then
//    Stavek := Stavek + ' and T_SM.TIP_STR_MESTO = SM.TIP_STR_MESTO ';
//
//  if KontrolaOce_prm then
//    Stavek := Stavek + ' and T_SM.OCE_STR_MESTO_ID = SM.OCE_STR_MESTO_ID ';
//
//  if KontrolaFirma_prm then
//    Stavek := Stavek + ' and T_SM.FIRMA = SM.FIRMA ';
//
//  Stavek := Stavek + ' order by SM.STR_MESTO_ID';
//
//
//  Params[0] := TekociObrat;
//  dmSQL.QueryPrm( Stavek, 'dbRecepc', Params);
//
//  while not dmSQL.SQL.EOF do
//    begin
//      SeznamObratov.AddObject(dmSQL.SQL.FieldByName('NAZIV').AsString,
//                              Pointer(dmSQL.SQL.FieldByName('STR_MESTO_ID').AsInteger));
//      dmSQL.SQL.Next;
//    end;
end;

function TdmOdjava.PozicijaObrata(Obrat:Integer):Integer;
var
  I : integer;
begin
  Result := -1;
  for I:=0 to SeznamObratov.Count-1 do
    if Integer(SeznamObratov.Objects[I])=Obrat then
      begin
        Result := I;
        Exit;
      end;
end;

function TdmOdjava.SifraObrataIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=SeznamObratov.Count) then
    Pozicija := 0;
  if SeznamObratov.Count=0 then
    Result := 0
  else
    Result := Integer(SeznamObratov.Objects[Pozicija]);
end;

procedure TdmOdjava.OdpriTabeloPlacil(DZ : string);
begin
  wtblTip_placil.Close;
  if OmejitevPlacil_prm <> '' then
    wtblTip_placil.SQL.Text := 'select * from PLACILO where ZAVEZANEC in ('+DZ+') '+
                                        ' and TIP_PLACILO_ID in (' + OmejitevPlacil_prm + ') '//+
                             //  ' order by TIP_PLACILO'
                             //  ' order by TIP_PLACILO_ID';
  else
    wtblTip_placil.SQL.Text := 'select * from PLACILO where ZAVEZANEC in ('+DZ+') ';

  if Sort_Placil_ID_prm then
    wtblTip_placil.SQL.Text := wtblTip_placil.SQL.Text + ' order by TIP_PLACILO_ID'
  else
    wtblTip_placil.SQL.Text := wtblTip_placil.SQL.Text + ' order by TIP_PLACILO';

  wtblTip_placil.Open;
end;

procedure TdmOdjava.DataModuleCreate(Sender: TObject);

  procedure OdpriTabele;
  begin
    KreirajSeznamObratov;

    if MsSql then
      sqlNeplacDS.SQL.Text := sqlNeplacDS_ms.SQL.Text;

    {wtblPopusti.SQL.Text := tblP_tip.SQL.Text;}
    wtblPopusti.Open;

    {tblPrijave.Open;
    tblPrijave_gib.Open;}

 //   tblRacuni.Open;
    OdpriRacun(0,0,0);
    {tblRacuni_pom.Open;}
    {tblRacuni_stor.Open;}

    OdpriTabeloPlacil('0,1');
    {tblRacuni_plac.Open;}

   { if (Recepcija_prm <> 'HIT') AND (Recepcija_prm <> 'CATEZ') AND (Recepcija_prm <> 'DELFIN') AND (Recepcija_prm <> 'LARIX') AND (Recepcija_prm <> 'TERME_MB') AND
       (Recepcija_prm <> 'PALACE') AND (Recepcija_prm <> 'BLED_GHT') AND (Recepcija_prm <> 'OLIMJE') AND (Recepcija_prm <> 'UNIOR') then
      wstblGosti.Open; {}

    {wstblProstori.Open;}

  end;

begin
 { try
    dmSql.Query('select DOKUMENT_ID from RACUNI','dbrecepc');
    if not dmSQL.prazno then begin
      OdpriTabele;
      Exit;
    end;
  except
  end;

  try
    if oracle then
      dmsql.exec('ALTER TABLE RACUNI ADD (DOKUMENT_ID varchar2(20) null)','dbrecepc');
    if MsSQL then
      dmsql.exec('ALTER TABLE RACUNI ADD DOKUMENT_ID varchar(20) null','dbrecepc');
  except
  end;  }
  OdpriTabele;

  if PaketPopustBiv_prm then
    sqlStorRacuna.SQL.Text := sqlSR_PaketBiv.SQL.Text;

  if SAVA_Tocka_prm then
    sqlStorRacuna.SQL.Text := sqlSR_TockeCRM.SQL.Text;

  if Bally_prm then
    sqlStorRacuna.SQL.Text := sqlSR_SM5.SQL.Text;

  if MsSQL then begin
    if PaketPopustBiv_prm then
      sqlStorRacuna.SQL.Text := sqlSR_MsS_PaketBiv.SQL.Text
    else
      sqlStorRacuna.SQL.Text := sqlSR_MsSql.SQL.Text;
  end;


  if Obdelaj_EMA_prm then
    Pripravi_Kreditno_Kartico(ExeFilePath+'Ema.ini','dbRecepc');

  if Fiskal_prm then
    if not dmReta.Poslji_Cenik(0) then begin
      if ErrorHaltCenik_prm then begin
        MessageDlg(PrevedenTekst('POGREŠKA U TRANSFERNU CENIKA! '+#13#10+#13#10+'!!!  PROGRAM ÆE BITI ZAUSTAVLJEN - RESTART PROGRAMA  !!! '),mtWarning,[mbOk],0);
        dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
               'ZAUSTAVITEV PROGRAMA - NAPAKA PRENOS CENIKA');
        Halt;
      end;
    end;

  if Bally_prm then begin
{$IFDEF HIT_GOST}
    setprojekt_id('H');

    dmSQL.Query('select POPUST_ID from PLACILO where TIP_PLACILO_ID = '+FloatToStr(PlaciloBonU_prm), 'dbRecepc');
    if not dmSQL.Prazno then
      PopustBonU_prm := dmSQL.SQL.FieldByName('POPUST_ID').AsInteger;

{$ENDIF}
  end;
end;

function TdmOdjava.OdpriRacun(R1,R2, RZ : LongInt) : boolean;
begin
  tblRacuni.Close;

  if R2=0 then begin
    tblRacuni.SQL.Text := 'select * from RACUNI '+
                          ' where RACUN_ID=:Rac '+
                            ' and RACUN_ZAP=:Zap';

    tblRacuni.paramByName('Rac').AsInteger:=R1;
    tblRacuni.paramByName('Zap').AsInteger:=RZ;
  end
  else begin
    tblRacuni.SQL.Text := 'select * from RACUNI '+
                          ' where (RACUN_ID=:Rac '+
                              ' or RACUN_ID=:Rac2 '+')'+
                            ' and RACUN_ZAP=:Zap';

    tblRacuni.paramByName('Rac').AsInteger:=R1;
    tblRacuni.paramByName('Zap').AsInteger:=RZ;
    tblRacuni.paramByName('Rac2').AsInteger:=R2;
    {tblRacuni.SQL.Text := 'select * from RACUNI '+
                          ' where RACUN_ID in ('+IntToStr(R1) +
                                             ','+IntToStr(R2)+') '+
                             'and RACUN_ZAP = ' +IntToStr(RZ);}
  end;


  tblRacuni.Open;
  Result := not (tblRacuni.EOF AND tblRacuni.BOF);

end;


function TdmOdjava.LocateRacun(Rac_id : LongInt) : boolean;
begin
  Result := tblRacuni.Locate('RACUN_ID',Rac_id,[]);
end;

(*function TdmOdjava.LocateRacun(Rac_id,Zap_id : LongInt) : boolean;
begin
 { tblRacuni.Close;
  tblRacuni.paramByName('Rac').AsInteger:=Rac_id;
  tblRacuni.paramByName('Zap').AsInteger:=Zap_id;
  tblRacuni.Open;
  Result := not (tblRacuni.EOF AND tblRacuni.BOF);}

//  Result := tblRacuni.Locate('RACUN_ID;RACUN_ZAP',VarArrayOf([Rac_id,Zap_id]),[]);
end;*)

function TdmOdjava.DeleteRacun(Rac_id,Zap_id : LongInt) : boolean;
begin
  dmSQL.Exec('delete RACUNI where RACUN_ID='+IntToStr(Rac_id)+
                            ' and RACUN_ZAP='+IntToStr(Zap_id), 'dbRecepc');

  Result := dmSQL.SQL.RowsAffected > 0;
end;

procedure TdmOdjava.OdpriRacunStoritve;
begin
  tblRacuni_stor.Close;
  tblRacuni_stor.paramByName('Rac').AsInteger:=tblRacuniRACUN_ID.AsInteger;
  tblRacuni_stor.paramByName('Zap').AsInteger:=tblRacuniRACUN_ZAP.AsInteger;
  tblRacuni_stor.Open;
end;


procedure IzvediPreracun(OK : boolean);
begin
  {Preracunaj := true;}
  Preracunaj := OK;
  dmOdjava.tblRacuni.AutoCalcFields := OK;
  dmOdjava.tblRacuni_stor.AutoCalcFields := OK;
  dmOdjava.tblRacuni_plac.AutoCalcFields := OK;
end;

function NazivGosta(Sifra : double) : string;
begin
  Result := '';
  try
    dmSQL.Query('select NAZIV from GOST where GOST_ID='+FloatToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

function TitulaGosta(Sifra : double) : string;
begin
  Result := '';
  try
    dmSQL.Query('select TITULA from GOST where GOST_ID='+FloatToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('TITULA').AsString;
  except
  end;
end;

procedure DolociNazivGostaStatus(Sifra : double; var Ime,Stat_G : string; var Drz_id,Crm,Crm_razred : integer);
begin
  Ime := '';
  Stat_G := '';
  Drz_id := DrzavaDomaci_prm;
  try
    dmSQL.Query('select NAZIV,STALNOST,DRZAVA_ID,CRM,NIVO_CLANSTVA from GOST where GOST_ID='+FloatToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then begin
      Ime := dmSQL.SQL.FieldByName('NAZIV').AsString;
      Stat_G := dmSQL.SQL.FieldByName('STALNOST').AsString;
      Drz_id := dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger;
      Crm := dmSQL.SQL.FieldByName('CRM').AsInteger;
      Crm_razred := dmSQL.SQL.FieldByName('NIVO_CLANSTVA').AsInteger;
    end;
  except
  end;
end;

function NazivGosta_prijava(Prijava : LongInt) : string;
begin
  Result := '';
  with dmOdjava do
    try
      dmSQL.Query('select GOST.NAZIV from PRIJAVA,GOST where PRIJAVA.GOST_ID=GOST.GOST_ID and PRIJAVA.OBRAT_ID='+
                   IntToStr(TekociObrat)+' and PRIJAVA.PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
      if not dmSQL.Prazno then
        Result := dmSQL.SQL.FieldByName('NAZIV').AsString
      else begin
        dmSQL.Query('select GOST.NAZIV from PRIJAVA,GOST where PRIJAVA.GOST_ID=GOST.GOST_ID and PRIJAVA.PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
        if not dmSQL.Prazno then
          Result := dmSQL.SQL.FieldByName('NAZIV').AsString
      end;
    except
    end;
end;

function NazivGosta_IzRacuna(Racun : LongInt) : string;
begin
  Result := '';
  with dmOdjava do
    try
      dmSQL.Query('select GOST.NAZIV from RACUNI,GOST where RACUNI.GOST_ID=GOST.GOST_ID '+
                  ' and RACUNI.RACUN_ID='+IntToStr(Racun), 'dbRecepc');
      if not dmSQL.Prazno then
        Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
    except
    end;
end;

function NazivStatusGosta(Sifra : string) : string;
begin
  Result := '';
  try
    dmSQL.Query('select NAZIV from STATUS_GOSTA where STATUS_GOSTA_ID='+#39+Sifra+#39, 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

function NazivTipaGosta(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select NAZIV from TIP_GOST where TIP_GOST_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

function NazivTipaPrograma(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select NAZIV from TIP_PROGRAM where TIP_PROGRAM_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

function OznakaDrzave(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select OZNAKA from DRZAVA where DRZAVA_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('OZNAKA').AsString;
  except
  end;
end;

{function NazivDrzave(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select NAZIV from DRZAVA where DRZAVA_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;}

function NazivParterja(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select NAZIV from PARTNER where PARTNER_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

function RokPlacilaPartnerja(Sifra : LongInt) : Integer;
begin
  Result := 0;
  try
    dmSQL.Query('select DOB_ROK_PLA from PARTNER where PARTNER_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      if dmSQL.SQL.FieldByName('DOB_ROK_PLA').AsInteger<>0 then
        Result := dmSQL.SQL.FieldByName('DOB_ROK_PLA').AsInteger
      else
        Result := 8;
  except
  end;
end;

function NazivPopusta(Sifra : LongInt; var Stat : LongInt) : string;
begin
  Result := '';
  Stat := 0;
  try
    dmSQL.Query('select NAZIV,STATUS from POPUST where POPUST_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then begin
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
      Stat :=   dmSQL.SQL.FieldByName('STATUS').AsInteger;
    end;
  except
  end;
end;

function PodajNazivPlacila(Sifra : LongInt; var Naziv : string; var Pop_id,Metoda : LongInt; var F_plac : string) : string;
begin
  Naziv := '';
  Pop_id:= 0;
  Metoda:= 0;
  try
    dmSQL.Query('select TIP_PLACILO,POPUST_ID,METODA,F_PLACILO from PLACILO where TIP_PLACILO_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Naziv := dmSQL.SQL.FieldByName('TIP_PLACILO').AsString;
      Pop_id := dmSQL.SQL.FieldByName('POPUST_ID').AsInteger;
      Metoda := dmSQL.SQL.FieldByName('METODA').AsInteger;
      F_plac := dmSQL.SQL.FieldByName('F_PLACILO').AsString;
  except
  end;
end;

function NazivObrata(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select NAZIV from STR_MESTO where STR_MESTO_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

function StevilkaSobeGosta(Prijava : LongInt) : LongInt;
begin
  Result := 0;
  try
    dmSQL.Query('select PROSTOR_ID from PREMESTITEV where STATUS='+#39+'A'+#39+
                ' and VRSTA_STORITVE=3 and PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger;
  except
  end;
end;

procedure DolociSobo_JS_Vauto(Prijava : LongInt; var Soba,JS,Valuta : LongInt);
begin
  Soba := 0;
  JS := 0;
  Valuta := 0;

  try
    dmSQL.Query('select PROSTOR_ID,JEZIKOVNA_SKUPINA,VALUTA_ID from PREMESTITEV ' +
                ' where STATUS='+#39+'A'+#39+
                  ' and VRSTA_STORITVE=3 and PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
    if not dmSQL.Prazno then begin
      Soba   := dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger;
      JS     := dmSQL.SQL.FieldByName('JEZIKOVNA_SKUPINA').AsInteger;
      Valuta := dmSQL.SQL.FieldByName('VALUTA_ID').AsInteger;
      if JS=0 then
        JS := 2;
    end;
  except
  end;
end;

procedure DolociObdobjeBivanjaInTip(Prijava : LongInt;
                                    var BivaOd,BivaDo : TDateTime;
                                    var TipG_G,TipP_G,TipPK_G : LongInt;
                                    var Opomba : string);
begin
  BivaOd := 0;
  BivaDo := 0;
  TipG_G := 0;
  TipP_G := 0;
  TipPK_G:= 0;
  with dmOdjava do
    try
      dmSQL.Query('select DAT_PRI,DAT_ODH,TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID,OPOMBA from PRIJAVA where OBRAT_ID='+
                   IntToStr(TekociObrat)+' and PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
      if not dmSQL.Prazno then begin
        BivaOd := dmSQL.SQL.FieldByName('DAT_PRI').AsDateTime;
        BivaDo := dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime;
        TipG_G := dmSQL.SQL.FieldByName('TIP_GOST_ID').AsInteger;
        TipP_G := dmSQL.SQL.FieldByName('TIP_PROGRAM_ID').AsInteger;
        TipPK_G:= dmSQL.SQL.FieldByName('TIP_PK_ID').AsInteger;
        Opomba := dmSQL.SQL.FieldByName('OPOMBA').AsString;
        Opomba := Replace(Opomba, #$0D#$0A,' ',false);
        Opomba := Replace(Opomba, #$0D,' ',false);
        Opomba := Trim(Replace(Opomba, #$0A,' ',false));
      end;
    except
    end;
end;

function Tolarska_Cena(Cena_VLT : Double; Valuta : LongInt) : Double;
var
  Tec : Double;
begin
  Result := 0;
  with dmOdjava do
    try
      if Valuta = Valuta_id then
        Tec := Tecaj
      else
        Tec := dmTecaji.VrniTec(Date,1, Valuta);

      if Tec <> 0 then begin
        if EuroAktiven_prm then   { euro - teèajnica }
          Result := Cena_VLT / Tec
        else
          Result := Cena_VLT * Tec;
      end;
    except
    end;
end;

function Devizna_Cena(Cena_SIT : Double; Valuta : LongInt) : Double;
var
  Tec : Double;
begin
  Result := 0;
  with dmOdjava do
    try
      if Valuta = Valuta_id then
        Tec := Tecaj
      else
        Tec := dmTecaji.VrniTec(Date,1, Valuta);

      if Tec <> 0 then begin
        if EuroAktiven_prm then   { euro - teèajnica }
          Result := Cena_SIT * Tec
        else
          Result := Cena_SIT / Tec;
      end;
    except
    end;
end;
{--------------------------------------------------------------}

function TdmOdjava.StatusPopustaOK(VrstaStor,NiPopusta, StatPop : integer) : boolean;
begin
  if VrstaStor = Zdravstvo then
    VrstaStor := Zdr_stor;

// Igor 07.01.2014 >>
  Result := ((VrstaStor <> Dajatve) AND (VrstaStor = StatPop) AND (NiPopusta<>1)) OR

//            (StatPop = 99) OR   28.01.2026
            ((StatPop = 99) AND ((ReprezentancaNaTT_prm) or
                                 ((not ReprezentancaNaTT_prm) and (VrstaStor <> Dajatve))) ) OR

            ((StatPop = 98) AND (VrstaStor <> Dajatve) AND (NiPopusta<>1));
//            ((StatPop = 98) AND (VrstaStor <> Dajatve));
// Igor 07.01.2014 <<
end;


procedure ZnesekProcPopusta(var znesP1,znesP2,znesP3,znesP4 : Double);
var
  ZnesPop, Znesek, Z_P1,Z_P2,Z_P3,Z_P4 : Double;
  ZnesPop1_OK,ZnesPop2_OK,ZnesPop3_OK,ZnesPop4_OK : boolean;

      function ZnPopustOK(StatusPopusta : Integer; INTERNI_POPUST_L : String; ID_BU : integer) : boolean;
      begin
        Result := true;
        if Bally_prm then
          Result := (ID_BU <> PopustBonU_prm) AND
                    ((not (StatusPopusta in [98,99])) OR
                     ((StatusPopusta in [98,99]) AND (INTERNI_POPUST_L = 'D')))

        else if SAVA_Tocka_prm then
          Result := (ID_BU <> PopustCRM_id_prm);

      end;

  procedure ObdelajProcentualnoPrej;
  begin
    with dmOdjava do
      try
        if PaketPopustBiv_prm then
          dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'SELECT RACUN_STORITVE.VRSTA_STORITVE, '+
                  '       CASE '+
                  '          WHEN RACUN_STORITVE.IZPIS_DANE = 1 THEN ''3'' '+
                  '          ELSE COALESCE (STORITEV.POPUST_VRSTA, to_char(STORITEV.VRSTA_STORITVE)) '+
                  '       END '+
                  '          POPUST_VRSTA, '+
                  '       RACUN_STORITVE.KOLICINA, '+
                  '       RACUN_STORITVE.CENA_SIT, '+
                  '       RACUN_STORITVE.CENA_TAKSE, '+
                  '       STORITEV.NI_PROVIZIJA, '+
                  '       COALESCE (CENIK_SEST.DOVOLJEN_POPUST, STORITEV.NI_POPUST) NI_POPUST '+
                  '  FROM RACUN_STORITVE '+
                  '       LEFT OUTER JOIN RACUN_STORITVE PAK '+
                  '          ON     RACUN_STORITVE.CENIK_AI = PAK.POZICIJA '+
                  '             AND RACUN_STORITVE.RACUN_ID = PAK.RACUN_ID '+
                  '             AND RACUN_STORITVE.RACUN_ZAP = PAK.RACUN_ZAP '+
                  '             AND RACUN_STORITVE.IZPIS_DANE = 1 '+
                  '       LEFT OUTER JOIN CENIK_SEST '+
                  '          ON     CENIK_SEST.CENIK_AI = PAK.CENIK_AI '+
                  '             AND CENIK_SEST.VRSTA_STORITVE = RACUN_STORITVE.VRSTA_STORITVE '+
                  '             AND CENIK_SEST.STORITEV_ID = RACUN_STORITVE.STORITEV_ID '+
                  '       LEFT OUTER JOIN STORITEV '+
                  '          ON     RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE '+
                  '             AND RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID '+
                  ' WHERE RACUN_STORITVE.RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                    ' AND RACUN_STORITVE.RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                    ' AND RACUN_STORITVE.VRSTA_STORITVE>='+IntToStr(Bivanje)), 'dbRecepc')
         { dmSQL.Query(KonvertSQL.Prevedi_SQL(
                      'select RACUN_STORITVE.VRSTA_STORITVE, '+
                             'decode(RACUN_STORITVE.IZPIS_DANE,1, 3, nvl(STORITEV.POPUST_VRSTA,STORITEV.VRSTA_STORITVE)) POPUST_VRSTA, '+
                             'RACUN_STORITVE.KOLICINA,RACUN_STORITVE.CENA_SIT,RACUN_STORITVE.CENA_TAKSE,STORITEV.NI_PROVIZIJA,STORITEV.NI_POPUST '+
                        'from RACUN_STORITVE,STORITEV '+
                       'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE '+
                        ' and RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID '+
                        ' and RACUN_STORITVE.RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                        ' and RACUN_STORITVE.RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                        ' and RACUN_STORITVE.VRSTA_STORITVE>='+IntToStr(Bivanje)), 'dbRecepc')  }
        else
          dmSQL.Query(KonvertSQL.Prevedi_SQL(
                      'select RACUN_STORITVE.VRSTA_STORITVE, '+
                             'nvl(STORITEV.POPUST_VRSTA,STORITEV.VRSTA_STORITVE) POPUST_VRSTA, '+
                             'RACUN_STORITVE.KOLICINA,RACUN_STORITVE.CENA_SIT,RACUN_STORITVE.CENA_TAKSE,STORITEV.NI_PROVIZIJA,STORITEV.NI_POPUST '+
                        'from RACUN_STORITVE,STORITEV '+
                       'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE '+
                        ' and RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID '+
                        ' and RACUN_STORITVE.RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                        ' and RACUN_STORITVE.RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                        ' and RACUN_STORITVE.VRSTA_STORITVE>='+IntToStr(Bivanje)), 'dbRecepc');


        while not dmSQL.SQL.Eof do begin
          if dmSQL.SQL.FieldByName('NI_PROVIZIJA').AsInteger = 1 then
            SkupajDajatve := SkupajDajatve + (dmSQL.SQL.FieldByName('CENA_SIT').AsFloat *
                                              dmSQL.SQL.FieldByName('KOLICINA').AsFloat)
          else if dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger = Bivanje then
            SkupajDajatve := SkupajDajatve + (dmSQL.SQL.FieldByName('CENA_TAKSE').AsFloat *
                                              dmSQL.SQL.FieldByName('KOLICINA').AsFloat)
          else if dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger = Dajatve then
            SkupajDajatve := SkupajDajatve + (dmSQL.SQL.FieldByName('CENA_SIT').AsFloat *
                                              dmSQL.SQL.FieldByName('KOLICINA').AsFloat);


          {if (dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger <> Dajatve) AND
             (dmSQL.SQL.FieldByName('NI_POPUST').AsInteger <> 1) then begin}
            Znesek := (dmSQL.SQL.FieldByName('CENA_SIT').AsFloat - dmSQL.SQL.FieldByName('CENA_TAKSE').AsFloat) *
                      dmSQL.SQL.FieldByName('KOLICINA').AsFloat;

            if StatusPopustaOK(dmSQL.SQL.FieldByName('POPUST_VRSTA').AsInteger,
                               dmSQL.SQL.FieldByName('NI_POPUST').AsInteger,
                               tblRacuniStatusPopusta_1.AsInteger) then
              Z_P1 := Znesek / 100 * tblRacuniPROC_POPUST_1.AsFloat
            else
              Z_P1 := 0;

            Znesek := Znesek - Z_P1;
            if StatusPopustaOK(dmSQL.SQL.FieldByName('POPUST_VRSTA').AsInteger,
                               dmSQL.SQL.FieldByName('NI_POPUST').AsInteger,
                               tblRacuniStatusPopusta_2.AsInteger) then
              Z_P2 := Znesek / 100 * tblRacuniPROC_POPUST_2.AsFloat
            else
              Z_P2 := 0;

            Znesek := Znesek - Z_P2;
            if StatusPopustaOK(dmSQL.SQL.FieldByName('POPUST_VRSTA').AsInteger,
                               dmSQL.SQL.FieldByName('NI_POPUST').AsInteger,
                               tblRacuniStatusPopusta_3.AsInteger) then
              Z_P3 := Znesek / 100 * tblRacuniPROC_POPUST_3.AsFloat
            else
              Z_P3 := 0;

            Znesek := Znesek - Z_P3;
            if StatusPopustaOK(dmSQL.SQL.FieldByName('POPUST_VRSTA').AsInteger,
                               dmSQL.SQL.FieldByName('NI_POPUST').AsInteger,
                               tblRacuniStatusPopusta_4.AsInteger) then
              Z_P4 := Znesek / 100 * tblRacuniPROC_POPUST_4.AsFloat
            else
              Z_P4 := 0;

            znesP1 := znesP1 + ZaokroziSIT(Z_P1);
            znesP2 := znesP2 + ZaokroziSIT(Z_P2);
            znesP3 := znesP3 + ZaokroziSIT(Z_P3);
            znesP4 := znesP4 + ZaokroziSIT(Z_P4);
          {end;}

          dmSQL.SQL.Next;
        end;

        {ZnesP1 := ZaokroziSIT(znesP1);
        znesP2 := ZaokroziSIT(znesP2);
        znesP3 := ZaokroziSIT(znesP3);
        znesP4 := ZaokroziSIT(znesP4);}
      except
      end;
  end;

  procedure ObdelajZneskovnoPrej;
  begin
    with dmOdjava do
      try
        if PaketPopustBiv_prm then
          dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'SELECT RACUN_STORITVE.VRSTA_STORITVE, '+
                  '       CASE '+
                  '          WHEN RACUN_STORITVE.IZPIS_DANE = 1 THEN ''3'' '+
                  '          ELSE COALESCE (STORITEV.POPUST_VRSTA, to_char(STORITEV.VRSTA_STORITVE)) '+
                  '       END '+
                  '          POPUST_VRSTA, '+
                  '       RACUN_STORITVE.KOLICINA, '+
                  '       RACUN_STORITVE.CENA_SIT, '+
                  '       RACUN_STORITVE.CENA_TAKSE, '+
                  '       STORITEV.NI_PROVIZIJA, '+
                  '       COALESCE (CENIK_SEST.DOVOLJEN_POPUST, STORITEV.NI_POPUST) NI_POPUST '+
                  '  FROM RACUN_STORITVE '+
                  '       LEFT OUTER JOIN RACUN_STORITVE PAK '+
                  '          ON     RACUN_STORITVE.CENIK_AI = PAK.POZICIJA '+
                  '             AND RACUN_STORITVE.RACUN_ID = PAK.RACUN_ID '+
                  '             AND RACUN_STORITVE.RACUN_ZAP = PAK.RACUN_ZAP '+
                  '             AND RACUN_STORITVE.IZPIS_DANE = 1 '+
                  '       LEFT OUTER JOIN CENIK_SEST '+
                  '          ON     CENIK_SEST.CENIK_AI = PAK.CENIK_AI '+
                  '             AND CENIK_SEST.VRSTA_STORITVE = RACUN_STORITVE.VRSTA_STORITVE '+
                  '             AND CENIK_SEST.STORITEV_ID = RACUN_STORITVE.STORITEV_ID '+
                  '       LEFT OUTER JOIN STORITEV '+
                  '          ON     RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE '+
                  '             AND RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID '+
                  ' WHERE RACUN_STORITVE.RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                    ' AND RACUN_STORITVE.RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                    ' AND RACUN_STORITVE.VRSTA_STORITVE>='+IntToStr(Bivanje)), 'dbRecepc')
        {  dmSQL.Query(KonvertSQL.Prevedi_SQL(
                      'select RACUN_STORITVE.VRSTA_STORITVE, '+
                             'decode(RACUN_STORITVE.IZPIS_DANE,1, 3, nvl(STORITEV.POPUST_VRSTA,STORITEV.VRSTA_STORITVE)) POPUST_VRSTA, '+
                             'RACUN_STORITVE.KOLICINA,RACUN_STORITVE.CENA_SIT,RACUN_STORITVE.CENA_TAKSE,STORITEV.NI_PROVIZIJA,STORITEV.NI_POPUST '+
                        'from RACUN_STORITVE,STORITEV '+
                       'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE '+
                        ' and RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID '+
                        ' and RACUN_STORITVE.RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                        ' and RACUN_STORITVE.RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                        ' and RACUN_STORITVE.VRSTA_STORITVE>='+IntToStr(Bivanje)), 'dbRecepc')  }
        else
          dmSQL.Query(KonvertSQL.Prevedi_SQL(
                      'select RACUN_STORITVE.VRSTA_STORITVE, '+
                             'nvl(STORITEV.POPUST_VRSTA,STORITEV.VRSTA_STORITVE) POPUST_VRSTA, '+
                             'RACUN_STORITVE.KOLICINA,RACUN_STORITVE.CENA_SIT,RACUN_STORITVE.CENA_TAKSE,STORITEV.NI_PROVIZIJA,STORITEV.NI_POPUST '+
                        'from RACUN_STORITVE,STORITEV '+
                       'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE '+
                        ' and RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID '+
                        ' and RACUN_STORITVE.RACUN_ID='+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                        ' and RACUN_STORITVE.RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                        ' and RACUN_STORITVE.VRSTA_STORITVE>='+IntToStr(Bivanje)), 'dbRecepc');

        while not dmSQL.SQL.Eof do begin
          if dmSQL.SQL.FieldByName('NI_PROVIZIJA').AsInteger = 1 then
            SkupajDajatve := SkupajDajatve + (dmSQL.SQL.FieldByName('CENA_SIT').AsFloat *
                                              dmSQL.SQL.FieldByName('KOLICINA').AsFloat)
          else if dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger = Bivanje then
            SkupajDajatve := SkupajDajatve + (dmSQL.SQL.FieldByName('CENA_TAKSE').AsFloat *
                                              dmSQL.SQL.FieldByName('KOLICINA').AsFloat)
          else if dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger = Dajatve then
            SkupajDajatve := SkupajDajatve + (dmSQL.SQL.FieldByName('CENA_SIT').AsFloat *
                                              dmSQL.SQL.FieldByName('KOLICINA').AsFloat);


          {if (dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger <> Dajatve) AND
             (dmSQL.SQL.FieldByName('NI_POPUST').AsInteger <> 1) then begin}
            Znesek := (dmSQL.SQL.FieldByName('CENA_SIT').AsFloat - dmSQL.SQL.FieldByName('CENA_TAKSE').AsFloat) *
                      dmSQL.SQL.FieldByName('KOLICINA').AsFloat;


          { obdelaj zneskovni popust }
            ZnesPop := 0;

            if (tblRacuniZNESEK_POPUST_1.AsFloat<>0) AND (not ZnesPop1_OK) AND
               ZnPopustOK(tblRacuniStatusPopusta_1.AsInteger,'', tblRacuniPopust_ID_1.AsInteger) AND
               StatusPopustaOK(dmSQL.SQL.FieldByName('POPUST_VRSTA').AsInteger,
                               dmSQL.SQL.FieldByName('NI_POPUST').AsInteger,
                               tblRacuniStatusPopusta_1.AsInteger) then begin
              ZnesPop1_OK := true;
              ZnesPop := ZnesPop + tblRacuniZNESEK_POPUST_1.AsFloat;
            end;

            if (tblRacuniZNESEK_POPUST_2.AsFloat<>0) AND (not ZnesPop2_OK) AND
               ZnPopustOK(tblRacuniStatusPopusta_2.AsInteger,'', tblRacuniPopust_ID_2.AsInteger) AND
               StatusPopustaOK(dmSQL.SQL.FieldByName('POPUST_VRSTA').AsInteger,
                               dmSQL.SQL.FieldByName('NI_POPUST').AsInteger,
                               tblRacuniStatusPopusta_2.AsInteger) then begin
              ZnesPop2_OK := true;
              ZnesPop := ZnesPop + tblRacuniZNESEK_POPUST_2.AsFloat;
            end;

            if (tblRacuniZNESEK_POPUST_3.AsFloat<>0) AND (not ZnesPop3_OK) AND
               ZnPopustOK(tblRacuniStatusPopusta_3.AsInteger,'', tblRacuniPopust_ID_3.AsInteger) AND
               StatusPopustaOK(dmSQL.SQL.FieldByName('POPUST_VRSTA').AsInteger,
                               dmSQL.SQL.FieldByName('NI_POPUST').AsInteger,
                               tblRacuniStatusPopusta_3.AsInteger) then begin
              ZnesPop3_OK := true;
              ZnesPop := ZnesPop + tblRacuniZNESEK_POPUST_3.AsFloat;
            end;

            if (tblRacuniZNESEK_POPUST_4.AsFloat<>0) AND (not ZnesPop4_OK) AND
               ZnPopustOK(tblRacuniStatusPopusta_4.AsInteger,'', tblRacuniPopust_ID_4.AsInteger) AND
               StatusPopustaOK(dmSQL.SQL.FieldByName('POPUST_VRSTA').AsInteger,
                               dmSQL.SQL.FieldByName('NI_POPUST').AsInteger,
                               tblRacuniStatusPopusta_4.AsInteger) then begin
              ZnesPop4_OK := true;
              ZnesPop := ZnesPop + tblRacuniZNESEK_POPUST_4.AsFloat;
            end;


          { obdelaj procentni popust }
            Znesek := Znesek - ZnesPop;

            if StatusPopustaOK(dmSQL.SQL.FieldByName('POPUST_VRSTA').AsInteger,
                               dmSQL.SQL.FieldByName('NI_POPUST').AsInteger,
                               tblRacuniStatusPopusta_1.AsInteger) then
              Z_P1 := Znesek / 100 * tblRacuniPROC_POPUST_1.AsFloat
            else
              Z_P1 := 0;

            Znesek := Znesek - Z_P1;
            if StatusPopustaOK(dmSQL.SQL.FieldByName('POPUST_VRSTA').AsInteger,
                               dmSQL.SQL.FieldByName('NI_POPUST').AsInteger,
                               tblRacuniStatusPopusta_2.AsInteger) then
              Z_P2 := Znesek / 100 * tblRacuniPROC_POPUST_2.AsFloat
            else
              Z_P2 := 0;

            Znesek := Znesek - Z_P2;
            if StatusPopustaOK(dmSQL.SQL.FieldByName('POPUST_VRSTA').AsInteger,
                               dmSQL.SQL.FieldByName('NI_POPUST').AsInteger,
                               tblRacuniStatusPopusta_3.AsInteger) then
              Z_P3 := Znesek / 100 * tblRacuniPROC_POPUST_3.AsFloat
            else
              Z_P3 := 0;

            Znesek := Znesek - Z_P3;
            if StatusPopustaOK(dmSQL.SQL.FieldByName('POPUST_VRSTA').AsInteger,
                               dmSQL.SQL.FieldByName('NI_POPUST').AsInteger,
                               tblRacuniStatusPopusta_4.AsInteger) then
              Z_P4 := Znesek / 100 * tblRacuniPROC_POPUST_4.AsFloat
            else
              Z_P4 := 0;

            znesP1 := znesP1 + ZaokroziSIT(Z_P1);
            znesP2 := znesP2 + ZaokroziSIT(Z_P2);
            znesP3 := znesP3 + ZaokroziSIT(Z_P3);
            znesP4 := znesP4 + ZaokroziSIT(Z_P4);
          {end;}

          dmSQL.SQL.Next;
        end;

        {ZnesP1 := ZaokroziSIT(znesP1);
        znesP2 := ZaokroziSIT(znesP2);
        znesP3 := ZaokroziSIT(znesP3);
        znesP4 := ZaokroziSIT(znesP4);}
      except
      end;
  end;

begin
  dmOdjava.SkupajDajatve := 0;
  znesP1:=0;  znesP2:=0;  znesP3:=0;  znesP4:=0;

  ZnesPop1_OK:=false;
  ZnesPop2_OK:=false;
  ZnesPop3_OK:=false;
  ZnesPop4_OK:=false;

  if ZnesPopustPrej_prm then
    ObdelajZneskovnoPrej
  else
    ObdelajProcentualnoPrej;

end;

procedure TdmOdjava.IzracunVrednostiPopusta;
var
  Z_P1,Z_P2,Z_P3,Z_P4 : Double;
//  S1,S2,S3 : string;
//  P1 : Currency;
begin
  ZnesekProcPopusta(Z_P1,Z_P2,Z_P3,Z_P4);

  tblRacuniVRED_DAJATEV.AsFloat := SkupajDajatve;

//  str(Z_P1:15:5,S1);
//  str(Z_P1:15:2,S2);
//  P1 := round(Z_P1*100)/100;

  tblRacuniVR_PROC_POPUST_1.AsFloat := Z_P1;
  tblRacuniVR_PROC_POPUST_2.AsFloat := Z_P2;
  tblRacuniVR_PROC_POPUST_3.AsFloat := Z_P3;
  IzvediPreracun(true);
  tblRacuniVR_PROC_POPUST_4.AsFloat := Z_P4;
end;

procedure TdmOdjava.DolociZnesekSkupajRacuna;
begin
  if (tblRacuni.State = dsEdit) then begin
    IzvediPreracun(false);
    IzracunVrednostiPopusta;

    IzvediPreracun(false);
    tblRacuniZNESEK_RACUNA.AsCurrency := Roundto(tblRacuniVmesZn_Pop_4.AsCurrency, -2) +
                                         tblRacuniSTARI_DOLG.AsCurrency;
    IzvediPreracun(true);
    tblRacuniDOLG_RACUNA.AsCurrency := tblRacuniZNESEK_RACUNA.AsCurrency -
                                       tblRacuniPlacano.AsCurrency;
    tblRacuniZNESEK_RACUNA.AsCurrency := Roundto(tblRacuniVmesZn_Pop_4.AsCurrency, -2) +
                                         tblRacuniSTARI_DOLG.AsCurrency;
//    tblRacuniZNESEK_RACUNA.AsCurrency := (Round(tblRacuniVmesZn_Pop_4.AsCurrency*100)/100) +
//                                         tblRacuniSTARI_DOLG.AsCurrency;
//    tblRacuniZNESEK_RACUNA.AsCurrency := tblRacuniVmesZn_Pop_4.AsCurrency +
//                                         tblRacuniSTARI_DOLG.AsCurrency;
//    tblRacuniZNESEK_RACUNA.AsCurrency := Round(tblRacuniZNESEK_RACUNA.AsCurrency*100)/100;
//
//    tblRacuniZNESEK_RACUNA.AsFloat := tblRacuniVmesZn_Pop_4.AsFloat +
//                                         tblRacuniSTARI_DOLG.AsFloat;
//    tblRacuniZNESEK_RACUNA.AsFloat := Round(tblRacuniZNESEK_RACUNA.AsFloat*100)/100;

  end;
end;

function TdmOdjava.VrednostTock(status : integer) : Double;
var
  vr : double;
begin
  Result := 0;
  vr := 0;
  with dmOdjava do
    if (status=0) OR (status=4) OR (StornoPlacila AND (OrgCRM_placilo <> PlaciloRacuna_CRM(tblRacuniRACUN_ID.AsInteger, tblRacuniRACUN_ZAP.AsInteger) {tblRacuniTIP_PLACILO_ID.AsInteger})) then begin
      dmSQL.Query('select R.GOST_ID, (RS.KOLICINA*RS.CENA_SIT)-nvl(RS.VREDNOST_POPUSTA,0) as ZNESEK, '+
                         'R.OBRAT_ID, R.RACUN_ID, R.RACUN_ZAP, R.DATUM_RACUNA, RS.STORITEV_ID, RS.VRSTA_STORITVE, '+
                         'CRM_TOCKE('+FloatToStr(tblRacuniGOST_ID.AsFloat)+',(RS.KOLICINA*RS.CENA_SIT)-nvl(RS.VREDNOST_POPUSTA,0),R.OBRAT_ID,1,R.RACUN_ID,R.DATUM_RACUNA,RS.STORITEV_ID,RS.VRSTA_STORITVE,R.RACUN_ZAP,1) CRM_TOCKE '+
                   ' from RACUNI R, RACUN_STORITVE RS, STORITEV S '+
                  ' where nvl(S.NI_CRM,0) <> 1 '+
                    ' and RS.VRSTA_STORITVE = S.VRSTA_STORITVE '+
                    ' and RS.STORITEV_ID = S.STORITEV_ID '+
                    ' and R.RACUN_ID = RS.RACUN_ID '+
                    ' and R.RACUN_ZAP = RS.RACUN_ZAP '+
                    ' and R.RACUN_ID = '+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                    ' and R.RACUN_ZAP = '+IntToStr(tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');

      while not dmSQL.SQL.EOF do begin
//        vr := vr + dmSQL.SQL.FieldByName('ZNESEK').AsFloat;
        vr := vr + dmSQL.SQL.FieldByName('CRM_TOCKE').AsFloat;

        dmSQL.SQL.Next;
      end;
    end
    else begin
      dmSQL.Query('select GET_STTOCK_RACUN(1,'+IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                                               IntToStr(tblRacuniRACUN_ID.AsInteger)+','+
                                               IntToStr(tblRacuniRACUN_ZAP.AsInteger)+') CRM_TOCKE from dual', 'dbRecepc');
      if not dmSQL.Prazno then
        vr := dmSQL.SQL.FieldByName('CRM_TOCKE').AsFloat;

    end;

  Result := ZaokroziSIT(vr);
end;

function TdmOdjava.DiskontVrednost : Double;
begin
  Result := 0;
  with dmOdjava do
    try
      if not FaktorNaBivanje_prm then
        dmSQL.Query('select sum(DISKONT_VR) as DISKONT_VR '+
                    'from ( '+
                    'select RACUN_STORITVE.VRSTA_STORITVE, RACUN_STORITVE.STORITEV_ID, '+
                    '       RACUN_STORITVE.CENA_SIT, RACUN_STORITVE.KOLICINA, '+
                    '       RACUN_STORITVE.VREDNOST_POPUSTA, RACUN_STORITVE.CENIK_AI, '+
                    '       STORITEV.NAZIV, '+
                    '       STORITEV_KRITERIJ.NAZIV, STORITEV_KRITERIJ.FAKTOR, '+
                    '       CENIK_SESTAV_VR.CENA * decode(nvl(RACUN_STORITVE.CENA_ORG,0),0,1,RACUN_STORITVE.CENA_SIT / RACUN_STORITVE.CENA_ORG) as OSNOVA, '+
                    '       CENIK_SESTAV_VR.CENA * decode(nvl(RACUN_STORITVE.CENA_ORG,0),0,1,RACUN_STORITVE.CENA_SIT / RACUN_STORITVE.CENA_ORG) '+
                                               ' * decode(STORITEV.VRSTA_STORITVE,1,decode(nvl(RACUN_STORITVE.VEZA_ID,0),1,STORITEV_KRITERIJ.FAKTOR_V,STORITEV_KRITERIJ.FAKTOR),STORITEV_KRITERIJ.FAKTOR) as DISKONT, '+
                    '       CENIK_SESTAV_VR.CENA * decode(nvl(RACUN_STORITVE.CENA_ORG,0),0,1,RACUN_STORITVE.CENA_SIT / RACUN_STORITVE.CENA_ORG) '+
                                               ' * decode(STORITEV.VRSTA_STORITVE,1,decode(nvl(RACUN_STORITVE.VEZA_ID,0),1,STORITEV_KRITERIJ.FAKTOR_V,STORITEV_KRITERIJ.FAKTOR),STORITEV_KRITERIJ.FAKTOR) * RACUN_STORITVE.KOLICINA as DISKONT_VR '+
                    'from RACUN_STORITVE, CENIK_SEST, STORITEV, STORITEV_KRITERIJ, CENIK_SESTAV_VR '+
                    'where NVL(STORITEV_KRITERIJ.SKUPINA_ID, 1) = 1 '+
                    '  and (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 or STORITEV_KRITERIJ.OBRAT_ID=RACUN_STORITVE.OBRAT_ID) '+
                    '  and STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) '+
                    '  and (STORITEV.VRSTA_STORITVE = 1 OR (STORITEV.VRSTA_STORITVE = 2 AND STORITEV.TIP_OBROK = ''Z'')) '+
                    '  and CENIK_SEST.STORITEV_ID = STORITEV.STORITEV_ID(+) '+
                    '  and CENIK_SEST.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) '+
                    '  and CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI(+) '+
                    '  and RACUN_STORITVE.VALUTA_ID = CENIK_SESTAV_VR.VALUTA_ID '+
                    '  and RACUN_STORITVE.CENIK_AI = CENIK_SEST.CENIK_AI '+
                    '  and RACUN_STORITVE.VRSTA_STORITVE = 3 '+
                    '  and RACUN_STORITVE.RACUN_ID = '+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                    '  and RACUN_STORITVE.RACUN_ZAP = '+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                    ' union all '+
                    'select RACUN_STORITVE.VRSTA_STORITVE, RACUN_STORITVE.STORITEV_ID, '+
                    '       RACUN_STORITVE.CENA_SIT, RACUN_STORITVE.KOLICINA, RACUN_STORITVE.VREDNOST_POPUSTA, '+
                    '       RACUN_STORITVE.CENIK_AI, '+
                    '       STORITEV.NAZIV, STORITEV_KRITERIJ.NAZIV, '+
                    '       STORITEV_KRITERIJ.FAKTOR, '+
                    '       RACUN_STORITVE.CENA_SIT as OSNOVA, '+
                    '       RACUN_STORITVE.CENA_SIT * STORITEV_KRITERIJ.FAKTOR as DISKONT, '+
                    '       RACUN_STORITVE.CENA_SIT * STORITEV_KRITERIJ.FAKTOR * RACUN_STORITVE.KOLICINA as DISKONT_VR '+
                    'from RACUN_STORITVE, STORITEV, STORITEV_KRITERIJ '+
                    'where NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 '+
                    '  and (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.OBRAT_ID=RACUN_STORITVE.OBRAT_ID) '+
                    '  and STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) '+
                    '  and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) '+
                    '  and RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) '+
                    '  and RACUN_STORITVE.VRSTA_STORITVE <> 3 '+
                    '  and RACUN_STORITVE.RACUN_ID = '+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                    '  and RACUN_STORITVE.RACUN_ZAP = '+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                    ') ', 'dbRecepc')
      else if Bally_prm then
        dmSQL.Query('select trunc(sum(DISKONT_VR),2) as DISKONT_VR '+
                    'from ( '+
                //  'select (nvl(RACUN_STORITVE.VREDNOST_POPUSTA,0)-nvl(RACUN_STORITVE.VREDNOST_POPUSTA_1,0)) * SM5.K_INTERNEGA_POPUSTA as DISKONT_VR '+
                    'select (nvl(RACUN_STORITVE.VREDNOST_POPUSTA,0)-nvl(RACUN_STORITVE.VREDNOST_POPUSTA_1,0)) * nvl(STORITEV_KRITERIJ.FAKTOR, 0) as DISKONT_VR '+
                    'from RACUN_STORITVE, STORITEV, STORITEV_KRITERIJ, SM5 '+
                    'where NVL(STORITEV_KRITERIJ.SM5_ID,0) = SM5.ID(+) '+
                    '  and NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 '+
                    '  and (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.OBRAT_ID=RACUN_STORITVE.OBRAT_ID) '+
                    '  and STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) '+
                    '  and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) '+
                    '  and RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) '+
                    '  and nvl(RACUN_STORITVE.VREDNOST_POPUSTA,0) <> nvl(RACUN_STORITVE.VREDNOST_POPUSTA_1,0) '+
                    '  and RACUN_STORITVE.RACUN_ID = '+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                    '  and RACUN_STORITVE.RACUN_ZAP = '+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                    ') ', 'dbRecepc')
      else
        dmSQL.Query('select sum(DISKONT_VR) as DISKONT_VR '+
                    'from ( '+
                    'select RACUN_STORITVE.VRSTA_STORITVE, RACUN_STORITVE.STORITEV_ID, '+
                    '       RACUN_STORITVE.CENA_SIT, RACUN_STORITVE.KOLICINA, RACUN_STORITVE.VREDNOST_POPUSTA, '+
                    '       RACUN_STORITVE.CENIK_AI, RACUN_STORITVE.CENA_ORG, '+
                    '       STORITEV.NAZIV, STORITEV_KRITERIJ.NAZIV, '+
                    '       STORITEV_KRITERIJ.FAKTOR, '+
                    '       RACUN_STORITVE.CENA_SIT as OSNOVA, '+
                    '       RACUN_STORITVE.CENA_SIT * decode(STORITEV.VRSTA_STORITVE,3,decode(nvl(RACUN_STORITVE.VEZA_ID,0),1,STORITEV_KRITERIJ.FAKTOR_V,STORITEV_KRITERIJ.FAKTOR),STORITEV_KRITERIJ.FAKTOR) as DISKONT, '+
                    '       RACUN_STORITVE.CENA_SIT * decode(STORITEV.VRSTA_STORITVE,3,decode(nvl(RACUN_STORITVE.VEZA_ID,0),1,STORITEV_KRITERIJ.FAKTOR_V,STORITEV_KRITERIJ.FAKTOR),STORITEV_KRITERIJ.FAKTOR) * RACUN_STORITVE.KOLICINA as DISKONT_VR '+
                    'from RACUN_STORITVE, STORITEV, STORITEV_KRITERIJ '+
                    'where NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 '+
                    '  and (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.OBRAT_ID=RACUN_STORITVE.OBRAT_ID) '+
                    '  and STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) '+
                    '  and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) '+
                    '  and RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) '+
                    '  and RACUN_STORITVE.RACUN_ID = '+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                    '  and RACUN_STORITVE.RACUN_ZAP = '+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                    ') ', 'dbRecepc');


{prva verzija
        dmSQL.Query('select sum(DISKONT_VR) as DISKONT_VR '+
                    'from ( '+
                    'select RACUN_STORITVE.VRSTA_STORITVE, RACUN_STORITVE.STORITEV_ID, '+
                    '       RACUN_STORITVE.CENA_SIT, RACUN_STORITVE.KOLICINA, RACUN_STORITVE.VREDNOST_POPUSTA, '+
                    '       RACUN_STORITVE.CENIK_AI, RACUN_STORITVE.CENA_ORG, CENIK_VR.CENA, '+
                    '       STORITEV.NAZIV, STORITEV_KRITERIJ.NAZIV, '+
                    '       STORITEV_KRITERIJ.FAKTOR, '+
                    '       decode(nvl(RACUN_STORITVE.CENA_ORG,0),0,RACUN_STORITVE.CENA_SIT, CENIK_VR.CENA * RACUN_STORITVE.CENA_SIT / RACUN_STORITVE.CENA_ORG) as OSNOVA, '+
                    '       decode(nvl(RACUN_STORITVE.CENA_ORG,0),0,RACUN_STORITVE.CENA_SIT, CENIK_VR.CENA * RACUN_STORITVE.CENA_SIT / RACUN_STORITVE.CENA_ORG) * STORITEV_KRITERIJ.FAKTOR as DISKONT, '+
                    '       decode(nvl(RACUN_STORITVE.CENA_ORG,0),0,RACUN_STORITVE.CENA_SIT, CENIK_VR.CENA * RACUN_STORITVE.CENA_SIT / RACUN_STORITVE.CENA_ORG) * STORITEV_KRITERIJ.FAKTOR * RACUN_STORITVE.KOLICINA as DISKONT_VR '+
                    'from RACUN_STORITVE, STORITEV, STORITEV_KRITERIJ, CENIK_VR '+
                    'where NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 '+
                    '  and (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.OBRAT_ID=RACUN_STORITVE.OBRAT_ID) '+
                    '  and STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) '+
                    '  and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) '+
                    '  and RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) '+
                    '  and RACUN_STORITVE.CENIK_AI = CENIK_VR.SES_CENIK_AI(+) '+
                    '  and RACUN_STORITVE.VALUTA_ID = CENIK_VR.VALUTA_ID(+) '+
                    '  and RACUN_STORITVE.RACUN_ID = '+IntToStr(tblRacuniRACUN_ID.AsInteger)+
                    '  and RACUN_STORITVE.RACUN_ZAP = '+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                    ') ', 'dbRecepc');
}

      if not dmSQL.Prazno then
        Result := dmSQL.SQL.FieldByName('DISKONT_VR').AsFloat;
    except
    end;
end;


{--------------------------------------------------------------}

procedure TdmOdjava.IzracunajSkupajStoritve;
begin
  SkupajStoritve := 0;
  try
    dmSQL.Query('select SUM(KOLICINA*CENA_SIT) as ZNESEK from RACUN_STORITVE where RACUN_ID='+
                 IntToStr(tblRacuniRACUN_ID.AsInteger)+' and RACUN_ZAP='+
                 IntToStr(tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');
    if not dmSQL.Prazno then
      SkupajStoritve := ZaokroziSIT(dmSQL.SQL.FieldByName('ZNESEK').AsFloat);
  except
  end;
end;

procedure TdmOdjava.IzracunajSkupajPlacila;
begin
  SkupajPlacila := 0;
  try
    dmSQL.Query('select SUM(ZNESEK) as ZNESEK from RACUNI_PLACILA where RACUN_ID='+
                 IntToStr(tblRacuniRACUN_ID.AsInteger)+' and RACUN_ZAP='+
                 IntToStr(tblRacuniRACUN_ZAP.AsInteger), 'dbRecepc');
    if not dmSQL.Prazno then
      SkupajPlacila := dmSQL.SQL.FieldByName('ZNESEK').AsFloat;
  except
  end;
end;

procedure TdmOdjava.tblRacuniBeforePost(DataSet: TDataSet);
var
  Params : array[0..0] of Variant;
  TujaSifra : string;
begin
  if ShowTujaSifraRez_prm AND
     ((tblRacuniSTATUS.AsInteger in [1,4]) OR
      ((tblRacuniSTATUS.AsInteger in [0,4]) AND InfoRacun)) then begin

    TujaSifra := '';
    Params[0] := tblRacuniRACUN_ID.AsInteger;

    if Recepcija_prm='BLED_GHT' then
      dmSQL.QueryPrm('SELECT distinct R.REZERVACIJA_ID, '+
                           ' case when P.TIP_GOST_ID in (' + TG_Skupina_prm + ') then coalesce(R.TUJA_SIFRA,R.NAZIV_OSEBA) else R.TUJA_SIFRA end TUJA_SIFRA '+
                      ' FROM REZERVACIJA R, PRIJAVA P '+
                      ' WHERE    R.REZERVACIJA_ID = P.REZERVACIJA_ID '+
                           ' and P.PRIJAVA_ID IN (SELECT PRIJAVA_ID '+
                                                  ' FROM RACUNI '+
                                                  ' WHERE RACUN_ID = :R_ID '+
                                                  ' UNION ALL '+
                                                 ' SELECT PRIJAVA_ID '+
                                                  ' FROM RACUN_PRIJAVE '+
                                                  ' WHERE racun_id = :R_ID)', 'dbRecepc', Params)
    else
      dmSQL.QueryPrm('SELECT distinct R.REZERVACIJA_ID, R.TUJA_SIFRA '+
                      ' FROM REZERVACIJA R, PRIJAVA P '+
                      ' WHERE    R.REZERVACIJA_ID = P.REZERVACIJA_ID '+
                           ' and P.PRIJAVA_ID IN (SELECT PRIJAVA_ID '+
                                                  ' FROM RACUNI '+
                                                  ' WHERE RACUN_ID = :R_ID '+
                                                  ' UNION ALL '+
                                                 ' SELECT PRIJAVA_ID '+
                                                  ' FROM RACUN_PRIJAVE '+
                                                  ' WHERE racun_id = :R_ID)', 'dbRecepc', Params);
    while not dmSQL.SQL.EOF do begin

      if dmSQL.SQL.FieldByName('TUJA_SIFRA').AsString <> '' then
        TujaSifra := TujaSifra + dmSQL.SQL.FieldByName('TUJA_SIFRA').AsString + '; ';

      dmSQL.SQL.Next;
    end;

    if TujaSifra <> '' then
      TujaSifra := RTrimS(Trim(TujaSifra),';');

    if TujaSifra <> '' then
      tblRacuniTUJA_SIFRA.AsString := TujaSifra
    else if (TujaSifra = '') AND (tblRacuniTUJA_SIFRA.AsString <> '') then
      tblRacuniTUJA_SIFRA.AsString := '';
  end;
end;

procedure TdmOdjava.tblRacuniCalcFields(DataSet: TDataSet);
var
  B_Od,B_Do : TDateTime;
  Soba,JS,Valuta,Stat : LongInt;
  TipG_G,TipP_G,TipPK_G,RP, DrzId_G, Crm_G,CrmRazred_G : LongInt;
  Ime,Stat_G,Op : string;
begin
  if Preracunaj then begin
    Stat_G := '';
    TipG_G := TG_ProstiRac_prm;
    TipP_G := TP_ProstiRac_prm;
    TipPK_G:= PK_ProstiRac_prm;
    DrzId_G:= DrzavaDomaci_prm;

    if tblRacuni['TIP_PLACILO_ID']=1 then
      tblRacuni['OpisRac_Dob'] := Dobavnica_str
    else if tblRacuni['TIP_PLACILO_ID']=0 then
      tblRacuni['OpisRac_Dob'] := '    RAÈUN'
    else if tblRacuni['TIP_PLACILO_ID']=2 then
      tblRacuni['OpisRac_Dob'] := '    RAÈUN'
    else
      tblRacuni['OpisRac_Dob'] := '';

    if tblRacuniHOTEL_PROST.AsString='0' then
      tblRacuni['OpisH_P'] := Hotelski_str
    else if tblRacuniHOTEL_PROST.AsString='1' then
      tblRacuni['OpisH_P'] := Prosti_str
    else if tblRacuniHOTEL_PROST.AsString='2' then
      tblRacuni['OpisH_P'] := Zunanji_str
    else
      tblRacuni['OpisH_P'] := '';


    if DobavnicaJeFakt_prm AND (tblRacuni['TIP_PLACILO_ID']=1) then begin
      if tblRacuni['VRSTA_PROMETA_ID']=1 then
        tblRacuni['OpisRac_Dob'] := Dobavnica_str + ' - ' + 'TUJA'
      else
        tblRacuni['OpisRac_Dob'] := Dobavnica_str + ' - ' + 'DOMAÈA'
    end;

    if tblRacuniGOST_ID.Value <> 0 then begin
      DolociNazivGostaStatus(tblRacuni['GOST_ID'], Ime,Stat_G, DrzId_G,Crm_G,CrmRazred_G);
      tblRacuni['ImeGosta'] := Ime;
      tblRacuni['JeCRM'] := Crm_G;
      tblRacuni['CrmRazred'] := CrmRazred_G;
    end
    else if tblRacuniNAZIV_GOST.AsString<>'' then
      tblRacuni['ImeGosta'] := tblRacuniNAZIV_GOST.AsString;

    if tblRacuniPARTNER_ID.Value <> 0 then
      tblRacuni['ImeSkupine'] := NazivParterja(tblRacuni['PARTNER_ID'])
    else
      tblRacuni['ImeSkupine'] := '';

    if tblRacuni.State in [dsInsert,dsBrowse,dsCalcFields] then begin
      if tblRacuniPRIJAVA_ID.Value <> 0 then begin
        DolociSobo_JS_Vauto(tblRacuni['PRIJAVA_ID'], Soba,JS,Valuta);
        tblRacuni['SobaGosta'] := Soba;
        tblRacuni['JezikovnaSkupina'] := JS;
        tblRacuni['ValutaObracuna'] := Valuta;

        {tblRacuni['SobaGosta'] := StevilkaSobeGosta(tblRacuni['PRIJAVA_ID']);}
      end
      else //if Prevedi_prm then
        tblRacuni['JezikovnaSkupina'] := 2;

      if tblRacuniPRIJAVA_ID.Value <> 0 then begin
        DolociObdobjeBivanjaInTip(tblRacuni['PRIJAVA_ID'], B_Od,B_Do, TipG_G,TipP_G,TipPK_G,Op);
        tblRacuniBivaOd.Value := B_Od;
        tblRacuniBivaDo.Value := B_Do;
      end
      else begin
        tblRacuniBivaOd.Value := tblRacuniDATUM_OD.Value;
        tblRacuniBivaDo.Value := tblRacuniDATUM_OD.Value;
        TipG_G := TG_ProstiRac_prm;
        TipP_G := TP_ProstiRac_prm;
        Op     := '';
      end;
    end;


    if tblRacuni.State = dsEdit then begin
      if tblRacuniPRIJAVA_ID.Value <> 0 then begin
        DolociObdobjeBivanjaInTip(tblRacuni['PRIJAVA_ID'], B_Od,B_Do, TipG_G,TipP_G,TipPK_G,Op);
        tblRacuniBivaOd.Value := B_Od;
        tblRacuniBivaDo.Value := B_Do;
      end;
    end;


    if tblRacuni.State in [dsEdit,dsBrowse,dsCalcFields] then begin
      if SAVA_Tocka_prm AND (tblRacuni['JeCRM'] = 1) then
        tblRacuni['OpisGosta'] := 'PZ: ' + NazivCRM_razreda(tblRacuniCrmRazred.AsInteger) + ' / '
      else
        tblRacuni['OpisGosta'] := '';

      tblRacuni['OpisGosta'] := tblRacuni['OpisGosta'] + NazivStatusGosta(Stat_G);
      tblRacuni['OpisGosta'] := tblRacuni['OpisGosta'] + ' / ' +
                                NazivTipaGosta(TipG_G) + ' / ' +
                                NazivTipaPrograma(TipP_G);

      tblRacuni['OpombaGosta'] := Op;
      tblRacuni['TipGosta'] := TipG_G;
      tblRacuni['TipPrograma'] := TipP_G;
      tblRacuni['ProdajniKanal'] := TipPK_G;
      tblRacuni['Drzava'] := DrzId_G;
    end;


    if tblRacuni.State in [dsEdit,dsBrowse,dsCalcFields] then begin
      if tblRacuniPOPUST_ID_1.Value <> 0 then begin
        tblRacuni['NazivPopusta_1'] := NazivPopusta(tblRacuni['POPUST_ID_1'],Stat);
        tblRacuni['StatusPopusta_1']:= Stat;
      end;
      if tblRacuniPOPUST_ID_2.Value <> 0 then begin
        tblRacuni['NazivPopusta_2'] := NazivPopusta(tblRacuni['POPUST_ID_2'],Stat);
        tblRacuni['StatusPopusta_2']:= Stat;
      end;
      if tblRacuniPOPUST_ID_3.Value <> 0 then begin
        tblRacuni['NazivPopusta_3'] := NazivPopusta(tblRacuni['POPUST_ID_3'],Stat);
        tblRacuni['StatusPopusta_3']:= Stat;
      end;
      if tblRacuniPOPUST_ID_4.Value <> 0 then begin
        tblRacuni['NazivPopusta_4'] := NazivPopusta(tblRacuni['POPUST_ID_4'],Stat);
        tblRacuni['StatusPopusta_4']:= Stat;
      end;


      tblRacuniSkupajStoritve.AsFloat:= SkupajStoritve;

      tblRacuniVmesZn_Pop_1.Value := ZaokroziSIT(tblRacuniSkupajStoritve.AsFloat -
                                                 tblRacuniVR_PROC_POPUST_1.AsFloat -
                                                 tblRacuniZNESEK_POPUST_1.AsFloat);
      tblRacuniVmesZn_Pop_2.Value := ZaokroziSIT(tblRacuniVmesZn_Pop_1.AsFloat -
                                                 tblRacuniVR_PROC_POPUST_2.AsFloat -
                                                 tblRacuniZNESEK_POPUST_2.AsFloat);
      tblRacuniVmesZn_Pop_3.Value := ZaokroziSIT(tblRacuniVmesZn_Pop_2.AsFloat -
                                                 tblRacuniVR_PROC_POPUST_3.AsFloat -
                                                 tblRacuniZNESEK_POPUST_3.AsFloat);
      tblRacuniVmesZn_Pop_4.Value := ZaokroziSIT(tblRacuniVmesZn_Pop_3.AsFloat -
                                                 tblRacuniVR_PROC_POPUST_4.AsFloat -
                                                 tblRacuniZNESEK_POPUST_4.AsFloat);

      tblRacuniPlacano.AsFloat:= SkupajPlacila;

    end;
  end;
end;

procedure TdmOdjava.tblRacuni_storCalcFields(DataSet: TDataSet);
var
  Stor,Veza : string;
  OsnCena : double;

  function StoritevJeKoristi_crm(VrstaStor,StoritevId : integer) : boolean;
  begin
    Result := false;

    Result := CenaStoritve(tblRacuni_storCENIK_AI.AsInteger,KoristiCRM_id_prm) <> 0;

    {dmsql.query('SELECT KORISTI_CRM FROM STORITEV WHERE VRSTA_STORITVE='+inttostr(VrstaStor)+
                ' AND STORITEV_ID='+inttostr(StoritevId),'dbRecepc');
    if not dmsql.Prazno then
      Result:=dmSQL.sql.fieldbyname('KORISTI_CRM').AsInteger = 1;}
  end;

begin
  if Preracunaj then begin
    if GastroNaziv_prm AND (tblRacuni_storVRSTA_STORITVE.AsInteger = Gastro) then
      tblRacuni_stor['NazivStoritve'] := Trim(NazivObrata(tblRacuni_storCENIK_AI.AsInteger)) + ' - ' +
                                         NazivStoritve(tblRacuni_storVRSTA_STORITVE.AsInteger,
                                                       tblRacuni_storSTORITEV_ID.AsInteger)

    else if PredponaNazivCenikovRacun_prm AND (tblRacuni_storVRSTA_STORITVE.AsInteger = Bivanje) then
      tblRacuni_stor['NazivStoritve'] := NazivCenika_C(tblRacuni_storCENIK_AI.AsInteger) +
                                         NazivStoritve(tblRacuni_storVRSTA_STORITVE.AsInteger,
                                                       tblRacuni_storSTORITEV_ID.AsInteger)

    else if AvansJeRacun_prm AND (tblRacuni_storVRSTA_STORITVE.AsInteger = VrstaStor_avans_prm) then begin
      Stor := NazivStoritve(tblRacuni_storVRSTA_STORITVE.AsInteger,
                            tblRacuni_storSTORITEV_ID.AsInteger);
      Veza := ' - ' + DokumentRacuna(tblRacuni_storVEZA_ID.AsInteger,0);

      tblRacuni_stor['NazivStoritve'] := Copy(Stor,1,30-Length(Veza)) + Veza;

      {tblRacuni_stor['NazivStoritve'] := NazivStoritve(tblRacuni_storVRSTA_STORITVE.AsInteger,
                                                       tblRacuni_storSTORITEV_ID.AsInteger) + ' - ' +
                                         DokumentRacuna(tblRacuni_storVEZA_ID.AsInteger,0)}
    end
    else if DarilniBonDLL_prm AND (tblRacuni_storVRSTA_STORITVE.AsInteger = dodatne) AND (tblRacuni_storBON_ID.AsString<>'') then begin
//                             AND ((tblRacuni_storSTORITEV_ID.AsInteger=StorId_BonDZ_prm) OR
//                                  (tblRacuni_storSTORITEV_ID.AsInteger=StorId_BonDNZ_prm)) then begin
      tblRacuni_stor['NazivStoritve'] := NazivStoritve(tblRacuni_storVRSTA_STORITVE.AsInteger,
                                                       tblRacuni_storSTORITEV_ID.AsInteger) +
                                         ' - ' + tblRacuni_storBON_ID.AsString;
    end
    else if (tblRacuni_storVRSTA_STORITVE.AsInteger = dodatne)
                             AND ((tblRacuni_storSTORITEV_ID.AsInteger=StorId_BonDZ_prm) OR
                                  (tblRacuni_storSTORITEV_ID.AsInteger=StorId_BonDNZ_prm) OR
                                  (tblRacuni_storSTORITEV_ID.AsInteger=StorId_BonWEB_prm) OR
                                  (tblRacuni_storSTORITEV_ID.AsInteger = StorId_NonShow_prm) OR
                                  (tblRacuni_storSTORITEV_ID.AsInteger = StorId_Akontac_prm) OR
                                  (tblRacuni_storSTORITEV_ID.AsInteger = StorId_AkontacG_prm) OR
                                  (tblRacuni_storSTORITEV_ID.AsInteger = StorId_AkontacW_prm)) then begin
      tblRacuni_stor['NazivStoritve'] := NazivStoritve(tblRacuni_storVRSTA_STORITVE.AsInteger,
                                                       tblRacuni_storSTORITEV_ID.AsInteger) +
                                         ' - ' + tblRacuni_storBON_ID.AsString;
    end
    else
      tblRacuni_stor['NazivStoritve'] := NazivStoritve(tblRacuni_storVRSTA_STORITVE.AsInteger,
                                                       tblRacuni_storSTORITEV_ID.AsInteger);

    tblRacuni_stor['ZnesekStoritve'] := ZaokroziSIT(tblRacuni_stor['KOLICINA'] *
                                                    tblRacuni_stor['CENA_SIT']);
    tblRacuni_stor['ZnesekStor_VLT'] := {ZaokroziSIT}(tblRacuni_stor['KOLICINA'] *
                                                      tblRacuni_stor['CENA_VLT']);

    if Recepcija_prm='KRKA_ZDR' then
      tblRacuni_storStrMesto.AsString := NazivObrata(tblRacuni_storSTR_MESTO_ID.AsInteger);

    if SAVA_Tocka_prm AND (tblRacuni['JeCRM'] = 1) AND (tblRacuniGOST_ID.AsFloat<>0) AND KoristiCRM AND
      ((tblRacuni_storVRSTA_STORITVE.AsInteger = 3) OR
       ((tblRacuni_storVRSTA_STORITVE.AsInteger = dodatne) AND StoritevJeKoristi_crm(tblRacuni_storVRSTA_STORITVE.AsInteger,
                                                                                     tblRacuni_storSTORITEV_ID.AsInteger)) ) then begin

      try
        OsnCena := tblRacuni_storCENA_SIT.AsFloat;
        {if SkrijPaketIzpis_prm then
          OsnCena := tblRacuni_storCENA_SIT.AsFloat
        else
          OsnCena:=OsnovnaCenaBivanja(tblRacuni_storCENIK_AI.AsInteger,tblRacuni_storVALUTA_ID.AsInteger);}
        tblRacuni_stor['CENA_CRM'] := OsnCena;
        tblRacuni_stor['VRED_CRM'] := OsnCena;

      {  dmSQL.Query('select CENA from CENIK_VR '+
                    ' where SES_CENIK_AI = '+IntToStr(tblRacuni_storCENIK_AI.AsInteger)+
                      ' and VALUTA_ID = '+IntToStr(KoristiCRM_id_prm), 'dbRecepc');
        if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CENA').AsFloat <> 0) then begin
          tblRacuni_stor['CENA_CRM'] := dmSQL.SQL.FieldByName('CENA').AsFloat;
          tblRacuni_stor['VRED_CRM'] := tblRacuni_stor['KOLICINA'] *  dmSQL.SQL.FieldByName('CENA').AsFloat;
        end;  }
      except
      end;

    end;
  end;
end;

procedure TdmOdjava.tblRacuni_placCalcFields(DataSet: TDataSet);
var
  Naz,F_pl : string;
  P_id, M_id: LongInt;
begin
  if Preracunaj then begin
    if tblRacuni_plac['TIP_PLACILO_ID'] <> NULL then begin
      PodajNazivPlacila(tblRacuni_plac['TIP_PLACILO_ID'], Naz,P_id,M_id,F_pl);
      tblRacuni_plac['NazivPlacila'] := Naz;
      tblRacuni_plac['Popust_id'] := P_id;
      tblRacuni_plac['Metoda'] := M_id;
      tblRacuni_plac['F_PLAC'] := F_pl;
    end;

    {if tblRacuni_placPARTNER_ID.AsInteger <> 0 then}
    if tblRacuni_plac['PARTNER_ID'] <> NULL then
      tblRacuni_plac['NazivPartnerja'] := NazivParterja(tblRacuni_plac['PARTNER_ID'])
    else if Bally_prm AND (tblRacuni_placTIP_PLACILO_ID.AsInteger = PlaciloBonU_prm) then
      tblRacuni_plac['NazivPartnerja'] := tblRacuni_placTRAN_ID.AsString;
         

    if (tblRacuni_placVALUTA_ID.AsInteger = 0) OR
       (tblRacuni_placVALUTA_ID.AsInteger = VodilnaValuta_prm) then
      tblRacuni_placOznakaValute.AsString := SIT_str
    else
      tblRacuni_placOznakaValute.AsString := dmTecaji.VrniOznakoValute(tblRacuni_placVALUTA_ID.AsInteger);


    if (tblRacuni_plac['DATUM_UPDATE'] <> null) AND (tblRacuni_placREZERVACIJA_ID.AsInteger=0) AND (tblRacuni_placPOGODBA_ID.AsInteger=0)then
      tblRacuni_placDatumObroka.AsDateTime := tblRacuni_placDATUM_UPDATE.AsDateTime
    else if (tblRacuni_plac['DATUM_UPDATE'] <> null) AND (tblRacuni_placREZERVACIJA_ID.AsInteger<>0) then
      tblRacuni_placDatumObroka.AsDateTime := Int(tblRacuni_placDATUM_UPDATE.AsDateTime);



    if tblRacuni_plac['VRSTA_REKLAME'] <> NULL then begin
      if Kuponi_prm then
        tblRacuni_plac['NazivAkcije'] := NazivAkcij(tblRacuni_plac['VRSTA_REKLAME'])
      else
        tblRacuni_plac['NazivVrstaReklame'] := NazivVrstaReklame(tblRacuni_plac['VRSTA_REKLAME']);
    end;

    if (M_id in [8,11,12]) AND (tblRacuni_plac['STR_MESTO'] <> NULL) then
      tblRacuni_plac['NazivStrMesto'] := NazivSTR_MEST(tblRacuni_plac['STR_MESTO']);

    if (M_id in [8,11,12]) AND (tblRacuni_plac['LIKVIDATOR'] <> NULL) then
      tblRacuni_plac['NazivLikvidator'] := NazivOsebja(tblRacuni_plac['LIKVIDATOR']);

    if tblRacuni_plac['STAT_NALOG'] <> NULL then begin
      if DelovniNalog_prm then
        tblRacuni_plac['NazivStatNalog'] := NazivDelovniNalog(tblRacuni_plac['STAT_NALOG'])
      else
        tblRacuni_plac['NazivStatNalog'] := NazivStatisticniNalog(tblRacuni_plac['STAT_NALOG']);
    end;

  end;
end;

{------------------ Lista gostov ----------------------------}

procedure TdmOdjava.wsqlGostiCalcFields(DataSet: TDataSet);
var
  Obrat : string;
begin
  wsqlGosti['PrijavaGosta'] := 'da  ' + IntToStr(StevilkaSobeGosta(wsqlGostiPRIJAVA_ID.AsInteger));

  if wsqlGostiOBRAT_ID.AsInteger <> TekociObrat then
    Obrat := NazivObrata(wsqlGostiOBRAT_ID.AsInteger)
  else
    Obrat := '';
  wsqlGosti['ObratGosta'] := Obrat;
end;

{------------------ Lista zasedenih sob ----------------------------}
procedure TdmOdjava.ListaZasedenihSobInitDialog(Dialog: TwwLookupDlg);
begin
  Dialog.wwDBGrid1.Font.Size:=10;
  Dialog.wwDBGrid1.Font.Style:=[];

  Dialog.wwDBGrid1.TitleFont.Size:=10;
  Dialog.wwDBGrid1.TitleFont.Style:=[];

  Dialog.wwIncrementalSearch1.Font.Size:=10;
  Dialog.wwIncrementalSearch1.Font.Style:=[];

  Dialog.SearchCharacterLabel.Font.Size:=10;
  Dialog.SearchCharacterLabel.Font.Style:=[];

  Dialog.Caption := PrevedenTekst('Pregled zasedih sob');

  {wstblProstori.IndexFieldNames := 'OBRAT_ID;VRSTA_PROSTORA;STATUS_PROSTOR;PROSTOR_ID';
  wstblProstori.SetRange([TekociObrat,0,1],[TekociObrat,0,1]);}
end;

procedure TdmOdjava.wstblProstoriCalcFields(DataSet: TDataSet);
var
  Partner : string;
  StG : LongInt;
  Gost_id : double;
  Partner_id : LongInt;
begin
  if (wstblProstori.State in [dsEdit,dsBrowse,dsCalcFields]) then begin

    StG := 0;
    wstblProstori['NazivTipa'] := NazivTipaProstora(TekociObrat,
                                                    wstblProstoriVRSTA_PROSTORA.AsInteger,
                                                    wstblProstoriTIP_PROSTOR_ID.AsInteger);
    wstblProstori['StevGostov'] := StG;
    wstblProstori['ImeGosta'] := '';
    wstblProstori['ImeSkupine'] := '';

    sqlPrijave_v_sobi.Close;
    sqlPrijave_v_sobi.paramByName('Obrat').AsInteger:=TekociObrat;
    sqlPrijave_v_sobi.paramByName('Soba').AsInteger:=wstblProstori['PROSTOR_ID'];
    sqlPrijave_v_sobi.Open;

    while not sqlPrijave_v_sobi.EOF do begin
      Inc(StG);

      if StG = 1 then begin
        dmSQL.Query('select GOST_ID,SKUPINA_ID from PRIJAVA where OBRAT_ID='+IntToStr(TekociObrat)+
                    ' and PRIJAVA_ID='+IntToStr(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger), 'dbRecepc');
        if (not dmSQL.Prazno) then begin
          Gost_id    := dmSQL.SQL.FieldByName('GOST_ID').Value;
          Partner_id := dmSQL.SQL.FieldByName('SKUPINA_ID').AsInteger;

          if Partner_id <> 0 then
            Partner := NazivParterja(Partner_id)
          else
            Partner := '';

          wstblProstori['ImeGosta'] := NazivGosta(Gost_id);
          wstblProstori['ImeSkupine'] := Partner;
        end;
      end;

      sqlPrijave_v_sobi.Next;
    end;
    sqlPrijave_v_sobi.Close;

    wstblProstori['StevGostov'] := StG;
  end;
end;

{------------------ Lista racunov ----------------------------}
procedure TdmOdjava.wsqlRacuniCalcFields(DataSet: TDataSet);
begin
// Igor 21.08.2013 >>
  if wsqlRacuniGOST_ID.Value <> 0 then begin
    if wsqlRacuniNAZIV_GOST.AsString <> '' then
      wsqlRacuni['ImeGosta'] := wsqlRacuniNAZIV_GOST.AsString + ' / ' + NazivGosta(wsqlRacuniGOST_ID.Value)
    else
      wsqlRacuni['ImeGosta'] := NazivGosta(wsqlRacuniGOST_ID.Value);
  end
// Igor 21.08.2013 <<
  else
    wsqlRacuni['ImeGosta'] := wsqlRacuniNAZIV_GOST.AsString;

  if wsqlRacuniPARTNER_ID.Value <> 0 then begin
    wsqlRacuni['ImeSkupine'] := NazivParterja(wsqlRacuni['PARTNER_ID']);
  end;

  case wsqlRacuniRACUN_ZAP.AsInteger of
    0 :  wsqlRacuni['Opis_zapored'] := Koncni_str
    else wsqlRacuni['Opis_zapored'] := IntToStr(wsqlRacuni['RACUN_ZAP']) + Vmesni_str;
  end;

  case wsqlRacuniSTATUS.AsInteger of
    0 : wsqlRacuni['Opis_status'] := Odprt_str;
    1 : wsqlRacuni['Opis_status'] := Izpisan_str;
    2 : wsqlRacuni['Opis_status'] := Zakljucen_str;
    3 : wsqlRacuni['Opis_status'] := Storno_str;
    4 : wsqlRacuni['Opis_status'] := Mirovanje_str;
  end;

  case wsqlRacuniHOTEL_PROST.AsInteger of
    0 : wsqlRacuni['Opis_vrsta'] := Hotelski_str;
    1 : wsqlRacuni['Opis_vrsta'] := Prosti_str;
    2 : wsqlRacuni['Opis_vrsta'] := Zunanji_str;
  end;
end;

function TdmOdjava.IzberiRacun(ID : LongInt;
                               var Racun,Zapored : LongInt;
                               var Hotel_prost : LongInt) : boolean;
var
  {DatumUraStr : string;}
  DatumUra : TDateTime;

  procedure IzberiRacunHIT;
  var
    Rac,Zap,H_P : Integer;
  begin
    if Lista_Racunov(TekociObrat,Oblika,DatumUra, Rac,Zap,H_P) then begin
      Racun := Rac;
      Zapored := Zap;
      Hotel_prost := H_P;
      Result := true;
    end
    else begin
      Racun := 0;
      Zapored := 0;
      Hotel_prost := 0;
      Result := false;
    end;
  end;

begin
  Oblika := ID;
  DatumUra := Date+EncodeTime(5,0,0,0);
  try
    DatumUra := DatumZadnjegaObracuna(TekociObrat);
  except
  end;
  {DateTimeToString(DatumUraStr, 'dd.mm.yyyy hh:nn:ss' , Date+EncodeTime(5,0,0,0));}

  if Dokument_id_prm then
  {if Recepcija_prm = 'HIT' then}
    IzberiRacunHIT

  else begin
    with ListaRacunov do begin

      wsqlRacuni.Close;
      {wsqlRacuni.paramByName('Obrat').AsInteger:=TekociObrat;}
      wsqlRacuni.SQL.Clear;
      case Oblika of
        1 : wsqlRacuni.SQL.Add('select RACUN_ID, RACUN_ZAP, GOST_ID, PRIJAVA_ID, '+
                                      'DATUM_RACUNA, STATUS, HOTEL_PROST, PARTNER_ID, NAZIV_GOST'+
                                ' from RACUNI '+
                               ' where OBRAT_ID = '+IntToStr(TekociObrat) +
                                 ' and ((STATUS = 1) or '+
                                       '((STATUS in (2,4)) and (DATUM_RACUNA>='+FormatSQLDateTime(DatumUra) + ')))'+
                               ' order by RACUN_ID');
        2 : wsqlRacuni.SQL.Add('select RACUN_ID, RACUN_ZAP, GOST_ID, PRIJAVA_ID, '+
                                      'DATUM_RACUNA, STATUS, HOTEL_PROST, PARTNER_ID, NAZIV_GOST'+
                                ' from RACUNI '+
                               ' where OBRAT_ID = ' + IntToStr(TekociObrat) +
                               ' order by RACUN_ID');
        3 : wsqlRacuni.SQL.Add('select RACUN_ID, RACUN_ZAP, GOST_ID, PRIJAVA_ID, '+
                                      'DATUM_RACUNA, STATUS, HOTEL_PROST, PARTNER_ID, NAZIV_GOST'+
                                ' from RACUNI '+
                               ' where OBRAT_ID = '+IntToStr(TekociObrat) +
                                 ' and ((STATUS = 1) or '+
                                      // '( (STATUS = 2) and (DAVCNASTEVILKA  is NULL) and (DATUM_RACUNA>='+FormatSQLDateTime(DatumUra) + ') ) or '+
                                       '( (STATUS = 4) and (DOKUMENT_ID is NULL) and '+
                                                          '(DATUM_RACUNA>='+FormatSQLDateTime(DatumUra) + ') and '+
                                                          '(DATUM_DO >= '+FormatSQLDateTime(Int(DatumUra)) + ')))'+
//                                            (Int(tblRacuni['DATUM_DO']) >= Int(tblRacuni['DATUM_RACUNA']))

                               ' order by RACUN_ID');
        4 : wsqlRacuni.SQL.Add('select RACUN_ID, RACUN_ZAP, GOST_ID, PRIJAVA_ID, '+
                                      'DATUM_RACUNA, STATUS, HOTEL_PROST, PARTNER_ID, NAZIV_GOST'+
                                ' from RACUNI '+
                               ' where OBRAT_ID = '+IntToStr(TekociObrat) +
                                 ' and STATUS = 4'+
                               ' order by RACUN_ID');
        5 : wsqlRacuni.SQL.Add('select RACUN_ID, RACUN_ZAP, GOST_ID, PRIJAVA_ID, '+
                                      'DATUM_RACUNA, STATUS, HOTEL_PROST, PARTNER_ID, NAZIV_GOST'+
                                ' from RACUNI '+
                               ' where OBRAT_ID = '+IntToStr(TekociObrat) +
                                 ' and ((STATUS = 1) or '+
                                       '( (STATUS = 2) and (DAVCNASTEVILKA  is NULL) and (DATUM_RACUNA>='+FormatSQLDateTime(DatumUra) + ') ) or '+
                                       '( (STATUS = 4) and (DOKUMENT_ID is NULL) and '+
                                                          '(DATUM_RACUNA>='+FormatSQLDateTime(DatumUra) + ') ))'+
                               ' order by RACUN_ID');
      end;
      wsqlRacuni.Open;


      if Execute AND (wsqlRacuniRACUN_ID.Value <> 0) then begin
        Racun := wsqlRacuni['RACUN_ID'];
        Zapored := wsqlRacuni['RACUN_ZAP'];
        Hotel_prost := wsqlRacuni['HOTEL_PROST'];
        Result := true;
      end
      else begin
        Racun := 0;
        Zapored := 0;
        Hotel_prost := 0;
        Result := false;
      end;
      wsqlRacuni.Close;
    end;
  end;
end;

procedure TdmOdjava.ListaRacunovInitDialog(Dialog: TwwLookupDlg);
begin
  Dialog.wwDBGrid1.Font.Size:=10;
  Dialog.wwDBGrid1.Font.Style:=[];

  Dialog.wwDBGrid1.TitleFont.Size:=10;
  Dialog.wwDBGrid1.TitleFont.Style:=[];

  Dialog.wwIncrementalSearch1.Font.Size:=10;
  Dialog.wwIncrementalSearch1.Font.Style:=[];

  Dialog.SearchCharacterLabel.Font.Size:=10;
  Dialog.SearchCharacterLabel.Font.Style:=[];

  case Oblika of
    1 : begin
          Dialog.Caption := PrevedenTekst('Pregled današnjih raèunov');
        end;
    2 : begin
          Dialog.Caption := PrevedenTekst('Pregled raèunov');
        end;
    3 : begin
          Dialog.Caption := PrevedenTekst('STORNIRANJE RAÈUNA');
        end;
    4 : begin
          Dialog.Caption := PrevedenTekst('Pregled raèunov v mirovanju');
        end;
  end;
end;

procedure TdmOdjava.tblRacuniPostError(DataSet: TDataSet;
  E: EDatabaseError; var Action: TDataAction);
begin
  if (E is EFDDBEngineException) then
    if (E as EFDDBEngineException).Errors[0].ErrorCode = 9729 then
      DataSet.Cancel;
end;

procedure TdmOdjava.tblRacuniNewRecord(DataSet: TDataSet);
begin
  tblRacuni['RACUN_ID'] := 0;
  tblRacuni['RACUN_ZAP'] := 0;
  tblRacuni['VRSTA'] := 0;
end;

procedure TdmOdjava.ListaGostovInitDialog(Dialog: TwwLookupDlg);
begin
  Dialog.wwDBGrid1.Font.Size:=10;
  Dialog.wwDBGrid1.Font.Style:=[];

  Dialog.wwDBGrid1.TitleFont.Size:=10;
  Dialog.wwDBGrid1.TitleFont.Style:=[];

  Dialog.wwIncrementalSearch1.Font.Size:=10;
  Dialog.wwIncrementalSearch1.Font.Style:=[];

  Dialog.SearchCharacterLabel.Font.Size:=10;
  Dialog.SearchCharacterLabel.Font.Style:=[];

  Dialog.Caption := PrevedenTekst('Pregled gostov');
end;

{-----------------------------------------------------------------}

function TdmOdjava.H_P_Racuna(Racun : LongInt) : LongInt;
begin
  Result := 0;

  dmSQL.Query('select HOTEL_PROST from RACUNI where RACUN_ID='+IntToStr(Racun), 'dbRecepc');

  if (not dmSQL.Prazno) then
    Result := dmSQL.SQL.FieldByName('HOTEL_PROST').AsInteger;
end;

function H_P_Zapored_RacunaOK(Racun : LongInt) : boolean;
begin
  Result := false;

// 04.04.2019 - omogoèi sestavo proskega raèuan tudi èe je povezan v drugi raèun!!!!

  dmSQL.Query('select RACUN_ZAP from RACUNI where RACUN_ID='+IntToStr(Racun) +
                ' and HOTEL_PROST=1 order by RACUN_ZAP', 'dbRecepc');

  if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('RACUN_ZAP').AsInteger <> 0) then
    Result := true;
end;

function TdmOdjava.StatusRacuna(Racun,Zapored : LongInt) : LongInt;
begin
  Result := -1;

  dmSQL.Query('select STATUS from RACUNI ' +
               'where RACUN_ID='+IntToStr(Racun) +
                ' AND RACUN_ZAP='+IntToStr(Zapored), 'dbRecepc');

  if (not dmSQL.Prazno) then
    Result := dmSQL.SQL.FieldByName('STATUS').AsInteger;
end;

function TdmOdjava.PrijavaJePovezana(Prijava : LongInt) : boolean;
begin
  Result :=false;

  sqlPovezane_prij.Close;
  sqlPovezane_prij.SQL.Clear;
  sqlPovezane_prij.SQL.Add('select RACUN_ID, PRIJAVA_ID, PRISTOP_ZAP, STATUS ' +
                           'from RACUN_PRIJAVE ' +
                           'where PRIJAVA_ID = ' + IntToStr(Prijava) +
                            ' and STATUS<>3');
  sqlPovezane_prij.Open;

  repeat
    if (not sqlPovezane_prij.EOF) AND (sqlPovezane_prij['STATUS']<>3) AND
       ( ((Hotelski_prosti=0) AND (H_P_Racuna(sqlPovezane_prij['RACUN_ID'])=0)) OR
         ((Hotelski_prosti=1) AND H_P_Zapored_RacunaOK(sqlPovezane_prij['RACUN_ID'])) ) then
       {(Hotelski_prosti = H_P_Racuna(sqlPovezane_prij['RACUN_ID'])) then}
      Result := true;

    if not Result then
      sqlPovezane_prij.Next;

  until sqlPovezane_prij.EOF OR Result;

 { sqlPovezane_prij.Close; }
end;

function TdmOdjava.PrijavaJeNosilec(Prijava : LongInt) : boolean;
begin
// 04.04.2019
//  dmSQL.Query('select RACUN_ID from RACUNI where '+
//                     'HOTEL_PROST='+IntToStr(dmOdjava.Hotelski_prosti)+' and '+
//                     'PRIJAVA_ID='+IntToStr(Prijava)+' and '+
//                     'STATUS<>3', 'dbRecepc');
  dmSQL.Query('select RACUN_ID from RACUNI where '+
                     '((HOTEL_PROST=0) OR (HOTEL_PROST=1 and RACUN_ZAP<>0)) and '+
                     'HOTEL_PROST='+IntToStr(dmOdjava.Hotelski_prosti)+' and '+
                     'PRIJAVA_ID='+IntToStr(Prijava)+' and '+
                     'STATUS<>3', 'dbRecepc');


  Result := (not dmSQL.Prazno) AND
            (dmSQL.SQL.FieldByName('RACUN_ID').AsInteger<>0);
end;

function TdmOdjava.JeNosilecRacuna(Prijava : LongInt; var Dat_do : TDateTime) : boolean;
begin
  Dat_do := date;
  dmSQL.Query(KonvertSQL.Prevedi_SQL(
              'select RACUNI.RACUN_ID, decode(RACUNI.RACUN_ZAP,0,999,RACUNI.RACUN_ZAP) as RACUN_ZAP, RACUNI.DATUM_DO '+
               ' from RACUNI, RACUN_PRIJAVE '+
              ' where RACUNI.RACUN_ID = RACUN_PRIJAVE.RACUN_ID(+) and '+
                     'RACUNI.HOTEL_PROST='+IntToStr(dmOdjava.Hotelski_prosti)+' and '+
                     '(RACUNI.PRIJAVA_ID='+IntToStr(Prijava)+' OR RACUN_PRIJAVE.PRIJAVA_ID='+IntToStr(Prijava)+') and '+
                     'RACUNI.RACUN_ID<>'+IntToStr(dmOdjava.StRacuna_1)+' and '+
                     'RACUNI.RACUN_ID<>'+IntToStr(dmOdjava.StRacuna_2)+' and '+
                     'RACUNI.STATUS<>3 '+
              ' order by RACUNI.RACUN_ID,RACUNI.RACUN_ZAP desc'), 'dbRecepc');

  Result := (not dmSQL.Prazno) AND
            (dmSQL.SQL.FieldByName('RACUN_ID').AsInteger<>0);

  if Result then
    Dat_do := dmSQL.SQL.FieldByName('DATUM_DO').AsDateTime;
end;

function TdmOdjava.DodatnaKontrolaPovezave(Prijava : LongInt) : boolean;
var
  Gost : Double;
  Rez2,Dol2 : LongInt;
begin
  Result := true;

  if (StRezerv<>0) AND (Recepcija_prm='KRKA_ZDR') then begin

    dmSQL.Query('select GOST_ID,REZERVACIJA_ID,POSTAVKA_ID from PRIJAVA '+
                'where OBRAT_ID='+IntToStr(TekociObrat)+
                  ' and PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger<>0) then begin
      Gost := dmSQL.SQL.FieldByName('GOST_ID').Value;
      Rez2 := dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger;
      Dol2 := dmSQL.SQL.FieldByName('POSTAVKA_ID').AsInteger;

      if (StRezerv <> Rez2) OR (StDolocila <> Dol2) then begin

        dmSQL.Query(KonvertSQL.Prevedi_SQL(
                    'select count(1) CNT from ( '+
                    'select POPUST_ID, ODSTOTEK, ZNESEK, VALUTA_ID, POZICIJA, LETO_OD, LETO_DO '+
                    'from REZERV_POPUSTI '+
                    ' where POG_REZ_ID = '+IntToStr(StRezerv)+
                    '   and (nvl(DOLOCILO_ID,0)=0 or DOLOCILO_ID = '+IntToStr(StDolocila)+')'+
                    ' union all '+
                    'select POPUST_ID, ODSTOTEK, ZNESEK, VALUTA_ID, POZICIJA, LETO_OD, LETO_DO '+
                    'from REZERV_POPUSTI '+
                    ' where POG_REZ_ID = '+IntToStr(Rez2)+
                    '   and (nvl(DOLOCILO_ID,0)=0 or DOLOCILO_ID = '+IntToStr(Dol2)+')'+
                    ') a '+
                    'group by POPUST_ID, ODSTOTEK, ZNESEK, VALUTA_ID, POZICIJA, LETO_OD, LETO_DO '+
                    'having count(1) = 1'), 'dbRecepc');

        if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CNT').AsInteger=1) then begin
          Result := MessageDlg(PrevedenTekst('Gost  ')+Trim(NazivGostaIzSifranta(Gost))+
                               PrevedenTekst('  je prijavljen prek rezervacije ')+IntToStr(Rez2)+'/'+IntToStr(Dol2)+
                               PrevedenTekst(', ki ima drugaène nastavitve, kot rezervacija nosilca (')+IntToStr(StRezerv)+'/'+IntToStr(StDolocila)+')!'+#13+#13+
                               PrevedenTekst(' ALI SESTAVIMO LOÈANA RAÈUNA?'),mtWarning,[mbYes,mbNo],0)=mrNo;
        end;
      end;
    end;
  end;
end;

procedure TdmOdjava.VpisiPovezavo(Racun,Prijava : LongInt);
begin
  try
    dmSQL.Exec('insert into RACUN_PRIJAVE '+
               '(RACUN_ID,PRIJAVA_ID,PRISTOP_ZAP,STATUS) '+
               'values ('+IntToStr(StRacuna_1)+','+
                          IntToStr(Prijava)+','+
                          IntToStr(99)+','+
                          IntToStr(0)+')', 'dbRecepc');

    if Deljeni then
      dmSQL.Exec('insert into RACUN_PRIJAVE '+
                 '(RACUN_ID,PRIJAVA_ID,PRISTOP_ZAP,STATUS) '+
                 'values ('+IntToStr(StRacuna_2)+','+
                            IntToStr(Prijava)+','+
                            IntToStr(99)+','+
                            IntToStr(0)+')', 'dbRecepc');

    {dmSQL.Exec('insert into RACUN_PRIJAVE '+
               '(RACUN_ID,PRIJAVA_ID,PRISTOP_ZAP,STATUS) '+
               'values ('+IntToStr(Racun)+','+
                          IntToStr(Prijava)+','+
                          IntToStr(99)+','+
                          IntToStr(0)+')', 'dbRecepc');}
  except
//    SplosnaNapaka('Napaka pri povezavi gosta!');
  end;
end;

procedure TdmOdjava.VpisiPovezavoPrijava_odjava(Racun,Prijava : LongInt; Vpisi : boolean);
var  dmSQL1:TdmSql;
begin
  dmSQL1:=TdmSql.Create(self);
  try
    if Hotelski_prosti = 0 then
      dmSQL1.Query('select PRIJAVA_ID_ODJ from PRIJAVA_ODJAVA '+
                   ' where PRIJAVA_ID='+IntToStr(Prijava)+
                     ' and STATUS is null', 'dbRecepc')
    else
      dmSQL1.Query('select PRIJAVA_ID_ODJ from PRIJAVA_ODJAVA '+
                   ' where PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');


    while not dmSQL1.SQL.EOF do begin

      dmSQL.Query('select RACUN_ID, PRIJAVA_ID, PRISTOP_ZAP, STATUS ' +
                  'from RACUN_PRIJAVE ' +
                  'where RACUN_ID = ' + IntToStr(Racun) +
                   ' and PRIJAVA_ID = ' + IntToStr(dmSQL1.SQL.FieldByName('PRIJAVA_ID_ODJ').AsInteger)+
                   ' and STATUS<>3', 'dbRecepc');

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger=dmSQL1.SQL.FieldByName('PRIJAVA_ID_ODJ').AsInteger) then begin

        dmSQL.Exec('update RACUN_PRIJAVE set STATUS='+IntToStr(99)+
                   ' where RACUN_ID='+IntToStr(StRacuna_1)+
                     ' and PRIJAVA_ID='+IntToStr(dmSQL1.SQL.FieldByName('PRIJAVA_ID_ODJ').AsInteger), 'dbRecepc');
        if Deljeni then
          dmSQL.Exec('update RACUN_PRIJAVE set STATUS='+IntToStr(99)+
                     ' where RACUN_ID='+IntToStr(StRacuna_2)+
                       ' and PRIJAVA_ID='+IntToStr(dmSQL1.SQL.FieldByName('PRIJAVA_ID_ODJ').AsInteger), 'dbRecepc');

        if Vpisi then
          PostaviStoritvePrijaveVRacun(dmSQL1.SQL.FieldByName('PRIJAVA_ID_ODJ').AsInteger,false,true, 99);
      end
      else begin
        dmSQL.Exec('insert into RACUN_PRIJAVE '+
                   '(RACUN_ID,PRIJAVA_ID,PRISTOP_ZAP,STATUS) '+
                   'values ('+IntToStr(StRacuna_1)+','+
                              IntToStr(dmSQL1.SQL.FieldByName('PRIJAVA_ID_ODJ').AsInteger)+','+
                              IntToStr(99)+','+
                              IntToStr(99)+')', 'dbRecepc');
        if Deljeni then
          dmSQL.Exec('insert into RACUN_PRIJAVE '+
                     '(RACUN_ID,PRIJAVA_ID,PRISTOP_ZAP,STATUS) '+
                     'values ('+IntToStr(StRacuna_2)+','+
                                IntToStr(dmSQL1.SQL.FieldByName('PRIJAVA_ID_ODJ').AsInteger)+','+
                                IntToStr(99)+','+
                                IntToStr(99)+')', 'dbRecepc');

        if Vpisi then
          PostaviStoritvePrijaveVRacun(dmSQL1.SQL.FieldByName('PRIJAVA_ID_ODJ').AsInteger,true,true, 99);
      end;


      dmSQL1.SQL.Next;
    end;
  finally
    dmSQL1.Free;
//  dmSQL1:=Nil;
  end;
end;


function TdmOdjava.NovaPozicija_gib(Prijava : Integer)  : Integer;
begin
  Result := 1;
  dmSQL.Query('select Max(PREMESTITEV_ID) as POZICIJA from PREMESTITEV'+
              ' where PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');

  if (not dmSQL.Prazno) AND
     (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then
    Result := dmSQL.SQL.FieldByName('POZICIJA').AsInteger + 1;
end;

function TdmOdjava.NovaPozicija_plac(Racun,Zapored:Integer):Integer;
begin
  Result := 1;
  dmSQL.Query('select Max(POZICIJA) as POZICIJA from RACUNI_PLACILA'+
              ' where RACUN_ID='+IntToStr(Racun)+
                ' and RACUN_ZAP='+IntToStr(Zapored), 'dbRecepc');

  if (not dmSQL.Prazno) AND
     (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then
    Result := dmSQL.SQL.FieldByName('POZICIJA').AsInteger + 1;
end;

function TdmOdjava.Placilo_Zavezanec(tip_plac : integer) : integer;
begin
  Result := 0;
  with dmOdjava do
    try
      dmSQL.Query('select TIP_PLACILO_ID,ZAVEZANEC from PLACILO where TIP_PLACILO_ID='+
                  IntToStr(tip_plac), 'dbRecepc');
      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('TIP_PLACILO_ID').AsInteger = tip_plac) then
        Result := dmSQL.SQL.FieldByName('ZAVEZANEC').AsInteger;
    except
    end;
end;

function TdmOdjava.JePlaciloRacuna(R_id,Z_id, Plac : LongInt) : boolean;
begin
  Result := false;
  with dmOdjava do
    try
      dmSQL.Query('select COUNT(1) as CNT from RACUNI_PLACILA '+
                  ' where RACUN_ID='+IntToStr(R_id)+
                    ' and RACUN_ZAP='+IntToStr(Z_id)+
                    ' and TIP_PLACILO_ID='+IntToStr(Plac), 'dbRecepc');
      if not dmSQL.Prazno then
        Result := dmSQL.SQL.FieldByName('CNT').AsInteger <> 0;
    except
    end;
end;

function TdmOdjava.PlaciloRacuna_CRM(R_id,Z_id : LongInt) : integer;
begin
  Result := 0;
  with dmOdjava do
    try
      dmSQL.Query('select decode(nvl(PLACILO.OBRACUN_CRM,0),1,COUNT(1),0) as CNT_JE_CRM, '+
                         'decode(nvl(PLACILO.OBRACUN_CRM,0),0,COUNT(1),0) as CNT_NI_CRM '+
                   ' from RACUNI_PLACILA, PLACILO '+
                  ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                 //   ' and nvl(PLACILO.OBRACUN_CRM,0) <> 1 '+
                    ' and RACUN_ID='+IntToStr(R_id)+
                    ' and RACUN_ZAP='+IntToStr(Z_id)+
                  'group by nvl(PLACILO.OBRACUN_CRM,0)', 'dbRecepc');
      if (not dmSQL.Prazno) then begin
        if (dmSQL.SQL.FieldByName('CNT_JE_CRM').AsInteger > 0) then
          Result := 1    // JE OBRACUN_CRM
        else if (dmSQL.SQL.FieldByName('CNT_NI_CRM').AsInteger > 0) then
          Result := 2;   // NI OBRACUN_CRM
      end;
    except
    end;
end;

function TdmOdjava.MetodaPlacila(tip_plac : integer) : integer;
begin
  Result := 0;
  with dmOdjava do
    try
      dmSQL.Query('select TIP_PLACILO_ID,METODA from PLACILO where TIP_PLACILO_ID='+
                  IntToStr(tip_plac), 'dbRecepc');
      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('TIP_PLACILO_ID').AsInteger = tip_plac) then
        Result := dmSQL.SQL.FieldByName('METODA').AsInteger;
    except
    end;
end;

// Igor 13.01.2014 >>
function TdmOdjava.PopustPlacila(tip_plac : integer) : integer;
begin
  Result := 0;
  with dmOdjava do
    try
      dmSQL.Query('select TIP_PLACILO_ID,POPUST_ID from PLACILO where TIP_PLACILO_ID='+
                  IntToStr(tip_plac), 'dbRecepc');
      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('TIP_PLACILO_ID').AsInteger = tip_plac) then
        Result := dmSQL.SQL.FieldByName('POPUST_ID').AsInteger;
    except
    end;
end;
// Igor 13.01.2014 <<

function TdmOdjava.VrstaPromete : Integer;
begin
  if Pavsal then
    Result := 2

  else begin
    Result := 0;

    if DobavnicaJeFakt_prm AND DeviznaCena AND (tblRacuniTIP_PLACILO_ID.AsInteger=1) then begin
      dmSQL.Query('select DRZAVA_ID from GOST where GOST_ID='+FloatToStr(tblRacuniGOST_ID.AsFloat), 'dbRecepc');
      if (not dmSQL.SQL.Eof) AND (dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger<>0) then begin

        if dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger<>1 then
          Result := 1

      end;
    end;
  end;
end;



function TdmOdjava.NovaPozicija(Racun,Zapored:Integer):Integer;
begin
  Result := 1;
  dmSQL.Query('select Max(POZICIJA) as POZICIJA from RACUN_STORITVE'+
              ' where RACUN_ID='+IntToStr(Racun)+
                ' and RACUN_ZAP='+IntToStr(Zapored), 'dbRecepc');

  if (not dmSQL.Prazno) AND
     (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then
    Result := dmSQL.SQL.FieldByName('POZICIJA').AsInteger + 1;
end;

procedure TdmOdjava.VpisiStoritevPrijavi(Vrsta,Stor_id,Cen_AI : LongInt;
                                         Kolicina,Cena : Double;
                                         R_id,R_zap,SM_id : LongInt);
var
  Pozic : Integer;
  DatumUraStr,DatumStr,Cena_str,Kolic_str : string;
  Sedaj,Danes,Vpis : TDateTime;
begin
  Pozic := NovaPozicija_gib(tblRacuni['PRIJAVA_ID']);
  if tblRacuni['DATUM_DO']<Date then
    Vpis := tblRacuniDATUM_DO.AsDateTime
  else
    Vpis := Now;
  Sedaj := Now;
  Danes := Date;
  {DateTimeToString(DatumUraStr, 'dd.mm.yyyy hh:nn:ss' , Now);}
  str(Cena:16:5,Cena_str);
  str(Kolicina:13:2,Kolic_str);

  if R_id<>0 then    {odjavljen gost}
    dmSQL.Exec('insert into PREMESTITEV '+
                 '(PRIJAVA_ID,PREMESTITEV_ID,OBRAT_ID,STATUS,PRIJAVLJEN,IZPIS_DANE,NAC_OBR_STORITEV,'+
                  'DAT_ZAC,DAT_KON,VRSTA_PROSTORA,VRSTA_STORITVE,STORITEV_ID,CENIK_AI,'+
                  'KOLICINA,VALUTA_ID,CENA_SIT,CENA_VLT,OSEBA_ID,RECEPTOR_ID,'+
                  'RACUN_ID_PLACILO,RACUN_ZAP_PLACILO,DAT_PLACILO) '+
                 'values ('+IntToStr(tblRacuni['PRIJAVA_ID'])+','+
                            IntToStr(Pozic)+','+
                            IntToStr(tblRacuni['OBRAT_ID'])+','+
                            #39+'N'+#39+',' + #39+'N'+#39+',' + '0' +','+
                            IntToStr(Hotelski_prosti)+','+
                            FormatSQLDateTime(Sedaj)+','+
                            FormatSQLDateTime(Sedaj)+','+
                           '0' +','+
                            IntToStr(Vrsta)+','+
                            IntToStr(Stor_ID)+','+
                            IntToStr(Cen_AI)+','+
                            Kolic_str+','+
                            IntToStr(VodilnaValuta_prm)+','+
                            Cena_str+','+
                           '0' +','+
                            IntToStr(SM_id)+','+
                            IntToStr(TekocaOseba)+','+
                            IntToStr(R_id)+','+
                            IntToStr(R_zap)+','+
                            FormatSQLDate(Danes)+')', 'DBRECEPC')
  else if PosameznaStoritev then    {racun za posamezno storitev}
    dmSQL.Exec('insert into PREMESTITEV '+
                 '(PRIJAVA_ID,PREMESTITEV_ID,OBRAT_ID,STATUS,PRIJAVLJEN,IZPIS_DANE,NAC_OBR_STORITEV,'+
                  'DAT_ZAC,DAT_KON,VRSTA_PROSTORA,VRSTA_STORITVE,STORITEV_ID,CENIK_AI,'+
                  'KOLICINA,VALUTA_ID,CENA_SIT,CENA_VLT,OSEBA_ID,RECEPTOR_ID,'+
                  'RACUN_ZAP_PLACILO) '+
                 'values ('+IntToStr(tblRacuni['PRIJAVA_ID'])+','+
                            IntToStr(Pozic)+','+
                            IntToStr(tblRacuni['OBRAT_ID'])+','+
                            #39+'N'+#39+',' + #39+'D'+#39+',' + '0' +','+
                            IntToStr(Hotelski_prosti)+','+
                            FormatSQLDateTime(Sedaj)+','+
                            FormatSQLDateTime(Sedaj)+','+
                           '0' +','+
                            IntToStr(Vrsta)+','+
                            IntToStr(Stor_ID)+','+
                            IntToStr(Cen_AI)+','+
                            Kolic_str+','+
                            IntToStr(VodilnaValuta_prm)+','+
                            Cena_str+','+
                           '0' +','+
                            IntToStr(SM_id)+','+
                            IntToStr(TekocaOseba)+','+
                            IntToStr(999)+')', 'DBRECEPC')
  else
    dmSQL.Exec('insert into PREMESTITEV '+
                 '(PRIJAVA_ID,PREMESTITEV_ID,OBRAT_ID,STATUS,PRIJAVLJEN,IZPIS_DANE,NAC_OBR_STORITEV,'+
                  'DAT_ZAC,DAT_KON,VRSTA_PROSTORA,VRSTA_STORITVE,STORITEV_ID,CENIK_AI,'+
                  'KOLICINA,VALUTA_ID,CENA_SIT,CENA_VLT,OSEBA_ID,RECEPTOR_ID) '+
                 'values ('+IntToStr(tblRacuni['PRIJAVA_ID'])+','+
                            IntToStr(Pozic)+','+
                            IntToStr(tblRacuni['OBRAT_ID'])+','+
                            #39+'N'+#39+',' + #39+'D'+#39+',' + '0' +','+
                            IntToStr(Hotelski_prosti)+','+
                            FormatSQLDateTime(Vpis)+','+
                            FormatSQLDateTime(Sedaj)+','+
                           '0' +','+
                            IntToStr(Vrsta)+','+
                            IntToStr(Stor_ID)+','+
                            IntToStr(Cen_AI)+','+
                            Kolic_str+','+
                            IntToStr(VodilnaValuta_prm)+','+
                            Cena_str+','+
                           '0' +','+
                            IntToStr(SM_id)+','+
                            IntToStr(TekocaOseba)+')', 'DBRECEPC');
end;

procedure TdmOdjava.BrisiStoritevPrijave(Prijava, Vrsta, Storitev : LongInt;
                               Kolicina,Cena : Double);
var
  kol,cen : string;
begin
  str(Kolicina:13:2,kol);
  str(Cena:16:5,cen);

  dmSQL.Exec('delete PREMESTITEV where KOLICINA='+kol+
                                 ' and CENA_SIT='+cen+
                                 ' and VRSTA_STORITVE='+IntToStr(Vrsta)+
                                 ' and STORITEV_ID='+IntToStr(Storitev)+
                                 ' and PRIJAVA_ID='+IntToStr(Prijava)+
                                 ' and PREMESTITEV_ID='+
                                    '(select Max(PREMESTITEV_ID) from PREMESTITEV '+
                                      'where KOLICINA='+kol+
                                       ' and CENA_SIT='+cen+
                                       ' and VRSTA_STORITVE='+IntToStr(Vrsta)+
                                       ' and STORITEV_ID='+IntToStr(Storitev)+
                                       ' and PRIJAVA_ID='+IntToStr(Prijava)+')', 'dbRecepc');
end;

procedure TdmOdjava.BrisiStoritevPrijaveNic(R_id,R_zap, Vrsta, Storitev : LongInt;
                               Kolicina,Cena : Double);
var
  kol,cen : string;
begin
  str(Kolicina:13:2,kol);
  str(Cena:16:5,cen);

  dmSQL.Exec('delete PREMESTITEV where KOLICINA='+kol+
                                 ' and CENA_SIT='+cen+
                                 ' and VRSTA_STORITVE='+IntToStr(Vrsta)+
                                 ' and STORITEV_ID='+IntToStr(Storitev)+
                                 ' and PRIJAVA_ID='+IntToStr(0)+
                                 ' and RACUN_ID_PLACILO='+IntToStr(R_id)+
                                 ' and RACUN_ZAP_PLACILO='+IntToStr(R_zap), 'dbRecepc');

  if dmSQL.SQL.RowsAffected = 0 then
    BrisiStoritevPrijave(0, Vrsta, Storitev, Kolicina,Cena);
end;


procedure TdmOdjava.PostaviStoritvePrijaveVRacun(Prijava : LongInt; Prvi_vpis,Up_down : boolean; StatPrij : Integer);
var
  Celoten,Odjavljen,Negativ,NiFiksnaCena,GostJePrijavljen,DnevnaCena : boolean;
  Datum_prihoda,Datum_odhoda,DatumR_Od,DatumR_Do, DatumOd,DatumDo, DatumStoritve : TDateTime;
  Tip_G, Tip_P, Tip_PK, Drz_id, VezaVikend, Oblika_storitve, Soba_id,TipP_id,Prij_id : LongInt;
  Gost_Id : Double;

  dmSQL1 : TdmSql;
  PonoviPaket,StopRazbijPaket : boolean;
  Pozicija,PozicijaB : LongInt;

  SezPaketa : TList;

  procedure Dodaj(K : integer; C1,C2 : Double);
  var
    I : integer;
    Obstaja : boolean;
  begin
    Obstaja := false;
    for I:=0 to SezPaketa.Count-1 do
      with TElPaketa(SezPaketa.Items[I]) do begin
        if (C_SIT = C1) AND (C_VLT = C2) then begin
          Kol := Kol + K;
          Obstaja := true;
          Break;
        end;
      end;

    if not Obstaja then
      SezPaketa.Add(Pointer(TElPaketa.Create(K,C1,C2)));
  end;

  procedure PobrisiSeznam;
  var
    I : Integer;
  begin
    for I:=0 to SezPaketa.Count-1 do
      TElPaketa(SezPaketa.Items[I]).Free;
    SezPaketa.Free;
  end;


  procedure VpisiStoritevVRacun(Cen_AI,Vrsta,Sifra : Integer;
                                Cena_SIT,Cena_VLT,Cena_Dajatev : Double;
                                Valuta : integer; Koliko : Double; Datum : TDateTime;
                                Izpis_DN, SM_id : integer; Pog_id : Double; Receptor_id, Vikend,OblikaStor : integer;
                                SM_Z,SM_K,SM_V : integer);
  var
    SM, SM_paketa, C_ai : integer;
    HK_R_ID : double;
    Racun : LongInt;
    KolOld : Double;

    Tarifa : integer;
    Procent : Double;

    SifraTT : LongInt;
    C_TT_SIT, C_TT_VLT : Double;
    TT_OK : boolean;

    function ZapisObstaja(var KolOld : Double) : boolean;
    var
      c_sit,c_vlt : string;
    begin
      if AnalitRacun_prm AND
        (  ((Recepcija_prm='BLED_GHT') AND (Vrsta>=Gastro)) OR
           ((Recepcija_prm<>'BLED_GHT') AND (Vrsta>Dajatve)) ) then
        Result := false

      else if (Vrsta>Dajatve) AND (Cen_AI<>0) AND (Cen_AI<100) then begin
        str(Cena_SIT:16:5,c_sit);
        str(Cena_VLT:16:5,c_vlt);
        Result := false;
        KolOld := 0;

        with dmOdjava do begin
          dmSQL.Query('select POZICIJA,KOLICINA from RACUN_STORITVE'+
                      ' where RACUN_ID='+IntToStr(Racun)+
                        ' and RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                        ' and VRSTA_STORITVE='+IntToStr(Vrsta)+
                        ' and STORITEV_ID='+IntToStr(Sifra)+
                        ' and STR_MESTO_ID='+IntToStr(SM_id)+
                        ' and CENIK_AI='+IntToStr(Cen_AI)+
                        ' and CENA_SIT='+c_sit+
                        ' and CENA_VLT='+c_vlt+
                        ' and VALUTA_ID='+IntToStr(Valuta)+
                        ' and TARIFA_ID='+IntToStr(Tarifa)+
                        ' and VEZA_ID='+IntToStr(Vikend)+
                        ' and OBLIKA_STORITVE='+IntToStr(OblikaStor)+
                        ' and DRZAVA_ID='+IntToStr(Drz_id)+
                        ' and TIP_GOST_ID='+IntToStr(Tip_G)+
                        ' and TIP_PROGRAM_ID='+IntToStr(Tip_P)+
                        ' and TIP_PK_ID='+IntToStr(Tip_PK)+
                        ' and HK_RACUN_ID='+FloatToStr(HK_R_ID)+
                        ' and PRIJAVA_ID='+IntToStr(Prij_id)+
                        ' and KUHINJA_ID='+IntToStr(SM_Z)+
                        ' and KUHINJA_ID_K='+IntToStr(SM_K)+
                        ' and KUHINJA_ID_V='+IntToStr(SM_V)+
                        ' and DATUM='+FormatSQLDate(Datum)+
                        ' and IZPIS_DANE='+IntToStr(Izpis_DN), 'dbRecepc');

          Result := (not dmSQL.Prazno) AND
                    (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0);
          if Result then begin
            KolOld := dmSQL.SQL.FieldByName('KOLICINA').AsFloat;
            Pozicija := dmSQL.SQL.FieldByName('POZICIJA').AsInteger;
          end;
        end;
      end

      else begin
        str(Cena_SIT:16:5,c_sit);
        str(Cena_VLT:16:5,c_vlt);
        Result := false;
        KolOld := 0;

        with dmOdjava do begin
          dmSQL.Query('select POZICIJA,KOLICINA from RACUN_STORITVE'+
                      ' where RACUN_ID='+IntToStr(Racun)+
                        ' and RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                        ' and VRSTA_STORITVE='+IntToStr(Vrsta)+
                        ' and STORITEV_ID='+IntToStr(Sifra)+
                        ' and STR_MESTO_ID='+IntToStr(SM_id)+
                        ' and CENA_SIT='+c_sit+
                        ' and CENA_VLT='+c_vlt+
                        ' and VALUTA_ID='+IntToStr(Valuta)+
                        ' and TARIFA_ID='+IntToStr(Tarifa)+
                        ' and VEZA_ID='+IntToStr(Vikend)+
                        ' and OBLIKA_STORITVE='+IntToStr(OblikaStor)+
                        ' and DRZAVA_ID='+IntToStr(Drz_id)+
                        ' and TIP_GOST_ID='+IntToStr(Tip_G)+
                        ' and TIP_PROGRAM_ID='+IntToStr(Tip_P)+
                        ' and TIP_PK_ID='+IntToStr(Tip_PK)+
                        ' and HK_RACUN_ID='+FloatToStr(HK_R_ID)+
                        ' and PRIJAVA_ID='+IntToStr(Prij_id)+
                        ' and KUHINJA_ID='+IntToStr(SM_Z)+
                        ' and KUHINJA_ID_K='+IntToStr(SM_K)+
                        ' and KUHINJA_ID_V='+IntToStr(SM_V)+
                        ' and DATUM='+FormatSQLDate(Datum)+
                        ' and IZPIS_DANE='+IntToStr(Izpis_DN), 'dbRecepc');

          Result := (not dmSQL.Prazno) AND
                    (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0);
          if Result then begin
            KolOld := dmSQL.SQL.FieldByName('KOLICINA').AsFloat;
            Pozicija := dmSQL.SQL.FieldByName('POZICIJA').AsInteger;
          end;
        end;
      end;
    end;

    procedure PobrisiZapis;
    var
      c_sit,c_vlt,kol : string;
    begin
      str(Cena_SIT:16:5,c_sit);
      str(Cena_VLT:16:5,c_vlt);

      with dmOdjava do begin
        if (Vrsta>Dajatve) AND (Cen_AI<>0) AND (Cen_AI<100) then
          dmSQL.Exec('delete RACUN_STORITVE '+
                     ' where RACUN_ID='+IntToStr(Racun)+
                       ' and RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                       ' and VRSTA_STORITVE='+IntToStr(Vrsta)+
                       ' and STORITEV_ID='+IntToStr(Sifra)+
                       ' and STR_MESTO_ID='+IntToStr(SM_id)+
                       ' and CENIK_AI='+IntToStr(Cen_AI)+
                       ' and CENA_SIT='+c_sit+
                       ' and CENA_VLT='+c_vlt+
                       ' and VALUTA_ID='+IntToStr(Valuta)+
                       ' and TARIFA_ID='+IntToStr(Tarifa)+
                       ' and VEZA_ID='+IntToStr(Vikend)+
                       ' and OBLIKA_STORITVE='+IntToStr(OblikaStor)+
                       ' and DRZAVA_ID='+IntToStr(Drz_id)+
                       ' and TIP_GOST_ID='+IntToStr(Tip_G)+
                       ' and TIP_PROGRAM_ID='+IntToStr(Tip_P)+
                       ' and TIP_PK_ID='+IntToStr(Tip_PK)+
                       ' and HK_RACUN_ID='+FloatToStr(HK_R_ID)+
                       ' and PRIJAVA_ID='+IntToStr(Prij_id)+
                       ' and KUHINJA_ID='+IntToStr(SM_Z)+
                       ' and KUHINJA_ID_K='+IntToStr(SM_K)+
                       ' and KUHINJA_ID_V='+IntToStr(SM_V)+
                       ' and DATUM='+FormatSQLDate(Datum)+
                       ' and IZPIS_DANE='+IntToStr(Izpis_DN), 'dbRecepc')
        else
          dmSQL.Exec('delete RACUN_STORITVE '+
                     ' where RACUN_ID='+IntToStr(Racun)+
                       ' and RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                       ' and VRSTA_STORITVE='+IntToStr(Vrsta)+
                       ' and STORITEV_ID='+IntToStr(Sifra)+
                       ' and STR_MESTO_ID='+IntToStr(SM_id)+
                       ' and CENA_SIT='+c_sit+
                       ' and CENA_VLT='+c_vlt+
                       ' and VALUTA_ID='+IntToStr(Valuta)+
                       ' and TARIFA_ID='+IntToStr(Tarifa)+
                       ' and VEZA_ID='+IntToStr(Vikend)+
                       ' and OBLIKA_STORITVE='+IntToStr(OblikaStor)+
                       ' and DRZAVA_ID='+IntToStr(Drz_id)+
                       ' and TIP_GOST_ID='+IntToStr(Tip_G)+
                       ' and TIP_PROGRAM_ID='+IntToStr(Tip_P)+
                       ' and TIP_PK_ID='+IntToStr(Tip_PK)+
                       ' and HK_RACUN_ID='+FloatToStr(HK_R_ID)+
                       ' and PRIJAVA_ID='+IntToStr(Prij_id)+
                       ' and KUHINJA_ID='+IntToStr(SM_Z)+
                       ' and KUHINJA_ID_K='+IntToStr(SM_K)+
                       ' and KUHINJA_ID_V='+IntToStr(SM_V)+
                       ' and DATUM='+FormatSQLDate(Datum)+
                       ' and IZPIS_DANE='+IntToStr(Izpis_DN), 'dbRecepc');
      end;
    end;

    procedure PopraviVrednosti;
    var
      c_sit,c_vlt,kol : string;
    begin
      str(Cena_SIT:16:5,c_sit);
      str(Cena_VLT:16:5,c_vlt);
      str(Koliko:13:2,kol);

      with dmOdjava do begin
        if (Vrsta>Dajatve) AND (Cen_AI<>0) AND (Cen_AI<100) then
          dmSQL.Exec('update RACUN_STORITVE set KOLICINA = KOLICINA +'+kol+
                     ' where RACUN_ID='+IntToStr(Racun)+
                       ' and RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                       ' and VRSTA_STORITVE='+IntToStr(Vrsta)+
                       ' and STORITEV_ID='+IntToStr(Sifra)+
                       ' and STR_MESTO_ID='+IntToStr(SM_id)+
                       ' and CENIK_AI='+IntToStr(Cen_AI)+
                       ' and CENA_SIT='+c_sit+
                       ' and CENA_VLT='+c_vlt+
                       ' and VALUTA_ID='+IntToStr(Valuta)+
                       ' and TARIFA_ID='+IntToStr(Tarifa)+
                       ' and VEZA_ID='+IntToStr(Vikend)+
                       ' and OBLIKA_STORITVE='+IntToStr(OblikaStor)+
                       ' and DRZAVA_ID='+IntToStr(Drz_id)+
                       ' and TIP_GOST_ID='+IntToStr(Tip_G)+
                       ' and TIP_PROGRAM_ID='+IntToStr(Tip_P)+
                       ' and TIP_PK_ID='+IntToStr(Tip_PK)+
                       ' and HK_RACUN_ID='+FloatToStr(HK_R_ID)+
                       ' and PRIJAVA_ID='+IntToStr(Prij_id)+
                       ' and KUHINJA_ID='+IntToStr(SM_Z)+
                       ' and KUHINJA_ID_K='+IntToStr(SM_K)+
                       ' and KUHINJA_ID_V='+IntToStr(SM_V)+
                       ' and DATUM='+FormatSQLDate(Datum)+
                       ' and IZPIS_DANE='+IntToStr(Izpis_DN), 'dbRecepc')
        else
          dmSQL.Exec('update RACUN_STORITVE set KOLICINA = KOLICINA +'+kol+
                     ' where RACUN_ID='+IntToStr(Racun)+
                       ' and RACUN_ZAP='+IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                       ' and VRSTA_STORITVE='+IntToStr(Vrsta)+
                       ' and STORITEV_ID='+IntToStr(Sifra)+
                       ' and STR_MESTO_ID='+IntToStr(SM_id)+
                       ' and CENA_SIT='+c_sit+
                       ' and CENA_VLT='+c_vlt+
                       ' and VALUTA_ID='+IntToStr(Valuta)+
                       ' and TARIFA_ID='+IntToStr(Tarifa)+
                       ' and VEZA_ID='+IntToStr(Vikend)+
                       ' and OBLIKA_STORITVE='+IntToStr(OblikaStor)+
                       ' and DRZAVA_ID='+IntToStr(Drz_id)+
                       ' and TIP_GOST_ID='+IntToStr(Tip_G)+
                       ' and TIP_PROGRAM_ID='+IntToStr(Tip_P)+
                       ' and TIP_PK_ID='+IntToStr(Tip_PK)+
                       ' and HK_RACUN_ID='+FloatToStr(HK_R_ID)+
                       ' and PRIJAVA_ID='+IntToStr(Prij_id)+
                       ' and KUHINJA_ID='+IntToStr(SM_Z)+
                       ' and KUHINJA_ID_K='+IntToStr(SM_K)+
                       ' and KUHINJA_ID_V='+IntToStr(SM_V)+
                       ' and DATUM='+FormatSQLDate(Datum)+
                       ' and IZPIS_DANE='+IntToStr(Izpis_DN), 'dbRecepc');
      end;
    end;

    procedure VstaviNoviZapis;
    var
      Pozic : Integer;
      c_sit,c_vlt,c_taks,kol,proc : string;
      OK : boolean;
    begin
//      PodajTarifoInProcentStoritve(Vrsta,Sifra, Tarifa, Procent);

      if Tarifa=0 then begin
        if (Recepcija_prm='KRKA_ZDR') AND (Vrsta=8) then begin
          try
            dmSQL.Exec('INSERT INTO STORITEV '+
                          '(VRSTA_STORITVE, STORITEV_ID, NAZIV, POPUST_VRSTA, TARIFA_ID, STS_AKT, KRITERIJ_ID_1) '+
                          '(SELECT 8, NIVO4.NIVO4_ID, NIVO4.NAZIV_ZA_RAC, 8, NIVO4.TARIFA_ID, 0, NIVO2.KRITERIJ_ID '+
                            ' FROM NIVO4, NIVO2 '+
                           ' WHERE NIVO4.NIVO2_ID = NIVO2.NIVO2_ID '+
                             ' and NIVO4.NIVO4_ID = '+IntToStr(Sifra)+')', 'dbRecepc');
          except
          end;

          PodajTarifoInProcentStoritve(Vrsta,Sifra, Tarifa, Procent);

          OK := Tarifa <> 0;
        end
        else
          OK := false;

        if not OK then
          Application.MessageBox(PChar(PrevedenTekst(' Storitev ')+ NazivVrsteStoritve(Vrsta) + ' ' +
                                                                    NazivStoritve(Vrsta,Sifra) +
                                       PrevedenTekst(' s šifro ')+ IntToStr(Sifra) +
                                       PrevedenTekst(' nima pravilnih podatkov. ')+#13+#13+
                                       PrevedenTekst('PREVERI ŠIFRANT STORITEV IN PONOVI SESTAVO RAÈUNA!')
                                       ),
                                 PChar(PrevedenTekst('Napaka')),
                                 MB_ICONHAND+MB_OK);
      end;

      str(Cena_SIT:16:5,c_sit);
      str(Cena_VLT:16:5,c_vlt);
      str(Cena_Dajatev:16:5,c_taks);
      str(Koliko:13:2,kol);
      str(Procent:13:2,proc);

      with dmOdjava do begin
        Pozic := NovaPozicija(Racun,tblRacuni['RACUN_ZAP']);
        Pozicija := Pozic;

        if Vrsta = bivanje then
          dmSQL.Exec('insert into RACUN_STORITVE '+
                     '(RACUN_ID,RACUN_ZAP,POZICIJA,VRSTA_STORITVE,STORITEV_ID,'+
                      'CENA_SIT,CENA_VLT,CENA_ORG,CENA_TAKSE,KOLICINA,VALUTA_ID,OBRAT_ID,STR_MESTO_ID,'+
                      'STATUS,TARIFA_ID,DAVEK_PROC,CENIK_AI,DATUM,VEZA_ID,DRZAVA_ID,TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID,'+
                      'HK_RACUN_ID, OBLIKA_STORITVE, PRIJAVA_ID, KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V, IZPIS_DANE) '+
                     'values ('+IntToStr(Racun)+','+
                                IntToStr(tblRacuniRACUN_ZAP.AsInteger)+','+
                                IntToStr(Pozic)+','+
                                IntToStr(Vrsta)+','+
                                IntToStr(Sifra)+','+
                                c_sit+','+
                                c_vlt+','+
                                c_sit+','+
                                c_taks+','+
                                kol+','+
                                IntToStr(Valuta)+','+
                                IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                                IntToStr(SM_id)+','+
                                IntToStr(tblRacuniSTATUS.AsInteger)+','+
                                IntToStr(Tarifa)+','+
                                proc+','+
                                IntToStr(Cen_AI)+','+
                                FormatSQLDate(Datum)+','+
                                IntToStr(Vikend)+','+
                                IntToStr(Drz_id)+','+
                                IntToStr(Tip_G)+','+
                                IntToStr(Tip_P)+','+
                                IntToStr(Tip_PK)+','+
                                FloatToStr(HK_R_ID)+','+
                                IntToStr(OblikaStor)+','+
                                IntToStr(Prij_id)+','+
                                IntToStr(SM_Z)+','+
                                IntToStr(SM_K)+','+
                                IntToStr(SM_V)+','+
                                IntToStr(Izpis_DN)+')', 'DBRECEPC')
        else
          dmSQL.Exec('insert into RACUN_STORITVE '+
                     '(RACUN_ID,RACUN_ZAP,POZICIJA,VRSTA_STORITVE,STORITEV_ID,'+
                      'CENA_SIT,CENA_VLT,CENA_TAKSE,KOLICINA,VALUTA_ID,OBRAT_ID,STR_MESTO_ID,'+
                      'STATUS,TARIFA_ID,DAVEK_PROC,CENIK_AI,DATUM,VEZA_ID,DRZAVA_ID,TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID,'+
                      'HK_RACUN_ID, OBLIKA_STORITVE, PRIJAVA_ID, KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V, IZPIS_DANE) '+
                     'values ('+IntToStr(Racun)+','+
                                IntToStr(tblRacuniRACUN_ZAP.AsInteger)+','+
                                IntToStr(Pozic)+','+
                                IntToStr(Vrsta)+','+
                                IntToStr(Sifra)+','+
                                c_sit+','+
                                c_vlt+','+
                                c_taks+','+
                                kol+','+
                                IntToStr(Valuta)+','+
                                IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                                IntToStr(SM_id)+','+
                                IntToStr(tblRacuniSTATUS.AsInteger)+','+
                                IntToStr(Tarifa)+','+
                                proc+','+
                                IntToStr(Cen_AI)+','+
                                FormatSQLDate(Datum)+','+
                                IntToStr(Vikend)+','+
                                IntToStr(Drz_id)+','+
                                IntToStr(Tip_G)+','+
                                IntToStr(Tip_P)+','+
                                IntToStr(Tip_PK)+','+
                                FloatToStr(HK_R_ID)+','+
                                IntToStr(OblikaStor)+','+
                                IntToStr(Prij_id)+','+
                                IntToStr(SM_Z)+','+
                                IntToStr(SM_K)+','+
                                IntToStr(SM_V)+','+
                                IntToStr(Izpis_DN)+')', 'DBRECEPC');
      end;
    end;

    procedure ObdelajDevizneZneske;
    begin
       { podaj DeviznaCena le v primeru, ko so na raèunu devizne cene. Po sestavi vseh storitev poažuriraj devizne cene}

      if (not DeviznaCena) AND (tblRacuniValutaObracuna.AsInteger<>0) AND
                               (tblRacuniValutaObracuna.AsInteger<>VodilnaValuta_prm) AND
                               (tblRacuniHotel_prost.AsInteger=0) then begin
        DeviznaCena := true;
        PrikazDeviznaCena := true;
        frmOdjava.DeviznaVrednost.Visible := true;
        Valuta_id := tblRacuniValutaObracuna.AsInteger;
        Valuta_id_osn := Valuta_id;
        Tecaj := dmTecaji.VrniTec(Date,1, Valuta_id);
        OznakaValute := dmTecaji.VrniOznakoValute(Valuta_id);
      end;

      { postavitev tolarske cene }
      if (Cena_SIT = 0) AND (Cena_VLT <> 0) then
        Cena_SIT := Tolarska_Cena(Cena_VLT,Valuta);

      { postavitev ustrezne devizne cene }
      if DeviznaCena AND (Cena_SIT <> 0) AND
         ((Cena_VLT = 0) OR (Valuta <> Valuta_id)) then begin
        Cena_VLT := Devizna_Cena(Cena_SIT,Valuta_id);
        Valuta := Valuta_id;
      end;
    end;


    function PodajPravoTaksoOK : boolean;
    var
      DatRojen : TDateTime;
      Year : Integer;
      OK,Oproscen : boolean;

      procedure PoisciOproscen;
      begin
        try
          with dmOdjava do begin
            if OproscenJeTG_TP_prm = 0 then
              dmsql.query('SELECT OPROSCEN FROM TIP_GOST WHERE TIP_GOST_ID='+IntToStr(Tip_G),'DBRECEPC')
            else
              dmsql.query('SELECT OPROSCEN FROM TIP_PROGRAM WHERE TIP_PROGRAM_ID='+IntToStr(Tip_P),'DBRECEPC');

            if not dmsql.Prazno then
              Oproscen := dmsql.sql.fieldbyname('OPROSCEN').AsString = '1';
          end;
        except
        end;
      end;

    begin
      Result := false;
      OK := false;

      try
        if not TT_Vkljucena(Cen_AI) then
          Exit;

        with dmOdjava do begin
          dmsql.query('SELECT DAT_ROJSTVA FROM GOST WHERE GOST_ID='+FloatToStr(Gost_Id),'DBRECEPC');
          if not dmsql.Prazno then
            DatRojen := dmsql.sql.fieldbyname('DAT_ROJSTVA').AsDateTime
          else
            Exit;

          Year := Trunc((Date-DatRojen)/365);

          Oproscen := false;
          PoisciOproscen;


          sqlTaksa.First;
          while (not sqlTaksa.EOF) AND (not OK) do begin
            if (Oproscen AND ((sqlTaksaOPROSCEN.AsInteger=1)OR(sqlTaksaLETO_OD.AsInteger=999))) OR
               ((Year >= sqlTaksaLETO_OD.AsInteger) AND
                (Year <  sqlTaksaLETO_DO.AsInteger)) then begin

              SifraTT := sqlTaksaSTORITEV_ID.AsInteger;
              C_TT_SIT := sqlTaksaCENASTORITVE.AsFloat;

              if Oproscen then begin
                if (sqlTaksaOPROSCEN.AsInteger=1) OR
                   (sqlTaksaLETO_OD.AsInteger=999) then
                  OK := true;
              end
              else
                OK := true;

            end;

            sqlTaksa.next;
          end;
        end;

        if OK then begin
        { postavitev ustrezne devizne cene }
          if DeviznaCena AND (C_TT_SIT <> 0) then
            C_TT_VLT := Devizna_Cena(C_TT_SIT,Valuta)
          else
            C_TT_VLT := 0;
        end;
      except
      end;

      Result := OK;
    end;

    function XtiDan(Iti, Kol : Integer) : integer;
    var
      I : integer;
    begin
      I := Iti;
      repeat
        Dec(I,Kol);
      until I <= Kol;

      if (Iti >= Kol) AND (Kol<>1) then  // podaljšani paket
        Result := Kol-I+1                // zamenjaj vrsti red --> postavi na zadnji dan
      else
        Result := I;
    end;

    function DeljenoDniPakete(Dan, DniStoritve, DniPaketa : integer) : integer;
    var
      I : integer;
    begin
//      if Dan <= DniPaketa then
//        Result := DniPaketa;

      Result := DniStoritve;
      while Result > DniPaketa do begin

        if Dan <= DniPaketa then begin
          Result := DniPaketa;
          Exit;
        end;

        Result := DniStoritve - DniPaketa;
        Dan := Dan - DniPaketa;
      end;
    end;

    procedure PodajItiDan(Dan : TDateTime; var Iti, ItiR : integer);
    begin
      if sqlRazbijPaketKOL_PAKET.AsInteger > 1 then begin
        dmsql.query('select min(DAT_ZAC) Datum_od '+
                     ' from PREMESTITEV where PRIJAVA_ID='+IntToStr(Prij_id)+' and CENIK_AI='+IntToStr(Cen_AI),'DBRECEPC');
        if not dmsql.Prazno then
          Iti := Trunc(sqlPremest_obrDAT_ZAC.AsDateTime) - Trunc(dmsql.sql.fieldbyname('Datum_od').AsDateTime) + 1
        else
          Iti := Trunc(sqlPremest_obrDAT_ZAC.AsDateTime) - Trunc(Datum_prihoda) + 1;
      end
      else
        Iti := Trunc(sqlPremest_obrDAT_ZAC.AsDateTime) - Trunc(Datum_prihoda) + 1;


      if Trunc(Datum_prihoda) = Trunc(DatumR_Od) then
        ItiR:=Iti
      else
        ItiR:= Trunc(sqlPremest_obrDAT_ZAC.AsDateTime) - Trunc(DatumR_Od) + 1;

    end;

    function AI_storitve_OK : boolean;
    var
      AI : integer;
    begin
      Result := false;
      AI := AI_StoritveNaDan(sqlPremest_obrPOGODBA_ID.AsInteger,tblRacuniOBRAT_ID.AsInteger,Vrsta,Sifra,tblRacuniDATUM_RACUNA.AsDateTime);
      if AI=0 then
        AI := AI_StoritveNaDan(IND_CENIK,tblRacuniOBRAT_ID.AsInteger,Vrsta,Sifra,tblRacuniDATUM_RACUNA.AsDateTime);

      if AI <> 0 then begin
        C_ai := AI;
        Result := true;
      end;

    end;

  var
    OK : boolean;
    OblikaSt, ItiDan,ItiDanR : integer;
    Vrsta_Biv, Sifra_Biv : integer;
    Koliko_Biv, Cena_SIT_Biv,Cena_VLT_Biv,Cena_Dajatev_Biv : Double;
  begin     { VpisiStoritevVRacun }
    ObdelajDevizneZneske;

    if SM_id = 0 then begin
      PostaviStrMestoStoritve(tblRacuniOBRAT_ID.AsInteger,Vrsta,Sifra, SM);
      if SM<>0 then
        SM_id := SM
      else
        SM_id := tblRacuniOBRAT_ID.AsInteger;
    end;

    if (Vrsta in [7,8,12]) AND (Receptor_id = 0) AND (Pog_id <> 0) then
      HK_R_ID := Pog_id
    else
      HK_R_ID := 0;


    {if Deljeni AND (Vrsta >= Dodatne) AND (Vrsta <> Zdr_stor) then}
    if Deljeni AND (Vrsta >= Dodatne) AND (Izpis_DN = 0) AND
       ( (Recepcija_prm='PALACE') OR (Recepcija_prm='LARIX') OR
         ((Recepcija_prm<>'PALACE') AND (Recepcija_prm<>'LARIX') AND (Vrsta <> Zdr_stor)) ) then begin

      if frmOdjava.btnRacun_2.Enabled then
        Racun := StRacuna_2
      else
        Racun := StRacuna_1;
    end
    else begin
      if frmOdjava.btnRacun_1.Enabled then
        Racun := StRacuna_1
      else
        Racun := StRacuna_2;
    end;

    if not Up_down then
      Koliko:= -Koliko;


    if Auto_TT_prm AND CheckVkljucenaTT_R_prm AND (Vrsta=bivanje) AND PodajPravoTaksoOK then begin

    { zapišemo bivanje z znižano ceni in ustrezno takso }
      Cena_SIT := Cena_SIT - C_TT_SIT;
      Cena_VLT := Cena_VLT - C_TT_VLT;
      Cena_Dajatev := Cena_Dajatev - C_TT_SIT;

      PodajTarifoInProcentStoritve(Vrsta,Sifra, Tarifa, Procent);

      if ZapisObstaja(KolOld) then
        if (Koliko + KolOld) = 0 then
          PobrisiZapis
        else
          PopraviVrednosti
      else
        VstaviNoviZapis;

//Igor 21.02.2013 >> ok
      if Vrsta=bivanje then
        PozicijaB := Pozicija;
//Igor 21.02.2013 <<

      Vrsta := dajatve;
      Sifra := SifraTT;
      Cena_SIT := C_TT_SIT;
      Cena_VLT := C_TT_VLT;
      Cena_Dajatev := 0;
      Cen_AI := Pozicija;
      Izpis_DN := 0 {1};

      PodajTarifoInProcentStoritve(Vrsta,Sifra, Tarifa, Procent);

      if ZapisObstaja(KolOld) then
        if (Koliko + KolOld) = 0 then
          PobrisiZapis
        else
          PopraviVrednosti
      else
        VstaviNoviZapis;

    end

    else begin

      OK := false;
      if RazbijZDR_Paket_prm AND JeSestavljenaStoritev(Vrsta,Sifra, SM_paketa) then begin
        try

          C_ai := 0;
          if (SM_paketa <> 0) AND (SM_paketa <> tblRacuniOBRAT_ID.AsInteger) then
            C_ai := AI_StoritveNaDan(IND_CENIK,SM_paketa,Vrsta,Sifra,tblRacuniDATUM_RACUNA.AsDateTime);
          if C_ai = 0 then
            C_ai := Cen_AI;

          if Vrsta = Paketi then
            OblikaSt := OblikaStor
          else
            OblikaSt := -1;

          if DS_SestavaCene_prm then begin
            sqlZdrPaket.SQL.Text := sqlD_P_osn.SQL.Text;
            sqlZdrPaket.Close;
            sqlZdrPaket.paramByName('C_Ai').AsInteger:=C_ai;
            sqlZdrPaket.paramByName('Val_id').AsInteger:=Valuta;
            sqlZdrPaket.paramByName('VrPaket').AsFloat:=Cena_SIT;
            sqlZdrPaket.paramByName('Oblika').AsInteger:=OblikaSt;
            sqlZdrPaket.Open;
            OK := not sqlZdrPaket.EOF;
          end;

          if (not OK) then begin
            sqlZdrPaket.SQL.Text := sqlZ_P_osn.SQL.Text;
            sqlZdrPaket.Close;
            sqlZdrPaket.paramByName('C_Ai').AsInteger:=C_ai;
            sqlZdrPaket.paramByName('Val_id').AsInteger:=Valuta;
            sqlZdrPaket.paramByName('VrPaket').AsFloat:=Cena_SIT;
            sqlZdrPaket.paramByName('Oblika').AsInteger:=OblikaSt;
            sqlZdrPaket.Open;
          end;

          while not sqlZdrPaket.EOF do begin

            OK := true;
            Cena_SIT := sqlZdrPaketCENA.AsFloat;
            Tarifa := sqlZdrPaketTARIFA_ID.AsInteger;
            Procent := sqlZdrPaketDAVEK_PROC.AsFloat;

            Vrsta := sqlZdrPaketVRSTA_STORITVE.AsInteger;
            Sifra := sqlZdrPaketSTORITEV_ID.AsInteger;

            if ZapisObstaja(KolOld) then
              if (Koliko + KolOld) = 0 then
                PobrisiZapis
              else
                PopraviVrednosti
            else
              VstaviNoviZapis;

//Igor 21.02.2013 >> ok
            if Vrsta=bivanje then
              PozicijaB := Pozicija;
//Igor 21.02.2013 <<

            sqlZdrPaket.Next;

          end;
          sqlZdrPaket.Close;

        except
        end;
      end
      else if (Vrsta=bivanje) AND (not StopRazbijPaket){AND (sqlPremest_obrPAKET_DS.AsFloat<>0)} then begin

        Vrsta_Biv := Vrsta;
        Sifra_Biv := Sifra;
        Koliko_Biv := Koliko;
        Cena_SIT_Biv := Cena_SIT;
        Cena_VLT_Biv := Cena_VLT;
        Cena_Dajatev_Biv := Cena_Dajatev;

        sqlRazbijPaket.Close;
        sqlRazbijPaket.paramByName('C_AI').AsInteger:=Cen_AI;
        sqlRazbijPaket.paramByName('Val_id').AsInteger:=Valuta;
        sqlRazbijPaket.Open;

//---
//select  distinct
//  level as n,
//  s.*
//  ,case when level = max(level) over (partition by 1) then 1 + s.kolicina - level else 1 end x
//from
//(
//select S.TARIFA_ID as Tarifa_B,
//       CS.KOLICINA Kol_paket,
//       CSD.VRSTA_STORITVE, CSD.STORITEV_ID, CSD.KOLICINA , CSD.PER_STAY,
//       CSD_VR.CENA,
//       DSS.TARIFA_ID,
//	   enum.I as level
//from CENIK
//     inner join STORITEV S on S.VRSTA_STORITVE = CENIK.VRSTA_STORITVE
//                          and S.STORITEV_ID = CENIK.STORITEV_ID
//     left outer join CENIK_SEST CS on CS.CENIK_AI = CENIK.CENIK_AI
//                                  and CS.VRSTA_STORITVE = 1
//     left outer join CENIK_SEST CSD on CSD.CENIK_AI = CENIK.CENIK_AI
//                                   and CSD.VRSTA_STORITVE >= 5
//     inner join CENIK_SESTAV_VR CSD_VR on CSD_VR.SES_CENIK_AI = CSD.SES_CENIK_AI
//                                     and CSD_VR.VALUTA_ID = 978--:Val_id
//     inner join STORITEV DSS on DSS.VRSTA_STORITVE = CSD.VRSTA_STORITVE
//                            and DSS.STORITEV_ID = CSD.STORITEV_ID
//	 inner join enum on enum.I > 0 and enum.I <= CS.KOLICINA and enum.I <= CSD.KOLICINA
//where CENIK.CENIK_AI = 632070--:C_AI
//  and (S.TARIFA_ID <> DSS.TARIFA_ID OR CSD.IZPIS_DANE=1)    !!!
//) s
//order by n
//---

        if not (sqlRazbijPaket.Bof and sqlRazbijPaket.Eof) then begin

          ItiDan := Trunc(sqlPremest_obrDAT_ZAC.AsDateTime) - Trunc(Datum_prihoda) + 1;
          ItiDanR:= Trunc(sqlPremest_obrDAT_ZAC.AsDateTime) - Trunc(DatumR_Od) + 1;

          PodajItiDan(Trunc(sqlPremest_obrDAT_ZAC.AsDateTime), ItiDan,ItiDanR);

          while not sqlRazbijPaket.EOF do begin

//---- prvotno
//            if (ItiDan = sqlRazbijPaketN.AsInteger) OR
//               ((sqlRazbijPaketPER_STAY.AsInteger=0) AND
//                (ItiDan>sqlRazbijPaketKOL_PAKET.AsInteger) AND
//                (XtiDan(ItiDan,sqlRazbijPaketKOL_PAKET.AsInteger) = sqlRazbijPaketN.AsInteger)) then begin
//              if sqlPremest_obrPOPUST_ODS.AsFloat <> 0 then
//                Cena_SIT := Cena_SIT - (sqlRazbijPaketX.AsInteger *
//                                        (sqlRazbijPaketCENA.AsFloat * (100-sqlPremest_obrPOPUST_ODS.AsFloat)/100))
//              else
//                Cena_SIT := Cena_SIT - (sqlRazbijPaketX.AsInteger *
//                                        sqlRazbijPaketCENA.AsFloat);
//            end;
//---- prvotno

            if sqlRazbijPaketPAKET.AsInteger = 1 then begin

              if (ItiDan <= sqlRazbijPaketKOL_PAKET.AsInteger) OR
                 ((sqlRazbijPaketPER_STAY.AsInteger=0) AND
                  (ItiDan>sqlRazbijPaketKOL_PAKET.AsInteger) AND
                  (DeljenoDniPakete(ItiDanR, Trunc(DatumR_Do-DatumR_Od), sqlRazbijPaketKOL_PAKET.AsInteger){+1} >= sqlRazbijPaketKOL_PAKET.AsInteger)) then begin

                if sqlPremest_obrPOPUST_ODS.AsFloat <> 0 then
                  Cena_SIT := Cena_SIT - ((sqlRazbijPaketX.AsInteger *
                                          (sqlRazbijPaketCENA.AsFloat * (100-sqlPremest_obrPOPUST_ODS.AsFloat)/100))
                                          / DeljenoDniPakete(ItiDanR, Trunc(DatumR_Do-DatumR_Od), sqlRazbijPaketKOL_PAKET.AsInteger)
                                          )
                else
                  Cena_SIT := Cena_SIT - ((sqlRazbijPaketX.AsInteger *
                                           sqlRazbijPaketCENA.AsFloat)
                                          / DeljenoDniPakete(ItiDanR, Trunc(DatumR_Do-DatumR_Od), sqlRazbijPaketKOL_PAKET.AsInteger)
                                          );
              end;

            end
            else begin

              if (ItiDan = sqlRazbijPaketN.AsInteger) OR
                 ((sqlRazbijPaketPER_STAY.AsInteger=0) AND
                  (ItiDan>sqlRazbijPaketKOL_PAKET.AsInteger) AND
                  (XtiDan(ItiDan,sqlRazbijPaketKOL_PAKET.AsInteger) = sqlRazbijPaketN.AsInteger)) then begin
                if sqlPremest_obrPOPUST_ODS.AsFloat <> 0 then
                  Cena_SIT := Cena_SIT - (sqlRazbijPaketX.AsInteger *
                                          (sqlRazbijPaketCENA.AsFloat * (100-sqlPremest_obrPOPUST_ODS.AsFloat)/100))
                else
                  Cena_SIT := Cena_SIT - (sqlRazbijPaketX.AsInteger *
                                          sqlRazbijPaketCENA.AsFloat);
              end;

            end;

//--- !!!!!

            sqlRazbijPaket.Next;
          end;


          PodajTarifoInProcentStoritve(Vrsta,Sifra, Tarifa, Procent);

          if ZapisObstaja(KolOld) then
            if (Koliko + KolOld) = 0 then
              PobrisiZapis
            else
              PopraviVrednosti
          else
            VstaviNoviZapis;

//Igor 21.02.2013 >> ok
          if Vrsta=bivanje then
            PozicijaB := Pozicija;
//Igor 21.02.2013 <<
          SM_Z := 0; SM_K:=0; SM_V:=0;
          Izpis_DN := 1;

          sqlRazbijPaket.First;
          while not sqlRazbijPaket.EOF do begin

            if (ItiDan = sqlRazbijPaketN.AsInteger) OR
               ((sqlRazbijPaketPER_STAY.AsInteger=0) AND
                (ItiDan>sqlRazbijPaketKOL_PAKET.AsInteger) AND
                (XtiDan(ItiDan,sqlRazbijPaketKOL_PAKET.AsInteger) = sqlRazbijPaketN.AsInteger)) then begin

              Koliko := sqlRazbijPaketX.AsInteger;
              if sqlPremest_obrPOPUST_ODS.AsFloat <> 0 then
                Cena_SIT := sqlRazbijPaketCENA.AsFloat * (100-sqlPremest_obrPOPUST_ODS.AsFloat)/100
              else
                Cena_SIT := sqlRazbijPaketCENA.AsFloat;
              Cena_VLT := 0;
              Cena_Dajatev := 0;
              Cen_AI := PozicijaB;

              if sqlRazbijPaketIZPIS_DANE.AsInteger=0 then begin
                Izpis_DN := sqlRazbijPaketIZPIS_DANE.AsInteger;
              end;

              Vrsta := sqlRazbijPaketVRSTA_STORITVE.AsInteger;
              Sifra := sqlRazbijPaketSTORITEV_ID.AsInteger;

              PodajTarifoInProcentStoritve(Vrsta,Sifra, Tarifa, Procent);

              PostaviStrMestoStoritve(tblRacuniOBRAT_ID.AsInteger,Vrsta,Sifra, SM);
              if SM<>0 then
                SM_id := SM
              else
                SM_id := tblRacuniOBRAT_ID.AsInteger;



              if RazbijZDR_Paket_prm AND JeSestavljenaStoritev(Vrsta,Sifra, SM_paketa) AND AI_storitve_OK then begin

                OblikaSt := -1;

                if DS_SestavaCene_prm then begin
                  sqlZdrPaket.SQL.Text := sqlD_P_osn.SQL.Text;
                  sqlZdrPaket.Close;
                  sqlZdrPaket.paramByName('C_Ai').AsInteger:=C_ai;
                  sqlZdrPaket.paramByName('Val_id').AsInteger:=Valuta;
                  sqlZdrPaket.paramByName('VrPaket').AsFloat:=Cena_SIT;
                  sqlZdrPaket.paramByName('Oblika').AsInteger:=OblikaSt;
                  sqlZdrPaket.Open;
                  OK := not sqlZdrPaket.EOF;
                end;

                if (not OK) then begin
                  sqlZdrPaket.SQL.Text := sqlZ_P_osn.SQL.Text;
                  sqlZdrPaket.Close;
                  sqlZdrPaket.paramByName('C_Ai').AsInteger:=C_ai;
                  sqlZdrPaket.paramByName('Val_id').AsInteger:=Valuta;
                  sqlZdrPaket.paramByName('VrPaket').AsFloat:=Cena_SIT;
                  sqlZdrPaket.paramByName('Oblika').AsInteger:=OblikaSt;
                  sqlZdrPaket.Open;
                end;

                while not sqlZdrPaket.EOF do begin

                  OK := true;
                  Cena_SIT := sqlZdrPaketCENA.AsFloat;
                  Tarifa := sqlZdrPaketTARIFA_ID.AsInteger;
                  Procent := sqlZdrPaketDAVEK_PROC.AsFloat;

                  Vrsta := sqlZdrPaketVRSTA_STORITVE.AsInteger;
                  Sifra := sqlZdrPaketSTORITEV_ID.AsInteger;

                  PostaviStrMestoStoritve(tblRacuniOBRAT_ID.AsInteger,Vrsta,Sifra, SM);
                  if SM<>0 then
                    SM_id := SM
                  else
                    SM_id := tblRacuniOBRAT_ID.AsInteger;


                  if ZapisObstaja(KolOld) then
                    if (Koliko + KolOld) = 0 then
                      PobrisiZapis
                    else
                      PopraviVrednosti
                  else
                    VstaviNoviZapis;

                  if Vrsta=bivanje then
                    PozicijaB := Pozicija;

                  sqlZdrPaket.Next;

                end;
                sqlZdrPaket.Close;


              end
              else begin
                if ZapisObstaja(KolOld) then
                  if (Koliko + KolOld) = 0 then
                    PobrisiZapis
                  else
                    PopraviVrednosti
                else
                  VstaviNoviZapis;
              end;
            end;

            sqlRazbijPaket.Next;
          end;
          sqlRazbijPaket.Close;

          OK := true;
        end;
      end;


      if not OK then begin

        PodajTarifoInProcentStoritve(Vrsta,Sifra, Tarifa, Procent);

        if ZapisObstaja(KolOld) then
          if (Koliko + KolOld) = 0 then
            PobrisiZapis
          else
            PopraviVrednosti
        else
          VstaviNoviZapis;

//Igor 21.02.2013 >> ok
        if Vrsta=bivanje then
          PozicijaB := Pozicija;
//Igor 21.02.2013 <<
      end;
    end;

(*
    else if RazbijZDR_Paket_prm AND JeSestavljenaStoritev(Vrsta,Sifra, SM_paketa) then begin

      sqlZdrPaket.Close;
      sqlZdrPaket.paramByName('C_Ai').AsInteger:=Cen_AI;
      sqlZdrPaket.paramByName('Val_id').AsInteger:=Valuta;
      sqlZdrPaket.paramByName('VrPaket').AsFloat:=Cena_SIT;
      sqlZdrPaket.Open;

      while not sqlZdrPaket.EOF do begin

        Cena_SIT := sqlZdrPaketCENA.AsFloat;
        Tarifa := sqlZdrPaketTARIFA_ID.AsInteger;
        Procent := sqlZdrPaketDAVEK_PROC.AsFloat;

        if ZapisObstaja(KolOld) then
          if (Koliko + KolOld) = 0 then
            PobrisiZapis
          else
            PopraviVrednosti
        else
          VstaviNoviZapis;


        sqlZdrPaket.Next;
      end;


      sqlZdrPaket.Close;

    end
    else begin

      PodajTarifoInProcentStoritve(Vrsta,Sifra, Tarifa, Procent);

      if ZapisObstaja(KolOld) then
        if (Koliko + KolOld) = 0 then
          PobrisiZapis
        else
          PopraviVrednosti
      else
        VstaviNoviZapis;
    end;                *)

  end;


  procedure ObdelajPaketInPovpCene(PrviHod,
                                   S_ID,Stor ,Kolic : LongInt;
                                   BivOd, BivDo : TDateTime;
                                   var Cn_SIT,Cn_VLT : Double;
                                   var Ponovi : boolean);
  var
    ZnesSIT,ZnesVLT : extended;
    Tarifa_B : integer;

    procedure DirektniZapisSestavine;
    var
      KolicinaStor : LongInt;
    begin
      if Kolic<0 then
        KolicinaStor := -dmSQL1.SQL.FieldByName('KOLICINA').AsInteger
      else
        KolicinaStor := dmSQL1.SQL.FieldByName('KOLICINA').AsInteger;


      VpisiStoritevVRacun(PozicijaB,
                          dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
                          dmSQL1.SQL.FieldByName('STORITEV_ID').AsInteger,
                          dmSQL1.SQL.FieldByName('CENA_SIT').AsFloat,
                          dmSQL1.SQL.FieldByName('CENA_VLT').AsFloat, 0,
                          dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger,
                          KolicinaStor,
                          Int(dmSQL1.SQL.FieldByName('DAT_ZAC').AsDateTime), 1,
                          dmSQL1.SQL.FieldByName('OSEBA_ID').AsInteger,
                          dmSQL1.SQL.FieldByName('POGODBA_ID').AsFloat,
                          dmSQL1.SQL.FieldByName('RECEPTOR_ID').AsInteger,
                          VezaVikend, Oblika_storitve,
                          dmSQL1.SQL.FieldByName('KUHINJA_ID').AsInteger,
                          dmSQL1.SQL.FieldByName('KUHINJA_ID_K').AsInteger,
                          dmSQL1.SQL.FieldByName('KUHINJA_ID_V').AsInteger);
    end;

    function StoritveOK : boolean;
    var
      DatumStor,Dtmp : TDateTime;
    begin
      with dmOdjava,dmStor_Cenik do begin
        if BivOd > BivDo then begin
          Dtmp := BivOd;
          BivOd := BivDo;
          BivDo := Dtmp;
        end;

        DatumStor := Int(dmSQL1.SQL.FieldByName('DAT_ZAC').AsDateTime);

        Result :=
          (dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger = sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger) AND
          (dmSQL1.SQL.FieldByName('STORITEV_ID').AsInteger = sqlCenik_ses.FieldByName('STORITEV_ID').AsInteger) AND
          (dmSQL1.SQL.FieldByName('IZPIS_DANE').AsInteger = 1) AND
          {(DatumStor > DatumR_Od) AND (DatumStor <= DatumR_Do) AND}
          ( ((Negativ)     AND (DatumStor <= DatumR_Od)) OR
            ((not Negativ) AND (DatumStor <= DatumR_Do)) ) AND
          (DatumStor > BivOd) AND (DatumStor <= BivDo);     {!! Preveri !!}

        {  ( ((Negativ)     AND (DatumStor <= DatumR_Od)) OR
              ((not Negativ) AND (DatumStor <= DatumR_Do)) AND
           ((DatumStor > BivOd) AND (DatumStor <= BivDo)));     {!! Preveri !!}
      end;
    end;

    procedure ObdelajSestavinoMedDodStor;
    begin
      with dmOdjava,dmStor_Cenik do begin
        if false {sqlPremest_obrPAKET_DS.AsFloat <> 0} then begin
// zaèasno  -  ko so paketne storitve skritev v bivanju
//                if PrviHod=0 then begin
//
//                    ZnesSIT := ZnesSIT - sqlPremest_obrPAKET_DS.AsFloat;
////                    ZnesVLT := ZnesVLT - (dmSQL1.SQL.FieldByName('CENA_VLT').AsFloat *
////                                          dmSQL1.SQL.FieldByName('KOLICINA').AsFloat);
//                end
//                else
//                  DirektniZapisSestavine;
        end
        else begin
          dmSQL1.Query('select P.VRSTA_STORITVE,P.STORITEV_ID,P.CENA_SIT,P.CENA_VLT,P.VALUTA_ID,P.KOLICINA,P.DAT_ZAC,'+
                              'P.IZPIS_DANE, P.OSEBA_ID, P.POGODBA_ID, P.RECEPTOR_ID,'+
                              'P.KUHINJA_ID, P.KUHINJA_ID_K, P.KUHINJA_ID_V '+
                       ' from PREMESTITEV P '+
                      'where P.PRIJAVA_ID='+IntToStr(Prijava)+
                       ' and P.VRSTA_STORITVE='+IntToStr(sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger)+
                       ' and P.STORITEV_ID='+IntToStr(sqlCenik_ses.FieldByName('STORITEV_ID').AsInteger)+
                       ' and P.IZPIS_DANE=1', 'dbRecepc');

          while not dmSQL1.SQL.EOF do begin

            if StoritveOK then begin

              if SkrijPaket_prm AND (not SkrijPaketInDavek_prm) AND
                 ((SkrijPaketIzpis_prm AND (sqlCenik_ses.FieldByName('CENA').AsFloat<>0))  OR (Tarifa_B <> sqlCenik_ses.FieldByName('TARIFA_ID').AsInteger)) then begin  {!!! FDRIATIC - upošteva se tarifa bivanja za vse sestavine}
                if PrviHod=0 then
                  Ponovi := true
                else
                  DirektniZapisSestavine;
              end
              else begin
                if PrviHod=0 then begin

                  if Odbitek_prm AND (not OdbitekPovCena_prm) AND DnevnaCena then
                    Dodaj(dmSQL1.SQL.FieldByName('KOLICINA').AsInteger,
                          dmSQL1.SQL.FieldByName('CENA_SIT').AsFloat,
                          dmSQL1.SQL.FieldByName('CENA_VLT').AsFloat)

                  else begin
                    ZnesSIT := ZnesSIT + (dmSQL1.SQL.FieldByName('CENA_SIT').AsFloat *
                                          dmSQL1.SQL.FieldByName('KOLICINA').AsFloat);
                    ZnesVLT := ZnesVLT + (dmSQL1.SQL.FieldByName('CENA_VLT').AsFloat *
                                          dmSQL1.SQL.FieldByName('KOLICINA').AsFloat);
                  end;
                end;
              end;
            end;

            dmSQL1.SQL.Next;
          end;
        end;
      end;
    end;

  begin
    if PrviHod=0 then begin
      with dmOdjava,dmStor_Cenik do begin
        ZnesSIT := Cn_SIT * ABS(Kolic);
        ZnesVLT := Cn_VLT * ABS(Kolic);

        if SkrijPaket_prm then
          Tarifa_B := PodajTarifoStoritve(bivanje,S_ID);


        DnevnaCena := true;
        if Odbitek_prm AND (not OdbitekPovCena_prm) then begin
          dmsql.query('select N.KOLICINA, D.CNT from '+
                      '(SELECT KOLICINA FROM CENIK_SEST WHERE VRSTA_STORITVE=1 AND CENIK_AI='+IntToStr(Stor)+
                      ') N, '+
                      '(SELECT count(1) as CNT FROM CENIK_SEST WHERE VRSTA_STORITVE>4 AND IZPIS_DANE=1 AND CENIK_AI='+IntToStr(Stor)+
                      ') D ','DBRECEPC');
          if not dmSQL.Prazno then
            DnevnaCena := (dmsql.sql.fieldbyname('KOLICINA').Asinteger=1) AND        { cena na dan in samo ena dodatna storitev }
                          (dmsql.sql.fieldbyname('CNT').Asinteger=1);
        end;


        dmStor_Cenik.sqlCenik_ses.Close;
        dmStor_Cenik.sqlCenik_ses.paramByName('CenikAi').AsInteger:=Stor;
        dmStor_Cenik.sqlCenik_ses.paramByName('OdVrste').AsInteger:=Dodatne;
        dmStor_Cenik.sqlCenik_ses.paramByName('DoVrste').AsInteger:=99;
        dmStor_Cenik.sqlCenik_ses.paramByName('Val').AsInteger:=sqlPremest_obrVALUTA_ID.AsInteger;
        dmStor_Cenik.sqlCenik_ses.Open;

        while not sqlCenik_ses.EOF do begin

          if (sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger >= Dodatne) AND
             (sqlCenik_ses.FieldByName('IZPIS_DANE').AsInteger = 1) then begin

            ObdelajSestavinoMedDodStor;

          end;

          sqlCenik_ses.Next;
        end;

        Cn_SIT := ZnesSIT / ABS(Kolic);
        Cn_VLT := ZnesVLT / ABS(Kolic);
      end;
    end

    else begin
      with dmOdjava,dmStor_Cenik do begin
        if SkrijPaket_prm then
          Tarifa_B := PodajTarifoStoritve(bivanje,S_ID);

        sqlCenik_ses.First;

        while not sqlCenik_ses.EOF do begin

          if (sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger >= Dodatne) AND
             (sqlCenik_ses.FieldByName('IZPIS_DANE').AsInteger = 1) then begin

            ObdelajSestavinoMedDodStor;

          end;

          sqlCenik_ses.Next;
        end;
      end;
    end;
  end;

  procedure ObdelajCenoTakseIzBivanja(Stor,Valuta : LongInt; var C_Daj_SIT,C_Daj_VLT : Double);
  var C_D : Double;
  begin
//    C_D := OsnovnaCenaDajatevIzBivanja(Stor,Valuta);
    C_D := OsnovnaCenaBrezPopustaIzBivanja(Stor,Valuta);

    if Valuta <> VodilnaValuta_prm then begin
      C_Daj_SIT := Tolarska_Cena(C_D,Valuta);
      C_Daj_VLT := C_D;
    end
    else begin
      C_Daj_SIT := C_D;
      C_Daj_VLT := C_D;
    end;
  end;

  procedure TestNegativ;
  var
    NoviDatumOd : TDateTime;
  begin
    with dmOdjava do
      if Odjavljen AND JeNosilecRacuna(Prijava, NoviDatumOd) then begin
        Celoten := false;
        if NoviDatumOd > tblRacuni['DATUM_DO'] then begin
          Negativ := true;
          DatumR_Od := tblRacuni['DATUM_DO'];
          DatumR_Do := NoviDatumOd;
        end
        else begin
          Negativ := false;
          DatumR_Od := NoviDatumOd;
          DatumR_Do := tblRacuni['DATUM_DO'];
        end
      end
      else begin
        if tblRacuni['DATUM_OD'] > tblRacuni['DATUM_DO'] then begin
          Negativ := true;
          DatumR_Od := tblRacuni['DATUM_DO'];
          DatumR_Do := tblRacuni['DATUM_OD'];
        end
        else begin
          Negativ := false;
          DatumR_Od := tblRacuni['DATUM_OD'];
          DatumR_Do := tblRacuni['DATUM_DO'];
        end
      end;
  end;

  function KolicinaStoritve : LongInt;
  var
    DatumPrijOd,DatumPrijDo : TDateTime;
    Celo : boolean;
  begin
    with dmOdjava do begin
      Celo := Celoten;

// Igor 22.07.2013 >>
//      if (sqlPremest_obr['VRSTA_STORITVE'] > Dajatve) AND
//      if (((Recepcija_prm='LARIX') AND (sqlPremest_obr['VRSTA_STORITVE'] >= Dajatve)) OR
//          ((Recepcija_prm<>'LARIX') AND (sqlPremest_obr['VRSTA_STORITVE'] > Dajatve))) AND
// Igor 22.07.2013 <<
// Igor 04.06.2014 >>
//      if (sqlPremest_obr['VRSTA_STORITVE'] >= Dajatve) AND
//      if (sqlPremest_obr['VRSTA_STORITVE'] >= Bivanje) AND

      if ( (BivanjeProstiRac_prm AND (sqlPremest_obr['VRSTA_STORITVE'] >= Bivanje)) OR
           ((not BivanjeProstiRac_prm) AND (sqlPremest_obr['VRSTA_STORITVE'] >= Dajatve)) ) AND
         ( (PosameznaStoritev AND (sqlPremest_obrRACUN_ZAP_PLACILO.AsInteger = 999)) OR
           ((not PosameznaStoritev) AND (sqlPremest_obr['RACUN_ZAP_PLACILO'] = Null)) ) then
        Celo := true;

      DatumPrijOd := Int(sqlPremest_obr['DAT_ZAC']);
      DatumPrijDo := Int(sqlPremest_obr['DAT_KON']);

      if DatumPrijOd < DatumR_Od then begin
        if Celo then
          DatumOd := DatumPrijOd
        else
          DatumOd := DatumR_Od;
      end
      else begin
        if Celo AND Negativ then
          DatumOd := DatumR_Od
        else begin
          if DatumPrijOd > DatumR_Do then
            DatumOd := DatumR_Do
          else
            DatumOd := DatumPrijOd;
        end;
      end;


      if ((sqlPremest_obr['STATUS'] = 'A') OR
          (sqlPremest_obr['STATUS'] = 'B')) AND
         (sqlPremest_obr['PRIJAVLJEN'] = 'D') AND GostJePrijavljen AND
         (DatumPrijDo >= Datum_odhoda) then begin
        if Celo AND Negativ then
          DatumDo := DatumR_Od
        else
          DatumDo := DatumR_Do;
      end
      else begin
        if DatumPrijDo < DatumR_Od then begin
          if Celo then
            DatumDo := DatumPrijDo
          else
            DatumDo := DatumR_Od;
        end
        else begin
          if Celo AND Negativ then
            DatumDo := DatumR_Od
          else begin
            if DatumPrijDo > DatumR_Do then
              DatumDo := DatumR_Do
            else
              DatumDo := DatumPrijDo;
          end;
        end;
      end;

      Result := Trunc(DatumDo - DatumOd);

      if Negativ AND (not Celo) then
        Result := -Result;
    end;
  end;

  {--------------
select * from (
select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD,cenik.NAZIV,CENIK_VR.CENA
from CENIK,CENIK_VR
where CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI
  and CENIK_VR.VALUTA_ID = 705
  and CENIK.POGODBA_ID = 999999
  and CENIK.OBRAT_ID = 1001011
  and CENIK.VRSTA_STORITVE = 3
  and CENIK.STORITEV_ID = 1
  and CENIK.DAT_VELJ_OD = (select MAX(DAT_VELJ_OD) from CENIK
                           where DAT_VELJ_OD <= SysDate
                           and OBRAT_ID=1001011
                           and POGODBA_ID=999999)
union
select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD,cenik.NAZIV,CENIK_VR.CENA
from CENIK,CENIK_VR
where CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI
  and CENIK_VR.VALUTA_ID = 705
  and CENIK.POGODBA_ID = 999999
  and CENIK.OBRAT_ID = 1001011
  and CENIK.VRSTA_STORITVE = 3
  and CENIK.STORITEV_ID = 1
  and CENIK.DAT_VELJ_OD >= to_date('01.06.2002','dd.mm.yyyy')
  and CENIK.DAT_VELJ_OD <= to_date('01.12.2002','dd.mm.yyyy')
) order by DAT_VELJ_OD
  ---------------}


{  OBDELAJ ZDR PAKET

select VRSTA_STORITVE, STORITEV_ID, TARIFA_ID, sum(C_ZA_VPIS) as CENA
from (
select CENIK.VRSTA_STORITVE, CENIK.STORITEV_ID, STORITEV.TARIFA_ID,
       CENIK_SEST.KOLICINA, CS.CENA as CENA, SkupCena.CENA as C_SESTAVIN,
       ((CS.CENA*CENIK_SEST.KOLICINA) * :VrPaket / SkupCena.CENA) / CENIK_SEST.KOLICINA as C_ZA_VPIS
from CENIK, STORITEV, CENIK_SEST, CENIK C, CENIK_VR CS,
    (select CS.VALUTA_ID, sum(CS.CENA*CENIK_SEST.KOLICINA) as CENA
     from CENIK, CENIK_SEST, CENIK C,CENIK_VR CS
     where CS.SES_CENIK_AI = C.CENIK_AI
       and C.POGODBA_ID = CENIK.POGODBA_ID
       and C.OBRAT_ID = CENIK.OBRAT_ID
       and C.VRSTA_STORITVE = CENIK_SEST.VRSTA_STORITVE
       and C.STORITEV_ID = CENIK_SEST.STORITEV_ID
       and C.DAT_VELJ_OD = CENIK.DAT_VELJ_OD
       and CENIK_SEST.CENIK_AI =CENIK.CENIK_AI
       and CENIK.CENIK_AI = :C_AI
     group by CS.VALUTA_ID
	) SkupCena
where CS.SES_CENIK_AI = C.CENIK_AI
  and CS.VALUTA_ID = :Val_id
  and CS.VALUTA_ID = SkupCena.VALUTA_ID
  and C.POGODBA_ID = CENIK.POGODBA_ID
  and C.OBRAT_ID = CENIK.OBRAT_ID
  and C.VRSTA_STORITVE = CENIK_SEST.VRSTA_STORITVE
  and C.STORITEV_ID = CENIK_SEST.STORITEV_ID
  and C.DAT_VELJ_OD = CENIK.DAT_VELJ_OD
  and CENIK_SEST.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE
  and CENIK_SEST.STORITEV_ID = STORITEV.STORITEV_ID
  and CENIK_SEST.CENIK_AI =CENIK.CENIK_AI
  and CENIK.CENIK_AI = :C_AI
)
group by VRSTA_STORITVE, STORITEV_ID, TARIFA_ID

}

  function CenikJeLomljen : boolean;
  var
    Pogodba,Obrat,Vrsta,Storitev : LongInt;
    OK : boolean;
  begin
    Result := false;

    dmSQL.Query('select POGODBA_ID,OBRAT_ID,VRSTA_STORITVE,STORITEV_ID from CENIK'+
                  ' where CENIK_AI='+IntToStr(sqlPremest_obrCENIK_AI.AsInteger), 'dbRecepc');

    if (not dmSQL.Prazno) AND
       (dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger<>0) then begin

      Pogodba := dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger;
      Obrat := dmSQL.SQL.FieldByName('OBRAT_ID').AsInteger;
      Vrsta := dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger;
      Storitev := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger;

//      if Vrsta <> Paketi then begin  !!! NAPAKA - Sestavljene DS, ki vsebujejo obroke --> napaèna cena;
//                                                  ostale trajajoèe dodatne storitve sploh ne najde, ker nimajo sestave
      if Vrsta in [3,4,5] then begin

        sqlLomljenCenik.Close;
        sqlLomljenCenik.paramByName('Pog').AsInteger:=Pogodba;
        sqlLomljenCenik.paramByName('Obrat').AsInteger:=Obrat;
        sqlLomljenCenik.paramByName('Vrsta').AsInteger:=Vrsta;
        sqlLomljenCenik.paramByName('Stor').AsInteger:=Storitev;
        sqlLomljenCenik.paramByName('Val').AsInteger:=sqlPremest_obrVALUTA_ID.AsInteger;
        sqlLomljenCenik.paramByName('Dat_Od').AsDateTime:=DatumOd;
        sqlLomljenCenik.paramByName('Dat_Do').AsDateTime:=DatumDo;
        sqlLomljenCenik.Open;

        OK := false;
        while (not sqlLomljenCenik.Eof) AND (not OK) do begin

          OK := (sqlLomljenCenikCENIK_AI.AsInteger <> sqlPremest_obrCENIK_AI.AsInteger) AND
                (sqlLomljenCenikCENA.AsFloat <> 0);

          if not OK then
            sqlLomljenCenik.Next;
        end;

        Result := OK;
      end;

    end;
  end;

  procedure ObdelajStoritevLomljenegaCenika;
  var
    Koliko,CenikAI : LongInt;
    C_biv_SIT,C_biv_VLT,C_Dajatev_SIT,C_Dajatev_VLT : Double;
    DatumS_1, DatumS_2 : TDateTime;
    Celo : boolean;

    procedure VpisiStoritevVRacun_IzSeznama;
    var
      I : integer;
    begin
      for I:=0 to SezPaketa.Count-1 do
        with TElPaketa(SezPaketa.Items[I]) do begin
          Koliko := Koliko - Kol;

          VpisiStoritevVRacun(CenikAI,
                              sqlPremest_obr['VRSTA_STORITVE'],
                              sqlPremest_obr['STORITEV_ID'],
                              C_biv_SIT+C_SIT, C_biv_VLT+C_VLT,C_Dajatev_SIT,
                              sqlPremest_obrVALUTA_ID.AsInteger,
                              Kol, DatumStoritve, 0,
                              sqlPremest_obr['OSEBA_ID'],
                              sqlPremest_obrPOGODBA_ID.AsFloat,
                              sqlPremest_obrRECEPTOR_ID.AsInteger,
                              VezaVikend, Oblika_storitve,
                              sqlPremest_obrKUHINJA_ID.AsInteger,
                              sqlPremest_obrKUHINJA_ID_K.AsInteger,
                              sqlPremest_obrKUHINJA_ID_V.AsInteger);
        end;

      if Koliko<>0 then
        VpisiStoritevVRacun(CenikAI,
                            sqlPremest_obr['VRSTA_STORITVE'],
                            sqlPremest_obr['STORITEV_ID'],
                            C_biv_SIT, C_biv_VLT,C_Dajatev_SIT,
                            sqlPremest_obrVALUTA_ID.AsInteger,
                            Koliko, DatumStoritve, 0,
                            sqlPremest_obr['OSEBA_ID'],
                            sqlPremest_obrPOGODBA_ID.AsFloat,
                            sqlPremest_obrRECEPTOR_ID.AsInteger,
                            VezaVikend, Oblika_storitve,
                            sqlPremest_obrKUHINJA_ID.AsInteger,
                            sqlPremest_obrKUHINJA_ID_K.AsInteger,
                            sqlPremest_obrKUHINJA_ID_V.AsInteger);
    end;

  begin
    Celo := Celoten;

    if (sqlPremest_obr['VRSTA_STORITVE'] > Dajatve) AND
       (sqlPremest_obr['RACUN_ZAP_PLACILO'] = Null) then
      Celo := true;

    DatumS_1 := Int(DatumOd);
    sqlLomljenCenik.First;

    repeat
      CenikAI := sqlLomljenCenikCENIK_AI.AsInteger;

      if sqlPremest_obrVALUTA_ID.AsInteger = VodilnaValuta_prm then begin
        C_biv_SIT := sqlLomljenCenikCENA.AsFloat;
        C_biv_VLT := 0;
      end
      else begin
        C_biv_SIT := 0;
        C_biv_VLT := sqlLomljenCenikCENA.AsFloat;
      end;

      sqlLomljenCenik.Next;
      if (not sqlLomljenCenik.Eof) AND (sqlLomljenCenikDAT_VELJ_OD.AsDateTime < DatumDo) then
        DatumS_2 := sqlLomljenCenikDAT_VELJ_OD.AsDateTime
      else
        DatumS_2 := DatumDo;

      Koliko := Trunc(DatumS_2 - DatumS_1);

      if Negativ AND (not Celo) then
        Koliko := -Koliko;

      PonoviPaket := false;
      StopRazbijPaket := false;
      if sqlPremest_obr['VRSTA_STORITVE'] = Bivanje then begin

        if Odbitek_prm AND (not OdbitekPovCena_prm) then
          SezPaketa := TList.Create; { seznam dodatnih storitev paketa }

        ObdelajPaketInPovpCene(0,
                               sqlPremest_obrSTORITEV_ID.AsInteger,CenikAI,Koliko, DatumS_1,DatumS_2,
                               C_biv_SIT,C_biv_VLT, PonoviPaket);
        if PonoviPaket then
          StopRazbijPaket := true;

        ObdelajCenoTakseIzBivanja(CenikAI,sqlPremest_obrVALUTA_ID.AsInteger, C_Dajatev_SIT,C_Dajatev_VLT);

        if sqlPremest_obrPOPUST_ODS.AsFloat <> 0 then begin
          if sqlPremest_obrVALUTA_ID.AsInteger = VodilnaValuta_prm then
            C_biv_SIT := C_biv_SIT -((C_biv_SIT-C_Dajatev_SIT)*sqlPremest_obrPOPUST_ODS.AsFloat/100)
          else
            C_biv_VLT := C_biv_VLT -((C_biv_VLT-C_Dajatev_VLT)*sqlPremest_obrPOPUST_ODS.AsFloat/100);
        end;
      end;

      if Odbitek_prm AND (not OdbitekPovCena_prm) AND (sqlPremest_obr['VRSTA_STORITVE'] = Bivanje) then
        VpisiStoritevVRacun_IzSeznama
      else
        VpisiStoritevVRacun(CenikAI,
                            sqlPremest_obr['VRSTA_STORITVE'],
                            sqlPremest_obr['STORITEV_ID'],
                            C_biv_SIT, C_biv_VLT,C_Dajatev_SIT,
                            sqlPremest_obrVALUTA_ID.AsInteger,
                            Koliko, DatumStoritve, 0,
                            sqlPremest_obr['OSEBA_ID'],
                            sqlPremest_obrPOGODBA_ID.AsFloat,
                            sqlPremest_obrRECEPTOR_ID.AsInteger,
                            VezaVikend, Oblika_storitve,
                            sqlPremest_obrKUHINJA_ID.AsInteger,
                            sqlPremest_obrKUHINJA_ID_K.AsInteger,
                            sqlPremest_obrKUHINJA_ID_V.AsInteger);

      if (sqlPremest_obr['VRSTA_STORITVE'] = Bivanje) AND PonoviPaket then begin
//Igor 21.02.2013 >> ok 
//        PozicijaB := Pozicija;
//Igor 21.02.2013 <<
        ObdelajPaketInPovpCene(1,
                               sqlPremest_obrSTORITEV_ID.AsInteger,CenikAI,Koliko, DatumS_1,DatumS_2,
                               C_biv_SIT,C_biv_VLT, PonoviPaket);
      end;

      if Odbitek_prm AND (not OdbitekPovCena_prm) AND (sqlPremest_obr['VRSTA_STORITVE'] = Bivanje) then
        PobrisiSeznam;

      DatumS_1 := DatumS_2;

    until DatumS_1 >= DatumDo;

  end;

  function FilterStoritveOK : boolean;

    function JeMetraStoritev : boolean;
    begin
      dmsql.query('SELECT STORITEV_ID, M_ACCESS FROM STORITEV '+
                 ' WHERE coalesce(M_ACCESS_OK,0) = 1 '+
                   ' AND VRSTA_STORITVE='+inttostr(sqlPremest_obrVRSTA_STORITVE.AsInteger)+
                   ' AND STORITEV_ID='+inttostr(sqlPremest_obrSTORITEV_ID.AsInteger),'dbRecepc');
      Result := (not dmSQL.Prazno);
    end;

  begin
    Result := true;

    if (sqlPremest_obrVRSTA_STORITVE.AsInteger>=5) and (sqlPremest_obrCENA_SIT.Value=0) and JeMetraStoritev then begin
      Result := false;
    end;

  end;

  procedure ObdelajHotelskeStoritve;
  var
    Koliko : LongInt;
    C_biv_SIT,C_biv_VLT,C_Dajatev_SIT,C_Dajatev_VLT : Double;

    procedure VpisiStoritevVRacun_IzSeznama;
    var
      I : Integer;
    begin
      for I:=0 to SezPaketa.Count-1 do
        with TElPaketa(SezPaketa.Items[I]) do begin
          Koliko := Koliko - Kol;

          VpisiStoritevVRacun(sqlPremest_obr['CENIK_AI'],
                              sqlPremest_obr['VRSTA_STORITVE'],
                              sqlPremest_obr['STORITEV_ID'],
                              C_biv_SIT+C_SIT, C_biv_VLT+C_VLT,C_Dajatev_SIT,
                              sqlPremest_obrVALUTA_ID.AsInteger,
                              Kol, DatumStoritve, 0,
                              sqlPremest_obr['OSEBA_ID'],
                              sqlPremest_obrPOGODBA_ID.AsFloat,
                              sqlPremest_obrRECEPTOR_ID.AsInteger,
                              VezaVikend, Oblika_storitve,
                              sqlPremest_obrKUHINJA_ID.AsInteger,
                              sqlPremest_obrKUHINJA_ID_K.AsInteger,
                              sqlPremest_obrKUHINJA_ID_V.AsInteger);
        end;

      if Koliko<>0 then
        VpisiStoritevVRacun(sqlPremest_obr['CENIK_AI'],
                            sqlPremest_obr['VRSTA_STORITVE'],
                            sqlPremest_obr['STORITEV_ID'],
                            C_biv_SIT, C_biv_VLT,C_Dajatev_SIT,
                            sqlPremest_obrVALUTA_ID.AsInteger,
                            Koliko, DatumStoritve, 0,
                            sqlPremest_obr['OSEBA_ID'],
                            sqlPremest_obrPOGODBA_ID.AsFloat,
                            sqlPremest_obrRECEPTOR_ID.AsInteger,
                            VezaVikend, Oblika_storitve,
                            sqlPremest_obrKUHINJA_ID.AsInteger,
                            sqlPremest_obrKUHINJA_ID_K.AsInteger,
                            sqlPremest_obrKUHINJA_ID_V.AsInteger);
    end;

  begin
    {if Event_prm AND
       (sqlPremest_obr['VRSTA_STORITVE'] = Bivanje) AND
       (sqlPremest_obr['STORITEV_ID'] = DefStorEvent_prm) then}
    if ((sqlPremest_obr['VRSTA_STORITVE'] = Bivanje) AND
        (sqlPremest_obr['STORITEV_ID'] = DefStorEvent_prm)) OR
       ((sqlPremest_obr['VRSTA_STORITVE'] = Dajatve) AND
        (sqlPremest_obr['STORITEV_ID'] = DefDajat1Event_prm)) OR
       ((sqlPremest_obr['VRSTA_STORITVE'] = Dajatve) AND
        (sqlPremest_obr['STORITEV_ID'] = DefDajat2Event_prm)) then
      Exit;

    if (Recepcija_prm='KRKA_ZDR') and MetraAccess_IzListe_prm and (not FilterStoritveOK) then
      Exit;


    Koliko := KolicinaStoritve;

    if ObracStorPoDnevih_prm AND (sqlPremest_obr['VRSTA_STORITVE'] = Bivanje) then begin
      if DatumJeVikend(DatumDo,TekociObrat) then
        VezaVikend := 1
      else
        VezaVikend := 0;
    end;

    if (sqlPremest_obr['VRSTA_STORITVE'] = Paketi) then
      Oblika_storitve := sqlPremest_obrOBLIKA_STORITVE.AsInteger;

    if sqlPremest_obr['VRSTA_STORITVE'] = Bivanje then
      DatumStoritve := Int(sqlPremest_obr['DAT_ZAC'])
    else
      DatumStoritve := Date;

    if Auto_TT_prm AND CheckVkljucenaTT_R_prm AND
       (sqlPremest_obr['VRSTA_STORITVE'] = dajatve) AND
       (sqlPremest_obr['STORITEV_ID'] = SifraTT_Vkljuc_prm) then
      Exit;


    with dmOdjava do  { kontrola, ali je trajajoca d.s. že bila popolno placana }
      {if (sqlPremest_obr['VRSTA_STORITVE'] > Dajatve) AND (Hotelski_prosti = 1) AND}
      if (Hotelski_prosti = 1) AND (sqlPremest_obr['NAC_OBR_STORITEV'] = Hotelski_prosti) AND
         (sqlPremest_obr['RACUN_ZAP_PLACILO'] <> Null) AND
         (sqlPremest_obrRACUN_ID_PLACILO.AsInteger <> StRacuna_1) then
        Koliko := 0;

      if (Koliko<>0) AND (sqlPremest_obr['VRSTA_STORITVE'] >= 5) and { kontrola, ali je trajajoca d.s. zakljuèena s protiknjižbo }
         (sqlPremest_obrRACUN_ZAP_PLACILO.AsInteger < 0) AND
         (sqlPremest_obrRACUN_ID_PLACILO.AsInteger = 0) then
        Koliko := 0;


    if Koliko<>0 then begin

      with dmOdjava do
        if sqlPremest_obr['VRSTA_STORITVE'] = Bivanje then begin
          if Up_down then
            Dni_gostov := Dni_gostov + Koliko
          else
            Dni_gostov := Dni_gostov - Koliko;
        end;


      if (not DnevneCene_prm) AND LomiCenik_prm AND NiFiksnaCena AND (DatumDo > Date) AND CenikJeLomljen then begin

        ObdelajStoritevLomljenegaCenika;

      end
      else begin
        with dmOdjava do begin

          C_biv_SIT := sqlPremest_obrCENA_SIT.Value;
          C_biv_VLT := sqlPremest_obrCENA_VLT.Value;

          PonoviPaket := false;
          StopRazbijPaket := false;
          if sqlPremest_obr['VRSTA_STORITVE'] = Bivanje then begin

            if Odbitek_prm AND (not OdbitekPovCena_prm) then
              SezPaketa := TList.Create; { seznam dodatnih storitev paketa }

// Obdelava paketnih storitev
//            if (sqlPremest_obrPAKET_DS.Value = null) OR             // starta oblika paketa
//               (sqlPremest_obrPAKET_DS.AsFloat <> 0) then           // paket ima dodatne storitve
              ObdelajPaketInPovpCene(0,
                                     sqlPremest_obrSTORITEV_ID.AsInteger,sqlPremest_obrCENIK_AI.AsInteger,Koliko,
                                     DatumOd,DatumDo, {Int(sqlPremest_obr['DAT_ZAC']),Int(sqlPremest_obr['DAT_KON']),}
                                     C_biv_SIT,C_biv_VLT, PonoviPaket);
             if PonoviPaket then
               StopRazbijPaket := true;

            ObdelajCenoTakseIzBivanja(sqlPremest_obr['CENIK_AI'], sqlPremest_obrVALUTA_ID.AsInteger, C_Dajatev_SIT,C_Dajatev_VLT);
          end;

          if Odbitek_prm AND (not OdbitekPovCena_prm) AND (sqlPremest_obr['VRSTA_STORITVE'] = Bivanje) then
            VpisiStoritevVRacun_IzSeznama
          else
            VpisiStoritevVRacun(sqlPremest_obr['CENIK_AI'],
                                sqlPremest_obr['VRSTA_STORITVE'],
                                sqlPremest_obr['STORITEV_ID'],
                                C_biv_SIT, C_biv_VLT,C_Dajatev_SIT,
                                sqlPremest_obrVALUTA_ID.AsInteger,
                                Koliko, DatumStoritve, 0,
                                sqlPremest_obr['OSEBA_ID'],
                                sqlPremest_obrPOGODBA_ID.AsFloat,
                                sqlPremest_obrRECEPTOR_ID.AsInteger,
                                VezaVikend, Oblika_storitve,
                                sqlPremest_obrKUHINJA_ID.AsInteger,
                                sqlPremest_obrKUHINJA_ID_K.AsInteger,
                                sqlPremest_obrKUHINJA_ID_V.AsInteger);

          if (sqlPremest_obr['VRSTA_STORITVE'] = Bivanje) AND PonoviPaket then begin
//Igor 21.02.2013 >> ok
//            PozicijaB := Pozicija;
//Igor 21.02.2013 <<
            ObdelajPaketInPovpCene(1,
                                   sqlPremest_obrSTORITEV_ID.AsInteger,sqlPremest_obrCENIK_AI.AsInteger,Koliko,
                                   DatumOd,DatumDo, {Int(sqlPremest_obr['DAT_ZAC']),Int(sqlPremest_obr['DAT_KON']),}
                                   C_biv_SIT,C_biv_VLT, PonoviPaket);
          end;

          if Odbitek_prm AND (not OdbitekPovCena_prm) AND (sqlPremest_obr['VRSTA_STORITVE'] = Bivanje) then
            PobrisiSeznam;

        end;
      end;
    end;
  end;

  procedure ObdelajDodatneStoritve;
  var
    DatumStor : TDateTime;
    Cen_ai : LongInt;
  begin
    with dmOdjava do begin

      if (Recepcija_prm='KRKA_ZDR') and MetraAccess_IzListe_prm and (not FilterStoritveOK) then
        Exit;


      DatumStor := Int(sqlPremest_obr['DAT_ZAC']);
      VezaVikend := 0;
      Oblika_storitve := 0;
      if (sqlPremest_obr['VRSTA_STORITVE'] = Paketi) then
        Oblika_storitve := sqlPremest_obrOBLIKA_STORITVE.AsInteger;

      if (sqlPremest_obr['IZPIS_DANE'] = 0) AND          { storitev se izpiše }
         (sqlPremest_obr['NAC_OBR_STORITEV'] = Hotelski_prosti) then begin

        if sqlPremest_obr['VRSTA_STORITVE']=Gastro then
          Cen_ai := sqlPremest_obrOSEBA_ID.AsInteger
        else
          Cen_ai := sqlPremest_obrCENIK_AI.AsInteger;

        if (PosameznaStoritev AND (sqlPremest_obrRACUN_ZAP_PLACILO.AsInteger = 999)) OR
           ((not PosameznaStoritev) AND
            (sqlPremest_obr['RACUN_ZAP_PLACILO'] = Null) AND { ni placano }
            (((Negativ)     AND (DatumStor <= DatumR_Od)) OR     { !!! PREVERI !!!}
             ((not Negativ) AND (DatumStor <= DatumR_Do))) )   then

          VpisiStoritevVRacun(Cen_ai,
                              sqlPremest_obr['VRSTA_STORITVE'],
                              sqlPremest_obr['STORITEV_ID'],
                              sqlPremest_obrCENA_SIT.Value,
                              sqlPremest_obrCENA_VLT.Value, 0,
                              sqlPremest_obrVALUTA_ID.AsInteger,
                              sqlPremest_obrKOLICINA.Value,
                              Int(sqlPremest_obrDAT_ZAC.AsDateTime), 0,
                              sqlPremest_obr['OSEBA_ID'],
                              sqlPremest_obrPOGODBA_ID.AsFloat,
                              sqlPremest_obrRECEPTOR_ID.AsInteger,
                              VezaVikend, Oblika_storitve,
                              sqlPremest_obrKUHINJA_ID.AsInteger,
                              sqlPremest_obrKUHINJA_ID_K.AsInteger,
                              sqlPremest_obrKUHINJA_ID_V.AsInteger)

        else if (sqlPremest_obr['RACUN_ZAP_PLACILO'] <> Null) AND { placano }
                (Negativ) AND
                (DatumStor > DatumR_Od) AND (DatumStor <= DatumR_Do) then

          VpisiStoritevVRacun(Cen_ai,
                              sqlPremest_obr['VRSTA_STORITVE'],
                              sqlPremest_obr['STORITEV_ID'],
                              sqlPremest_obrCENA_SIT.Value,
                              sqlPremest_obrCENA_VLT.Value, 0,
                              sqlPremest_obrVALUTA_ID.AsInteger,
                              -sqlPremest_obrKOLICINA.Value,
                              Int(sqlPremest_obrDAT_ZAC.AsDateTime), 0,
                              sqlPremest_obr['OSEBA_ID'],
                              sqlPremest_obrPOGODBA_ID.AsFloat,
                              sqlPremest_obrRECEPTOR_ID.AsInteger,
                              VezaVikend, Oblika_storitve,
                              sqlPremest_obrKUHINJA_ID.AsInteger,
                              sqlPremest_obrKUHINJA_ID_K.AsInteger,
                              sqlPremest_obrKUHINJA_ID_V.AsInteger);

      end;
    end;
  end;

begin    { PostaviStoritvePrijave }
  dmSQL1:=TdmSql.Create(self);
  try
    Celoten := PrviRacun OR Prvi_vpis;
    Odjavljen := StatPrij  in [5,99];
    VezaVikend := 0;
    Oblika_storitve := 0;

    TestNegativ;

    with dmOdjava do begin
      dmSQL.Query('select PRIJAVA.DAT_PRI,PRIJAVA.DAT_ODH,PRIJAVA.PRIJAVLJEN,PRIJAVA.FIKSNA_CENA, '+
                         'PRIJAVA.TIP_GOST_ID,PRIJAVA.TIP_PROGRAM_ID,PRIJAVA.TIP_PK_ID,PRIJAVA.GOST_ID,GOST.DRZAVA_ID '+
                    'from PRIJAVA,GOST '+
                   'where PRIJAVA.GOST_ID = GOST.GOST_ID '+
  //  POZOR 19.12.2012                ' and PRIJAVA.OBRAT_ID='+IntToStr(TekociObrat)+
                    ' and PRIJAVA.PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
      if (not dmSQL.Prazno) then begin
        Datum_prihoda:= Int(dmSQL.SQL.FieldByName('DAT_PRI').AsDateTime);
        Datum_odhoda := Int(dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime);
        GostJePrijavljen := dmSQL.SQL.FieldByName('PRIJAVLJEN').AsString = 'D';
        NiFiksnaCena := dmSQL.SQL.FieldByName('FIKSNA_CENA').AsString <> 'D';

        Tip_G := dmSQL.SQL.FieldByName('TIP_GOST_ID').AsInteger;
        Tip_P := dmSQL.SQL.FieldByName('TIP_PROGRAM_ID').AsInteger;
        Tip_PK:= dmSQL.SQL.FieldByName('TIP_PK_ID').AsInteger;
        Drz_id:= dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger;
        Gost_Id := dmSQL.SQL.FieldByName('GOST_ID').AsFloat;

        dmSQL.Query('select PROSTOR_ID,TIP_PROSTOR_ID from PREMESTITEV where STATUS='+#39+'A'+#39+
                    ' and VRSTA_STORITVE=3 and PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
        if not dmSQL.Prazno then begin
          Soba_id := dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger;
          TipP_id := dmSQL.SQL.FieldByName('TIP_PROSTOR_ID').AsInteger;
        end;

      end
      else begin
        Datum_odhoda := DatumR_Do;
        NiFiksnaCena := true;

        Tip_G := TG_ProstiRac_prm;
        Tip_P := TP_ProstiRac_prm;
        Tip_PK:= PK_ProstiRac_prm;
        Drz_id:= DrzavaDomaci_prm;
        Gost_Id := 0;
        Soba_id := 0;
        TipP_id := 0;
      end;

      if RacunStor_PrijID_prm then
        Prij_id := Prijava
      else
        Prij_id := 0;


      sqlPremest_obr.Close;

      if ObracStorPoDnevih_prm then
        sqlPremest_obr.SQL.Text :=
          'select PREMESTITEV.PRIJAVA_ID, PREMESTITEV.PREMESTITEV_ID, '+
                 'PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID, PREMESTITEV.CENIK_AI, '+
                 'PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMESTITEV.POPUST_ODS, PREMESTITEV.VALUTA_ID, '+
                 'PREMESTITEV.KOLICINA, DATUM.DATUM as DAT_ZAC, DATUM.DATUM+1 as DAT_KON, '+
                 'PREMESTITEV.STATUS, PREMESTITEV.PRIJAVLJEN, '+
                 'PREMESTITEV.OBLIKA_STORITVE, PREMESTITEV.IZPIS_DANE, PREMESTITEV.NAC_OBR_STORITEV, '+
                 'PREMESTITEV.RACUN_ID_PLACILO, PREMESTITEV.RACUN_ZAP_PLACILO, PREMESTITEV.OSEBA_ID, '+
                 'PREMESTITEV.POGODBA_ID, PREMESTITEV.RECEPTOR_ID, PREMESTITEV.PAKET_DS, '+
                 'PREMESTITEV.KUHINJA_ID, PREMESTITEV.KUHINJA_ID_K, PREMESTITEV.KUHINJA_ID_V '+
          'from PREMESTITEV, DATUM '+
          'where DATUM.DATUM between trunc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1 '+
           ' and PRIJAVA_ID=:Prij '+
           ' and vrsta_storitve=3 '+
          'union all '+
          'select PRIJAVA_ID, PREMESTITEV_ID, '+
                 'VRSTA_STORITVE, STORITEV_ID, CENIK_AI, '+
                 'CENA_SIT, CENA_VLT, POPUST_ODS, VALUTA_ID, '+
                 'KOLICINA, DAT_ZAC, DAT_KON, STATUS, PRIJAVLJEN, '+
                 'OBLIKA_STORITVE, IZPIS_DANE, NAC_OBR_STORITEV, RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, OSEBA_ID, '+
                 'PREMESTITEV.POGODBA_ID, PREMESTITEV.RECEPTOR_ID, PREMESTITEV.PAKET_DS, '+
                 'PREMESTITEV.KUHINJA_ID, PREMESTITEV.KUHINJA_ID_K, PREMESTITEV.KUHINJA_ID_V '+
          'from PREMESTITEV '+
          'where PRIJAVA_ID=:Prij '+
           ' and VRSTA_STORITVE<>3 '+
          'order by PRIJAVA_ID,PREMESTITEV_ID '
      else
        sqlPremest_obr.SQL.Text :=
          'select PRIJAVA_ID, PREMESTITEV_ID, '+
                 'VRSTA_STORITVE, STORITEV_ID, CENIK_AI, '+
                 'CENA_SIT, CENA_VLT, POPUST_ODS, VALUTA_ID, '+
                 'KOLICINA, DAT_ZAC, DAT_KON, STATUS, PRIJAVLJEN, '+
                 'OBLIKA_STORITVE, IZPIS_DANE, NAC_OBR_STORITEV, RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, OSEBA_ID, '+
                 'PREMESTITEV.POGODBA_ID, PREMESTITEV.RECEPTOR_ID, PREMESTITEV.PAKET_DS, '+
                 'PREMESTITEV.KUHINJA_ID, PREMESTITEV.KUHINJA_ID_K, PREMESTITEV.KUHINJA_ID_V '+
          'from PREMESTITEV '+
          'where PRIJAVA_ID=:Prij '+
          'order by PRIJAVA_ID,PREMESTITEV_ID ';

      sqlPremest_obr.paramByName('Prij').AsInteger:=Prijava;
      sqlPremest_obr.Open;


  {!!!! 20.10.2015}
      if (not sqlPremest_obr.EOF) AND
         ((sqlPremest_obr['PRIJAVLJEN'] = 'D') OR                 { gost je prijavljen }
          ((sqlPremest_obr['PRIJAVLJEN']<>'D') AND Celoten) OR    { odjava in prenos salda }
          ((sqlPremest_obr['PRIJAVLJEN']<>'D') AND Odjavljen) OR  { odjavljen in že povezan }
          (Hotelski_prosti = 1))                            then

        while not sqlPremest_obr.EOF do begin

          if (sqlPremest_obr['VRSTA_STORITVE'] = Bivanje) OR
             (sqlPremest_obr['VRSTA_STORITVE'] = Dajatve) then begin
            {if Hotelski_prosti = 0 then}
            if (sqlPremest_obr['NAC_OBR_STORITEV'] = Hotelski_prosti) then
              ObdelajHotelskeStoritve
          end
          else begin
            if sqlPremest_obrOBLIKA_STORITVE.AsInteger = 1 then begin
               if (sqlPremest_obr['NAC_OBR_STORITEV'] = Hotelski_prosti) then
                 ObdelajHotelskeStoritve;
            end
            else
              ObdelajDodatneStoritve;
          end;

          sqlPremest_obr.Next;
        end;
      sqlPremest_obr.Close;
    end;
  finally
    dmSQL1.Free;
  end;
end;

procedure TdmOdjava.sqlAutoOdjavaCalcFields(DataSet: TDataSet);
var
  Koristi,Placa,Popust : Double;

  procedure DolociKoriscenoVrednost(Prijava : LongInt);

    function KolicinaStoritve : Double;
    var
      DatumPrijOd,DatumPrijDo,
      DatStorOd,DatStorDo : TDateTime;
    begin
      DatumPrijOd := Int(sqlPrijava['DAT_ZAC']);
      DatumPrijDo := Int(sqlPrijava['DAT_KON']);

      if DatumPrijOd < Int(Date) then
        DatStorOd := DatumPrijOd
      else
        DatStorOd := Int(Date);

      if (sqlPrijava['STATUS'] = 'A') AND (sqlPrijava['PRIJAVLJEN'] = 'D') then
        DatStorDo := Int(Date)
      else begin
        if DatumPrijDo < Int(Date) then
          DatStorDo := DatumPrijDo
        else
          DatStorDo := Int(Date);
      end;

      Result := DatStorDo - DatStorOd;
    end;

    procedure ObdelajHotelskeStoritve;
    var
      Koliko,Cena : Double;
    begin
      Koliko := KolicinaStoritve;

      if (sqlPrijavaCENA_SIT.AsFloat = 0) AND (sqlPrijavaCENA_VLT.AsFloat <> 0) then
        Cena := Tolarska_Cena(sqlPrijavaCENA_VLT.AsFloat,
                              sqlPrijavaVALUTA_ID.AsInteger)
      else
        Cena := sqlPrijavaCENA_SIT.AsFloat;

      if Koliko<>0 then
        Koristi := Koristi + (Koliko * Cena);

    end;

    procedure ObdelajDodatneStoritve;
    var
      Cena : Double;
    begin
      if (sqlPrijava['DAT_ZAC'] <= Now) then begin

        if (sqlPrijavaCENA_SIT.AsFloat = 0) AND (sqlPrijavaCENA_VLT.AsFloat <> 0) then
          Cena := Tolarska_Cena(sqlPrijavaCENA_VLT.AsFloat,
                                sqlPrijavaVALUTA_ID.AsInteger)
        else
          Cena := sqlPrijavaCENA_SIT.AsFloat;

        Koristi := Koristi + (sqlPrijavaKOLICINA.value * Cena);
      end;
    end;

  begin
    sqlPrijava.Close;
    sqlPrijava.paramByName('Prijava').AsInteger:=Prijava;
    sqlPrijava.Open;

    while not sqlPrijava.Eof do begin

      if (sqlPrijava['VRSTA_STORITVE'] = Bivanje) OR
         (sqlPrijava['VRSTA_STORITVE'] = Dajatve) then
        ObdelajHotelskeStoritve
      else begin
        if sqlPrijavaOBLIKA_STORITVE.AsInteger = 1 then
          ObdelajHotelskeStoritve
        else
          ObdelajDodatneStoritve;
      end;

      sqlPrijava.Next;
    end;

    sqlPrijava.Close;
  end;

  procedure ObdelajKoriscenoVrednost;
  begin
    { postavitev storitev nosilca }
    DolociKoriscenoVrednost(sqlAutoOdjavaPRIJAVA_ID.AsInteger);

    { postavitev storitev povezanih prijav }
    sqlPovezane_prij.Close;
    sqlPovezane_prij.SQL.Clear;
    sqlPovezane_prij.SQL.Add('select RACUN_ID, PRIJAVA_ID ' +
                           'from RACUN_PRIJAVE ' +
                           'where RACUN_ID = ' + IntToStr(sqlAutoOdjavaRACUN_ID.AsInteger) +
                           'AND STATUS<>3');
    sqlPovezane_prij.Open;

    while not sqlPovezane_prij.EOF do begin

      DolociKoriscenoVrednost(sqlPovezane_prij['PRIJAVA_ID']);

      sqlPovezane_prij.Next;
    end;

    sqlPovezane_prij.Close;
  end;

  procedure DolociPlacanoVrednost(Prijava : LongInt);
  begin
    sqlRacun.Close;
    sqlRacun.paramByName('Prijava').AsInteger:=Prijava;
    sqlRacun.Open;

    while not sqlRacun.EOF do begin

      Placa  := Placa  + (sqlRacunZNESEK_RACUNA.AsFloat -
                          sqlRacunDOLG_RACUNA.AsFloat);

      Popust := Popust + (sqlRacunVR_PROC_POPUST_1.AsFloat +
                          sqlRacunZNESEK_POPUST_1.AsFloat +
                          sqlRacunVR_PROC_POPUST_2.AsFloat +
                          sqlRacunZNESEK_POPUST_2.AsFloat +
                          sqlRacunVR_PROC_POPUST_3.AsFloat +
                          sqlRacunZNESEK_POPUST_3.AsFloat +
                          sqlRacunVR_PROC_POPUST_4.AsFloat +
                          sqlRacunZNESEK_POPUST_4.AsFloat);

      sqlRacun.Next;
    end;

    sqlRacun.Close;
  end;

begin
  Koristi := 0;
  Placa   := 0;
  Popust  := 0;

  ObdelajKoriscenoVrednost;
  DolociPlacanoVrednost(sqlAutoOdjavaPRIJAVA_ID.AsInteger);

  sqlAutoOdjavaDolg.AsFloat := Roundto(Koristi - Placa - Popust, -2);

  {sqlAutoOdjavaDolg.AsFloat := ZaokroziSIT(Koristi) -
                               ZaokroziSIT(Placa) -
                               ZaokroziSIT(Popust);}
end;

function TdmOdjava.PodajStevDokumentaIzRezervacije : string;
begin
  Result := '';
  dmSQL.Query('select DOKUMENT from REZERVACIJA '+
              'where REZERVACIJA_ID='+IntToStr(StRezerv), 'dbRecepc');
  if (not dmSQL.Prazno) then
    Result := dmSQL.SQL.FieldByName('DOKUMENT').AsString;
end;

procedure TdmOdjava.SpremeniTG_prijave(Prijava,SifraTG,SifraTP : Integer);
begin
  if TG_TP_popust_prm=1 then
    dmSQL.Exec('update PRIJAVA set TIP_PROGRAM_ID='+IntToStr(SifraTP)+
               ' where OBRAT_ID='+IntToStr(TekociObrat)+
                 ' and PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc')
  else
    dmSQL.Exec('update PRIJAVA set TIP_GOST_ID='+IntToStr(SifraTG)+
               ' where OBRAT_ID='+IntToStr(TekociObrat)+
                 ' and PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
end;

procedure TdmOdjava.KontrolaTipGostaPrijavi(Prijava : Integer; var Enoti : boolean);
begin
  dmSQL.Query('select GOST_ID,TIP_GOST_ID,TIP_PROGRAM_ID from PRIJAVA '+
              ' where OBRAT_ID='+IntToStr(TekociObrat)+
                ' and PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');

  if ((TG_TP_popust_prm=1) AND (dmSQL.SQL.FieldByName('TIP_PROGRAM_ID').AsInteger <> tblRacuniTipPrograma.AsInteger)) OR
     ((TG_TP_popust_prm<>1) AND (dmSQL.SQL.FieldByName('TIP_GOST_ID').AsInteger <> tblRacuniTipGosta.AsInteger)) then begin

    if not Enoti then
      Enoti := Application.MessageBox(PChar(Trim(NazivGosta(dmSQL.SQL.FieldByName('GOST_ID').Value))+
                                            PrevedenTekst(' je razliènega tipa kot nosilec! Ali poenotim?')),
                                      PChar(PrevedenTekst('Opozorilo')),
                                      MB_ICONINFORMATION+MB_YESNO) = IDYES;

    if Enoti then
      SpremeniTG_prijave(Prijava, tblRacuniTipGosta.AsInteger,tblRacuniTipPrograma.AsInteger);
  end;
end;

procedure TdmOdjava.KontrolaEnakihTipovGostov;
var
  Enoti : boolean;
begin
  Enoti := false;
//  Enoti := Recepcija_prm = 'HIT';

  { kontrola povezane prijave }
  sqlPovezane_prij.Close;
  sqlPovezane_prij.SQL.Clear;
  sqlPovezane_prij.SQL.Add('select RACUN_ID, PRIJAVA_ID, PRISTOP_ZAP, STATUS ' +
                         'from RACUN_PRIJAVE ' +
                         'where RACUN_ID = ' + IntToStr(StRacuna_1) +
                          ' and STATUS<>3');
  sqlPovezane_prij.Open;

  while not sqlPovezane_prij.EOF do begin

    KontrolaTipGostaPrijavi(sqlPovezane_prij['PRIJAVA_ID'],Enoti);

    sqlPovezane_prij.Next;
  end;

  sqlPovezane_prij.Close;
end;

procedure TdmOdjava.tblRacuni_placBeforeCancel(DataSet: TDataSet);
begin
// Igor 06.01.2014 >>
  if Popust_placila_prm AND (tblRacuni_plac.State = dsInsert) AND (tblRacuni_placPopust_id.AsInteger <> 0) and
     (not (tblRacuni_placMetoda.AsInteger in [11,12]))then
    frmOdjava.PobrisiPlacilo_Popust(tblRacuni_placPopust_id.AsInteger);
end;

procedure TdmOdjava.tblRacuni_placBeforeDelete(DataSet: TDataSet);
var
  Znesek_str : string;
begin
  if Popust_placila_prm AND (tblRacuni_placPopust_id.AsInteger <> 0) then
// Igor 06.01.2014 >>
    if tblRacuni_placMetoda.AsInteger in [11,12] then
      frmOdjava.SpremeniPlacilo_Popust(tblRacuni_placPopust_id.AsInteger, -tblRacuni_placZNESEK_1.AsFloat)
    else
      frmOdjava.PobrisiPlacilo_Popust(tblRacuni_placPopust_id.AsInteger);
// Igor 06.01.2014 <<

  if Racun_Avansi_prm AND (tblRacuni_placRACUN_AVANSI_ID.AsInteger<>0) then begin
    if tblRacuni_plac['TIP_PLACILO_ID'] = AvansREC_prm then begin
      str(tblRacuni_placZNESEK.AsFloat:13:2,Znesek_str);
      dmSQL.Exec('update RACUN_AVANSIGL set SALDO = SALDO + '+Znesek_str+' where RACUN_AVANSI_ID = '+IntToStr(tblRacuni_placRACUN_AVANSI_ID.AsInteger), 'DBRECEPC');
    end;
  end;

end;

function TdmOdjava.ObdelajStorno_EMA(Racun_ema,Pozicija,Oseba : Integer; Znesek : Double) : boolean;
var
  Zap,
  Lojalnost_ID:Integer;
  St_KArtice : String;
  Datum_Zadnjega_Azuriranja:TDateTime;
begin
  Result := false;
  with dmOdjava do begin
   { dmSQL.Query('select STEVILKA_KARTICE from SLIP_EMA '+
                ' where STEVILKA_RACUNA = '+IntToStr(tblRacuni_placSTEVILKA_RACUNA_EMA.AsInteger)+
                  ' and PROJEKT_ID = 2', 'dbRecepc');
    if (not dmSQL.Prazno) AND
       (dmSQL.SQL.FieldByName('STEVILKA_KARTICE').AsString<>'') then
      St_KArtice := dmSQL.SQL.FieldByName('STEVILKA_KARTICE').AsString
    else }
      St_KArtice := '';

    Result := Placaj_Z_Kreditno_Kartico_Complete(Racun_ema, Pozicija, Znesek,
                                                 true {storno}, false, Oseba,
                                                 Lojalnost_ID,St_KArtice,Datum_Zadnjega_Azuriranja);
  end;
end;

// Igor 24.12.2013 >>
function TdmOdjava.PoisciKupon(Akcija : integer; St : string; Zn : Double; Check : Integer; var Znesek,Koriscen : Double; var Obstaja : boolean) : boolean;
var
  Params : array[0..1] of Variant;
  Tekst : string;
begin
  Znesek := 0;
  Koriscen := 0;

  Params[0] := Akcija;
  Params[1] := St;

  dmSQL.QueryPrm('SELECT * FROM KUPON_AKCIJE_KUPONI '+
                 ' WHERE AKCIJA_ID=:IZBRANA_AKCIJA '+
                   ' and KUPON_ID=:VNESEN_KUPON ', 'dbRecepc', Params);
                 //  ' and ZNESEK_KORISCENJA=0 and DATUM_KORISCENJA IS NULL', 'dbRecepc', Params);
  if (not dmSQL.Prazno) then begin
    Znesek := dmSQL.SQL.FieldByName('ZNESEK').AsFloat;
    Koriscen := dmSQL.SQL.FieldByName('ZNESEK_KORISCENJA').AsFloat;
    Obstaja := true;

    if Koriscen <> 0 then begin
      Result := false;
      Tekst := 'Kupon je že izkorišèen !';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    end
    else
      Result := true;

    {if Znesek <= Koriscen then begin
      Result := false;
      Tekst := 'Kupon je že izkorišèen !';
    end
    else if not ((dmSQL.SQL.FieldByName('DATUM_OD').AsDateTime <= Date) AND
                 (dmSQL.SQL.FieldByName('DATUM_DO').AsDateTime >= Date)) then begin
      Result := false;
      Tekst := 'Kupon ni veljaven !';
    end
    else if (Check=1) AND (Zn > (Znesek-Koriscen)) then begin
      Result := false;
      Tekst := 'Znesek presega vrednost kupona !';
    end;}
  end
  else begin
    Obstaja := false;
    if Check = 1 then begin
      Result := false;
      Tekst := 'Kupon ne obstaja !';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    end
    else
      Result := true;
  end;
end;

function TdmOdjava.KoristiKupon(Akcija : integer; St : string; Zn : Double; Check : Integer; Obrat,Oseba,R_id,R_zap : LongInt) : boolean;
var
  Z_bona,K_bona : Double;
  Zn_str : string;
  ZeObstaja : boolean;
begin
  if PoisciKupon(Akcija,St, Zn,Check, Z_bona,K_bona, ZeObstaja) then begin

    Result := true;
    str(Zn:13:2,Zn_str);

    if ZeObstaja then
      dmsql.Exec('update KUPON_AKCIJE_KUPONI set ZNESEK_KORISCENJA = ZNESEK_KORISCENJA + '+Zn_str+
                                              ', STR_MESTO_ID = '+IntToStr(Obrat)+
                                              ', DATUM_KORISCENJA = '+FormatSQLDateTime(Now)+
                                              ', OSEBA_ID = '+IntToStr(Oseba)+
                 ' where AKCIJA_ID = '+IntToStr(Akcija)+
                   ' and KUPON_ID = '''+St+'''', 'dbRecepc')
    else
      dmSQL.Exec('insert into KUPON_AKCIJE_KUPONI '+
                 '(AKCIJA_ID, KUPON_ID, DATUM_VPISA, ZNESEK, DATUM_KORISCENJA, STR_MESTO_ID, OSEBA_ID, ZNESEK_KORISCENJA) '+
                 'values ('+IntToStr(Akcija)+','+
                            ''''+St+''','+
                            FormatSQLDateTime(Now)+','+
                            Zn_str+','+
                            FormatSQLDateTime(Now)+','+
                            IntToStr(Obrat)+','+
                            IntToStr(Oseba)+','+
                            Zn_str+')', 'dbRecepc');

  end
  else
    Result := false;
end;

function TdmOdjava.Storno_KoristiKupon(Akcija : integer; St : string; Zn : Double) : boolean;
var
  Z_bona,K_bona : Double;
  Zn_str : string;
begin
  str(Zn:13:2,Zn_str);

  dmsql.Exec('update KUPON_AKCIJE_KUPONI set ZNESEK_KORISCENJA = 0 '+
                                          ', STR_MESTO_ID = 0 '+
                                          ', DATUM_KORISCENJA = NULL'+
             ' where AKCIJA_ID = '+IntToStr(Akcija)+
               ' and KUPON_ID = '''+St+'''', 'dbRecepc');

  Result := dmSQL.SQL.RowsAffected > 0;
end;

function TdmOdjava.PoisciBon_kartica(St : string; Zn : Double; var Znesek,Koriscen : Double; var Obstaja : boolean) : boolean;
var
  Params : array[0..0] of Variant;
  Tekst : string;
begin
  Znesek := 0;
  Koriscen := 0;

  Params[0] := St;

  dmSQL.QueryPrm('SELECT AI, BAR_KODA, DAT_PRODAJE, '+
                        'DAT_VELJAVNOST, VREDNOST, DAT_KORISCENJA, '+
                        'KORISCEN_ZNESEK, STRM_KORISCENJA, POZICIJA_AI '+
                 ' FROM BON_KARTICA '+
                 ' WHERE BAR_KODA=:BAR_KODA ', 'dbRecepc', Params);
                 //  ' and ZNESEK_KORISCENJA=0 and DATUM_KORISCENJA IS NULL', 'dbRecepc', Params);
  if (not dmSQL.Prazno) then begin
    Znesek := dmSQL.SQL.FieldByName('VREDNOST').AsFloat;
    Koriscen := dmSQL.SQL.FieldByName('KORISCEN_ZNESEK').AsFloat;
    Obstaja := true;

    if (dmSQL.SQL.FieldByName('DAT_VELJAVNOST').AsDateTime < Date) then begin
      Result := false;
      Tekst := 'Kupon ni veljaven !';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    end
    else if (not Bon_kartica_DelnoPlac_prm) AND (Koriscen <> 0) then begin
      Result := false;
      Tekst := 'Bon je že izkorišèen !';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    end
    else if Znesek <= Koriscen then begin
      Result := false;
      Tekst := 'Kupon je že izkorišèen !';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    end
   { else if (Zn > (Znesek-Koriscen)) then begin
      Result := false;
      Tekst := 'Znesek presega vrednost kupona !';
    end}
    else
      Result := true;
  end
  else begin
    Obstaja := false;
    Result := false;
    Tekst := 'Bon ne obstaja !';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
  end;
end;

function TdmOdjava.KoristiBon_kartica(St : string; Zn : Double; Obrat,Oseba,R_id,R_zap : LongInt) : boolean;
var
  Z_bona,K_bona : Double;
  Zn_str : string;
  ZeObstaja : boolean;
begin
  if PoisciBon_kartica(St, Zn,Z_bona,K_bona, ZeObstaja) then begin

    Result := true;
    str(Zn:13:2,Zn_str);

    dmsql.Exec('update BON_KARTICA set KORISCEN_ZNESEK = NVL(KORISCEN_ZNESEK,0) + '+Zn_str+
                                    ', STRM_KORISCENJA = '+IntToStr(Obrat)+
                                    ', DAT_KORISCENJA = '+FormatSQLDateTime(Now)+
                 ' where BAR_KODA = '''+St+'''', 'dbRecepc');
  end
  else
    Result := false;
end;

function TdmOdjava.Storno_KoristiBon_kartica(St : string; Zn : Double) : boolean;
var
  Z_bona,K_bona : Double;
  Zn_str : string;
begin
  str(Zn:13:2,Zn_str);

  dmsql.Exec('update BON_KARTICA set KORISCEN_ZNESEK = NVL(KORISCEN_ZNESEK,0) - '+Zn_str+
             ' where BAR_KODA = '''+St+'''', 'dbRecepc');

  Result := dmSQL.SQL.RowsAffected > 0;
end;


function TdmOdjava.PoisciDobroimetje(St : string; Zn : Double; var Znesek : Double; var Obstaja : boolean; var Naziv : string) : boolean;
var
  Params : array[0..0] of Variant;
  Tekst : string;
begin
  Znesek := 0;
  Naziv := '';

  Params[0] := St;

  dmSQL.QueryPrm('SELECT NAZIV, ZAC_SALDO, SALDO, ST_KARTICE  '+
                 ' FROM KARTICASALDO WHERE LETO=extract(year from sysdate) AND STATUS=1 '+
                  ' AND ST_KARTICE=:ST_K ', 'dbRecepc', Params);
  if (not dmSQL.Prazno) then begin
    Znesek := dmSQL.SQL.FieldByName('SALDO').AsFloat;
    Naziv := dmSQL.SQL.FieldByName('NAZIV').AsString;
    Obstaja := true;

    if Znesek <= 0 then begin
      Result := false;
      Tekst := 'Vrednost dobroimetja ni ustrezna!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    end
    else
      Result := true;
  end
  else begin
    Obstaja := false;
    Result := false;
    Tekst := 'Kartica ne obstaja !';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
  end;
end;

function TdmOdjava.KoristiDobroimetje(St : string; Zn : Double; Obrat,Oseba,R_id,R_zap : LongInt) : boolean;
var
  Z_bona,K_bona : Double;
  Zn_str, Naziv : string;
  ZeObstaja : boolean;
begin
  if PoisciDobroimetje(St, Zn,Z_bona, ZeObstaja,Naziv) then begin

    Result := true;
    str(Zn:13:2,Zn_str);

    dmsql.Exec('update KARTICASALDO SET SALDO=coalesce(SALDO,0) - '+Zn_str+
               ' where LETO=extract(year from sysdate) AND STATUS=1 AND ST_KARTICE = '''+St+'''', 'dbRecepc');

  end
  else
    Result := false;
end;

function TdmOdjava.Storno_KoristiDobroimetje(St : string; Zn : Double) : boolean;
var
  Z_bona,K_bona : Double;
  Zn_str : string;
begin
  str(Zn:13:2,Zn_str);

  dmsql.Exec('update KARTICASALDO SET SALDO=coalesce(SALDO,0) + '+Zn_str+
             ' where LETO=extract(year from sysdate) AND STATUS=1 AND ST_KARTICE = '''+St+'''', 'dbRecepc');

  Result := dmSQL.SQL.RowsAffected > 0;
end;


function TdmOdjava.BallyGostOK(G_id : double; Pozor,Slika,JePopust : boolean) : boolean;
var
  rezultat:Tgost;
begin
  Result := false;

  rezultat:=Tgost.Create;
{$IFDEF HIT_GOST}
  rezultat:=ReturnPlayersData(G_id);
{$ENDIF}

  try
    if not rezultat.Napaka then begin

      if Pozor AND rezultat.Prepoved then begin
        if JePopust then
          MessageDlg(PrevedenTekst('Gost ime prepoved! Privilege popust mu ne pripada!'),mtError,[mbOk],0)
        else
          MessageDlg(PrevedenTekst('Gost ime prepoved! Plaèevanje s toèkami ni dovoljeno!'),mtError,[mbOk],0);
      end

      else begin
        Result := true;

        BallyGost_id := G_id;
        BallyGost_Ime := rezultat.Priimek + ' ' + rezultat.Ime;
        BallyGost_Klub := rezultat.Klubski_nivo;
        if Bally_MinusTocke_prm then
          BallyGost_Stanje := {!!!}ABS(rezultat.Stanje_tock)
        else
          BallyGost_Stanje := rezultat.Stanje_tock;

        if Slika then begin
          sqlSlikaGosta.Close;
          sqlSlikaGosta.paramByName('G_id').AsFloat := BallyGost_id;
          sqlSlikaGosta.Open;

          dmKronologija.gdpr_racun(TekocaOseba, tblRacuniRACUN_ID.AsInteger, 1, 'HIS', c_gdrp_gost_vpogled+'  Bally_id:'+FloatToStr(BallyGost_id));

        end;

      end;

    end
    else if Pozor then
      MessageDlg(PrevedenTekst('NAPAKA: ')+rezultat.koda_napake+' '+dmOdjava.get_bally_napaka(rezultat.koda_napake),mtError,[mbOk],0);
      //MessageDlg(PrevedenTekst('NAPAKA: ')+rezultat.Napaka_opis,mtError,[mbOk],0);
  except
    MessageDlg(PrevedenTekst('NAPAKA: '),mtError,[mbOk],0);
  end;

  rezultat.Free;
end;

function TdmOdjava.JePrivilegePopust(pop_id : integer; var K_Nivo : string) : boolean;
begin
  Result := false;
  K_Nivo := '';
  dmSQL.Query('select POPUST_ID,PRIV_POP_ID from POPUST '+
              ' where nvl(PRIV_POP_ID,'' '') <> '' '''+
                ' and POPUST_ID = '+IntToStr(pop_id), 'dbRecepc');
  Result := (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('POPUST_ID').AsInteger = pop_id);
  if Result then
    K_Nivo := dmSQL.SQL.FieldByName('PRIV_POP_ID').AsString;
end;

function TdmOdjava.JeBallyPlacilo(R,Z : LongInt) : boolean;
begin
  dmSQL.Query('select Count(RP.RACUN_ID) as CNT from RACUNI_PLACILA RP, PLACILO P '+
              ' where RP.TIP_PLACILO_ID = P.TIP_PLACILO_ID '+
                ' and P.METODA in (8,11,12) '+
                ' and RP.RACUN_ID = '+IntToStr(R) +
                ' and RP.RACUN_ZAP= '+IntToStr(Z), 'dbRecepc');
  Result := (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CNT').AsInteger > 0);
end;


function TdmOdjava.BallyUporabniskoIme : string;
begin
  if AppGlob.UporabniskoIme='ROS' then
    Result := 'sanja'
  else
    Result := AppGlob.UporabniskoIme;
end;

procedure TdmOdjava.BallyLog(zahteva,odgovor: WideString;d1,d2:TdateTime;napaka_koda,napaka_opis,metoda:String);
var q:String;
begin
  try
    q:='INSERT INTO CMP_LOG (WS_METODA, KLIC_WS_DATUM,'+
                            'INPUT_PARAMETRI, ODGOVOR_WS_DATUM, OUTPUT_PARAMETRI,'+
                            'ERROR_CODE)'+
                  'VALUES ( '+
                         ''''+metoda+''','+
                         FormatSQLDateTime(d1)+','+
                         ''''+DvaApostrofa(zahteva)+''','+
                         FormatSQLDateTime(d2)+','+
                         ''''+DvaApostrofa(odgovor)+''','+
                         ''''+napaka_koda+''')';

    dmsql.Exec(q,'DBRECEPC');
  except
  end;
end;

Function TdmOdjava.get_bally_napaka(id: string): string;
begin
  result := '';
  dmSQL.Query('SELECT nvl(slo_opis,ang_opis) OPIS FROM bally_napake where id=' + id, 'DBRECEPC');
  if (not dmSQL.Prazno) then
    result := dmSQL.SQL.FieldByName('opis').AsString
  else
    result := 'NEZNANA CMP NAPAKA '+id;
end;

function TdmOdjava.ParsajPlacnika(str: string):String;
var s1: Integer;
var vms:String;
var prvidve:String; //èe nista 45 ni cmp kartica
var cetrta:String; //èe ni 1 potem je možnost zlorabe!
var kartica:String;
begin
  //%4511000002010?;10000000000020?
  result:='';
  //èe smo stvar prebrali preko èitalca
  if (length(str)>12) and (str[1]='%') then begin
    vms:=midStr(str,2,13);
    prvidve:=leftStr(vms,2);
    cetrta:=vms[4];
    kartica:=midstr(vms,5,9);
    if (prvidve='45') and (cetrta='1')  then begin
      try
        s1 := StrToInt(Kartica);
        result := IntToStr(s1);
      except
        on e:exception do begin
          Showmessage('NAPAKA:' + e.message );
        end;
      end;
    end
    else
      MessageDlg(PrevedenTekst('Napaèna kartica!'),mtError,[mbOk],0);
  end
  else if (length(str)<=9) and (str[1]<>'%') then begin    //èe smo poskušali z roènim vnosom
    if IsNumber(str) then
      result:=str
    else
      MessageDlg(PrevedenTekst('Nepravilna številka gosta!'),mtError,[mbOk],0);
  end
  else
    MessageDlg(PrevedenTekst('Nepravilna številka gosta!'),mtError,[mbOk],0);
end;


procedure TdmOdjava.RazdeliRacun;
begin
  with dmOdjava do begin
    frmOdjava.KopirajZapis(tblRacuni);

    PrvicDeljeni := true;

    tblRacuniPOPUST_ID_1.ReadOnly := false;
    tblRacuniPROC_POPUST_1.ReadOnly := false;
    tblRacuniZNESEK_POPUST_1.ReadOnly := false;
    tblRacuniPOPUST_ID_2.ReadOnly := false;
    tblRacuniPROC_POPUST_2.ReadOnly := false;
    tblRacuniZNESEK_POPUST_2.ReadOnly := false;
    tblRacuniPOPUST_ID_3.ReadOnly := false;
    tblRacuniPROC_POPUST_3.ReadOnly := false;
    tblRacuniZNESEK_POPUST_3.ReadOnly := false;
    tblRacuniPOPUST_ID_4.ReadOnly := false;
    tblRacuniPROC_POPUST_4.ReadOnly := false;
    tblRacuniZNESEK_POPUST_4.ReadOnly := false;

    tblRacuni['RACUN_ID'] := NovaSifra('RACUN_ID');
    tblRacuni['OBRAT_ID'] := TekociObrat;
    tblRacuni['TIP_PLACILO_ID'] := Null;
    tblRacuni['OSEBA_ID'] := TekocaOseba;

    tblRacuni['VRED_DAJATEV'] := 0;
    tblRacuni['STARI_DOLG'] := 0;
    tblRacuni['DOLG_RACUNA'] := 0;
    tblRacuni['ZNESEK_RACUNA'] := 0;

    tblRacuni['DOKUMENT_ID'] := Null;

    tblRacuni['OPOMBA'] := Null;
    tblRacuni['POPUST_ID_1'] := Null;
    tblRacuni['POPUST_ID_2'] := Null;
    tblRacuni['POPUST_ID_3'] := Null;
    tblRacuni['POPUST_ID_4'] := Null;

    tblRacuni['PROC_POPUST_1'] := Null;
    tblRacuni['PROC_POPUST_2'] := Null;
    tblRacuni['PROC_POPUST_3'] := Null;
    tblRacuni['PROC_POPUST_4'] := Null;

    tblRacuni['VR_PROC_POPUST_1'] := 0;
    tblRacuni['VR_PROC_POPUST_2'] := 0;
    tblRacuni['VR_PROC_POPUST_3'] := 0;
    tblRacuni['VR_PROC_POPUST_4'] := 0;

    tblRacuni['ZNESEK_POPUST_1'] := Null;
    tblRacuni['ZNESEK_POPUST_2'] := Null;
    tblRacuni['ZNESEK_POPUST_3'] := Null;
    tblRacuni['ZNESEK_POPUST_4'] := Null;

    tblRacuni['F_STEVILKA_RACUNA'] := Null;
    tblRacuni['FISKALIZACIJA'] := Null;
    tblRacuni['F_OZNAKA_DU'] := Null;
    tblRacuni['F_PODPIS'] := Null;

    tblRacuni['STORNO_RACUN_ID'] := Null;
    tblRacuni['STORNO_RACUN_ZAP'] := Null;
    tblRacuni['F_DATUMIZDAJE_VKR'] := Null;
    tblRacuni['F_STEVILKA_VKR'] := Null;
    tblRacuni['F_SET_VKR'] := Null;
    tblRacuni['F_SERIAL_VKR'] := Null;

    StRacuna_2 := tblRacuni['RACUN_ID'];

    tblRacuni.Post;
    Bookmark_2 := tblRacuni.Bookmark;

    dmSQL.Exec('insert into RACUN_PRIJAVE ( RACUN_ID, PRIJAVA_ID, PRISTOP_ZAP, STATUS ) '+
                                        '(select '+IntToStr(StRacuna_2)+', PRIJAVA_ID, PRISTOP_ZAP, STATUS '+
                                         ' from RACUN_PRIJAVE where RACUN_ID='+IntToStr(StRacuna_1)+')', 'dbRecepc');


    dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                     'RAZDELITEV RAÈUNA   - R:'+
                     IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                     IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                     ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                     ' - '  +ImeGosta_1);

    OdpriRacun(StRacuna_1,StRacuna_2,StRacuna_zap);

    frmOdjava.pnlPreklop.Visible := true;
    frmOdjava.grdStoritev.Options := frmOdjava.grdStoritev.Options + [dgMultiSelect] {- [dgRowSelect]};
    frmOdjava.btnRacun_1.Enabled := true;
    frmOdjava.btnRacun_2.Enabled := true;
    frmOdjava.btnRacun_1.Down := true;

//    tblRacuni.Bookmark := Bookmark_1;
    LocateRacun(StRacuna_1);
    tblRacuni.Edit;
    frmOdjava.PostaviDostopPopustov;
  end;
end;

function TdmOdjava.Podaj_SobOseb_racuna(R_ID : integer; var Sob,Oseb : integer) : boolean;
begin
  Result := false;

  dmSQL.Query(KonvertSQL.Prevedi_SQL(
              'select count(distinct PROSTOR_ID) SOB, count(PRIJAVA_ID) OSEB from ('+
              'select PREMESTITEV.PROSTOR_ID, RACUN_PRIJAVE.PRIJAVA_ID '+
              'from RACUN_PRIJAVE,PREMESTITEV '+
              'where RACUN_PRIJAVE.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID and '+
                    'PREMESTITEV.STATUS='+#39+'A'+#39+' and '+
                    'PREMESTITEV.VRSTA_STORITVE=3 and '+
                    'RACUN_PRIJAVE.RACUN_ID='+IntToStr(R_ID)+' and '+
                    'RACUN_PRIJAVE.STATUS<>3 '+
              'union '+
              'select RACUNI.PROSTOR_ID, RACUNI.PRIJAVA_ID '+
              'from RACUNI '+
              'where RACUNI.RACUN_ID='+IntToStr(R_ID)+
              ') Tabela'), 'dbRecepc');

  if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('OSEB').AsInteger <> 0) then begin
    Result := true;
    Sob := dmSQL.SQL.FieldByName('SOB').AsInteger;
    Oseb := dmSQL.SQL.FieldByName('OSEB').AsInteger;
  end;
end;

function TdmOdjava.Je_M_REF_placilo(R_id,R_zap, metoda : integer) : boolean;
begin
  Result := false;

  sqlAkontacija.Close;
  sqlAkontacija.SQL.Clear;
  sqlAkontacija.SQL.Add('select RACUNI_PLACILA.STEVILKA, RACUNI_PLACILA.M_REF, RACUNI_PLACILA.ZNESEK '+
                         ' from RACUNI_PLACILA, PLACILO '+
                        ' where RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                          ' and PLACILO.METODA = '+IntToStr(metoda)+
                          ' and RACUN_ID='+IntToStr(R_id)+
                          ' and RACUN_ZAP='+IntToStr(R_zap));
  sqlAkontacija.Open;

  if not (sqlAkontacija.EOF AND sqlAkontacija.BOF) then
    Result := (sqlAkontacija.FieldByName('STEVILKA').AsString <> '') OR (sqlAkontacija.FieldByName('M_REF').AsString <> '');

end;

procedure TdmOdjava.PreveriInPosljiNaFurs(R_id,R_zap : integer);
begin
  if mBillsAktiven_prm then begin
    if Je_M_REF_placilo(R_id,R_zap, 16) then
      mBillsNaFurs(R_id*100+R_zap,'H');
//          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,TekocaOseba,Now,
//                         'FISK MBILLS RAÈUNA - R:'+
//                         IntToStr(Racun)+'/'+
//                         IntToStr(Zapored)+
//                         ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
//                         ' - '  +ImeGosta_1 + ' - ' +
//                         ' MBILLS:'+ sqlAkontacija.FieldByName('STEVILKA').AsString +'  '+
//                         FormatFloat('###,###,##0.00',sqlAkontacija.FieldByName('ZNESEK').Value));


  end;
end;


procedure TdmOdjava.tblGostiTBNewRecord(DataSet: TDataSet);
begin
  dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsInteger := Def_IdNO;
end;



end.












