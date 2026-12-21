unit DataListe;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, Wwdatsrc, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmListe = class(TDataModule)
    dsPrijave: TwwDataSource;
    dsPrijave_obr: TDataSource;
    dsRezerv_doloc: TDataSource;
    dsProstor_L: TDataSource;
    tblSQL_gibanje: TFDQuery;
    tblSQL_PrijaveABC: TFDQuery;
    dsSQL_PrijaveABC: TDataSource;
    dsSqlInverti: TwwDataSource;
    sqlInverti: TFDQuery;
    sqlInvertiOBRAT_ID: TFloatField;
    sqlInvertiDATUM: TDateTimeField;
    sqlInvertiTIP_PROSTOR_ID: TFloatField;
    sqlInvertiNAZIVTIPA: TStringField;
    SqlAvansRezerv: TFDQuery;
    tblSQL_Odhodi: TFDQuery;
    dsSQL_Odhodi: TDataSource;
    tblSQL_OdhodiPRIJAVA_ID: TFloatField;
    tblSQL_OdhodiNAZIV: TStringField;
    tblSQL_OdhodiPROSTOR_ID: TFloatField;
    tblSQL_OdhodiOZNAKA: TStringField;
    tblSQL_OdhodiNAZIV_1: TStringField;
    tblSQL_OdhodiDAT_PRI: TDateTimeField;
    tblSQL_OdhodiDAT_ODH: TDateTimeField;
    tblSQL_OdhodiTIP_OBROK_O: TStringField;
    tblSQL_OdhodiPRIJAVLJEN: TStringField;
    tblSQL_OdhodiVmesnoPlacilo: TStringField;
    tblSQL_OdhodiDatumPrih: TDateTimeField;
    SQL_Racuni: TFDQuery;
    SQL_Racuni_prij: TFDQuery;
    tblSQL_OdhodiZnes_posamicnih: TFloatField;
    SQL_Posamicne_prij: TFDQuery;
    tblSQL_gibanjePRIJAVA_ID: TFloatField;
    tblSQL_gibanjeSTORITEV_ID: TFloatField;
    sqlPrijave_obr_Z: TFDQuery;
    dsSqlPrijave_obr_Z: TDataSource;
    sqlPrijave_obr_K: TFDQuery;
    dsSqlPrijave_obr_K: TDataSource;
    sqlPrijave_obr_V: TFDQuery;
    dsSqlPrijave_obr_V: TDataSource;
    sqlRezerv_doloc: TFDQuery;
    sqlRezerv_dolocREZERVACIJA_ID: TFloatField;
    sqlRezerv_dolocDOLOCILO_ID: TFloatField;
    sqlRezerv_dolocNAZIV_OSEBA: TStringField;
    sqlRezerv_dolocDATUM_ZAC: TDateTimeField;
    sqlRezerv_dolocDATUM_KON: TDateTimeField;
    sqlRezerv_dolocPARTNER_ID: TFloatField;
    sqlRezerv_dolocTIP_PROSTORA: TFloatField;
    sqlRezerv_dolocTIP_GOST_ID: TFloatField;
    sqlRezerv_dolocKOLIKO_SOB: TFloatField;
    sqlRezerv_dolocKOLIKO_OSEB: TFloatField;
    sqlRezerv_dolocKORISTI_OSEB: TFloatField;
    sqlRezerv_dolocTIP_OBROK_P: TStringField;
    sqlRezerv_dolocTIP_OBROK_O: TStringField;
    sqlRezerv_dolocSTATUS: TStringField;
    sqlRezerv_dolocOPOMBA: TStringField;
    sqlRezerv_dolocSif_OsnStoritev: TIntegerField;
    sqlRezerv_dolocOsnovnaStoritev: TStringField;
    sqlRezerv_dolocFizicnaSoba: TStringField;
    sqlRezerv_dolocZnesekAvansa: TFloatField;
    sqlRezerv_dolocIMESKUPINE: TStringField;
    sqlRezerv_dolocNAZIVTIPPROSTOR: TStringField;
    sqlRezerv_stor: TFDQuery;
    sqlRezerv_storVRSTA_STORITVE: TFloatField;
    sqlRezerv_storSTORITEV_ID: TFloatField;
    sqlRezerv_sobe: TFDQuery;
    sqlRezerv_sobePROSTOR_ID: TFloatField;
    sqlAktivRez: TFDQuery;
    dsAktivRez: TDataSource;
    sqlAktivRezREZERVACIJA_ID: TFloatField;
    sqlAktivRezDOLOCILO_ID: TFloatField;
    sqlAktivRezNAZIV_OSEBA: TStringField;
    sqlAktivRezPARTNER_ID: TFloatField;
    sqlAktivRezSTATUS: TStringField;
    sqlAktivRezSTATUS_1: TStringField;
    sqlAktivRezDATUM_ZAC: TDateTimeField;
    sqlAktivRezDATUM_KON: TDateTimeField;
    sqlAktivRezTIP_PROSTORA: TFloatField;
    sqlAktivRezIMESKUPINE: TStringField;
    sqlAktivRezNAZIVTIPPROSTOR: TStringField;
    sqlAktivRezKOLIKO_SOB: TFloatField;
    sqlAktivRezKOLIKO_OSEB: TFloatField;
    sqlAktivRezKORISTI_OSEB: TFloatField;
    sqlPopustGosta: TFDQuery;
    sqlPopustGostaPOPUST_ID: TFloatField;
    sqlPopustGostaPOPUST_ODS: TFloatField;
    sqlPrijave_obr_ZSTORITEV_ID_Z: TFloatField;
    sqlPrijave_obr_ZNAZIV: TStringField;
    sqlPrijave_obr_ZKOLICINA: TFloatField;
    sqlPrijave_obr_KSTORITEV_ID_K: TFloatField;
    sqlPrijave_obr_KNAZIV: TStringField;
    sqlPrijave_obr_KKOLICINA: TFloatField;
    sqlPrijave_obr_VSTORITEV_ID_V: TFloatField;
    sqlPrijave_obr_VNAZIV: TStringField;
    sqlPrijave_obr_VKOLICINA: TFloatField;
    SQL_Posamicne_prijVREDNOST: TFloatField;
    SqlAvansRezervZNESEK: TFloatField;
    sqlOdhodi_rez: TFDQuery;
    dsOdhodi_rez: TDataSource;
    sqlOdhodi_rezODHOD: TDateTimeField;
    sqlOdhodi_rezTIP: TFloatField;
    sqlOdhodi_rezNAZIV: TStringField;
    sqlOdhodi_rezOZNAKA: TStringField;
    sqlOdhodi_rezOSEB: TFloatField;
    sqlOdhodi_rezSOB: TFloatField;
    tblPrijave: TFDQuery;
    tblPrijaveOBRAT_ID: TFloatField;
    tblPrijavePRIJAVA_ID: TFloatField;
    tblPrijaveGOST_ID: TFloatField;
    tblPrijaveDAT_PRI: TDateTimeField;
    tblPrijaveDAT_ODH: TDateTimeField;
    tblPrijaveDatumPrihoda: TDateField;
    tblPrijavePriimek_G: TStringField;
    tblPrijaveIme_G: TStringField;
    tblSQL_PrijaveABCPRIJAVA_ID: TFloatField;
    tblSQL_PrijaveABCIMEGOSTA: TStringField;
    tblSQL_PrijaveABCPROSTOR_ID: TFloatField;
    tblSQL_PrijaveABCSTORITEV: TStringField;
    tblSQL_PrijaveABCOZNAKA: TStringField;
    tblSQL_PrijaveABCSKUPINA: TStringField;
    tblSQL_PrijaveABCDAT_PRI: TDateTimeField;
    tblSQL_PrijaveABCDAT_ODH: TDateTimeField;
    tblSQL_PrijaveABCTIPGOSTA: TStringField;
    tblSQL_PrijaveABCOBRAT: TStringField;
    tblSQL_PrijaveABCOBRAT_ID: TFloatField;
    sqlPrispeli: TFDQuery;
    dsPrispeli: TDataSource;
    sqlPrispeliPRIJAVA_ID: TFloatField;
    sqlPrispeliIMEGOSTA: TStringField;
    sqlPrispeliPROSTOR_ID: TFloatField;
    sqlPrispeliSTORITEV: TStringField;
    sqlPrispeliOZNAKA: TStringField;
    sqlPrispeliSKUPINA: TStringField;
    sqlPrispeliDAT_PRI: TDateTimeField;
    sqlPrispeliDAT_ODH: TDateTimeField;
    sqlPrispeliTIP_OBROK_P: TStringField;
    sqlPrispeliTIPGOSTA: TStringField;
    SqlAvansRezervDOLOCILO: TFloatField;
    tblSQL_PrijaveABCDAT_ROJSTVA: TDateTimeField;
    tblPrijaveDRZAVAGOSTA: TStringField;
    tblPrijaveIMEGOSTA: TStringField;
    tblPrijaveDATUMROJSTVA: TDateTimeField;
    tblPrijave_obr: TFDQuery;
    tblPrijave_obrOBRAT_ID: TFloatField;
    tblPrijave_obrDATUM: TDateTimeField;
    tblPrijave_obrPRIJAVA_ID: TFloatField;
    tblPrijave_obrPROSTOR_ID: TFloatField;
    tblPrijave_obrKOLICINA_Z: TFloatField;
    tblPrijave_obrKOLICINA_K: TFloatField;
    tblPrijave_obrKOLICINA_V: TFloatField;
    tblPrijave_obrSTORITEV_ID_Z: TFloatField;
    tblPrijave_obrSTORITEV_ID_K: TFloatField;
    tblPrijave_obrSTORITEV_ID_V: TFloatField;
    tblPrijave_obrImeGosta: TStringField;
    tblPrijave_obrDatumPrih: TDateTimeField;
    tblPrijave_obrDatumOdh: TDateTimeField;
    tblPrijave_obrRojstniDan: TStringField;
    tblPrijave_obrJeOtrok: TStringField;
    tblPrijave_obrDrzava: TStringField;
    tblSQL_PrijaveABCPRIJAVLJEN: TStringField;
    sqlPrispeliVALUTA: TStringField;
    tblSQL_OdhodiREZERVACIJA_ID: TFloatField;
    sqlPrispeliREZERVACIJA_ID: TFloatField;
    sqlRezerv_storPOGODBA_ID: TFloatField;
    sqlRezerv_storVALUTA_ID: TFloatField;
    sqlRezerv_dolocPogodbaID: TIntegerField;
    sqlRezerv_dolocValutaID: TIntegerField;
    sqlRezerv_dolocOznakaValute: TStringField;
    sqlPrispeliSKUPINA_ID: TFloatField;
    tblPrijave_obrRestavracija: TStringField;
    tblSQL_PrijaveABCSTATUS: TStringField;
    sqlPrispeliCENASTOR: TFloatField;
    sqlPrispeliPOGODBA_ID: TFloatField;
    sqlPrispeliCena: TStringField;
    tblProstor_L: TFDQuery;
    tblProstor_LImeGosta: TStringField;
    tblProstor_LOznaka: TStringField;
    tblProstor_LStatus: TStringField;
    tblProstor_LProsta: TBooleanField;
    tblProstor_LZasedenaDo: TDateField;
    tblProstor_LNazivTipa: TStringField;
    tblProstor_LOpisKapacit: TStringField;
    tblProstor_LOdhod: TBooleanField;
    tblProstor_LRezerviranaOd: TDateTimeField;
    tblProstor_LRezerviranaDo: TDateTimeField;
    tblProstor_LRezerviranaIme: TStringField;
    sqlFizSobe: TFDQuery;
    sqlFizSobePROSTOR_ID: TFloatField;
    sqlFizSobeDATUM_ZAC: TDateTimeField;
    sqlFizSobeDATUM_KON: TDateTimeField;
    sqlFizSobeNAZIV_DOL: TStringField;
    sqlFizSobeNAZIV_SOB: TStringField;
    tblProstor_LPROSTOR_ID: TFloatField;
    tblProstor_LTIP_PROSTOR_ID: TFloatField;
    tblProstor_LRAJON: TStringField;
    tblProstor_LSTATUS_PROSTOR: TFloatField;
    tblProstor_LZASEDENA: TFloatField;
    tblProstor_LOBRAT_ID: TFloatField;
    sqlNapovedKuh: TFDQuery;
    dsNapovedKuh: TDataSource;
    sqlNapovedKuhDATUM: TDateTimeField;
    sqlNapovedKuhDRZAVA_ID: TFloatField;
    sqlNapovedKuhOZNAKA: TStringField;
    sqlNapovedKuhKOLICINA_Z: TFloatField;
    sqlNapovedKuhKOLICINA_K: TFloatField;
    sqlNapovedKuhKOLICINA_V: TFloatField;
    sqlNapovedKuhNAZIV: TStringField;
    sqlNapovedKuhOSEB: TFloatField;
    sqlNapovedKuh_dan: TFDQuery;
    sqlNapovedKuh_danDATUM: TDateTimeField;
    sqlNapovedKuh_danDRZAVA_ID: TFloatField;
    sqlNapovedKuh_danOZNAKA: TStringField;
    sqlNapovedKuh_danNAZIV: TStringField;
    sqlNapovedKuh_danOSEB: TFloatField;
    sqlNapovedKuh_danKOLICINA_Z: TFloatField;
    sqlNapovedKuh_danKOLICINA_K: TFloatField;
    sqlNapovedKuh_danKOLICINA_V: TFloatField;
    SQL_PosMSSQL_prij: TFDQuery;
    sqlNapMSSQLKuh: TFDQuery;
    sqlNapMSSQLKuh_dan: TFDQuery;
    DateTimeField1: TDateTimeField;
    FloatField1: TFloatField;
    StringField1: TStringField;
    StringField2: TStringField;
    FloatField2: TFloatField;
    FloatField3: TFloatField;
    FloatField4: TFloatField;
    FloatField5: TFloatField;
    sqlRezerv_storCENA: TFloatField;
    sqlRezerv_storCENIK_AI: TFloatField;
    sqlRezerv_dolocCena: TFloatField;
    sqlRezerv_dolocCenik_ai: TIntegerField;
    tblSQL_gibanjePRIJAVLJEN: TStringField;
    sqlAktivRezZnesekAvansa: TFloatField;
    sqlPremVnaprej: TFDQuery;
    sqlPremVnaprejPROSTOR_ID: TFloatField;
    sqlPremVnaprejDAT_ZAC: TDateTimeField;
    sqlPremVnaprejDAT_KON: TDateTimeField;
    sqlPremVnaprejPRIJAVA_ID: TFloatField;
    tblSQL_PrijaveABCJE_OTROK: TFloatField;
    tblSQL_PrijaveABCSPOL: TStringField;
    tblPrijavePRIIMEK: TStringField;
    tblPrijaveIME: TStringField;
    tblSQL_PrijaveABCCENASTOR: TFloatField;
    tblSQL_PrijaveABCVALUTA: TStringField;
    sqlNapovedKuh_danKOLICINA_Z_D: TFloatField;
    sqlNapovedKuh_danKOLICINA_K_D: TFloatField;
    sqlNapovedKuh_danKOLICINA_V_D: TFloatField;
    sqlNapovedKuh_danKOLICINA_Z_F: TFloatField;
    sqlNapovedKuh_danKOLICINA_K_F: TFloatField;
    sqlNapovedKuh_danKOLICINA_V_F: TFloatField;
    sqlNapovedKuhKOLICINA_Z_D: TFloatField;
    sqlNapovedKuhKOLICINA_K_D: TFloatField;
    sqlNapovedKuhKOLICINA_V_D: TFloatField;
    sqlNapovedKuhKOLICINA_Z_F: TFloatField;
    sqlNapovedKuhKOLICINA_K_F: TFloatField;
    sqlNapovedKuhKOLICINA_V_F: TFloatField;
    tblPrijave_obrDIETA: TStringField;
    tblPrijave_obrFLAMBE: TStringField;
    tblPrijave_obrDietaOpis: TStringField;
    tblSQL_gibanjeDAT_KON: TDateTimeField;
    sqlRezerv_dolocAktivnih_sob: TIntegerField;
    sqlRezerv_dolocAktivnih_oseb: TIntegerField;
    sqlRezerv_dolocTIP_PROGRAM_ID: TFloatField;
    sqlPrispeliOBROKI: TStringField;
    sqlPrispeliPostrezba: TStringField;
    sqlBlokSobe: TFDQuery;
    sqlBlokSobePROSTOR_ID: TFloatField;
    sqlBlokSobeDATUM_ZAC: TDateTimeField;
    sqlBlokSobeDATUM_KON: TDateTimeField;
    sqlBlokSobeNAZIV_OSEBA: TStringField;
    tblSQL_OdhodiTIP_PROSTOR_ID: TFloatField;
    sqlPrispeliTIP_PROSTOR_ID: TFloatField;
    tblSQL_PrijaveABCOPOMBA: TStringField;
    tblSQL_PrijaveABCTelefon: TIntegerField;
    tblProstor_LDatumRojstva: TDateTimeField;
    tblProstor_LLetoRojstva: TStringField;
    sqlInvertiKAPACITETA: TFloatField;
    sqlInvertiZ_S: TFloatField;
    sqlInvertiZ_M: TFloatField;
    sqlInvertiZ_Z: TFloatField;
    sqlInvertiP_S: TFloatField;
    sqlInvertiP_M: TFloatField;
    sqlInvertiP_Z: TFloatField;
    sqlInvertiR_S: TFloatField;
    sqlInvertiR_M: TFloatField;
    sqlInvertiR_Z: TFloatField;
    sqlInvertiStZasedeno: TStringField;
    sqlInvertiStPotrjeno: TStringField;
    sqlInvertiStZas_rez: TStringField;
    sqlInvertiStRezervirano: TStringField;
    sqlInvertiStProsto: TStringField;
    sqlInvertiF_S: TFloatField;
    sqlInvertiF_M: TFloatField;
    sqlInvertiF_Z: TFloatField;
    tblSQL_PrijaveABCTIPPROGRAMA: TStringField;
    sqlRezerv_dolocPromet: TFloatField;
    sqlRezerv_storOBLIKA_STORITVE: TFloatField;
    sqlRezerv_storKOLICINA: TFloatField;
    sqlOdhodi_rezOpis: TStringField;
    sqlInvertiKAPACITETA_L: TFloatField;
    sqlInvertiZ: TFloatField;
    sqlInvertiZAKUP: TIntegerField;
    sqlRezerv_dolocPOGODBA_ID: TFloatField;
    sqlPrispeliPOPUST_ODS: TFloatField;
    sqlPrispeliProcentPop: TStringField;
    tblPrijaveSOBAGOSTA: TFloatField;
    tblProstor_LK_N: TFloatField;
    sqlRezerv_dolocOZNAKA: TStringField;
    sqlRezerv_dolocOSEBA_ID: TFloatField;
    sqlRezerv_dolocNazivOsebe: TStringField;
    sqlRezerv_dolocALI_ZASEDA_LEZ: TStringField;
    tblPrijaveKRAJ_ROJSTVA: TStringField;
    tblPrijaveKrajRojstva: TStringField;
    tblPrijave_obrNAZIV_Z: TStringField;
    tblPrijave_obrNAZIV_K: TStringField;
    tblPrijave_obrNAZIV_V: TStringField;
    SqlP_obr_MSSQL: TFDQuery;
    tblPrijave_obrDIETA_ID: TFloatField;
    sqlDiete: TFDQuery;
    sqlDieteDIETA_ID: TFloatField;
    sqlDieteNAZIV: TStringField;
    sqlDieteKOLICINA_Z: TFloatField;
    sqlDieteKOLICINA_K: TFloatField;
    sqlDieteKOLICINA_V: TFloatField;
    sqlRezerv_dolocSTATUS_R: TStringField;
    sqlRezerv_dolocStat_Rez: TStringField;
    sql_Obr_vse_sobe: TFDQuery;
    tblProstor_LOPIS_LEGE: TStringField;
    tblPrijave_obrPostrezba: TStringField;
    tblSQL_OdhodiOBROKI: TStringField;
    tblSQL_OdhodiPostrezba: TStringField;
    sqlRezerv_dolocSTATUS_GOSTA: TStringField;
    sqlRezerv_dolocOpisStatG: TStringField;
    tblPrijave_obrStatus: TStringField;
    tblProstor_LREZERVIRANA: TFloatField;
    sqlRezerv_dolocOpisPogodbe: TStringField;
    sqlRezerv_dolocNAZIV_TG: TStringField;
    sqlRezerv_dolocNAZAV_TP: TStringField;
    tblPrijave_obrJeOtrokOpis: TStringField;
    tblPrijave_obrProcent: TFloatField;
    sqlPrispeliDAT_ROJSTVA: TDateTimeField;
    sqlPrispeliAstro_simbol: TStringField;
    sqlHoroskop: TFDQuery;
    sqlHoroskopSIMBOL: TStringField;
    sqlPrispeliPlacilo: TStringField;
    tblSQL_OdhodiN_STORITEV: TStringField;
    sqlRezerv_dolocNAR_PARTNER_ID: TFloatField;
    sqlRezerv_dolocPlacnik: TStringField;
    sqlRezerv_dolocKOLIKO_OTROK: TFloatField;
    sqlRezerv_dolocAktivnih_otrok: TIntegerField;
    SaveExcel: TSaveDialog;
    SQL_Posamicne_prijVALUTA_ID: TFloatField;
    tblPrijave_obrTIP_PROSTOR_ID: TFloatField;
    tblProstor_LOpomba: TStringField;
    sqlPrispeliTIPPROGRAMA: TStringField;
    sqlRezerv_dolocTIP_PK_ID: TFloatField;
    sqlRezerv_dolocNAZIV_PK: TStringField;
    tblPrijave_obrSkupina: TStringField;
    sqlInvertiSORT_ID: TFloatField;
    sqlPrispeliCenik: TStringField;
    tblSQL_PrijaveABCCenik: TStringField;
    tblSQL_PrijaveABCPOGODBA_ID: TFloatField;
    sqlRezerv_dolocGOST_ID: TFloatField;
    sqlRezerv_dolocInfo: TStringField;
    sqlDieteKOLICINA: TFloatField;
    sqlPrispeliGOST_ID: TFloatField;
    sqlRezerv_dolocSteviloOseb: TStringField;
    sqlRezerv_dolocOPOMBA1: TStringField;
    sqlPrispeliEMAIL: TStringField;
    sqlRezerv_dolocKOLIKO_OTROK_1: TFloatField;
    sqlRezerv_dolocPOPUST_PROC_1: TFloatField;
    sqlRezerv_dolocKOLIKO_OTROK_2: TFloatField;
    sqlRezerv_dolocPOPUST_PROC_2: TFloatField;
    sqlRezerv_dolocKOLIKO_OTROK_3: TFloatField;
    sqlRezerv_dolocPOPUST_PROC_3: TFloatField;
    sqlRezerv_storCENA_NA_SOBO: TFloatField;
    sqlRezerv_storCENA_DAN: TFloatField;
    tblSQL_PrijaveABCPRIPADNOST: TStringField;
    sqlPrispeliDOLOCILO: TFloatField;
    sqlRezerv_pop: TFDQuery;
    sqlRezerv_popREZERVACIJA_ID: TFloatField;
    sqlRezerv_popPOPUST: TFloatField;
    tblSQL_PrijaveABCCRM: TFloatField;
    tblSQL_PrijaveABCNIVO_CLANSTVA: TFloatField;
    tblSQL_PrijaveABCSTATUS_CRM: TStringField;
    sqlRezerv_dolocJeCRM: TIntegerField;
    tblProstor_LSTATUS_N: TFloatField;
    tblProstor_LDAT_NEUPORAB_OD: TDateTimeField;
    tblProstor_LDAT_NEUPORAB_DO: TDateTimeField;
    tblProstor_LOPOMBA_N: TStringField;
    sqlPrispeliNosilec: TStringField;
    tblPrijaveErr: TIntegerField;
    sqlPrijave_obr_VCENA: TFloatField;
    sqlPrijave_obr_KCENA: TFloatField;
    sqlPrispeliSTATUS: TStringField;
    sqlPrispeliPRODAJNIKANAL: TStringField;
    sqlNapovedKuhSKUPINA: TStringField;
    sqlNapovedKuhPRIHOD: TDateTimeField;
    sqlNapovedKuhODHOD: TDateTimeField;
    tblSQL_PrijaveABCKK: TStringField;
    sqlRezerv_dolocAKONTACIJA: TFloatField;
    sqlNapovedKuhKOLICINA_Z_O: TFloatField;
    sqlNapovedKuhKOLICINA_K_O: TFloatField;
    sqlNapovedKuhKOLICINA_V_O: TFloatField;
    sqlPrispeliGOSTITELJ: TStringField;
    sqlRezerv_dolocOPOMBA2: TStringField;
    sqlRezerv_dolocOPOMBA_R: TStringField;
    sqlRezerv_dolocStBivanj: TIntegerField;
    tblPrijave_obrDAT_ROJSTVA: TDateTimeField;
    sqlRezerv_sobeSTATUS_PROSTOR: TFloatField;
    sqlRezerv_dolocOBRAT_ID: TFloatField;
    sqlRezerv_dolocStatusSoba: TIntegerField;
    sqlRezerv_dolocOBRAT: TStringField;
    sqlInvertiPON: TFloatField;
    sqlInvertiPONUDBE: TIntegerField;
    tblSQL_PrijaveABCREZERVACIJA: TFloatField;
    tblSQL_PrijaveABCPOGODBA: TFloatField;
    tblSQL_PrijaveABCOPIS_POG: TStringField;
    tblSQL_PrijaveABCNOSILEC: TStringField;
    tblSQL_PrijaveABCPOMEMBNOST: TStringField;
    sqlPrispeliStatusG: TStringField;
    sqlPrispeliCRM: TFloatField;
    sqlPrispeliNIVO_CLANSTVA: TFloatField;
    sqlPrispeliTIP_STALNOSTI_ID: TFloatField;
    tblPrijave_obrStatusG: TStringField;
    tblPrijave_obrPOMEMBNOST: TStringField;
    sqlRezerv_dolocPROMO_KODA: TStringField;
    sqlRezerv_dolocNAS_ULICA: TStringField;
    sqlRezerv_dolocPOSTA_ID: TStringField;
    sqlRezerv_dolocNAS_POSTA: TStringField;
    sqlRezerv_dolocTEL: TStringField;
    sqlRezerv_dolocTEL_GSM: TStringField;
    sqlRezerv_dolocOPOMBA_G: TStringField;
    sqlRezerv_dolocOPOMBA_Z: TStringField;
    sqlRezerv_dolocOPOMBA_Z2: TStringField;
    sqlRezerv_dolocRELACIJA: TStringField;
    sqlRezerv_dolocPREVOZ: TFloatField;
    sqlInvertiB: TFloatField;
    sqlInvertiBLOKIRANE: TIntegerField;
    sqlRezerv_doloc_old: TFDQuery;
    sqlRezerv_dolocNAZIV_CENIKA: TStringField;
    sqlRezerv_dolocNAZIV_STORITVE: TStringField;
    tblSQL_PrijaveABCREGTABLICA: TStringField;
    procedure tblPrijave_XCalcFields(DataSet: TDataSet);
    procedure tblPrijave_obrCalcFields(DataSet: TDataSet);
    procedure tblSQL_OdhodiCalcFields(DataSet: TDataSet);
    procedure sqlRezerv_dolocCalcFields(DataSet: TDataSet);
    procedure dmListeCreate(Sender: TObject);
    procedure tblPrijave_XFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure tblPrijaveCalcFields(DataSet: TDataSet);
    procedure tblSQL_PrijaveABCFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure sqlPrispeliCalcFields(DataSet: TDataSet);
    procedure tblProstor_LCalcFields(DataSet: TDataSet);
    procedure sqlAktivRezCalcFields(DataSet: TDataSet);
    procedure tblSQL_PrijaveABCCalcFields(DataSet: TDataSet);
    procedure sqlInvertiCalcFields(DataSet: TDataSet);
    procedure sqlOdhodi_rezCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
    FTekociObrat : Integer;
  public
    { Public declarations }
    TekocaOseba : LongInt;
//    TipSTRM,
    Sob_lez,Aktiv_vsi : Integer;
    PrikazTP_MZ_OK : boolean;
    DatumOd,DatumDo : TDateTime;
    SeznamObratov : TStringList;
    SeznamKategorij : TStringList;
    SeznamRestavracij : TStringList;
    OceObrat : Integer;
    filterRD,filterKR : boolean;
    filterMZO : Integer;
    SeznamPoTipih : TStringList;
    property TekociObrat:Integer read FTekociObrat write FTekociObrat;
    procedure KreirajSeznamObratov;
    procedure KreirajSeznamKategorij(Vrsta, OdObr,DoObr : integer);
    procedure KreirajSeznamRestavracij;
    function PozicijaObrata(Obrat:Integer):Integer;
    function SifraObrataIzPozicije(Pozicija:Integer):Integer;
    function SifraKategorijeIzPozicije(Pozicija:Integer):Integer;
    function SifraRestavracijeIzPozicije(Pozicija:Integer):Integer;
    function PodajImeExcel(IniDir,IniFileName : string; var ImeDat : string) : boolean;
    function PodajImeExcel_xls(IniDir,IniFileName : string; var ImeDat : string) : boolean;
  end;

var
  dmListe: TdmListe;

  function NazivObrata(Sifra : LongInt) : string;
  function NazivKategorije(Sifra : LongInt) : string;
  function NazivOsebja(Sifra : LongInt) : string;
  function NazivGosta_prijava(Prijava : LongInt; var Drz : string) : string;
  function NazivGosta_racun(Racun : LongInt; var Drz : string) : string;
  function StevilkaSobeGosta(Prijava : LongInt) : LongInt;
  function OznakaDrzave(Sifra : LongInt) : string;
  function Tolarska_Cena(Cena_SIT,Cena_VLT : Double; Valuta : LongInt; Datum : TDateTime) : Double;

  procedure PodajKapacitete(Obrat : Integer; Dan : TDateTime; var Kapacitete,Zasedene : Integer);
  function PodajSingleUse(Obrat : Integer; Dan : TDateTime) : Integer;

implementation

uses
  IniFiles, AppGlob, StrFunc, DataStor_Cenik, DataSQL, Global_params, 
  DataTecaji, UnitKonvertSQL, UnitListeREC, UnitPrevod, FormListaRezerv,
  RecpGlob;

{$R *.DFM}

procedure TdmListe.KreirajSeznamObratov;
var
  KontrolaOce_prm,KontrolaFirma_prm : boolean;
  Stavek : string;
  Params : array[0..0] of Variant;
begin
  dmListe.TekociObrat := RecpGlob.TekociObrat;
  dmListe.SeznamObratov := RecpGlob.SeznamObratov;
  dmListe.OceObrat := RecpGlob.OceObrat;

//  TekociObrat := 1;
//  OceObrat := 1;
//  TipSTRM := 14;
//  KontrolaOce_prm := true;
//
//  if IniFileName<>'' then
//    with TIniFile.Create(IniFileName) do
//      begin
//        TekociObrat := ReadInteger('PARAMETRI','TekociObrat',1);
//        OceObrat    := ReadInteger('PARAMETRI','OceObrat',1);
//        TipSTRM     := ReadInteger('PARAMETRI','TipSTRM',14);
//        KontrolaOce_prm   := ReadString('PARAMETRI','KontrolaOce','1') = '1';
//        KontrolaFirma_prm := ReadString('PARAMETRI','KontrolaFirma','0') = '1';
//        Free;
//      end;
//
//  SeznamObratov := TStringList.Create;
//  SeznamObratov.Clear;
//
//  Stavek := 'select SM.STR_MESTO_ID, SM.NAZIV '+
//             ' from STR_MESTO SM, STR_MESTO T_SM '+
//            ' where T_SM.STR_MESTO_ID = :Obrat ';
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

procedure TdmListe.KreirajSeznamKategorij(Vrsta, OdObr,DoObr : integer);
begin
  if Assigned(SeznamKategorij) then
    SeznamKategorij.free;

  SeznamKategorij := TStringList.Create;
  SeznamKategorij.Clear;

  if Prevedi_prm then
    SeznamKategorij.AddObject('Sve kategorije', Pointer(0))
  else
    SeznamKategorij.AddObject('Vse kategorije', Pointer(0));

  if Vrsta = 0 then
    dmSQL.Query('select distinct KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV '+
                 ' from PROSTOR, TIP_PROSTOR, KATEGORIJA '+
                ' where TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID '+
                  ' and PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                  ' and PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA '+
                  ' and PROSTOR.VRSTA_PROSTORA = 0 '+
                  ' and PROSTOR.OBRAT_ID >= '+IntToStr(OdObr) +
                  ' and PROSTOR.OBRAT_ID <= '+IntToStr(DoObr) +
                 ' order by KATEGORIJA.KATEGORIJA_ID', 'dbRecepc')
  else
    dmSQL.Query('select distinct KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV '+
                 ' from PROSTOR, TIP_PROSTOR, KATEGORIJA '+
                ' where TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID '+
                  ' and PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                  ' and PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA '+
                  ' and PROSTOR.OBRAT_ID >= '+IntToStr(OdObr) +
                  ' and PROSTOR.OBRAT_ID <= '+IntToStr(DoObr) +
                 ' order by KATEGORIJA.KATEGORIJA_ID', 'dbRecepc');

  while not dmSQL.SQL.EOF do
    begin
      SeznamKategorij.AddObject(dmSQL.SQL.FieldByName('NAZIV').AsString,
                              Pointer(dmSQL.SQL.FieldByName('KATEGORIJA_ID').AsInteger));
      dmSQL.SQL.Next;
    end;
end;

procedure TdmListe.KreirajSeznamRestavracij;
var
  Stavek : string;
begin
  if Assigned(SeznamRestavracij) then
    SeznamRestavracij.free;

  SeznamRestavracij := TStringList.Create;
  SeznamRestavracij.Clear;

//  SeznamRestavracij.AddObject('Vse restavracije', Pointer(0));

  Stavek := 'SELECT STR_MESTO_ID, NAZIV FROM STR_MESTO WHERE coalesce(V_UPORABI,0)<>2';

  if OmejiStrM_prm<>'' then
    Stavek := Stavek + ' and STR_MESTO_ID in ('+OmejiStrM_prm+')';

  if KontrolaFirma_prm then
    Stavek := Stavek + ' and FIRMA = '+ IntToStr(RecpGlob.FirmaObrat);

  Stavek := Stavek + ' order by STR_MESTO_ID';

  dmSQL.Query(Stavek, 'dbRecepc');

  while not dmSQL.SQL.EOF do
    begin
      SeznamRestavracij.AddObject(dmSQL.SQL.FieldByName('NAZIV').AsString,
                              Pointer(dmSQL.SQL.FieldByName('STR_MESTO_ID').AsInteger));
      dmSQL.SQL.Next;
    end;
end;



function TdmListe.PozicijaObrata(Obrat:Integer):Integer;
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

function TdmListe.SifraObrataIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=SeznamObratov.Count) then
    Pozicija := 0;
  if SeznamObratov.Count=0 then
    Result := 0
  else
    Result := Integer(SeznamObratov.Objects[Pozicija]);
end;

function TdmListe.SifraKategorijeIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=SeznamKategorij.Count) then
    Pozicija := 0;
  if SeznamKategorij.Count=0 then
    Result := 0
  else
    Result := Integer(SeznamKategorij.Objects[Pozicija]);
end;

function TdmListe.SifraRestavracijeIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=SeznamRestavracij.Count) then
    Pozicija := 0;
  if SeznamRestavracij.Count=0 then
    Result := 0
  else
    Result := Integer(SeznamRestavracij.Objects[Pozicija]);
end;

procedure TdmListe.dmListeCreate(Sender: TObject);
begin
  {tblProstor.Open;}
  {tblProstor_L.Open;}

  {tblPrijave.Open;}

  KreirajSeznamObratov;

  if MsSQL then begin
    SQL_Posamicne_prij.SQL.Text := SQL_PosMSSQL_prij.SQL.Text;
    sqlNapovedKuh.SQL.Text := sqlNapMSSQLKuh.SQL.Text;
    sqlNapovedKuh_dan.SQL.Text := sqlNapMSSQLKuh_dan.SQL.Text;
//    tblPrijave_obr.SQL.Text := SqlP_obr_MSSQL.SQL.Text;
  end;

  if Recepcija_prm='DELFIN' then begin
    tblPrijave_obr.SQL.Text := sql_Obr_vse_sobe.SQL.Text;

  end;

  if FormatDatum_prm<>'' then       
    sqlInvertiDATUM.DisplayFormat := FormatDatum_prm;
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

function NazivOsebja(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select NAZIV from OSEBJE where OSEBA_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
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

function NazivGosta_prijava(Prijava : LongInt; var Drz : string) : string;
begin
  Result := '';
  Drz := '';
  with dmListe do
    try
      dmSQL.Query('select GOST.NAZIV,DRZAVA.OZNAKA from PRIJAVA,GOST,DRZAVA '+
                   'where GOST.DRZAVA_ID=DRZAVA.DRZAVA_ID '+
                    ' and PRIJAVA.GOST_ID=GOST.GOST_ID '+
                    ' and PRIJAVA.OBRAT_ID='+IntToStr(TekociObrat)+
                    ' and PRIJAVA.PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
      if not dmSQL.Prazno then begin
        Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
        Drz := dmSQL.SQL.FieldByName('OZNAKA').AsString;
      end
      else begin
        dmSQL.Query('select GOST.NAZIV,DRZAVA.OZNAKA from PRIJAVA,GOST,DRZAVA '+
                     'where GOST.DRZAVA_ID=DRZAVA.DRZAVA_ID '+
                      ' and PRIJAVA.GOST_ID=GOST.GOST_ID '+
                      ' and PRIJAVA.PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
        if not dmSQL.Prazno then begin
          Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
          Drz := dmSQL.SQL.FieldByName('OZNAKA').AsString;
        end;
      end;
    except
    end;
end;

function NazivGosta_racun(Racun : LongInt; var Drz : string) : string;
begin
  Result := '';
  Drz := '';
  with dmListe do
    try
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                 'select decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZIV) as NAZIV, DRZAVA.OZNAKA '+
                   'from RACUNI,GOST,DRZAVA '+
                 ' where GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) '+
                   ' and RACUNI.GOST_ID=GOST.GOST_ID(+) '+
                   ' and RACUNI.RACUN_ID='+IntToStr(Racun)), 'dbRecepc');
      if not dmSQL.Prazno then
        Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
        Drz := dmSQL.SQL.FieldByName('OZNAKA').AsString;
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

procedure PoisciSobeInStoritevGosta(Prijava : LongInt;
                                    var Soba,Storitev : LongInt);
begin
  Soba := 0;
  Storitev := 0;

  try
    dmSQL.Query('select PROSTOR_ID,STORITEV_ID from PREMESTITEV where STATUS='+#39+'A'+#39+
                ' and VRSTA_STORITVE=3 and PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
    if not dmSQL.Prazno then begin
      Soba := dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger;
      Storitev := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger;
    end;
  except
  end;
end;


procedure PodajKapacitete(Obrat : Integer; Dan : TDateTime; var Kapacitete,Zasedene : Integer);
begin
  Kapacitete := 0;
  Zasedene := 0;

  with dmListe do
    try
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select count(PROSTOR_ID) as Kapaciteta, '+
	                 'sum(decode(ZASEDENO,0,0,1)) as Zasedene '+
                  'from inverti '+
                  'where PROSTOR_ID<>0 '+
                   ' and DATUM = '+FormatSQLDate(Dan)+
                   ' and OBRAT_ID = '+IntToStr(Obrat)), 'dbRecepc');
      if not dmSQL.Prazno then begin
        Kapacitete := dmSQL.SQL.FieldByName('KAPACITETA').AsInteger;
        Zasedene   := dmSQL.SQL.FieldByName('ZASEDENE').AsInteger;
      end;
    except
    end;

{select INVERTI.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV,
	   sum(INVERTI.KAPACITETA)as KapacitetaT,
	   sum(INVERTI.ZASEDENO) as ZasedeneT,
	   sum(INVERTI.REZERVIRANO+INVERTI.POTRJENO) as Rezervirano
from INVERTI,TIP_PROSTOR
where INVERTI.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID
  and INVERTI.PROSTOR_ID=0
  and INVERTI.DATUM = Trunc(SysDate)
  and OBRAT_ID = 1102011
group by INVERTI.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV}
end;

function PodajSingleUse(Obrat : Integer; Dan : TDateTime) : Integer;
begin
  Result := 0;
  with dmListe do
    try
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  {'select sum(decode(sign(KAPACITETA-ZASEDENO),1,1,0)) as SINGLE '+}
                  'select sum(ZASEDENO) as SINGLE '+
                  'from inverti '+
                  'where PROSTOR_ID<>0 '+
                   ' and ZASEDENO=1 '+
                   ' and (ZASEDENO_M=999 OR ZASEDENO_Z=999) '+
                   ' and DATUM = '+FormatSQLDate(Dan)+
                   ' and OBRAT_ID = '+IntToStr(Obrat)), 'dbRecepc');
      if not dmSQL.Prazno then begin
        Result := dmSQL.SQL.FieldByName('SINGLE').AsInteger;
      end;
    except
    end;
end;

procedure TdmListe.tblPrijave_XCalcFields(DataSet: TDataSet);
var
  Soba,Biv,N : LongInt;
  P_I_gosta : string;
begin
 { try
    dmSQL.Query('select NAZIV,DAT_ROJSTVA,KRAJ_ROJSTVA,DRZAVA_ID from GOST where GOST_ID='+IntToStr(tblPrijave['GOST_ID']), 'dbRecepc');
    if not dmSQL.Prazno then begin
      tblPrijave['ImeGosta'] := dmSQL.SQL.FieldByName('NAZIV').AsString;
      tblPrijave['KrajRojstva'] := dmSQL.SQL.FieldByName('KRAJ_ROJSTVA').AsString;
      tblPrijave['DatumRojstva'] := dmSQL.SQL.FieldByName('DAT_ROJSTVA').AsDateTime;
      tblPrijave['DrzavaGosta'] := OznakaDrzave(dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger);

      tblPrijave['ImeSkupine'] := NazivParterja(tblPrijaveSKUPINA_ID.AsInteger);

      PoisciSobeInStoritevGosta(tblPrijave['PRIJAVA_ID'], Soba,Biv);
      tblPrijave['SobaGosta'] := Soba;
      tblPrijave['SifBivanja'] := Biv;
      tblPrijave['DatumPrihoda'] := Int(tblPrijaveDAT_PRI.Value);

      P_I_gosta := Trim(tblPrijave['ImeGosta']);
      N := Pos(' ',P_I_gosta);
      if N > 0 then begin
        tblPrijave['Priimek_G'] := Copy(P_I_gosta,1,N-1);
        tblPrijave['Ime_G'] := Copy(P_I_gosta,N+1,20);
      end
      else  begin
        tblPrijave['Priimek_G'] := P_I_gosta;
        tblPrijave['Ime_G'] := '';
      end;
    end;
  except
  end;  }
end;

procedure TdmListe.tblPrijaveCalcFields(DataSet: TDataSet);
var
  Soba,Biv,N,N1 : LongInt;
  P_I_gosta,SubIme : string;
  Priimek,Ime,Kraj : string;

  function PodatkiUNZ_OK(niz : string) : boolean;
  var
    L,I : Integer;
    AnsiNiz : AnsiString;
  begin
    AnsiNiz := Niz;
    L := Length(AnsiNiz);

    Result := L > 0;

    if Result then
      for I:=1 to L do begin

        if not (AnsiNiz[I] in ['A','B','C','D','E','F','G','H','I','J','K','L','M','N','O','P','Q','R','S','T','U','V','W','X','Y','Z','Ä','Á','É','Í','Ö','Ó','Õ','Ü','Ú','Û','È','Æ','Ð','Š','Ž','/','-']) then
          Result := false;

      end;
  end;

begin
  try
   { PoisciSobeInStoritevGosta(tblPrijave['PRIJAVA_ID'], Soba,Biv);
    tblPrijave['SobaGosta'] := Soba;  }
    tblPrijave['DatumPrihoda'] := Int(tblPrijaveDAT_PRI.Value);

    if (tblPrijavePRIIMEK.AsString<>'') AND (tblPrijaveIME.AsString<>'') then begin
      Priimek := tblPrijavePRIIMEK.AsString;
      Ime := tblPrijaveIME.AsString;
    end
    else begin
      P_I_gosta := Trim(tblPrijave['ImeGosta']);
      N := Pos(' ',P_I_gosta);
      if N > 0 then begin
        if N <= 4 then begin
          SubIme := Copy(P_I_gosta,N+1,Length(P_I_gosta)-N+1);
          N1 := Pos(' ',SubIme);
          if N1 > 0 then
            N := N + N1;
        end;

        Priimek := Copy(P_I_gosta,1,N-1);
        Ime     := Copy(P_I_gosta,N+1,20);
      end
      else  begin
        Priimek := P_I_gosta;
        Ime     := '';
      end;
    end;

    Priimek := Trim(Priimek);
    Ime     := Trim(Ime);
    tblPrijave['Priimek_G'] := Replace(Priimek,' ','/',false);
    tblPrijave['Ime_G']     := Replace(Ime,' ','/',false);
    tblPrijave['Priimek_G'] := Replace(Priimek,'''','',false);
    tblPrijave['Ime_G']     := Replace(Ime,'''','',false);

    Kraj := tblPrijaveKRAJ_ROJSTVA.AsString;
    tblPrijave['KrajRojstva'] := Replace(Kraj,'''','',false);

   { dmSQL.Query('select NAZIV,DAT_ROJSTVA,KRAJ_ROJSTVA,DRZAVA_ID from GOST where GOST_ID='+IntToStr(tblPrijave['GOST_ID']), 'dbRecepc');
    if not dmSQL.Prazno then begin
      tblPrijave['ImeGosta'] := dmSQL.SQL.FieldByName('NAZIV').AsString;
      tblPrijave['KrajRojstva'] := dmSQL.SQL.FieldByName('KRAJ_ROJSTVA').AsString;
      tblPrijave['DatumRojstva'] := dmSQL.SQL.FieldByName('DAT_ROJSTVA').AsDateTime;
      tblPrijave['DrzavaGosta'] := OznakaDrzave(dmSQL.SQL.FieldByName('DRZAVA_ID').AsInteger);


      PoisciSobeInStoritevGosta(tblPrijave['PRIJAVA_ID'], Soba,Biv);
      tblPrijave['SobaGosta'] := Soba;
      tblPrijave['DatumPrihoda'] := Int(tblPrijaveDAT_PRI.Value);

      P_I_gosta := Trim(tblPrijave['ImeGosta']);
      N := Pos(' ',P_I_gosta);
      if N > 0 then begin
        tblPrijave['Priimek_G'] := Copy(P_I_gosta,1,N-1);
        tblPrijave['Ime_G'] := Copy(P_I_gosta,N+1,20);
      end
      else  begin
        tblPrijave['Priimek_G'] := P_I_gosta;
        tblPrijave['Ime_G'] := '';
      end;
    end;  }

    tblPrijave['ERR'] := 0;
    if (not (PodatkiUNZ_OK(tblPrijavePriimek_G.AsString) AND
             PodatkiUNZ_OK(tblPrijaveIme_G.AsString)))  OR
       (tblPrijave['DatumRojstva'] = NULL) OR
       (tblPrijaveDatumRojstva.AsDateTime = 0) OR
       (tblPrijaveDrzavaGosta.AsString = '') OR
       (GlokadaKrajRoj_prm AND (tblPrijaveKrajRojstva.AsString = '')) then
      tblPrijave['ERR'] := 1;

  except
  end;
end;

procedure TdmListe.tblPrijave_obrCalcFields(DataSet: TDataSet);
var
  JeOtrok : boolean;
  Proc : double;

  function ImaPodanPopust : boolean;
  begin
    sqlPopustGosta.Close;
    sqlPopustGosta.paramByName('Prijava').AsInteger:= tblPrijave_obr['PRIJAVA_ID'];
    sqlPopustGosta.Open;

    if (not sqlPopustGosta.EOF) AND (sqlPopustGostaPOPUST_ID.AsInteger<>0) then begin
      Result := true;
      Proc := sqlPopustGostaPOPUST_ODS.AsFloat;
    end
    else
      Result := false;
    sqlPopustGosta.Close;
  end;

  function ImaRojstniDan : boolean;
  var
    Y_g,M_g,D_g,
    Y_d,M_d,D_d : word;
  begin
    DecodeDate(tblPrijave_obrDAT_ROJSTVA.AsDateTime, Y_g,M_g,D_g);
    DecodeDate(DatumDo, Y_d,M_d,D_d);

    Result := (M_g = M_d) AND (D_g = D_d);

    JeOtrok := (Int(DatumDo) - Int(tblPrijave_obrDAT_ROJSTVA.AsDateTime)) <
               ({dmRec_init.tblRec_initOTROK_STAR.value}Kuhinj_otrok_prm * 365);

    if JeOtrok AND (TekociObrat=1) AND (Recepcija_prm='UNIOR') then begin
      if not ImaPodanPopust then
        JeOtrok := false;
    end
    else if JeOtrok AND (Recepcija_prm='OLIMJE') then
      ImaPodanPopust;
  end;

begin
  try
    Proc := 0;

    if tblPrijave_obrPRIJAVA_ID.AsInteger = 0 then Exit;

   { dmSQL.Query(KonvertSQL.Prevedi_SQL(
                'select PRIJAVA.DAT_PRI,PRIJAVA.DAT_ODH,GOST.NAZIV,GOST.DAT_ROJSTVA,DRZAVA.OZNAKA,'+ //STATUS_GOSTA.NAZIV as STATUS '+
                       'decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,'+#39+'Otrok'+#39+',null,STATUS_GOSTA.NAZIV)) as STATUS, '+
                       'PARTNER.NAZIV as NAZIV_PARTNER '+
                'from PRIJAVA, DRZAVA, GOST, STATUS_GOSTA, PARTNER '+
                'where PRIJAVA.SKUPINA_ID = PARTNER.PARTNER_ID(+) '+
                 ' and GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) '+
                 ' and GOST.STALNOST = STATUS_GOSTA.STATUS_GOSTA_ID(+) '+
                 ' and PRIJAVA.GOST_ID = GOST.GOST_ID(+) '+
                 ' and PRIJAVA.OBRAT_ID = '+IntToStr(tblPrijave_obr['OBRAT_ID'])+
                 ' and PRIJAVA.PRIJAVA_ID = '+IntToStr(tblPrijave_obr['PRIJAVA_ID'])), 'dbRecepc');
    if not dmSQL.Prazno then begin
      tblPrijave_obr['ImeGosta'] := dmSQL.SQL.FieldByName('NAZIV').AsString;
      tblPrijave_obr['DatumPrih'] := Int(dmSQL.SQL.FieldByName('DAT_PRI').AsDateTime);
      tblPrijave_obr['DatumOdh'] := Int(dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime);
      tblPrijave_obr['Drzava'] := dmSQL.SQL.FieldByName('OZNAKA').AsString;
      tblPrijave_obr['Status'] := dmSQL.SQL.FieldByName('STATUS').AsString;
      tblPrijave_obr['Skupina'] := dmSQL.SQL.FieldByName('NAZIV_PARTNER').AsString;
    }
      if ImaRojstniDan then
        tblPrijave_obr['RojstniDan'] := 'DA'
      else
        tblPrijave_obr['RojstniDan'] := '';

      if JeOtrok then
        tblPrijave_obr['JeOtrok'] := 'DA'
      else
        tblPrijave_obr['JeOtrok'] := '';

      tblPrijave_obrJeOtrokOpis.AsString := tblPrijave_obrJeOtrok.AsString;
      if Proc <> 0 then begin
        tblPrijave_obrJeOtrokOpis.AsString := tblPrijave_obrJeOtrokOpis.AsString + ' ' +
                                              FormatFloat('##,###,##0',Proc) + '%';
        tblPrijave_obrProcent.AsFloat := Proc;
      end;


    tblPrijave_obr['Restavracija'] := '';

   { dmSQL.Query(KonvertSQL.Prevedi_SQL(
                'select count(1) as R1 from STORITEV '+
                'where STS_AKT=1 and vrsta_storitve=2 and '+
                'storitev_id in ('+IntToStr(tblPrijave_obrSTORITEV_ID_Z.AsInteger)+','+
                                   IntToStr(tblPrijave_obrSTORITEV_ID_K.AsInteger)+','+
                                   IntToStr(tblPrijave_obrSTORITEV_ID_V.AsInteger)+')'), 'dbRecepc');

    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('R1').AsInteger<>0) then begin
      if Recepcija_prm = 'PALACE' then
        tblPrijave_obr['Restavracija'] := 'flambe'
      else
        tblPrijave_obr['Restavracija'] := 'Bistro';
    end;  }

    if tblPrijave_obrFLAMBE.AsString = '1' then begin
      {if Recepcija_prm = 'PALACE' then
        tblPrijave_obr['Restavracija'] := 'flambe'
      else}
        tblPrijave_obr['Restavracija'] := NazivFlambe_prm;
    end;

    tblPrijave_obr['DietaOpis'] := '';
    if tblPrijave_obrDIETA.AsString = '1' then begin
      if DieteSifrant_prm then
        tblPrijave_obr['DietaOpis'] := NazivDiete(tblPrijave_obrDIETA_ID.AsInteger);

      if tblPrijave_obr['DietaOpis'] = '' then
        tblPrijave_obr['DietaOpis'] := NazivDiete_prm;
    end;

    if Recepcija_prm = 'DELFIN' then begin
      dmSQL.Query('select OBROKI from PREMESTITEV where STATUS='+#39+'A'+#39+
                  ' and VRSTA_STORITVE=3 and PRIJAVA_ID='+IntToStr(tblPrijave_obr['PRIJAVA_ID']), 'dbRecepc');

      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('OBROKI').AsString='100') then
        tblPrijave_obr['Postrezba'] := 'BB'
      else
        tblPrijave_obr['Postrezba'] := '';
    end;

    if (Recepcija_prm = 'KRKA_ZDR') then begin
      tblPrijave_obr['StatusG'] := Trim(tblPrijave_obrPOMEMBNOST.AsString + ' ' + tblPrijave_obrSTATUS.AsString)
    end
    else
      tblPrijave_obr['StatusG'] := tblPrijave_obrSTATUS.AsString;

  except
  end;
{
select * from PRIJAVA_OBROKI
where OBRAT_ID = :Obrat and
      DATUM = :Datum
order by PROSTOR_ID
}

end;

procedure TdmListe.sqlRezerv_dolocCalcFields(DataSet: TDataSet);
var
  K,Cena,Promet,CurrPromet : double;
  Dni : Integer;
  Pop_str : string;
begin
  sqlRezerv_doloc['Stat_Rez'] := dmRecpGlob.OpisStatusRezervacije(1,sqlRezerv_dolocSTATUS_R.AsString);

  if ((Recepcija_prm = 'PALACE') OR SAVA_Tocka_prm OR RezStatusGosta_prm) AND
     (sqlRezerv_dolocSTATUS_GOSTA.AsString<>'') AND (sqlRezerv_dolocSTATUS_GOSTA.AsInteger > 1) then begin
    if (Recepcija_prm = 'PALACE') then
      sqlRezerv_doloc['OpisStatG'] := sqlRezerv_dolocSTATUS_GOSTA.AsString +' '+ NazivStatusGosta(sqlRezerv_dolocSTATUS_GOSTA.AsInteger)
    else
      sqlRezerv_doloc['OpisStatG'] := NazivStatusGosta(sqlRezerv_dolocSTATUS_GOSTA.AsInteger);
  end;


  K := (sqlRezerv_dolocKOLIKO_OSEB.AsFloat / sqlRezerv_dolocKOLIKO_SOB.AsFloat);
  K := sqlRezerv_dolocKORISTI_OSEB.AsFloat / K;
  K := (K + 0.0001);               { Round(1/3)=0 -- prijevljen en gost od treh --> vodi sobo }

  sqlRezerv_dolocAktivnih_sob.AsInteger := (sqlRezerv_dolocKOLIKO_SOB.AsInteger - Round(K));
                                                { Round(sqlRezerv_dolocKORISTI_OSEB.AsFloat /
                                                       (sqlRezerv_dolocKOLIKO_OSEB.AsFloat / sqlRezerv_dolocKOLIKO_SOB.AsFloat)));}

  if sqlRezerv_dolocAktivnih_sob.AsInteger < 0 then
    sqlRezerv_dolocAktivnih_sob.AsInteger := 0;


  sqlRezerv_dolocAktivnih_oseb.AsInteger := sqlRezerv_dolocKOLIKO_OSEB.AsInteger - sqlRezerv_dolocKORISTI_OSEB.AsInteger;

  if sqlRezerv_dolocAktivnih_oseb.AsInteger < 0 then
    sqlRezerv_dolocAktivnih_oseb.AsInteger := 0;

  sqlRezerv_dolocAktivnih_otrok.AsInteger := sqlRezerv_dolocKOLIKO_OTROK.AsInteger - sqlRezerv_dolocKORISTI_OSEB.AsInteger;

  if sqlRezerv_dolocAktivnih_otrok.AsInteger < 0 then
    sqlRezerv_dolocAktivnih_otrok.AsInteger := 0;

  if frmListaRezerv.rgPrikaz.ItemIndex = 0 then begin
    sqlRezerv_dolocSteviloOseb.AsString := IntToStr(sqlRezerv_dolocAktivnih_oseb.AsInteger);
    if (sqlRezerv_dolocAktivnih_otrok.AsInteger <> 0) AND (RezOtrok_prm OR RezOtrokPopust_prm) then
      sqlRezerv_dolocSteviloOseb.AsString := sqlRezerv_dolocSteviloOseb.AsString +
                                             ' (' +IntToStr(sqlRezerv_dolocAktivnih_otrok.AsInteger)+')';
  end
  else begin
    sqlRezerv_dolocSteviloOseb.AsString := IntToStr(sqlRezerv_dolocKOLIKO_OSEB.AsInteger);
    if (sqlRezerv_dolocKOLIKO_OTROK.AsInteger <> 0) AND (RezOtrok_prm OR RezOtrokPopust_prm) then
      sqlRezerv_dolocSteviloOseb.AsString := sqlRezerv_dolocSteviloOseb.AsString +
                                             ' (' +IntToStr(sqlRezerv_dolocKOLIKO_OTROK.AsInteger)+')';
  end;

//  if RezOtrokPopust_prm AND (sqlRezerv_dolocKOLIKO_OTROK.AsInteger <> 0) then begin
//    Pop_str := '';
//    if MsSql then
//      dmsql.query('select D.KOLIKO_OTROK as OTROK_1, P1.NAZIV as POP_1, D.POPUST_PROC as P_PROC_1, '+
//                         'D.KOLIKO_OTROK_1 as OTROK_2, P2.NAZIV as POP_2, D.POPUST_PROC_1 as P_PROC_2, '+
//                         'D.KOLIKO_OTROK_2 as OTROK_3, P3.NAZIV as POP_3, D.POPUST_PROC_2 as P_PROC_3 '+
//                   ' from REZERV_DOLOCILA D LEFT OUTER JOIN POPUST P1 ON D.POPUST_ID=P1.POPUST_ID '+
//                                          ' LEFT OUTER JOIN POPUST P2 ON D.POPUST_ID_1=P2.POPUST_ID '+
//					  ' LEFT OUTER JOIN POPUST P3 ON D.POPUST_ID_2=P3.POPUST_ID '+
//                  ' where D.REZERVACIJA_ID = '+IntToStr(sqlRezerv_doloc['REZERVACIJA_ID']) +
//                    ' and D.DOLOCILO_ID = '+IntToStr(sqlRezerv_doloc['DOLOCILO_ID']),'dbRecepc')
//    else
//      dmsql.query('select D.KOLIKO_OTROK as OTROK_1, P1.NAZIV as POP_1, D.POPUST_PROC as P_PROC_1, '+
//                         'D.KOLIKO_OTROK_1 as OTROK_2, P2.NAZIV as POP_2, D.POPUST_PROC_1 as P_PROC_2, '+
//                         'D.KOLIKO_OTROK_2 as OTROK_3, P3.NAZIV as POP_3, D.POPUST_PROC_2 as P_PROC_3 '+
//                   ' from REZERV_DOLOCILA D, POPUST P1, POPUST P2, POPUST P3 '+
//                  ' where D.POPUST_ID = P1.POPUST_ID(+) '+
//                    ' and D.POPUST_ID_1 = P2.POPUST_ID(+) '+
//                    ' and D.POPUST_ID_2 = P3.POPUST_ID(+) '+
//                    ' and D.REZERVACIJA_ID = '+IntToStr(sqlRezerv_doloc['REZERVACIJA_ID']) +
//                    ' and D.DOLOCILO_ID = '+IntToStr(sqlRezerv_doloc['DOLOCILO_ID']),'dbRecepc');
//    if (not dmSQL.Prazno) then begin
//      if dmSQL.SQL.FieldByName('OTROK_1').AsInteger <> 0 then
//        Pop_str := Pop_str +
//                   IntToStr(dmSQL.SQL.FieldByName('OTROK_1').AsInteger) + ' x ' +
//                   dmSQL.SQL.FieldByName('POP_1').AsString + ' ' +
//                   dmSQL.SQL.FieldByName('P_PROC_1').AsString + ' %';
//      if dmSQL.SQL.FieldByName('OTROK_2').AsInteger <> 0 then
//        Pop_str := Pop_str + '; ' +
//                   IntToStr(dmSQL.SQL.FieldByName('OTROK_2').AsInteger) + ' x ' +
//                   dmSQL.SQL.FieldByName('POP_2').AsString + ' ' +
//                   dmSQL.SQL.FieldByName('P_PROC_2').AsString + ' %';
//      if dmSQL.SQL.FieldByName('OTROK_3').AsInteger <> 0 then
//        Pop_str := Pop_str + '; ' +
//                   IntToStr(dmSQL.SQL.FieldByName('OTROK_3').AsInteger) + ' x ' +
//                   dmSQL.SQL.FieldByName('POP_3').AsString + ' ' +
//                   dmSQL.SQL.FieldByName('P_PROC_3').AsString + ' %';
//
//      sqlRezerv_doloc['OPOMBA1'] := Pop_str + '  ' +  TrimS(sqlRezerv_dolocOPOMBA.AsString,#13#10);
//    end;
//  end
//  else
//    sqlRezerv_doloc['OPOMBA1'] := TrimS(sqlRezerv_dolocOPOMBA.AsString,#13#10);


//  { dolocitev ag.popustov rezervacije }
//  sqlRezerv_pop.Close;
//  sqlRezerv_pop.paramByName('Rez').AsInteger:= sqlRezerv_doloc['REZERVACIJA_ID'];
//  sqlRezerv_pop.Open;
//
//  { dolocitev osnovne storitve }
//  sqlRezerv_stor.Close;
//  sqlRezerv_stor.paramByName('Rezervacija').AsInteger:= sqlRezerv_doloc['REZERVACIJA_ID'];
//  sqlRezerv_stor.paramByName('Dolocilo').AsInteger:= sqlRezerv_doloc['DOLOCILO_ID'];
//  {sqlRezerv_stor.paramByName('VrstaStor').AsInteger:= Bivanje;}
//  sqlRezerv_stor.Open;

  sqlRezerv_doloc['Sif_OsnStoritev'] := 0;
  sqlRezerv_doloc['OsnovnaStoritev'] := '';

  if Aktiv_vsi = 0 then
    Dni := (Trunc(sqlRezerv_doloc['DATUM_KON'])-Trunc(sqlRezerv_doloc['DATUM_ZAC']))
                       * sqlRezerv_dolocAktivnih_oseb.AsInteger
  else
    Dni := (Trunc(sqlRezerv_doloc['DATUM_KON'])-Trunc(sqlRezerv_doloc['DATUM_ZAC']))
                       * sqlRezerv_dolocKOLIKO_OSEB.AsInteger;
  Promet := 0;

  if PredponaNazivCenikov_prm then
    sqlRezerv_doloc['OsnovnaStoritev'] := sqlRezerv_dolocNAZIV_CENIKA.AsString + ' / ' +
                                          sqlRezerv_dolocNAZIV_STORITVE.AsString
  else
    sqlRezerv_doloc['OsnovnaStoritev'] := sqlRezerv_dolocNAZIV_STORITVE.AsString;


//  while not sqlRezerv_stor.EOF do begin
//
//    if sqlRezerv_storVRSTA_STORITVE.AsInteger = Bivanje then begin
//      sqlRezerv_doloc['Sif_OsnStoritev'] := sqlRezerv_stor['STORITEV_ID'];
//
//      if PredponaNazivCenikov_prm then
//        sqlRezerv_doloc['OsnovnaStoritev'] := NazivCenika(sqlRezerv_stor['POGODBA_ID']) + ' / ' +
//                                              NazivStoritve(sqlRezerv_storVRSTA_STORITVE.AsInteger,
//                                                            sqlRezerv_storSTORITEV_ID.AsInteger)
//      else
//        sqlRezerv_doloc['OsnovnaStoritev'] := NazivStoritve(sqlRezerv_storVRSTA_STORITVE.AsInteger,
//                                                            sqlRezerv_storSTORITEV_ID.AsInteger);
//
//      sqlRezerv_doloc['PogodbaID'] := sqlRezerv_stor['POGODBA_ID'];
//      sqlRezerv_doloc['ValutaID'] := sqlRezerv_stor['VALUTA_ID'];
//      sqlRezerv_doloc['OznakaValute'] := OznakaValute(sqlRezerv_dolocValutaID.AsInteger);
//
//      sqlRezerv_doloc['Cena'] := sqlRezerv_storCena.AsFloat;
//      sqlRezerv_doloc['Cenik_ai'] := sqlRezerv_storCenik_ai.AsInteger;
//    end;
//
//    if sqlRezerv_storVALUTA_ID.AsInteger = VodilnaValuta_prm then
//      Cena := sqlRezerv_storCENA_DAN.AsFloat
//    else
//      Cena := Tolarska_Cena(0, sqlRezerv_storCENA_DAN.AsFloat,
//                               sqlRezerv_storVALUTA_ID.AsInteger,
//                               Date);
//
//    if (sqlRezerv_storVRSTA_STORITVE.AsInteger in [3,4]) OR
//       (sqlRezerv_storOBLIKA_STORITVE.AsInteger = 1) then begin
//
//      CurrPromet := 0;
//
//      if sqlRezerv_storCENA_NA_SOBO.AsInteger = 1 then begin  { cena sa sobo }
//        CurrPromet :=       ( (Trunc(sqlRezerv_doloc['DATUM_KON'])-Trunc(sqlRezerv_doloc['DATUM_ZAC']))
//                              * Cena * sqlRezerv_doloc['KOLIKO_SOB'] );
//      end
//      else begin
//        if RezOtrokPopust_prm then
//
//          CurrPromet :=      (( (Trunc(sqlRezerv_doloc['DATUM_KON'])-Trunc(sqlRezerv_doloc['DATUM_ZAC']))
//                                * Cena * (sqlRezerv_doloc['KOLIKO_OSEB'] - sqlRezerv_doloc['KOLIKO_OTROK']) ) +
//                              ( (Trunc(sqlRezerv_doloc['DATUM_KON'])-Trunc(sqlRezerv_doloc['DATUM_ZAC']))
//                                * Cena * (sqlRezerv_dolocKOLIKO_OTROK_1.AsInteger * (100 - sqlRezerv_dolocPOPUST_PROC_1.AsFloat) / 100) ) +
//                              ( (Trunc(sqlRezerv_doloc['DATUM_KON'])-Trunc(sqlRezerv_doloc['DATUM_ZAC']))
//                                * Cena * (sqlRezerv_dolocKOLIKO_OTROK_2.AsInteger * (100 - sqlRezerv_dolocPOPUST_PROC_2.AsFloat) / 100) ) +
//                              ( (Trunc(sqlRezerv_doloc['DATUM_KON'])-Trunc(sqlRezerv_doloc['DATUM_ZAC']))
//                                * Cena * (sqlRezerv_dolocKOLIKO_OTROK_3.AsInteger * (100 - sqlRezerv_dolocPOPUST_PROC_3.AsFloat) / 100) )
//                              )
//
//        else
//          CurrPromet :=      (( (Trunc(sqlRezerv_doloc['DATUM_KON'])-Trunc(sqlRezerv_doloc['DATUM_ZAC']))
//                                * Cena * sqlRezerv_doloc['KOLIKO_OSEB'] ) -
//                              ( (Trunc(sqlRezerv_doloc['DATUM_KON'])-Trunc(sqlRezerv_doloc['DATUM_ZAC']))
//                                * Cena * sqlRezerv_doloc['KOLIKO_OTROK'] * 0.5 )
//                              );
//      end;
//
//      if (sqlRezerv_storVRSTA_STORITVE.AsInteger=3) and
//         (sqlRezerv_popREZERVACIJA_ID.AsInteger=sqlRezerv_dolocREZERVACIJA_ID.AsInteger) and
//         (sqlRezerv_popPOPUST.AsFloat <> 0) then
//        CurrPromet := CurrPromet * (100 - sqlRezerv_popPOPUST.AsFloat) / 100;
//
//
//      Promet := Promet + CurrPromet;
//    end
//    else
//      Promet := Promet + (sqlRezerv_storKOLICINA.AsFloat * Cena);
//
//    sqlRezerv_stor.Next;
//  end;
//  sqlRezerv_stor.Close;

  sqlRezerv_doloc['Promet'] := Promet;


//  { dolocitev fiziène sobe }
//  sqlRezerv_sobe.Close;
//  sqlRezerv_sobe.paramByName('Obrat').AsInteger:= sqlRezerv_dolocOBRAT_ID.AsInteger;
//  sqlRezerv_sobe.paramByName('Rezervacija').AsInteger:= sqlRezerv_dolocREZERVACIJA_ID.AsInteger;
//  sqlRezerv_sobe.paramByName('Dolocilo').AsInteger:= sqlRezerv_dolocDOLOCILO_ID.AsInteger;
//  sqlRezerv_sobe.Open;
//
//  if not sqlRezerv_sobe.EOF then begin
//    sqlRezerv_doloc['FizicnaSoba'] := IntToStr(sqlRezerv_sobePROSTOR_ID.AsInteger);
//    sqlRezerv_doloc['StatusSoba'] := sqlRezerv_sobeSTATUS_PROSTOR.AsInteger;
//  end
//  else begin
//    sqlRezerv_doloc['FizicnaSoba'] := '';
//    sqlRezerv_doloc['StatusSoba'] := -1;
//  end;
//  sqlRezerv_sobe.Close;
//
//
//  { dolocitev avansa }
//  SqlAvansRezerv.Close;
//  SqlAvansRezerv.paramByName('Rezervacija').AsInteger:= sqlRezerv_doloc['REZERVACIJA_ID'];
//  SqlAvansRezerv.Open;
//
//  if (not (SqlAvansRezerv.EOF AND SqlAvansRezerv.BOF)) AND
//     (SqlAvansRezervDOLOCILO.AsInteger=sqlRezerv_doloc['DOLOCILO_ID']) then
//    sqlRezerv_doloc['ZnesekAvansa'] := SqlAvansRezervZNESEK.AsFloat
//  else
//    sqlRezerv_doloc['ZnesekAvansa'] := 0;
//  SqlAvansRezerv.Close;
//
//  sqlRezerv_dolocNazivOsebe.AsString := NazivOsebja(sqlRezerv_dolocOSEBA_ID.AsInteger);
//
//  if sqlRezerv_dolocPOGODBA_ID.AsInteger <> 0 then
//    sqlRezerv_dolocOpisPogodbe.AsString := OpisIzPogodbe(sqlRezerv_dolocPOGODBA_ID.AsInteger);
//
//  if sqlRezerv_dolocNAR_PARTNER_ID.AsInteger <> 0 then
//    sqlRezerv_dolocPlacnik.AsString := NazivParterja(sqlRezerv_dolocNAR_PARTNER_ID.AsInteger);

  if sqlRezerv_dolocGOST_ID.Value <> 0 then begin
    dmsql.query('SELECT SPOROCILA, CRM, NIVO_CLANSTVA, WRM, TIP_STALNOSTI_ID, STEVILO_BIVANJ FROM GOST WHERE GOST_ID='+FloatToStr(sqlRezerv_dolocGOST_ID.Value),'dbRecepc');
    if (not dmSQL.Prazno) then begin
      if (dmSQL.SQL.FieldByName('SPOROCILA').AsString='D') then
        sqlRezerv_doloc['Info'] := 'DA';

      sqlRezerv_dolocStBivanj.AsInteger := dmSQL.SQL.FieldByName('STEVILO_BIVANJ').AsInteger;

      if SAVA_Tocka_prm AND (dmSQL.SQL.FieldByName('CRM').AsInteger=1) then begin
        sqlRezerv_doloc['JeCRM'] := 1;
        sqlRezerv_doloc['OpisStatG'] := {'CRM '+} NazivCRM_razreda(dmSQL.SQL.FieldByName('NIVO_CLANSTVA').AsInteger) + ' ' +
                                              sqlRezerv_dolocOpisStatG.AsString;
      end;

      if (Recepcija_prm = 'KRKA_ZDR') AND (dmSQL.SQL.FieldByName('TIP_STALNOSTI_ID').AsInteger>=1) then begin
        sqlRezerv_doloc['OpisStatG'] := Trim(NazivTipStalnosti(dmSQL.SQL.FieldByName('TIP_STALNOSTI_ID').AsInteger) + ' ' +
                                             sqlRezerv_dolocOpisStatG.AsString);
      end;

      if (Recepcija_prm = 'LARIX') AND (dmSQL.SQL.FieldByName('WRM').AsString='D') then begin
        sqlRezerv_doloc['JeCRM'] := 1;
        sqlRezerv_doloc['OpisStatG'] := 'WRM '+ sqlRezerv_dolocOpisStatG.AsString;
      end;
    end;
  end;
end;


procedure TdmListe.tblProstor_LCalcFields(DataSet: TDataSet);
var
  KapacSobe,StG,I : Integer;
  BlokOK : boolean;
  Drz : string;
begin
  if (tblProstor_L.State in [dsEdit,dsBrowse,dsCalcFields]) then begin

    if tblProstor_L['STATUS_PROSTOR'] = 1 then begin
      if tblProstor_LZASEDENA.AsInteger=0 then
        tblProstor_L['Status'] := AnsiUpperCase(Odhod_Stat_str)  {'ODHOD'}
      else
        tblProstor_L['Status'] := Zased_Stat_str; {'ZASEDENA';}
    end
    else if tblProstor_L['STATUS_PROSTOR'] = 2 then
      tblProstor_L['Status'] := Neocis_Stat_str  {'Neoèišèena'}
    else if tblProstor_L['STATUS_PROSTOR'] = 3 then
      tblProstor_L['Status'] := Neupor_Stat_str  {'Neuporabna'}
    else
      tblProstor_L['Status'] := Prosta_Stat_str; {'Prosta';}

    tblProstor_L['ImeGosta'] := '';
    tblProstor_L['Oznaka'] := '';
    tblProstor_L['ZasedenaDo'] := NULL;
    tblProstor_L['NazivTipa'] := '';
    tblProstor_L['OpisKapacit'] := '';
    tblProstor_L['Odhod'] := false;

    dmSQL.Query('select NAZIV,ST_LEZISC,ST_POM_LEZISC from TIP_PROSTOR where VRSTA_PROSTORA=0'+
                ' and TIP_PROSTOR_ID='+IntToStr(tblProstor_LTIP_PROSTOR_ID.AsInteger), 'dbRecepc');
    if not dmSQL.Prazno then begin
      tblProstor_L['NazivTipa'] := dmSQL.SQL.FieldByName('NAZIV').AsString;
      tblProstor_L['OpisKapacit'] := IntToStr(dmSQL.SQL.FieldByName('ST_LEZISC').AsInteger);
      if dmSQL.SQL.FieldByName('ST_POM_LEZISC').AsInteger <> 0 then
        tblProstor_L['OpisKapacit'] := tblProstor_L['OpisKapacit'] + ' + ' +
                                       IntToStr(dmSQL.SQL.FieldByName('ST_POM_LEZISC').AsInteger);

      KapacSobe := dmSQL.SQL.FieldByName('ST_LEZISC').AsInteger {+
                   dmSQL.SQL.FieldByName('ST_POM_LEZISC').AsInteger};
    end
    else
      KapacSobe := 0;

    if tblProstor_L['STATUS_PROSTOR'] = 1 then begin   { zasedena soba }
      tblProstor_L['Prosta'] := true;

      StG := 0;

      tblSQL_gibanje.Close;
      tblSQL_gibanje.paramByName('DatOd').AsDateTime := DatumOd{Date};
      tblSQL_gibanje.paramByName('DatDo').AsDateTime := DatumOd{Date}+1;
      tblSQL_gibanje.paramByName('Soba').AsInteger := tblProstor_L['PROSTOR_ID'];
      tblSQL_gibanje.paramByName('Obrat').AsInteger := TekociObrat;
      tblSQL_gibanje.Prepare;
      tblSQL_gibanje.Open;

      if not dmSQL.Prazno then
        tblProstor_L['Odhod'] := true;


      while not tblSQL_gibanje.Eof do begin

        if tblSQL_gibanjePRIJAVLJEN.AsString = 'D' then begin
          Inc(StG);

          dmSQL.Query(KonvertSQL.Prevedi_SQL(
                      'select PRIJAVA.DAT_PRI,PRIJAVA.DAT_ODH,PRIJAVA.ALI_ZASEDA_LEZ,PRIJAVA.OPOMBA,'+
                             'GOST.NAZIV,GOST.SPOL,GOST.DAT_ROJSTVA from PRIJAVA,GOST '+
                      'where PRIJAVA.GOST_ID=GOST.GOST_ID(+) and PRIJAVA.OBRAT_ID='+IntToStr(TekociObrat)+
                       ' and PRIJAVA.PRIJAVA_ID='+IntToStr(tblSQL_gibanjePRIJAVA_ID.AsInteger)), 'dbRecepc');
          if not dmSQL.Prazno then begin

            if dmSQL.SQL.FieldByName('ALI_ZASEDA_LEZ').AsString <> 'D' then
              tblProstor_L['Prosta'] := false;  { gost zaseda celo sobo }

            if StG = 1 then begin
              tblProstor_L['ImeGosta'] := dmSQL.SQL.FieldByName('NAZIV').AsString;
              tblProstor_L['DatumRojstva'] := dmSQL.SQL.FieldByName('DAT_ROJSTVA').AsDateTime;
              tblProstor_L['LetoRojstva'] := FormatDateTime('yy',dmSQL.SQL.FieldByName('DAT_ROJSTVA').AsDateTime);
              tblProstor_L['Opomba'] := dmSQL.SQL.FieldByName('OPOMBA').AsString;
            end;

            {if (tblProstor_L['ZasedenaDo'] = NULL) OR
               (tblProstor_L['ZasedenaDo'] < Int(dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime)) then begin
              tblProstor_L['ZasedenaDo'] := Int(dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime);}

            if (tblProstor_L['ZasedenaDo'] = NULL) OR
               (tblProstor_L['ZasedenaDo'] < Int(tblSQL_gibanjeDAT_KON.AsDateTime)) then begin
              tblProstor_L['ZasedenaDo'] := Int(tblSQL_gibanjeDAT_KON.AsDateTime);
              tblProstor_L['ImeGosta'] := dmSQL.SQL.FieldByName('NAZIV').AsString;
              tblProstor_L['DatumRojstva'] := dmSQL.SQL.FieldByName('DAT_ROJSTVA').AsDateTime;
              tblProstor_L['LetoRojstva'] := FormatDateTime('yy',dmSQL.SQL.FieldByName('DAT_ROJSTVA').AsDateTime);
              tblProstor_L['Opomba'] := dmSQL.SQL.FieldByName('OPOMBA').AsString;
            end;

            if dmSQL.SQL.FieldByName('SPOL').AsString = 'M' then
              tblProstor_L['Oznaka'] := tblProstor_L['Oznaka'] + 'M '
            else if dmSQL.SQL.FieldByName('SPOL').AsString = 'Z' then
              tblProstor_L['Oznaka'] := tblProstor_L['Oznaka'] + 'Z '
            else
              tblProstor_L['Oznaka'] := tblProstor_L['Oznaka'] + '? ';

            if Int(dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime) <> Date then
              tblProstor_L['Odhod'] := false;
          end
          else
            tblProstor_L['Oznaka'] := tblProstor_L['Oznaka'] + '? ';
        end;

        tblSQL_gibanje.Next;
      end;
      tblSQL_gibanje.Close;

      for I:=StG+1 to KapacSobe do begin
        if tblProstor_L['Prosta'] then
          tblProstor_L['Oznaka'] := tblProstor_L['Oznaka'] + '_ '
        else
          tblProstor_L['Oznaka'] := tblProstor_L['Oznaka'] + 'x ';
      end;

      if (AnsiUpperCase(tblProstor_L['Status']) = AnsiUpperCase(Odhod_Stat_str)) AND (tblProstor_LZasedenaDo.AsDateTime>DatumOd) then
        tblProstor_L['Status'] := Zased_Stat_str; {'ZASEDENA';}

    end
    else
      tblProstor_L['Prosta'] := true;     { prosta soba }


   { dmSQL.Query(KonvertSQL.Prevedi_SQL(
                'select REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,'+
                       'REZERV_DOLOCILA.NAZIV_OSEBA as Naziv_dol,REZERV_PROSTORI.NAZIV_OSEBA as Naziv_sob '+
                'from REZERV_PROSTORI,REZERV_DOLOCILA '+
                'where REZERV_PROSTORI.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID'+
                 ' and REZERV_PROSTORI.DOLOCILO_ID = REZERV_DOLOCILA.DOLOCILO_ID'+
                 ' and REZERV_DOLOCILA.DATUM_ZAC >= '+FormatSQLDate(Date)+
                 ' and REZERV_PROSTORI.PROSTOR_ID = '+IntToStr(tblProstor_L['PROSTOR_ID'])+
                ' order by REZERV_DOLOCILA.DATUM_ZAC'), 'dbRecepc'); }

    BlokOK := false;

    if sqlBlokSobe.Locate('PROSTOR_ID',tblProstor_L['PROSTOR_ID'],[]) then begin
      tblProstor_L['RezerviranaOd'] := Int(sqlBlokSobeDATUM_ZAC.AsDateTime);
      tblProstor_L['RezerviranaDo'] := Int(sqlBlokSobeDATUM_KON.AsDateTime);
      tblProstor_L['RezerviranaIme'] := sqlBlokSobeNAZIV_OSEBA.AsString;

      BlokOK := true;
    end;

    if sqlPremVnaprej.Locate('PROSTOR_ID',tblProstor_L['PROSTOR_ID'],[]) then begin
      if (not BlokOK) OR (tblProstor_LRezerviranaOd.AsDateTime>Int(sqlPremVnaprejDAT_ZAC.AsDateTime)) then begin
        tblProstor_L['RezerviranaOd'] := Int(sqlPremVnaprejDAT_ZAC.AsDateTime);
        tblProstor_L['RezerviranaDo'] := Int(sqlPremVnaprejDAT_KON.AsDateTime);
        tblProstor_L['RezerviranaIme'] := NazivGosta_prijava(sqlPremVnaprejPRIJAVA_ID.AsInteger, Drz);
        BlokOK := true;
      end;
    end;

    if sqlFizSobe.Locate('PROSTOR_ID',tblProstor_L['PROSTOR_ID'],[]) then begin
      if (not BlokOK) OR (tblProstor_LRezerviranaOd.AsDateTime>Int(sqlFizSobeDATUM_ZAC.AsDateTime)) then begin
        tblProstor_L['RezerviranaOd'] := Int(sqlFizSobeDATUM_ZAC.AsDateTime);
        tblProstor_L['RezerviranaDo'] := Int(sqlFizSobeDATUM_KON.AsDateTime);
        if Trim(sqlFizSobeNAZIV_sob.AsString) = '' then
          tblProstor_L['RezerviranaIme'] := sqlFizSobeNAZIV_dol.AsString
        else
          tblProstor_L['RezerviranaIme'] := sqlFizSobeNAZIV_sob.AsString;
        BlokOK := true;
      end;
    end;

    if (tblProstor_LSTATUS_N.AsInteger = 3) AND (tblProstor_LDAT_NEUPORAB_DO.AsDateTime > Date) AND
       ((not BlokOK) OR (tblProstor_LRezerviranaOd.AsDateTime>Int(tblProstor_LDAT_NEUPORAB_OD.AsDateTime))) then begin
      tblProstor_L['RezerviranaOd'] := Int(tblProstor_LDAT_NEUPORAB_OD.AsDateTime);
      tblProstor_L['RezerviranaDo'] := Int(tblProstor_LDAT_NEUPORAB_DO.AsDateTime);
      tblProstor_L['RezerviranaIme'] := tblProstor_LOPOMBA_N.AsString;
      BlokOK := true;
    end;
  end;
end;

procedure TdmListe.tblSQL_OdhodiCalcFields(DataSet: TDataSet);

  function PrijavaJeNosilec(Prijava : LongInt) : boolean;
  begin
    SQL_Racuni.Close;
    SQL_Racuni.paramByName('Prijava').AsInteger:=Prijava;
    SQL_Racuni.Open;

    Result := not (SQL_Racuni.Eof AND SQL_Racuni.Bof);
    SQL_Racuni.Close;
  end;

  function PrijavaJePovezana(Prijava : LongInt) : boolean;
  begin
    SQL_Racuni_prij.Close;
    SQL_Racuni_prij.paramByName('Prijava').AsInteger:=Prijava;
    SQL_Racuni_prij.Open;

    Result := not (SQL_Racuni_prij.Eof AND SQL_Racuni_prij.Bof);
    SQL_Racuni_prij.Close;
  end;

  function ZnesekPosamicnihStoritev(Prijava : LongInt) : Double;
  var
    V : double;
  begin
    Result := 0;

    SQL_Posamicne_prij.Close;
    SQL_Posamicne_prij.paramByName('Prijava').AsInteger := Prijava;
    SQL_Posamicne_prij.ParamByName('VValuta').AsInteger := VodilnaValuta_prm;
    SQL_Posamicne_prij.Open;

    while not SQL_Posamicne_prij.Eof do begin

      if SQL_Posamicne_prijVALUTA_ID.AsInteger = VodilnaValuta_prm then
        V := SQL_Posamicne_prijVREDNOST.AsFloat
      else
        V := Tolarska_Cena(0, SQL_Posamicne_prijVREDNOST.AsFloat,
                              SQL_Posamicne_prijVALUTA_ID.AsInteger,
                              Date);

      Result := Result + V;

      SQL_Posamicne_prij.Next;
    end;
    SQL_Posamicne_prij.Close;
  end;

begin
  if PrijavaJeNosilec(tblSQL_OdhodiPRIJAVA_ID.AsInteger) then
    tblSQL_Odhodi['VmesnoPlacilo'] := 'DA'
  else if PrijavaJePovezana(tblSQL_OdhodiPRIJAVA_ID.AsInteger) then
    tblSQL_Odhodi['VmesnoPlacilo'] := 'da'
  else
    tblSQL_Odhodi['VmesnoPlacilo'] := '';

  tblSQL_Odhodi['DatumPrih'] := Int(tblSQL_OdhodiDAT_PRI.AsDateTime);

  tblSQL_Odhodi['Znes_posamicnih'] := ZnesekPosamicnihStoritev(tblSQL_OdhodiPRIJAVA_ID.AsInteger);

  if (tblSQL_OdhodiOBROKI.AsString='100') then
    tblSQL_Odhodi['Postrezba'] := 'BB'
  else
    tblSQL_Odhodi['Postrezba'] := '';

end;

procedure TdmListe.tblPrijave_XFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
  {Accept := tblPrijavePRIJAVLJEN.AsString <> 'S';}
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

procedure TdmListe.tblSQL_PrijaveABCFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);

  function RojstniDanOK : boolean;
  var
    D,M,Y,
    D1,M1,Y1,
    D2,M2,Y2 : word;
  begin
    Result := true;

    try
      DecodeDate(tblSQL_PrijaveABCDAT_ROJSTVA.AsDateTime, Y,M,D);
      DecodeDate(DatumOd, Y1,M1,D1);
      DecodeDate(DatumDo, Y2,M2,D2);

      if (M1=M2) AND (M1=M) then
        Result := (D >= D1) AND (D <= D2)

      else if (M >= M1) AND (M <= M2) then begin
        if M = M1 then
          Result := D >= D1
        else if M = M2 then
          Result := D <= D2
        else
          Result := true;
      end
      else
        Result := false;
    except
    end;
  end;

  function FilterMZO_OK : boolean;
  begin
    Result := true;

    case filterMZO of
      1 : Result := tblSQL_PrijaveABCSPOL.AsString = 'M';
      2 : Result := tblSQL_PrijaveABCSPOL.AsString = 'Z';
      3 : Result := tblSQL_PrijaveABCJE_OTROK.AsInteger = 1;
    end;
  end;

  function KriticniOK : boolean;
  begin
    Result := tblSQL_PrijaveABCCENASTOR.AsFloat = 0;
  end;

begin
  if filterRD then
    Accept := RojstniDanOK;

  if filterKR then
    Accept := KriticniOK;

  if Accept AND (filterMZO > 0) then
    Accept := FilterMZO_OK;
end;

procedure TdmListe.sqlPrispeliCalcFields(DataSet: TDataSet);
var
  Pog : Integer;
begin
  if SkrijPogodbeneCene(sqlPrispeliPOGODBA_ID.AsInteger) then
    sqlPrispeliCena.AsString := 'xxxxx'
  else
    sqlPrispeliCena.AsString := FormatFloat('##,###,##0.00',sqlPrispeliCENASTOR.AsFloat);


  if sqlPrispeliOBROKI.AsString = '100' then
    sqlPrispeliPostrezba.AsString := 'BB'
  else if sqlPrispeliOBROKI.AsString = '110' then
    sqlPrispeliPostrezba.AsString := 'HB-K'
  else if sqlPrispeliOBROKI.AsString = '101' then
    sqlPrispeliPostrezba.AsString := 'HB-V'
  else if sqlPrispeliOBROKI.AsString = '111' then
    sqlPrispeliPostrezba.AsString := 'FB'
  else if sqlPrispeliOBROKI.AsString = '211' then
    sqlPrispeliPostrezba.AsString := 'BOD'
  else
    sqlPrispeliPostrezba.AsString := '--';

  if sqlPrispeliPOPUST_ODS.AsFloat <> 0 then
    sqlPrispeliProcentPop.AsString := FormatFloat('##,###,##0.00',sqlPrispeliPOPUST_ODS.AsFloat);

  if (sqlPrispeliPOGODBA_ID.Value=0) OR (sqlPrispeliPOGODBA_ID.Value>IND_CENIK) then
    Pog := IND_CENIK
  else
    Pog := sqlPrispeliPOGODBA_ID.AsInteger;
  sqlPrispeli['Cenik'] := NazivCenika(Pog);

  if (Recepcija_prm = 'KRKA_ZDR') AND (sqlPrispeliTIP_STALNOSTI_ID.AsInteger>=1) then
    sqlPrispeli['StatusG'] := Trim(NazivTipStalnosti(sqlPrispeliTIP_STALNOSTI_ID.AsInteger) + ' ' +
                              sqlPrispeliSTATUS.AsString)
  else
    sqlPrispeli['StatusG'] := sqlPrispeliSTATUS.AsString;


  if sqlPrispeliREZERVACIJA_ID.AsInteger <> 0 then begin
    try
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select coalesce(REZERV_DOLOCILA.NAR_PARTNER_ID,REZERVACIJA.NAR_PARTNER_ID) NAR_PARTNER_ID, PARTNER.NAZIV, PLACILO.TIP_PLACILO, '+
                         'REZERVACIJA.DOKUMENT, REZERVACIJA.NOSILEC_ID, OSEBJE.NAZIV as NOSILEC, REZERVACIJA.NAZIV_OSEBA '+
                  'from REZERVACIJA '+
                       'left outer join REZERV_DOLOCILA on REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID '+
                                                     ' and REZERV_DOLOCILA.DOLOCILO_ID = '+IntToStr(sqlPrispeliDOLOCILO.AsInteger) +
                       'left outer join PLACILO on REZERVACIJA.PLACILO_ID=PLACILO.TIP_PLACILO_ID '+
                       'left outer join PARTNER on PARTNER.PARTNER_ID = coalesce(REZERV_DOLOCILA.NAR_PARTNER_ID,REZERVACIJA.NAR_PARTNER_ID) '+
                       'left outer join OSEBJE on REZERVACIJA.NOSILEC_ID = OSEBJE.OSEBA_ID '+
                  'where REZERVACIJA.REZERVACIJA_ID='+IntToStr(sqlPrispeliREZERVACIJA_ID.AsInteger)), 'dbRecepc');

      if not dmSQL.Prazno then begin

        if Recepcija_prm = 'HIT' then
          sqlPrispeli['Nosilec'] := dmSQL.SQL.FieldByName('NAZIV_OSEBA').AsString
        else if dmSQL.SQL.FieldByName('NOSILEC_ID').AsInteger <> 0 then
          sqlPrispeli['Nosilec'] := dmSQL.SQL.FieldByName('NOSILEC').AsString;


        if ((Trim(dmSQL.SQL.FieldByName('NAZIV').AsString)<>'')OR
            (Trim(dmSQL.SQL.FieldByName('TIP_PLACILO').AsString)<>'')OR
            (Trim(dmSQL.SQL.FieldByName('DOKUMENT').AsString)<>''))  then
          sqlPrispeli['Placilo'] := Trim(dmSQL.SQL.FieldByName('NAZIV').AsString) + ' ' +
                                    Trim(dmSQL.SQL.FieldByName('TIP_PLACILO').AsString) + ' ' +
                                    Trim(dmSQL.SQL.FieldByName('DOKUMENT').AsString);
      end;
    except
    end;
  end;


  try
//--- Zaèasno odmaknjeno!!!!
//    sqlHoroskop.Close;
//    sqlHoroskop.paramByName('Rojen').AsDateTime:=sqlPrispeliDAT_ROJSTVA.AsDateTime;
//    sqlHoroskop.Open;
//
//    if not (sqlHoroskop.Eof AND sqlHoroskop.Bof) then
//      sqlPrispeliAstro_simbol.AsString :=sqlHoroskopSIMBOL.AsString;
//    sqlHoroskop.Close;
  except
  end;
end;

procedure TdmListe.sqlAktivRezCalcFields(DataSet: TDataSet);
begin
  { dolocitev avansa }
  SqlAvansRezerv.Close;
  SqlAvansRezerv.paramByName('Rezervacija').AsInteger:= sqlAktivRez['REZERVACIJA_ID'];
  SqlAvansRezerv.Open;

  if (not (SqlAvansRezerv.EOF AND SqlAvansRezerv.BOF)) AND
     (SqlAvansRezervDOLOCILO.AsInteger=sqlAktivRez['DOLOCILO_ID']) then
    sqlAktivRez['ZnesekAvansa'] := SqlAvansRezervZNESEK.AsFloat
  else
    sqlAktivRez['ZnesekAvansa'] := 0;
  SqlAvansRezerv.Close;
end;

procedure TdmListe.tblSQL_PrijaveABCCalcFields(DataSet: TDataSet);
var
  Pog : Integer;
begin
  if (Recepcija_prm = 'OLIMJE') OR (Recepcija_prm='KRKA_ZDR') then begin
    try
      dmSQL.Query('select TEL from PROSTOR '+
                  'where OBRAT_ID='+IntToStr(tblSQL_PrijaveABCOBRAT_ID.AsInteger)+
                   ' and VRSTA_PROSTORA=0 '+
                   ' and PROSTOR_ID='+IntToStr(tblSQL_PrijaveABCPROSTOR_ID.AsInteger), 'dbRecepc');
      if not dmSQL.Prazno then
        tblSQL_PrijaveABC['Telefon'] := dmSQL.SQL.FieldByName('TEL').AsInteger;
    except
    end;
  end;

  if (tblSQL_PrijaveABCPOGODBA_ID.Value=0) OR (tblSQL_PrijaveABCPOGODBA_ID.Value>IND_CENIK) then
    Pog := IND_CENIK
  else
    Pog := tblSQL_PrijaveABCPOGODBA_ID.AsInteger;
  tblSQL_PrijaveABC['Cenik'] := NazivCenika(Pog);

  if SAVA_Tocka_prm AND (tblSQL_PrijaveABCCRM.AsInteger=1) then begin
    tblSQL_PrijaveABCSTATUS_CRM.AsString := {'CRM '+} NazivCRM_razreda(tblSQL_PrijaveABCNIVO_CLANSTVA.AsInteger) + ' ' +
                                            tblSQL_PrijaveABCSTATUS.AsString;
  end
  else
    tblSQL_PrijaveABCSTATUS_CRM.AsString := tblSQL_PrijaveABCSTATUS.AsString;

end;

procedure TdmListe.sqlInvertiCalcFields(DataSet: TDataSet);
var
  S,M,Z,K : integer;

  function PrikaziMZ(N : Integer; MZ : string) : string;
  begin
    Result := '';
    if N<>0 then begin
      Result := ' ' + IntToStr(N) + MZ;
    end;
  end;

begin
  if (Sob_lez=1) then
    sqlInvertiBLOKIRANE.AsInteger := sqlInvertiB.AsInteger * sqlInvertiKAPACITETA_L.AsInteger
  else
    sqlInvertiBLOKIRANE.AsInteger := sqlInvertiB.AsInteger;

  if (Sob_lez=1) then
    sqlInvertiZAKUP.AsInteger := sqlInvertiZ.AsInteger * sqlInvertiKAPACITETA_L.AsInteger
  else
    sqlInvertiZAKUP.AsInteger := sqlInvertiZ.AsInteger;

  if (Sob_lez=1) then
    sqlInvertiPONUDBE.AsInteger := sqlInvertiPON.AsInteger * sqlInvertiKAPACITETA_L.AsInteger
  else
    sqlInvertiPONUDBE.AsInteger := sqlInvertiPON.AsInteger;

  if (Sob_lez=1) OR (not PrikazTP_MZ_OK) then begin
    sqlInverti['StZasedeno'] := FormatFloat('0.##',sqlInvertiZ_S.Value);
    sqlInverti['StPotrjeno'] := FormatFloat('0.##',sqlInvertiP_S.Value);
    sqlInverti['StZas_rez'] := FormatFloat('0.##',sqlInvertiZ_S.Value + sqlInvertiP_S.Value);
    sqlInverti['StRezervirano'] := FormatFloat('0.##',sqlInvertiR_S.Value);
    sqlInverti['StProsto'] := FormatFloat('0.##',sqlInvertiF_S.Value-sqlInvertiZAKUP.Value-sqlInvertiPONUDBE.Value-sqlInvertiBLOKIRANE.Value);
  end
  else begin
    sqlInverti['StZasedeno'] := IntToStr(sqlInvertiZ_S.AsInteger)+' '+PrikaziMZ(sqlInvertiZ_M.AsInteger,'m')+
                                                                      PrikaziMZ(sqlInvertiZ_Z.AsInteger,'z');

    sqlInverti['StPotrjeno'] := IntToStr(sqlInvertiP_S.AsInteger)+' '+PrikaziMZ(sqlInvertiP_M.AsInteger,'m')+
                                                                      PrikaziMZ(sqlInvertiP_Z.AsInteger,'z');

    sqlInverti['StZas_rez'] := IntToStr(sqlInvertiZ_S.AsInteger + sqlInvertiP_S.AsInteger)+' '+
                                                  PrikaziMZ(sqlInvertiZ_M.AsInteger+sqlInvertiP_M.AsInteger,'m')+
                                                  PrikaziMZ(sqlInvertiZ_Z.AsInteger+sqlInvertiP_Z.AsInteger,'z');

    sqlInverti['StRezervirano'] := IntToStr(sqlInvertiR_S.AsInteger)+' '+PrikaziMZ(sqlInvertiR_M.AsInteger,'m')+
                                                                         PrikaziMZ(sqlInvertiR_Z.AsInteger,'z');

    sqlInverti['StProsto'] := IntToStr(sqlInvertiF_S.AsInteger-sqlInvertiZAKUP.AsInteger-sqlInvertiPONUDBE.Value-sqlInvertiBLOKIRANE.Value)+' '+
                                                  PrikaziMZ(sqlInvertiF_M.AsInteger,'m')+
                                                  PrikaziMZ(sqlInvertiF_Z.AsInteger,'z');

  {  K := 2;
    S := sqlInvertiKAPACITETA.AsInteger - sqlInvertiZ_S.AsInteger
                                        - sqlInvertiP_S.AsInteger
                                        - sqlInvertiR_S.AsInteger;


    M := sqlInvertiZ_M.AsInteger + sqlInvertiP_M.AsInteger + sqlInvertiR_M.AsInteger;
    Z := sqlInvertiZ_Z.AsInteger + sqlInvertiP_Z.AsInteger + sqlInvertiR_Z.AsInteger;

    if M mod K <> 0 then
      S := S - (M div K) -1
    else
      S := S - (M div K);
    M := M mod K;

    if Z mod K <> 0 then
      S := S - (Z div K) -1
    else
      S := S - (Z div K);
    Z := Z mod K;

    sqlInverti['StProsto'] := IntToStr(S)+' '+PrikaziMZ(M,'m')+PrikaziMZ(Z,'z');  }

  end;
end;

procedure TdmListe.sqlOdhodi_rezCalcFields(DataSet: TDataSet);
begin
  if sqlOdhodi_rezOZNAKA.AsString = 'R' then
    sqlOdhodi_rezOpis.AsString := PrevedenTekst('Rezervacije')
  else if sqlOdhodi_rezOZNAKA.AsString = 'N' then
    sqlOdhodi_rezOpis.AsString := PrevedenTekst('Najem')
  else
    sqlOdhodi_rezOpis.AsString := PrevedenTekst('Prijave');
end;

function TdmListe.PodajImeExcel(IniDir,IniFileName : string; var ImeDat : string) : boolean;
begin
  SaveExcel.Filter := 'Excel csv|*.csv';
  SaveExcel.DefaultExt := 'csv';
  SaveExcel.InitialDir := IniDir;
  SaveExcel.FileName := IniFileName;
  ImeDat := IniFileName;

  Result := SaveExcel.Execute AND (Length(SaveExcel.FileName)<>0);

  if Result then
    ImeDat := SaveExcel.FileName;

end;

function TdmListe.PodajImeExcel_xls(IniDir,IniFileName : string; var ImeDat : string) : boolean;
begin
  SaveExcel.Filter := 'Excel xlsx|*.xlsx';
  SaveExcel.DefaultExt := 'xlsx';
  SaveExcel.InitialDir := IniDir;
  SaveExcel.FileName := IniFileName;
  ImeDat := IniFileName;

  Result := SaveExcel.Execute AND (Length(SaveExcel.FileName)<>0);

  if Result then
    ImeDat := SaveExcel.FileName;

end;


end.

