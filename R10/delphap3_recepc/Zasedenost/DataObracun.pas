unit DataObracun;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB, 
  Wwdatsrc, Wwquery, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmObracun = class(TDataModule)
    tblPrijave_gib: TFDTable;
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
    dsRacuni_plac: TDataSource;
    tblRezerv_glava: TFDTable;
    tblRezerv_doloc: TFDTable;
    tblRezerv_dolocREZERVACIJA_ID: TFloatField;
    tblRezerv_dolocDOLOCILO_ID: TFloatField;
    tblRezerv_dolocOBRAT_ID: TFloatField;
    tblRezerv_dolocDATUM_ZAC: TDateTimeField;
    tblRezerv_dolocDATUM_KON: TDateTimeField;
    tblRezerv_dolocPARTNER_ID: TFloatField;
    tblRezerv_dolocPOGODBA_ID: TFloatField;
    tblRezerv_dolocGOST_ID: TFloatField;
    tblRezerv_dolocNAZIV_OSEBA: TStringField;
    tblRezerv_dolocALI_ZASEDA_LEZ: TStringField;
    tblRezerv_dolocVRSTA_PROSTORA: TFloatField;
    tblRezerv_dolocTIP_PROSTORA: TFloatField;
    tblRezerv_dolocKOLIKO_SOB: TFloatField;
    tblRezerv_dolocKOLIKO_OSEB: TFloatField;
    tblRezerv_dolocKORISTI_OSEB: TFloatField;
    tblRezerv_dolocTIP_OBROK_P: TStringField;
    tblRezerv_dolocTIP_OBROK_O: TStringField;
    tblRezerv_dolocTIP_GOST_ID: TFloatField;
    tblRezerv_dolocPOPUST_ID: TFloatField;
    tblRezerv_dolocPOPUST_PROC: TFloatField;
    tblRezerv_dolocPOPUST_ZNES: TFloatField;
    tblRezerv_dolocPOP_VALUTA_ID: TFloatField;
    tblRezerv_dolocAKONTACIJA: TFloatField;
    tblRezerv_dolocAKONT_VALUTA_ID: TFloatField;
    tblRezerv_dolocDATUM_AKONT: TDateTimeField;
    tblRezerv_dolocTIP_PLACILO_ID: TFloatField;
    tblRezerv_dolocOSEBA_ID: TFloatField;
    tblRezerv_dolocSTATUS: TStringField;
    tblRezerv_dolocOPOMBA: TStringField;
    tblRezerv_dolocSPOL: TStringField;
    tblRezerv_dolocDATUM_UPDATE: TDateTimeField;
    tblRezerv_glavaREZERVACIJA_ID: TFloatField;
    tblRezerv_glavaOBRAT_ID: TFloatField;
    tblRezerv_glavaSTATUS: TStringField;
    tblRezerv_glavaDAT_REZERVACIJA: TDateTimeField;
    tblRezerv_glavaDAT_OPCIJA: TDateTimeField;
    tblRezerv_glavaPARTNER_ID: TFloatField;
    tblRezerv_glavaPOGODBA_ID: TFloatField;
    tblRezerv_glavaNAZIV_OSEBA: TStringField;
    tblRezerv_glavaNAS_ULICA: TStringField;
    tblRezerv_glavaPOSTA_ID: TStringField;
    tblRezerv_glavaNAS_POSTA: TStringField;
    tblRezerv_glavaSPOL: TStringField;
    tblRezerv_glavaOSEBA_ID: TFloatField;
    tblRezerv_glavaOPOMBA: TStringField;
    tblRezerv_glavaNAC_OBRAC_PRO: TStringField;
    tblRezerv_glavaZNE_PROVIZIJA1: TFloatField;
    tblRezerv_glavaZNE_PROVIZIJA2: TFloatField;
    tblRezerv_glavaDATUM_UPDATE: TDateTimeField;
    SqlPlacila: TFDQuery;
    dsSqlPlacila: TDataSource;
    SqlPlacilaTIP_PLACILO_ID: TFloatField;
    SqlPlacilaTIP_PLACILO: TStringField;
    SqlRacuni: TFDQuery;
    dsSqlRacuni: TDataSource;
    SqlRacuniRACUN_ID: TFloatField;
    SqlRacuniRACUN_ZAP: TFloatField;
    SqlRacuniZNESEK_RACUNA: TFloatField;
    SqlRacuniNAZIV: TStringField;
    SqlRacuniOpis_zapored: TStringField;
    SqlRacuniStevilkaSobe: TIntegerField;
    SqlRacuniPRIJAVA_ID: TFloatField;
    SqlRacuniSTATUS: TFloatField;
    SqlRacuniOpis_status: TStringField;
    SqlPrijave: TFDQuery;
    SqlPrijavePRIJAVA_ID: TFloatField;
    SqlPrijaveGOST_ID: TFloatField;
    SqlPrijaveTIP_GOST_ID: TFloatField;
    SqlPrijaveDAT_PRI: TDateTimeField;
    SqlPrijavePRIJAVLJEN: TStringField;
    sqlInvr_sinhro: TFDQuery;
    sqlAvansi: TFDQuery;
    sqlAvansiRACUN_ID: TFloatField;
    sqlAvansiREZERVACIJA_ID: TFloatField;
    sqlAvansiNAZIV_OSEBA: TStringField;
    sqlAvansiZNESEK: TFloatField;
    sqlAvansiDATUM_PLAC: TDateTimeField;
    dsSqiAvansi: TDataSource;
    SqlIztrzek_rec: TFDQuery;
    SqlIztrzek_recOSEBA_ID: TFloatField;
    SqlIztrzek_recNAZIV: TStringField;
    SqlIztrzek_recTIP_PLACILO_ID: TFloatField;
    SqlIztrzek_recTIP_PLACILO: TStringField;
    dsSqlIztrzek_rec: TDataSource;
    SqlIztrzek: TFDQuery;
    dsSqlIztrzek: TDataSource;
    sqlPrijave_gib: TFDQuery;
    sqlRacuni_plac: TFDQuery;
    SqlIztrzek_recZNESEK: TFloatField;
    SqlPlacilaZNESEK: TFloatField;
    sqlAnalitRacuni: TFDQuery;
    dsAnalitRacuni: TDataSource;
    sqlAnalitRacuniRACUN_ID: TFloatField;
    sqlAnalitRacuniRACUN_ZAP: TFloatField;
    sqlAnalitRacuniZNESEK_RACUNA: TFloatField;
    sqlAnalitRacuniDOLG_RACUNA: TFloatField;
    sqlAnalitRacuniDATUM_RACUNA: TDateTimeField;
    sqlAnalitRacuniDATUM_OD: TDateTimeField;
    sqlAnalitRacuniDATUM_DO: TDateTimeField;
    sqlAnalitRacuniPRIJAVA_ID: TFloatField;
    sqlAnalitRacuniSTATUS: TFloatField;
    sqlAnalitRacuniHOTEL_PROST: TFloatField;
    sqlAnalitRacuniNAZIV: TStringField;
    sqlAnalitRacuniREZERVACIJA_ID: TFloatField;
    sqlAnalitRacuniSKUPINA_ID: TFloatField;
    sqlAnalitRacuniNAZIV_1: TStringField;
    sqlAnalitRacuniVR_PROC_POPUST_1: TFloatField;
    sqlAnalitRacuniVR_PROC_POPUST_2: TFloatField;
    sqlAnalitRacuniVR_PROC_POPUST_3: TFloatField;
    sqlAnalitRacuniVR_PROC_POPUST_4: TFloatField;
    sqlAnalitRacuniZNESEK_POPUST_1: TFloatField;
    sqlAnalitRacuniZNESEK_POPUST_2: TFloatField;
    sqlAnalitRacuniZNESEK_POPUST_3: TFloatField;
    sqlAnalitRacuniZNESEK_POPUST_4: TFloatField;
    sqlAnalitRacuniOpis_zapored: TStringField;
    sqlAnalitRacuniOpis_status: TStringField;
    sqlAnalitRacuniOpis_vrsta: TStringField;
    sqlAnalitRacuniStevilkaSobe: TIntegerField;
    sqlAnalitRacuniDAT_PRI: TDateTimeField;
    sqlAnalitRacuniDAT_ODH: TDateTimeField;
    sqlAvansiDATUM_UPDATE: TDateTimeField;
    SqlPrijaveTIP_PROSTOR_ID: TFloatField;
    SqlPrijavePROSTOR_ID: TFloatField;
    SqlPrijaveSTORITEV_ID: TFloatField;
    sqlRacuni_mir: TFDQuery;
    sqlRacuni_mirPRIJAVA_ID: TFloatField;
    sqlRacuniVMir: TFDQuery;
    sqlRacuniVMirRACUN_ID: TFloatField;
    sqlRacuniVMirNAZIV: TStringField;
    sqlRacuniVMirZNESEK_RACUNA: TFloatField;
    sqlRacuniVMirDOLG_RACUNA: TFloatField;
    sqlRacuniVMirDATUM: TDateTimeField;
    SqlPrijaveTIP_PROGRAM_ID: TFloatField;
    sqlRacuniVMirPOPUST_RACUNA: TFloatField;
    sqlRacuniVMirBruto_znesek: TFloatField;
    sqlStat_tg: TFDQuery;
    sqlStat_tgSTRMESTO: TStringField;
    sqlStat_tgTIPGOSTA: TStringField;
    sqlStat_tgPRIJAVE_D: TFloatField;
    sqlStat_tgNOCITVE_D: TFloatField;
    sqlStat_tgPovpDni_D: TFloatField;
    sqlStat_tgPrijave_T: TFloatField;
    sqlStat_tgNocitve_T: TFloatField;
    sqlStat_tgPovpDni_T: TFloatField;
    sqlStat_tgPRIJAVE: TFloatField;
    sqlStat_tgNOCITVE: TFloatField;
    sqlStat_tgPovpDni: TFloatField;
    sqlStat_tgProcent: TFloatField;
    dsStat_tg: TwwDataSource;
    sqlNoci_tukaj: TFDQuery;
    dsNoci_tukaj: TwwDataSource;
    sqlNoci_tukajSTRMESTO: TStringField;
    sqlNoci_tukajTIPGOST: TFloatField;
    sqlNoci_tukajNAZIV: TStringField;
    sqlNoci_tukajNOC_D: TFloatField;
    sqlNoci_tukajNOC_T: TFloatField;
    sqlNoci_tukajNoc_skup: TIntegerField;
    sqlNoci_tukajNOC_R: TFloatField;
    sqlNoci_tukajNoc_prij: TIntegerField;
    sqlPrij_prij: TFDQuery;
    sqlPrij_prijPRIJAVA_ID: TFloatField;
    sqlPrij_prijGOST_ID: TFloatField;
    sqlPrij_prijDAT_PRI: TDateTimeField;
    sqlPrij_prijDAT_ODH: TDateTimeField;
    sqlPrij_prijALI_ZASEDA_LEZ: TStringField;
    sqlPrij_prijFIKSNA_CENA: TStringField;
    sqlStat_tgTIP_GOST_ID: TFloatField;
    sqlNoc_tukajTG: TFDQuery;
    sqlNoc_tukajTP: TFDQuery;
    sqlPaket_ds: TFDQuery;
    sqlRacuni_mirHOTEL_PROST: TFloatField;
    sqlRacuniVMirHOTEL_PROST: TFloatField;
    sqlRacuniVMirOpis_vrsta: TStringField;
    tblPrijave_gibOBLIKA_STORITVE: TFloatField;
    tblPrijave_gibOBROKI: TStringField;
    sqlTaksa: TFDQuery;
    sqlTaksaSTORITEV_ID: TFloatField;
    sqlTaksaLETO_OD: TFloatField;
    sqlTaksaLETO_DO: TFloatField;
    sqlTaksaCENASTORITVE: TFloatField;
    sqlAvansiDATUM_ZAC: TDateTimeField;
    sqlAnalitRacuniImeGosta: TStringField;
    sqlAnalitRacuniGOST_ID: TFloatField;
    sqlAnalitRacuniNAZIV_GOST: TStringField;
    SqlRacuniGOST_ID: TFloatField;
    SqlRacuniNAZIV_GOST: TStringField;
    SqlRacuniImeGosta: TStringField;
    sqlStatTG_TP: TFDQuery;
    dsStatTG_TP: TwwDataSource;
    sqlStatTG_TPSTRMESTO: TStringField;
    sqlStatTG_TPTIPGOSTA: TStringField;
    sqlStatTG_TPTIPPROGRAMA: TStringField;
    sqlStatTG_TPDRZAVA: TStringField;
    sqlStatTG_TPNOCITVE: TFloatField;
    sqlStatTG_TPPROMET_H: TFloatField;
    sqlStatTG_TPPROMET_D: TFloatField;
    sqlStatTG_TPPROMET_Z: TFloatField;
    sqlStatTG_TPPROMET_T: TFloatField;
    sqlStatTG_TPPROMET: TFloatField;
    sqlTaksaOPROSCEN: TFloatField;
    sqlRacuniVMirOPOMBA: TStringField;
    sql_AnalPlacStor: TFDQuery;
    sql_AnalPlacStorKATEGORIJA: TFloatField;
    sql_AnalPlacStorTIP_PLACILO_ID: TFloatField;
    sql_AnalPlacStorRACUN_ID: TFloatField;
    sql_AnalPlacStorVRSTA_STORITVE: TFloatField;
    sql_AnalPlacStorSTORITEV_ID: TFloatField;
    sql_AnalPlacStorCENIK_AI: TFloatField;
    sql_AnalPlacStorDAVEK_PROC: TFloatField;
    sql_AnalPlacStorKOLICINA: TFloatField;
    sql_AnalPlacStorCENA_SIT: TFloatField;
    sql_AnalPlacStorCENA_VLT: TFloatField;
    sql_AnalPlacStorVALUTA_ID: TFloatField;
    sql_AnalPlacStorZNESEK: TFloatField;
    sql_AnalPlacStorPOPUST: TFloatField;
    sql_AnalPlacStorDATUM: TDateTimeField;
    sql_AnalPlacStorOBRAT_ID: TFloatField;
    sqlNocT_TG_MS: TFDQuery;
    sqlNocT_TP_MS: TFDQuery;
    sql_AnalPlacStorPROSTOR_ID: TFloatField;
    sqlAvansiZAVEZANEC: TFloatField;
    sqlAvansiDEVIZNI_ZNESEK: TFloatField;
    sqlAvansiOZNAKA: TStringField;
    sqlAvansiTip: TStringField;
    sqlAvansiZnesekSIT: TFloatField;
    SqlPrijaveDATUM_PRIHODA: TDateTimeField;
    sqlPrijava_odjava: TFDQuery;
    sqlPrijava_odjavaPRIJAVA_ID: TFloatField;
    sqlPrijava_odjavaPRIJAVA_ID_ODJ: TFloatField;
    sqlPrijava_odjavaSTATUS: TFloatField;
    sqlRacuni_prij: TFDQuery;
    sqlRacuni_prijRACUN_ID: TFloatField;
    sqlRacuni_prijPRIJAVA_ID: TFloatField;
    sqlRacuni_prijPRISTOP_ZAP: TFloatField;
    sqlRacuni_prijSTATUS: TFloatField;
    sqlRacuniGosta: TFDQuery;
    sqlRacuniDan: TFDQuery;
    sqlRacuniDanRACUN_ID: TFloatField;
    sqlRacuniDanRACUN_ZAP: TFloatField;
    sqlRacuniDanSTATUS: TFloatField;
    sqlRacuniDanPRIJAVA_ID: TFloatField;
    sqlRacuniDanPOPUST_ID_1: TFloatField;
    sqlRacuniDanPROC_POPUST_1: TFloatField;
    sqlRacuniDanVR_PROC_POPUST_1: TFloatField;
    sqlRacuniDanZNESEK_POPUST_1: TFloatField;
    sqlRacuniDanPOPUST_ID_2: TFloatField;
    sqlRacuniDanPROC_POPUST_2: TFloatField;
    sqlRacuniDanVR_PROC_POPUST_2: TFloatField;
    sqlRacuniDanZNESEK_POPUST_2: TFloatField;
    sqlRacuniDanPOPUST_ID_3: TFloatField;
    sqlRacuniDanPROC_POPUST_3: TFloatField;
    sqlRacuniDanVR_PROC_POPUST_3: TFloatField;
    sqlRacuniDanZNESEK_POPUST_3: TFloatField;
    sqlRacuniDanPOPUST_ID_4: TFloatField;
    sqlRacuniDanPROC_POPUST_4: TFloatField;
    sqlRacuniDanVR_PROC_POPUST_4: TFloatField;
    sqlRacuniDanZNESEK_POPUST_4: TFloatField;
    sqlRacuniDanDATUM_RACUNA: TDateTimeField;
    sqlRacuniDanDOLG_RACUNA: TFloatField;
    sqlRacuniDanZNESEK_RACUNA: TFloatField;
    sqlRacuniGostaRACUN_ID: TFloatField;
    sqlRacuniGostaRACUN_ZAP: TFloatField;
    sqlRacuniGostaSTATUS: TFloatField;
    sqlRacuniGostaPRIJAVA_ID: TFloatField;
    sqlRacuniGostaPOPUST_ID_1: TFloatField;
    sqlRacuniGostaPROC_POPUST_1: TFloatField;
    sqlRacuniGostaVR_PROC_POPUST_1: TFloatField;
    sqlRacuniGostaZNESEK_POPUST_1: TFloatField;
    sqlRacuniGostaPOPUST_ID_2: TFloatField;
    sqlRacuniGostaPROC_POPUST_2: TFloatField;
    sqlRacuniGostaVR_PROC_POPUST_2: TFloatField;
    sqlRacuniGostaZNESEK_POPUST_2: TFloatField;
    sqlRacuniGostaPOPUST_ID_3: TFloatField;
    sqlRacuniGostaPROC_POPUST_3: TFloatField;
    sqlRacuniGostaVR_PROC_POPUST_3: TFloatField;
    sqlRacuniGostaZNESEK_POPUST_3: TFloatField;
    sqlRacuniGostaPOPUST_ID_4: TFloatField;
    sqlRacuniGostaPROC_POPUST_4: TFloatField;
    sqlRacuniGostaVR_PROC_POPUST_4: TFloatField;
    sqlRacuniGostaZNESEK_POPUST_4: TFloatField;
    sqlRacuniGostaDATUM_RACUNA: TDateTimeField;
    sqlRacuniGostaDOLG_RACUNA: TFloatField;
    sqlRacuniGostaZNESEK_RACUNA: TFloatField;
    tblTip_placil: TFDQuery;
    tblTip_placilTIP_PLACILO_ID: TFloatField;
    tblTip_placilTIP_PLACILO: TStringField;
    tblTip_placilKNJ_SIFRA: TStringField;
    tblTip_placilMETODA: TFloatField;
    tblTip_placilTIP_PARTNER: TFloatField;
    tblTip_placilZAVEZANEC: TFloatField;
    dsTip_placil: TDataSource;
    SqlPrijaveVRSTA_PROSTORA: TFloatField;
    SqlPrijaveDAT_ODH: TDateTimeField;
    sqlP_gib_pom: TFDQuery;
    sql_AnalPlacStorDRZAVA_ID: TFloatField;
    sql_AnalPlacStorTIP_GOST_ID: TFloatField;
    sql_AnalPlacStorTIP_PROGRAM_ID: TFloatField;
    sql_AnalPlacStorSKUPINA_ID: TFloatField;
    sql_AnalPlacStorPARTNER_ID: TFloatField;
    sql_AnalPlacStorRACUN_ZAP: TFloatField;
    sql_AnalPlacStorDNZ_DZ: TFloatField;
    sql_AnalPlacStorNOSILEC_ID: TFloatField;
    sqlNoc_tukajD: TFDQuery;
    sqlNocT_D_MS: TFDQuery;
    SqlIztrzekZAVEZANEC: TFloatField;
    SqlIztrzekTIP_PLACILO_ID: TFloatField;
    SqlIztrzekTIP_PLACILO: TStringField;
    SqlIztrzekZNESEK: TFloatField;
    SqlIztrzekOZNAKA: TStringField;
    SqlIztrzekTIP: TFloatField;
    SqlPrijaveTIP_PK_ID: TFloatField;
    sql_AnalPlacStorTIP_PK_ID: TFloatField;
    sqlStatTG_TPPRODKANAL: TStringField;
    sqlNoci_tukajOBRAT_ID: TFloatField;
    SqlRacuniDOKUMENT_ID: TStringField;
    sql_AnalPlacStorSTR_MESTO_ID: TFloatField;
    sqlAvansiZNESEK_V_SIT: TFloatField;
    sqlAvansiVALUTA_ID: TFloatField;
    sqlZdrPaket: TFDQuery;
    sqlZdrPaketVRSTA_STORITVE: TFloatField;
    sqlZdrPaketSTORITEV_ID: TFloatField;
    sqlZdrPaketKOLICINA: TFloatField;
    sqlZdrPaketCENA: TFloatField;
    sqlZdrPaketC_SESTAVIN: TFloatField;
    sqlZdrPaketC_ZA_VPIS: TFloatField;
    sql_AnalPlacStorVALUTA_PLAC: TFloatField;
    sql_AnalPlacStorTECAJ: TFloatField;
    sql_AnalPlacStorTARIFA_ID: TFloatField;
    sqlStatTG_TPPRIJAVE: TFloatField;
    sqlStat_tgKATEGORIJA_ID: TFloatField;
    sqlStat_tgNAZIV: TStringField;
    sqlNoci_tukajTG_TP: TFDQuery;
    sqlNoci_tukajTG_TPSTRMESTO: TStringField;
    sqlNoci_tukajTG_TPTIPGOSTA: TStringField;
    sqlNoci_tukajTG_TPTIPPROGRAMA: TStringField;
    sqlNoci_tukajTG_TPPRODKANAL: TStringField;
    sqlNoci_tukajTG_TPDRZAVA: TStringField;
    dsNoci_tukaj_TG_TP: TwwDataSource;
    sqlNoci_tukajTG_TPNOC_D: TFloatField;
    sqlNoci_tukajTG_TPNOC_T: TFloatField;
    sqlNoci_tukajTG_TPNoc_prij: TIntegerField;
    sqlNoci_tukajTG_TPNOC_R: TFloatField;
    sqlNoci_tukajTG_TPNoc_skup: TIntegerField;
    sqlNoci_tukajTG_TPOBRAT_ID: TFloatField;
    sqlAnalitRacuniRECEPTOR: TStringField;
    sqlRacuni_mirZNESEK_RACUNA: TFloatField;
    sqlRacuni_mirPLACANO: TFloatField;
    sqlRacuni_mirDOLG_RACUNA: TFloatField;
    SaveExcel: TSaveDialog;
    sql_AnalPlacStorBON_ID: TStringField;
    sqlInsertAS: TFDQuery;
    sqlInsertAS_MS: TFDQuery;
    sqlRacuniGostaOBRAT_ID: TFloatField;
    sqlPrometTG_TP: TFDQuery;
    sqlPrometTG_TPSTRMESTO: TStringField;
    sqlPrometTG_TPKATEGORIJA: TStringField;
    sqlPrometTG_TPTIPGOSTA: TStringField;
    sqlPrometTG_TPTIPPROGRAMA: TStringField;
    sqlPrometTG_TPPRODKANAL: TStringField;
    sqlPrometTG_TPDRZAVA: TStringField;
    sqlPrometTG_TPRACUNI: TFloatField;
    sqlPrometTG_TPNOCITVE: TFloatField;
    sqlPrometTG_TPPROMET_H: TFloatField;
    sqlPrometTG_TPPROMET_D: TFloatField;
    sqlPrometTG_TPPROMET_Z: TFloatField;
    sqlPrometTG_TPPROMET_T: TFloatField;
    sqlPrometTG_TPPROMET: TFloatField;
    sqlPrometTG_TPPOPUST: TFloatField;
    sqlPrometTG_TPZnesekRac: TFloatField;
    sqlPrometTG_TPProcPop: TFloatField;
    sqlPrometTG_TPPovpProm: TFloatField;
    sqlPrometTG_TPPOPUST_R: TFloatField;
    dsPrometTG_TP: TwwDataSource;
    procedure dmObracunCreate(Sender: TObject);
    procedure SqlRacuniCalcFields(DataSet: TDataSet);
    procedure sqlAnalitRacuniCalcFields(DataSet: TDataSet);
    procedure sqlRacuniVMirCalcFields(DataSet: TDataSet);
    procedure sqlStat_tgCalcFields(DataSet: TDataSet);
    procedure sqlNoci_tukajCalcFields(DataSet: TDataSet);
    procedure tblPlacaneStorCalcFields(DataSet: TDataSet);
    procedure sqlAvansiCalcFields(DataSet: TDataSet);
    procedure sqlNoci_tukajTG_TPCalcFields(DataSet: TDataSet);
    procedure sqlPrometTG_TPCalcFields(DataSet: TDataSet);    
  private
    { Private declarations }
    FTekociObrat : Integer;
  public
    { Public declarations }
    OceObrat : Integer;
    TekocaOseba : LongInt;
    ImeTekoceOsebe : String;
    Status_id_OTROK : string;
    SeznamObratov : TStringList;
    DatumOd,DatumDo,DatumGlavaOd,DatumGlavaDo,DatumObracuna : TDateTime;
    KategorijaOd,KategorijaDo : LongInt;
    ObracunskihDni : Double;
    SaldoDneva : Double;
    Sum_Noci : LongInt;

    property TekociObrat:Integer read FTekociObrat write FTekociObrat;
    procedure KreirajSeznamObratov;
    function PozicijaObrata(Obrat:Integer):Integer;
    function SifraObrataIzPozicije(Pozicija:Integer):Integer;
    procedure PripraviAnalitikoPlacaneStoritve(ID : byte);
    procedure PripraviAnalizoOdprtegaSalda(Obrat : Integer; Datum : TDateTime);
    procedure ObdelajPrenosEuro;
    procedure Obdelaj_PripraviAnalitikoPlacaneStoritve;
    function PodajImeExcel(IniDir,IniFileName : string; var ImeDat : string) : boolean;
  end;

var
  dmObracun: TdmObracun;

  function NazivObrata(Sifra : LongInt) : string;
  function NazivKategorije(Sifra : LongInt) : string;
  procedure OznakaInNazivDrzave(DrzavaId : LongInt;
                                var Oznaka,Naziv : string);
  function NazivPopusta(Sifra : LongInt) : string;
  function NazivParterja(Sifra : LongInt) : string;
  function StevilkaSobeGosta(Prijava : LongInt) : LongInt;
  function KategorajaProstoraGosta(Prijava : LongInt) : LongInt;
  function NazivGosta(Sifra : Double) : string;
  function NazivGosta_prijava(Prijava : LongInt) : string;
  function Gost_ID_prijava(Prijava : LongInt) : Double;
  function NazivGostaPrihodOdhod_prijava(Prijava : LongInt;
                                         var Ime : string; var Rojen,Prihod,Odhod : TDateTime) : boolean;
  function PrijavaGostaObstaja(Prijava : LongInt;
                               var Gost_id : Double;
                               var Zaseda,Obrok_P,Obrok_O : string;
                               var Prihod,Odhod : TDateTime) : boolean;
  function DrzavaGosta(Gost : Double; var Status : string) : LongInt;
  function SpolGosta(Gost : Double) : string;
  function GostJeDomaci_Tuj(Prijava : LongInt) : LongInt;
  function ObstajaGost_JeDomaci_Tuj(Prijava : LongInt; var D_T : LongInt) : boolean;
  function Tolarska_Cena(Cena_SIT,Cena_VLT : Double; Valuta : LongInt; Datum : TDateTime) : Double;


implementation

uses
  IniFiles, AppGlob, DataStor_Cenik, DataSQL, DataTecaji, UnitKonvertSQL, 
  Global_params, UnitListeREC;

{$R *.DFM}

procedure TdmObracun.KreirajSeznamObratov;
var
  TipSTRM : Integer;
  KontrolaOce_prm : boolean;
begin
  TekociObrat := 1;
  OceObrat := 1;
  TipSTRM := 14;
  KontrolaOce_prm := true;

  if IniFileName<>'' then
    with TIniFile.Create(IniFileName) do
      begin
        TekociObrat := ReadInteger('PARAMETRI','TekociObrat',1);
        OceObrat    := ReadInteger('PARAMETRI','OceObrat',1);
        TipSTRM     := ReadInteger('PARAMETRI','TipSTRM',14);
        KontrolaOce_prm := ReadString('PARAMETRI','KontrolaOce','1') = '1';
        Free;
      end;

  SeznamObratov := TStringList.Create;
  SeznamObratov.Clear;
  if KontrolaOce_prm then
    dmSQL.Query('select STR_MESTO_ID,NAZIV from STR_MESTO ' +
                 'where TIP_STR_MESTO='+IntToStr(TipSTRM) +
                  ' and OCE_STR_MESTO_ID='+IntToStr(OceObrat) +
                  ' order by STR_MESTO_ID', 'dbRecepc')
  else
    dmSQL.Query('select STR_MESTO_ID,NAZIV from STR_MESTO ' +
                 'where TIP_STR_MESTO='+IntToStr(TipSTRM) +
                 ' order by STR_MESTO_ID', 'dbRecepc');

  while not dmSQL.SQL.EOF do
    begin
      SeznamObratov.AddObject(dmSQL.SQL.FieldByName('NAZIV').AsString,
                              Pointer(dmSQL.SQL.FieldByName('STR_MESTO_ID').AsInteger));
      dmSQL.SQL.Next;
    end;
end;

function TdmObracun.PozicijaObrata(Obrat:Integer):Integer;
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

function TdmObracun.SifraObrataIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=SeznamObratov.Count) then
    Pozicija := 0;
  if SeznamObratov.Count=0 then
    Result := 0
  else
    Result := Integer(SeznamObratov.Objects[Pozicija]);
end;

procedure TdmObracun.dmObracunCreate(Sender: TObject);
begin
  tblPrijave_gib.Open;
  {tblRezerv_glava.Open;}
  {tblRezerv_doloc.Open;}

  KreirajSeznamObratov;


{  try
    Query1.SQL.Text := 'ALTER TABLE PLACANE_STOR ADD POPUST FLOAT';
    Query1.ExecSQL;
    Query1.SQL.Text := 'ALTER TABLE PLACANE_STOR ADD DAVEK FLOAT';
    Query1.ExecSQL;
  except
  end;  }

end;

{-------------------------------------------------------------------------}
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

function NazivKategorije(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select NAZIV from KATEGORIJA where KATEGORIJA_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

procedure OznakaInNazivDrzave(DrzavaId : LongInt;
                              var Oznaka,Naziv : string);
begin
  Oznaka := '';
  Naziv := '';
  try
    dmSQL.Query('select OZNAKA,NAZIV from DRZAVA where DRZAVA_ID='+IntToStr(DrzavaId), 'dbRecepc');
    if not dmSQL.Prazno then begin
      Oznaka := dmSQL.SQL.FieldByName('OZNAKA').AsString;
      Naziv := dmSQL.SQL.FieldByName('NAZIV').AsString;
    end;
  except
  end;
end;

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

function KategorajaProstoraGosta(Prijava : LongInt) : LongInt;
var
  Soba,Kategor : LongInt;

    function ObdelajObracunSobe(Soba : LongInt) : boolean;
    begin
      Result := false;

      try
        dmSQL.Query('select OBRACUN_SOBE from PROSTOR '+
                    'where VRSTA_PROSTORA=0'+
                     ' and OBRAT_ID='+IntToStr(dmObracun.TekociObrat) +
                     ' and PROSTOR_ID='+IntToStr(Soba), 'dbRecepc');
        if not dmSQL.Prazno then
          Result := dmSQL.SQL.FieldByName('OBRACUN_SOBE').AsString <> '';             { soba je oznaèena za obraèun }

        if Result then begin
          Result := false;
          dmSQL.Query('select * from ZAKUP '+
                      'where OBRAT_ID='+IntToStr(dmObracun.TekociObrat) +
                       ' and PROSTOR_ID='+IntToStr(Soba)+
                       ' and DATUM_OD <= '+FormatSQLDate(dmObracun.DatumObracuna)+
                       ' and DATUM_DO > '+FormatSQLDate(dmObracun.DatumObracuna), 'dbRecepc');
          if dmSQL.Prazno OR (dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger <> Soba) then
            Result := true                                                            { soba ni v zakupu - obraèun }
          else
            Result := false;                                                          { soba je v zakupu - ni obraèuna }
        end;
      except
      end;
    end;

begin
  Result := 1;
  try
    dmSQL.Query('select PREMESTITEV.PROSTOR_ID,TIP_PROSTOR.KATEGORIJA_ID as KATEGORIJA '+
                'from TIP_PROSTOR,PREMESTITEV '+
                'where TIP_PROSTOR.VRSTA_PROSTORA = PREMESTITEV.VRSTA_PROSTORA '+
                 ' and TIP_PROSTOR.TIP_PROSTOR_ID = PREMESTITEV.TIP_PROSTOR_ID '+
                 ' and PREMESTITEV.STATUS='+#39+'A'+#39+
                 ' and PREMESTITEV.VRSTA_STORITVE=3 '+
                 ' and PREMESTITEV.PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
    if not dmSQL.Prazno then begin

      Kategor := dmSQL.SQL.FieldByName('KATEGORIJA').AsInteger;
      Soba    := dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger;

      if ObdelajObracunSobe(Soba) then
        Result := Soba
      else
        Result := Kategor;
    end;
  except
  end;
end;

function NazivGosta(Sifra : Double) : string;
begin
  Result := '';
  try
    dmSQL.Query('select NAZIV from GOST where GOST_ID='+FloatToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

function NazivGosta_prijava(Prijava : LongInt) : string;
begin
  Result := '';
  with dmObracun do
    try
      dmSQL.Query('select GOST.NAZIV from PRIJAVA,GOST where PRIJAVA.GOST_ID=GOST.GOST_ID and PRIJAVA.OBRAT_ID='+
                   IntToStr(TekociObrat)+' and PRIJAVA.PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
      if not dmSQL.Prazno then
        Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
    except
    end;
end;

function Gost_ID_prijava(Prijava : LongInt) : Double;
begin
  Result := 0;
  with dmObracun do
    try
      dmSQL.Query('select PRIJAVA.GOST_ID from PRIJAVA where PRIJAVA.OBRAT_ID='+
                   IntToStr(TekociObrat)+' and PRIJAVA.PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
      if not dmSQL.Prazno then
        Result := dmSQL.SQL.FieldByName('GOST_ID').AsFloat;
    except
    end;
end;

function NazivGostaPrihodOdhod_prijava(Prijava : LongInt;
                                       var Ime : string; var Rojen,Prihod,Odhod : TDateTime) : boolean;
begin
  Result := false;
  Ime := '';
  Prihod := 0;
  Odhod := 0;

  with dmObracun do
    try
      dmSQL.Query('select GOST.NAZIV,GOST.DAT_ROJSTVA,PRIJAVA.DAT_PRI,PRIJAVA.DAT_ODH from PRIJAVA,GOST '+
                  'where PRIJAVA.GOST_ID=GOST.GOST_ID and PRIJAVA.OBRAT_ID='+
                   IntToStr(TekociObrat)+' and PRIJAVA.PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
      if not dmSQL.Prazno then begin
        Result := true;
        Ime := dmSQL.SQL.FieldByName('NAZIV').AsString;
        Rojen := dmSQL.SQL.FieldByName('DAT_ROJSTVA').AsDateTime;
        Prihod := dmSQL.SQL.FieldByName('DAT_PRI').AsDateTime;
        Odhod := dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime;
      end;
    except
    end;
end;

function PrijavaGostaObstaja(Prijava : LongInt;
                             var Gost_id : Double;
                             var Zaseda,Obrok_P,Obrok_O : string;
                             var Prihod,Odhod : TDateTime) : boolean;
begin
  Result := false;
  Gost_id := 0;
  Zaseda := 'N';
  Obrok_P := 'N';
  Obrok_O := 'N';
  Prihod := 0;
  Odhod := 0;

  with dmObracun do
    try
      dmSQL.Query('select GOST_ID,ALI_ZASEDA_LEZ,TIP_OBROK_P,TIP_OBROK_O,DAT_PRI,DAT_ODH from PRIJAVA '+
                  'where PRIJAVA.OBRAT_ID='+IntToStr(TekociObrat)+
                   ' and PRIJAVA.PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
      if not dmSQL.Prazno then begin
        Result := true;
        Gost_id := dmSQL.SQL.FieldByName('GOST_ID').AsFloat;
        Zaseda  := dmSQL.SQL.FieldByName('ALI_ZASEDA_LEZ').AsString;
        Obrok_P := dmSQL.SQL.FieldByName('TIP_OBROK_P').AsString;
        Obrok_O := dmSQL.SQL.FieldByName('TIP_OBROK_O').AsString;
        Prihod := dmSQL.SQL.FieldByName('DAT_PRI').AsDateTime;
        Odhod := dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime;
      end;

      dmSQL.SQL.Close;
    except
    end;
end;

function DrzavaGosta(Gost : Double; var Status : string) : LongInt;
begin
  Result := 0;
  Status := '';
  try
    dmSQL.Query('select DRZAVA_ID,STALNOST from GOST where GOST_ID='+FloatToStr(Gost), 'dbRecepc');
    if not dmSQL.Prazno then begin
      Result := dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger;
      Status := dmSQL.SQL.FieldByName('STALNOST').AsString;
    end;
  except
  end;
end;

function SpolGosta(Gost : Double) : string;
begin
  Result := 'M';

  try
    dmSQL.Query('select SPOL from GOST where GOST_ID='+FloatToStr(Gost), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('SPOL').AsString;
  except
  end;
end;

function GostJeDomaci_Tuj(Prijava : LongInt) : LongInt;
begin
  Result := 0;
  with dmObracun do
    try
      dmSQL.Query('select GOST.TIP_GOST,GOST.DRZAVA_ID from PRIJAVA,GOST where PRIJAVA.GOST_ID=GOST.GOST_ID and PRIJAVA.OBRAT_ID='+
                   IntToStr(TekociObrat)+' and PRIJAVA.PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
      if not dmSQL.Prazno then
        if (dmSQL.SQL.FieldByName('TIP_GOST').AsString = 'D') OR
           (dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger = 1) OR
           (dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger = 705) then
          Result := 0
        else
          Result := 1;
    except
    end;
end;

function ObstajaGost_JeDomaci_Tuj(Prijava : LongInt; var D_T : LongInt) : boolean;
begin
  Result := false;
  D_T := 0;
  with dmObracun do
    try
      dmSQL.Query('select GOST.TIP_GOST,GOST.DRZAVA_ID from PRIJAVA,GOST '+
                  'where PRIJAVA.GOST_ID=GOST.GOST_ID '+
                   {' and PRIJAVA.OBRAT_ID='+IntToStr(TekociObrat)+}
                   ' and PRIJAVA.PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('TIP_GOST').AsString <> '') then begin
        if (dmSQL.SQL.FieldByName('TIP_GOST').AsString = 'D') OR
           (dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger = 1) OR
           (dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger = 705) then
          D_T := 0
        else
          D_T := 1;
        Result := true;
      end;

    except
    end;
end;

function NazivPopusta(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select NAZIV from POPUST where POPUST_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

function NazivPlacila(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select TIP_PLACILO from PLACILO where TIP_PLACILO_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('TIP_PLACILO').AsString;
  except
  end;
end;

function Tolarska_Cena(Cena_SIT,Cena_VLT : Double; Valuta : LongInt; Datum : TDateTime) : Double;
begin
  Result := Cena_SIT;

  if (Cena_SIT = 0) AND (Cena_VLT <> 0) then begin
    try
      if EuroAktiven_prm then   { euro - teèajnica }
        Result := Cena_VLT / dmTecaji.VrniTec(Datum,1, Valuta)
      else
        Result := Cena_VLT * dmTecaji.VrniTec(Datum,1, Valuta);
    except
    end;
  end;
end;

{-------------------------------------------------------------------------}
procedure TdmObracun.SqlRacuniCalcFields(DataSet: TDataSet);
begin
  case SqlRacuniRACUN_ZAP.AsInteger of
    0 :  SqlRacuni['Opis_zapored'] := 'konèni'
    else SqlRacuni['Opis_zapored'] := IntToStr(SqlRacuni['RACUN_ZAP']) + '. vmesni';
  end;

  case SqlRacuniSTATUS.AsInteger of
    0 : SqlRacuni['Opis_status'] := 'odprt';
    1 : SqlRacuni['Opis_status'] := 'izpisan';
    2 : SqlRacuni['Opis_status'] := 'zakljuèen';
    3 : SqlRacuni['Opis_status'] := 'storno';
    4 : SqlRacuni['Opis_status'] := 'MIROVANJE';
  end;

  if SqlRacuniGOST_ID.AsFloat <> 0 then
    SqlRacuni['ImeGosta'] := SqlRacuniNAZIV.AsString
  else
    SqlRacuni['ImeGosta'] := SqlRacuniNAZIV_GOST.AsString;

  if SqlRacuni['PRIJAVA_ID'] <> NULL then
    SqlRacuni['StevilkaSobe'] := StevilkaSobeGosta(SqlRacuni['PRIJAVA_ID']);
end;

procedure TdmObracun.sqlAnalitRacuniCalcFields(DataSet: TDataSet);
begin
  case sqlAnalitRacuniRACUN_ZAP.AsInteger of
    0 :  sqlAnalitRacuni['Opis_zapored'] := 'konèni'
    else sqlAnalitRacuni['Opis_zapored'] := IntToStr(sqlAnalitRacuni['RACUN_ZAP']) + '. vmesni';
  end;

  case sqlAnalitRacuniSTATUS.AsInteger of
    0 : sqlAnalitRacuni['Opis_status'] := 'odprt';
    1 : sqlAnalitRacuni['Opis_status'] := 'izpisan';
    2 : sqlAnalitRacuni['Opis_status'] := 'zakljuèen';
    3 : sqlAnalitRacuni['Opis_status'] := 'storno';
    4 : sqlAnalitRacuni['Opis_status'] := 'MIROVANJE';
  end;

  case sqlAnalitRacuniHOTEL_PROST.AsInteger of
    0 : sqlAnalitRacuni['Opis_vrsta'] := 'hotelski';
    1 : sqlAnalitRacuni['Opis_vrsta'] := 'prosti';
    2 : sqlAnalitRacuni['Opis_vrsta'] := 'zunanji';
  end;

  if sqlAnalitRacuniGOST_ID.AsFloat <> 0 then
    sqlAnalitRacuni['ImeGosta'] := sqlAnalitRacuniNAZIV.AsString
  else
    sqlAnalitRacuni['ImeGosta'] := sqlAnalitRacuniNAZIV_GOST.AsString;


  if sqlAnalitRacuni['PRIJAVA_ID'] <> NULL then
    sqlAnalitRacuni['StevilkaSobe'] := StevilkaSobeGosta(sqlAnalitRacuni['PRIJAVA_ID']);
end;

procedure TdmObracun.sqlRacuniVMirCalcFields(DataSet: TDataSet);
begin
  sqlRacuniVMirBruto_znesek.AsFloat := sqlRacuniVMirZNESEK_RACUNA.AsFloat +
                                       sqlRacuniVMirPOPUST_RACUNA.AsFloat;

  case sqlRacuniVMirHOTEL_PROST.AsInteger of
    0 : sqlRacuniVMir['Opis_vrsta'] := 'hotelski';
    1 : sqlRacuniVMir['Opis_vrsta'] := 'prosti';
    2 : sqlRacuniVMir['Opis_vrsta'] := 'zunanji';
  end;

end;

procedure TdmObracun.sqlStat_tgCalcFields(DataSet: TDataSet);
begin
  sqlStat_tg['Prijave_T'] := sqlStat_tgPRIJAVE.AsInteger - sqlStat_tgPRIJAVE_D.AsInteger;
  sqlStat_tg['Nocitve_T'] := sqlStat_tgNOCITVE.AsInteger - sqlStat_tgNOCITVE_D.AsInteger;

  if sqlStat_tgPRIJAVE.AsInteger <> 0 then
    sqlStat_tg['PovpDni'] := sqlStat_tgNOCITVE.AsInteger / sqlStat_tgPRIJAVE.AsInteger
  else
    sqlStat_tg['PovpDni'] := 0;

  if sqlStat_tgPRIJAVE_D.AsInteger <> 0 then
    sqlStat_tg['PovpDni_D'] := sqlStat_tgNOCITVE_D.AsInteger / sqlStat_tgPRIJAVE_D.AsInteger
  else
    sqlStat_tg['PovpDni_D'] := 0;

  if sqlStat_tgPRIJAVE_T.AsInteger <> 0 then
    sqlStat_tg['PovpDni_T'] := sqlStat_tgNOCITVE_T.AsInteger / sqlStat_tgPRIJAVE_T.AsInteger
  else
    sqlStat_tg['PovpDni_T'] := 0;

  if Sum_Noci <> 0 then
    sqlStat_tg['Procent'] := sqlStat_tgNOCITVE.AsInteger * 100 / Sum_Noci;
end;

procedure TdmObracun.sqlNoci_tukajCalcFields(DataSet: TDataSet);
begin
  sqlNoci_tukaj['Noc_prij'] := sqlNoci_tukajNOC_D.AsInteger +
                               sqlNoci_tukajNOC_T.AsInteger;
  sqlNoci_tukaj['Noc_skup'] := sqlNoci_tukajNOC_D.AsInteger +
                               sqlNoci_tukajNOC_T.AsInteger +
                               sqlNoci_tukajNOC_R.AsInteger;
end;

procedure TdmObracun.tblPlacaneStorCalcFields(DataSet: TDataSet);
begin
end;

{---------------------------------------}

procedure TdmObracun.PripraviAnalitikoPlacaneStoritve(ID : byte);
var
  OdObr,DoObr,Pogodba_id : Integer;
  Bon_ID : string;
  DatumZapisa : TDateTime;
  {Kategorija,Got_Negot : Integer;}


  {---------- sintetika storitev --------------------------}
  procedure VpisiStoritevV_Datoteko(Obrat:LongInt; Datum:TDateTime; Soba,Kategor,G_NG,Vrsta,Sifra, Drz,Tip_g,Tip_p,Tip_pk,Skup,Part,Pog_id, DNZ_DZ,R_id,R_zap,Nos_id,SM_id,ValutaPlac,TarifaId : LongInt;
                                    Cena,Koliko,Znesek,Popust,Davek, Tecaj :Double; BonID : string);
  var
    k_str,c_str,z_str,p_str,davek_str,tecaj_str : string;
    c_vlt_str,z_vlt_str,p_vlt_str, B_Id : string;
    kol_old,znes_old,pop_old,znes_vlt_old,pop_vlt_old : double;
    Cena_vlt,Znesek_vlt,Popust_vlt : Double;
    Soba_kategor, Tarifa : integer;
    Rac_id,Rac_zap : integer;
    Procent : Double;

    function NovaPozicija : Integer;
    begin
      Result := 1;
      dmSQL.Query('select Max(POZICIJA) as POZICIJA from PLACANE_STOR'+
                  ' where OBRAT_ID='+IntToStr(Obrat)+
                    ' and DATUM='+FormatSQLDate(Datum), 'dbRecepc');

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then
        Result := dmSQL.SQL.FieldByName('POZICIJA').AsInteger + 1;
    end;

    function ZapisObstaja : boolean;
    begin
      kol_old := 0;
      znes_old:= 0;
      pop_old := 0;
      znes_vlt_old:= 0;
      pop_vlt_old := 0;

      Result := false;

      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select POZICIJA,KOLICINA,ZNESEK,POPUST,ZNESEK_VLT,POPUST_VLT from PLACANE_STOR'+
                  ' where OBRAT_ID='+IntToStr(Obrat)+
                    ' and DATUM='+FormatSQLDate(Datum)+
                    ' and KATEGORIJA ='+IntToStr(Soba_kategor)+
                    ' and GOT_NEGOT='+IntToStr(G_NG)+
                    ' and DRZAVA_ID ='+IntToStr(Drz)+
                    ' and TIP_GOST_ID ='+IntToStr(Tip_g)+
                    ' and TIP_PROGRAM_ID ='+IntToStr(Tip_p)+
                    ' and TIP_PK_ID ='+IntToStr(Tip_pk)+
                    ' and SKUPINA_ID ='+IntToStr(Skup)+
                    ' and PARTNER_ID ='+IntToStr(Part)+
                    ' and POGODBA_ID ='+IntToStr(Pog_id)+
                    ' and RACUN_ID ='+IntToStr(Rac_id)+
                    ' and RACUN_ZAP ='+IntToStr(Rac_zap)+
                    ' and NOSILEC_ID ='+IntToStr(Nos_id)+
                    ' and STR_MESTO_ID ='+IntToStr(SM_id)+
                    ' and VRSTA_STORITVE='+IntToStr(Vrsta)+
                    ' and STORITEV_ID='+IntToStr(Sifra)+
                    ' and VALUTA_ID='+IntToStr(ValutaPlac)+
                    ' and TECAJ='+tecaj_str+
                    ' and TARIFA_ID='+IntToStr(TarifaId)+
                    ' and DAVEK='+davek_str+
                    ' and nvl(BON_ID,'' '')='+#39+B_Id+#39), 'dbRecepc');

      Result := (not dmSQL.Prazno) AND
                (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0);

      if Result then begin
        kol_old := dmSQL.SQL.FieldByName('KOLICINA').AsFloat;
        znes_old:= dmSQL.SQL.FieldByName('ZNESEK').AsFloat;
        pop_old := dmSQL.SQL.FieldByName('POPUST').AsFloat;
        znes_vlt_old:= dmSQL.SQL.FieldByName('ZNESEK_VLT').AsFloat;
        pop_vlt_old := dmSQL.SQL.FieldByName('POPUST_VLT').AsFloat;
      end;
    end;

    procedure PopraviVrednosti;
    var
      kol,cen,znes,pop, cen_vlt,znes_vlt,pop_vlt : Double;
    begin
      kol  := kol_old  + Koliko;
      znes := znes_old + Znesek;
      pop := pop_old + Popust;

      znes_vlt := znes_vlt_old + Znesek_vlt;
      pop_vlt := pop_vlt_old + Popust_vlt;

      if kol <> 0 then begin
        cen := znes / kol;
        cen_vlt := znes_vlt / kol;
      end
      else begin
        cen := 0;
        cen_vlt := 0;
      end;

      str(cen:16:5,c_str);
      str(kol:13:2,k_str);
      str(znes:16:5,z_str);
      str(pop:16:5,p_str);
      str(cen_vlt:16:5,c_vlt_str);
      str(znes_vlt:16:5,z_vlt_str);
      str(pop_vlt:16:5,p_vlt_str);

      {str(cen:13:2,c_str);
      str(kol:13:2,k_str);
      str(znes:13:2,z_str);
      str(pop:13:2,p_str);
      str(cen_vlt:16:5,c_vlt_str);
      str(znes_vlt:13:2,z_vlt_str);
      str(pop_vlt:13:2,p_vlt_str);}

      dmSQL.Exec(KonvertSQL.Prevedi_SQL(
                 'update PLACANE_STOR set KOLICINA = '+k_str+
                                        ', ZNESEK = '+z_str+
                                        ', CENA = '+c_str+
                                        ', POPUST = '+p_str+
                                        ', ZNESEK_VLT = '+z_vlt_str+
                                        ', CENA_VLT = '+c_vlt_str+
                                        ', POPUST_VLT = '+p_vlt_str+
                  ' where OBRAT_ID='+IntToStr(Obrat)+
                    ' and DATUM='+FormatSQLDate(Datum)+
                    ' and KATEGORIJA ='+IntToStr(Soba_kategor)+
                    ' and GOT_NEGOT='+IntToStr(G_NG)+
                    ' and DRZAVA_ID ='+IntToStr(Drz)+
                    ' and TIP_GOST_ID ='+IntToStr(Tip_g)+
                    ' and TIP_PROGRAM_ID ='+IntToStr(Tip_p)+
                    ' and TIP_PK_ID ='+IntToStr(Tip_pk)+
                    ' and SKUPINA_ID ='+IntToStr(Skup)+
                    ' and PARTNER_ID ='+IntToStr(Part)+
                    ' and POGODBA_ID ='+IntToStr(Pog_id)+
                    ' and RACUN_ID ='+IntToStr(Rac_id)+
                    ' and RACUN_ZAP ='+IntToStr(Rac_zap)+
                    ' and NOSILEC_ID ='+IntToStr(Nos_id)+
                    ' and STR_MESTO_ID ='+IntToStr(SM_id)+
                    ' and VRSTA_STORITVE='+IntToStr(Vrsta)+
                    ' and STORITEV_ID='+IntToStr(Sifra)+
                    ' and VALUTA_ID='+IntToStr(ValutaPlac)+
                    ' and TECAJ='+tecaj_str+
                    ' and TARIFA_ID='+IntToStr(TarifaId)+
                    ' and DAVEK='+davek_str+
                    ' and nvl(BON_ID,'' '')='+#39+B_Id+#39), 'dbRecepc');
    end;

    procedure VstaviNoviZapis;
    var
      Pozic : Integer;
      Tarifa : integer;
      Procent : Double;
      proc : string;
    begin
      {str(Koliko:13:2,k_str);
      str(Cena:13:2,c_str);
      str(Znesek:13:2,z_str);
      str(Popust:13:2,p_str);

      str(Cena_vlt:16:5,c_vlt_str);
      str(Znesek_vlt:13:2,z_vlt_str);
      str(Popust_vlt:13:2,p_vlt_str);}

      str(Koliko:13:2,k_str);
      str(Cena:16:5,c_str);
      str(Znesek:16:5,z_str);
      str(Popust:16:5,p_str);

      str(Cena_vlt:16:5,c_vlt_str);
      str(Znesek_vlt:16:5,z_vlt_str);
      str(Popust_vlt:16:5,p_vlt_str);

      Pozic := NovaPozicija;

      dmSQL.Exec('insert into PLACANE_STOR '+
                 '(OBRAT_ID,DATUM,POZICIJA,KATEGORIJA,GOT_NEGOT,DRZAVA_ID,TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID,SKUPINA_ID,PARTNER_ID,POGODBA_ID,RACUN_ID,RACUN_ZAP,NOSILEC_ID,STR_MESTO_ID,VRSTA_STORITVE,STORITEV_ID,'+
                  'KOLICINA,CENA,ZNESEK,POPUST,TARIFA_ID,DAVEK,VALUTA_ID,CENA_VLT,ZNESEK_VLT,POPUST_VLT,TECAJ,BON_ID) '+
                 'values ('+IntToStr(Obrat)+','+
                            FormatSQLDate(Datum)+','+
                            IntToStr(Pozic)+','+
                            IntToStr(Soba_kategor)+','+
                            IntToStr(G_NG)+','+
                            IntToStr(Drz)+','+
                            IntToStr(Tip_g)+','+
                            IntToStr(Tip_p)+','+
                            IntToStr(Tip_pk)+','+
                            IntToStr(Skup)+','+
                            IntToStr(Part)+','+
                            IntToStr(Pog_id)+','+
                            IntToStr(Rac_id)+','+
                            IntToStr(Rac_zap)+','+
                            IntToStr(Nos_id)+','+
                            IntToStr(SM_id)+','+
                            IntToStr(Vrsta)+','+
                            IntToStr(Sifra)+','+
                            k_str+','+
                            c_str+','+
                            z_str+','+
                            p_str+','+
                            IntToStr(TarifaId)+','+
                            davek_str+','+
                            IntToStr(ValutaPlac)+','+
                            c_vlt_str+','+
                            z_vlt_str+','+
                            p_vlt_str+','+
                            tecaj_str+','+
                            #39+BonId+#39+')', 'dbRecepc');
    end;

    function ObdelajObracunSobe(Soba : LongInt) : boolean;
    begin
      Result := false;

      try
        dmSQL.Query('select OBRACUN_SOBE from PROSTOR '+
                    'where VRSTA_PROSTORA=0'+
                     ' and OBRAT_ID='+IntToStr(Obrat) +
                     ' and PROSTOR_ID='+IntToStr(Soba), 'dbRecepc');
        if not dmSQL.Prazno then
          Result := dmSQL.SQL.FieldByName('OBRACUN_SOBE').AsString <> '';             { soba je oznaèena za obraèun }

        if Result then begin
          Result := false;
          dmSQL.Query('select * from ZAKUP '+
                      'where OBRAT_ID='+IntToStr(Obrat) +
                       ' and PROSTOR_ID='+IntToStr(Soba)+
                       ' and DATUM_OD < '+FormatSQLDate(Datum)+
                       ' and DATUM_DO >= '+FormatSQLDate(Datum), 'dbRecepc');
          if dmSQL.Prazno OR (dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger <> Soba) then
            Result := true                                                            { soba ni v zakupu - obraèun }
          else
            Result := false;                                                          { soba je v zakupu - ni obraèuna }
        end;

      except
      end;
    end;

  begin
    if Prevedi_prm then begin
      PodajTarifoInProcentStoritve(Vrsta,Sifra, Tarifa, Procent);
      str(Procent:13:2,davek_str);
    end
    else
      str(Davek:13:2,davek_str);

    str(Tecaj:16:5,tecaj_str);


    if ObdelajObracunSobe(Soba) then
      Soba_kategor := Soba
    else
      Soba_kategor := Kategor;

    if Tip_g = 0 then
      Tip_g := TG_ProstiRac_prm;

    if (Tip_p = 0) AND TipPrograma_prm then
      Tip_p := TP_ProstiRac_prm;

    if DNZ_DZ = 1 then begin
      Rac_id  := R_id;
      Rac_zap := R_zap;
    end
    else begin
      Rac_id  := 0;
      Rac_zap := 0;
    end;

    if ValutaPlac <> 0 then begin
      if EuroAktiven_prm then begin  { euro - teèajnica }
        Cena_vlt := Cena * Tecaj;
        Znesek_vlt := Znesek * Tecaj;
        Popust_vlt := Popust * Tecaj;
      end
      else begin
        Cena_vlt := Cena / Tecaj;
        Znesek_vlt := Znesek / Tecaj;
        Popust_vlt := Popust / Tecaj;
      end;
    end
    else begin
      Cena_vlt := 0;
      Znesek_vlt := 0;
      Popust_vlt := 0;
    end;

    B_Id := BonId;
    if B_Id='' then
      B_Id := ' ';

    if ZapisObstaja then
      PopraviVrednosti
    else
      VstaviNoviZapis;
  end;


  function RazstaviZdrPaket(SM_paket, AI,Vrsta,Stor,Valuta : integer;
                            C_SIT, C_VLT, KOL, ZNES, POP : double) : boolean;
  var
    Cenik_ai,ValutaStor, C_ai, SM_id, SM : integer;
    VredPaketa, Cena,Kolicina,Znesek,Popust : Double;
    OK : boolean;
  begin
    Result := false;
    Cenik_ai := 0;

    if (SM_paket <> 0) AND (SM_paket <> sql_AnalPlacStorOBRAT_ID.AsInteger) then begin
      C_ai := AI_StoritveNaDan(IND_CENIK,SM_paket, Vrsta, Stor, DatumZapisa);
      if C_ai <> 0 then
        Cenik_ai := C_ai;
    end
    else begin
      C_ai := AI_StoritveNaDan(Pogodba_id, sql_AnalPlacStorOBRAT_ID.AsInteger,
                               Vrsta, Stor, DatumZapisa);
      if C_ai <> 0 then
        Cenik_ai := C_ai;
    end;

    if (Cenik_ai=0) AND (AI > 100) then
      Cenik_ai := AI;

    ValutaStor := Valuta;

    if ValutaStor <> VodilnaValuta_prm then
      VredPaketa := C_VLT {* KOL}
    else
      VredPaketa := C_SIT {* KOL};

    sqlZdrPaket.Close;
    sqlZdrPaket.paramByName('C_Ai').AsInteger:=Cenik_ai;
    sqlZdrPaket.paramByName('Val_id').AsInteger:=ValutaStor;
    sqlZdrPaket.paramByName('VrPaket').AsFloat:=VredPaketa;
    sqlZdrPaket.Open;

    OK := not sqlZdrPaket.EOF;

    if (not OK) AND (ValutaStor <> VodilnaValuta_prm) then begin
      ValutaStor := VodilnaValuta_prm;
      VredPaketa := C_SIT {* KOL};
      sqlZdrPaket.Close;
      sqlZdrPaket.paramByName('C_Ai').AsInteger:=Cenik_ai;
      sqlZdrPaket.paramByName('Val_id').AsInteger:=ValutaStor;
      sqlZdrPaket.paramByName('VrPaket').AsFloat:=VredPaketa;
      sqlZdrPaket.Open;
    end;

    OK := not sqlZdrPaket.EOF;

    if OK then begin

      while not sqlZdrPaket.EOF do begin

        if ValutaStor <> VodilnaValuta_prm then begin
          if C_VLT = 0 then
            Cena := Tolarska_Cena(0, sqlZdrPaketC_ZA_VPIS.AsFloat, ValutaStor, DatumZapisa)
          else
            Cena := sqlZdrPaketC_ZA_VPIS.AsFloat * C_SIT / C_VLT;
        end
        else
          Cena := sqlZdrPaketC_ZA_VPIS.AsFloat;

        Kolicina := sqlZdrPaketKOLICINA.AsInteger * KOL;

        Znesek := Kolicina * Cena;

        if POP <> 0 then
          Popust := Znesek * POP / ZNES
        else
          Popust := 0;


        PostaviStrMestoStoritve(sql_AnalPlacStorOBRAT_ID.AsInteger,
                                sqlZdrPaketVRSTA_STORITVE.AsInteger,
                                sqlZdrPaketSTORITEV_ID.AsInteger,
                                SM);
        if SM<>0 then
          SM_id := SM
        else
          SM_id := sql_AnalPlacStorSTR_MESTO_ID.AsInteger;


        VpisiStoritevV_Datoteko(sql_AnalPlacStorOBRAT_ID.AsInteger,
                                DatumZapisa,
                                sql_AnalPlacStorPROSTOR_ID.AsInteger,
                                sql_AnalPlacStorKATEGORIJA.AsInteger,
                                sql_AnalPlacStorTIP_PLACILO_ID.AsInteger,
                                sqlZdrPaketVRSTA_STORITVE.AsInteger,
                                sqlZdrPaketSTORITEV_ID.AsInteger,
                                sql_AnalPlacStorDRZAVA_ID.AsInteger,
                                sql_AnalPlacStorTIP_GOST_ID.AsInteger,
                                sql_AnalPlacStorTIP_PROGRAM_ID.AsInteger,
                                sql_AnalPlacStorTIP_PK_ID.AsInteger,
                                sql_AnalPlacStorSKUPINA_ID.AsInteger,
                                sql_AnalPlacStorPARTNER_ID.AsInteger,
                                Pogodba_id,
                                sql_AnalPlacStorDNZ_DZ.AsInteger,
                                sql_AnalPlacStorRACUN_ID.AsInteger,
                                sql_AnalPlacStorRACUN_ZAP.AsInteger,
                                sql_AnalPlacStorNOSILEC_ID.AsInteger,
                                SM_id, sql_AnalPlacStorVALUTA_PLAC.AsInteger,
                                sql_AnalPlacStorTARIFA_ID.AsInteger,
                                Cena, Kolicina, Znesek, Popust,
                                sql_AnalPlacStorDAVEK_PROC.AsFloat,
                                sql_AnalPlacStorTECAJ.AsFloat,
                                Bon_ID);

        sqlZdrPaket.Next;
      end;

      Result := true;
    end;

    sqlZdrPaket.Close;

(*
select CENIK_SEST.VRSTA_STORITVE,CENIK_SEST.STORITEV_ID,
       CENIK_SEST.KOLICINA, CS.CENA as CENA,
       SkupCena.CENA as C_SESTAVIN, CP.CENA C_PAKETA, CP.VALUTA_ID,
       ((CS.CENA*CENIK_SEST.KOLICINA) * CP.CENA / SkupCena.CENA) / CENIK_SEST.KOLICINA as C_ZA_VPIS,
       ((CS.CENA*CENIK_SEST.KOLICINA) * CP.CENA / SkupCena.CENA) * :Popust / CP.CENA as POPUST
from CENIK, CENIK_SEST, CENIK_VR CP, CENIK C,CENIK_VR CS,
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
  and CS.VALUTA_ID = CP.VALUTA_ID
  and CP.VALUTA_ID = SkupCena.VALUTA_ID
  and C.POGODBA_ID = CENIK.POGODBA_ID
  and C.OBRAT_ID = CENIK.OBRAT_ID
  and C.VRSTA_STORITVE = CENIK_SEST.VRSTA_STORITVE
  and C.STORITEV_ID = CENIK_SEST.STORITEV_ID
  and C.DAT_VELJ_OD = CENIK.DAT_VELJ_OD
  and CENIK_SEST.CENIK_AI =CENIK.CENIK_AI
  and CP.SES_CENIK_AI = CENIK.CENIK_AI
  and CENIK.CENIK_AI = :C_AI
*)
  end;


  procedure RazstaviStoritev;
  var
    Cenik_ai,ValutaStor, DniPaket, Tarifa_B : LongInt;
    OsnCena, Procent, ZnesekPopravka, ProcentPop,ZnesekPop, Tecaj : Double;

    procedure ObdelajSestavino;
    var
      Cena,CenaVLT,Kolicina,KolikoNaDan,Znesek,Popust : Double;
      SM_id,SM, SM_paketa : integer;
      OK : boolean;
    begin
      with dmStor_Cenik do begin
        if sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger < Dodatne then
          Kolicina := sql_AnalPlacStorKOLICINA.AsFloat
        else begin
          if DniPaket <> 0 then
            Kolicina := sql_AnalPlacStorKOLICINA.AsFloat *
                        sqlCenik_ses.FieldByName('KOLICINA').AsFloat / DniPaket
          else
            Kolicina := 0;

      //    if DniPaket <> 0 then
      //      KolikoNaDan := sqlCenik_ses.FieldByName('KOLICINA').AsFloat / DniPaket
      //    else
      //      KolikoNaDan := 0;
      //
      //    Kolicina := sql_AnalPlacStorKOLICINA.AsFloat * KolikoNaDan;
      //                {sqlCenik_ses.FieldByName('KOLICINA').AsFloat * KolikoNaDan;}
        end;

        if ValutaStor = VodilnaValuta_prm then
          Cena := CenaSestavine(sqlCenik_ses.FieldByName('SES_CENIK_AI').AsInteger,VodilnaValuta_prm)
        else begin
          Cena := CenaSestavine(sqlCenik_ses.FieldByName('SES_CENIK_AI').AsInteger,ValutaStor);
          if EuroAktiven_prm then   { euro - teèajnica }
            Cena := Cena / Tecaj
          else
            Cena := Cena * Tecaj;
        end;

        if (not Proporc_Izravnava_prm) OR (Recepcija_prm = 'LARIX') OR (Recepcija_prm = 'DELFIN') OR
           ( (Procent=0) AND (ZnesekPopravka<>0) ) then begin
          if (sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger = prostor) then
            Cena := Cena - ZnesekPopravka;  { sprememba samo na prostor }
        end
        else begin
          if Procent = 100 then
            Cena := 0
          else if Procent <> 0 then
            Cena := Cena * Procent / 100;
        end;

        if ValutaStor = VodilnaValuta_prm then
          CenaVLT := Cena
        else begin
          if EuroAktiven_prm then   { euro - teèajnica }
            CenaVLT := Cena * Tecaj
          else
            CenaVLT := Cena / Tecaj;
        end;

        Znesek := Kolicina * Cena;

        if PopustNaNocitev_prm OR (Recepcija_prm = 'HIT') OR (Recepcija_prm = 'LARIX') OR (Recepcija_prm = 'DELFIN') then begin
          if sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger = Prostor then
            Popust := ZnesekPop
          else
            Popust := 0;
        end
        else begin
          if (sql_AnalPlacStorZNESEK.AsFloat = 0) then begin
            if sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger = Prostor then
              Popust := ZnesekPop
            else
              Popust := 0;
          end
          else begin
            Popust := Znesek * ProcentPop / 100;
          end;
        end;


        if JeSestavljenaStoritev(sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger,
                                 sqlCenik_ses.FieldByName('STORITEV_ID').AsInteger, SM_paketa) then
          OK := RazstaviZdrPaket(SM_paketa,
                                 0,
                                 sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger,
                                 sqlCenik_ses.FieldByName('STORITEV_ID').AsInteger,
                                 ValutaStor,
                                 Cena, CenaVLT, Kolicina, Znesek, Popust)
        else
          OK := false;

        if not OK then begin

          SM_id := sql_AnalPlacStorSTR_MESTO_ID.AsInteger;

          if sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger >= 5 then begin
            PostaviStrMestoStoritve(sql_AnalPlacStorOBRAT_ID.AsInteger,
                                    sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger,
                                    sqlCenik_ses.FieldByName('STORITEV_ID').AsInteger,
                                    SM);
            if SM<>0 then
              SM_id := SM;
          end;

          VpisiStoritevV_Datoteko(sql_AnalPlacStorOBRAT_ID.AsInteger,
                                  DatumZapisa,
                                  sql_AnalPlacStorPROSTOR_ID.AsInteger,
                                  sql_AnalPlacStorKATEGORIJA.AsInteger,
                                  sql_AnalPlacStorTIP_PLACILO_ID.AsInteger,
                                  sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger,
                                  sqlCenik_ses.FieldByName('STORITEV_ID').AsInteger,
                                  sql_AnalPlacStorDRZAVA_ID.AsInteger,
                                  sql_AnalPlacStorTIP_GOST_ID.AsInteger,
                                  sql_AnalPlacStorTIP_PROGRAM_ID.AsInteger,
                                  sql_AnalPlacStorTIP_PK_ID.AsInteger,
                                  sql_AnalPlacStorSKUPINA_ID.AsInteger,
                                  sql_AnalPlacStorPARTNER_ID.AsInteger,
                                  Pogodba_id,
                                  sql_AnalPlacStorDNZ_DZ.AsInteger,
                                  sql_AnalPlacStorRACUN_ID.AsInteger,
                                  sql_AnalPlacStorRACUN_ZAP.AsInteger,
                                  sql_AnalPlacStorNOSILEC_ID.AsInteger,
                                  SM_id,
                                  sql_AnalPlacStorVALUTA_PLAC.AsInteger,
                                  sql_AnalPlacStorTARIFA_ID.AsInteger,
                                  Cena, Kolicina, Znesek, Popust,
                                  sql_AnalPlacStorDAVEK_PROC.AsFloat,
                                  sql_AnalPlacStorTECAJ.AsFloat,
                                  Bon_ID);
        end;
      end;
    end;

    procedure PoisciIndividualnoCeno;
    begin
      with dmStor_Cenik do begin
        OsnCena := OsnovnaCenaStoritveNaDan(IND_CENIK,TekociObrat,
                                            sql_AnalPlacStorVRSTA_STORITVE.AsInteger,
                                            sql_AnalPlacStorSTORITEV_ID.AsInteger,
                                            ValutaStor,
                                            DatumZapisa, {sql_AnalPlacStorDATUM.AsDateTime,}
                                            Cenik_ai,DniPaket);

        if (Cenik_ai=0) AND (OsnCena=0) AND (ValutaStor <> VodilnaValuta_prm) then begin
          ValutaStor := VodilnaValuta_prm;
          OsnCena := OsnovnaCenaStoritveNaDan(IND_CENIK,TekociObrat,
                                              sql_AnalPlacStorVRSTA_STORITVE.AsInteger,
                                              sql_AnalPlacStorSTORITEV_ID.AsInteger,
                                              VodilnaValuta_prm,
                                              DatumZapisa, {sql_AnalPlacStorDATUM.AsDateTime,}
                                              Cenik_ai,DniPaket);
        end;
      end;
    end;

    procedure PoisciOsnovnoCeno;
    begin
      with dmStor_Cenik do

        if not OsnovnaCenaBivanjaNaDan(Cenik_ai,ValutaStor, OsnCena,DniPaket) then begin

          if (ValutaStor <> VodilnaValuta_prm) then begin
            if not OsnovnaCenaBivanjaNaDan(Cenik_ai, VodilnaValuta_prm, OsnCena, DniPaket) then
              PoisciIndividualnoCeno
            else
              ValutaStor := VodilnaValuta_prm;
          end
          else
            PoisciIndividualnoCeno;
        end;

    end;

  begin
    with dmStor_Cenik do begin
      Cenik_ai := sql_AnalPlacStorCENIK_AI.AsInteger;
      ValutaStor := sql_AnalPlacStorVALUTA_ID.AsInteger;

      PoisciOsnovnoCeno;

     { if not OsnovnaCenaBivanjaNaDan(sql_AnalPlacStorCENIK_AI.AsInteger,
                                     sql_AnalPlacStorVALUTA_ID.AsInteger, OsnCena, DniPaket) then begin

        OsnCena := OsnovnaCenaStoritveNaDan(IND_CENIK,TekociObrat,
                                            sql_AnalPlacStorVRSTA_STORITVE.AsInteger,
                                            sql_AnalPlacStorSTORITEV_ID.AsInteger,
                                            sql_AnalPlacStorVALUTA_ID.AsInteger,
                                            DatumZapisa,
                                            Cenik_ai,DniPaket);
      end; }


      if Cenik_ai <> 0 then begin

        ZnesekPopravka := 0;

        if ValutaStor = VodilnaValuta_prm then begin
          if (OsnCena <> sql_AnalPlacStorCENA_SIT.AsFloat) then begin
            if sql_AnalPlacStorCENA_SIT.AsFloat = 0 then
              Procent := 100
            else if (OsnCena <> 0) then
              Procent := sql_AnalPlacStorCENA_SIT.AsFloat / OsnCena * 100
            else
              Procent := 0;
            ZnesekPopravka := OsnCena - sql_AnalPlacStorCENA_SIT.AsFloat;
          end
          else
            Procent := 0;
          Tecaj := 1;
        end
        else begin
          if (OsnCena <> sql_AnalPlacStorCENA_VLT.AsFloat) then begin
            if sql_AnalPlacStorCENA_VLT.AsFloat = 0 then
              Procent := 100
            else if (OsnCena <> 0) then
              Procent := sql_AnalPlacStorCENA_VLT.AsFloat / OsnCena * 100
            else
              Procent := 0;
            ZnesekPopravka := OsnCena - sql_AnalPlacStorCENA_VLT.AsFloat;
          end
          else
            Procent := 0;

          if sql_AnalPlacStorCENA_VLT.AsFloat = 0 then
            Tecaj := 1
          else begin
            if EuroAktiven_prm then   { euro - teèajnica }
              Tecaj := sql_AnalPlacStorCENA_VLT.AsFloat / sql_AnalPlacStorCENA_SIT.AsFloat
            else
              Tecaj := sql_AnalPlacStorCENA_SIT.AsFloat / sql_AnalPlacStorCENA_VLT.AsFloat;
          end;

          if EuroAktiven_prm then   { euro - teèajnica }
            ZnesekPopravka := ZnesekPopravka / Tecaj
          else
            ZnesekPopravka := ZnesekPopravka * Tecaj;
        end;

        if sql_AnalPlacStorZNESEK.AsFloat <> 0 then begin
          ProcentPop := sql_AnalPlacStorPOPUST.AsFloat * 100 / sql_AnalPlacStorZNESEK.AsFloat;
          ZnesekPop := sql_AnalPlacStorPOPUST.AsFloat;
        end
        else begin
          ProcentPop := 0;
          ZnesekPop := sql_AnalPlacStorPOPUST.AsFloat;
        end;

        Tarifa_B := PodajTarifoStoritve(sql_AnalPlacStorVRSTA_STORITVE.AsInteger,sql_AnalPlacStorSTORITEV_ID.AsInteger);

        sqlCenik_ses.Close;
        sqlCenik_ses.paramByName('CenikAi').AsInteger:=Cenik_ai;
        sqlCenik_ses.paramByName('OdVrste').AsInteger:=0;
        sqlCenik_ses.paramByName('DoVrste').AsInteger:=99;
        sqlCenik_ses.Open;

        while not sqlCenik_ses.EOF do begin

          if (sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger < Dodatne) OR
             ((sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger >= Dodatne) AND
              (sqlCenik_ses.FieldByName('IZPIS_DANE').AsInteger = 1)) AND
              ((not SkrijPaket_prm) OR
               (SkrijPaket_prm AND (Tarifa_B = sqlCenik_ses.FieldByName('TARIFA_ID').AsInteger)) ) then

            ObdelajSestavino;

          sqlCenik_ses.Next;
        end;
        sqlCenik_ses.Close;
      end;

    end;
  end;

  procedure PripraviPodatke;
  var
    SM_paketa : integer;
    OK : boolean;
    Stavek : string;
  begin
    SM_paketa := 0;

    sql_AnalPlacStor.Close;
    sql_AnalPlacStor.SQL.Clear;
    if Obrac_PoPlacilih_prm then begin
      Stavek := 'select OBRAT_ID, PROSTOR_ID, KATEGORIJA,'+
                       'DRZAVA_ID, TIP_GOST_ID,TIP_PROGRAM_ID, TIP_PK_ID, SKUPINA_ID, PARTNER_ID,'+
                       'DNZ_DZ, nvl(TIP_PLACILO_ID,decode(DNZ_DZ,0,'+IntToStr(Got_prm)+','+IntToStr(NeGot_prm)+')) as TIP_PLACILO_ID, RACUN_ID, RACUN_ZAP, NOSILEC_ID, DATUM, STR_MESTO_ID,'+
                       'VRSTA_STORITVE, STORITEV_ID, CENIK_AI, TARIFA_ID, DAVEK_PROC, '+
                       'decode(nvl(PLACILO_ALL,0),0,KOLICINA,KOLICINA*(PLACILO/PLACILO_ALL)) as KOLICINA, '+
                       'CENA_SIT, CENA_VLT, VALUTA_ID, BON_ID, '+
                       'decode(nvl(PLACILO_ALL,0),0,ZNESEK,ZNESEK*(PLACILO/PLACILO_ALL)) as ZNESEK, '+
                       'decode(nvl(PLACILO_ALL,0),0,POPUST,POPUST*(PLACILO/PLACILO_ALL)) as POPUST, '+
                       'nvl(VALUTA_PLAC,'+IntToStr(VodilnaValuta_prm)+') as VALUTA_PLAC, nvl(TECAJ,1) as TECAJ '+
                'from ( '+
                'select RACUNI.OBRAT_ID,RACUNI.PROSTOR_ID,'+
                       'decode(TIP_PROSTOR.KATEGORIJA_ID,null,1,TIP_PROSTOR.KATEGORIJA_ID) as KATEGORIJA,'+
                       'nvl(GOST.DRZAVA_ID,1) as DRZAVA_ID, PRIJAVA.TIP_GOST_ID,PRIJAVA.TIP_PROGRAM_ID, PRIJAVA.TIP_PK_ID, '+
                       'nvl(RACUNI.SKUPINA_ID,0) as SKUPINA_ID, nvl(RACUNI_PLACILA.PARTNER_ID,nvl(RACUNI.PARTNER_ID,0)) as PARTNER_ID,'+
                       'decode(RACUN_STORITVE.TIP_PLACILO_ID,0,decode(nvl(RACUNI.DAVCNAST,''''),'''',0.0,1.0),1.0) as DNZ_DZ, '+
                       'RACUNI_PLACILA.TIP_PLACILO_ID, RACUN_STORITVE.RACUN_ID, RACUN_STORITVE.RACUN_ZAP, RACUNI.NOSILEC_ID, RACUNI.DATUM_RACUNA as DATUM, RACUN_STORITVE.STR_MESTO_ID,'+
                       'RACUN_STORITVE.VRSTA_STORITVE, RACUN_STORITVE.STORITEV_ID, RACUN_STORITVE.CENIK_AI, '+
                       'RACUN_STORITVE.TARIFA_ID, RACUN_STORITVE.DAVEK_PROC, RACUN_STORITVE.KOLICINA, '+
                       'RACUN_STORITVE.CENA_SIT, RACUN_STORITVE.CENA_VLT, RACUN_STORITVE.VALUTA_ID, RACUN_STORITVE.BON_ID, '+
                       '(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek,'+
                       '(RACUN_STORITVE.VREDNOST_POPUSTA) as Popust, '+
                       'RACUNI_PLACILA.ZNESEK as Placilo, '+
                       'RACUNI_PLACILA.VALUTA_ID as VALUTA_PLAC, ';
      if EuroAktiven_prm then   { euro - teèajnica }
        Stavek := Stavek + 'decode(nvl(RACUNI_PLACILA.TECAJ,0),0, RACUNI_PLACILA.DEVIZNI_ZNESEK/RACUNI_PLACILA.ZNESEK, RACUNI_PLACILA.TECAJ) as TECAJ, '
      else
        Stavek := Stavek + 'decode(nvl(RACUNI_PLACILA.TECAJ,0),0, RACUNI_PLACILA.ZNESEK/RACUNI_PLACILA.DEVIZNI_ZNESEK, RACUNI_PLACILA.TECAJ) as TECAJ, ';
      Stavek := Stavek +
                       'PL.PLACILO_ALL as PLACILO_ALL '+
                'from RACUNI,RACUN_STORITVE,GOST,PRIJAVA,PROSTOR,TIP_PROSTOR,RACUNI_PLACILA, '+
                     '(select RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.RACUN_ZAP,sum(nvl(RACUNI_PLACILA.ZNESEK,0)) as PLACILO_ALL '+
                      'from RACUNI_PLACILA '+
                      'group by RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.RACUN_ZAP) PL '+
                'where RACUNI.RACUN_ID=RACUN_STORITVE.RACUN_ID '+
                 ' and RACUNI.RACUN_ZAP=RACUN_STORITVE.RACUN_ZAP '+
                 ' and RACUNI.RACUN_ID=RACUNI_PLACILA.RACUN_ID(+) '+
                 ' and RACUNI.RACUN_ZAP=RACUNI_PLACILA.RACUN_ZAP(+) '+
                 ' and RACUNI.RACUN_ID=PL.RACUN_ID(+) '+
                 ' and RACUNI.RACUN_ZAP=PL.RACUN_ZAP(+) '+
	         ' and RACUNI.GOST_ID=GOST.GOST_ID(+) '+
	         ' and RACUNI.PRIJAVA_ID=PRIJAVA.PRIJAVA_ID(+) '+
                 ' and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA(+) '+
                 ' and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID(+) '+
                 ' and RACUNI.OBRAT_ID=PROSTOR.OBRAT_ID(+) '+
                 ' and RACUNI.PROSTOR_ID=PROSTOR.PROSTOR_ID(+) '+
                 ' and RACUNI.OBRAT_ID >= '+IntToStr(OdObr)+
                 ' and RACUNI.OBRAT_ID <= '+IntToStr(DoObr)+
                 ' and RACUNI.DATUM_RACUNA >= '+FormatSQLDateTime(DatumOd) +
                 ' and RACUNI.DATUM_RACUNA <= '+FormatSQLDateTime(DatumDo) +
                 ' and RACUNI.STATUS between 1 and 2) RR '+
                'order by OBRAT_ID,PROSTOR_ID,KATEGORIJA,TIP_PLACILO_ID,'+
                         'VRSTA_STORITVE,STORITEV_ID,TARIFA_ID,DAVEK_PROC';

      sql_AnalPlacStor.SQL.Add(KonvertSQL.Prevedi_SQL(Stavek));
    end
 (* else if VecKategorij_prm AND Obrac_PoKateg_prm then
      sql_AnalPlacStor.SQL.Add(KonvertSQL.Prevedi_SQL(
                'select RACUNI.OBRAT_ID,S.PROSTOR_ID,nvl(S.KATEGORIJA,1) as KATEGORIJA,'+
                       'nvl(GOST.DRZAVA_ID,1) as DRZAVA_ID, PRIJAVA.TIP_GOST_ID,PRIJAVA.TIP_PROGRAM_ID, PRIJAVA.TIP_PK_ID, nvl(RACUNI.SKUPINA_ID,0) as SKUPINA_ID, nvl(RACUNI.PARTNER_ID,0) as PARTNER_ID,'+
                       'decode(RACUN_STORITVE.TIP_PLACILO_ID,0,decode(nvl(RACUNI.DAVCNAST,''''),'''',0.0,1.0),1.0) as DNZ_DZ, '+
                       'RACUN_STORITVE.TIP_PLACILO_ID, RACUN_STORITVE.RACUN_ID, RACUN_STORITVE.RACUN_ZAP, RACUNI.NOSILEC_ID, RACUNI.DATUM_RACUNA as DATUM, RACUN_STORITVE.STR_MESTO_ID,'+
                       'RACUN_STORITVE.VRSTA_STORITVE, RACUN_STORITVE.STORITEV_ID, RACUN_STORITVE.CENIK_AI, '+
                       'RACUN_STORITVE.DAVEK_PROC, RACUN_STORITVE.KOLICINA, '+
                       'RACUN_STORITVE.CENA_SIT, RACUN_STORITVE.CENA_VLT, RACUN_STORITVE.VALUTA_ID, '+
                       '(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek,'+
                       '(RACUN_STORITVE.VREDNOST_POPUSTA) as Popust '+
                'from RACUNI,RACUN_STORITVE,GOST,PRIJAVA, '+
                     '(SELECT distinct racuni.prijava_id, premestitev.prostor_id, '+
                     '        DECODE (tip_prostor.kategorija_id,NULL, 0,tip_prostor.kategorija_id) AS kategorija '+
                     '   FROM racuni,premestitev,tip_prostor, '+
                     '        (SELECT   prijava_id, MAX (kol) kol '+
                     '             FROM (SELECT racuni.prijava_id, premestitev.prostor_id, '+
                     '                          DECODE (tip_prostor.kategorija_id,NULL, 0,tip_prostor.kategorija_id) AS kategorija, '+
                     '                            TRUNC (premestitev.dat_kon) - TRUNC (premestitev.dat_zac) AS kol '+
                     '                     FROM racuni, premestitev, tip_prostor '+
                     '                    WHERE racuni.prijava_id = premestitev.prijava_id(+) '+
                     '                      AND premestitev.vrsta_storitve(+) = 3 '+
                     '                      AND TRUNC (premestitev.dat_kon) > racuni.datum_od '+
                     '                      AND TRUNC (premestitev.dat_zac) <  racuni.datum_do '+
                     '                      AND TRUNC (premestitev.dat_kon) <> TRUNC (premestitev.dat_zac) '+
                     '                      AND premestitev.vrsta_prostora = tip_prostor.vrsta_prostora(+) '+
                     '                      AND premestitev.tip_prostor_id = tip_prostor.tip_prostor_id(+) '+
                     '                      AND RACUNI.OBRAT_ID >= '+IntToStr(OdObr)+
                     '                      AND RACUNI.OBRAT_ID <= '+IntToStr(DoObr)+
                     '                      AND RACUNI.DATUM_RACUNA >= '+FormatSQLDateTime(DatumOd) +
                     '                      AND RACUNI.DATUM_RACUNA <= '+FormatSQLDateTime(DatumDo) +
                     '                      AND racuni.status BETWEEN 1 AND 2) '+
                     '         GROUP BY prijava_id) pk '+
                     '  WHERE racuni.prijava_id = premestitev.prijava_id(+) '+
                     '    AND premestitev.vrsta_storitve(+) = 3 '+
                     '    AND TRUNC (premestitev.dat_kon) >= racuni.datum_od '+
                     '    AND TRUNC (premestitev.dat_zac) < racuni.datum_do '+
                     '    AND TRUNC (premestitev.dat_kon) <> TRUNC (premestitev.dat_zac) '+
                     '    AND premestitev.vrsta_prostora = tip_prostor.vrsta_prostora(+) '+
                     '    AND premestitev.tip_prostor_id = tip_prostor.tip_prostor_id(+) '+
                     '    AND RACUNI.OBRAT_ID >= '+IntToStr(OdObr)+
                     '    AND RACUNI.OBRAT_ID <= '+IntToStr(DoObr)+
                     '    AND RACUNI.DATUM_RACUNA >= '+FormatSQLDateTime(DatumOd) +
                     '    AND RACUNI.DATUM_RACUNA <= '+FormatSQLDateTime(DatumDo) +
                     '    AND racuni.status BETWEEN 1 AND 2 '+
                     '    AND racuni.prijava_id = pk.prijava_id(+) '+
                     '    AND ((TRUNC(premestitev.dat_kon) - TRUNC(premestitev.dat_zac) = pk.kol) OR (pk.kol is null)) ) s '+
                     {'    AND racuni.prijava_id = pk.prijava_id '+
                     '    AND TRUNC (premestitev.dat_kon) - TRUNC (premestitev.dat_zac) = pk.kol) s '+}
                'where RACUNI.RACUN_ID=RACUN_STORITVE.RACUN_ID '+
                 ' and RACUNI.RACUN_ZAP=RACUN_STORITVE.RACUN_ZAP '+
	         ' and RACUNI.GOST_ID=GOST.GOST_ID(+) '+
	         ' and RACUNI.PRIJAVA_ID=PRIJAVA.PRIJAVA_ID(+) '+
                 ' and RACUNI.PRIJAVA_ID=S.PRIJAVA_ID(+) '+
                 ' and RACUNI.OBRAT_ID >= '+IntToStr(OdObr)+
                 ' and RACUNI.OBRAT_ID <= '+IntToStr(DoObr)+
                 ' and RACUNI.DATUM_RACUNA >= '+FormatSQLDateTime(DatumOd) +
                 ' and RACUNI.DATUM_RACUNA <= '+FormatSQLDateTime(DatumDo) +
                 ' and RACUNI.STATUS between 1 and 2 '+
                'order by RACUNI.OBRAT_ID,S.PROSTOR_ID,S.KATEGORIJA,RACUN_STORITVE.TIP_PLACILO_ID,'+
                         'RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.DAVEK_PROC'))  *)
    else
      sql_AnalPlacStor.SQL.Add(KonvertSQL.Prevedi_SQL(
                'select RACUNI.OBRAT_ID,RACUNI.PROSTOR_ID,'+
                       'decode(TIP_PROSTOR.KATEGORIJA_ID,null,1,TIP_PROSTOR.KATEGORIJA_ID) as KATEGORIJA,'+
                       'nvl(GOST.DRZAVA_ID,1) as DRZAVA_ID, PRIJAVA.TIP_GOST_ID,PRIJAVA.TIP_PROGRAM_ID, PRIJAVA.TIP_PK_ID, nvl(RACUNI.SKUPINA_ID,0) as SKUPINA_ID, nvl(RACUNI.PARTNER_ID,0) as PARTNER_ID,'+
                       'decode(RACUN_STORITVE.TIP_PLACILO_ID,0,decode(nvl(RACUNI.DAVCNAST,''''),'''',0.0,1.0),1.0) as DNZ_DZ, '+
                       'RACUN_STORITVE.TIP_PLACILO_ID, RACUN_STORITVE.RACUN_ID, RACUN_STORITVE.RACUN_ZAP, RACUNI.NOSILEC_ID, RACUNI.DATUM_RACUNA as DATUM, RACUN_STORITVE.STR_MESTO_ID,'+
                       'RACUN_STORITVE.VRSTA_STORITVE, RACUN_STORITVE.STORITEV_ID, RACUN_STORITVE.CENIK_AI, '+
                       'RACUN_STORITVE.TARIFA_ID, RACUN_STORITVE.DAVEK_PROC, RACUN_STORITVE.KOLICINA, '+
                       'RACUN_STORITVE.CENA_SIT, RACUN_STORITVE.CENA_VLT, RACUN_STORITVE.VALUTA_ID, RACUN_STORITVE.BON_ID,'+
                       '(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znesek,'+
                       '(RACUN_STORITVE.VREDNOST_POPUSTA) as Popust, '+
                       '0.0 as VALUTA_PLAC, 0.0 as TECAJ '+
                'from RACUNI,RACUN_STORITVE,GOST,PRIJAVA,PROSTOR,TIP_PROSTOR '+
                'where RACUNI.RACUN_ID=RACUN_STORITVE.RACUN_ID '+
                 ' and RACUNI.RACUN_ZAP=RACUN_STORITVE.RACUN_ZAP '+
	         ' and RACUNI.GOST_ID=GOST.GOST_ID(+) '+
	         ' and RACUNI.PRIJAVA_ID=PRIJAVA.PRIJAVA_ID(+) '+
                 ' and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA(+) '+
                 ' and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID(+) '+
                 ' and RACUNI.OBRAT_ID=PROSTOR.OBRAT_ID(+) '+
                 ' and RACUNI.PROSTOR_ID=PROSTOR.PROSTOR_ID(+) '+
                 ' and RACUNI.OBRAT_ID >= '+IntToStr(OdObr)+
                 ' and RACUNI.OBRAT_ID <= '+IntToStr(DoObr)+
                 ' and RACUNI.DATUM_RACUNA >= '+FormatSQLDateTime(DatumOd) +
                 ' and RACUNI.DATUM_RACUNA <= '+FormatSQLDateTime(DatumDo) +
                 ' and RACUNI.STATUS between 1 and 2 '+
                'order by RACUNI.OBRAT_ID,RACUNI.PROSTOR_ID,KATEGORIJA,RACUN_STORITVE.TIP_PLACILO_ID,'+
                         'RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,RACUN_STORITVE.TARIFA_ID,RACUN_STORITVE.DAVEK_PROC'));

    sql_AnalPlacStor.Prepare;
    sql_AnalPlacStor.Open;


    while not sql_AnalPlacStor.EOF do begin

      if ID =1 then
        DatumZapisa := dmObracun.DatumObracuna
      else
        DatumZapisa := ObracunskiDatum(sql_AnalPlacStorOBRAT_ID.AsInteger,sql_AnalPlacStorDATUM.AsDateTime);


      Pogodba_id := Ind_cenik;
      try
        dmSQL.Query('select POGODBA_ID from CENIK '+
                    ' where CENIK_AI='+IntToStr(sql_AnalPlacStorCENIK_AI.AsInteger), 'dbRecepc');
        if (not dmSQL.Prazno) AND
           (dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger<>0) then
          Pogodba_id := dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger
        else if sql_AnalPlacStorVRSTA_STORITVE.AsInteger >= Dodatne then begin
          dmSQL.Query('select CENIK.POGODBA_ID from CENIK,CENIK_SEST '+
                      ' where CENIK.CENIK_AI = CENIK_SEST.CENIK_AI '+
                        ' and CENIK_SEST.SES_CENIK_AI='+IntToStr(sql_AnalPlacStorCENIK_AI.AsInteger), 'dbRecepc');
          if (not dmSQL.Prazno) AND
             (dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger<>0) then
            Pogodba_id := dmSQL.SQL.FieldByName('POGODBA_ID').AsInteger;
        end;
      except
      end;


      Bon_ID := sql_AnalPlacStorBON_ID.AsString;


      if sql_AnalPlacStorVRSTA_STORITVE.AsInteger = bivanje then
        RazstaviStoritev

      else begin
        if JeSestavljenaStoritev(sql_AnalPlacStorVRSTA_STORITVE.AsInteger,
                                 sql_AnalPlacStorSTORITEV_ID.AsInteger, SM_paketa) then
          OK := RazstaviZdrPaket(SM_paketa,
                                 sql_AnalPlacStorCENIK_AI.AsInteger,
                                 sql_AnalPlacStorVRSTA_STORITVE.AsInteger,
                                 sql_AnalPlacStorSTORITEV_ID.AsInteger,
                                 sql_AnalPlacStorVALUTA_ID.AsInteger,
                                 sql_AnalPlacStorCENA_SIT.AsFloat,
                                 sql_AnalPlacStorCENA_VLT.AsFloat,
                                 sql_AnalPlacStorKOLICINA.AsFloat,
                                 sql_AnalPlacStorZNESEK.AsFloat,
                                 sql_AnalPlacStorPOPUST.AsFloat)
        else
          OK := false;

        if not OK then
          VpisiStoritevV_Datoteko(sql_AnalPlacStorOBRAT_ID.AsInteger,
                                  DatumZapisa,
                                  sql_AnalPlacStorPROSTOR_ID.AsInteger,
                                  sql_AnalPlacStorKATEGORIJA.AsInteger,
                                  sql_AnalPlacStorTIP_PLACILO_ID.AsInteger,
                                  sql_AnalPlacStorVRSTA_STORITVE.AsInteger,
                                  sql_AnalPlacStorSTORITEV_ID.AsInteger,
                                  sql_AnalPlacStorDRZAVA_ID.AsInteger,
                                  sql_AnalPlacStorTIP_GOST_ID.AsInteger,
                                  sql_AnalPlacStorTIP_PROGRAM_ID.AsInteger,
                                  sql_AnalPlacStorTIP_PK_ID.AsInteger,
                                  sql_AnalPlacStorSKUPINA_ID.AsInteger,
                                  sql_AnalPlacStorPARTNER_ID.AsInteger,
                                  Pogodba_id,
                                  sql_AnalPlacStorDNZ_DZ.AsInteger,
                                  sql_AnalPlacStorRACUN_ID.AsInteger,
                                  sql_AnalPlacStorRACUN_ZAP.AsInteger,
                                  sql_AnalPlacStorNOSILEC_ID.AsInteger,
                                  sql_AnalPlacStorSTR_MESTO_ID.AsInteger,
                                  sql_AnalPlacStorVALUTA_PLAC.AsInteger,
                                  sql_AnalPlacStorTARIFA_ID.AsInteger,
                                  sql_AnalPlacStorCENA_SIT.AsFloat,
                                  sql_AnalPlacStorKOLICINA.AsFloat,
                                  sql_AnalPlacStorZNESEK.AsFloat,
                                  sql_AnalPlacStorPOPUST.AsFloat,
                                  sql_AnalPlacStorDAVEK_PROC.AsFloat,
                                  sql_AnalPlacStorTECAJ.AsFloat,
                                  Bon_ID);
      end;

      sql_AnalPlacStor.Next;
    end;

    sql_AnalPlacStor.Close;
  end;

begin     { PripraviAnalitikoPlacaneStoritve }
  OdObr := TekociObrat;
  DoObr := TekociObrat;

  {DateTimeToString(Datum_1, 'dd.mm.yyyy hh:nn:ss' , DatumOd);
  DateTimeToString(Datum_2, 'dd.mm.yyyy hh:nn:ss' , DatumDo);}


  try
    PripraviPodatke;
  except
    SplosnaNapaka('Napaka pri kreiranju analitike plaèanih storitev!');
  end;
end;


procedure TdmObracun.Obdelaj_PripraviAnalitikoPlacaneStoritve;
begin
  dmSQL.Exec('delete from PLACANE_STOR '+
             ' where OBRAT_ID='+IntToStr(TekociObrat)+
                    ' and DATUM>='+FormatSQLDate(DatumOd)+
                    ' and DATUM<'+FormatSQLDate(DatumDo), 'dbRecepc');

  PripraviAnalitikoPlacaneStoritve(2);
end;

{-----------------------------------------------------}

procedure TdmObracun.PripraviAnalizoOdprtegaSalda(Obrat : Integer; Datum : TDateTime);
begin
  try
    dmSQL.Exec('delete from ANALIZA_SALDA '+
               ' where OBRAT_ID='+IntToStr(Obrat)+
                      ' and DATUM='+FormatSQLDate(Datum), 'dbRecepc');

    if MsSql then begin
      sqlInsertAS_MS.Close;
      sqlInsertAS_MS.ParamByName('Obrat').AsInteger := Obrat;
      sqlInsertAS_MS.ParamByName('Tec_prm').AsInteger := 3;
      sqlInsertAS_MS.ParamByName('DoDat').AsDateTime:= Datum;
      sqlInsertAS_MS.ExecSQL;
    end
    else begin
      sqlInsertAS.Close;
      sqlInsertAS.ParamByName('Obrat').AsInteger := Obrat;
      sqlInsertAS.ParamByName('Tec_prm').AsInteger := 3;
      sqlInsertAS.ParamByName('DoDat').AsDateTime:= Datum;
      sqlInsertAS.ExecSQL;
    end;
  except
    SplosnaNapaka('Napaka pri kreiranju analize odprtega salda!');
  end;
end;

{-----------------------------------------------------}

procedure TdmObracun.sqlAvansiCalcFields(DataSet: TDataSet);
begin
  case sqlAvansiZAVEZANEC.AsInteger of
    0 : sqlAvansiTip.AsString := 'DNZ';
    1 : sqlAvansiTip.AsString := 'DZ';
    else sqlAvansiTip.AsString := '--';
  end;

  if sqlAvansiRACUN_ID.AsInteger >0 then
    sqlAvansiZnesekSIT.AsFloat := sqlAvansiZnesek.AsFloat;

  if sqlAvansiVALUTA_ID.AsInteger <> VodilnaValuta_prm then
    sqlAvansiZNESEK_V_SIT.AsFloat := Tolarska_Cena(0, sqlAvansiDEVIZNI_ZNESEK.AsFloat, sqlAvansiVALUTA_ID.AsInteger, Date)
  else
    sqlAvansiZNESEK_V_SIT.AsFloat := sqlAvansiDEVIZNI_ZNESEK.AsFloat;
end;


{
select decode(TIP, 2, 1, 0) as DNEV_KORIST_AVANS, ZAVEZANEC,
       decode(TIP, 1, 1, 0) as PREJET_AVANS,
       TIP_PLACILO_ID, TIP_PLACILO,
       sum(ZNESEK) as ZNESEK
from (
SELECT decode(PLACILO.ZAVEZANEC, 2, 0, PLACILO.ZAVEZANEC) ZAVEZANEC,
       decode(nvl(RACUNI_PLACILA.REZERVACIJA_ID,0), 0, 0,
              decode(sign(RACUNI_PLACILA.DATUM_UPDATE - :DatumOd), -1, 2,
                     decode(sign(RACUNI_PLACILA.DATUM_UPDATE - :DatumDo),1, 2, 1
                     )
              )
       ) tip,
       RACUNI_PLACILA.TIP_PLACILO_ID, PLACILO.TIP_PLACILO,
       RACUNI_PLACILA.ZNESEK
FROM RACUNI_PLACILA, PLACILO
WHERE RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID AND
      RACUNI_PLACILA.OBRAT_ID = :Obrat AND
      ((RACUNI_PLACILA.DATUM_PLAC >= :DatumOd AND
        RACUNI_PLACILA.DATUM_PLAC <= :DatumDo) OR
       (RACUNI_PLACILA.DATUM_UPDATE >= :DatumOd AND
        RACUNI_PLACILA.DATUM_UPDATE <= :DatumDo)) AND
      RACUNI_PLACILA.STATUS <> 0 AND
      RACUNI_PLACILA.STATUS <> 3 AND
      PLACILO.ZAVEZANEC < 9
) Plac
group by TIP, ZAVEZANEC, TIP_PLACILO_ID, TIP_PLACILO
order by DNEV_KORIST_AVANS, ZAVEZANEC, TIP_PLACILO_ID, PREJET_AVANS

----

select TIP*10+ZAVEZ as ZAVEZANEC,
       TIP_PLACILO_ID, TIP_PLACILO,
       sum(ZNESEK) as ZNESEK
from (
SELECT decode(PLACILO.ZAVEZANEC, 2, 0, PLACILO.ZAVEZANEC) AS ZAVEZ,
       decode(nvl(RACUNI_PLACILA.PREJEMEK,0),
              1,
              decode(RACUNI_PLACILA.RACUN_ID,
                     0,
                     1,
                     decode(sign(RACUNI_PLACILA.DATUM_UPDATE - :DatumOd), -1, 2, 0)
                     ),
              0 ) AS TIP,
       RACUNI_PLACILA.TIP_PLACILO_ID, PLACILO.TIP_PLACILO,
       RACUNI_PLACILA.ZNESEK
FROM RACUNI_PLACILA, PLACILO
WHERE RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID AND
      RACUNI_PLACILA.OBRAT_ID = :Obrat AND
      ((RACUNI_PLACILA.DATUM_PLAC >= :DatumOd AND
        RACUNI_PLACILA.DATUM_PLAC <= :DatumDo) OR
       (nvl(RACUNI_PLACILA.PREJEMEK,0)=1 AND RACUNI_PLACILA.DATUM_UPDATE >= :DatumOd AND
                                             RACUNI_PLACILA.DATUM_UPDATE <= :DatumDo)) AND
      RACUNI_PLACILA.STATUS <> 0 AND
      RACUNI_PLACILA.STATUS <> 3 AND
      PLACILO.ZAVEZANEC < 9
)
group by TIP, ZAVEZ, TIP_PLACILO_ID, TIP_PLACILO
order by ZAVEZANEC, TIP_PLACILO_ID, TIP_PLACILO


----
SELECT decode(PLACILO.ZAVEZANEC, 2, 0, PLACILO.ZAVEZANEC) ZAVEZANEC,
       RACUNI_PLACILA.TIP_PLACILO_ID, PLACILO.TIP_PLACILO,
       sum(RACUNI_PLACILA.ZNESEK) as Znesek
FROM RACUNI_PLACILA, PLACILO
WHERE RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID AND
      RACUNI_PLACILA.OBRAT_ID = :Obrat AND
      RACUNI_PLACILA.DATUM_PLAC >= :DatumOd AND
      RACUNI_PLACILA.DATUM_PLAC <= :DatumDo AND
      RACUNI_PLACILA.STATUS <> 0 AND
      RACUNI_PLACILA.STATUS <> 3 AND
      PLACILO.ZAVEZANEC < 9
GROUP BY decode(PLACILO.ZAVEZANEC, 2, 0, PLACILO.ZAVEZANEC),
         RACUNI_PLACILA.TIP_PLACILO_ID, PLACILO.TIP_PLACILO
ORDER BY decode(PLACILO.ZAVEZANEC, 2, 0, PLACILO.ZAVEZANEC),
         RACUNI_PLACILA.TIP_PLACILO_ID}

procedure TdmObracun.sqlNoci_tukajTG_TPCalcFields(DataSet: TDataSet);
begin
  sqlNoci_tukajTG_TP['Noc_prij'] := sqlNoci_tukajTG_TPNOC_D.AsInteger +
                                    sqlNoci_tukajTG_TPNOC_T.AsInteger;
  sqlNoci_tukajTG_TP['Noc_skup'] := sqlNoci_tukajTG_TPNOC_D.AsInteger +
                                    sqlNoci_tukajTG_TPNOC_T.AsInteger +
                                    sqlNoci_tukajTG_TPNOC_R.AsInteger;
end;

function TdmObracun.PodajImeExcel(IniDir,IniFileName : string; var ImeDat : string) : boolean;
begin
//  SaveExcel.Filter:='*.csv';
  SaveExcel.InitialDir := IniDir;
  SaveExcel.FileName := IniFileName;
  ImeDat := IniFileName;

  Result := SaveExcel.Execute AND (Length(SaveExcel.FileName)<>0);

  if Result then
    ImeDat := SaveExcel.FileName;

end;

{-----------------------------------------------------}
{----------------      EURO        -------------------}
{-----------------------------------------------------}


procedure TdmObracun.ObdelajPrenosEuro;
var
  Prem,Drz,Plac,Av,Rez,RezAv : boolean;
begin
  with TIniFile.Create(IniFileName) do begin

    VodilnaValuta_prm := SifraEuro;
    TekocaValuta      := VodilnaValuta_prm;
    EuroAktiven_prm   := true;
    SIT_str           := 'EUR';
    DevizniPrikaz_prm := false;
    UpostevajVLT_CPT_prm := false;

    WriteInteger('PARAMETRI','VODILNA VALUTA', VodilnaValuta_prm);
    WriteBool('PARAMETRI','EuroAktiven',EuroAktiven_prm);
    WriteString('PARAMETRI','OZNAKA VALUTE',SIT_str);

    WriteBool('PARAMETRI','DEVIZNI PRIKAZ RACUNA',DevizniPrikaz_prm);
    WriteBool('PARAMETRI','UPOSTEVAJ TUJO VALUTO',UpostevajVLT_CPT_prm);
  end;

  Prem := false;
  Drz := false;
  Plac := false;
  Av := false;
  Rez := false;
  RezAv := false;

//----------- premestitve --------------------------------------
// arhiv premestitev
  try
    if MsSql then
      dmSQL.Exec('SELECT * INTO PREMESTITEV_SIT FROM PREMESTITEV WHERE PRIJAVA_ID=-1', 'dbRecepc')
    else
      dmSQL.Exec('CREATE TABLE PREMESTITEV_SIT AS SELECT * FROM PREMESTITEV WHERE PRIJAVA_ID=-1', 'dbRecepc');

    {if MsSql then
      dmSQL.Exec('CREATE TABLE PREMESTITEV_SIT AS SELECT * FROM PREMESTITEV '+
                 ' WHERE PRIJAVA_ID IN (SELECT PRIJAVA_ID FROM PRIJAVA WHERE PRIJAVLJEN='+#39+'D'+#39+
                                                                       ' AND OBRAT_ID='+IntToStr(TekociObrat)+')', 'dbRecepc')
    else
      dmSQL.Exec('CREATE TABLE PREMESTITEV_SIT AS SELECT * FROM PREMESTITEV '+
                 ' WHERE PRIJAVA_ID IN (SELECT PRIJAVA_ID FROM PRIJAVA WHERE PRIJAVLJEN='+#39+'D'+#39+
                                                                       ' AND OBRAT_ID='+IntToStr(TekociObrat)+')', 'dbRecepc');}
  except
  end;

  try
    if MsSql then
      dmSQL.Exec('INSERT INTO PREMESTITEV_SIT SELECT * FROM PREMESTITEV '+
                 ' WHERE PRIJAVA_ID IN '+
                       '(SELECT PRIJAVA_ID FROM PRIJAVA '+
                        ' WHERE PRIJAVLJEN='+#39+'D'+#39+' AND OBRAT_ID='+IntToStr(TekociObrat)+
                       ' UNION '+
                       ' SELECT PRIJAVA_ID_ODJ as PRIJAVA_ID FROM PRIJAVA,PRIJAVA_ODJAVA '+
                        ' WHERE PRIJAVA.PRIJAVA_ID = PRIJAVA_ODJAVA.PRIJAVA_ID '+
                          ' AND PRIJAVA.PRIJAVLJEN='+#39+'D'+#39+' AND PRIJAVA.OBRAT_ID='+IntToStr(TekociObrat)+
                       ')', 'dbRecepc')
    else
      dmSQL.Exec('INSERT INTO PREMESTITEV_SIT SELECT * FROM PREMESTITEV '+
                 ' WHERE PRIJAVA_ID IN '+
                       '(SELECT PRIJAVA_ID FROM PRIJAVA '+
                        ' WHERE PRIJAVLJEN='+#39+'D'+#39+' AND OBRAT_ID='+IntToStr(TekociObrat)+
                       ' UNION '+
                       ' SELECT PRIJAVA_ID_ODJ as PRIJAVA_ID FROM PRIJAVA,PRIJAVA_ODJAVA '+
                        ' WHERE PRIJAVA.PRIJAVA_ID = PRIJAVA_ODJAVA.PRIJAVA_ID '+
                          ' AND PRIJAVA.PRIJAVLJEN='+#39+'D'+#39+' AND PRIJAVA.OBRAT_ID='+IntToStr(TekociObrat)+
                       ')', 'dbRecepc');
  except
    SplosnaNapaka('Napaka pri kreiranju tabele PREMESTITEV_SIT!');
  end;


// update premestitev
  try
   (*if MsSql then
      dmSQL.Exec('UPDATE PREMESTITEV SET '+
                        'CENA_SIT = DECODE(VALUTA_ID, '+
                                          '705, CENA_SIT/239.64, '+
                                          '978, DECODE(CENA_SIT, '+
                                                      '0, CENA_VLT, '+
                                                      'DECODE(CENA_VLT, '+
                                                             '0, CENA_SIT, '+
                                                             'CENA_VLT '+
                                                             ') '+
                                                      '), '+
                                          'DECODE(CENA_SIT, '+
                                                 '0, CENA_SIT, '+
                                                 'CENA_SIT/239.64 '+
                                                 ') '+
                                          '), '+
                        'CENA_VLT = DECODE(VALUTA_ID, '+
                                          '705, 0, '+
                                          '978, 0, '+
                                          'CENA_VLT '+
                                          '), '+
                       'VALUTA_ID = DECODE(VALUTA_ID,705,978,VALUTA_ID) '+
                 ' WHERE PRIJAVA_ID IN (SELECT PRIJAVA_ID FROM PRIJAVA WHERE PRIJAVLJEN='+#39+'D'+#39+
                                                                       ' AND OBRAT_ID='+IntToStr(TekociObrat)+')', 'dbRecepc')
    else
      dmSQL.Exec('UPDATE PREMESTITEV SET '+
                        'CENA_SIT = DECODE(VALUTA_ID, '+
                                          '705, CENA_SIT/239.64, '+
                                          '978, DECODE(CENA_SIT, '+
                                                      '0, CENA_VLT, '+
                                                      'DECODE(CENA_VLT, '+
                                                             '0, CENA_SIT, '+
                                                             'CENA_VLT '+
                                                             ') '+
                                                      '), '+
                                          'DECODE(CENA_SIT, '+
                                                 '0, CENA_SIT, '+
                                                 'CENA_SIT/239.64 '+
                                                 ') '+
                                          '), '+
                        'CENA_VLT = DECODE(VALUTA_ID, '+
                                          '705, 0, '+
                                          '978, 0, '+
                                          'CENA_VLT '+
                                          '), '+
                       'VALUTA_ID = DECODE(VALUTA_ID,705,978,VALUTA_ID) '+
                 ' WHERE PRIJAVA_ID IN (SELECT PRIJAVA_ID FROM PRIJAVA WHERE PRIJAVLJEN='+#39+'D'+#39+
                                                                       ' AND OBRAT_ID='+IntToStr(TekociObrat)+')', 'dbRecepc');*)
    if MsSql then
      dmSQL.Exec('UPDATE PREMESTITEV SET '+
                        'CENA_SIT = CASE VALUTA_ID '+
                                   'WHEN 705 THEN 0 '+
                                   'WHEN 978 THEN CASE CENA_SIT '+
                                                 'WHEN 0 THEN CENA_VLT '+
                                                 'ELSE CASE CENA_VLT '+
                                                      'WHEN 0 THEN CENA_SIT '+
                                                      'ELSE CENA_VLT '+
                                                      'END '+
                                                 'END '+
                                   'ELSE CASE CENA_SIT '+
                                        'WHEN 0 THEN CENA_SIT '+
                                        'ELSE CENA_SIT/239.64 '+
                                        'END '+
                                   'END, '+
                        'CENA_VLT = CASE VALUTA_ID '+
                                   'WHEN 705 THEN CASE CENA_SIT '+
					         'WHEN 0 THEN CENA_VLT '+
                                                 'ELSE CENA_SIT '+
                                                 'END '+
                                   'WHEN 978 THEN 0 '+
                                   'ELSE CENA_VLT '+
                                   'END '+
                 ' WHERE PRIJAVA_ID IN '+
                       '(SELECT PRIJAVA_ID FROM PRIJAVA '+
                        ' WHERE PRIJAVLJEN='+#39+'D'+#39+' AND OBRAT_ID='+IntToStr(TekociObrat)+
                       ' UNION '+
                       ' SELECT PRIJAVA_ID_ODJ as PRIJAVA_ID FROM PRIJAVA,PRIJAVA_ODJAVA '+
                        ' WHERE PRIJAVA.PRIJAVA_ID = PRIJAVA_ODJAVA.PRIJAVA_ID '+
                          ' AND PRIJAVA.PRIJAVLJEN='+#39+'D'+#39+' AND PRIJAVA.OBRAT_ID='+IntToStr(TekociObrat)+
                       ')', 'dbRecepc')
    else
      dmSQL.Exec('UPDATE PREMESTITEV SET '+
                        'CENA_SIT = DECODE(VALUTA_ID, '+
                                          '705, 0, '+
                                          '978, DECODE(CENA_SIT, '+
                                                      '0, CENA_VLT, '+
                                                      'DECODE(CENA_VLT, '+
                                                             '0, CENA_SIT, '+
                                                             'CENA_VLT '+
                                                             ') '+
                                                      '), '+
                                          'DECODE(CENA_SIT, '+
                                                 '0, CENA_SIT, '+
                                                 'CENA_SIT/239.64 '+
                                                 ') '+
                                          '), '+
                        'CENA_VLT = DECODE(VALUTA_ID, '+
                                          '705, DECODE(CENA_SIT, '+
					               '0, CENA_VLT, '+
					               'CENA_SIT), '+
                                          '978, 0, '+
                                          'CENA_VLT '+
                                          ') '+
                 ' WHERE PRIJAVA_ID IN '+
                       '(SELECT PRIJAVA_ID FROM PRIJAVA '+
                        ' WHERE PRIJAVLJEN='+#39+'D'+#39+' AND OBRAT_ID='+IntToStr(TekociObrat)+
                       ' UNION '+
                       ' SELECT PRIJAVA_ID_ODJ as PRIJAVA_ID FROM PRIJAVA,PRIJAVA_ODJAVA '+
                        ' WHERE PRIJAVA.PRIJAVA_ID = PRIJAVA_ODJAVA.PRIJAVA_ID '+
                          ' AND PRIJAVA.PRIJAVLJEN='+#39+'D'+#39+' AND PRIJAVA.OBRAT_ID='+IntToStr(TekociObrat)+
                       ')', 'dbRecepc');

    Prem := true;
  except
    SplosnaNapaka('Napaka pri preraèunu tabele PREMESTITEV!');
  end;


//----------- drzava --------------------------------------
// update drzava
  try
    dmSQL.Exec('UPDATE DRZAVA SET VALUTA_ID=978 WHERE VALUTA_ID=705', 'dbRecepc');
    Drz := true;
  except
    SplosnaNapaka('Napaka pri spremembi tabele DRZAVA!');
  end;


//----------- placila --------------------------------------
// update placilo
  try
    dmSQL.Exec('update PLACILO set KNJ_SIFRA='+#39+'SIT'+#39+' where KNJ_SIFRA='+#39+'EUR'+#39, 'dbRecepc');
    Plac := true;
  except
    SplosnaNapaka('Napaka pri spremembi tabele PLACILO!');
  end;


//----------- akontacije --------------------------------------
// arhiv akontacij
  try
    if MsSql then
      dmSQL.Exec('SELECT * INTO RACUNI_PLACILA_SIT FROM RACUNI_PLACILA WHERE RACUN_ID=-1', 'dbRecepc')
    else
      dmSQL.Exec('CREATE TABLE RACUNI_PLACILA_SIT AS SELECT * FROM RACUNI_PLACILA WHERE RACUN_ID=-1', 'dbRecepc');
  except
  end;

  try
    if MsSql then
      dmSQL.Exec('INSERT INTO RACUNI_PLACILA_SIT SELECT * FROM RACUNI_PLACILA '+
                 ' WHERE REZERVACIJA_ID<>0 AND RACUN_ID=0 AND VALUTA_ID=705 '+
                 ' AND OBRAT_ID='+IntToStr(TekociObrat), 'dbRecepc')
    else
      dmSQL.Exec('INSERT INTO RACUNI_PLACILA_SIT SELECT * FROM RACUNI_PLACILA '+
                 ' WHERE REZERVACIJA_ID<>0 AND RACUN_ID=0 AND VALUTA_ID=705 '+
                 ' AND OBRAT_ID='+IntToStr(TekociObrat), 'dbRecepc');
  except
    SplosnaNapaka('Napaka pri kreiranju tabele RACUNI_PLACILA_SIT!');
  end;


// update akontacije
  try
    if MsSql then
      dmSQL.Exec('UPDATE RACUNI_PLACILA SET ZNESEK=ZNESEK/239.64, '+
                                          ' NETO_ZNESEK=NETO_ZNESEK/239.64, '+
                                          ' DEVIZNI_ZNESEK=DEVIZNI_ZNESEK/239.64, '+
                                          ' DEVIZNI_NETO_ZNESEK=DEVIZNI_NETO_ZNESEK/239.64, '+
                                          ' VALUTA_ID=978 '+
                 ' WHERE REZERVACIJA_ID<>0 AND RACUN_ID=0 AND VALUTA_ID=705 '+
                   ' AND OBRAT_ID='+IntToStr(TekociObrat), 'dbRecepc')
    else
      dmSQL.Exec('UPDATE RACUNI_PLACILA SET ZNESEK=DECODE(VALUTA_ID,705,ZNESEK/239.64,ZNESEK), '+
                                          ' NETO_ZNESEK=DECODE(VALUTA_ID,705,NETO_ZNESEK/239.64,NETO_ZNESEK), '+
                                          ' DEVIZNI_ZNESEK=DECODE(VALUTA_ID,705,DEVIZNI_ZNESEK/239.64,DEVIZNI_ZNESEK), '+
                                          ' DEVIZNI_NETO_ZNESEK=DECODE(VALUTA_ID,705,DEVIZNI_NETO_ZNESEK/239.64,DEVIZNI_NETO_ZNESEK), '+
                                          ' VALUTA_ID=DECODE(VALUTA_ID,705,978,VALUTA_ID) '+
                 ' WHERE REZERVACIJA_ID<>0 AND RACUN_ID=0 AND VALUTA_ID=705 '+
                   ' AND OBRAT_ID='+IntToStr(TekociObrat), 'dbRecepc');

    Av := true;
  except
    SplosnaNapaka('Napaka pri preraèunu tabele RACUNI_PLACILA!');
  end;


//----------- storitve rezervacij --------------------------------------
// arhiv storitve rezervacij
  try
    if MsSql then
      dmSQL.Exec('SELECT * INTO REZERV_STORITVE_SIT FROM REZERV_STORITVE WHERE REZERVACIJA_ID=-1', 'dbRecepc')
    else
      dmSQL.Exec('CREATE TABLE REZERV_STORITVE_SIT AS SELECT * FROM REZERV_STORITVE WHERE REZERVACIJA_ID=-1', 'dbRecepc');
  except
  end;

  try
    if MsSql then
      dmSQL.Exec('INSERT INTO REZERV_STORITVE_SIT SELECT * FROM REZERV_STORITVE '+
                 ' WHERE VALUTA_ID=705 AND CAST(REZERVACIJA_ID AS VARCHAR)+'+#39+'-'+#39+'+CAST(DOLOCILO_ID AS VARCHAR) IN '+
                 ' (SELECT CAST(REZERVACIJA_ID AS VARCHAR)+'+#39+'-'+#39+'+CAST(DOLOCILO_ID AS VARCHAR) '+
                  ' FROM REZERV_DOLOCILA '+
                  ' WHERE ISNULL(STATUS,'+#39+' '+#39+')<>'+#39+'S'+#39+
                    ' AND DATUM_ZAC>='+FormatSQLDate(DatumDo)+
                    ' AND OBRAT_ID='+IntToStr(TekociObrat)+')', 'dbRecepc')
    else
      dmSQL.Exec('INSERT INTO REZERV_STORITVE_SIT SELECT * FROM REZERV_STORITVE '+
                 ' WHERE VALUTA_ID=705 AND REZERVACIJA_ID||'+#39+'-'+#39+'||DOLOCILO_ID IN '+
                 ' (SELECT REZERVACIJA_ID||'+#39+'-'+#39+'||DOLOCILO_ID '+
                  ' FROM REZERV_DOLOCILA '+
                  ' WHERE NVL(STATUS,'+#39+' '+#39+')<>'+#39+'S'+#39+
                    ' AND DATUM_ZAC>='+FormatSQLDate(DatumDo)+
                    ' AND OBRAT_ID='+IntToStr(TekociObrat)+')', 'dbRecepc');
  except
    SplosnaNapaka('Napaka pri kreiranju tabele REZERV_STORITVE_SIT!');
  end;


// update storitve rezervacij
  try
    if MsSql then
      dmSQL.Exec('UPDATE REZERV_STORITVE SET CENA=CENA/239.64, '+
                                           ' VALUTA_ID=978 '+
                 ' WHERE VALUTA_ID=705 AND CAST(REZERVACIJA_ID AS VARCHAR)+'+#39+'-'+#39+'+CAST(DOLOCILO_ID AS VARCHAR) IN '+
                 ' (SELECT CAST(REZERVACIJA_ID AS VARCHAR)+'+#39+'-'+#39+'+CAST(DOLOCILO_ID AS VARCHAR) '+
                  ' FROM REZERV_DOLOCILA '+
                  ' WHERE ISNULL(STATUS,'+#39+' '+#39+')<>'+#39+'S'+#39+
                    ' AND DATUM_ZAC>='+FormatSQLDate(DatumDo)+
                    ' AND OBRAT_ID='+IntToStr(TekociObrat)+')', 'dbRecepc')
    else
      dmSQL.Exec('UPDATE REZERV_STORITVE SET CENA=DECODE(VALUTA_ID,705,CENA/239.64,CENA), '+
                                           ' VALUTA_ID=DECODE(VALUTA_ID,705,978,VALUTA_ID) '+
                 ' WHERE VALUTA_ID=705 AND REZERVACIJA_ID||'+#39+'-'+#39+'||DOLOCILO_ID IN '+
                 ' (SELECT REZERVACIJA_ID||'+#39+'-'+#39+'||DOLOCILO_ID '+
                  ' FROM REZERV_DOLOCILA '+
                  ' WHERE NVL(STATUS,'+#39+' '+#39+')<>'+#39+'S'+#39+
                    ' AND DATUM_ZAC>='+FormatSQLDate(DatumDo)+
                    ' AND OBRAT_ID='+IntToStr(TekociObrat)+')', 'dbRecepc');

    Rez := true;
  except
    SplosnaNapaka('Napaka pri preraèunu tabele REZERV_STORITVE!');
  end;

//----------- rezervacije avans --------------------------------------
// arhiv rezervacij
  try
    if MsSql then
      dmSQL.Exec('SELECT * INTO REZERVACIJA_SIT FROM REZERVACIJA WHERE REZERVACIJA_ID=-1', 'dbRecepc')
    else
      dmSQL.Exec('CREATE TABLE REZERVACIJA_SIT AS SELECT * FROM REZERVACIJA WHERE REZERVACIJA_ID=-1', 'dbRecepc');
  except
  end;

  try
    if MsSql then
      dmSQL.Exec('INSERT INTO REZERVACIJA_SIT SELECT * FROM REZERVACIJA '+
                 ' WHERE ZNES_AVANS is not null AND ZNES_AVANS>=1000 AND REZERVACIJA_ID IN '+
                 ' (SELECT DISTINCT REZERVACIJA_ID '+
                  ' FROM REZERV_DOLOCILA '+
                  ' WHERE ISNULL(STATUS,'+#39+' '+#39+')<>'+#39+'S'+#39+
                    ' AND DATUM_ZAC>='+FormatSQLDate(DatumDo)+
                    ' AND OBRAT_ID='+IntToStr(TekociObrat)+')', 'dbRecepc')
    else
      dmSQL.Exec('INSERT INTO REZERVACIJA_SIT SELECT * FROM REZERVACIJA '+
                 ' WHERE ZNES_AVANS is not null AND ZNES_AVANS>=1000 AND REZERVACIJA_ID IN '+
                 ' (SELECT DISTINCT REZERVACIJA_ID '+
                  ' FROM REZERV_DOLOCILA '+
                  ' WHERE NVL(STATUS,'+#39+' '+#39+')<>'+#39+'S'+#39+
                    ' AND DATUM_ZAC>='+FormatSQLDate(DatumDo)+
                    ' AND OBRAT_ID='+IntToStr(TekociObrat)+')', 'dbRecepc');
  except
    SplosnaNapaka('Napaka pri kreiranju tabele REZERVACIJA_SIT!');
  end;


// update rezervacij
  try
    if MsSql then
      dmSQL.Exec('UPDATE REZERVACIJA SET ZNES_AVANS=ZNES_AVANS/239.64 '+
                 ' WHERE ZNES_AVANS is not null AND ZNES_AVANS>=1000 AND REZERVACIJA_ID IN '+
                 ' (SELECT DISTINCT REZERVACIJA_ID '+
                  ' FROM REZERV_DOLOCILA '+
                  ' WHERE ISNULL(STATUS,'+#39+' '+#39+')<>'+#39+'S'+#39+
                    ' AND DATUM_ZAC>='+FormatSQLDate(DatumDo)+
                    ' AND OBRAT_ID='+IntToStr(TekociObrat)+')', 'dbRecepc')
    else
      dmSQL.Exec('UPDATE REZERVACIJA SET ZNES_AVANS=ZNES_AVANS/239.64 '+
                 ' WHERE ZNES_AVANS is not null AND ZNES_AVANS>=1000 AND REZERVACIJA_ID IN '+
                 ' (SELECT DISTINCT REZERVACIJA_ID '+
                  ' FROM REZERV_DOLOCILA '+
                  ' WHERE NVL(STATUS,'+#39+' '+#39+')<>'+#39+'S'+#39+
                    ' AND DATUM_ZAC>='+FormatSQLDate(DatumDo)+
                    ' AND OBRAT_ID='+IntToStr(TekociObrat)+')', 'dbRecepc');

    RezAv := true;
  except
    SplosnaNapaka('Napaka pri preraèunu tabele REZERVACIJA!');
  end;


  if Prem AND Drz AND Plac AND Av AND Rez AND RezAv then begin
    MessageDlg('Prehod v evro je uspešno zakljuèen !',mtInformation,[mbOk],0);
  end

  else begin
    if Prem then
      SplosnaNapaka('Postopek preraèuna podatkov pri gostih je uspešno zakljuèen.!'+#13+
                    'Do napake je prišno na podroèju rezervacij. O napaki obvestite ros!'+#13+
                    'Z delov v programu lahko kljub temu nadaljujete!')
    else
      SplosnaNapaka('PRI PRIPRAVI PODATKOV ZA PREHOD V EVRO JE PRIŠLO DO NAPAKE!'+#13+#13+
                    'Nadaljno delo v programu ne bo pravilno. O NAPAKI OBVESTITE ROS!');
  end;


//--------------------------------------------------------------------

end;

procedure TdmObracun.sqlPrometTG_TPCalcFields(DataSet: TDataSet);
begin
  sqlPrometTG_TP['ZnesekRac'] := sqlPrometTG_TPPROMET.AsFloat - sqlPrometTG_TPPOPUST.AsFloat;

  if (sqlPrometTG_TPPROMET.AsFloat-sqlPrometTG_TPPROMET_T.AsFloat) <> 0 then
    sqlPrometTG_TP['ProcPop'] := sqlPrometTG_TPPOPUST.AsFloat * 100 /
                                (sqlPrometTG_TPPROMET.AsFloat-sqlPrometTG_TPPROMET_T.AsFloat)
  else
    sqlPrometTG_TP['ProcPop'] := 0;


  if sqlPrometTG_TPNOCITVE.AsInteger <> 0 then
    sqlPrometTG_TP['PovpProm'] := (sqlPrometTG_TPZnesekRac.AsFloat-sqlPrometTG_TPPROMET_T.AsFloat)
                                 / sqlPrometTG_TPNOCITVE.AsInteger
  else
    sqlPrometTG_TP['PovpProm'] := 0;
end;

end.
