unit DataDolocila;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, DataDolocilaOsnova, DB, Provider, DBClient, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.NetEncoding, System.StrUtils, FormROpombe,
  System.RegularExpressions, Generics.Collections, Generics.Defaults, System.Math;

type TTabelaOpisWordPonudbe = array of array of string;

type
  TStoritve = class // Prijavnina, taksa,...
    VrstaStoritve: Integer;
    StoritevID: Integer;
    Naziv: string;
    DatumOd : TDateTime;
    DatumDo : TDateTime;
    StDni: Integer; // Zaradi prijavnine
    Kolicina: Integer;
    Cena: Double;
    Popust: Double;
    Vrednost: Double;
    TarifaID: Integer;
    TarifaProc: Double;
    ObratID: Integer;
  end;

type
  TdmDolocila = class(TdmDolocilaOsnova)
    dsDolocila: TDataSource;
    SQLMaxRez_id: TFDQuery;
    tblDolocilaZadnjasprememba: TStringField;
    tblDolocilaFizicnaSoba: TIntegerField;
    tblDolocilaObrat: TStringField;
    tblDolocilaNazivtipagosta: TStringField;
    tblDolocilaNazivtipaprograma: TStringField;
    tblDolocilaNazivtipaprostora: TStringField;
    sqlLomljenCenik: TFDQuery;
    sqlLomljenCenikCENA: TFloatField;
    sqlLomljenCenikCENIK_AI: TFloatField;
    sqlLomljenCenikDAT_VELJ_OD: TDateTimeField;
    sqlLomljenCenikDAT_VELJ_DO: TDateTimeField;
    tblDolocilaNazivprodajnegakanala: TStringField;
    sqlLomi_MsSql: TFDQuery;
    FloatField1: TFloatField;
    FloatField2: TFloatField;
    DateTimeField1: TDateTimeField;
    DateTimeField2: TDateTimeField;
    tblDol_Opombe: TFDQuery;
    tblDol_OpombeREZERVACIJA_ID: TFloatField;
    tblDol_OpombeDOLOCILO_ID: TFloatField;
    tblDolocilaSteviloOseb: TStringField;
    tblDolocilatpN: TStringField;
    sqlCenaS: TFDQuery;
    sqlCenaSVREDNOST: TFloatField;
    sqlCenaSCENA: TFloatField;
    sqlCenaS_MsSql: TFDQuery;
    FloatField3: TFloatField;
    FloatField4: TFloatField;
    tblDol_OpombeOPOMBA2: TStringField;
    tblDol_OpombeOPOMBA_G: TStringField;
    tblDol_OpombeOPOMBA_Z2: TStringField;
    sqlR_obroki: TFDQuery;
    dsR_obroki: TDataSource;
    sqlR_obrokiREZERVACIJA_ID: TFloatField;
    sqlR_obrokiZNESEK: TFloatField;
    sqlR_obrokiDATUM: TDateTimeField;
    sqlR_obrokiREZ_POLOZ_ID: TFloatField;
    sqlInsertRS_Dnevni: TFDQuery;
    sqlPodaljsajRS_Dnevni: TFDQuery;
    sqlVrednostRez: TFDQuery;
    sqlVrRez_osn: TFDQuery;
    sqlPonubdaRez: TFDQuery;
    sqlPonubdaRezVRSTA_STORITVE: TFloatField;
    sqlPonubdaRezSTORITEV_ID: TFloatField;
    sqlPonubdaRezPOGODBA_ID: TFloatField;
    sqlPonubdaRezDNI: TFloatField;
    sqlPonubdaRezOSEB: TFloatField;
    sqlPonubdaRezCENA: TFloatField;
    sqlPonubdaRezVRED: TFloatField;
    sqlUpdateRS_Dnevni: TFDQuery;
    sqlInsertRS_Dnevni_OdlDS: TFDQuery;
    sqlPodaljsajRS_Dnevni_OldDS: TFDQuery;
    sqlUpdateRS_Dnevni_OldDS: TFDQuery;
    sqlVrednostRez_OldDS: TFDQuery;
    sqlVrRez_osn_OldDS: TFDQuery;
    sqlPonubdaRez_OldDS: TFDQuery;
    sqlRSD_SM_kuhinja: TFDQuery;
    sqlRSD_SM_kuhinjaREZERVACIJA_ID: TFloatField;
    sqlRSD_SM_kuhinjaDOLOCILO_ID: TFloatField;
    sqlRSD_SM_kuhinjaID_PROFIL: TFloatField;
    sqlRSD_SM_kuhinjaVRSTA_STORITVE: TFloatField;
    sqlRSD_SM_kuhinjaSTORITEV_ID: TFloatField;
    sqlRSD_SM_kuhinjaDATUM: TDateTimeField;
    sqlRSD_SM_kuhinjaOBROKI: TStringField;
    sqlRSD_SM_kuhinjaPOGODBA_ID: TFloatField;
    sqlRSD_SM_kuhinjaKUHINJA_ID: TFloatField;
    sqlRSD_SM_kuhinjaKUHINJA_ID_K: TFloatField;
    sqlRSD_SM_kuhinjaKUHINJA_ID_V: TFloatField;
    sqlRSD_SM_kuhinjaSIF_KUH_Z: TFloatField;
    sqlRSD_SM_kuhinjaSIF_KUH_K: TFloatField;
    sqlRSD_SM_kuhinjaSIF_KUH_V: TFloatField;
    sqlRSD_SM_kuhinjaNOVI_KUH_Z: TFloatField;
    sqlRSD_SM_kuhinjaNOVI_KUH_K: TFloatField;
    sqlRSD_SM_kuhinjaNOVI_KUH_V: TFloatField;
    sqlPonudbaTT: TFDQuery;
    sqlPonudbaTTDATUM_ZAC: TDateTimeField;
    sqlPonudbaTTDATUM_KON: TDateTimeField;
    sqlPonudbaTTSTOSEB: TFloatField;
    sqlPonudbaTTOBRAT_ID: TFloatField;
    sqlVR_BB: TFDQuery;
    sqlVR_BBVR: TFloatField;
    sqlVR_BBN_VR: TFloatField;
    sqlPonudbaTT_old: TFDQuery;
    sqlPonudbaTTSTORITEV_ID: TFloatField;
    sqlPonTT_osn: TFDQuery;
    sqlPonubdaRez_html: TFDQuery;
    sqlPonubdaRez_htmlVRSTA_STORITVE: TFloatField;
    sqlPonubdaRez_htmlSTORITEV_ID: TFloatField;
    sqlPonubdaRez_htmlPOGODBA_ID: TFloatField;
    sqlPonubdaRez_htmlDATUM_OD: TDateTimeField;
    sqlPonubdaRez_htmlDATUM_DO: TDateTimeField;
    sqlPonubdaRez_htmlDNI: TFloatField;
    sqlPonubdaRez_htmlOSEB: TFloatField;
    sqlPonubdaRez_htmlPOPUST: TFloatField;
    sqlPonubdaRez_htmlCENA: TFloatField;
    sqlPonubdaRez_htmlVRED: TFloatField;
    sqlPonubdaDodatno: TFDQuery;
    sqlPonubdaDodatnoNAZIV: TStringField;
    sqlPonubdaDodatnoKOLICINA: TFloatField;
    sqlPonubdaDodatnoCENA: TFloatField;
    sqlPonubdaRez_html_old: TFDQuery;
    FloatField5: TFloatField;
    FloatField6: TFloatField;
    FloatField7: TFloatField;
    DateTimeField3: TDateTimeField;
    DateTimeField4: TDateTimeField;
    FloatField8: TFloatField;
    FloatField9: TFloatField;
    FloatField10: TFloatField;
    FloatField11: TFloatField;
    FloatField12: TFloatField;
    sqlVrRez_osn_old_RS: TFDQuery;
    sqlPonubdaOpombe: TFDQuery;
    sqlPonubdaOpombeNAZIV: TStringField;
    sqlPonubdaOpombeKOLICINA: TFloatField;
    sqlPonubdaOpombeCENA: TFloatField;
    sqlVrRez_osn_MsSql_x: TFDQuery;
    sqlPodaljsajRS_Dnevni_MsSQL: TFDQuery;
    sqlInsertRS_Dnevni_MsSQL: TFDQuery;
    sqlUpdateRS_Dnevni_MsSQL: TFDQuery;
    sqlPonubdaRez_MsSql: TFDQuery;
    sqlPonubdaRez_html_MsSql: TFDQuery;
    tblDolocilaPomembnost: TStringField;
    sqlUpdateRS_samo_kuh: TFDQuery;
    sqlVrRez_osn_x: TFDQuery;
    sqlPonubdaRez_htmlOBRAT_ID: TFloatField;
    procedure tblDolocilaNewRecord(DataSet: TDataSet);
    procedure tblDolocilaBeforeEdit(DataSet: TDataSet);
    procedure tblDolocilaBeforePost(DataSet: TDataSet);
    procedure tblDolocilaPOPUST_IDChange(Sender: TField);
    procedure tblDolocilaPARTNER_IDChange(Sender: TField);
    procedure tblDolocilaBeforeDelete(DataSet: TDataSet);
    procedure tblDolocilaKOLIKO_SOBChange(Sender: TField);
    procedure tblDolocilaVRSTA_PROSTORAChange(Sender: TField);
    procedure dmOsnovaCreate(Sender: TObject);
    procedure tblDolocilaCalcFields(DataSet: TDataSet);
    procedure tblDolocilaBeforeCancel(DataSet: TDataSet);
    procedure tblDolocilaFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure tblDolocilaAfterPost(DataSet: TDataSet);
    procedure sqlDDolocilaBeforeOpen(DataSet: TDataSet);
    procedure tblDolocilaAfterDelete(DataSet: TDataSet);
    procedure sqlDDolocilaAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
    FPrejsnjiObrat       : Integer;
    FPrejsnjiVrstaProsta : Integer;
    FPrejsnjeObdobjeOd   : TDateTime;
    FPrejsnjeObdobjeDo   : TDateTime;
    FPrejsnjiTipSobe     : Integer;
    FPrejsnjiM_Z         : Integer;


    FPrejsnjiP_ID,FPrejsnjiPP_ID,FPrejsnjiD_ID,FPrejsnjiTG_ID,FPrejsnjiTP_ID,FPrejsnjiPK_ID,FPrejsnjiTT,FPrejsnjiPrij : integer;
    FPrejsnjiG_ID : Double;
    FPrejsnjiNAZ,FPrejsnjiSG,FPrejsnjiO_P,FPrejsnjiO_O,FPrejsnjiO,FPrejsnjiD,FPrejsnjiF,FPrejsnjiZL,
    FPrejsnjiO1,FPrejsnjiO2,FPrejsnjiOG,FPrejsnjiOZ,FPrejsnjiOZ2 : string;
    TempDolociloBuffer : Array of Variant;
    QRplaciloKoda: string;
    HtmlParametri:Variant;


    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
    { napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
      'naziv=seznam polj za kljuc' }
    procedure PopraviGosta; { popravi naziv in spol }

    function NajdiHtmlMedKomentarji (pHTML: WideString; pStartString, pEndString: string): WideString;
    function ObstajaQRznesek(pHTML: WideString): String;
 public
    { Public declarations }
    SprozenPost_Insert,SprozenPost_Modif,SprozenModif_storitev : boolean;
    StOsnSob_razbij : integer;
    OpombaJePolna : boolean;
    RecKopija : TrecBuf;
//    RecKopija : array[0..3000] of PChar;
    DatumZac_direkt,DatumKon_direkt : TDateTime;
    TipProstor_direkt : Integer;

    FPrejsnjeSteviloSob  : Integer;
    FPrejsnjeSteviloOseb : Integer;

    PrvoSteviloSob  : Integer;
    PrvoSteviloOseb : Integer;
    OperacijaStorno      : boolean;


    var frmOpombeDolocila: TfrmROpombe;

    function NovaSifraSQL(Rezervacija:Integer):Integer;

    function  SinhronizirajTabelo(pRezId,pDolId:Integer):Boolean;

    procedure StorniranjeDolocila(var R_prehod : Integer);

    procedure PopraviKontingent(ID : integer);

    procedure SpremembaStatusaDolocila(St1,St2 : string; NaPotrjeno:Boolean);
    procedure SpremembaStatusaDolocilRezervacije(St1,St2 : string; NaPotrjeno:Boolean);
    procedure SpremembaStatusaRezervacije_Kontingent(ID : integer);


    procedure SpremembaPogodbeDolocilRezervacije(Rez, Pog,Part, TT,Prij : LongInt);

    procedure IzpisVWord(Kaj, RezDol_id: Integer; Seznam, Mail: boolean; pTipIzdelave: Integer; var pVzorec: string; var pHtml: WideString; var pDokumentNaziv: string; var pCurrVerzija: string; pJS, pPlacnikID: Integer); overload;
    procedure IzpisVWord(Kaj, RezDol_id: Integer; Seznam, Mail: boolean); overload;
    function PosliMail_html(Rez,JS : integer; Naziv_OS, Email_OS, Email_gost, PotW : string) : boolean;

    { Izpise tekoce dolocilo. Predpostavlja, da je tudi glava rezervacije postavljena !}
    procedure IzpisPoloznice(ID : integer; Seznam : boolean);

    function PreveriStevilkoGosta(JaviNapako:Boolean):Boolean;
    function DolociProcentPop_ProvPartnerja : Double;
    function JePopustDovoljen(RezDol_id : integer) : boolean;
    function DolociProcentProvPartnerja : Double;

    function IndeksOdObrokov(Obroki : string) : Integer;
    function ObrokiOdIndeksa(Ind : integer) : string;
    function DolociObrokeGledeNa(OBROK_P,OBROK_O : string) : string;

    function PodajVrednostRezervacije(Rez,Dol, VrsS, StorId, CenAi : Integer; var Valuta : integer; ID_OdrasliOtrok:Integer) : double;
    function VrednostRezervacije(Rez,Dol, VS : integer; Verzija : string; var Valuta : integer) : double;

    function ZapisiRezerv_storitve_DnevneCene(REZERVACIJA_ID, DOLOCILO_ID, OBRAT_ID : integer;
                                               DATUM_ZAC, DATUM_KON : TDateTime;
                                               KOLIKO_OSEB, TIP_PROSTORA : integer;
                                               Pog, VS, S_ID, C_AI, Val : integer;
                                               Cena, Pop : Double;
                                               Oblika, Kol, NacObr, Plac, Obrat : integer;
                                               FiksC : string;
                                               Obroki: string; SM_Z,SM_K,SM_V, Kol_Z,Kol_K,Kol_V : integer) : boolean;

    function tblDolocilaPostaviPost : boolean;
    procedure ShraniDolociloVBuffer();
    procedure KopirajDolociloIzBufferja();

    procedure RefreshDolocilo;
  end;

var
  dmDolocila: TdmDolocila;
const
  NullDate = -700000;

implementation

uses
  DataRezervacije, DataSobeRezervacije, DataStoritveRezervacije, AppGlob,
  DataProstori, RecpWord, RecpGlob, DataGosti, FormIzbiraDokumenta, IniFiles,
  DataSQL, DataTipiProstorov, DataGostiIzbira, DataKronologija, UnitListeREC,
  Global_params, UnitKonvertSQL, DataStor_Cenik, DataTecaji, DialogDolocila,
   DataPlacilaRez, UnitPrevod, DialogRezervacije, Service1,uServiceProvider,
  StrFunc, DialogRezerv_obroki, FormQR_Delfin_poloznica_upn,
  FormQR_Delfin_poloznica_UPN_QR, FormRezerv_poloznica, DataNapotnice;

{$R *.DFM}
(*
procedure TdmDolocila.PostaviRangeInKljuc2;
{ GLAVNA METODA ! Glede na prikaz in sort postavi range in kljuc }
var
  Kljuc : string;
begin
  tblDolocila.DisableControls;
  Kljuc := 'REZERVACIJA_ID;DOLOCILO_ID';
  if tblDolocila.IndexFieldNames <> Kljuc then
    tblDolocila.IndexFieldNames := Kljuc;
  tblDolocila.SetRange([TekociPrikaz],[TekociPrikaz]);
  tblDolocila.EnableControls;
end;
*)

procedure TdmDolocila.RefreshDolocilo;
begin
  try
    if not dmDolocila.tblDolocila.active then
       dmDolocila.tblDolocila.active:=true
    else
       dmDolocila.tblDolocila.Refresh;
  except
    on E:exception do begin
      dmKronologija.VpisiKronologijo(0,AppGlob.Uporabnik,Now,
                   'NAPAKA ODPIRANJA DOLOÈILA - REZ:'+
                   IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+'/'+
                   IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger)+'/'+
                   IntToStr(dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger)+ ' - ' + E.message);
      dmDolocila.tblDolocila.active:=false;
      dmDolocila.tblDolocila.active:=true;
    end;
  end;
end;



procedure TdmDolocila.ShraniDolociloVBuffer();
var i,max : integer;
begin
  max := tblDolocila.Fields.Count -1;
  SetLength(TempDolociloBuffer,max+1);

  for i := 0 to max do
  begin
    TempDolociloBuffer[i] := tblDolocila.Fields[i].Value;
  end;
end;

procedure TdmDolocila.KopirajDolociloIzBufferja();
var i,max : integer;
begin
  max := tblDolocila.Fields.Count -1;
  for i := 0 to max do
      tblDolocila.fields[i].value:= TempDolociloBuffer[i];
end;

function TdmDolocila.IndeksOdObrokov(Obroki : string) : Integer;
begin
  if Obroki = '100' then
    Result := 1
  else if Obroki = '110' then
    Result := 2
  else if Obroki = '101' then
    Result := 3
  else if Obroki = '111' then
    Result := 4
  else
    Result := 0
end;

function TdmDolocila.ObrokiOdIndeksa(Ind : integer) : string;
begin
  case Ind of
    1 : Result := '100';
    2 : Result := '110';
    3 : Result := '101';
    4 : Result := '111';
    else Result := '000';
  end;
end;

function TdmDolocila.DolociObrokeGledeNa(Obrok_P,Obrok_O : string) : string;
begin
  if      ((Obrok_P='N') AND (Obrok_O='Z')) OR
          ((Obrok_P='Z') AND (Obrok_O='Z')) then
    Result := '100'

  else if ((Obrok_P='N') AND (Obrok_O='N')) then
    Result := '000'

  else if ((Obrok_P='V') AND (Obrok_O='Z')) OR
          ((Obrok_P='V') AND (Obrok_O='N')) then
    Result := '101'

  else if ((Obrok_P='N') AND (Obrok_O='K')) OR
          ((Obrok_P='Z') AND (Obrok_O='K')) then
    Result := '110'

  else
    Result := '111';
end;

procedure TdmDolocila.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
  'naziv=seznam polj za kljuc' }
begin
{  if MsSql then
    Seznam.Add('Po rezervaciji=REZERVACIJA_ID;DOLOCILO_ID')
  else
    Seznam.Add('Po rezervaciji=REZERVACIJA_ID;OBRAT_ID;TIP_PROSTORA;DATUM_ZAC');  }
end;

procedure TdmDolocila.tblDolocilaNewRecord(DataSet: TDataSet);
var
  Dat1_pog,Dat2_pog,Dat1_info,Dat2_info : TDateTime;
  Stat_pog,Op1,Op2 : string;
  ObrTT,ObrPrij, TG, TP, PK : Integer;

  procedure KopirajPodatke;
  var
    SifRez,SifDol,
    SifRez_osn,SifDol_osn : Integer;

    function CenikOK : boolean;
    begin
      Result := true;

      dmSQL.Query('select count(1) cnt '+
                  'from REZERV_STORITVE_DNEVNI RS inner join CENIk on CENIK.CENIK_AI = RS.CENIK_AI '+
                  'where RS.REZERVACIJA_ID='+IntToStr(SifRez_osn)+
                    ' and RS.DOLOCILO_ID='+IntToStr(SifDol_osn)+
                    ' and RS.vrsta_storitve=3', 'dbRecepc');
      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CNT').AsInteger<>0) then
        Result := true
      else begin
        Result := false;
//        MessageDlg(PrevedenTekst('Cenik je potekel'),mtError,[mbOk],0);
      end;
    end;

    procedure KopirajStoritve;
    begin
      with dmStoritveRezervacije do begin

        if CenikOK then

          try
            if JeRazbij then
              dmSQL.Exec(KonvertSQL.Prevedi_SQL(
                         'INSERT INTO REZERV_STORITVE_DNEVNI '+
                              '( REZERVACIJA_ID, DOLOCILO_ID, VRSTA_STORITVE, STORITEV_ID, '+
                              '  POGODBA_ID, VALUTA_ID, AG_POPUST_ODS, CENA, CENIK_AI, OBLIKA_STORITVE, '+
                              '  KOLICINA, FIKSNA_CENA, PLACNIK, OBRAT_ID, '+
                              '  ID_PROFIL,OPIS_PROFIL, DATUM, NAC_OBR_STORITEV, OBROKI, KUHINJA_ID,KUHINJA_ID_K,KUHINJA_ID_V, KOLIKO_Z,KOLIKO_K,KOLIKO_V) '+
                              '( SELECT '+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+','+
                                          IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+','+
                                         'VRSTA_STORITVE, STORITEV_ID, '+
                                         'POGODBA_ID, VALUTA_ID, AG_POPUST_ODS, CENA, CENIK_AI, OBLIKA_STORITVE, '+
                                         'case when VRSTA_STORITVE=3 then '+IntToStr(tblDolocilaKOLIKO_OSEB.AsInteger)+
                                             ' else KOLICINA end KOLICINA, '+
                                         'FIKSNA_CENA, PLACNIK, OBRAT_ID, '+
                                         'ID_PROFIL, OPIS_PROFIL, DATUM, NAC_OBR_STORITEV, OBROKI, KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V, '+
                                         'case when substr(OBROKI,1,1)<>''0'' then '+IntToStr(tblDolocilaKOLIKO_OSEB.AsInteger)+' else 0 end, '+
                                         'case when substr(OBROKI,2,1)<>''0'' then '+IntToStr(tblDolocilaKOLIKO_OSEB.AsInteger)+' else 0 end, '+
                                         'case when substr(OBROKI,3,1)<>''0'' then '+IntToStr(tblDolocilaKOLIKO_OSEB.AsInteger)+' else 0 end '+
                              '  FROM REZERV_STORITVE_DNEVNI '+
                          'where REZERVACIJA_ID='+IntToStr(SifRez_osn)+
                           ' AND DOLOCILO_ID='+IntToStr(SifDol_osn)+')'), 'dbRecepc')
            else
              dmSQL.Exec('INSERT INTO REZERV_STORITVE_DNEVNI '+
                              '( REZERVACIJA_ID, DOLOCILO_ID, VRSTA_STORITVE, STORITEV_ID, '+
                              '  POGODBA_ID, VALUTA_ID, AG_POPUST_ODS, CENA, CENIK_AI, OBLIKA_STORITVE, '+
                              '  KOLICINA, FIKSNA_CENA, PLACNIK, OBRAT_ID, '+
                              '  ID_PROFIL,OPIS_PROFIL, DATUM, NAC_OBR_STORITEV, OBROKI, KUHINJA_ID,KUHINJA_ID_K,KUHINJA_ID_V, KOLIKO_Z,KOLIKO_K,KOLIKO_V) '+
                              '( SELECT '+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+','+
                                          IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+','+
                                         'VRSTA_STORITVE, STORITEV_ID, '+
                                         'POGODBA_ID, VALUTA_ID, AG_POPUST_ODS, CENA, CENIK_AI, OBLIKA_STORITVE, '+
                                         'KOLICINA, FIKSNA_CENA, PLACNIK, OBRAT_ID, '+
                                         'ID_PROFIL, OPIS_PROFIL, DATUM, NAC_OBR_STORITEV, OBROKI, KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V, '+
                                         'KOLIKO_Z,KOLIKO_K,KOLIKO_V '+
                              '  FROM REZERV_STORITVE_DNEVNI '+
                          'where REZERVACIJA_ID='+IntToStr(SifRez_osn)+
                           ' AND DOLOCILO_ID='+IntToStr(SifDol_osn)+')', 'dbRecepc');

            if dmSQL.SQL.RowsAffected > 0 then begin
              dmSQL.Exec('INSERT INTO REZERV_STORITVE '+
                                   '( REZERVACIJA_ID, DOLOCILO_ID, VRSTA_STORITVE, STORITEV_ID, '+
                                     'POGODBA_ID, VALUTA_ID, AG_POPUST_ODS, OBRAT_ID, '+
                                     'CENA, CENIK_AI, OBLIKA_STORITVE, KOLICINA, FIKSNA_CENA, NAC_OBR_STORITEV, PLACNIK ) '+
                         '(select '+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+','+
                                    IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+','+
                                    'VRSTA_STORITVE, STORITEV_ID, '+
                                    'POGODBA_ID, VALUTA_ID, AG_POPUST_ODS, OBRAT_ID, '+
                                    'CENA, CENIK_AI, OBLIKA_STORITVE, KOLICINA, FIKSNA_CENA, NAC_OBR_STORITEV, PLACNIK '+
                          'from REZERV_STORITVE '+
                          'where REZERVACIJA_ID='+IntToStr(SifRez_osn)+
                           ' AND DOLOCILO_ID='+IntToStr(SifDol_osn)+')', 'dbRecepc');
            end;
          except
          end;
      end;
    end;

    procedure KopirajObroke;
    begin
      try
        if JeRazbij then
          dmSQL.Exec(KonvertSQL.Prevedi_SQL(
                     'insert into PRIJAVA_OBROKI '+
                           '(OBRAT_ID, DATUM, PRIJAVA_ID, KOLICINA_Z, KOLICINA_K, KOLICINA_V, '+
                            'DIETA, FLAMBE, REZERVACIJA_ID, DOLOCILO_ID) '+
                    '(select OBRAT_ID, DATUM'+
                          ', '+IntToStr(tblDolocilaKOLIKO_OSEB.AsInteger)+
                          ', decode(KOLICINA_Z,0,0,'+IntToStr(tblDolocilaKOLIKO_OSEB.AsInteger)+')'+
                          ', decode(KOLICINA_K,0,0,'+IntToStr(tblDolocilaKOLIKO_OSEB.AsInteger)+')'+
                          ', decode(KOLICINA_V,0,0,'+IntToStr(tblDolocilaKOLIKO_OSEB.AsInteger)+')'+
                          ', DIETA, FLAMBE, '+
                            IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+','+
                            IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                      ' from PRIJAVA_OBROKI '+
                      'where REZERVACIJA_ID='+IntToStr(SifRez_osn)+
                       ' AND DOLOCILO_ID='+IntToStr(SifDol_osn)+')'), 'dbRecepc')
        else
          dmSQL.Exec('insert into PRIJAVA_OBROKI '+
                           '(OBRAT_ID, DATUM, PRIJAVA_ID, KOLICINA_Z, KOLICINA_K, KOLICINA_V, '+
                            'DIETA, FLAMBE, REZERVACIJA_ID, DOLOCILO_ID) '+
                    '(select OBRAT_ID, DATUM, PRIJAVA_ID, KOLICINA_Z, KOLICINA_K, KOLICINA_V, '+
                            'DIETA, FLAMBE, '+
                            IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+','+
                            IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                      ' from PRIJAVA_OBROKI '+
                      'where REZERVACIJA_ID='+IntToStr(SifRez_osn)+
                       ' AND DOLOCILO_ID='+IntToStr(SifDol_osn)+')', 'dbRecepc');
      except
      end;
    end;

    procedure KopirajOpombe;
    begin
      {dmSQL.Query('select OPOMBA2, OPOMBA_G from REZERV_DOLOCILA '+
                   'where REZERVACIJA_ID='+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                    ' AND DOLOCILO_ID='+IntToStr(SifPrejDol), 'dbRecepc');
      if (not dmSQL.Prazno) AND ((dmSQL.SQL.FieldByName('OPOMBA2').AsString <> '') OR
                                 (dmSQL.SQL.FieldByName('OPOMBA_G').AsString <> '')) then begin}

        dlgDolocila.MemoHis2.Text := TrimRight(tblDolocilaOPOMBA.AsString + tblDolocilaOPOMBA2.AsString);
        dlgDolocila.MemoGis2.Text := TrimRight(tblDolocilaOPOMBA_G.AsString);
        dlgDolocila.MemoZis2.Text := TrimRight(tblDolocilaOPOMBA_Z.AsString + tblDolocilaOPOMBA_Z2.AsString);
{        dlgDolocila.Memo1.Text := TrimRight(tblDolocilaOPOMBA.AsString + tblDol_OpombeOPOMBA2.AsString);
        dlgDolocila.Memo2.Text := TrimRight(tblDol_OpombeOPOMBA_G.AsString);
        dlgDolocila.Memo4.Text := TrimRight(tblDolocilaOPOMBA_Z.AsString + tblDol_OpombeOPOMBA_Z2.AsString);}
        OpombaJePolna := true;
     { end; }

      try
       if g_ModulOpombe then begin
         dmSQL.Query('select AI from HIS_OPOMBE '+
                     ' where IZVOR_ID=4 '+
                       ' and ID='+IntToStr(SifRez_osn)+
                       ' and ID_D='+IntToStr(SifDol_osn), 'dbRecepc');

         while not dmSQL.SQL.EOF do begin
           dmGlaveRezervacij.frmOpombeRezervacije.KopirajOpombo(dmSQL.SQL.FieldByName('AI').AsInteger, tblDolocilaREZERVACIJA_ID.AsInteger, tblDolocilaDOLOCILO_ID.AsInteger);
//           frmOpombeDolocila.KopirajOpombo(dmSQL.SQL.FieldByName('AI').AsInteger, tblDolocilaREZERVACIJA_ID.AsInteger, tblDolocilaDOLOCILO_ID.AsInteger);

           dmSQL.SQL.Next;
         end;

       end;
      except
      end;
    end;

  var TempRecBuffer : TRecBuf;
  begin
    SifRez := tblDolocilaREZERVACIJA_ID.AsInteger;
    SifDol := tblDolocilaDOLOCILO_ID.AsInteger;

    //Move(RecKopija,tblDolocila.ActiveBuffer[0],tblDolocila.RecordSize);
    //TempRecBuffer := tblDolocila.ActiveBuffer;
    //Move(RecKopija,TempRecBuffer,tblDolocila.RecordSize);
    //KopirajZapis(tblDolocila);
    KopirajDolociloIzBufferja();

    SifRez_osn := tblDolocilaREZERVACIJA_ID.AsInteger;
    SifDol_osn := tblDolocilaDOLOCILO_ID.AsInteger;

    tblDolocila['REZERVACIJA_ID'] := SifRez;
    tblDolocila['DOLOCILO_ID'] := SifDol;
    tblDolocila['STATUS'] := '';
    tblDolocila['KORISTI_OSEB']:= 0;
    if tblDolocila['VRSTA_PROSTORA'] = null then
      tblDolocila['VRSTA_PROSTORA'] := 0;


    if JeRazbij then begin
      if tblDolocila['KOLIKO_SOB'] = tblDolocila['KOLIKO_OSEB'] then begin
        tblDolocila['KOLIKO_SOB']:= 1;
        tblDolocila['KOLIKO_OSEB']:= 1;
      end
      else begin
        tblDolocila['KOLIKO_SOB']:= 1;
        tblDolocila['KOLIKO_OSEB'] := SteviloOseb;
      end;
      tblDolocila['KOLIKO_OTROK'] := 0;
      tblDolocila['KOLIKO_OTROK_1'] := 0;
      tblDolocila['KOLIKO_OTROK_2'] := 0;
      tblDolocila['POPUST_ID']:= null;
      tblDolocila['POPUST_ID_1']:= null;
      tblDolocila['POPUST_ID_2']:= null;
      tblDolocila['POPUST_PROC']:= null;
      tblDolocila['POPUST_PROC_1']:= null;
      tblDolocila['POPUST_PROC_2']:= null;
    end
    else
      tblDolocila['DATUM_CREATE'] := Now;

    tblDolocilaBeforeEdit(DataSet);
    FPrejsnjeSteviloOseb:= tblDolocilaKOLIKO_OSEB.AsInteger;

    KopirajStoritve;
    if RezObroki_prm then
      KopirajObroke;
    KopirajOpombe;


  {
    tblDolocila['OBRAT_ID']       :=
    tblDolocila['DATUM_ZAC']      :=
    tblDolocila['DATUM_KON']      :=
    tblDolocila['PARTNER_ID']     :=
    tblDolocila['POGODBA_ID']     :=
    tblDolocila['GOST_ID']        :=
    tblDolocila['NAZIV_OSEBA']    :=
    tblDolocila['TIP_GOST_ID']    :=
    tblDolocila['TIP_PROGRAM_ID'] :=
    tblDolocila['TIP_PROSTORA']   :=
    tblDolocila['TIP_OBROK_P']    :=
    tblDolocila['TIP_OBROK_O']    :=
    tblDolocila['KOLIKO_SOB']     :=
    tblDolocila['KOLIKO_OSEB']    :=
    tblDolocila['ALI_ZASEDA_LEZ'] :=
    tblDolocila['SPOL']           :=


    tblDolocila['POPUST_ID']      :=
    tblDolocila['POPUST_PROC']    :=
    tblDolocila['POPUST_ZNES']    :=
    tblDolocila['POP_VALUTA_ID']  := VodilnaValuta_prm;
    tblDolocila['AKONTACIJA']     :=
    tblDolocila['AKONT_VALUTA_ID']:= VodilnaValuta_prm;
    tblDolocila['DATUM_AKONT']    :=
    tblDolocila['TIP_PLACILO_ID'] :=
    tblDolocila['OPOMBA']         :=

   }
  end;

  procedure PodajDirektnePodatke;
  begin
    tblDolocila['DATUM_ZAC']    := DatumZac_direkt;
    tblDolocila['DATUM_KON']    := DatumKon_direkt;
    tblDolocila['TIP_PROSTORA'] := TipProstor_direkt;
  end;

  function PodatkiIzPogodbe(Pog : LongInt; var D1,D2 : TDateTime; var Obr_TT,Obr_Prij : Integer;
                            var Stat,O1,O2 : string; var t_g,t_p,p_k : integer) : boolean;
  begin
    Result := false;
    try
      dmSQL.Query('select DAT_VELJ_OD,DAT_VELJ_DO, STATUS, OPOMBE,OPOMBA2, NAC_OBR_TT, NAC_OBR_PRIJAVNINA, TIP_GOST_ID, TIP_PROGRAM_ID, TIP_PK_ID '+
                   ' from POGODBA where POGODBA_ID='+IntToStr(Pog), 'dbRecepc');
      if not dmSQL.Prazno then begin
        Result := true;
        D1 := dmSQL.SQL.FieldByName('DAT_VELJ_OD').AsDateTime;
        D2 := dmSQL.SQL.FieldByName('DAT_VELJ_DO').AsDateTime;
        Stat:= dmSQL.SQL.FieldByName('STATUS').AsString;
        Obr_TT:= dmSQL.SQL.FieldByName('NAC_OBR_TT').AsInteger;
        Obr_Prij:= dmSQL.SQL.FieldByName('NAC_OBR_PRIJAVNINA').AsInteger;
        O1 := dmSQL.SQL.FieldByName('OPOMBE').AsString;
        O2 := dmSQL.SQL.FieldByName('OPOMBA2').AsString;
        t_g:= dmSQL.SQL.FieldByName('TIP_GOST_ID').AsInteger;
        t_p:= dmSQL.SQL.FieldByName('TIP_PROGRAM_ID').AsInteger;
        p_k:= dmSQL.SQL.FieldByName('TIP_PK_ID').AsInteger;
      end;
    except
    end;
  end;

  function TerminIzKontingenta(var D1,D2 : TDateTime) : boolean;
  begin
    Result := false;
    try
      dmSQL.Query('select min(RD.DATUM_ZAC) D_OD, max(RD.DATUM_KON) D_DO '+
                   ' from REZERVACIJA R '+
                        ' inner join REZERV_DOLOCILA RD on RD.REZERVACIJA_ID = R.REZERVACIJA_ID '+
                                                     ' and coalesce(RD.STATUS,'' '') <> ''S'''+
//                                                     ' and RD.OBRAT_ID = '+IntToStr(tblDolocilaOBRAT_ID.AsInteger) +
                  ' where R.POGODBA_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger) +
                   '  and R.STATUS = ''I''', 'dbRecepc');
      if not dmSQL.Prazno then begin
        D1 := dmSQL.SQL.FieldByName('D_OD').AsDateTime;
        D2 := dmSQL.SQL.FieldByName('D_DO').AsDateTime;
        Result := true;
      end;
    except
    end;
  end;

begin
  inherited;
    if (Recepcija_prm = 'TERME_MB') OR (Recepcija_prm = 'KRKA_ZDR') OR (Recepcija_prm = 'HIT') OR
     (Recepcija_prm = 'LARIX') OR (Recepcija_prm = 'OLIMJE') OR (DefStatusRez_prm='P') then
    tblDolocila['STATUS_D'] := 'P'
  else
    tblDolocila['STATUS_D'] := DefStatusRez_prm;
// Igor 03.06.2013 <<

  if RezZacJeDanes_prm then begin
    tblDolocila['DATUM_ZAC']   := Date;
    tblDolocila['DATUM_KON']   := Date+1;
  end;
  if dmGlaveRezervacij.JeNapotnica then begin
    tblDolocila['TIP_OBROK_P'] := ZacetniObrok_nap_prm{'K'};
    tblDolocila['TIP_OBROK_O'] := KoncniObrok_nap_prm{'Z'};
  end
  else begin
    tblDolocila['TIP_OBROK_P'] := ZacetniObrok_prm{'K''V'};
    tblDolocila['TIP_OBROK_O'] := KoncniObrok_prm{'Z'};
  end;

  tblDolocila['OBROKI'] := '100';
  tblDolocila['KORISTI_OSEB']:= 0;
  tblDolocila['KOLIKO_SOB']  := 1;
  tblDolocila['KOLIKO_OTROK']:= 0;
  tblDolocila['KOLIKO_OTROK_1']:= 0;
  tblDolocila['KOLIKO_OTROK_2']:= 0;
  tblDolocila['POPUST_ID']:= null;
  tblDolocila['POPUST_ID_1']:= null;
  tblDolocila['POPUST_ID_2']:= null;
  tblDolocila['POPUST_PROC']:= null;
  tblDolocila['POPUST_PROC_1']:= null;
  tblDolocila['POPUST_PROC_2']:= null;
  if (DefaultZaseda_prm = 'D') OR dmGlaveRezervacij.JeNapotnica then
    tblDolocila['ALI_ZASEDA_LEZ'] := 'D'
  else
    tblDolocila['ALI_ZASEDA_LEZ'] := 'N';
  tblDolocila['SPOL']  := 'M';
  tblDolocila['POP_VALUTA_ID'] := VodilnaValuta_prm;
  tblDolocila['AKONT_VALUTA_ID'] := VodilnaValuta_prm;
  tblDolocilaAKONTACIJA.AsFloat := 0;

  if (Recepcija_prm<>'BLED_GHT') AND (not DefDrzavaNullRez_prm) then
    tblDolocila['DRZAVA_ID'] := DrzavaDomaci_prm;

  tblDolocilaDIETA.AsInteger := 0;
  tblDolocilaFLAMBE.AsInteger := 0;
  tblDolocila['NAC_OBR_TT'] := ObracunTT_prm;
  tblDolocila['NAC_OBR_PRIJAVNINA'] := ObracunTT_prm;
  tblDolocila['STATUS_GOSTA'] := 1;

  TG := 0;
  TP := 0;
  PK := 0;
  OpombaJePolna := false;

  if UporabiSQL then
    tblDolocila['DOLOCILO_ID'] := NovaSifraSQL(dmGlaveRezervacij.tblGlaveRezervacij['REZERVACIJA_ID'])
  else
    tblDolocila['DOLOCILO_ID'] := NovaSifra(dmGlaveRezervacij.tblGlaveRezervacij['REZERVACIJA_ID']);
  tblDolocila['REZERVACIJA_ID'] := dmGlaveRezervacij.tblGlaveRezervacij['REZERVACIJA_ID'];
  tblDolocila['OBRAT_ID']    := dmGlaveRezervacij.tblGlaveRezervacij['OBRAT_ID'];
  tblDolocila['PARTNER_ID']  := dmGlaveRezervacij.tblGlaveRezervacij['PARTNER_ID'];
  tblDolocila['POGODBA_ID']  := dmGlaveRezervacij.tblGlaveRezervacij['POGODBA_ID'];

  if ((Recepcija_prm<>'BLED_GHT') AND (not DefDrzavaNullRez_prm)) OR
     (tblDolocilaPARTNER_ID.AsInteger = 0) OR
     (dmGlaveRezervacij.SifraGosta <> 0) then
    tblDolocila['DRZAVA_ID']  := dmGlaveRezervacij.tblGlaveRezervacij['DRZAVA_ID'];

  dmGlaveRezervacij.JeKongres := false;
  if (dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger <> 0) AND
     PodatkiIzPogodbe(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger,
                      Dat1_pog,Dat2_pog, ObrTT,ObrPrij, Stat_pog, Op1,Op2,
                      TG, TP, PK) then begin

    dmGlaveRezervacij.JeKongres := JePosebnaPogodba(Stat_pog);
    tblDolocila['NAC_OBR_TT'] := ObrTT;
    tblDolocila['NAC_OBR_PRIJAVNINA'] := ObrPrij;


    if ((Recepcija_prm = 'LARIX') OR PrenosOpombePog_prm) AND (not JeKopija) then begin
 //     tblDolocilaOPOMBA.AsString := Op1;
 //     tblDol_OpombeOPOMBA2.AsString := Op2;
      //tblDolocilaOPOMBA2.AsString := Op2;
      dlgDolocila.Memohis2.Text := Op1 + Op2;
      if (tblDolocila['OPOMBA'] <> null) AND (tblDolocilaOPOMBA.AsString <> '') then
        dlgDolocila.Memohis2.Text := dlgDolocila.Memohis2.Text + ' ' + tblDolocilaOPOMBA.AsString;


      if ((Recepcija_prm='PALACE') OR KopiOpombeRec_G_prm) then
        dlgDolocila.MemoGis2.Lines := dlgDolocila.Memohis2.Lines
      else
        dlgDolocila.MemoGis2.Text := '';

      if KopiOpombeRec_Z_prm then
        dlgDolocila.MemoZis2.Lines := dlgDolocila.Memohis2.Lines
      else
        dlgDolocila.MemoZis2.Text := '';

      OpombaJePolna := true;
    end;
  end;


  if (Recepcija_prm='BLED_GHT') AND (dmGlaveRezervacij.tblGlaveRezervacijSTATUS.AsString = 'I') then begin
    tblDolocila['DRZAVA_ID']  := dmGlaveRezervacij.tblGlaveRezervacij['DRZAVA_ID'];
    tblDolocila['SPOL'] := dmGlaveRezervacij.tblGlaveRezervacijSPOL.AsString;
  end;

  if dmGlaveRezervacij.JeNapotnica AND (Recepcija_prm = 'DOBRNA') then begin
    tblDolocila['TIP_GOST_ID'] := 1;
    tblDolocila['TIP_PROGRAM_ID'] := 0;
    tblDolocila['TIP_PK_ID'] := 0;
  end
  else if dmGlaveRezervacij.JeNapotnica AND (Recepcija_prm = 'KRKA_ZDR') then begin
    tblDolocila['TIP_GOST_ID'] := 600;
    tblDolocila['TIP_PROGRAM_ID'] := 0;
    tblDolocila['TIP_PK_ID'] := 90;
    tblDolocila['DRZAVA_ID']  := DrzavaDomaci_prm;

    if dmNapotnice.sqlNapot_listaZZZS_ZDRAV.AsString = 'N' then
      tblDolocila['TIP_PROGRAM_ID'] := 42
    else if dmNapotnice.sqlNapot_listaZZZS_ZDRAV.AsString = 'D' then
      tblDolocila['TIP_PROGRAM_ID'] := 43
    else if dmNapotnice.sqlNapot_listaZZZS_ZDRAV.AsString = 'Z' then
      tblDolocila['TIP_PROGRAM_ID'] := 70;

    if dmNapotnice.sqlNapot_listaDAT_ZDRAVNIK.AsDateTime >= tblDolocila['DATUM_ZAC'] then begin
      tblDolocila['DATUM_ZAC'] := Int(dmNapotnice.sqlNapot_listaDAT_ZDRAVNIK.AsDateTime);
    end;

    tblDolocila['OPOMBA'] := dmNapotnice.sqlNapot_listaOPOMBA.AsString;



  end
  {else if dmGlaveRezervacij.JeNapotnica AND (Recepcija_prm = 'KRKA_ZDR') then begin
    tblDolocila['TIP_GOST_ID'] := 3;
    tblDolocila['TIP_PROGRAM_ID'] := 5;
  end}
  else if (Recepcija_prm = 'CATEZ') then begin
    if tblDolocilaPARTNER_ID.AsInteger<>0 then
      tblDolocila['TIP_GOST_ID'] := 0
    else
      tblDolocila['TIP_GOST_ID'] := 1;
    tblDolocila['TIP_PROGRAM_ID'] := 0;
    tblDolocila['TIP_PK_ID'] := 0;
  end
  else begin
    tblDolocila['TIP_GOST_ID'] := 0;
    tblDolocila['TIP_PROGRAM_ID'] := 0;
    tblDolocila['TIP_PK_ID'] := 0;
  end;

  if (Recepcija_prm = 'HIT') AND (not Prevedi_prm) then begin
    tblDolocila['TIP_GOST_ID'] := 1;
    if tblDolocilaOBRAT_ID.AsInteger=1101011 then
      tblDolocila['TIP_PROGRAM_ID'] := 3
    else if tblDolocilaOBRAT_ID.AsInteger=1102012 then
      tblDolocila['TIP_PROGRAM_ID'] := 2
    else
      tblDolocila['TIP_PROGRAM_ID'] := 0;

    //tblDolocila['TIP_PK_ID'] := 38;
  end;

  if dmGlaveRezervacij.JeNapotnica then begin
    if DefTG_nap_prm <> 0 then
      tblDolocila['TIP_GOST_ID'] := DefTG_nap_prm;
    if (DefTP_nap_prm <> 0) and (tblDolocila['TIP_PROGRAM_ID']=0) then
      tblDolocila['TIP_PROGRAM_ID'] := DefTP_nap_prm;
    if DefPK_nap_prm <> 0 then
      tblDolocila['TIP_PK_ID'] := DefPK_nap_prm;
  end
  else begin
    if DefTG_rez_prm <> 0 then
      tblDolocila['TIP_GOST_ID'] := DefTG_rez_prm;
    if DefTP_rez_prm <> 0 then
      tblDolocila['TIP_PROGRAM_ID'] := DefTP_rez_prm;
    if DefPK_rez_prm <> 0 then
      tblDolocila['TIP_PK_ID'] := DefPK_rez_prm;
  end;

  if TG <> 0 then
    tblDolocila['TIP_GOST_ID'] := TG;
  if TP <> 0 then
    tblDolocila['TIP_PROGRAM_ID'] := TP;
  if PK <> 0 then
    tblDolocila['TIP_PK_ID'] := PK;

  tblDolocila['VRSTA_PROSTORA'] := 0;
  tblDolocila['TIP_PROSTORA'] := 0;
//  tblDolocila['POPUST_ID'] := 0;
  tblDolocila['OBROKI'] := DolociObrokeGledeNa(tblDolocilaTIP_OBROK_P.AsString,tblDolocilaTIP_OBROK_O.AsString);
  FPrejsnjiObrat := 0;
  FPrejsnjiVrstaProsta := 0;
  FPrejsnjeSteviloSob := 0;
  FPrejsnjeSteviloOseb:= 0;
  PrvoSteviloSob  := 0;
  PrvoSteviloOseb := 0;
  FPrejsnjeObdobjeOd := 0;
  FPrejsnjeObdobjeDo := 0;
  FPrejsnjiTipSobe   := 0;
  FPrejsnjiM_Z       := $FF;

  FPrejsnjiP_ID := 0;
  FPrejsnjiPP_ID := 0;
  FPrejsnjiG_ID := 0;
  FPrejsnjiNAZ := '';
  FPrejsnjiD_ID := 0;
  FPrejsnjiSG := '';

  FPrejsnjiTG_ID := 0;
  FPrejsnjiTP_ID := 0;
  FPrejsnjiPK_ID := 0;
  FPrejsnjiTT := 0;
  FPrejsnjiPrij := 0;

  FPrejsnjiO_P := '';
  FPrejsnjiO_O := '';
  FPrejsnjiO := '';
  FPrejsnjiD := '';
  FPrejsnjiF := '';
  FPrejsnjiZL := '';

  FPrejsnjiO1 := '';
  FPrejsnjiO2 := '';
  FPrejsnjiOG := '';
  FPrejsnjiOZ := '';
  FPrejsnjiOZ2:= '';


  PopraviGosta;

  if JeKopija then
    KopirajPodatke
  else if JeDirekt then
    PodajDirektnePodatke;

  if (dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger <> 0) AND
     (not JeKopija) AND (dmGlaveRezervacij.JeKongres) then begin   { KONGRES }
    if TerminIzKontingenta(Dat1_info,Dat2_info) then begin
      if Dat1_info >= Date then
        tblDolocila['DATUM_ZAC']    := Dat1_info;
      if Dat2_info >= Date then
        tblDolocila['DATUM_KON']    := Dat2_info;
    end
    else begin
      if Dat1_pog >= Date then
        tblDolocila['DATUM_ZAC']    := Dat1_pog;
      if Dat2_pog >= Date then
        tblDolocila['DATUM_KON']    := Dat2_pog;
    end;

    tblDolocila['NAZIV_OSEBA;SPOL'] := dmGlaveRezervacij.tblGlaveRezervacij['NAZIV_OSEBA;SPOL'];
    if dmGlaveRezervacij.SifraGosta <> 0 then begin
      tblDolocila['GOST_ID'] := dmGlaveRezervacij.SifraGosta;

      dmSQL.Query('SELECT STALNOST,OPOMBA,PARTNER_ID '+
                  'FROM GOST WHERE GOST_ID='+FloatToStr(dmGlaveRezervacij.SifraGosta), 'dbRecepc');
      if not dmSQL.Prazno then begin

        {tblDolocila['STATUS_GOSTA'] := StatusGosta(tblDolocilaGOST_ID.Value);}
        tblDolocila['STATUS_GOSTA'] := dmSQL.SQL.FieldByName('STALNOST').AsInteger;
        if Trim(dmSQL.SQL.FieldByName('OPOMBA').AsString) <> '' then
          tblDolocila['OPOMBA'] := dmSQL.SQL.FieldByName('OPOMBA').AsString;

        if (Recepcija_prm='DELFIN') and (dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger<>0) and (tblDolocilaPARTNER_ID.AsInteger=0) then begin
          tblDolocila['PARTNER_ID'] := dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger;
        end;
      end;
    end;
  end;

end;

function TdmDolocila.NovaSifraSQL(Rezervacija:Integer):Integer;
begin
  SQLMaxRez_id.Close;
  SQLMaxRez_id.ParamByName('REZERVACIJA').AsInteger := Rezervacija;
  SQLMaxRez_id.Open;
  Result := SQLMaxRez_id.FieldByName('MAXID').AsInteger+1;
  SQLMaxRez_id.Close;
end;

procedure TdmDolocila.tblDolocilaBeforeEdit(DataSet: TDataSet);
begin
  FPrejsnjiObrat      := tblDolocilaOBRAT_ID.AsInteger;
  FPrejsnjiVrstaProsta:= tblDolocilaVRSTA_PROSTORA.AsInteger;
  FPrejsnjeSteviloSob := tblDolocilaKOLIKO_SOB.AsInteger;
  FPrejsnjeSteviloOseb:= tblDolocilaKOLIKO_OSEB.AsInteger;
  FPrejsnjeObdobjeOd := tblDolocilaDATUM_ZAC.AsDateTime;
  FPrejsnjeObdobjeDo := tblDolocilaDATUM_KON.AsDateTime;
  FPrejsnjiTipSobe   := tblDolocilaTIP_PROSTORA.AsInteger;
  FPrejsnjiM_Z       := DolociM_Z;

  FPrejsnjiP_ID := tblDolocilaPARTNER_ID.AsInteger;
  FPrejsnjiPP_ID := tblDolocilaPOGODBA_ID.AsInteger;
  FPrejsnjiG_ID := tblDolocilaGOST_ID.Value;
  FPrejsnjiNAZ := tblDolocilaNAZIV_OSEBA.AsString;
  FPrejsnjiD_ID := tblDolocilaDRZAVA_ID.AsInteger;
  FPrejsnjiSG := tblDolocilaSTATUS_GOSTA.AsString;

  FPrejsnjiTG_ID := tblDolocilaTIP_GOST_ID.AsInteger;
  FPrejsnjiTP_ID := tblDolocilaTIP_PROGRAM_ID.AsInteger;
  FPrejsnjiPK_ID := tblDolocilaTIP_PK_ID.AsInteger;
  FPrejsnjiTT := tblDolocilaNAC_OBR_TT.AsInteger;
  FPrejsnjiPrij := tblDolocilaNAC_OBR_PRIJAVNINA.AsInteger;

  FPrejsnjiO_P := tblDolocilaTIP_OBROK_P.AsString;
  FPrejsnjiO_O := tblDolocilaTIP_OBROK_O.AsString;
  FPrejsnjiO := tblDolocilaOBROKI.AsString;
  FPrejsnjiD := tblDolocilaDIETA.AsString;
  FPrejsnjiF := tblDolocilaFLAMBE.AsString;
  FPrejsnjiZL := tblDolocilaALI_ZASEDA_LEZ.AsString;

  FPrejsnjiO1 := tblDolocilaOPOMBA.AsString;
//  FPrejsnjiO2 := TrimRight(tblDol_OpombeOPOMBA2.AsString);
//  FPrejsnjiOG := TrimRight(tblDol_OpombeOPOMBA_G.AsString);
  FPrejsnjiO2 := tblDolocilaOPOMBA2.AsString;
  FPrejsnjiOG := tblDolocilaOPOMBA_G.AsString;
  FPrejsnjiOZ := tblDolocilaOPOMBA_Z.AsString;
  FPrejsnjiOZ2:= TrimRight(tblDolocilaOPOMBA_Z2.AsString);
//  FPrejsnjiOZ2:= TrimRight(tblDol_OpombeOPOMBA_Z2.AsString);

end;

function TdmDolocila.tblDolocilaPostaviPost : boolean;
var
  FSedanjiObrat      : Integer;
  FSedanjeSteviloSob : Integer;
  FSedanjeSteviloOseb: Integer;
  FSedanjeObdobjeOd  : TDateTime;
  FSedanjeObdobjeDo  : TDateTime;
  FSedanjiTipSobe    : Integer;
  FSedanjiM_Z        : Integer;
  SezZas             : TList;
  FOd,FDo            : TDateTime;
  Modif, ModifDolocilo, ModifFacility : Boolean;
  K : integer;

  procedure Dodaj(Obr:Integer;DOd,DDo:TDateTime;Kol:Integer;S_OK:boolean);
  begin
    SezZas.Add(Pointer(TElSezZas.Create(Obr,DOd,DDo,Kol,S_OK)));
  end;

  function TestirajPoSeznamu:Boolean;
  var
    I, Koda, Kapaciteta  : Integer;
    Pozor,Zasedeno : boolean;
  begin
    Result := True;
    for I:=0 to SezZas.Count-1 do
      with TElSezZas(SezZas.Items[I]) do
        begin
          if Stevilo>0 then begin
            Koda := 0;
            if (dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger<>0) AND ObdelajZakup_prm then begin

              Pozor := (tblDolocila.State=dsInsert) OR
                       (FSedanjiObrat<>FPrejsnjiObrat) OR
                       (FSedanjeObdobjeOd < FPrejsnjeObdobjeOd) OR
                       (FSedanjeObdobjeDo > FPrejsnjeObdobjeDo) OR
                       (FSedanjeSteviloSob> FPrejsnjeSteviloSob);

              Koda := Zakup_Prosto(tblDolocilaOBRAT_ID.AsInteger, FSedanjiTipSobe,
                                   dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger,
                                   DatumOd, DatumDo,
                                   Stevilo, Pozor);
              if Koda = 2 then
                Result := false
            end;

            if Koda = 0 then begin
              if SobeOK then
                Result := AliSobeProste(DatumOd,DatumDo,Stevilo,FSedanjiTipSobe) and
                          dmSobeRezervacije.FizicneSobeProste(DatumOd,DatumDo)
              else
                Result := AliSobeProste(DatumOd,DatumDo,Stevilo,FSedanjiTipSobe);
            end;
          end
          else if (Stevilo=0) AND ProsteKapaciteteObrat_prm AND
                  (tblDolocilaTIP_GOST_ID.AsInteger <> TG_Individual_prm) AND (FPrejsnjiTG_ID = TG_Individual_prm) AND
                  (StatusPogodbe(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger)<>'S') then
            ObdelajZased_obrat(tblDolocilaOBRAT_ID.AsInteger,FSedanjiTipSobe,
                               tblDolocilaTIP_GOST_ID.AsInteger,
                               DatumOd,DatumDo,FSedanjeSteviloSob,
                               Kapaciteta,Zasedeno);


          if not Result then
            Exit;
        end;
  end;

  procedure ZasediInSprostiPoSeznamu;
  { zasedamo po novem tipu sobe, sproscamo po starem }
  var
    I : Integer;
    KolikoR,KolikoP : LongInt;
  begin
    for I:=0 to SezZas.Count-1 do
      with TElSezZas(SezZas.Items[I]) do
        if Stevilo>0 then
          begin
            dmGlaveRezervacij.DolociKoliko(Stevilo,KolikoR,KolikoP);
            ZasediSobe(Obrat,DatumOd,DatumDo,KolikoR,KolikoP,FSedanjiTipSobe,FSedanjiM_Z);
            if SobeOK then
              dmSobeRezervacije.ZasediFizicneSobe(DatumOd,DatumDo,FSedanjiM_Z);
          end
        else if Stevilo<0 then
          begin
            dmGlaveRezervacij.DolociKoliko(-Stevilo,KolikoR,KolikoP);
            OdZasediSobe(Obrat,DatumOd,DatumDo,KolikoR,KolikoP,FPrejsnjiTipSobe,FPrejsnjiM_Z);
            if SobeOK then
              dmSobeRezervacije.OdZasediFizicneSobe(DatumOd,DatumDo,FPrejsnjiM_Z);
          end;
  end;

  procedure ZasediPoSeznamu;
  var
    I : Integer;
    KolikoR,KolikoP : LongInt;
  begin
    for I:=0 to SezZas.Count-1 do
      with TElSezZas(SezZas.Items[I]) do
        if Stevilo>0 then
          begin
            dmGlaveRezervacij.DolociKoliko(Stevilo,KolikoR,KolikoP);
            ZasediSobe(Obrat,DatumOd,DatumDo,KolikoR,KolikoP,FSedanjiTipSobe,FSedanjiM_Z);
          end;
  end;

  procedure PobrisiSeznam;
  var
    I : Integer;
  begin
    for I:=0 to SezZas.Count-1 do
      TElSezZas(SezZas.Items[I]).Free;
    SezZas.Free;
  end;

  procedure ZapisiKronologijo;
  var
    tekst, opomba : string;
  begin
    if tblDolocila.State=dsInsert then
      tekst := 'VPIS NOVE REZERVACIJE - REZ:'
    else if tblDolocilaSTATUS.AsString = 'S' then
      tekst := 'STORNO REZERVACIJE    - REZ:'
    else
      tekst := 'SPREMEMBA REZERVACIJE - REZ:';

    opomba := '';
    if (FPrejsnjiO1 <> tblDolocilaOPOMBA.AsString) OR
       (FPrejsnjiO2 <> tblDolocilaOPOMBA2.AsString) OR
       (TrimRight(FPrejsnjiO2) <> TrimRight(Copy(dlgDolocila.Memohis2.Text,256,Length(dlgDolocila.Memohis2.Text)-255))) OR
       (TrimRight(FPrejsnjiOG) <> TrimRight(tblDolocilaOPOMBA_G.AsString)) OR
       (FPrejsnjiOG <> Copy(dlgDolocila.MemoGis2.Text,1,1000)) OR
       (FPrejsnjiOZ <> tblDolocilaOPOMBA_Z.AsString) OR
       (TrimRight(FPrejsnjiOZ2)<> TrimRight(tblDolocilaOPOMBA_Z2.AsString)) then begin
      opomba := ' opomba!';

      if (FPrejsnjiO1 <> tblDolocilaOPOMBA.AsString) OR
         (FPrejsnjiO2 <> tblDolocilaOPOMBA2.AsString) OR
         (TrimRight(FPrejsnjiO2) <> TrimRight(Copy(dlgDolocila.Memohis2.Text,256,Length(dlgDolocila.Memohis2.Text)-255))) then
        opomba := opomba + 'R';
//      if (FPrejsnjiOG <> tblDol_OpombeOPOMBA_G.AsString) then
      if (TrimRight(FPrejsnjiOG) <> TrimRight(Copy(dlgDolocila.MemoGis2.Text,1,1000))) then
        opomba := opomba + 'G';
      if (FPrejsnjiOZ <> tblDolocilaOPOMBA_Z.AsString) OR
         (TrimRight(FPrejsnjiOZ2)<> TrimRight(tblDolocilaOPOMBA_Z2.AsString)) OR
         (TrimRight(FPrejsnjiOZ2)<> TrimRight(Copy(dlgDolocila.MemoZis2.Text,151,Length(dlgDolocila.MemoZis2.Text)-150))) then
        opomba := opomba + 'W';
    end;

    dmKronologija.VpisiKronologijo(tblDolocilaOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                     tekst+
                     IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+'/'+
                     IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                     ' - '  + tblDolocilaNAZIV_OSEBA.AsString+
                     ' tip:'+ IntToStr(tblDolocilaTIP_PROSTORA.AsInteger)+
                     ' sob:'+ IntToStr(tblDolocilaKOLIKO_SOB.AsInteger)+
                     '/'  + IntToStr(tblDolocilaKOLIKO_OSEB.AsInteger)+
                     ' '  + DateToStr(tblDolocilaDATUM_ZAC.AsDateTime)+
                     '-'  + DateToStr(tblDolocilaDATUM_KON.AsDateTime)+
                     opomba);
  end;

  procedure PreveriInPostaviVezanoDolocilo;
  begin
    try
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select DOLOCILO_ID from REZERV_DOLOCILA '+
                  'where DATUM_KON = '+FormatSQLDate(tblDolocilaDATUM_ZAC.AsDateTime) +
                   ' and NAZIV_OSEBA = '+#39+tblDolocilaNAZIV_OSEBA.AsString +#39+
                   ' and nvl(STATUS,'''+' '+''')<>'''+'S''' +
                   ' and REZERVACIJA_ID='+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)), 'dbRecepc');
      if (not dmSQL.Prazno) {AND (dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger = tblDolocilaREZERVACIJA_ID.AsInteger)} then
        tblDolocilaSTATUS.AsString := 'V'
      else
        tblDolocilaSTATUS.AsString := '';

    except
    end;
  end;


  procedure PreveriInObdelajPakete;
  var
    dmSQLtmp : TdmSql;
    Cena, Popust : Double;
    CenaStor_str,Popust_str : string;
    Cen_AI,Oblika : integer;
  begin
    dmSQLtmp:=TdmSql.Create(nil);

    dmSQLtmp.Query('select REZERVACIJA_ID, DOLOCILO_ID, VRSTA_STORITVE, STORITEV_ID, POGODBA_ID, '+
                          'CENIK_AI, OBLIKA_STORITVE, KOLICINA, CENA, VALUTA_ID, AG_POPUST_ODS, OBRAT_ID '+
                   ' from REZERV_STORITVE '+
                  ' where OBLIKA_STORITVE = 1 '+
                    ' and VRSTA_STORITVE ='+IntToStr(Paketi)+
                    ' and REZERVACIJA_ID = '+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                    ' and DOLOCILO_ID = '+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger), 'dbRecepc');
    if not dmSQLtmp.SQL.Eof then begin
      while (not dmSQLtmp.SQL.Eof) do begin

        Cena := CenaStoritveNaDan_Paket(dmSQLtmp.SQL.FieldByName('POGODBA_ID').AsInteger,
                                        dmSQLtmp.SQL.FieldByName('OBRAT_ID').AsInteger,
                                        dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
                                        dmSQLtmp.SQL.FieldByName('STORITEV_ID').AsInteger,
                                        dmSQLtmp.SQL.FieldByName('VALUTA_ID').AsInteger,
                                        FSedanjeObdobjeOd, FSedanjeObdobjeDo,
                                        Cen_AI, Oblika);

        if dmSQLtmp.SQL.FieldByName('AG_POPUST_ODS').AsFloat <> 0 then
          Cena := Cena * (100-dmSQLtmp.SQL.FieldByName('AG_POPUST_ODS').AsFloat) / 100;

        str(Cena:15:5,CenaStor_str);

        dmsql.Exec('update REZERV_STORITVE set CENA = '+CenaStor_str+
                                            ', CENIK_AI = '+IntToStr(Cen_AI)+
                    ' where OBLIKA_STORITVE = 1 '+
                      ' and VRSTA_STORITVE = '+IntToStr(Paketi)+
                      ' and STORITEV_ID = '+IntToStr(dmSQLtmp.SQL.FieldByName('STORITEV_ID').AsInteger)+
                      ' and REZERVACIJA_ID = '+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                      ' and DOLOCILO_ID = '+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger), 'dbRecepc');

        dmSQLtmp.SQL.Next;
      end;

      dlgDolocila.PoazurirajGumbeStoritev;
    end;

    dmSQLtmp.Free;
    dmSQLtmp:=Nil;
  end;


  procedure PreveriInZamenjajKuhinjo;
  var
    Rocni, AllUpdate : boolean;
    SM_Z,SM_K,SM_V : integer;
  begin
    Rocni := false;
    AllUpdate := true;

    sqlRSD_SM_kuhinja.Close;
    sqlRSD_SM_kuhinja.ParamByName('R_Id').AsInteger := tblDolocilaREZERVACIJA_ID.AsInteger;
    sqlRSD_SM_kuhinja.ParamByName('D_Id').AsInteger := tblDolocilaDOLOCILO_ID.AsInteger;
    sqlRSD_SM_kuhinja.ParamByName('Stari_Obr_Id').AsInteger := FPrejsnjiObrat;
    sqlRSD_SM_kuhinja.ParamByName('Novi_Obr_Id').AsInteger := FSedanjiObrat;
    sqlRSD_SM_kuhinja.Open;

    while not sqlRSD_SM_kuhinja.Eof do begin

      if (sqlRSD_SM_kuhinjaKUHINJA_ID.AsInteger <> sqlRSD_SM_kuhinjaNOVI_KUH_Z.AsInteger) OR
         (sqlRSD_SM_kuhinjaKUHINJA_ID_K.AsInteger <> sqlRSD_SM_kuhinjaNOVI_KUH_K.AsInteger) OR
         (sqlRSD_SM_kuhinjaKUHINJA_ID_V.AsInteger <> sqlRSD_SM_kuhinjaNOVI_KUH_V.AsInteger) then begin

        if (not Rocni) AND
           ((sqlRSD_SM_kuhinjaKUHINJA_ID.AsInteger <> sqlRSD_SM_kuhinjaSIF_KUH_Z.AsInteger) OR
            (sqlRSD_SM_kuhinjaKUHINJA_ID_K.AsInteger <> sqlRSD_SM_kuhinjaSIF_KUH_K.AsInteger) OR
            (sqlRSD_SM_kuhinjaKUHINJA_ID_V.AsInteger <> sqlRSD_SM_kuhinjaSIF_KUH_V.AsInteger)) then begin

          Rocni := true;

          AllUpdate := MessageDlg(PrevedenTekst('Izbrana restavracija je roèno spremenjena. Portdi spremembo za novi obrat?'),mtConfirmation, [mbYes, mbNo], 0) = mrYes;

        end;

        if AllUpdate then begin
          SM_Z := sqlRSD_SM_kuhinjaNOVI_KUH_Z.AsInteger;
          SM_K := sqlRSD_SM_kuhinjaNOVI_KUH_K.AsInteger;
          SM_V := sqlRSD_SM_kuhinjaNOVI_KUH_V.AsInteger;
        end
        else begin
          if sqlRSD_SM_kuhinjaKUHINJA_ID.AsInteger <> sqlRSD_SM_kuhinjaSIF_KUH_Z.AsInteger then
            SM_Z := sqlRSD_SM_kuhinjaKUHINJA_ID.AsInteger
          else
            SM_Z := sqlRSD_SM_kuhinjaNOVI_KUH_Z.AsInteger;

          if sqlRSD_SM_kuhinjaKUHINJA_ID_K.AsInteger <> sqlRSD_SM_kuhinjaSIF_KUH_K.AsInteger then
            SM_K := sqlRSD_SM_kuhinjaKUHINJA_ID_K.AsInteger
          else
            SM_K := sqlRSD_SM_kuhinjaNOVI_KUH_K.AsInteger;

          if sqlRSD_SM_kuhinjaKUHINJA_ID_V.AsInteger <> sqlRSD_SM_kuhinjaSIF_KUH_V.AsInteger then
            SM_V := sqlRSD_SM_kuhinjaKUHINJA_ID_V.AsInteger
          else
            SM_V := sqlRSD_SM_kuhinjaNOVI_KUH_V.AsInteger;
        end;

        dmsql.Exec('update REZERV_STORITVE_DNEVNI RSD set RSD.KUHINJA_ID = '+IntToStr(SM_Z)+
                                                       ', RSD.KUHINJA_ID_K = '+IntToStr(SM_K)+
                                                       ', RSD.KUHINJA_ID_V = '+IntToStr(SM_V)+
                    ' where RSD.REZERVACIJA_ID = '+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                      ' and RSD.DOLOCILO_ID = '+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                      ' and RSD.ID_PROFIL = '+IntToStr(sqlRSD_SM_kuhinjaID_PROFIL.AsInteger)+
                      ' and RSD.VRSTA_STORITVE = '+IntToStr(sqlRSD_SM_kuhinjaVRSTA_STORITVE.AsInteger)+
                      ' and RSD.STORITEV_ID = '+IntToStr(sqlRSD_SM_kuhinjaSTORITEV_ID.AsInteger)+
                      ' and RSD.DATUM = '+FormatSQLDate(sqlRSD_SM_kuhinjaDATUM.AsDateTime), 'dbRecepc');

      end;




      sqlRSD_SM_kuhinja.Next;
    end;

    sqlRSD_SM_kuhinja.Close;
  end;


  procedure UpdateRezerv_storitve_DnevneCene;
  begin
    if ((tblDolocila.State<>dsInsert) OR (JeKopija)) AND
       (tblDolocilaSTATUS.AsString <> 'S') then

      try

        if FPrejsnjeSteviloOseb <> FSedanjeSteviloOseb then begin // Sprememba stevila oseb
          dmsql.Exec(KonvertSQL.Prevedi_SQL(
                     'update REZERV_STORITVE_DNEVNI set KOLICINA = KOLICINA + '+IntToStr(FSedanjeSteviloOseb - FPrejsnjeSteviloOseb)+
                                                     ', KOLIKO_Z = KOLIKO_Z + case when substr(OBROKI,1,1)<>''0'' then '+IntToStr(FSedanjeSteviloOseb - FPrejsnjeSteviloOseb)+' else 0 end '+
                                                     ', KOLIKO_K = KOLIKO_K + case when substr(OBROKI,2,1)<>''0'' then '+IntToStr(FSedanjeSteviloOseb - FPrejsnjeSteviloOseb)+' else 0 end '+
                                                     ', KOLIKO_V = KOLIKO_V + case when substr(OBROKI,3,1)<>''0'' then '+IntToStr(FSedanjeSteviloOseb - FPrejsnjeSteviloOseb)+' else 0 end '+
                      ' where VRSTA_STORITVE in (3) '+
                        ' and REZERVACIJA_ID = '+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                        ' and DOLOCILO_ID = '+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)), 'dbRecepc');
        end;

        if (FPrejsnjeObdobjeDo<=FSedanjeObdobjeOd) or (FPrejsnjeObdobjeOd>=FSedanjeObdobjeDo) then begin{ premik zunaj obmocja }
          // Zapis novih storitev in brisanje starih
          sqlPodaljsajRS_Dnevni.Close;
          sqlPodaljsajRS_Dnevni.ParamByName('Rez_Id').AsInteger := tblDolocilaREZERVACIJA_ID.AsInteger;
          sqlPodaljsajRS_Dnevni.ParamByName('Dol_Id').AsInteger := tblDolocilaDOLOCILO_ID.AsInteger;
          sqlPodaljsajRS_Dnevni.ParamByName('DatOd').AsDateTime := FSedanjeObdobjeOd;
          sqlPodaljsajRS_Dnevni.ParamByName('DatDo').AsDateTime := FSedanjeObdobjeDo-1;
          sqlPodaljsajRS_Dnevni.ParamByName('Datum').AsDateTime := FPrejsnjeObdobjeOd;
//          sqlPodaljsajRS_Dnevni.ParamByName('DatPak').AsDateTime := tblDolocilaDATUM_ZAC.AsDateTime;
          sqlPodaljsajRS_Dnevni.ParamByName('TP_Id').AsInteger := tblDolocilaTIP_PROSTORA.AsInteger;
          sqlPodaljsajRS_Dnevni.ParamByName('VS').AsInteger := 0;
          sqlPodaljsajRS_Dnevni.ParamByName('S_Id').AsInteger := 0;
          sqlPodaljsajRS_Dnevni.ExecSQL;

          dmsql.Exec('delete REZERV_STORITVE_DNEVNI '+
                      ' where (VRSTA_STORITVE in (3,4) OR OBLIKA_STORITVE = 1) '+
                        ' and DATUM between '+ FormatSQLDate(FPrejsnjeObdobjeOd) + ' and ' + FormatSQLDate(FPrejsnjeObdobjeDo-1) +
                        ' and REZERVACIJA_ID = '+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                        ' and DOLOCILO_ID = '+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger), 'dbRecepc');

          dmsql.Exec('update REZERV_STORITVE_DNEVNI set DATUM = '+FormatSQLDate(FSedanjeObdobjeOd)+
                      ' where VRSTA_STORITVE >= 5 AND OBLIKA_STORITVE = 0 '+
                        ' and REZERVACIJA_ID = '+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                        ' and DOLOCILO_ID = '+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger), 'dbRecepc');

        end
        else begin   { obmocji se vsaj delno prekrivata - obdelamo posamezne sekcije }
            { obmocje prekrivanja }
            if FSedanjeObdobjeOd<FPrejsnjeObdobjeOd then { premik zacetka nazaj }
              begin
    //                Dodaj(FSedanjiObrat,FSedanjeObdobjeOd,FPrejsnjeObdobjeOd,FSedanjeSteviloSob,true);
                sqlPodaljsajRS_Dnevni.Close;
                sqlPodaljsajRS_Dnevni.ParamByName('Rez_Id').AsInteger := tblDolocilaREZERVACIJA_ID.AsInteger;
                sqlPodaljsajRS_Dnevni.ParamByName('Dol_Id').AsInteger := tblDolocilaDOLOCILO_ID.AsInteger;
                sqlPodaljsajRS_Dnevni.ParamByName('DatOd').AsDateTime := FSedanjeObdobjeOd;
                sqlPodaljsajRS_Dnevni.ParamByName('DatDo').AsDateTime := FPrejsnjeObdobjeOd-1;
                sqlPodaljsajRS_Dnevni.ParamByName('Datum').AsDateTime := FPrejsnjeObdobjeOd;
//                sqlPodaljsajRS_Dnevni.ParamByName('DatPak').AsDateTime := tblDolocilaDATUM_ZAC.AsDateTime;
                sqlPodaljsajRS_Dnevni.ParamByName('TP_Id').AsInteger := tblDolocilaTIP_PROSTORA.AsInteger;
                sqlPodaljsajRS_Dnevni.ParamByName('VS').AsInteger := 0;
                sqlPodaljsajRS_Dnevni.ParamByName('S_Id').AsInteger := 0;
                sqlPodaljsajRS_Dnevni.ExecSQL;
              end
            else if FSedanjeObdobjeOd>FPrejsnjeObdobjeOd then { premik zacetka naprej }
              begin  { sprostimo nepokrito obdobje }
                dmsql.Exec('delete REZERV_STORITVE_DNEVNI '+
                            ' where (VRSTA_STORITVE in (3,4) OR OBLIKA_STORITVE = 1) '+
                              ' and DATUM between '+ FormatSQLDate(FPrejsnjeObdobjeOd) + ' and ' + FormatSQLDate(FSedanjeObdobjeOd-1) +
                              ' and REZERVACIJA_ID = '+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                              ' and DOLOCILO_ID = '+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger), 'dbRecepc');
              end;

            if FSedanjeObdobjeOd<>FPrejsnjeObdobjeOd then { premik zacetka }    // !!!! premik DS na zaèeni dan --> ni OK
              dmsql.Exec('update REZERV_STORITVE_DNEVNI set DATUM = '+FormatSQLDate(FSedanjeObdobjeOd)+
                          ' where VRSTA_STORITVE >= 5 AND OBLIKA_STORITVE = 0 '+
                            ' and REZERVACIJA_ID = '+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                            ' and DOLOCILO_ID = '+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger), 'dbRecepc');


            if FSedanjeObdobjeDo>FPrejsnjeObdobjeDo then { premik konca naprej }
              begin
  //                Dodaj(FSedanjiObrat,FPrejsnjeObdobjeDo,FSedanjeObdobjeDo,FSedanjeSteviloSob,true);
                sqlPodaljsajRS_Dnevni.Close;
                sqlPodaljsajRS_Dnevni.ParamByName('Rez_Id').AsInteger := tblDolocilaREZERVACIJA_ID.AsInteger;
                sqlPodaljsajRS_Dnevni.ParamByName('Dol_Id').AsInteger := tblDolocilaDOLOCILO_ID.AsInteger;
                sqlPodaljsajRS_Dnevni.ParamByName('DatOd').AsDateTime := FPrejsnjeObdobjeDo;
                sqlPodaljsajRS_Dnevni.ParamByName('DatDo').AsDateTime := FSedanjeObdobjeDo-1;
                sqlPodaljsajRS_Dnevni.ParamByName('Datum').AsDateTime := FPrejsnjeObdobjeDo-1;
//                sqlPodaljsajRS_Dnevni.ParamByName('DatPak').AsDateTime := tblDolocilaDATUM_ZAC.AsDateTime;
                sqlPodaljsajRS_Dnevni.ParamByName('TP_Id').AsInteger := tblDolocilaTIP_PROSTORA.AsInteger;
                sqlPodaljsajRS_Dnevni.ParamByName('VS').AsInteger := 0;
                sqlPodaljsajRS_Dnevni.ParamByName('S_Id').AsInteger := 0;
                sqlPodaljsajRS_Dnevni.ExecSQL;
              end
            else if FSedanjeObdobjeDo<FPrejsnjeObdobjeDo then { premik konca nazaj }
              begin { sprostimo nepokrito obdobje }
                dmsql.Exec('delete REZERV_STORITVE_DNEVNI '+
                            ' where (VRSTA_STORITVE in (3,4) OR OBLIKA_STORITVE = 1) '+
                              ' and DATUM between '+ FormatSQLDate(FSedanjeObdobjeDo) + ' and ' + FormatSQLDate(FPrejsnjeObdobjeDo-1) +
                              ' and REZERVACIJA_ID = '+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                              ' and DOLOCILO_ID = '+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger), 'dbRecepc');
              end;
        end;

        if (FSedanjiObrat<>FPrejsnjiObrat) then
          PreveriInZamenjajKuhinjo;


    except
      on E:exception do begin
        dmKronologija.VpisiKronologijo(0,AppGlob.Uporabnik,Now,
                     'NAPAKA SPREMEMBA REZERV_STORITVE_DNEVNI - REZ:'+
                     IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger)+'/'+
                     IntToStr(dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger)+ ' - ' + E.message);
      end;
    end;

  end;

  procedure UpdateRezerv_prostori;
  begin
//    if ((tblDolocila.State<>dsInsert) OR (JeKopija)) AND
//       (tblDolocilaSTATUS.AsString <> 'S') then
//
//      try
//        if FPrejsnjeSteviloOseb <> FSedanjeSteviloOseb then begin // Sprememba stevila oseb
//          dmsql.Exec(KonvertSQL.Prevedi_SQL(
//                     'update REZERV_PROSTORI set KOLIKO_OSEB = '+IntToStr(FSedanjeSteviloOseb)+
//                      ' where KOLIKO_OSEB = '+IntToStr(FPrejsnjeSteviloOseb)+
//                        ' and REZERVACIJA_ID = '+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
//                        ' and DOLOCILO_ID = '+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)), 'dbRecepc');
//        end;
//    except
//      on E:exception do begin
//        dmKronologija.VpisiKronologijo(0,AppGlob.Uporabnik,Now,
//                     'NAPAKA SPREMEMBA REZERV_PROSTORI - REZ:'+
//                     IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger)+'/'+
//                     IntToStr(dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger)+ ' - ' + E.message);
//      end;
//    end;
  end;

var
  Fokus : boolean;
  Rez, Dol : LongInt;
begin
  Result := false;

  if Length(dlgDolocila.Memohis2.Text) > 255 then begin
    tblDolocilaOPOMBA.AsString := Copy(dlgDolocila.Memohis2.Text,1,255);
    tblDolocilaOPOMBA2.AsString := Copy(dlgDolocila.Memohis2.Text,256,Length(dlgDolocila.Memohis2.Text)-255);
  end
  else begin
    tblDolocilaOPOMBA.AsString := Copy(dlgDolocila.Memohis2.Text,1,Length(dlgDolocila.Memohis2.Text));
    tblDolocilaOPOMBA2.AsString := '';
//    if MsSQL then
//      tblDol_OpombeOPOMBA2.AsString := ' '
//    else
//      tblDol_OpombeOPOMBA2.AsString := '';
  end;

  if Length(dlgDolocila.MemoZis2.Text) > 150 then begin
    tblDolocilaOPOMBA_Z.AsString := Copy(dlgDolocila.MemoZis2.Text,1,150);
    tblDolocilaOPOMBA_Z2.AsString := Copy(dlgDolocila.MemoZis2.Text,151,Length(dlgDolocila.MemoZis2.Text)-150);
  end
  else begin
    tblDolocilaOPOMBA_Z.AsString := Copy(dlgDolocila.MemoZis2.Text,1,Length(dlgDolocila.MemoZis2.Text));
  end;

  tblDolocilaOPOMBA_G.AsString := Copy(dlgDolocila.MemoGis2.Text,1,1000);

 { if Length(dlgDolocila.Memo1.Text) > 255 then begin
    tblDolocilaOPOMBA.AsString := Copy(dlgDolocila.Memo1.Text,1,255);
    tblDolocilaOPOMBA2.AsString := Copy(dlgDolocila.Memo1.Text,256,Length(dlgDolocila.Memo1.Text)-255);
  end
  else begin
    tblDolocilaOPOMBA.AsString := Copy(dlgDolocila.Memo1.Text,1,Length(dlgDolocila.Memo1.Text));
    if MsSQL then
      tblDolocilaOPOMBA2.AsString := ' '
    else
      tblDolocilaOPOMBA2.AsString := '';
  end;

  tblDolocilaOPOMBA_G.AsString := Copy(dlgDolocila.Memo2.Text,1,1000);}


  Modif := tblDolocila.Modified;
  ModifFacility := false;
  ModifDolocilo := false;
  SprozenPost_Modif := false;


  if dmGlaveRezervacij.JeNapotnica AND (not Modif) then begin
    if tblDolocila.State=dsInsert then
      SprozenPost_Insert := true;
    tblDolocila.Post;
    Result := true;
    Exit;
  end;

  FSedanjiObrat      := tblDolocilaOBRAT_ID.AsInteger;
  FSedanjeSteviloSob := tblDolocilaKOLIKO_SOB.AsInteger;
  FSedanjeSteviloOseb := tblDolocilaKOLIKO_OSEB.AsInteger;
  FSedanjeObdobjeOd := tblDolocilaDATUM_ZAC.AsDateTime;
  FSedanjeObdobjeDo := tblDolocilaDATUM_KON.AsDateTime;
  FSedanjiTipSobe := tblDolocilaTIP_PROSTORA.AsInteger;
  FSedanjiM_Z     := DolociM_Z;

  { poazuriramo stevilo rezerviranih sob }

  if tblDolocilaSTATUS.AsString = 'S' then
    Fokus := false
  else
    Fokus := true;

  if OperacijaStorno then
    Modif := True


  else begin

    if not PreveriPodatke(False,Fokus) then
      Exit

    else if dmGlaveRezervacij.NiPonudba AND
            ((tblDolocilaVRSTA_PROSTORA.AsInteger=0) OR
             ((FPrejsnjiVrstaProsta<>tblDolocilaVRSTA_PROSTORA.AsInteger) AND (FPrejsnjiVrstaProsta=0))
             ) then
      begin
        SezZas := TList.Create; { seznam sprememb v zasedanjih }
        if tblDolocila.State=dsInsert then { samo dodajanje }
          { poskusamo zasesti vse }
          begin
            if tblDolocilaVRSTA_PROSTORA.AsInteger=0 then
              Dodaj(FSedanjiObrat,FSedanjeObdobjeOd,FSedanjeObdobjeDo,FSedanjeSteviloSob,false);
            Modif := True;
          end

        else if FPrejsnjiVrstaProsta <> tblDolocilaVRSTA_PROSTORA.AsInteger then
          begin
            if tblDolocilaVRSTA_PROSTORA.AsInteger=0 then
              Dodaj(FSedanjiObrat,FSedanjeObdobjeOd,FSedanjeObdobjeDo,FSedanjeSteviloSob,false)
            else
              Dodaj(FPrejsnjiObrat,FPrejsnjeObdobjeOd,FPrejsnjeObdobjeDo,-FPrejsnjeSteviloSob,false);
            Modif := True;
          end

        else if (FSedanjiObrat<>FPrejsnjiObrat) then { spremenili smo obrat }
          begin { med starim in novim ni prekrivanja}
            { poskusamo zasesti vse novo }
            Dodaj(FSedanjiObrat,FSedanjeObdobjeOd,FSedanjeObdobjeDo,FSedanjeSteviloSob,false);
            { in sprostiti vse staro }
            Dodaj(FPrejsnjiObrat,FPrejsnjeObdobjeOd,FPrejsnjeObdobjeDo,-FPrejsnjeSteviloSob,false);
            Modif := True;
          end

        else if (FSedanjiTipSobe<>FPrejsnjiTipSobe) or { spremenili smo tip sobe }
                (FSedanjiM_Z<>FPrejsnjiM_Z) or { spremenili smo M - Z }
                (FPrejsnjeObdobjeDo<=FSedanjeObdobjeOd) or { premik zunaj obmocja }
                (FPrejsnjeObdobjeOd>=FSedanjeObdobjeDo) then
          begin { med starim in novim ni prekrivanja}
            { poskusamo zasesti vse novo }
            Dodaj(FSedanjiObrat,FSedanjeObdobjeOd,FSedanjeObdobjeDo,FSedanjeSteviloSob,true);
            { in sprostiti vse staro }
            Dodaj(FSedanjiObrat,FPrejsnjeObdobjeOd,FPrejsnjeObdobjeDo,-FPrejsnjeSteviloSob,true);
            Modif := True;
          end
        else { obmocji se vsaj delno prekrivata - obdelamo posamezne sekcije }
          begin
            { obmocje prekrivanja }
            FOd := FPrejsnjeObdobjeOd;
            FDo := FPrejsnjeObdobjeDo;
            if FSedanjeObdobjeOd<FPrejsnjeObdobjeOd then { premik zacetka nazaj }
              begin
                Dodaj(FSedanjiObrat,FSedanjeObdobjeOd,FPrejsnjeObdobjeOd,FSedanjeSteviloSob,true);
                Modif := True;
              end
            else if FSedanjeObdobjeOd>FPrejsnjeObdobjeOd then { premik zacetka naprej }
              begin  { sprostimo nepokrito obdobje }
                Dodaj(FSedanjiObrat,FPrejsnjeObdobjeOd,FSedanjeObdobjeOd,-FPrejsnjeSteviloSob,true);
                FOd := FSedanjeObdobjeOd; { zacetek prekrivanja premaknemo naprej }
                Modif := True;
              end;
            if FSedanjeObdobjeDo>FPrejsnjeObdobjeDo then { premik konca naprej }
              begin
                Dodaj(FSedanjiObrat,FPrejsnjeObdobjeDo,FSedanjeObdobjeDo,FSedanjeSteviloSob,true);
                Modif := True;
              end
            else if FSedanjeObdobjeDo<FPrejsnjeObdobjeDo then { premik konca nazaj }
              begin { sprostimo nepokrito obdobje }
                Dodaj(FSedanjiObrat,FSedanjeObdobjeDo,FPrejsnjeObdobjeDo,-FPrejsnjeSteviloSob,true);
                FDo := FSedanjeObdobjeDo; { konec prekrivanja premaknemo nazaj }
                Modif := True;
              end;
            { na obdobju, ki se prekriva, upostevamo spremembo stevila sob }
            Dodaj(FSedanjiObrat,FOd,FDo,FSedanjeSteviloSob-FPrejsnjeSteviloSob,false);
          end;

        { skusamo zasesti vsa pozitivna obmocja }
        if TestirajPoSeznamu then { zasedanje uspelo }
          begin
            ZasediInSprostiPoSeznamu;  { zasedemo in sprostimo morebitni visek }
            PobrisiSeznam;
            Modif := True;
          end
        else
          begin
            PobrisiSeznam;
            if Prevedi_prm then
              SplosnaNapaka('Upisan broj soba nije moguèe rezervisati !')
            else
              SplosnaNapaka('Podanega števila sob ni možno rezervirati !');
            Exit;
          end;
      end;
  end;

//  UpdateRezerv_storitve_DnevneCene;

  if Modif then begin
    if (Recepcija_prm='OLIMJE') AND (tblDolocilaSTATUS.AsString <> 'S') then
      PreveriInPostaviVezanoDolocilo;

    if (tblDolocila.State=dsInsert) OR
       (tblDolocilaSTATUS.AsString = 'S') OR
       (FSedanjiObrat<>FPrejsnjiObrat) OR
       (FSedanjiTipSobe<>FPrejsnjiTipSobe) OR { spremenili smo tip sobe }
       (FSedanjiM_Z<>FPrejsnjiM_Z) OR { spremenili smo M - Z }
       (FPrejsnjeObdobjeOd<>FSedanjeObdobjeOd) OR { premik zunaj obmocja }
       (FPrejsnjeObdobjeDo<>FSedanjeObdobjeDo) OR

       (FPrejsnjeSteviloSob <> tblDolocilaKOLIKO_SOB.AsInteger) OR
       (FPrejsnjeSteviloOseb <> tblDolocilaKOLIKO_OSEB.AsInteger) OR


       (FPrejsnjiP_ID <> tblDolocilaPARTNER_ID.AsInteger) OR
       (FPrejsnjiPP_ID <> tblDolocilaPOGODBA_ID.AsInteger) OR
       (FPrejsnjiG_ID <> tblDolocilaGOST_ID.Value) OR
       (FPrejsnjiNAZ <> tblDolocilaNAZIV_OSEBA.AsString) OR
       (FPrejsnjiD_ID <> tblDolocilaDRZAVA_ID.AsInteger) OR
       (FPrejsnjiSG <> tblDolocilaSTATUS_GOSTA.AsString) OR

       (FPrejsnjiTG_ID <> tblDolocilaTIP_GOST_ID.AsInteger) OR
       (FPrejsnjiTP_ID <> tblDolocilaTIP_PROGRAM_ID.AsInteger) OR
       (FPrejsnjiPK_ID <> tblDolocilaTIP_PK_ID.AsInteger) OR
       (FPrejsnjiTT <> tblDolocilaNAC_OBR_TT.AsInteger) OR
       (FPrejsnjiPrij <> tblDolocilaNAC_OBR_PRIJAVNINA.AsInteger) OR

       (FPrejsnjiO_P <> tblDolocilaTIP_OBROK_P.AsString) OR
       (FPrejsnjiO_O <> tblDolocilaTIP_OBROK_O.AsString) OR
       (FPrejsnjiO <> tblDolocilaOBROKI.AsString) OR
       (FPrejsnjiD <> tblDolocilaDIETA.AsString) OR
       (FPrejsnjiF <> tblDolocilaFLAMBE.AsString) OR
       (FPrejsnjiZL <> tblDolocilaALI_ZASEDA_LEZ.AsString) OR

       (FPrejsnjiO1 <> tblDolocilaOPOMBA.AsString) OR
       (TrimRight(FPrejsnjiO2) <> TrimRight(tblDolocilaOPOMBA2.AsString)) OR
       (TrimRight(FPrejsnjiO2) <> TrimRight(Copy(dlgDolocila.MemoHis2.Text,256,Length(dlgDolocila.MemoHis2.Text)-255))) OR
       (TrimRight(FPrejsnjiOG) <> TrimRight(tblDolocilaOPOMBA_G.AsString)) OR
       (TrimRight(FPrejsnjiOG) <> TrimRight(Copy(dlgDolocila.MemoGis2.Text,1,1000))) OR
       //(FPrejsnjiO2 <> tblDolocilaOPOMBA2.AsString) OR
       //(FPrejsnjiOG <> tblDolocilaOPOMBA_G.AsString) OR
       (FPrejsnjiOZ <> tblDolocilaOPOMBA_Z.AsString) OR
       (TrimRight(FPrejsnjiOZ2)<> TrimRight(tblDolocilaOPOMBA_Z2.AsString)) OR
       (TrimRight(FPrejsnjiOZ2)<> TrimRight(Copy(dlgDolocila.Memozis2.Text,151,Length(dlgDolocila.MemoHis2.Text)-150))) then begin

      tblDolocila['OSEBA_ID'] := AppGlob.Uporabnik;
      tblDolocila['DATUM_UPDATE'] := Now;
      ModifDolocilo := true;

      ZapisiKronologijo;

      if Facility AND
         ((FPrejsnjeObdobjeOd<>FSedanjeObdobjeOd) OR (FPrejsnjeObdobjeDo<>FSedanjeObdobjeDo) OR
          (TrimRight(FPrejsnjiOG) <> TrimRight(tblDolocilaOPOMBA_G.AsString)) OR
          (TrimRight(FPrejsnjiOG) <> TrimRight(Copy(dlgDolocila.MemoGis2.Text,1,1000))) ) then
        ModifFacility := true;


      if (Recepcija_prm='HIT') and (dmGlaveRezervacij.tblGlaveRezervacijOSEBA_ID.AsInteger = 9998) and
         ( (TrimLeft(TrimRight(FPrejsnjiO1)) <> TrimLeft(TrimRight(tblDolocilaOPOMBA.AsString))) OR
           (TrimLeft(TrimRight(FPrejsnjiO2)) <> TrimLeft(TrimRight(tblDolocilaOPOMBA2.AsString))) OR
           (TrimLeft(TrimRight(FPrejsnjiO2)) <> TrimLeft(TrimRight(Copy(dlgDolocila.MemoHis2.Text,256,Length(dlgDolocila.MemoHis2.Text)-255)))) ) then
        tblDolocilaAKONTACIJA.AsInteger := 1;

    end;

    if ((FSedanjiObrat<>FPrejsnjiObrat) OR (FPrejsnjeSteviloOseb <> tblDolocilaKOLIKO_OSEB.AsInteger)) AND
       ( (tblDolocila.state<>dsInsert) OR ((tblDolocila.state=dsInsert) AND JeKopija) ) then begin

      K := tblDolocilaKOLIKO_OSEB.AsInteger - FPrejsnjeSteviloOseb;

      dmsql.Exec(KonvertSQL.Prevedi_SQL(
                 'update PRIJAVA_OBROKI set OBRAT_ID='+IntToStr(FSedanjiObrat)+
                                         ', PRIJAVA_ID=PRIJAVA_ID+'+IntToStr(K)+
                                         ', KOLICINA_Z=decode(KOLICINA_Z,0,0,decode(sign(KOLICINA_Z+'+IntToStr(K)+'),1,KOLICINA_Z+'+IntToStr(K)+',0))'+
                                         ', KOLICINA_K=decode(KOLICINA_K,0,0,decode(sign(KOLICINA_K+'+IntToStr(K)+'),1,KOLICINA_K+'+IntToStr(K)+',0))'+
                                         ', KOLICINA_V=decode(KOLICINA_V,0,0,decode(sign(KOLICINA_V+'+IntToStr(K)+'),1,KOLICINA_V+'+IntToStr(K)+',0))'+
                 ' where REZERVACIJA_ID='+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                   ' and DOLOCILO_ID='+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)), 'dbRecepc');
    end;

    if ( (FPrejsnjeObdobjeDo-FPrejsnjeObdobjeOd) <> (FSedanjeObdobjeDo-FSedanjeObdobjeOd) ) AND
       ( (tblDolocila.state<>dsInsert) OR ((tblDolocila.state=dsInsert) AND JeKopija) ) then begin

      PreveriInObdelajPakete;

    end;

  end;

  if tblDolocila.State=dsInsert then
    SprozenPost_Insert := true;
  tblDolocila.Post;


  UpdateRezerv_storitve_DnevneCene;
//  UpdateRezerv_prostori;


  Rez := tblDolocilaREZERVACIJA_ID.AsInteger;
  Dol := tblDolocilaDOLOCILO_ID.AsInteger;

  if ModifDolocilo then begin

    if not SprozenPost_Insert then
      SprozenPost_Modif := true;


    if dmGlaveRezervacij.tblGlaveRezervacij.State=dsBrowse then begin
      dmGlaveRezervacij.tblGlaveRezervacij.Edit;
      dmGlaveRezervacij.tblGlaveRezervacijDATUM_UPDATE.AsDateTime := Now;
      dmGlaveRezervacij.tblGlaveRezervacij.Post;
    end
    else
      dmGlaveRezervacij.tblGlaveRezervacijDATUM_UPDATE.AsDateTime := Now;
  {      tblGlaveRezervacijDATUM_UPDATE.AsDateTime := Now;
            dmSQL.Exec('update REZERVACIJA set DATUM_UPDATE=' + FormatSQLDateTime(Now) +
                       ' where OBRAT_ID='+IntToStr(TekociObrat)+
                         ' and REZERVACIJA_ID='+IntToStr(dmSQL_R.SQL.FieldByName('REZERVACIJA_ID').AsInteger), 'dbRecepc')
  }

    if (Rez <> tblDolocilaREZERVACIJA_ID.AsInteger) OR (Dol <> tblDolocilaDOLOCILO_ID.AsInteger) then
      tblDolocila.Locate('REZERVACIJA_ID;DOLOCILO_ID', VarArrayOf([Rez,Dol]),[]);

  end;


  if Facility AND ModifFacility then
    dmSobeRezervacije.ObdelavaNadFizicnimiSobami(1,tblDolocilaREZERVACIJA_ID.AsInteger,tblDolocilaDOLOCILO_ID.AsInteger);


  Result := true;

end;


procedure TdmDolocila.tblDolocilaBeforePost(DataSet: TDataSet);
(*
var
  FSedanjiObrat      : Integer;
  FSedanjeSteviloSob : Integer;
  FSedanjeObdobjeOd  : TDateTime;
  FSedanjeObdobjeDo  : TDateTime;
  FSedanjiTipSobe    : Integer;
  FSedanjiM_Z        : Integer;
  SezZas             : TList;
  FOd,FDo            : TDateTime;
  Modif : Boolean;
  K : integer;

  procedure Dodaj(Obr:Integer;DOd,DDo:TDateTime;Kol:Integer;S_OK:boolean);
  begin
    SezZas.Add(Pointer(TElSezZas.Create(Obr,DOd,DDo,Kol,S_OK)));
  end;

  function TestirajPoSeznamu:Boolean;
  var
    I, Koda  : Integer;
    Pozor : boolean;
  begin
    Result := True;
    for I:=0 to SezZas.Count-1 do
      with TElSezZas(SezZas.Items[I]) do
        begin
          if Stevilo>0 then begin
            Koda := 0;
            if (dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger<>0) AND ObdelajZakup_prm then begin

              Pozor := (tblDolocila.State=dsInsert) OR
                       (FSedanjiObrat<>FPrejsnjiObrat) OR
                       (FSedanjeObdobjeOd < FPrejsnjeObdobjeOd) OR
                       (FSedanjeObdobjeDo > FPrejsnjeObdobjeDo) OR
                       (FSedanjeSteviloSob> FPrejsnjeSteviloSob);

              Koda := Zakup_Prosto(tblDolocilaOBRAT_ID.AsInteger, FSedanjiTipSobe,
                                   dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger,
                                   DatumOd, DatumDo,
                                   Stevilo, Pozor);
              if Koda = 2 then
                Result := false
            end;

            if Koda = 0 then begin
              if SobeOK then
                Result := AliSobeProste(DatumOd,DatumDo,Stevilo,FSedanjiTipSobe) and
                          dmSobeRezervacije.FizicneSobeProste(DatumOd,DatumDo)
              else
                Result := AliSobeProste(DatumOd,DatumDo,Stevilo,FSedanjiTipSobe);
            end;
          end;

          if not Result then
            Exit;
        end;
  end;

  procedure ZasediInSprostiPoSeznamu;
  { zasedamo po novem tipu sobe, sproscamo po starem }
  var
    I : Integer;
    KolikoR,KolikoP : LongInt;
  begin
    for I:=0 to SezZas.Count-1 do
      with TElSezZas(SezZas.Items[I]) do
        if Stevilo>0 then
          begin
            dmGlaveRezervacij.DolociKoliko(Stevilo,KolikoR,KolikoP);
            ZasediSobe(Obrat,DatumOd,DatumDo,KolikoR,KolikoP,FSedanjiTipSobe,FSedanjiM_Z);
            if SobeOK then
              dmSobeRezervacije.ZasediFizicneSobe(DatumOd,DatumDo,FSedanjiM_Z);
          end
        else if Stevilo<0 then
          begin
            dmGlaveRezervacij.DolociKoliko(-Stevilo,KolikoR,KolikoP);
            OdZasediSobe(Obrat,DatumOd,DatumDo,KolikoR,KolikoP,FPrejsnjiTipSobe,FPrejsnjiM_Z);
            if SobeOK then
              dmSobeRezervacije.OdZasediFizicneSobe(DatumOd,DatumDo,FPrejsnjiM_Z);
          end;
  end;

  procedure ZasediPoSeznamu;
  var
    I : Integer;
    KolikoR,KolikoP : LongInt;
  begin
    for I:=0 to SezZas.Count-1 do
      with TElSezZas(SezZas.Items[I]) do
        if Stevilo>0 then
          begin
            dmGlaveRezervacij.DolociKoliko(Stevilo,KolikoR,KolikoP);
            ZasediSobe(Obrat,DatumOd,DatumDo,KolikoR,KolikoP,FSedanjiTipSobe,FSedanjiM_Z);
          end;
  end;

  procedure PobrisiSeznam;
  var
    I : Integer;
  begin
    for I:=0 to SezZas.Count-1 do
      TElSezZas(SezZas.Items[I]).Free;
    SezZas.Free;
  end;

  procedure ZapisiKronologijo;
  var
    tekst, opomba : string;
  begin
    if tblDolocila.State=dsInsert then
      tekst := 'VPIS NOVE REZERVACIJE - REZ:'
    else if tblDolocilaSTATUS.AsString = 'S' then
      tekst := 'STORNO REZERVACIJE    - REZ:'
    else
      tekst := 'SPREMEMBA REZERVACIJE - REZ:';

    opomba := '';
    if (FPrejsnjiO1 <> tblDolocilaOPOMBA.AsString) OR
       (FPrejsnjiO2 <> tblDol_OpombeOPOMBA2.AsString) OR
       (TrimRight(FPrejsnjiO2) <> TrimRight(Copy(dlgDolocila.Memo1.Text,256,Length(dlgDolocila.Memo1.Text)-255))) OR
       (TrimRight(FPrejsnjiOG) <> TrimRight(tblDol_OpombeOPOMBA_G.AsString)) OR
       (FPrejsnjiOG <> Copy(dlgDolocila.Memo2.Text,1,1000)) OR
       (FPrejsnjiOZ <> tblDolocilaOPOMBA_Z.AsString) OR
       (TrimRight(FPrejsnjiOZ2)<> TrimRight(tblDol_OpombeOPOMBA_Z2.AsString)) then begin
      opomba := ' opomba!';

      if (FPrejsnjiO1 <> tblDolocilaOPOMBA.AsString) OR
         (FPrejsnjiO2 <> tblDol_OpombeOPOMBA2.AsString) OR
         (TrimRight(FPrejsnjiO2) <> TrimRight(Copy(dlgDolocila.Memo1.Text,256,Length(dlgDolocila.Memo1.Text)-255))) then
        opomba := opomba + 'R';
//      if (FPrejsnjiOG <> tblDol_OpombeOPOMBA_G.AsString) then
      if (TrimRight(FPrejsnjiOG) <> TrimRight(Copy(dlgDolocila.Memo2.Text,1,1000))) then
        opomba := opomba + 'G';
      if (FPrejsnjiOZ <> tblDolocilaOPOMBA_Z.AsString) OR
         (TrimRight(FPrejsnjiOZ2)<> TrimRight(tblDol_OpombeOPOMBA_Z2.AsString)) OR
         (TrimRight(FPrejsnjiOZ2)<> TrimRight(Copy(dlgDolocila.Memo4.Text,151,Length(dlgDolocila.Memo4.Text)-150))) then
        opomba := opomba + 'W';
    end;

    dmKronologija.VpisiKronologijo(tblDolocilaOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                     tekst+
                     IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+'/'+
                     IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                     ' - '  + tblDolocilaNAZIV_OSEBA.AsString+
                     ' tip:'+ IntToStr(tblDolocilaTIP_PROSTORA.AsInteger)+
                     ' sob:'+ IntToStr(tblDolocilaKOLIKO_SOB.AsInteger)+
                     '/'  + IntToStr(tblDolocilaKOLIKO_OSEB.AsInteger)+
                     ' '  + DateToStr(tblDolocilaDATUM_ZAC.AsDateTime)+
                     '-'  + DateToStr(tblDolocilaDATUM_KON.AsDateTime)+
                     opomba);
  end;

  procedure PreveriInPostaviVezanoDolocilo;
  begin
    try
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select DOLOCILO_ID from REZERV_DOLOCILA '+
                  'where DATUM_KON = '+FormatSQLDate(tblDolocilaDATUM_ZAC.AsDateTime) +
                   ' and NAZIV_OSEBA = '+#39+tblDolocilaNAZIV_OSEBA.AsString +#39+
                   ' and nvl(STATUS,'''+' '+''')<>'''+'S''' +
                   ' and REZERVACIJA_ID='+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)), 'dbRecepc');
      if (not dmSQL.Prazno) {AND (dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger = tblDolocilaREZERVACIJA_ID.AsInteger)} then
        tblDolocilaSTATUS.AsString := 'V'
      else
        tblDolocilaSTATUS.AsString := '';

    except
    end;
  end;


  procedure PreveriInObdelajPakete;
  var
    dmSQLtmp : TdmSql;
    Cena, Popust : Double;
    CenaStor_str,Popust_str : string;
    Cen_AI,Oblika : integer;
  begin
    dmSQLtmp:=TdmSql.Create(nil);

    dmSQLtmp.Query('select REZERVACIJA_ID, DOLOCILO_ID, VRSTA_STORITVE, STORITEV_ID, POGODBA_ID, '+
                          'CENIK_AI, OBLIKA_STORITVE, KOLICINA, CENA, VALUTA_ID, AG_POPUST_ODS, OBRAT_ID '+
                   ' from REZERV_STORITVE '+
                  ' where OBLIKA_STORITVE = 1 '+
                    ' and VRSTA_STORITVE ='+IntToStr(Paketi)+
                    ' and REZERVACIJA_ID = '+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                    ' and DOLOCILO_ID = '+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger), 'dbRecepc');
    if not dmSQLtmp.SQL.Eof then begin
      while (not dmSQLtmp.SQL.Eof) do begin

        Cena := CenaStoritveNaDan_Paket(dmSQLtmp.SQL.FieldByName('POGODBA_ID').AsInteger,
                                        dmSQLtmp.SQL.FieldByName('OBRAT_ID').AsInteger,
                                        dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
                                        dmSQLtmp.SQL.FieldByName('STORITEV_ID').AsInteger,
                                        dmSQLtmp.SQL.FieldByName('VALUTA_ID').AsInteger,
                                        FSedanjeObdobjeOd, FSedanjeObdobjeDo,
                                        Cen_AI, Oblika);

        if dmSQLtmp.SQL.FieldByName('AG_POPUST_ODS').AsFloat <> 0 then
          Cena := Cena * (100-dmSQLtmp.SQL.FieldByName('AG_POPUST_ODS').AsFloat) / 100;

        str(Cena:15:5,CenaStor_str);

        dmsql.Exec('update REZERV_STORITVE set CENA = '+CenaStor_str+
                                            ', CENIK_AI = '+IntToStr(Cen_AI)+
                    ' where OBLIKA_STORITVE = 1 '+
                      ' and VRSTA_STORITVE = '+IntToStr(Paketi)+
                      ' and STORITEV_ID = '+IntToStr(dmSQLtmp.SQL.FieldByName('STORITEV_ID').AsInteger)+
                      ' and REZERVACIJA_ID = '+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                      ' and DOLOCILO_ID = '+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger), 'dbRecepc');

        dmSQLtmp.SQL.Next;
      end;

      dlgDolocila.PoazurirajGumbeStoritev;
    end;

    dmSQLtmp.Free;
    dmSQLtmp:=Nil;
  end;

var
  Fokus : boolean;  *)
begin
(*
  if Length(dlgDolocila.Memo1.Text) > 255 then begin
    tblDolocilaOPOMBA.AsString := Copy(dlgDolocila.Memo1.Text,1,255);
//    tblDol_OpombeOPOMBA2.AsString := Copy(dlgDolocila.Memo1.Text,256,Length(dlgDolocila.Memo1.Text)-255);
  end
  else begin
    tblDolocilaOPOMBA.AsString := Copy(dlgDolocila.Memo1.Text,1,Length(dlgDolocila.Memo1.Text));
//    if MsSQL then
//      tblDol_OpombeOPOMBA2.AsString := ' '
//    else
//      tblDol_OpombeOPOMBA2.AsString := '';
  end;

  if Length(dlgDolocila.Memo4.Text) > 150 then begin
    tblDolocilaOPOMBA_Z.AsString := Copy(dlgDolocila.Memo4.Text,1,150);
  end
  else begin
    tblDolocilaOPOMBA_Z.AsString := Copy(dlgDolocila.Memo4.Text,1,Length(dlgDolocila.Memo4.Text));
  end;

//  tblDol_OpombeOPOMBA_G.AsString := Copy(dlgDolocila.Memo2.Text,1,1000);

 { if Length(dlgDolocila.Memo1.Text) > 255 then begin
    tblDolocilaOPOMBA.AsString := Copy(dlgDolocila.Memo1.Text,1,255);
    tblDolocilaOPOMBA2.AsString := Copy(dlgDolocila.Memo1.Text,256,Length(dlgDolocila.Memo1.Text)-255);
  end
  else begin
    tblDolocilaOPOMBA.AsString := Copy(dlgDolocila.Memo1.Text,1,Length(dlgDolocila.Memo1.Text));
    if MsSQL then
      tblDolocilaOPOMBA2.AsString := ' '
    else
      tblDolocilaOPOMBA2.AsString := '';
  end;

  tblDolocilaOPOMBA_G.AsString := Copy(dlgDolocila.Memo2.Text,1,1000);}


  Modif := tblDolocila.Modified;


  if dmGlaveRezervacij.JeNapotnica AND (not Modif) then
    Exit;

  FSedanjiObrat      := tblDolocilaOBRAT_ID.AsInteger;
  FSedanjeSteviloSob := tblDolocilaKOLIKO_SOB.AsInteger;
  FSedanjeObdobjeOd := tblDolocilaDATUM_ZAC.AsDateTime;
  FSedanjeObdobjeDo := tblDolocilaDATUM_KON.AsDateTime;
  FSedanjiTipSobe := tblDolocilaTIP_PROSTORA.AsInteger;
  FSedanjiM_Z     := DolociM_Z;

  { poazuriramo stevilo rezerviranih sob }

  if tblDolocilaSTATUS.AsString = 'S' then
    Fokus := false
  else
    Fokus := true;

  if not PreveriPodatke(False,Fokus) then
    Abort
  else if dmGlaveRezervacij.NiPonudba AND (tblDolocilaVRSTA_PROSTORA.AsInteger=0) then
    begin
      SezZas := TList.Create; { seznam sprememb v zasedanjih }
      if tblDolocila.State=dsInsert then { samo dodajanje }
        { poskusamo zasesti vse }
        begin
          Dodaj(FSedanjiObrat,FSedanjeObdobjeOd,FSedanjeObdobjeDo,FSedanjeSteviloSob,false);
          Modif := True;
        end
      else if (FSedanjiObrat<>FPrejsnjiObrat) then { spremenili smo obrat }
        begin { med starim in novim ni prekrivanja}
          { poskusamo zasesti vse novo }
          Dodaj(FSedanjiObrat,FSedanjeObdobjeOd,FSedanjeObdobjeDo,FSedanjeSteviloSob,false);
          { in sprostiti vse staro }
          Dodaj(FPrejsnjiObrat,FPrejsnjeObdobjeOd,FPrejsnjeObdobjeDo,-FPrejsnjeSteviloSob,false);
          Modif := True;
        end

      else if (FSedanjiTipSobe<>FPrejsnjiTipSobe) or { spremenili smo tip sobe }
              (FSedanjiM_Z<>FPrejsnjiM_Z) or { spremenili smo M - Z }
              (FPrejsnjeObdobjeDo<=FSedanjeObdobjeOd) or { premik zunaj obmocja }
              (FPrejsnjeObdobjeOd>=FSedanjeObdobjeDo) then
        begin { med starim in novim ni prekrivanja}
          { poskusamo zasesti vse novo }
          Dodaj(FSedanjiObrat,FSedanjeObdobjeOd,FSedanjeObdobjeDo,FSedanjeSteviloSob,true);
          { in sprostiti vse staro }
          Dodaj(FSedanjiObrat,FPrejsnjeObdobjeOd,FPrejsnjeObdobjeDo,-FPrejsnjeSteviloSob,true);
          Modif := True;
        end
      else { obmocji se vsaj delno prekrivata - obdelamo posamezne sekcije }
        begin
          { obmocje prekrivanja }
          FOd := FPrejsnjeObdobjeOd;
          FDo := FPrejsnjeObdobjeDo;
          if FSedanjeObdobjeOd<FPrejsnjeObdobjeOd then { premik zacetka nazaj }
            begin
              Dodaj(FSedanjiObrat,FSedanjeObdobjeOd,FPrejsnjeObdobjeOd,FSedanjeSteviloSob,true);
              Modif := True;
            end
          else if FSedanjeObdobjeOd>FPrejsnjeObdobjeOd then { premik zacetka naprej }
            begin  { sprostimo nepokrito obdobje }
              Dodaj(FSedanjiObrat,FPrejsnjeObdobjeOd,FSedanjeObdobjeOd,-FPrejsnjeSteviloSob,true);
              FOd := FSedanjeObdobjeOd; { zacetek prekrivanja premaknemo naprej }
              Modif := True;
            end;
          if FSedanjeObdobjeDo>FPrejsnjeObdobjeDo then { premik konca naprej }
            begin
              Dodaj(FSedanjiObrat,FPrejsnjeObdobjeDo,FSedanjeObdobjeDo,FSedanjeSteviloSob,true);
              Modif := True;
            end
          else if FSedanjeObdobjeDo<FPrejsnjeObdobjeDo then { premik konca nazaj }
            begin { sprostimo nepokrito obdobje }
              Dodaj(FSedanjiObrat,FSedanjeObdobjeDo,FPrejsnjeObdobjeDo,-FPrejsnjeSteviloSob,true);
              FDo := FSedanjeObdobjeDo; { konec prekrivanja premaknemo nazaj }
              Modif := True;
            end;
          { na obdobju, ki se prekriva, upostevamo spremembo stevila sob }
          Dodaj(FSedanjiObrat,FOd,FDo,FSedanjeSteviloSob-FPrejsnjeSteviloSob,false);
        end;

      { skusamo zasesti vsa pozitivna obmocja }
      if TestirajPoSeznamu then { zasedanje uspelo }
        begin
          ZasediInSprostiPoSeznamu;  { zasedemo in sprostimo morebitni visek }
          PobrisiSeznam;
          Modif := True;
        end
      else
        begin
          PobrisiSeznam;
          if Prevedi_prm then
            SplosnaNapaka('Upisan broj soba nije moguèe rezervisati !')
          else
            SplosnaNapaka('Podanega števila sob ni možno rezervirati !');
          Abort;
        end;
    end;

  if Modif then begin
    if (Recepcija_prm='OLIMJE') AND (tblDolocilaSTATUS.AsString <> 'S') then
      PreveriInPostaviVezanoDolocilo;

    if (tblDolocila.State=dsInsert) OR
       (tblDolocilaSTATUS.AsString = 'S') OR
       (FSedanjiObrat<>FPrejsnjiObrat) OR
       (FSedanjiTipSobe<>FPrejsnjiTipSobe) OR { spremenili smo tip sobe }
       (FSedanjiM_Z<>FPrejsnjiM_Z) OR { spremenili smo M - Z }
       (FPrejsnjeObdobjeOd<>FSedanjeObdobjeOd) OR { premik zunaj obmocja }
       (FPrejsnjeObdobjeDo<>FSedanjeObdobjeDo) OR

       (FPrejsnjeSteviloSob <> tblDolocilaKOLIKO_SOB.AsInteger) OR
       (FPrejsnjeSteviloOseb <> tblDolocilaKOLIKO_OSEB.AsInteger) OR


       (FPrejsnjiP_ID <> tblDolocilaPARTNER_ID.AsInteger) OR
       (FPrejsnjiPP_ID <> tblDolocilaPOGODBA_ID.AsInteger) OR
       (FPrejsnjiG_ID <> tblDolocilaGOST_ID.Value) OR
       (FPrejsnjiNAZ <> tblDolocilaNAZIV_OSEBA.AsString) OR
       (FPrejsnjiD_ID <> tblDolocilaDRZAVA_ID.AsInteger) OR
       (FPrejsnjiSG <> tblDolocilaSTATUS_GOSTA.AsString) OR

       (FPrejsnjiTG_ID <> tblDolocilaTIP_GOST_ID.AsInteger) OR
       (FPrejsnjiTP_ID <> tblDolocilaTIP_PROGRAM_ID.AsInteger) OR
       (FPrejsnjiPK_ID <> tblDolocilaTIP_PK_ID.AsInteger) OR
       (FPrejsnjiTT <> tblDolocilaNAC_OBR_TT.AsInteger) OR

       (FPrejsnjiO_P <> tblDolocilaTIP_OBROK_P.AsString) OR
       (FPrejsnjiO_O <> tblDolocilaTIP_OBROK_O.AsString) OR
       (FPrejsnjiO <> tblDolocilaOBROKI.AsString) OR
       (FPrejsnjiD <> tblDolocilaDIETA.AsString) OR
       (FPrejsnjiF <> tblDolocilaFLAMBE.AsString) OR
       (FPrejsnjiZL <> tblDolocilaALI_ZASEDA_LEZ.AsString) OR

       (FPrejsnjiO1 <> tblDolocilaOPOMBA.AsString) OR
       (TrimRight(FPrejsnjiO2) <> TrimRight(tblDol_OpombeOPOMBA2.AsString)) OR
       (TrimRight(FPrejsnjiO2) <> TrimRight(Copy(dlgDolocila.Memo1.Text,256,Length(dlgDolocila.Memo1.Text)-255))) OR
       (TrimRight(FPrejsnjiOG) <> TrimRight(tblDol_OpombeOPOMBA_G.AsString)) OR
       (TrimRight(FPrejsnjiOG) <> TrimRight(Copy(dlgDolocila.Memo2.Text,1,1000))) OR
       //(FPrejsnjiO2 <> tblDolocilaOPOMBA2.AsString) OR
       //(FPrejsnjiOG <> tblDolocilaOPOMBA_G.AsString) OR
       (FPrejsnjiOZ <> tblDolocilaOPOMBA_Z.AsString) OR
       (TrimRight(FPrejsnjiOZ2)<> TrimRight(tblDol_OpombeOPOMBA_Z2.AsString)) OR
       (TrimRight(FPrejsnjiOZ2)<> TrimRight(Copy(dlgDolocila.Memo4.Text,151,Length(dlgDolocila.Memo1.Text)-150))) then begin

      tblDolocila['OSEBA_ID'] := AppGlob.Uporabnik;
      tblDolocila['DATUM_UPDATE'] := Now;
      ZapisiKronologijo;


      if (Recepcija_prm='HIT') and (dmGlaveRezervacij.tblGlaveRezervacijOSEBA_ID.AsInteger = 9998) and
         ( (TrimLeft(TrimRight(FPrejsnjiO1)) <> TrimLeft(TrimRight(tblDolocilaOPOMBA.AsString))) OR
           (TrimLeft(TrimRight(FPrejsnjiO2)) <> TrimLeft(TrimRight(tblDol_OpombeOPOMBA2.AsString))) OR
           (TrimLeft(TrimRight(FPrejsnjiO2)) <> TrimLeft(TrimRight(Copy(dlgDolocila.Memo1.Text,256,Length(dlgDolocila.Memo1.Text)-255)))) ) then
        tblDolocilaAKONTACIJA.AsInteger := 1;

    end;

    if ((FSedanjiObrat<>FPrejsnjiObrat) OR (FPrejsnjeSteviloOseb <> tblDolocilaKOLIKO_OSEB.AsInteger)) AND
       ( (tblDolocila.state<>dsInsert) OR ((tblDolocila.state=dsInsert) AND JeKopija) ) then begin

      K := tblDolocilaKOLIKO_OSEB.AsInteger - FPrejsnjeSteviloOseb;

      dmsql.Exec(KonvertSQL.Prevedi_SQL(
                 'update PRIJAVA_OBROKI set OBRAT_ID='+IntToStr(FSedanjiObrat)+
                                         ', PRIJAVA_ID=PRIJAVA_ID+'+IntToStr(K)+
                                         ', KOLICINA_Z=decode(KOLICINA_Z,0,0,decode(sign(KOLICINA_Z+'+IntToStr(K)+'),1,KOLICINA_Z+'+IntToStr(K)+',0))'+
                                         ', KOLICINA_K=decode(KOLICINA_K,0,0,decode(sign(KOLICINA_K+'+IntToStr(K)+'),1,KOLICINA_K+'+IntToStr(K)+',0))'+
                                         ', KOLICINA_V=decode(KOLICINA_V,0,0,decode(sign(KOLICINA_V+'+IntToStr(K)+'),1,KOLICINA_V+'+IntToStr(K)+',0))'+
                 ' where REZERVACIJA_ID='+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                   ' and DOLOCILO_ID='+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)), 'dbRecepc');
    end;

    if ( (FPrejsnjeObdobjeDo-FPrejsnjeObdobjeOd) <> (FSedanjeObdobjeDo-FSedanjeObdobjeOd) ) AND
       ( (tblDolocila.state<>dsInsert) OR ((tblDolocila.state=dsInsert) AND JeKopija) ) then begin

      PreveriInObdelajPakete;

    end;

  end;
  *)
end;

procedure TdmDolocila.tblDolocilaAfterDelete(DataSet: TDataSet);
begin
  inherited;
  tblDolocila.ApplyUpdates(-1);
end;

procedure TdmDolocila.tblDolocilaAfterPost(DataSet: TDataSet);
var
  Op_2, Op_G : string;
  Rez, Dol : Integer;
  OK : boolean;
begin
  tblDolocila.ApplyUpdates(0);
  if tblDolocila.changecount>0 then Begin
     tblDolocila.cancelupdates;
     tblDolocila.active:=false;
     tblDolocila.active:=true;
     exit;
  end;

  {
  try
    if tblDolocilaSTATUS.AsString = 'S' then exit;

    if not ((TrimRight(FPrejsnjiO2) <> TrimRight(Copy(dlgDolocila.Memo1.Text,256,Length(dlgDolocila.Memo1.Text)-255))) OR
            (TrimRight(FPrejsnjiOG) <> TrimRight(Copy(dlgDolocila.Memo2.Text,1,1000))) OR
            (TrimRight(FPrejsnjiOZ2)<> TrimRight(Copy(dlgDolocila.Memo4.Text,151,Length(dlgDolocila.Memo4.Text)-150)))) then exit;

    OK := true;
    if OK then begin

      tblDol_Opombe.Edit;
      if Length(dlgDolocila.Memo1.Text) > 255 then begin
        tblDol_OpombeOPOMBA2.AsString := Copy(dlgDolocila.Memo1.Text,256,Length(dlgDolocila.Memo1.Text)-255);
      end
      else begin
        if MsSQL then
          tblDol_OpombeOPOMBA2.AsString := ' '
        else
          tblDol_OpombeOPOMBA2.AsString := '';
      end;

      tblDol_OpombeOPOMBA_G.AsString := Copy(dlgDolocila.Memo2.Text,1,1000);

      if not MsSql then begin
        if Length(dlgDolocila.Memo4.Text) > 150 then begin
          tblDol_OpombeOPOMBA_Z2.AsString := Copy(dlgDolocila.Memo4.Text,151,Length(dlgDolocila.Memo4.Text)-150);
        end
        else begin
          if MsSQL then
            tblDol_Opombe['OPOMBA_Z2'] := null
      //      tblDol_OpombeOPOMBA_Z2.AsString := ' '
          else
            tblDol_OpombeOPOMBA_Z2.AsString := '';
        end;
      end;

      try
        tblDol_Opombe.Post;
      except
        on e:exception do begin
          Showmessage('NAPAKA ' + e.message );
        end;
      end;
    end;
  finally

  end;
  }

(* marjan , igor 24.05.2016
  try
    if tblDolocilaSTATUS.AsString = 'S' then exit;

    if not ((TrimRight(FPrejsnjiO2) <> TrimRight(Copy(dlgDolocila.Memo1.Text,256,Length(dlgDolocila.Memo1.Text)-255))) OR
            (TrimRight(FPrejsnjiOG) <> TrimRight(Copy(dlgDolocila.Memo2.Text,1,1000))) OR
            (TrimRight(FPrejsnjiOZ2)<> TrimRight(Copy(dlgDolocila.Memo4.Text,151,Length(dlgDolocila.Memo4.Text)-150)))) then exit;

    OK := true;
  {
    if MsSql then begin
      Rez := tblDolocilaREZERVACIJA_ID.AsInteger;
      Dol := tblDolocilaDOLOCILO_ID.AsInteger;
      tblDolocila.Refresh;
      if tblDolocila.Locate('REZERVACIJA_ID;DOLOCILO_ID', VarArrayOf([Rez,Dol]),[]) then
        OK := (Rez = tblDolocilaREZERVACIJA_ID.AsInteger) AND (Dol = tblDolocilaDOLOCILO_ID.AsInteger)
      else
        OK := false;
  //    tblDol_Opombe.Close;
  //    tblDol_Opombe.Open;
    end;
    }
    if OK then begin

      if tblDol_Opombe['REZERVACIJA_ID']= Null then
        inherited;
        {tblDolocila.ApplyUpdates(-1);}

      tblDol_Opombe.Edit;
      if Length(dlgDolocila.Memo1.Text) > 255 then begin
        tblDol_OpombeOPOMBA2.AsString := Copy(dlgDolocila.Memo1.Text,256,Length(dlgDolocila.Memo1.Text)-255);
      end
      else begin
        if MsSQL then
  //        tblDol_Opombe['OPOMBA2'] := null
          tblDol_OpombeOPOMBA2.AsString := ' '
        else
          tblDol_OpombeOPOMBA2.AsString := '';
      end;

      tblDol_OpombeOPOMBA_G.AsString := Copy(dlgDolocila.Memo2.Text,1,1000);

      if not MsSql then begin
        if Length(dlgDolocila.Memo4.Text) > 150 then begin
          tblDol_OpombeOPOMBA_Z2.AsString := Copy(dlgDolocila.Memo4.Text,151,Length(dlgDolocila.Memo4.Text)-150);
        end
        else begin
          if MsSQL then
            tblDol_Opombe['OPOMBA_Z2'] := null
      //      tblDol_OpombeOPOMBA_Z2.AsString := ' '
          else
            tblDol_OpombeOPOMBA_Z2.AsString := '';
        end;
      end;

      try
        tblDol_Opombe.Post;
      except
        on e:exception do begin
          Showmessage('NAPAKA ' + e.message );
        end;
      end;
    end;

  {  if MsSql then begin
      tblDolocila.Refresh;
      tblDol_Opombe.Close;
      tblDol_Opombe.Open;
    end;
  }

  {
    if Length(dlgDolocila.Memo1.Text) > 255 then begin
      Op_2 := Copy(dlgDolocila.Memo1.Text,256,Length(dlgDolocila.Memo1.Text)-255);
    end
    else begin
      if MsSQL then
        Op_2 := ' '
      else
        Op_2 := '';
    end;
    Op_G := Copy(dlgDolocila.Memo2.Text,1,1000);

    dmsql.Exec('update REZERV_DOLOCILA set OPOMBA2='+#39+Op_2+#39+
                                         ',OPOMBA_G='+#39+Op_G+#39+
               ' where REZERVACIJA_ID='+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                 ' and DOLOCILO_ID='+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger), 'dbRecepc');
   }
  finally
    inherited;
  end;
  *)
end;

procedure TdmDolocila.tblDolocilaPOPUST_IDChange(Sender: TField);
begin
(*  if (tblDolocila['POPUST_ID']=Null) or (tblDolocilaPOPUST_ID.AsInteger=0) then
    tblDolocilaPOPUST_PROC.AsFloat := 0.0
  else
    with dmPopusti do
      if tblPopustiLookup.Locate('POPUST_ID',tblDolocilaPOPUST_ID.AsInteger,[]) then
        tblDolocilaPOPUST_PROC.AsFloat := tblPopustiLookupODSTOTEK.AsFloat
      else
        begin
          if Prevedi_prm then
            SplosnaNapaka('Popust ne postoji !')
          else
            SplosnaNapaka('Neznana vrsta popusta !');
          tblDolocila['POPUST_ID'] := Null;  { Rekurzija !!! }
          tblDolocilaPOPUST_ID.FocusControl;
        end;  *)
end;

procedure TdmDolocila.StorniranjeDolocila(var R_prehod : Integer);
var
  KolikoR,KolikoP : LongInt;
  M_Z, Pozic : integer;
  Tekst : string;
  Rez,Dol : integer;

  function AkontacijaRezervacije(Rez : LongInt) : boolean;
  begin
    Result := false;
    try
      dmSQL.Query('select SUM(DEVIZNI_ZNESEK) ZN from RACUNI_PLACILA where RACUN_ID=0 AND STATUS<>3 AND REZERVACIJA_ID='+IntToStr(Rez), 'dbRecepc');
      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('ZN').AsFloat<>0) then
        Result := true;
    except
    end;
  end;

  function EdinoDolocilo : boolean;
  begin
    Result := false;
    try
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select DOLOCILO_ID from REZERV_DOLOCILA '+
                  'where DATUM_KON > '+FormatSQLDate(tblDolocilaDATUM_ZAC.AsDateTime) +
                   ' and DATUM_ZAC < '+FormatSQLDate(tblDolocilaDATUM_KON.AsDateTime) +
                   ' and nvl(STATUS,'''+' '+''')<>'''+'S''' +
                   ' and DOLOCILO_ID <> '+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger) +
                   ' and REZERVACIJA_ID='+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)), 'dbRecepc');
      if dmSQL.Prazno OR (dmSQL.SQL.FieldByName('DOLOCILO_ID').AsInteger = 0) then
        Result := true;
    except
    end;
  end;

begin
  OperacijaStorno := true;
  tblDolocila.Edit;
  PrvoSteviloSob  := tblDolocilaKOLIKO_SOB.AsInteger;
  PrvoSteviloOseb := tblDolocilaKOLIKO_OSEB.AsInteger;

//  if not PreveriPodatke(False,False) then    !!! NI PREVERJANJA PODATKOV
//    begin
//      tblDolocila.Cancel;
//      Exit;
//    end;

  if ((Recepcija_prm='CATEZ') OR (tblDolocilaKORISTI_OSEB.AsInteger<>0)) AND
     AkontacijaRezervacije(tblDolocilaREZERVACIJA_ID.AsInteger) AND
     EdinoDolocilo then begin
    tblDolocila.Cancel;
    if Prevedi_prm then
      SplosnaNapaka('Rezervacija je potvrðena sa avansom. Storniranje nije dozvoljeno!')
    else
      SplosnaNapaka('Rezervacija je potrjena z avansom. Storniranje ni dovoljeno!');
    Exit;
  end

  else if (Recepcija_prm='HIT') AND AkontacijaRezervacije(tblDolocilaREZERVACIJA_ID.AsInteger) then begin
    if Prevedi_prm then
      Tekst := 'Rezervacija je potvrðena sa avansom. Dali beleližimo vraèanje naplate?'
    else
      Tekst := 'Rezervacija je potrjena z avansom. Ali zabeležimo vraèilo plaèila?';
    if MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

      Pozic := dmPlacilaRez.NovaPozicijaPlacila(0,0);

      dmSQL.Exec('insert into RACUNI_PLACILA ( RACUN_ID, RACUN_ZAP, POZICIJA, TIP_PLACILO_ID, '+
                                              'PARTNER_ID, STEVILKA, ZNESEK, NETO_ZNESEK, PROVIZIJA, '+
                                              'STATUS, DATUM_PLAC, OBRAT_ID, OSEBA_ID, REZERVACIJA_ID, '+
                                              'DEVIZNI_ZNESEK, VALUTA_ID, DATUM_UPDATE, STEVILKA_RACUNA_EMA, '+
                                              'F_STATUS, F_VEZA, DEVIZNI_NETO_ZNESEK, PREJEMEK, RCP_PLACILO_ID, TECAJ ) '+
                                            '(select RACUN_ID, RACUN_ZAP, ROWNUM+'+IntToStr(Pozic)+', TIP_PLACILO_ID, '+
                                                    'PARTNER_ID, STEVILKA,-ZNESEK, -NETO_ZNESEK, PROVIZIJA, '+
                                                    'STATUS, DATUM_PLAC, OBRAT_ID, '+IntToStr(AppGlob.Uporabnik)+', REZERVACIJA_ID, '+
                                                    '-DEVIZNI_ZNESEK, VALUTA_ID, '+FormatSQLDateTime(Now)+', STEVILKA_RACUNA_EMA, '+
                                                    'F_STATUS, F_VEZA, -DEVIZNI_NETO_ZNESEK, PREJEMEK, RCP_PLACILO_ID, TECAJ '+
                                             ' from RACUNI_PLACILA where DEVIZNI_ZNESEK>0 AND RACUN_ID=0 AND REZERVACIJA_ID='+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+')', 'dbRecepc');

    end;
  end;

  dlgDolocila.MemoHis2.Text := dmDolocila.tblDolocilaOPOMBA.AsString + dmDolocila.tblDolocilaOPOMBA2.AsString;
  dlgDolocila.MemoGis2.Text := dmDolocila.tblDolocilaOPOMBA_G.AsString;
  dlgDolocila.Memozis2.Text := dmDolocila.tblDolocilaOPOMBA_Z.AsString + dmDolocila.tblDolocilaOPOMBA_Z2.AsString;
  {dlgDolocila.Memo1.Text := dmDolocila.tblDolocilaOPOMBA.AsString + dmDolocila.tblDolocilaOPOMBA2.AsString;}
  {dlgDolocila.Memo2.Text := dmDolocila.tblDolocilaOPOMBA_G.AsString;}
  tblDolocilaSTATUS.AsString := 'S';
  tblDolocilaPostaviPost;
  //tblDolocila.Post;

  if dmGlaveRezervacij.NiPonudba AND (tblDolocilaVRSTA_PROSTORA.AsInteger=0) then begin
    if not (dmGlaveRezervacij.JeNapotnica AND (tblDolocilaDATUM_ZAC.AsDateTime<Date)) then begin
      M_Z := DolociM_Z;
      dmGlaveRezervacij.DolociKoliko(tblDolocilaKOLIKO_SOB.AsInteger,KolikoR,KolikoP);
      OdZasediSobe(tblDolocilaOBRAT_ID.AsInteger,
                   tblDolocilaDATUM_ZAC.AsDateTime,
                   tblDolocilaDATUM_KON.AsDateTime,
                   KolikoR,KolikoP,
                   tblDolocilaTIP_PROSTORA.AsInteger,
                   M_Z);
      dmSobeRezervacije.OdZasediFizicneSobe(
                   tblDolocilaDATUM_ZAC.AsDateTime,
                   tblDolocilaDATUM_KON.AsDateTime,
                   M_Z);
    end;
  end;

  if Facility  AND (tblDolocilaVRSTA_PROSTORA.AsInteger=0) then
    dmSobeRezervacije.ObdelavaNadFizicnimiSobami(0,tblDolocilaREZERVACIJA_ID.AsInteger,tblDolocilaDOLOCILO_ID.AsInteger);


  if Trim(dmGlaveRezervacij.tblGlaveRezervacijNAS_ZNAK.AsString) <> ''
     {dmGlaveRezervacij.IzNapotnice} then begin

    if MessageDlg(PrevedenTekst('Rezervacija je povazana z napotnico. Postavitev napotnice z oznako "Odprta"?'),mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      dmsql.Exec('update NAPOTNICA set STATUS='+#39+'0'+#39+
                 ' where NAPOTNICA_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijNAS_ZNAK.AsInteger), 'dbRecepc');
  end;


  R_prehod := 0;
  if dmGlaveRezervacij.NiPonudba AND (tblDolocilaVRSTA_PROSTORA.AsInteger=0) AND CakalnaVrsta_prm then begin

    dmSQL.Query('select REZERV_DOLOCILA.REZERVACIJA_ID as Rezervacija, REZERV_DOLOCILA.DOLOCILO_ID as Dolocilo '+
                 ' from REZERVACIJA, REZERV_DOLOCILA '+
                ' where REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID '+
                  ' and REZERVACIJA.STATUS in ('+#39+'U'+#39+','+#39+'V'+#39+','+#39+'W'+#39+','+#39+'X'+#39+','+#39+'L'+#39+')'+
                  ' and nvl(REZERV_DOLOCILA.STATUS,'+#39+' '+#39+') <> '+#39+'S'+#39+
                  ' and REZERV_DOLOCILA.OBRAT_ID = '+IntToStr(dmDolocila.tblDolocilaOBRAT_ID.AsInteger)+
                  ' and REZERV_DOLOCILA.DATUM_ZAC >= '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime)+
                  ' and REZERV_DOLOCILA.DATUM_KON <= '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_KON.AsDateTime)+
        ' order by REZERV_DOLOCILA.REZERVACIJA_ID', 'dbRecepc');
    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('Rezervacija').AsInteger<>0) then begin

      if MessageDlg(PrevedenTekst('Za sprošèeno obdobje obstaja seznam rezervacij iz èakalne vrste. PRIKAŽI?'),mtConfirmation, [mbYes, mbNo], 0) = mrYes then
        if ListaPonudbenihRezervacij(dmDolocila.tblDolocilaOBRAT_ID.AsInteger,
                                     dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime,
                                     dmDolocila.tblDolocilaDATUM_KON.AsDateTime,
                                     Rez,Dol) then begin
          R_prehod := Rez;
        end;
    end;
  end;


  OperacijaStorno := false;

  if dmDolocila.tblDolocilaPOGODBA_ID.AsInteger <> 0 then begin
    dmSQL.Query('select STATUS from POGODBA where POGODBA_ID='+IntToStr(dmDolocila.tblDolocilaPOGODBA_ID.AsInteger), 'dbRecepc');
    if (not dmSQL.Prazno) AND JePosebnaPogodba(dmSQL.SQL.FieldByName('STATUS').AsString) then
      PopraviKontingent(0);
  end;
end;

procedure TdmDolocila.PopraviKontingent(ID : integer);
var
  Save_Rez,Save_Dol, Rez,Dol, Kat : LongInt;
  PrejSteviloSob,PrejSteviloOseb, Stev_S,Stev_O, OsnOseb : Integer;
  Stavek : string;
  OK : boolean;
begin
  with dmDolocila do begin

    Save_Rez := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
    Save_Dol := dmDolocila.tblDolocilaDOLOCILO_ID.AsInteger;

    if ID = 0 then begin// doloèilo - navo, sprememba, storno

//      if (not dmGlaveRezervacij.NiPonudba) OR (dmGlaveRezervacij.tblGlaveRezervacijSTATUS.AsString = 'I') then
      if not (
         ((Kontingent_ponudbe_prm) OR
          ((not Kontingent_ponudbe_prm) and (dmGlaveRezervacij.NiPonudba)))
         AND
         (dmGlaveRezervacij.tblGlaveRezervacijSTATUS.AsString <> 'I')
         ) then
         Exit;




      PrejSteviloSob  := PrvoSteviloSob;
      PrejSteviloOseb := PrvoSteviloOseb;
      if tblDolocilaSTATUS.AsString ='S' then begin
        Stev_S := 0;
        Stev_O := 0;
      end
      else begin
        Stev_S := tblDolocilaKOLIKO_SOB.AsInteger;
        Stev_O := tblDolocilaKOLIKO_OSEB.AsInteger;
      end;

    end
    else begin              // glava - sprememba status rezervacije
      if ID = 1 then begin  // glava - sprememba status rezervacije U --> P
        PrejSteviloSob  := 0;
        PrejSteviloOseb := 0;
        Stev_S := tblDolocilaKOLIKO_SOB.AsInteger;
        Stev_O := tblDolocilaKOLIKO_OSEB.AsInteger;
      end
      else if ID = -1 then begin  // glava - sprememba status rezervacije P --> U
        PrejSteviloSob  := tblDolocilaKOLIKO_SOB.AsInteger;
        PrejSteviloOseb := tblDolocilaKOLIKO_OSEB.AsInteger;
        Stev_S := 0;
        Stev_O := 0;
      end;
    end;

    if (PrejSteviloSob <> Stev_S) OR (PrejSteviloOseb <> Stev_O) then begin

      Stavek :=  'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID '+
                   'from REZERV_DOLOCILA,TIP_PROSTOR '+
                  'where REZERV_DOLOCILA.REZERVACIJA_ID in ( SELECT distinct(REZERVACIJA.REZERVACIJA_ID) '+
                                                             ' FROM REZERVACIJA, REZERV_DOLOCILA '+
                                                            ' WHERE nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S''' +
                                                              ' AND nvl(REZERVACIJA.STATUS,'''+' '+''') = '''+'I''' +
                                                         //     ' AND nvl(REZERVACIJA.STATUS,'''+' '+''') in ('''+'N'+''','''+'I'+''')'+
                                                              ' AND REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID '+
                                                              ' AND REZERV_DOLOCILA.OBRAT_ID = '+IntToStr(dmDolocila.tblDolocilaOBRAT_ID.AsInteger)+
                                                              ' AND REZERVACIJA.POGODBA_ID = '+IntToStr(dmDolocila.tblDolocilaPOGODBA_ID.AsInteger)+') '+
                   ' AND REZERV_DOLOCILA.TIP_PROSTORA=TIP_PROSTOR.TIP_PROSTOR_ID '+
                   ' AND TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
                   ' AND REZERV_DOLOCILA.OBRAT_ID = '+IntToStr(dmDolocila.tblDolocilaOBRAT_ID.AsInteger)+
                   ' AND REZERV_DOLOCILA.REZERVACIJA_ID<>'+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger) +
                   ' AND nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S''';
      if PrejSteviloSob = 0 then
        Stavek := Stavek + ' AND REZERV_DOLOCILA.KOLIKO_SOB >= 1 ';


      OK := false;

      { kontrola Tip sobe, datum_zac }
      dmSQL.Query(KonvertSQL.Prevedi_SQL(Stavek +' AND REZERV_DOLOCILA.TIP_PROSTORA = '+IntToStr(tblDolocilaTIP_PROSTORA.AsInteger) +
                                                 ' AND REZERV_DOLOCILA.DATUM_ZAC = '+FormatSQLDate(tblDolocilaDATUM_ZAC.AsDateTime) +
                                                 ' order by REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID'), 'dbRecepc');
      OK := (not dmSQL.Prazno);

      if not OK then begin
      { kontrola Tip sobe }
        dmSQL.Query(KonvertSQL.Prevedi_SQL(Stavek +' AND REZERV_DOLOCILA.TIP_PROSTORA = '+IntToStr(tblDolocilaTIP_PROSTORA.AsInteger) +
                                                   ' AND REZERV_DOLOCILA.DATUM_KON > '+FormatSQLDate(tblDolocilaDATUM_ZAC.AsDateTime) +
                                                   ' AND REZERV_DOLOCILA.DATUM_ZAC < '+FormatSQLDate(tblDolocilaDATUM_KON.AsDateTime) +
                                                   ' order by REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID'), 'dbRecepc');
        OK := (not dmSQL.Prazno);
      end;

      if not OK then begin
      { kontrola kategorije, datum_zac }
        Kat := KategorijaTipaProstora(0,0,tblDolocilaTIP_PROSTORA.AsInteger);

        dmSQL.Query(KonvertSQL.Prevedi_SQL(Stavek +' AND TIP_PROSTOR.KATEGORIJA_ID = '+IntToStr(Kat) +
                                                   ' AND REZERV_DOLOCILA.DATUM_ZAC = '+FormatSQLDate(tblDolocilaDATUM_ZAC.AsDateTime) +
                                                   ' order by REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID'), 'dbRecepc');
        OK := (not dmSQL.Prazno);
      end;

      if not OK then begin
      { kontrola kategorije }
        dmSQL.Query(KonvertSQL.Prevedi_SQL(Stavek +' AND TIP_PROSTOR.KATEGORIJA_ID = '+IntToStr(Kat) +
                                                   ' AND REZERV_DOLOCILA.DATUM_KON > '+FormatSQLDate(tblDolocilaDATUM_ZAC.AsDateTime) +
                                                   ' AND REZERV_DOLOCILA.DATUM_ZAC < '+FormatSQLDate(tblDolocilaDATUM_KON.AsDateTime) +
                                                   ' order by REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID'), 'dbRecepc');
        OK := (not dmSQL.Prazno);
      end;

      if not OK then begin
        dmSQL.Query(KonvertSQL.Prevedi_SQL(Stavek + ' AND REZERV_DOLOCILA.DATUM_KON > '+FormatSQLDate(tblDolocilaDATUM_ZAC.AsDateTime) +
                                                    ' AND REZERV_DOLOCILA.DATUM_ZAC < '+FormatSQLDate(tblDolocilaDATUM_KON.AsDateTime) +
                                                    ' order by REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID'), 'dbRecepc');
        OK := (not dmSQL.Prazno);
      end;

      if OK then begin
        Rez := dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger;
        Dol := dmSQL.SQL.FieldByName('DOLOCILO_ID').AsInteger;

        dmGlaveRezervacij.AktivnaRezerv := Rez;
        dmGlaveRezervacij.tblGlaveRezervacij.Close;
        dmGlaveRezervacij.tblGlaveRezervacij.Open;

        dmDolocila.RefreshDolocilo;

//        dmDolocila.TekociPrikaz := Rez;
//        tblDolocila.Refresh;
        if tblDolocila.Locate('REZERVACIJA_ID;DOLOCILO_ID', VarArrayOf([Rez,Dol]),[]) then begin
          tblDolocila.Edit;
          OsnOseb := tblDolocilaKOLIKO_OSEB.AsInteger;

          if tblDolocilaKOLIKO_SOB.AsInteger - (Stev_S-PrejSteviloSob) >= 1 then begin
            tblDolocilaKOLIKO_SOB.AsInteger := tblDolocilaKOLIKO_SOB.AsInteger - (Stev_S-PrejSteviloSob);
            tblDolocilaKOLIKO_OSEB.AsInteger := OsnOseb -                        (Stev_O-PrejSteviloOseb);
          end
          else begin
            tblDolocilaKOLIKO_SOB.AsInteger := 1;
            {tblDolocilaKOLIKO_OSEB.AsInteger := 1;}
            tblDolocilaSTATUS.AsString := 'S';
          end;
          if tblDolocilaKOLIKO_OSEB.AsInteger < tblDolocilaKOLIKO_SOB.AsInteger then
            tblDolocilaKOLIKO_OSEB.AsInteger := tblDolocilaKOLIKO_SOB.AsInteger;

          dlgDolocila.MemoHis2.Text := tblDolocilaOPOMBA.AsString + tblDolocilaOPOMBA2.AsString;
          dlgDolocila.MemoGis2.Text := tblDolocilaOPOMBA_G.AsString;
          dlgDolocila.Memozis2.Text := tblDolocilaOPOMBA_Z.AsString + tblDolocilaOPOMBA_Z2.AsString;
          {dlgDolocila.Memo1.Text := tblDolocilaOPOMBA.AsString + tblDolocilaOPOMBA2.AsString;}
          {dlgDolocila.Memo2.Text := tblDolocilaOPOMBA_G.AsString;}

          tblDolocilaPostaviPost;
          //tblDolocila.Post;
        end;
//        dmDolocila.TekociPrikaz := dmGlaveRezervacij.tblGlaveRezervacij['REZERVACIJA_ID'];

        dmGlaveRezervacij.AktivnaRezerv := Save_Rez;
        dmGlaveRezervacij.tblGlaveRezervacij.Close;
        dmGlaveRezervacij.tblGlaveRezervacij.Open;

        dmDolocila.RefreshDolocilo;

        tblDolocila.Locate('REZERVACIJA_ID;DOLOCILO_ID', VarArrayOf([Save_Rez,Save_Dol]),[]);

      end;
    end;
  end;
end;


procedure TdmDolocila.SpremembaStatusaDolocila(St1,St2 : string; NaPotrjeno:Boolean);
var
  KolikoR,KolikoP : LongInt;
  M_Z : integer;
begin
  if (not dmGlaveRezervacij.JePonudba(St1)) AND (not dmGlaveRezervacij.JePonudba(St2)) then begin  {obièajna rezevacija}
//  if (St1<>'U') AND (St2<>'U') then begin    {obièajna rezevacija}
    if NaPotrjeno then { Nepotrjeno -> Potrjeno }
      begin
        KolikoR := -tblDolocilaKOLIKO_SOB.AsInteger;
        KolikoP := tblDolocilaKOLIKO_SOB.AsInteger;
      end
    else
      begin { Potrjeno -> Nepotrjeno }
        KolikoR := tblDolocilaKOLIKO_SOB.AsInteger;
        KolikoP := -tblDolocilaKOLIKO_SOB.AsInteger;
      end;
  end
  else if dmGlaveRezervacij.JePonudba(St1) then begin   { U-->;  iz ponudbe v obièajno  }
    if NaPotrjeno then { U -> Potrjeno }
      begin
        KolikoR := 0;
        KolikoP := tblDolocilaKOLIKO_SOB.AsInteger;
      end
    else
      begin { U -> Nepotrjeno }
        KolikoR := tblDolocilaKOLIKO_SOB.AsInteger;
        KolikoP := 0;
      end;
  end
  else if dmGlaveRezervacij.JePonudba(St2) then  begin   { -->U;  iz obièajne v ponudbo  }
    if (St1='P') OR (St1='A') OR (St1='R') then { Potrjeno -> U }
      begin
        KolikoR := 0;
        KolikoP := -tblDolocilaKOLIKO_SOB.AsInteger;
      end
    else
      begin { Nepotrjeno -> U }
        KolikoR := -tblDolocilaKOLIKO_SOB.AsInteger;
        KolikoP := 0;
      end;
  end;


  M_Z := DolociM_Z;
  ZasediSobe(tblDolocilaOBRAT_ID.AsInteger,
             tblDolocilaDATUM_ZAC.AsDateTime,
             tblDolocilaDATUM_KON.AsDateTime,
             KolikoR,KolikoP,
             tblDolocilaTIP_PROSTORA.AsInteger,
             M_Z);
  dmSobeRezervacije.SpremembaStatusaFizicnihSob(NaPotrjeno,
               tblDolocilaDATUM_ZAC.AsDateTime,
               tblDolocilaDATUM_KON.AsDateTime,
               M_Z);
end;

procedure TdmDolocila.SpremembaStatusaDolocilRezervacije(St1,St2 : string; NaPotrjeno:Boolean);
begin
  tblDolocila.First;
  while not tblDolocila.EOF do
    begin
      if (tblDolocilaSTATUS.AsString <> 'S') AND (tblDolocilaVRSTA_PROSTORA.AsInteger=0) then begin

        SpremembaStatusaDolocila(St1,St2, NaPotrjeno);

      end;

      tblDolocila.Next;
    end;
end;

procedure TdmDolocila.SpremembaStatusaRezervacije_Kontingent(ID : integer);
begin
  tblDolocila.First;
  while not tblDolocila.EOF do
    begin
      if (tblDolocilaSTATUS.AsString <> 'S') AND (tblDolocilaVRSTA_PROSTORA.AsInteger=0) then begin

      // sprememba kontingenta
        PopraviKontingent(ID);

      end;

      tblDolocila.Next;
    end;
end;

procedure TdmDolocila.sqlDDolocilaAfterOpen(DataSet: TDataSet);
var s: string;
begin
  inherited;
  s :='';
  //sqlDDolocila.state;
end;

procedure TdmDolocila.sqlDDolocilaBeforeOpen(DataSet: TDataSet);
begin
  inherited;
  if dmGlaveRezervacij<>nil then
     sqlDDolocila.ParamByName('TekocaRezervacija').AsInteger:=dmGlaveRezervacij.AktivnaRezerv;  //dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
end;



procedure TdmDolocila.SpremembaPogodbeDolocilRezervacije(Rez, Pog,Part, TT,Prij : LongInt);
var
  ObrTT,ObrPrij, TG,TP,PK : Integer;
  Stavek, Op1,Op2 : string;
begin
  if TT = 99 then begin
    ObrTT := ObracunTT_prm;
    ObrPrij := ObracunTT_prm;
  end
  else begin
    ObrTT := TT;
    ObrPrij := Prij;
  end;

  TG := 0;
  TP := 0;
  PK := 0;

  if Pog<>0 then begin
    dmSQL.Query('select NAC_OBR_TT,NAC_OBR_PRIJAVNINA,OPOMBE,OPOMBA2, TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID from POGODBA where POGODBA_ID='+IntToStr(Pog), 'dbRecepc');
    if not dmSQL.Prazno then begin
      if TT = 99 then begin
        ObrTT := dmSQL.SQL.FieldByName('NAC_OBR_TT').AsInteger;
        ObrPrij := dmSQL.SQL.FieldByName('NAC_OBR_PRIJAVNINA').AsInteger;
      end;
      Op1 := DvaApostrofa(RTrimS(Trim(dmSQL.SQL.FieldByName('OPOMBE').AsString),#$D));
      Op2 := DvaApostrofa(Trim(dmSQL.SQL.FieldByName('OPOMBA2').AsString));

      TG := dmSQL.SQL.FieldByName('TIP_GOST_ID').AsInteger;
      TP := dmSQL.SQL.FieldByName('TIP_PROGRAM_ID').AsInteger;
      PK := dmSQL.SQL.FieldByName('TIP_PK_ID').AsInteger;
    end;
  end;

  Stavek := 'update REZERV_DOLOCILA set POGODBA_ID='+IntToStr(Pog)+
                                     ', PARTNER_ID='+IntToStr(Part)+
                                     ', NAC_OBR_TT='+IntToStr(ObrTT)+
                                     ', NAC_OBR_PRIJAVNINA='+IntToStr(ObrPrij);


  if (Recepcija_prm = 'LARIX') AND ((Op1<>'') OR (Op2<>'')) then begin
      Stavek := Stavek + ', OPOMBA='+#39+Op1+#39+
                         ', OPOMBA2='+#39+Op2+#39;
  end
  else if PrenosOpombePog_prm AND ((Op1<>'') OR (Op2<>'')) then begin
    if MsSql then begin
      Stavek := Stavek + ', OPOMBA  = case when isnull(OPOMBA,'' '') = '' '' then OPOMBA + '+#39+Op1+#39+' else OPOMBA end '+
                         ', OPOMBA2 = case when isnull(OPOMBA,'' '') = '' '' then isnull(OPOMBA2,'' '') + '+#39+Op2+#39+' else isnull(OPOMBA2,'' '') + '+#39+Op1+Op2+#39+' end ';
    end
    else begin
      Stavek := Stavek + ', OPOMBA  = case when nvl(OPOMBA,'' '') = '' '' then OPOMBA || '+#39+Op1+#39+' else OPOMBA end '+
                         ', OPOMBA2 = case when nvl(OPOMBA,'' '') = '' '' then OPOMBA2 || '+#39+Op2+#39+' else OPOMBA2 || '+#39+Op1+Op2+#39+' end ';

    end;
  end;

  if (Recepcija_prm = 'LARIX') AND (TG <> 0) then
    Stavek := Stavek + ', TIP_GOST_ID='+IntToStr(TG);
  if (Recepcija_prm = 'LARIX') AND (TP <> 0) then
    Stavek := Stavek + ', TIP_PROGRAM_ID='+IntToStr(TP);
  if (Recepcija_prm = 'LARIX') AND (PK <> 0) then
    Stavek := Stavek + ', TIP_PK_ID='+IntToStr(PK);

  Stavek := Stavek + ' where REZERVACIJA_ID='+IntToStr(Rez);

  dmsql.Exec(Stavek, 'dbRecepc');

end;


procedure TdmDolocila.PopraviGosta;
begin
  if tblDolocila['NAZIV_OSEBA']=Null then
    if dmGlaveRezervacij.tblGlaveRezervacij['STATUS'] ='Z' then begin
      tblDolocila['NAZIV_OSEBA;SPOL'] := dmGlaveRezervacij.tblGlaveRezervacij['NAZIV_OSEBA;SPOL'];
      if dmGlaveRezervacij.SifraGosta <> 0 then
        tblDolocila['GOST_ID'] := dmGlaveRezervacij.SifraGosta;
    end
//    else if tblDolocilaPARTNER_ID.AsInteger<>0 then { podan je partner }
//      tblDolocila['NAZIV_OSEBA'] := NazivPartnerja(tblDolocilaPARTNER_ID.AsInteger)
    else begin{ iz glave }
      tblDolocila['NAZIV_OSEBA;SPOL'] := dmGlaveRezervacij.tblGlaveRezervacij['NAZIV_OSEBA;SPOL'];
      if dmGlaveRezervacij.SifraGosta <> 0 then begin
        tblDolocila['GOST_ID'] := dmGlaveRezervacij.SifraGosta;

        dmSQL.Query('SELECT STALNOST,OPOMBA,PARTNER_ID '+
                    'FROM GOST WHERE GOST_ID='+FloatToStr(dmGlaveRezervacij.SifraGosta), 'dbRecepc');
        if not dmSQL.Prazno then begin

          {tblDolocila['STATUS_GOSTA'] := StatusGosta(tblDolocilaGOST_ID.Value);}
          tblDolocila['STATUS_GOSTA'] := dmSQL.SQL.FieldByName('STALNOST').AsInteger;
          if Trim(dmSQL.SQL.FieldByName('OPOMBA').AsString) <> '' then
            tblDolocila['OPOMBA'] := dmSQL.SQL.FieldByName('OPOMBA').AsString;

          if (Recepcija_prm='DELFIN') and (dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger<>0) and (tblDolocilaPARTNER_ID.AsInteger=0) then begin
            tblDolocila['PARTNER_ID'] := dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger;
          end;
        end;
      end;
    end;

  if (tblDolocila['NAZIV_OSEBA']=Null) AND (tblDolocilaPARTNER_ID.AsInteger<>0) then { podan je partner }
      tblDolocila['NAZIV_OSEBA'] := NazivPartnerja(tblDolocilaPARTNER_ID.AsInteger);


  if (tblDolocilaSPOL.AsString<>'M') AND
     (tblDolocilaSPOL.AsString<>'Z') then
    tblDolocilaSPOL.AsString := 'M';
end;

procedure TdmDolocila.tblDolocilaPARTNER_IDChange(Sender: TField);
begin
  inherited;
  PopraviGosta;
end;

function TdmDolocila.SinhronizirajTabelo(pRezId,pDolId:Integer):Boolean;

begin
  Result := True;
  with dmGlaveRezervacij do
    if UporabiSQL then
      begin
        Result := dmGlaveRezervacij.SinhronizirajTabelo(pRezId);
//        Result := dmGlaveRezervacij.SinhronizirajTabelo;

        if Result then
          begin
//12.05.2016      tblDolocila.Refresh;  // to je tekociprikaz
            if MsSql then begin
//              tblDolocila.Refresh;
//              tblDolocila.IndexFieldNames := 'REZERVACIJA_ID;DOLOCILO_ID';
//              tblDolocila.Refresh;
            end;

//            Self.TekociPrikaz := tblGlaveRezervacij['REZERVACIJA_ID'];
// sqlGlaveRezervacij mora ostati sql ker je lahko doloèilo z drugim id-jem
//            Result := tblDolocila.Locate('REZERVACIJA_ID;DOLOCILO_ID', VarArrayOf([tblGlaveRezervacij['REZERVACIJA_ID'],sqlGlaveRezervacij['DOLOCILO_ID']]),  []);
// 09.05.2019            Result := tblDolocila.Locate('DOLOCILO_ID', sqlGlaveRezervacijDOLOCILO_ID.AsInteger,  []);
            Result := tblDolocila.Locate('DOLOCILO_ID', pDolId,  []);
          end;
        if not Result then
          SplosnaNapaka('Napaka pri sinhronizaciji zapisov !');
      end;
end;

function TdmDolocila.PreveriStevilkoGosta(JaviNapako:Boolean):Boolean;
begin
  Result := dmGosti.GostObstaja(tblDolocilaGOST_ID.Value);
  if not Result and JaviNapako then
    begin
      if Prevedi_prm then
        SplosnaNapaka('Gost ne postoji !')
      else
        SplosnaNapaka('Napaèna številka gosta !');
      tblDolocilaGOST_ID.FocusControl;
    end;
end;

function TdmDolocila.DolociProcentPop_ProvPartnerja : Double;
begin
  Result := 0;
  try
//    if dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger <> 0 then begin

      dmSQL.Query(KonvertSQL.Prevedi_SQL(
           'select P1 + (P2*(100-P1)/100) + (P3*(100-P1)/100*(100-P2)/100) + (P4*(100-P3)/100*(100-P2)/100*(100-P1)/100) as ODSTOTEK '+
           'from ( '+
           '  select sum(decode(POZICIJA,1,ODSTOTEK,0)) as P1, '+
           '         sum(decode(POZICIJA,2,ODSTOTEK,0)) as P2, '+
           '         sum(decode(POZICIJA,3,ODSTOTEK,0)) as P3, '+
           '         sum(decode(POZICIJA,4,ODSTOTEK,0)) as P4 '+
           '  from ( '+
           '    select REZERV_POPUSTI.ODSTOTEK, REZERV_POPUSTI.POZICIJA '+
           '      from REZERV_POPUSTI,POPUST '+
           '     where REZERV_POPUSTI.POPUST_ID = POPUST.POPUST_ID '+
           '       and POPUST.VRSTA = ''R'''+
           '       and POPUST.STATUS = 3 '+
	   '       and REZERV_POPUSTI.POG_REZ_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger) +
           ' ) P ) P ' ),'dbRecepc');

//      dmSQL.Query('select ODSTOTEK from REZERV_POPUSTI '+
//                  ' where POG_REZ_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger),'dbRecepc');

      if (not dmSQL.SQL.EOF) AND (dmSQL.SQL.FieldByName('ODSTOTEK').AsFloat <> 0) then
        Result := dmSQL.SQL.FieldByName('ODSTOTEK').AsFloat

      else begin
        if dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger <> 0 then begin
          dmSQL.Query('select ZNE_PROVIZIJA1 from POGODBA '+
                      ' where POGODBA_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger),'dbRecepc');

          if not dmSQL.SQL.EOF then
            Result := dmSQL.SQL.FieldByName('ZNE_PROVIZIJA1').AsFloat;
        end
        else if dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger <> 0 then begin
          dmSQL.Query('select ODSTOTEK from PARTNER_POPUST '+
                      ' where PART_GOST=0 '+
                        ' and PARTNER_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger),'dbRecepc');

          if not dmSQL.SQL.EOF then
            Result := dmSQL.SQL.FieldByName('ODSTOTEK').AsFloat

          else begin
            dmSQL.Query('select PROVIZIJA as ODSTOTEK from PARTNER '+
                        ' where PARTNER_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger),'dbRecepc');

            if not dmSQL.SQL.EOF then
              Result := dmSQL.SQL.FieldByName('ODSTOTEK').AsFloat;
          end;
        end;
      end;
//    end;
  except
  end;
end;

function TdmDolocila.JePopustDovoljen(RezDol_id : integer) : boolean;
var
  Stavek : string;
begin
  Result := true;
  Stavek := 'select S.NI_POPUST, S.NI_PROVIZIJA '+
             ' from REZERV_STORITVE RS, STORITEV S '+
            ' where RS.VRSTA_STORITVE = S.VRSTA_STORITVE '+
              ' and RS.STORITEV_ID = S.STORITEV_ID '+
              ' and RS.REZERVACIJA_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger);
  if RezDol_id<>0 then
    Stavek := Stavek + ' and RS.DOLOCILO_ID = '+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger);

  dmsql.query(Stavek,'dbRecepc');

  if (not dmSQL.SQL.EOF) AND
     ((dmSQL.SQL.FieldByName('NI_POPUST').AsInteger = 1) OR (dmSQL.SQL.FieldByName('NI_PROVIZIJA').AsInteger = 1)) then
    Result := false;

end;

function TdmDolocila.DolociProcentProvPartnerja : Double;
begin
  Result := 0;
  try
    if dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger <> 0 then begin
      if dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger <> 0 then begin
        dmSQL.Query('select ZNE_PROVIZIJA1 from POGODBA '+
                    ' where POGODBA_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger),'dbRecepc');

        if not dmSQL.SQL.EOF then
          Result := dmSQL.SQL.FieldByName('ZNE_PROVIZIJA1').AsFloat;
      end
      else begin
        dmSQL.Query('select PROVIZIJA as ODSTOTEK from PARTNER '+
                    ' where PARTNER_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger),'dbRecepc');

        if not dmSQL.SQL.EOF then
          Result := dmSQL.SQL.FieldByName('ODSTOTEK').AsFloat;
      end;
    end;
  except
  end;
end;

procedure TdmDolocila.IzpisVWord(Kaj, RezDol_id: Integer; Seznam, Mail: boolean);
var
  html: WideString;
  v, d, ver: string;
begin
  html := '';
  v := '';
  d := '';
  ver := '*';
  IzpisVWord(Kaj, RezDol_id, Seznam, Mail, 0, v, html, d, ver, -1, -1);
end;


procedure TdmDolocila.IzpisVWord(Kaj, RezDol_id: Integer; Seznam, Mail: boolean; pTipIzdelave: Integer; var pVzorec: string; var pHtml: WideString; var pDokumentNaziv: string; var pCurrVerzija: string; pJS, pPlacnikID: Integer);
{ Izpise tekoce dolocilo. Predpostavlja, da je tudi glava rezervacije postavljena !}
const
  MaxVrstic = 20;

type
  PopustType = record
              naziv : string;
              proc  : double;
              proc_s: string;
              znes  : string;
            end;
  StorType = record
              naziv : widestring;
              stdni : string;
              kolic : string;
              cena  : string;
              znes  : string;
              N_ti  : integer;
            end;

var
  TipDokumenta : string;
  CurrVerzija, Verzija_oznaka, Verzija_sklic : string;

  // Template za storitve
  htmlStoritve_templateFrom: WideString;
//  htmlStoritve_nastavitve_templateFrom: WideString;
  htmlStoritve_groupby_templateFrom: WideString;

  htmlStoritve_templateTo: WideString;
//  htmlStoritve_nastavitve_templateTo: WideString;
  htmlStoritve_groupby_templateTo: WideString;

var
  PopustiRez : array[1..4] of PopustType;
  StorRez : array[1..20] of StorType;
var
  Vrednost_TT,Vrednost_dodatno : double;

  valuta,VrsCen,C_ai : integer;
  Titula,Nagovor,Drzava,OpisPrograma : string;
  N_S : widestring;

  NazivPlaci,NazivTarife : string;
  ProcentTarife,
  VrPlac, VrPlac_Plus, VrPlac_Minus,
  VrPlac_Neto, VrPlac_Plus_Neto, VrPlac_Minus_Neto,
  VrPlac_DDV, VrPlac_Plus_DDV, VrPlac_Minus_DDV : Double;


var
  Template,DokumentKoren,Dokument, DokumentKoren_pdf,Dokument_pdf : string;

  GoGa,Nag,Gosti,
  OP1,OP2,OPG,OPP,OPW,OPGA,SM_sklic,Z_obr,K_obr,Postrezba, OP_TIPP7, OP_TIPP8,
  Popust,Placilo,PlaciloPlus,PlaciloMinus,TelObr  : string;

  TekociTP,TP,NO,Destinac,OpisStor,OpisBiv,SM,NazivKat,Z_obr_opis,K_obr_opis,NS : widestring;
  Naslov_ulica, Naslov_posta, Naziv_Partnerja : widestring;
  PartnerID: Integer;
  PartnerDavcnaSt, PartnerUlica, PartnerPosta, PartnerDrzava: string;
  Naz,Ulic,Post : string;
  SklicRezervacijaSufix: string;
  PlacnikID: Integer;
  PlacnikNaziv, PlacnikDavcnaSt, PlacnikUlica, PlacnikPosta, PlacnikDrzava: string;

  Pogodb,Rez,Dol,Kategorija,StOseb,StSob,StNocitev, StOdrasli, StOtrok, StOsebPrijavnina,
  Valuta_id, OsebaID, Cenik_id : Integer;
  Referenca, Naziv_Nosilec,Naziv_OS,Oddelek_OS,Tel_OS,Fax_OS,Email_OS,Ura_prih,Ura_odh, StDni : string;
  DanD : string;
  DatumRez : TDateTime;
  //Bookmark : TBookmarkStr;
  Bookmark : TBookmark;
  Rezultat : Variant;
  Cena,CenaTT,Vrednost,VrednostQR,ZnizVrednost,Vred_Dajatev,ProcPop : Double;
  Cena_str,C_biv_str,C_tt_str,Vrednost_str,ZnizVrednost_str,Placati_str,VredAvansa_str,VredAvansaEUR_str, Neto_VR_BB_str : string;
  Vrednost_plus_tt_str,ZnizVrednost_plus_tt_str,ZnizVrednost_plus_tt_Avans_str,Placati_plus_tt_str : string;
  Tecaj,VrednostSIT,ZnizVrednostSIT,PlacatiSIT : Double;
  VrednostEUR_str,ZnizVrednostEUR_str,PlacatiEUR_str,CenaBivEUR_str,CenaTT_EUR_str : string;
  ZZZSZdrav,Zdrav,Part : string;
  Naz_val,Oznaka_val,OznakaEUR : string;
  JS : integer;
  JeRuscina : boolean;
  Naz_rac,Naz_rez,Opis : widestring;
  OpisObrati,OpisOsebe_obr,OpisCene_obr : string;

  CRM_Gost_id,
  CRM_Nivo,CRM_Stanje, CRM_tekst,CRM_BrisiTekst  : string;
  CRM_BrisiDatum_str, CRM_BrisiStanje_str : string;

  Cenik_naziv, Storitev_tekst, Cenik_tekst, KontaktObr_tekst, OpombeObr_tekst, OpombeObr2_tekst, Obrat_tekst, Ponudba_tekst,
  Destinac_tekst, Destinac_1_tekst,Destinac_2_tekst,Destinac_3_tekst,Destinac_4_tekst,Destinac_5_tekst,Destinac_6_tekst: widestring;
  OpisHTML_ponudbe, OpisHTML_ponudbe_2, QRkoda_WORD : widestring;
  OpisWord_ponudbe: TTabelaOpisWordPonudbe;
  QRkoda_HTML: widestring;
  QRkoda_DOC: TArray<System.Byte>;
//  LinkWebPlacilo : string;
  Online_placilo : widestring;
  RezervGUID: string;
  Destinac_id, Firma_id : integer;
  dmSQL1 : TdmSql;

  bivaOdMin, bivaDoMax: TDateTime;


  function JeVerzijaOK(Verzija : string) : boolean;
  begin
    result := true;

    result := VerzijaDok_prm and
              ((CurrVerzija = '*') or (CurrVerzija = Verzija));
  end;


  function DolociDanD(Datum:TDateTime):TDateTime;
  var
    Year, Month, Day: Word;
    Ok : Boolean;
  begin
    Result := Datum;
    DecodeDate(Datum, Year, Month, Day);
    Dec(Month);
    if Month=0 then
    begin
      Month := 12;
      Dec(Year);
    end;
    repeat
      Ok := True;
      try
        Result := EncodeDate(Year, Month, Day);
      except
        Dec(Day);
        Ok := False;
      end;
    until Ok or (Day<29);
    if not Ok then
      Result := Datum;
  end;

  function Odstrani0A(const Niz:string):string;
  var
    I : Integer;
  begin
    Result := Niz;
    repeat
      I := Pos(#$0A,Result);
      if I>0 then
        System.Delete(Result,I,1);
    until I=0;
  end;

  function DolocitevVzorca : boolean;
  begin
    JeRuscina := false;
    Result := false;

    if Mail AND (EmailTipDokumenta_prm = 'HTM') then
      TipDokumenta := EmailTipDokumenta_prm
    else if (JS_ruscina_prm<>0) AND (dmGlaveRezervacij.tblGlaveRezervacijJEZIK_SK.AsInteger=JS_ruscina_prm) then begin
      TipDokumenta := 'HTM';
      JeRuscina := true;
    end
    else
      TipDokumenta := TipDokumenta_prm;

    if Kaj=1 then begin
      if IzbiraDokumenta(tblDolocilaREZERVACIJA_ID.AsInteger, 'POT','.'+TipDokumenta, FPotZaWord+'VZORCI\POT*.'+TipDokumenta, Template, CurrVerzija) then begin
        Template      := FPotZaWord+'VZORCI\'+Template;
        DokumentKoren := FPotZaWord+'DOKUMENT\'+PredponaPOT_prm;
        DokumentKoren_pdf := FPotZaPDF+'DOKUMENT\'+PredponaPOT_prm;
        Result := true;
      end;
    end
    else if Kaj=2 then begin
      if IzbiraDokumenta(tblDolocilaREZERVACIJA_ID.AsInteger, 'OPO','.'+TipDokumenta, FPotZaWord+'VZORCI\OPO*.'+TipDokumenta, Template, CurrVerzija) then begin
        Template      := FPotZaWord+'VZORCI\'+Template;
        DokumentKoren := FPotZaWord+'DOKUMENT\'+PredponaOPO_prm;
        DokumentKoren_pdf := FPotZaPDF+'DOKUMENT\'+PredponaOPO_prm;
        Result := true;
      end;
    end
    else if Kaj=3 then begin
      if IzbiraDokumenta(tblDolocilaREZERVACIJA_ID.AsInteger, 'BLG','.'+TipDokumenta, FPotZaWord+'VZORCI\BLG*.'+TipDokumenta, Template, CurrVerzija) then begin
        Template      := FPotZaWord+'VZORCI\'+Template;
        DokumentKoren := FPotZaWord+'DOKUMENT\'+PredponaBLG_prm;
        DokumentKoren_pdf := FPotZaPDF+'DOKUMENT\'+PredponaBLG_prm;
        Result := true;
      end;
    end
    else if Kaj=4 then begin
      if IzbiraDokumenta(tblDolocilaREZERVACIJA_ID.AsInteger, 'PON','.'+TipDokumenta, FPotZaWord+'VZORCI\PON*.'+TipDokumenta, Template, CurrVerzija) then begin
        Template      := FPotZaWord+'VZORCI\'+Template;
        DokumentKoren := FPotZaWord+'DOKUMENT\'+PredponaPON_prm;
        DokumentKoren_pdf := FPotZaPDF+'DOKUMENT\'+PredponaPON_prm;
        Result := true;
      end;
    end
    else if Kaj=5 then begin
      if IzbiraDokumenta(tblDolocilaREZERVACIJA_ID.AsInteger, 'STO','.'+TipDokumenta, FPotZaWord+'VZORCI\STO*.'+TipDokumenta, Template, CurrVerzija) then begin
        Template      := FPotZaWord+'VZORCI\'+Template;
        DokumentKoren := FPotZaWord+'DOKUMENT\'+PredponaSTO_prm;
        DokumentKoren_pdf := FPotZaPDF+'DOKUMENT\'+PredponaSTO_prm;
        Result := true;
      end;
    end;
  end;


  procedure DolociPoljaPoloznice(var Znesek: Double; useQrCustomZnesek: Boolean);
  var
    ws:Service1Soap;
    myqrkoda :UpnQrKodaIzNizaRsTp;
    VsebinaQR : string;
    myqrstringbase64 : string;
    Dolzina : integer;

    Ime, Naslov, Kraj, Namen_placila, Rok_placila, Sklic,
    Naziv_firma, Naslov_firma, Kraj_firma, St_racuna_firma, Referenca_firma, Tip_Prostora : string;
//    Znesek : Double;
  begin

    Ime := dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString;
    Naslov := dmGlaveRezervacij.tblGlaveRezervacijNAS_ULICA.AsString;
    Kraj := dmGlaveRezervacij.tblGlaveRezervacijPOSTA_ID.AsString+' '+dmGlaveRezervacij.tblGlaveRezervacijNAS_POSTA.AsString;

    if useQrCustomZnesek = False then
    begin
      if dmGlaveRezervacij.tblGlaveRezervacij['ZNES_AVANS'] = null then begin
        if Recepcija_prm = 'DELFIN' then
          Znesek := AvansNaDan_prm * StNocitev
        else
          Znesek := VrednostQR * dmGlaveRezervacij.tblGlaveRezervacijPROC_AVANS.AsInteger / 100;
      end
      else if dmGlaveRezervacij.tblGlaveRezervacijZNES_AVANS.AsFloat <> 0 then begin
        Znesek := dmGlaveRezervacij.tblGlaveRezervacijZNES_AVANS.AsFloat;
      end
      else begin
        Znesek := 0;
      end;
    end;

    if Recepcija_prm = 'DELFIN' then begin
      if dmGlaveRezervacij.tblGlaveRezervacij['DAT_OPCIJA'] = null then
        Namen_placila := 'Akontacija storitev'
      else
        Namen_placila := 'Akontacija storitev Rok plaèila '+FormatDateTime('dd.mm.yyyy',dmGlaveRezervacij.tblGlaveRezervacijDAT_OPCIJA.AsDateTime);
    end
    else begin
      Namen_placila := 'Plaèilo rezervacije '+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger);
    end;

    if dmGlaveRezervacij.tblGlaveRezervacijDAT_OPCIJA.AsDateTime = 0 then
      Rok_placila := ''
    else
      Rok_placila := FormatDateTime('dd.mm.yyyy',dmGlaveRezervacij.tblGlaveRezervacijDAT_OPCIJA.AsDateTime);

    Naziv_firma := Poloznica_Firma_prm;
    Naslov_firma := Poloznica_Naslov_prm;
    Kraj_firma := Poloznica_Kraj_prm;
    St_racuna_firma := Poloznica_Racun_prm;

    if (Poloznica_Firma_prm = '') OR (Poloznica_Racun_prm = '') then begin
//       Poloznica_Naslov_prm, Poloznica_Kraj_prm,Poloznica_Racun_prm
      try
        dmSQL.Query('select NAZIV, NAS_ULICA, NAS_KRAJ, ZIRO from STR_MESTO '+
                    'where STR_MESTO_ID='+IntToStr(tblDolocilaOBRAT_ID.AsInteger), 'dbRecepc');
        if not dmSQL.Prazno then begin
          if (Poloznica_Firma_prm = '') then begin
		        Naziv_firma := dmSQL.SQL.FieldByName('NAZIV').AsString;
            Naslov_firma := dmSQL.SQL.FieldByName('NAS_ULICA').AsString;
            Kraj_firma := dmSQL.SQL.FieldByName('NAS_KRAJ').AsString;
    		  end;
          St_racuna_firma := dmSQL.SQL.FieldByName('ZIRO').AsString;

        end;
      except
      end;
    end;

    Sklic := IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger);

//    if Recepcija_prm = 'DELFIN' then
//      Sklic := '0100-'+Sklic
//  	else if Recepcija_prm = 'BLED_GHT' then
//      Sklic := Sklic + Verzija_sklic + '-03'
//  	else if Recepcija_prm = 'KRKA_ZDR' then
//      Sklic := SM_sklic + '-' + Sklic + '-10';

    // Sufix za sklic je preko parametra - tam so nastavljeni defaulti - ZL 18.2.2025
    if Recepcija_prm = 'DELFIN' then
      Sklic := '0100-'+Sklic + SklicZaRezervacijoSufix_prm
  	else if Recepcija_prm = 'BLED_GHT' then
      Sklic := Sklic + Verzija_sklic + SklicZaRezervacijoSufix_prm
  	else if Recepcija_prm = 'KRKA_ZDR' then
      Sklic := SM_sklic + '-' + Sklic + SklicZaRezervacijoSufix_prm;


    VsebinaQR := 'UPNQR'+#10#10#10#10#10 +
                  Copy(Ime,1,33) + #10 +
                  Copy(Naslov,1,33) + #10 +
                  Copy(Kraj,1,33) + #10 +
                  LeftPadChr(IntToStr(Round(Znesek * 100)),11,'0') + #10 +
                  #10#10 +
                  'ADVA' + #10 + //Chr(10) +
                  Copy(Namen_placila,1,42) + #10 +
                  Rok_placila + #10 +
                  'SI56'+St_racuna_firma + #10 +
                  'SI00' + Copy(Sklic,1,22) + #10 +
                  Copy(Naziv_firma,1,33) + #10 +
                  Copy(Naslov_firma,1,33) + #10 +
                  Copy(Kraj_firma,1,33) + #10;

    VsebinaQR := VsebinaQR + LeftPadChr(IntToStr(Length(VsebinaQR)),3,'0') + #10;

//    myqrkoda := uServiceProvider.ClientSvc.Service.UpnQrKodaIzNiza(VsebinaQR, Trunc(77*FaktorQR_prm));
//    myqrstringbase64:= TNetEncoding.Base64.EncodeBytesToString(myqrkoda.Koda);
//    QRkoda_HTML := myqrstringbase64;
//    QRkoda_DOC := myqrkoda.Koda;

    QRkoda_HTML := '';
    QRkoda_DOC := nil;
    myqrkoda := nil;

    try
      if Assigned(uServiceProvider.ClientSvc) and
         Assigned(uServiceProvider.ClientSvc.Service) then
      begin
        myqrkoda := uServiceProvider.ClientSvc.Service.UpnQrKodaIzNiza(VsebinaQR, Trunc(77 * FaktorQR_prm));
        if Assigned(myqrkoda) and (Length(myqrkoda.Koda) > 0) then
        begin
          myqrstringbase64 := TNetEncoding.Base64.EncodeBytesToString(myqrkoda.Koda);
          QRkoda_HTML := myqrstringbase64;
          QRkoda_DOC := myqrkoda.Koda;
        end;
      end;
    except
      on E: Exception do
      begin
        // Servis ni dosegljiv – pustimo prazno QR kodo, da se dokument vseeno kreira.
        dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                 'SERVIS R16 ZA KREIRANJE QR KODE NI DOSEGLJIV: uServiceProvider.ClientSvc.Service.UpnQrKodaIzNiza, QR KODA: ' + VsebinaQR);
        QRkoda_HTML := '';
        QRkoda_DOC := nil;
      end;
    end;

  end;

  procedure DolociPolja;
  var
    templ_empty, templ, tempo_empty, ponudba_html: WideString;
    sqlTemp, tempStr, tempStr1, tempZnes: string;
    j: TdmGlaveRezervacij;
    c, lastGroupByObratID, idx: integer;
    TStoritveList: TObjectList<TStoritve>;
    f: Double;
    m: TMatch;

  {type
    PopustType = record
                naziv : string;
                proc  : double;
                proc_s: string;
                znes  : string;
              end;
    StorType = record
                naziv : string;
                stdni : string;
                kolic : string;
                cena  : string;
                znes  : string;
                N_ti  : integer;
              end;

  var
    PopustiRez : array[1..4] of PopustType;
    StorRez : array[1..15] of StorType;
  var
    Vrednost_TT : double;

    valuta,VrsCen,C_ai : integer;
    Titula,Nagovor,N_S,Drzava,OpisPrograma : string;

    NazivPlaci,NazivTarife : string;
    ProcentTarife,
    VrPlac, VrPlac_Plus, VrPlac_Minus,
    VrPlac_Neto, VrPlac_Plus_Neto, VrPlac_Minus_Neto,
    VrPlac_DDV, VrPlac_Plus_DDV, VrPlac_Minus_DDV : Double;}

    procedure NastaviMinMaxDatumBivanja (pBivaOdMin: TDateTime; pBivaDoMax: TDateTime);
    begin
      // Postavimo min zaèetek in max konec bivanja (gleda vsa doloèila) ZL-14.12.2023
      if (bivaOdMin = NullDate)
        then bivaOdMin := pBivaOdMin
        else if (bivaOdMin > pBivaOdMin) then bivaOdMin := pBivaOdMin;
      if (bivaDoMax = NullDate)
        then bivaDoMax := pBivaDoMax
        else if (bivaDoMax < pBivaDoMax) then bivaDoMax := pBivaDoMax;
    end;

    procedure PostaviPodatkeIzDolocila;
    begin
      if tblDolocilaSTATUS.AsString = 'S' then Exit;

      with dmDolocila do begin

        // Postavimo min zaèetek in max konec bivanja (gleda vsa nestornirana doloèila) ZL-14.12.2023
        NastaviMinMaxDatumBivanja (tblDolocilaDATUM_ZAC.AsDateTime, tblDolocilaDATUM_KON.AsDateTime);

        Rezultat := dmSQL.Lookup('SELECT NAZIV,KATEGORIJA_ID,NAZIV_POTRD FROM TIP_PROSTOR '+
                                 'WHERE TIP_PROSTOR_ID='+IntToStr(tblDolocilaTIP_PROSTORA.AsInteger),
                                 'DBRECEPC');
        if not dmSQL.Prazno then
          begin
            if JS>1 then
              PodajTujeNaziveStoritve_Obrat(Firma_id,JS,TipiPros,
                                            tblDolocilaTIP_PROSTORA.AsInteger,
                                            tblDolocilaOBRAT_ID.AsInteger,
                                            Naz_rac,Naz_rez);

            if Naz_rez<>'' then
              TekociTP := tblDolocilaKOLIKO_SOB.AsString+' '+Naz_rez
            else if Naz_rac<>'' then
              TekociTP := tblDolocilaKOLIKO_SOB.AsString+' '+Naz_rac
            else if Rezultat[2]<>'' then    { naziv tipa prostora za potrditev }
              TekociTP := tblDolocilaKOLIKO_SOB.AsString+' '+Rezultat[2]
            else
              TekociTP := tblDolocilaKOLIKO_SOB.AsString+' '+Rezultat[0];

            Kategorija := Rezultat[1];
          end
        else
          begin
            TekociTP := '';
            Kategorija := 0;
         end;

        if TP='' then
          TP := TekociTP
        else
          TP := TP+', '+TekociTP;

        if Gosti='' then
          Gosti := tblDolocilaNAZIV_OSEBA.AsString
        else begin
          // Dodana kontrola da se ne podvajajo gosti - ZL 12.05.2023
          if not Gosti.Contains(tblDolocilaNAZIV_OSEBA.AsString)
          then Gosti := Gosti+', '+tblDolocilaNAZIV_OSEBA.AsString;
        end;

        dmStoritveRezervacije.OpisBivanja(Rez,tblDolocilaDOLOCILO_ID.AsInteger, Firma_id,JS, N_S,Opis,Cena,Valuta_id);
        if OpisStor='' then
          OpisStor := tblDolocilaKOLIKO_SOB.AsString+' '+N_S
        else begin
          try
            OpisStor := OpisStor+','+#13+tblDolocilaKOLIKO_SOB.AsString+' '+N_S;
          except
          end;
        end;

//        dmStoritveRezervacije.OpisBivanja(Rez,tblDolocilaDOLOCILO_ID.AsInteger, Firma_id,0, N_S,Cena,Valuta_id);
        Cena_str := FormatFloat('###,###,##0.00',Cena);
        Naz_val := NazivValute(Valuta_id, Oznaka_val);
        if OpisBiv='' then
          OpisBiv := tblDolocilaKOLIKO_SOB.AsString+' '+N_S+' '+Trim(Cena_str)+' '+Oznaka_val
        else begin
          try
            OpisBiv := OpisBiv+', '+#13+tblDolocilaKOLIKO_SOB.AsString+' '+N_S+' '+Trim(Cena_str)+' '+Oznaka_val;
          except
          end;
        end;

        StOseb := StOseb + tblDolocilaKOLIKO_OSEB.AsInteger;
        StSob  := StSob  + tblDolocilaKOLIKO_SOB.AsInteger;
        StNocitev := StNocitev + (tblDolocilaKOLIKO_OSEB.AsInteger *
                                  (Trunc(tblDolocilaDATUM_KON.AsDateTime) - Trunc(tblDolocilaDATUM_ZAC.AsDateTime)));

        StOdrasli := StOdrasli + (tblDolocilaKOLIKO_OSEB.AsInteger -
                                  tblDolocilaKOLIKO_OTROK.AsInteger -
                                  tblDolocilaKOLIKO_OTROK_1.AsInteger -
                                  tblDolocilaKOLIKO_OTROK_2.AsInteger);
        StOtrok   := StOtrok + (tblDolocilaKOLIKO_OTROK.AsInteger +
                                tblDolocilaKOLIKO_OTROK_1.AsInteger +
                                tblDolocilaKOLIKO_OTROK_2.AsInteger);

        if PrijavninaStarost_prm=0 then
          StOsebPrijavnina := StOseb

        else begin
          StOsebPrijavnina := StOsebPrijavnina +
                                 (tblDolocilaKOLIKO_OSEB.AsInteger -
                                  tblDolocilaKOLIKO_OTROK.AsInteger -
                                  tblDolocilaKOLIKO_OTROK_1.AsInteger -
                                  tblDolocilaKOLIKO_OTROK_2.AsInteger);

          if (tblDolocila['STAROST_1'] = null) or (tblDolocilaSTAROST_1.AsInteger >= PrijavninaStarost_prm) then
            StOsebPrijavnina := StOsebPrijavnina + tblDolocilaKOLIKO_OTROK.AsInteger;

          if (tblDolocila['STAROST_2'] = null) or (tblDolocilaSTAROST_2.AsInteger >= PrijavninaStarost_prm) then
            StOsebPrijavnina := StOsebPrijavnina + tblDolocilaKOLIKO_OTROK_1.AsInteger;

          if (tblDolocila['STAROST_3'] = null) or (tblDolocilaSTAROST_3.AsInteger >= PrijavninaStarost_prm) then
            StOsebPrijavnina := StOsebPrijavnina + tblDolocilaKOLIKO_OTROK_2.AsInteger;
        end;

      end;
    end;

    procedure ObdelajPopuste;
    var
      dmSQLtmp : TdmSql;
      Stavek : string;
      I,StatusPop : integer;
      Znesek,VrP,VredPop,SumVredPop : double;

      function Spremenjen_StatusPop : boolean;
      begin
        if StatusPop in [6,7] then
          Result := not (dmSQLtmp.SQL.FieldByName('STATUS').AsInteger in [6,7])
//        else if StatusPop in [11,12] then
//          Result := not (dmSQLtmp.SQL.FieldByName('STATUS').AsInteger in [11,12])
        else
          Result := StatusPop <> dmSQLtmp.SQL.FieldByName('STATUS').AsInteger;
      end;

    begin

      dmSQLtmp:=TdmSql.Create(nil);

    {  Stavek := 'select REZERV_POPUSTI.POPUST_ID, POPUST.NAZIV, REZERV_POPUSTI.ODSTOTEK, REZERV_POPUSTI.ZNESEK, POPUST.STATUS '+
                 ' from REZERV_POPUSTI, POPUST '+
                ' where POPUST.VRSTA = ''R'''+
                  ' and REZERV_POPUSTI.POPUST_ID = POPUST.POPUST_ID '+
                  ' and REZERV_POPUSTI.POG_REZ_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger);
      if ZnesPopustPrej_prm then
        Stavek := Stavek + ' order by POPUST.STATUS,REZERV_POPUSTI.ZNESEK,REZERV_POPUSTI.POZICIJA'
      else
        Stavek := Stavek + ' order by POPUST.STATUS,REZERV_POPUSTI.ZNESEK desc,REZERV_POPUSTI.POZICIJA';}

// Igor 10.07.2013 >>
      Stavek := 'select REZERV_POPUSTI.POPUST_ID, POPUST.NAZIV, REZERV_POPUSTI.ODSTOTEK, REZERV_POPUSTI.ZNESEK, POPUST.STATUS, REZERV_POPUSTI.POZICIJA '+
                 ' from REZERV_POPUSTI, POPUST '+
                ' where POPUST.VRSTA = ''R'''+
                  ' and REZERV_POPUSTI.POPUST_ID = POPUST.POPUST_ID '+
                  ' and REZERV_POPUSTI.POG_REZ_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger) +

                'union '+
                'select PARTNER_POPUST.POPUST_ID,POPUST.NAZIV, PARTNER_POPUST.ODSTOTEK, 0 as ZNESEK, POPUST.STATUS, 5 as POZICIJA '+
                 ' from PARTNER_POPUST,POPUST '+
                ' where PARTNER_POPUST.POPUST_ID = POPUST.POPUST_ID '+
                  ' and PARTNER_POPUST.PART_GOST = 0 '+
                  ' and PARTNER_POPUST.PARTNER_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger) +
                  ' and (PARTNER_POPUST.OBRAT_ID is null OR PARTNER_POPUST.OBRAT_ID = '+IntToStr(tblDolocilaOBRAT_ID.AsInteger)+') '+
                  ' and PARTNER_POPUST.POPUST_ID not in (select REZERV_POPUSTI.POPUST_ID '+
                                                         ' from REZERV_POPUSTI '+
                                                        ' where REZERV_POPUSTI.POG_REZ_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+') '+

                'union '+
                'select PARTNER_POPUST.POPUST_ID,POPUST.NAZIV, PARTNER_POPUST.ODSTOTEK, 0 as ZNESEK, POPUST.STATUS, 5 as POZICIJA '+
                 ' from PARTNER_POPUST,POPUST '+
                ' where PARTNER_POPUST.POPUST_ID = POPUST.POPUST_ID '+
                  ' and PARTNER_POPUST.PART_GOST = 1 '+
                  ' and PARTNER_POPUST.PARTNER_ID = '+FloatToStr(dmGlaveRezervacij.SifraGosta) +
                  ' and (PARTNER_POPUST.OBRAT_ID is null OR PARTNER_POPUST.OBRAT_ID = '+IntToStr(tblDolocilaOBRAT_ID.AsInteger)+') '+
                  ' and PARTNER_POPUST.POPUST_ID not in (select REZERV_POPUSTI.POPUST_ID '+
                                                         ' from REZERV_POPUSTI '+
                                                        ' where REZERV_POPUSTI.POG_REZ_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+') ';

      if ZnesPopustPrej_prm then
        Stavek := Stavek + ' order by STATUS, ZNESEK desc, POZICIJA'
      else
        Stavek := Stavek + ' order by STATUS, ZNESEK, POZICIJA';
// Igor 26.03.2013 <<

      dmSQLtmp.Query(KonvertSQL.Prevedi_SQL(Stavek), 'dbRecepc');

      I := 1;
      Naz_rez := '';
      Znesek := Vrednost - Vred_Dajatev;
      SumVredPop := 0;
      StatusPop := 0;

      while (not dmSQLtmp.SQL.Eof) AND (I<=4) do begin

        if Spremenjen_StatusPop {StatusPop <> dmSQLtmp.SQL.FieldByName('STATUS').AsInteger} then begin
          StatusPop := dmSQLtmp.SQL.FieldByName('STATUS').AsInteger;

          if DnevneCene_prm then begin
            if RezDol_id=0 then
              Znesek := VrednostRezervacije(Rez, 0, dmSQLtmp.SQL.FieldByName('STATUS').AsInteger, CurrVerzija, valuta)
            else
              Znesek := VrednostRezervacije(Rez, Dol, dmSQLtmp.SQL.FieldByName('STATUS').AsInteger, CurrVerzija, valuta);
          end
          else begin
            if RezDol_id=0 then
              Znesek := PodajVrednostRezervacije(Rez, 0, dmSQLtmp.SQL.FieldByName('STATUS').AsInteger,0,0, valuta, -1)
            else
              Znesek := PodajVrednostRezervacije(Rez, Dol, dmSQLtmp.SQL.FieldByName('STATUS').AsInteger,0,0, valuta, -1);
          end;

        end;

        if JS>1 then
          PodajTujeNaziveStoritve(Firma_id,JS,Popusti,dmSQLtmp.SQL.FieldByName('POPUST_ID').AsInteger, Naz_rac,Naz_rez);

        if Naz_rez<>'' then
          PopustiRez[I].naziv := Naz_rez
        else if Naz_rac<>'' then
          PopustiRez[I].naziv := Naz_rac
        else
          PopustiRez[I].naziv := dmSQLtmp.SQL.FieldByName('NAZIV').AsString;

        PopustiRez[I].proc := dmSQLtmp.SQL.FieldByName('ODSTOTEK').AsFloat;
        PopustiRez[I].proc_s := FloatToStr(dmSQLtmp.SQL.FieldByName('ODSTOTEK').AsFloat) + ' %';

        if ZnesPopustPrej_prm then begin
          // zneskovni
          if ZnPop_Dni_gost_prm then
            VrP := dmSQLtmp.SQL.FieldByName('ZNESEK').AsFloat * StOseb * Trunc(tblDolocilaDATUM_KON.AsDateTime - tblDolocilaDATUM_ZAC.AsDateTime)
          else
            VrP := dmSQLtmp.SQL.FieldByName('ZNESEK').AsFloat;
          VredPop := VrP;
          Znesek := Znesek - VrP;
          // procentualni
          VrP := Znesek * dmSQLtmp.SQL.FieldByName('ODSTOTEK').AsFloat / 100;
          VredPop := VredPop + VrP;
          Znesek := Znesek - VrP;
        end
        else begin
          // procentualni
          VrP := Znesek * dmSQLtmp.SQL.FieldByName('ODSTOTEK').AsFloat / 100;
          VredPop := VrP;
          Znesek := Znesek - VrP;
          // zneskovni
          if ZnPop_Dni_gost_prm then
            VrP := dmSQLtmp.SQL.FieldByName('ZNESEK').AsFloat * StOseb * Trunc(tblDolocilaDATUM_KON.AsDateTime - tblDolocilaDATUM_ZAC.AsDateTime)
          else
            VrP := dmSQLtmp.SQL.FieldByName('ZNESEK').AsFloat;
          VredPop := VredPop + VrP;
          Znesek := Znesek - VrP;
        end;

        SumVredPop := SumVredPop + VredPop;
        PopustiRez[I].znes := FormatFloat('##,###,##0.00', -VredPop);

        Inc(I);

        dmSQLtmp.SQL.Next;
      end;

      if SumVredPop<>0 then
        ZnizVrednost := Vrednost - SumVredPop;

      dmSQLtmp.Free;
      dmSQLtmp:=Nil;
    end;

    procedure ObdelajStoritve_Dnevne;
    var
      I: integer;
      Biv_ok,TT_ok,Prij_OK : boolean;
      VR_TT, C_TT : double;
      Stavek, NazivStor : string;
      OpisHTML_vrstice,OpisHTML_vrstice_2, Opis_vrstice,Opis_vrstice_2, polje : string;//widestring;

      SaveVRSTA, SaveSTORITEV, SaveOSEB : Integer;
      SaveCena, Save_VRED, SavePopust : Double;
      SaveDatumOd, SaveDatumDo : TDateTime;
      Save_DNI : Integer;
      seznamPolj: TStringList;

      fnd: Boolean;
      j, fndObratID: Integer;
      Tds: TStoritve;

    var
      Tarifa:Integer;
      Procent:double;


      procedure InitSave;
      begin
        SaveVRSTA       := 0;
        SaveSTORITEV    := 0;
        SaveOSEB        := 0;
        SaveCena        := 0;
        SavePopust      := 0;
        SaveDatumOd     := 0;
        SaveDatumDo     := 0;

        Save_DNI        := 0;
        Save_VRED       := 0;
      end;

      procedure UpdateSave;
      begin
        if JS>1 then
          PodajTujeNaziveStoritve_Obrat(Firma_id,JS,
                                        sqlPonubdaRez_htmlVRSTA_STORITVE.AsInteger,
                                        sqlPonubdaRez_htmlSTORITEV_ID.AsInteger,
                                        sqlPonubdaRez_htmlOBRAT_ID.AsInteger,
                                        Naz_rac,Naz_rez);
//          PodajTujeNaziveStoritve(Firma_id,JS,sqlPonubdaRez_htmlVRSTA_STORITVE.AsInteger,
//                                              sqlPonubdaRez_htmlSTORITEV_ID.AsInteger, Naz_rac,Naz_rez);

        if Naz_rez<>'' then
          NazivStor := Naz_rez
        else if Naz_rac<>'' then
          NazivStor := Naz_rac
        else
          NazivStor := NazivStoritve(sqlPonubdaRez_htmlVRSTA_STORITVE.AsInteger, sqlPonubdaRez_htmlSTORITEV_ID.AsInteger);

        if PredponaNazivCenikovRacun_prm  AND (JS>1) AND (sqlPonubdaRez_htmlPOGODBA_ID.AsInteger<SKU_CENIK) then begin
          PodajTujeNaziveStoritve_Obrat(Firma_id,JS,92,
                                        sqlPonubdaRez_htmlPOGODBA_ID.AsInteger,
                                        sqlPonubdaRez_htmlOBRAT_ID.AsInteger,
                                        Naz_rac,Naz_rez);

          if Naz_rez<>'' then
            NazivStor := Naz_rez + ' '+ NazivStor
          else if Naz_rac<>'' then
            NazivStor := Naz_rac + ' '+ NazivStor;
        end;

        SaveVRSTA         := sqlPonubdaRez_htmlVRSTA_STORITVE.AsInteger;
        SaveSTORITEV      := sqlPonubdaRez_htmlSTORITEV_ID.AsInteger;
        SaveOSEB          := sqlPonubdaRez_htmlOSEB.AsInteger;
        SaveCena          := sqlPonubdaRez_htmlCENA.AsFloat;
        SavePopust        := sqlPonubdaRez_htmlPOPUST.AsFloat;
        SaveDatumOd       := sqlPonubdaRez_htmlDATUM_OD.AsDateTime;
        SaveDatumDo       := sqlPonubdaRez_htmlDATUM_DO.AsDateTime;

        Save_DNI          := sqlPonubdaRez_htmlDNI.AsInteger;
        Save_VRED         := sqlPonubdaRez_htmlVRED.AsFloat;


        PodajTarifoInProcentStoritve(sqlPonubdaRez_htmlVRSTA_STORITVE.AsInteger, sqlPonubdaRez_htmlSTORITEV_ID.AsInteger,
                                        Tarifa, Procent);

      end;

      function JeSprememba : boolean;
      begin
        Result :=
          (SaveVRSTA         <> sqlPonubdaRez_htmlVRSTA_STORITVE.AsInteger) OR
          (SaveSTORITEV      <> sqlPonubdaRez_htmlSTORITEV_ID.AsInteger) OR
          (SaveOSEB          <> sqlPonubdaRez_htmlOSEB.AsInteger) OR
          (ABS(SaveCena   - sqlPonubdaRez_htmlCENA.AsFloat) > 0.01) OR
          (ABS(SavePopust - sqlPonubdaRez_htmlPOPUST.AsFloat) > 0.01);


    //    if (not Result) and (sqlRS_dnevniVRSTA_STORITVE.AsInteger >= 5) AND
    //                        (sqlRS_dnevniOBLIKA_STORITVE.AsInteger = 1) then begin
    //      Result := SaveDatum + 1     <> sqlRS_dnevniDATUM.AsDateTime;
    //
    //      if not Result then
    //        SaveDatum         := sqlRS_dnevniDATUM.AsDateTime;
    //
    //    end;

      end;


      procedure VpisiOpisHTML_ponudbe;
      begin
//<tr><td>$STORITEV</td><td>$DATUM</td><td>$DNI</td><td>$KOLICINA</td><td>$POPUST</td><td>$CENA</td><td>$VREDNOST</td></tr>

        StrFunc.Replace(Opis_vrstice,'$STORITEV', NazivStor,false);

        if SaveDatumOd <> SaveDatumDo then
          polje := FormatDateTime('dd.mm.yyyy',SaveDatumOd) + ' - ' + FormatDateTime('dd.mm.yyyy',SaveDatumDo)
        else
          polje := FormatDateTime('dd.mm.yyyy',SaveDatumOd);
        StrFunc.Replace(Opis_vrstice,'$DATUM',    polje,false);

        StrFunc.Replace(Opis_vrstice,'$DNI',      FloatToStr(Save_DNI),false);
        StrFunc.Replace(Opis_vrstice,'$KOLICINA', FloatToStr(SaveOSEB),false);

        if SavePopust <> 0 then
          polje := FormatFloat('##,###,##0', SavePopust)+'%'
        else
         polje := '';
        StrFunc.Replace(Opis_vrstice,'$POPUST',   polje,false);

        StrFunc.Replace(Opis_vrstice,'$CENA',     FormatFloat('##,###,##0.00', SaveCena),false);
        StrFunc.Replace(Opis_vrstice,'$VREDNOST', FormatFloat('##,###,##0.00', Save_VRED),false);


        OpisHTML_ponudbe := OpisHTML_ponudbe + Opis_vrstice;
      end;

      procedure VpisiOpisHTML_ponudbe_2;
      begin
//<tr><td>$STORITEV</td><td>$DATUM</td><td>$DNI</td><td>$KOLICINA</td><td>$POPUST</td><td>$CENA</td><td>$VREDNOST</td></tr>

        StrFunc.Replace(Opis_vrstice_2,'$STORITEV', NazivStor,false);

        if SaveDatumOd <> SaveDatumDo then
          polje := FormatDateTime('dd.mm.yyyy',SaveDatumOd) + ' - ' + FormatDateTime('dd.mm.yyyy',SaveDatumDo)
        else
          polje := FormatDateTime('dd.mm.yyyy',SaveDatumOd);
        StrFunc.Replace(Opis_vrstice_2,'$DATUM',    polje,false);

        StrFunc.Replace(Opis_vrstice_2,'$DNI',      FloatToStr(Save_DNI),false);
        StrFunc.Replace(Opis_vrstice_2,'$KOLICINA', FloatToStr(SaveOSEB),false);

        if SavePopust <> 0 then
          polje := FormatFloat('##,###,##0', SavePopust)+'%'
        else
         polje := '';
        StrFunc.Replace(Opis_vrstice_2,'$POPUST',   polje,false);

        StrFunc.Replace(Opis_vrstice_2,'$CENA',     FormatFloat('##,###,##0.00', SaveCena),false);
        StrFunc.Replace(Opis_vrstice_2,'$VREDBREZDDV', FormatFloat('##,###,##0.00', (Save_VRED * 100 / (100 + Procent))),false);
        StrFunc.Replace(Opis_vrstice_2,'$VREDNOST', FormatFloat('##,###,##0.00', Save_VRED),false);

        if Tarifa<>0 then begin
          StrFunc.Replace(Opis_vrstice_2,'$TARIFA',   FormatFloat('##,###,##0.00', Procent),false);
          StrFunc.Replace(Opis_vrstice_2,'$DDV',      FormatFloat('##,###,##0.00', Save_VRED - (Save_VRED * 100 / (100 + Procent))),false);
        end
        else begin
          StrFunc.Replace(Opis_vrstice_2,'$TARIFA',   FormatFloat('##,###,##0.00', 0),false);
          StrFunc.Replace(Opis_vrstice_2,'$DDV',      FormatFloat('##,###,##0.00', Save_VRED),false);
        end;


        OpisHTML_ponudbe_2 := OpisHTML_ponudbe_2 + Opis_vrstice_2;
      end;

      procedure VpisiOpisWord_ponudbe();
      var
        i, cnt: Integer;
      begin
        if (seznamPolj <> nil) and (seznamPolj.Count > 0) then
        begin
          cnt := Length(OpisWord_ponudbe);
          SetLength(OpisWord_ponudbe, cnt + 1, seznamPolj.Count);
          for i := 0 to seznamPolj.Count - 1 do
          begin
            if seznamPolj[i] = '$STORITEV' then
            begin
              OpisWord_ponudbe[cnt, i] := NazivStor;
            end else
            if seznamPolj[i] = '$DATUM' then
            begin
              if SaveDatumOd <> SaveDatumDo then
                polje := FormatDateTime('dd.mm.yyyy',SaveDatumOd) + ' - ' + FormatDateTime('dd.mm.yyyy',SaveDatumDo)
              else
                polje := FormatDateTime('dd.mm.yyyy',SaveDatumOd);
              OpisWord_ponudbe[cnt, i] := polje;
            end else
            if seznamPolj[i] = '$DNI' then
            begin
              OpisWord_ponudbe[cnt, i] := FloatToStr(Save_DNI);
            end else
            if seznamPolj[i] = '$KOLICINA' then
            begin
              OpisWord_ponudbe[cnt, i] := FloatToStr(SaveOSEB);
            end else
            if seznamPolj[i] = '$POPUST' then
            begin
              if SavePopust <> 0 then
                polje := FormatFloat('##,###,##0', SavePopust)+'%'
              else
               polje := '';
              OpisWord_ponudbe[cnt, i] := polje;
            end else
            if seznamPolj[i] = '$CENA' then
            begin
              polje := FormatFloat('##,###,##0.00', SaveCena);
              OpisWord_ponudbe[cnt, i] := polje;
            end else
            if seznamPolj[i] = '$VREDNOST' then
            begin
              polje := FormatFloat('##,###,##0.00', Save_VRED);
              OpisWord_ponudbe[cnt, i] := polje;
            end;
          end;
        end;
      end;


      function TaksaOK : boolean;
      begin
        result := true;

        if (dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger<>0) then begin
          dmsql.query(KonvertSQL.Prevedi_SQL(
                      'SELECT TT_V_CENI FROM POGODBA '+
                      'WHERE POGODBA_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger)),'DBRECEPC');
          if (not dmsql.Prazno) then begin
            if (dmsql.sql.fieldbyname('TT_V_CENI').AsInteger = 1) then begin
              Result := false;
            end;
          end;
        end;
      end;

      function PrijavninaOK : boolean;
      begin
        result := true;

        if (dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger<>0) then begin
          dmsql.query(KonvertSQL.Prevedi_SQL(
                      'SELECT PRIJAVNINA, PRIJAVNINA_V_CENI FROM POGODBA '+
                      'WHERE POGODBA_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger)),'DBRECEPC');
          if (not dmsql.Prazno) then begin
//            PRIJAVNINA = 0 -- tip gosta; 1 -- NE; 2 -- DA

            if (dmsql.sql.fieldbyname('PRIJAVNINA').AsInteger = 0) then begin
              dmsql.query(KonvertSQL.Prevedi_SQL(
                          'SELECT PRIJAVNINA FROM TIP_GOST '+
                          'WHERE TIP_GOST_ID='+IntToStr(tblDolocilaTIP_GOST_ID.AsInteger)),'DBRECEPC');

              if not dmsql.Prazno and (dmsql.sql.fieldbyname('PRIJAVNINA').AsInteger=0) then
                Result := false;
            end
            else if (dmsql.sql.fieldbyname('PRIJAVNINA').AsInteger = 1) OR (dmsql.sql.fieldbyname('PRIJAVNINA_V_CENI').AsInteger = 1) then begin
              Result := false;
            end;
          end;
        end;
      end;

      function ParseHTMLTable(pHtmlTable: string): TStringList;
      var
        i: Integer;
        ListOfStrings, ListOfStringsClear: TStringList;
      begin
          ListOfStrings := TStringList.Create;
          ListOfStrings.Delimiter       := '>';
          ListOfStrings.StrictDelimiter := True; // Requires D2006 or newer.
          ListOfStrings.DelimitedText   := pHtmlTable;

         for i := 0 to ListOfStrings.Count - 1 do
         begin
           if ContainsStr(ListOfStrings[i], '$STORITEV') then ListOfStrings[i] := '$STORITEV'
           else if ContainsStr(ListOfStrings[i], '$DATUM') then ListOfStrings[i] := '$DATUM'
           else if ContainsStr(ListOfStrings[i], '$DNI') then ListOfStrings[i] := '$DNI'
           else if ContainsStr(ListOfStrings[i], '$KOLICINA') then ListOfStrings[i] := '$KOLICINA'
           else if ContainsStr(ListOfStrings[i], '$POPUST') then ListOfStrings[i] := '$POPUST'
           else if ContainsStr(ListOfStrings[i], '$CENA') then ListOfStrings[i] := '$CENA'
           else if ContainsStr(ListOfStrings[i], '$VREDNOST') then ListOfStrings[i] := '$VREDNOST'
           else ListOfStrings[i] := '';
         end;
         ListOfStringsClear := TStringList.Create;
         for i := 0 to ListOfStrings.Count - 1 do
         begin
           if ListOfStrings[i] <> '' then  ListOfStringsClear.Add(ListOfStrings[i]);
         end;
         ListOfStrings := nil;
         Result := ListOfStringsClear;
      end;


      function PodajCenoPrijavnine : double;
      begin
        if (CenaPrijavnina_old_prm<>0) AND (DatumPrijavnina_old_prm<>0) AND (tblDolocilaDATUM_CREATE.AsDateTime <= DatumPrijavnina_old_prm) then
          Result := CenaPrijavnina_old_prm

        else
          Result := CenaStoritveNaDan(999999,tblDolocilaOBRAT_ID.AsInteger,5,SifPrijavnina_prm,Valuta_id,tblDolocilaDATUM_ZAC.AsDateTime, C_ai);

      end;

    begin
      I := 1;
      Biv_ok := false;
      TT_ok := false;
      Prij_OK := false;
      Vrednost_TT := 0;
      Vrednost_dodatno := 0;

      sqlPonubdaRez.Close;
      sqlPonubdaRez.paramByName('RezId').AsInteger:=dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
      if RezDol_id=0 then
        sqlPonubdaRez.paramByName('DolId').AsInteger:=0
      else
        sqlPonubdaRez.paramByName('DolId').AsInteger:=tblDolocilaDOLOCILO_ID.AsInteger;
      sqlPonubdaRez.paramByName('Verzija').AsString:=CurrVerzija;
      sqlPonubdaRez.Open;

      while (not sqlPonubdaRez.Eof) AND (I<=MaxVrstic) do begin

        if sqlPonubdaRezVRSTA_STORITVE.AsInteger = 3 then
          Cenik_id := sqlPonubdaRezPOGODBA_ID.AsInteger;


        if not Biv_ok then
          Biv_ok := sqlPonubdaRezVRSTA_STORITVE.AsInteger = 3;
        if not TT_ok then
          TT_ok := sqlPonubdaRezVRSTA_STORITVE.AsInteger = 4;
        if not Prij_OK then
          Prij_OK := (sqlPonubdaRezVRSTA_STORITVE.AsInteger = 5) AND
                     (sqlPonubdaRezSTORITEV_ID.AsInteger = SifPrijavnina_prm);

        if JS>1 then
          PodajTujeNaziveStoritve_Obrat(Firma_id,JS,
                                        sqlPonubdaRezVRSTA_STORITVE.AsInteger,
                                        sqlPonubdaRezSTORITEV_ID.AsInteger,
                                        tblDolocilaOBRAT_ID.AsInteger,
                                        Naz_rac,Naz_rez);
//          PodajTujeNaziveStoritve(Firma_id,JS,sqlPonubdaRezVRSTA_STORITVE.AsInteger,
//                                              sqlPonubdaRezSTORITEV_ID.AsInteger, Naz_rac,Naz_rez);

        if Naz_rez<>'' then
          StorRez[I].naziv := Naz_rez
        else if Naz_rac<>'' then
          StorRez[I].naziv := Naz_rac
        else
          StorRez[I].naziv := NazivStoritve(sqlPonubdaRezVRSTA_STORITVE.AsInteger, sqlPonubdaRezSTORITEV_ID.AsInteger);

        if PredponaNazivCenikovRacun_prm AND (JS>1) AND (sqlPonubdaRezPOGODBA_ID.AsInteger<SKU_CENIK) then begin
          PodajTujeNaziveStoritve_Obrat(Firma_id,JS,92,
                                        sqlPonubdaRezPOGODBA_ID.AsInteger,
                                        tblDolocilaOBRAT_ID.AsInteger,
                                        Naz_rac,Naz_rez);

          if Naz_rez<>'' then
            StorRez[I].naziv := Naz_rez + ' '+ StorRez[I].naziv
          else if Naz_rac<>'' then
            StorRez[I].naziv := Naz_rac + ' '+ StorRez[I].naziv;
        end;


        StorRez[I].stdni := FloatToStr(sqlPonubdaRezDNI.AsInteger);
        StorRez[I].kolic := FloatToStr(sqlPonubdaRezOSEB.AsFloat);
        StorRez[I].cena := FormatFloat('##,###,##0.00', sqlPonubdaRezCENA.AsFloat);
        StorRez[I].znes := FormatFloat('##,###,##0.00', sqlPonubdaRezVRED.AsFloat);


        Inc(I);

        sqlPonubdaRez.Next;
      end;
      sqlPonubdaRez.Close;


      if Biv_ok AND (not TT_ok) AND TT_NaRez_prm AND (tblDolocilaNAC_OBR_TT.AsInteger=0) AND TaksaOK AND (I<=MaxVrstic) then begin

        Stavek := sqlPonTT_osn.SQL.Text;
        Stavek := Replace(Stavek, ':KRITERIJ_replace', Kriterij_TT_prm, False);
        // Za MSSQL ne smemo Def_S_id podajat kot parameter, ker imaq težave, èe se nahaja v group by v kombinaciji z COALESCE - ZL - 28.11.2022
        if MSSQL then Stavek := Replace(Stavek, ':Def_S_id', IntToStr(SifraDajatve1_prm), False);
        sqlPonudbaTT.SQL.Text := Stavek;

        sqlPonudbaTT.Close;
        sqlPonudbaTT.paramByName('RezId').AsInteger:=dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
        if RezDol_id=0 then
          sqlPonudbaTT.paramByName('DolId').AsInteger:=0
        else
          sqlPonudbaTT.paramByName('DolId').AsInteger:=tblDolocilaDOLOCILO_ID.AsInteger;
        sqlPonudbaTT.paramByName('Verzija').AsString:=CurrVerzija;
//        sqlPonudbaTT.paramByName('Kriterij_TT').AsInteger := Kriterij_TT_prm;
        // Za Oracle pustimo parameter
        if not MSSQL then sqlPonudbaTT.paramByName('Def_S_id').AsInteger := SifraDajatve1_prm;
        sqlPonudbaTT.paramByName('DATUM_ZAC').AsDateTime := tblDolocilaDATUM_ZAC.AsDateTime;
        sqlPonudbaTT.Open;

        while (not sqlPonudbaTT.Eof) AND (I<=MaxVrstic) do begin

          if JS>1 then
            PodajTujeNaziveStoritve(Firma_id,JS,4,sqlPonudbaTTSTORITEV_ID.AsInteger, Naz_rac,Naz_rez);

          if Naz_rez<>'' then
            StorRez[I].naziv := Naz_rez
          else if Naz_rac<>'' then
            StorRez[I].naziv := Naz_rac
          else
            StorRez[I].naziv := NazivStoritve(4,sqlPonudbaTTSTORITEV_ID.AsInteger);

          if (Recepcija_prm='CATEZ') AND (tblDolocilaOBRAT_ID.AsInteger=2211) then
            VR_TT := VrednostStoritve(999999,1111,4,sqlPonudbaTTSTORITEV_ID.AsInteger,Valuta_id,sqlPonudbaTTDATUM_ZAC.AsDateTime, sqlPonudbaTTDATUM_KON.AsDateTime)
          else
            VR_TT := VrednostStoritve(999999,sqlPonudbaTTOBRAT_ID.AsInteger,4,sqlPonudbaTTSTORITEV_ID.AsInteger,Valuta_id,sqlPonudbaTTDATUM_ZAC.AsDateTime, sqlPonudbaTTDATUM_KON.AsDateTime);
          VR_TT := VR_TT * sqlPonudbaTTStOseb.AsInteger;

          StorRez[I].stdni := FloatToStr(Trunc(sqlPonudbaTTDATUM_KON.AsDateTime - sqlPonudbaTTDATUM_ZAC.AsDateTime));
          StorRez[I].kolic := FloatToStr(sqlPonudbaTTStOseb.AsInteger);

          StorRez[I].znes := FormatFloat('##,###,##0.00', VR_TT);
          StorRez[I].cena := FormatFloat('##,###,##0.00', VR_TT / sqlPonudbaTTStOseb.AsInteger / Trunc(sqlPonudbaTTDATUM_KON.AsDateTime - sqlPonudbaTTDATUM_ZAC.AsDateTime));

          Vrednost_TT := Vrednost_TT + VR_TT;

          Inc(I);

          sqlPonudbaTT.Next;
        end;

        if ZahtevaDajatve2_prm AND (SifraDajatve2_prm<>0) AND (Recepcija_prm='LARIX') AND (I<=MaxVrstic) then begin

          sqlPonudbaTT.First;

          if JS>1 then
            PodajTujeNaziveStoritve(Firma_id,JS,4,SifraDajatve2_prm, Naz_rac,Naz_rez);

          while (not sqlPonudbaTT.Eof) AND (I<=MaxVrstic) do begin

            if Naz_rez<>'' then
              StorRez[I].naziv := Naz_rez
            else if Naz_rac<>'' then
              StorRez[I].naziv := Naz_rac
            else
              StorRez[I].naziv := NazivStoritve(4,SifraDajatve2_prm);

            VR_TT := VrednostStoritve(999999,sqlPonudbaTTOBRAT_ID.AsInteger,4,SifraDajatve2_prm,Valuta_id,sqlPonudbaTTDATUM_ZAC.AsDateTime, sqlPonudbaTTDATUM_KON.AsDateTime);
            VR_TT := VR_TT * sqlPonudbaTTStOseb.AsInteger;

            StorRez[I].stdni := FloatToStr(Trunc(sqlPonudbaTTDATUM_KON.AsDateTime - sqlPonudbaTTDATUM_ZAC.AsDateTime));
            StorRez[I].kolic := FloatToStr(sqlPonudbaTTStOseb.AsInteger);

            StorRez[I].znes := FormatFloat('##,###,##0.00', VR_TT);
            StorRez[I].cena := FormatFloat('##,###,##0.00', VR_TT / sqlPonudbaTTStOseb.AsInteger / Trunc(sqlPonudbaTTDATUM_KON.AsDateTime - sqlPonudbaTTDATUM_ZAC.AsDateTime));

            Vrednost_TT := Vrednost_TT + VR_TT;

            Inc(I);

            sqlPonudbaTT.Next;
          end;

        end;

        sqlPonudbaTT.Close;
      end;


      if Biv_ok AND (not Prij_OK) AND (SifPrijavnina_prm<>0) AND (PrijavninaNaRez_prm=1) AND
         (tblDolocilaNAC_OBR_PRIJAVNINA.AsInteger=0) AND PrijavninaOK AND (I<=MaxVrstic) then begin
        if JS>1 then
          PodajTujeNaziveStoritve(Firma_id,JS,5,SifPrijavnina_prm, Naz_rac,Naz_rez);

        if Naz_rez<>'' then
          StorRez[I].naziv := Naz_rez
        else if Naz_rac<>'' then
          StorRez[I].naziv := Naz_rac
        else
          StorRez[I].naziv := NazivStoritve(5,SifPrijavnina_prm);

        C_TT := PodajCenoPrijavnine;// CenaStoritveNaDan(999999,tblDolocilaOBRAT_ID.AsInteger,5,SifPrijavnina_prm,Valuta_id,tblDolocilaDATUM_ZAC.AsDateTime, C_ai);

        StorRez[I].cena := FormatFloat('##,###,##0.00', C_TT);

        StorRez[I].stdni := FloatToStr(1);
        StorRez[I].kolic := FloatToStr(StOsebPrijavnina{StOseb});
        StorRez[I].znes := FormatFloat('##,###,##0.00', C_TT * StOsebPrijavnina{StOseb});
        Vrednost_TT := Vrednost_TT + (C_TT * StOsebPrijavnina{StOseb});
      end;



// ------ HTML ponudba --------------------------
      Biv_ok := false;
      TT_ok := false;
      Prij_OK := false;
      Vrednost_TT := 0;
      Vrednost_dodatno := 0;

      PodajTujeNaziveInOpis(Firma_id,2 {JS},75, 1, Naz_rez, Opis);
      if Opis <> '' then
        OpisHTML_vrstice := Opis
      else
        OpisHTML_vrstice := '<tr><td>$STORITEV</td><td>$DATUM</td><td>$DNI</td><td>$KOLICINA</td><td>$POPUST</td><td>$CENA</td><td>$VREDNOST</td></tr>';

      PodajTujeNaziveInOpis(Firma_id,2 {JS},75, 2, Naz_rez, Opis);
      if Opis <> '' then
        OpisHTML_vrstice_2 := Opis
      else
        OpisHTML_vrstice_2 := OpisHTML_vrstice;


      Naz_rez := '';

      OpisHTML_ponudbe := '';
      OpisHTML_ponudbe_2 := '';
      OpisWord_ponudbe := nil;
      seznamPolj := ParseHTMLTable(OpisHTML_vrstice);

      // Èišèenje komentarjev, popustov in skupne vrstice
      templ := htmlStoritve_templateFrom;
      if htmlStoritve_templateFrom <> '' then
      begin
        StrFunc.ReplaceWide(templ,'<!--ROS_HIS_REZERVACIJE_STORITVE_START-->', '', false);
        StrFunc.ReplaceWide(templ,'<!--ROS_HIS_REZERVACIJE_STORITVE_END-->', '', false);

        // Variabla za oèišèeno predlogo
        templ_empty := templ;

        // Pripravimo listo za storitve
        if Assigned(TStoritveList)
          then TStoritveList.Clear
          else TStoritveList:= TObjectList<TStoritve>.Create(True);
      end;

      if OpisHTML_vrstice<>'' then  // To preverjanje je brezveze, ker nikoli ne more biti prazno
      begin

        Biv_ok := false;
        TT_ok := false;
        Prij_OK := false;
        InitSave;
        Opis_vrstice := '';
        Opis_vrstice_2 := '';

        sqlPonubdaRez_html.Close;

        sqlPonubdaRez_html.paramByName('RezId').AsInteger:=dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
        if RezDol_id=0 then
          sqlPonubdaRez_html.paramByName('DolId').AsInteger:=0
        else
          sqlPonubdaRez_html.paramByName('DolId').AsInteger:=tblDolocilaDOLOCILO_ID.AsInteger;

        sqlPonubdaRez_html.paramByName('Verzija').AsString:=CurrVerzija;
        sqlPonubdaRez_html.Open;
//        sqlPonubdaRez.First;

        while (not sqlPonubdaRez_html.Eof) do begin

          if sqlPonubdaRez_htmlVRSTA_STORITVE.AsInteger = 3 then
            Cenik_id := sqlPonubdaRez_htmlPOGODBA_ID.AsInteger;

          if not Biv_ok then
            Biv_ok := sqlPonubdaRez_htmlVRSTA_STORITVE.AsInteger = 3;
          if not TT_ok then
            TT_ok := sqlPonubdaRez_htmlVRSTA_STORITVE.AsInteger = 4;
          if not Prij_OK then
            Prij_OK := (sqlPonubdaRez_htmlVRSTA_STORITVE.AsInteger = 5) AND
                       (sqlPonubdaRez_htmlSTORITEV_ID.AsInteger = SifPrijavnina_prm);

          if htmlStoritve_templateFrom <> '' then
          begin
            fnd := False;

            if (htmlStoritve_groupby_templateFrom <> '')
              then fndObratID := sqlPonubdaRez_htmlOBRAT_ID.AsInteger
              else fndObratID := 0;

            for j := 0 to TStoritveList.Count -1 do
            begin
              if (TStoritveList[j].ObratID = fndObratID) and
                 (TStoritveList[j].VrstaStoritve = sqlPonubdaRez_htmlVRSTA_STORITVE.AsInteger) and
                 (TStoritveList[j].StoritevID = sqlPonubdaRez_htmlSTORITEV_ID.AsInteger) and
                 (TStoritveList[j].Kolicina = sqlPonubdaRez_htmlOSEB.AsInteger) and
                 (ABS(TStoritveList[j].Cena - sqlPonubdaRez_htmlCENA.AsFloat) < 0.01) and
                 (ABS(TStoritveList[j].Popust - sqlPonubdaRez_htmlPOPUST.AsFloat) < 0.01)
                 then
              begin

                TStoritveList[j].DatumDo := sqlPonubdaRez_htmlDATUM_DO.AsDateTime;
                TStoritveList[j].StDni := TStoritveList[j].StDni + sqlPonubdaRez_htmlDNI.AsInteger;
                TStoritveList[j].Vrednost := TStoritveList[j].Vrednost + sqlPonubdaRez_htmlVRED.AsFloat;

                fnd := True;
                Break;
              end;
            end;
            if not fnd then
            begin
              PodajTarifoInProcentStoritve(sqlPonubdaRez_htmlVRSTA_STORITVE.AsInteger, sqlPonubdaRez_htmlSTORITEV_ID.AsInteger, Tarifa, Procent);

              if JS > 1 then
                PodajTujeNaziveStoritve_Obrat(Firma_id,JS,
                                              sqlPonubdaRez_htmlVRSTA_STORITVE.AsInteger,
                                              sqlPonubdaRez_htmlSTORITEV_ID.AsInteger,
                                              sqlPonubdaRez_htmlOBRAT_ID.AsInteger,
                                              Naz_rac,Naz_rez);
//                PodajTujeNaziveStoritve(Firma_id,JS,sqlPonubdaRez_htmlVRSTA_STORITVE.AsInteger,
//                                                    sqlPonubdaRez_htmlSTORITEV_ID.AsInteger, Naz_rac,Naz_rez);

              if Naz_rez<>'' then
                NazivStor := Naz_rez
              else if Naz_rac<>'' then
                NazivStor := Naz_rac
              else
                NazivStor := NazivStoritve(sqlPonubdaRez_htmlVRSTA_STORITVE.AsInteger, sqlPonubdaRez_htmlSTORITEV_ID.AsInteger);

              if PredponaNazivCenikovRacun_prm  AND (JS>1) AND (sqlPonubdaRez_htmlPOGODBA_ID.AsInteger<SKU_CENIK) then
              begin
                PodajTujeNaziveStoritve_Obrat(Firma_id,JS,92,
                                              sqlPonubdaRez_htmlPOGODBA_ID.AsInteger,
                                              tblDolocilaOBRAT_ID.AsInteger,
                                              Naz_rac,Naz_rez);

                if Naz_rez<>'' then
                  NazivStor := Naz_rez + ' '+ NazivStor
                else if Naz_rac<>'' then
                  NazivStor := Naz_rac + ' '+ NazivStor;
              end;

              Tds := TStoritve.Create;
              Tds.VrstaStoritve := sqlPonubdaRez_htmlVRSTA_STORITVE.AsInteger;
              Tds.StoritevID := sqlPonubdaRez_htmlSTORITEV_ID.AsInteger;
              Tds.Naziv := NazivStor;
              Tds.DatumOd := sqlPonubdaRez_htmlDATUM_OD.AsDateTime;
              Tds.DatumDo := sqlPonubdaRez_htmlDATUM_DO.AsDateTime;
              Tds.Kolicina := sqlPonubdaRez_htmlOSEB.AsInteger;
              Tds.StDni := sqlPonubdaRez_htmlDNI.AsInteger;
              Tds.Cena := sqlPonubdaRez_htmlCENA.AsFloat;
              Tds.Vrednost := sqlPonubdaRez_htmlVRED.AsFloat;
              Tds.Popust := sqlPonubdaRez_htmlPOPUST.AsFloat;
              Tds.ObratID := fndObratID;
              Tds.TarifaID := Tarifa;
              Tds.TarifaProc := Procent;
              TStoritveList.Add(Tds);

            end;
          end else
          begin

            if JeSprememba then
            begin
              if Opis_vrstice<>'' then
              begin
                VpisiOpisHTML_ponudbe;
                VpisiOpisWord_ponudbe();
              end;

              Opis_vrstice := OpisHTML_vrstice;

              if Opis_vrstice_2<>'' then
              begin
                VpisiOpisHTML_ponudbe_2;
  //              VpisiOpisWord_ponudbe();
              end;

              Opis_vrstice_2 := OpisHTML_vrstice_2;

              UpdateSave;

            end
            else begin

              SaveDatumDO := sqlPonubdaRez_htmlDATUM_DO.AsDateTime;
              Save_DNI := Save_DNI + sqlPonubdaRez_htmlDNI.AsInteger;
              Save_VRED := Save_VRED + sqlPonubdaRez_htmlVRED.AsFloat;

            end;
          end;

          sqlPonubdaRez_html.Next;
        end;

        if htmlStoritve_templateFrom = '' then
        begin
          if Opis_vrstice<>'' then
          begin
            VpisiOpisHTML_ponudbe;
            VpisiOpisWord_ponudbe();
          end;

          if Opis_vrstice_2<>'' then
          begin
            VpisiOpisHTML_ponudbe_2;
  //          VpisiOpisWord_ponudbe();
          end;
        end;


        sqlPonubdaRez_html.Close;

//  TT ----------------------------------------------------------------------------------------------
        if Biv_ok AND (not TT_ok) AND TT_NaRez_prm AND (tblDolocilaNAC_OBR_TT.AsInteger=0) AND TaksaOK then begin

          Stavek := sqlPonTT_osn.SQL.Text;
          Stavek := Replace(Stavek, ':KRITERIJ_replace', Kriterij_TT_prm, False);
          // Za MSSQL ne smemo Def_S_id podajat kot parameter, ker imaq težave, èe se nahaja v group by v kombinaciji z COALESCE  - ZL - 28.11.2022
          if MSSQL then Stavek := Replace(Stavek, ':Def_S_id', IntToStr(SifraDajatve1_prm), False);

          sqlPonudbaTT.SQL.Text := Stavek;

          sqlPonudbaTT.Close;
          sqlPonudbaTT.paramByName('RezId').AsInteger:=dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
          if RezDol_id=0 then
            sqlPonudbaTT.paramByName('DolId').AsInteger:=0
          else
            sqlPonudbaTT.paramByName('DolId').AsInteger:=tblDolocilaDOLOCILO_ID.AsInteger;

          sqlPonudbaTT.paramByName('Verzija').AsString:=CurrVerzija;
  //        sqlPonudbaTT.paramByName('Kriterij_TT').AsInteger := Kriterij_TT_prm;
          // Za Oracle pustimo parameter
          if not MSSQL then sqlPonudbaTT.paramByName('Def_S_id').AsInteger := SifraDajatve1_prm;
          sqlPonudbaTT.paramByName('DATUM_ZAC').AsDateTime := tblDolocilaDATUM_ZAC.AsDateTime;
          sqlPonudbaTT.Open;

          while (not sqlPonudbaTT.Eof) do
          begin

            if JS>1 then
              PodajTujeNaziveStoritve(Firma_id,JS,4,sqlPonudbaTTSTORITEV_ID.AsInteger, Naz_rac,Naz_rez);

            if Naz_rez<>'' then
              NazivStor := Naz_rez
            else if Naz_rac<>'' then
              NazivStor := Naz_rac
            else
              NazivStor := NazivStoritve(4,sqlPonudbaTTSTORITEV_ID.AsInteger);

             // storitve skozi html predlogo v predlogi in ne v tabeli
            if htmlStoritve_templateFrom <> '' then
            begin

              if (htmlStoritve_groupby_templateFrom <> '')
              then fndObratID := sqlPonudbaTTOBRAT_ID.AsInteger
              else fndObratID := 0;

              if (Recepcija_prm='CATEZ') AND (tblDolocilaOBRAT_ID.AsInteger=2211) then
                VR_TT := VrednostStoritve(999999,1111,4,sqlPonudbaTTSTORITEV_ID.AsInteger, Valuta_id, sqlPonudbaTTDATUM_ZAC.AsDateTime, sqlPonudbaTTDATUM_KON.AsDateTime)
              else
                VR_TT := VrednostStoritve(999999, sqlPonudbaTTOBRAT_ID.AsInteger, 4, sqlPonudbaTTSTORITEV_ID.AsInteger, Valuta_id, sqlPonudbaTTDATUM_ZAC.AsDateTime, sqlPonudbaTTDATUM_KON.AsDateTime);

              VR_TT := VR_TT * sqlPonudbaTTStOseb.AsInteger;

              fnd := False;
              for j := 0 to TStoritveList.Count -1 do
              begin
                if (TStoritveList[j].ObratID = fndObratID) and
                   (TStoritveList[j].VrstaStoritve = 4) and
                   (TStoritveList[j].DatumOd = sqlPonudbaTTDATUM_ZAC.AsDateTime) and
                   (TStoritveList[j].DatumDo = sqlPonudbaTTDATUM_KON.AsDateTime) and
                   (TStoritveList[j].StoritevID = sqlPonudbaTTSTORITEV_ID.AsInteger) then
                begin
                  TStoritveList[j].Kolicina := TStoritveList[j].Kolicina + sqlPonudbaTTStOseb.AsInteger;
                  TStoritveList[j].Vrednost := TStoritveList[j].Vrednost + VR_TT;
                  fnd := True;
                  Break;
                end;
              end;
              if not fnd then
              begin
                Tds := TStoritve.Create;
                Tds.VrstaStoritve := 4;
                Tds.StoritevID := sqlPonudbaTTSTORITEV_ID.AsInteger;
                Tds.Naziv := NazivStor;
                Tds.DatumOd := sqlPonudbaTTDATUM_ZAC.AsDateTime;
                Tds.DatumDo := sqlPonudbaTTDATUM_KON.AsDateTime;
                Tds.Kolicina := sqlPonudbaTTStOseb.AsInteger;
                Tds.StDni := Trunc(sqlPonudbaTTDATUM_KON.AsDateTime - sqlPonudbaTTDATUM_ZAC.AsDateTime);
                Tds.Cena := VR_TT / sqlPonudbaTTStOseb.AsInteger / Trunc(sqlPonudbaTTDATUM_KON.AsDateTime - sqlPonudbaTTDATUM_ZAC.AsDateTime);
                Tds.Vrednost := VR_TT;
                Tds.Popust := 0;
                Tds.ObratID := fndObratID;
                if PodajTarifoInProcentStoritve(4, sqlPonudbaTTSTORITEV_ID.AsInteger, Tarifa, Procent) then
                begin
                  Tds.TarifaID := Tarifa;
                  Tds.TarifaProc := Procent;
                end
                else begin
                  Tds.TarifaID := 0;
                  Tds.TarifaProc := VR_TT;
                end;
                Tds.TarifaID := Tarifa;
                Tds.TarifaProc := Procent;
                TStoritveList.Add(Tds);

              end;

            end else
            begin

//<tr><td>$STORITEV</td><td>$DATUM</td><td>$DNI</td><td>$KOLICINA</td><td>$POPUST</td><td>$CENA</td><td>$VREDNOST</td></tr>

              Opis_vrstice := OpisHTML_vrstice;
              Opis_vrstice_2 := OpisHTML_vrstice_2;

              StrFunc.Replace(Opis_vrstice,'$STORITEV', NazivStor,false);

              polje := FormatDateTime('dd.mm.yyyy',sqlPonudbaTTDATUM_ZAC.AsDateTime) + ' - ' + FormatDateTime('dd.mm.yyyy',sqlPonudbaTTDATUM_KON.AsDateTime);
              StrFunc.Replace(Opis_vrstice,'$DATUM',    polje,false);


              if (Recepcija_prm='CATEZ') AND (tblDolocilaOBRAT_ID.AsInteger=2211) then
                VR_TT := VrednostStoritve(999999,1111,4,sqlPonudbaTTSTORITEV_ID.AsInteger,Valuta_id,sqlPonudbaTTDATUM_ZAC.AsDateTime, sqlPonudbaTTDATUM_KON.AsDateTime)
              else
                VR_TT := VrednostStoritve(999999,sqlPonudbaTTOBRAT_ID.AsInteger,4,sqlPonudbaTTSTORITEV_ID.AsInteger,Valuta_id,sqlPonudbaTTDATUM_ZAC.AsDateTime, sqlPonudbaTTDATUM_KON.AsDateTime);
              VR_TT := VR_TT * sqlPonudbaTTStOseb.AsInteger;

              StrFunc.Replace(Opis_vrstice,'$DNI',      FloatToStr(Trunc(sqlPonudbaTTDATUM_KON.AsDateTime - sqlPonudbaTTDATUM_ZAC.AsDateTime)),false);
              StrFunc.Replace(Opis_vrstice,'$KOLICINA', FloatToStr(sqlPonudbaTTStOseb.AsInteger),false);

              StrFunc.Replace(Opis_vrstice,'$POPUST',   '',false);

              StrFunc.Replace(Opis_vrstice,'$CENA',     FormatFloat('##,###,##0.00', VR_TT / sqlPonudbaTTStOseb.AsInteger / Trunc(sqlPonudbaTTDATUM_KON.AsDateTime - sqlPonudbaTTDATUM_ZAC.AsDateTime)),false);
              StrFunc.Replace(Opis_vrstice,'$VREDNOST', FormatFloat('##,###,##0.00', VR_TT),false);

              OpisHTML_ponudbe := OpisHTML_ponudbe + Opis_vrstice;

  //--------------------------------
              StrFunc.Replace(Opis_vrstice_2,'$STORITEV', NazivStor,false);

              polje := FormatDateTime('dd.mm.yyyy',sqlPonudbaTTDATUM_ZAC.AsDateTime) + ' - ' + FormatDateTime('dd.mm.yyyy',sqlPonudbaTTDATUM_KON.AsDateTime);
              StrFunc.Replace(Opis_vrstice_2,'$DATUM',    polje,false);


              if (Recepcija_prm='CATEZ') AND (tblDolocilaOBRAT_ID.AsInteger=2211) then
                VR_TT := VrednostStoritve(999999,1111,4,sqlPonudbaTTSTORITEV_ID.AsInteger,Valuta_id,sqlPonudbaTTDATUM_ZAC.AsDateTime, sqlPonudbaTTDATUM_KON.AsDateTime)
              else
                VR_TT := VrednostStoritve(999999,sqlPonudbaTTOBRAT_ID.AsInteger,4,sqlPonudbaTTSTORITEV_ID.AsInteger,Valuta_id,sqlPonudbaTTDATUM_ZAC.AsDateTime, sqlPonudbaTTDATUM_KON.AsDateTime);
              VR_TT := VR_TT * sqlPonudbaTTStOseb.AsInteger;

              StrFunc.Replace(Opis_vrstice_2,'$DNI',      FloatToStr(Trunc(sqlPonudbaTTDATUM_KON.AsDateTime - sqlPonudbaTTDATUM_ZAC.AsDateTime)),false);
              StrFunc.Replace(Opis_vrstice_2,'$KOLICINA', FloatToStr(sqlPonudbaTTStOseb.AsInteger),false);

              StrFunc.Replace(Opis_vrstice_2,'$POPUST',   '',false);

              StrFunc.Replace(Opis_vrstice_2,'$CENA',     FormatFloat('##,###,##0.00', VR_TT / sqlPonudbaTTStOseb.AsInteger / Trunc(sqlPonudbaTTDATUM_KON.AsDateTime - sqlPonudbaTTDATUM_ZAC.AsDateTime)),false);
              StrFunc.Replace(Opis_vrstice_2,'$VREDNOST', FormatFloat('##,###,##0.00', VR_TT),false);

              if PodajTarifoInProcentStoritve(4,sqlPonudbaTTSTORITEV_ID.AsInteger,
                                              Tarifa, Procent) then begin
                StrFunc.Replace(Opis_vrstice_2,'$TARIFA',     FormatFloat('##,###,##0.00', Procent),false);
                StrFunc.Replace(Opis_vrstice_2,'$DDV', FormatFloat('##,###,##0.00', VR_TT - (VR_TT * 100 / (100 + Procent))),false);
              end
              else begin
                StrFunc.Replace(Opis_vrstice_2,'$TARIFA',     FormatFloat('##,###,##0.00', 0),false);
                StrFunc.Replace(Opis_vrstice_2,'$DDV', FormatFloat('##,###,##0.00', VR_TT),false);
              end;
              StrFunc.Replace(Opis_vrstice_2,'$VREDBREZDDV', FormatFloat('##,###,##0.00', (VR_TT * 100 / (100 + Procent))),false);

              OpisHTML_ponudbe_2 := OpisHTML_ponudbe_2 + Opis_vrstice_2;
            end;


            Vrednost_TT := Vrednost_TT + VR_TT;


            sqlPonudbaTT.Next;
          end;

        end;

//  prijavnina -----------------------------------------------------------------------------------------
        if Biv_ok AND (not Prij_OK) AND (SifPrijavnina_prm<>0) AND (PrijavninaNaRez_prm=1) AND
           (tblDolocilaNAC_OBR_PRIJAVNINA.AsInteger=0) AND PrijavninaOK then begin


          if JS>1 then
            PodajTujeNaziveStoritve(Firma_id,JS,5,SifPrijavnina_prm, Naz_rac,Naz_rez);

          if Naz_rez<>'' then
            NazivStor := Naz_rez
          else if Naz_rac<>'' then
            NazivStor := Naz_rac
          else
            NazivStor := NazivStoritve(5,SifPrijavnina_prm);

          if htmlStoritve_templateFrom <> '' then
          begin

            if (htmlStoritve_groupby_templateFrom <> '')
              then fndObratID := tblDolocilaOBRAT_ID.AsInteger
              else fndObratID := 0;

            C_TT := PodajCenoPrijavnine;

            fnd := False;
            for j := 0 to TStoritveList.Count -1 do
            begin
              if (TStoritveList[j].ObratID = fndObratID) and
                 (TStoritveList[j].VrstaStoritve = 5) and
                 (TStoritveList[j].DatumOd = tblDolocilaDATUM_ZAC.AsDateTime) and
                 (TStoritveList[j].DatumDo = tblDolocilaDATUM_ZAC.AsDateTime) and
                 (TStoritveList[j].StoritevID = SifPrijavnina_prm) then
              begin
                TStoritveList[j].Kolicina := TStoritveList[j].Kolicina + StOsebPrijavnina;
                TStoritveList[j].Vrednost := TStoritveList[j].Vrednost + C_TT * StOsebPrijavnina;
                fnd := True;
                Break;
              end;
            end;
            if not fnd then
            begin
              Tds := TStoritve.Create;
              Tds.VrstaStoritve := 5;
              Tds.StoritevID := SifPrijavnina_prm;
              Tds.Naziv := NazivStor;
              Tds.DatumOd := tblDolocilaDATUM_ZAC.AsDateTime;
              Tds.DatumDo := tblDolocilaDATUM_ZAC.AsDateTime;
              Tds.Kolicina := StOsebPrijavnina;
              Tds.StDni := 1;
              Tds.Cena := C_TT;
              Tds.Vrednost := C_TT * StOsebPrijavnina;
              Tds.Popust := 0;
              Tds.ObratID := fndObratID;
              if PodajTarifoInProcentStoritve(5, SifPrijavnina_prm, Tarifa, Procent) then
              begin
                Tds.TarifaID := Tarifa;
                Tds.TarifaProc := Procent;
              end
              else begin
                Tds.TarifaID := 0;
                Tds.TarifaProc := C_TT;
              end;
              Tds.TarifaID := Tarifa;
              Tds.TarifaProc := Procent;
              TStoritveList.Add(Tds);

            end;

          end else
          begin

//<tr><td>$STORITEV</td><td>$DATUM</td><td>$DNI</td><td>$KOLICINA</td><td>$POPUST</td><td>$CENA</td><td>$VREDNOST</td></tr>

            Opis_vrstice := OpisHTML_vrstice;
            Opis_vrstice_2 := OpisHTML_vrstice_2;

            StrFunc.Replace(Opis_vrstice,'$STORITEV', NazivStor,false);

            polje := FormatDateTime('dd.mm.yyyy',tblDolocilaDATUM_ZAC.AsDateTime);
            StrFunc.Replace(Opis_vrstice,'$DATUM',    polje,false);

            StrFunc.Replace(Opis_vrstice,'$DNI',      FloatToStr(1),false);
            StrFunc.Replace(Opis_vrstice,'$KOLICINA', FloatToStr(StOsebPrijavnina{StOseb}),false);

            StrFunc.Replace(Opis_vrstice,'$POPUST',   '',false);

            C_TT := PodajCenoPrijavnine; //CenaStoritveNaDan(999999,tblDolocilaOBRAT_ID.AsInteger,5,SifPrijavnina_prm,Valuta_id,tblDolocilaDATUM_ZAC.AsDateTime, C_ai);

            StrFunc.Replace(Opis_vrstice,'$CENA',     FormatFloat('##,###,##0.00', C_TT),false);
            StrFunc.Replace(Opis_vrstice,'$VREDNOST', FormatFloat('##,###,##0.00', C_TT * StOsebPrijavnina{StOseb}),false);

            OpisHTML_ponudbe := OpisHTML_ponudbe + Opis_vrstice;

  //---------------
            StrFunc.Replace(Opis_vrstice_2,'$STORITEV', NazivStor,false);

            polje := FormatDateTime('dd.mm.yyyy',tblDolocilaDATUM_ZAC.AsDateTime);
            StrFunc.Replace(Opis_vrstice_2,'$DATUM',    polje,false);

            StrFunc.Replace(Opis_vrstice_2,'$DNI',      FloatToStr(1),false);
            StrFunc.Replace(Opis_vrstice_2,'$KOLICINA', FloatToStr(StOsebPrijavnina{StOseb}),false);

            StrFunc.Replace(Opis_vrstice_2,'$POPUST',   '',false);

            C_TT := PodajCenoPrijavnine; //CenaStoritveNaDan(999999,tblDolocilaOBRAT_ID.AsInteger,5,SifPrijavnina_prm,Valuta_id,tblDolocilaDATUM_ZAC.AsDateTime, C_ai);

            StrFunc.Replace(Opis_vrstice_2,'$CENA',     FormatFloat('##,###,##0.00', C_TT),false);
            StrFunc.Replace(Opis_vrstice_2,'$VREDNOST', FormatFloat('##,###,##0.00', C_TT * StOsebPrijavnina{StOseb}),false);

            if PodajTarifoInProcentStoritve(5,SifPrijavnina_prm,
                                            Tarifa, Procent) then begin
              StrFunc.Replace(Opis_vrstice_2,'$TARIFA',     FormatFloat('##,###,##0.00', Procent),false);
              StrFunc.Replace(Opis_vrstice_2,'$DDV', FormatFloat('##,###,##0.00', (C_TT * StOsebPrijavnina{StOseb}) - ((C_TT * StOsebPrijavnina{StOseb}) * 100 / (100 + Procent))),false);
            end
            else begin
              StrFunc.Replace(Opis_vrstice_2,'$TARIFA',     FormatFloat('##,###,##0.00', 0),false);
              StrFunc.Replace(Opis_vrstice_2,'$DDV', FormatFloat('##,###,##0.00', C_TT * StOsebPrijavnina{StOseb}),false);
            end;

            StrFunc.Replace(Opis_vrstice_2,'$VREDBREZDDV', FormatFloat('##,###,##0.00', ((C_TT * StOsebPrijavnina{StOseb}) * 100 / (100 + Procent))),false);

            OpisHTML_ponudbe_2 := OpisHTML_ponudbe_2 + Opis_vrstice_2;
          end;

          Vrednost_TT := Vrednost_TT + (C_TT * StOsebPrijavnina{StOseb});
        end;

//  dodatna ponudba - prosti vpis -----------------------------------------------------------------------
        sqlPonubdaDodatno.Close;
        sqlPonubdaDodatno.paramByName('RezId').AsInteger:=dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
        if RezDol_id=0 then
          sqlPonubdaDodatno.paramByName('DolId').AsInteger:=0
        else
          sqlPonubdaDodatno.paramByName('DolId').AsInteger:=tblDolocilaDOLOCILO_ID.AsInteger;
        sqlPonubdaDodatno.paramByName('Verzija').AsString:=CurrVerzija;
        sqlPonubdaDodatno.Open;

        while (not sqlPonubdaDodatno.Eof) do begin

          if htmlStoritve_templateFrom <> '' then
          begin

            if (htmlStoritve_groupby_templateFrom <> '')
              then fndObratID := tblDolocilaOBRAT_ID.AsInteger
              else fndObratID := 0;

            Tds := TStoritve.Create;
            Tds.VrstaStoritve := 10000;
            Tds.StoritevID := 0;
            Tds.Naziv := sqlPonubdaDodatnoNAZIV.AsString;
            Tds.DatumOd := tblDolocilaDATUM_ZAC.AsDateTime;
            Tds.DatumDo := tblDolocilaDATUM_ZAC.AsDateTime;
            Tds.Kolicina := sqlPonubdaDodatnoKOLICINA.AsInteger;
            Tds.StDni := 1;
            Tds.Cena := sqlPonubdaDodatnoCENA.AsFloat;
            Tds.Vrednost := sqlPonubdaDodatnoKOLICINA.AsFloat * sqlPonubdaDodatnoCENA.AsFloat;
            Tds.Popust := 0;
            Tds.ObratID := fndObratID;
            Tds.TarifaID := 0;
            Tds.TarifaProc := 0;
            TStoritveList.Add(Tds);

          end else
          begin
            Opis_vrstice := OpisHTML_vrstice;

  //<tr><td>$STORITEV</td><td>$DATUM</td><td>$DNI</td><td>$KOLICINA</td><td>$POPUST</td><td>$CENA</td><td>$VREDNOST</td></tr>

            StrFunc.Replace(Opis_vrstice,'$STORITEV', sqlPonubdaDodatnoNAZIV.AsString ,false);

            polje := FormatDateTime('dd.mm.yyyy',tblDolocilaDATUM_ZAC.AsDateTime);
            StrFunc.Replace(Opis_vrstice,'$DATUM',    polje,false);


            StrFunc.Replace(Opis_vrstice,'$DNI',      FloatToStr(1),false);
            StrFunc.Replace(Opis_vrstice,'$KOLICINA', FloatToStr(sqlPonubdaDodatnoKOLICINA.AsInteger),false);

            StrFunc.Replace(Opis_vrstice,'$POPUST',   '',false);

            StrFunc.Replace(Opis_vrstice,'$CENA',     FormatFloat('##,###,##0.00', sqlPonubdaDodatnoCENA.AsFloat),false);
            StrFunc.Replace(Opis_vrstice,'$VREDNOST', FormatFloat('##,###,##0.00', sqlPonubdaDodatnoKOLICINA.AsFloat * sqlPonubdaDodatnoCENA.AsFloat),false);

            OpisHTML_ponudbe := OpisHTML_ponudbe + Opis_vrstice;
          end;

          Vrednost_dodatno := Vrednost_dodatno + sqlPonubdaDodatnoKOLICINA.AsFloat * sqlPonubdaDodatnoCENA.AsFloat;


          sqlPonubdaDodatno.Next;
        end;


//  modul opombe --------------------------------------------------------------------------------------
//      sqlPonubdaOpombe
        if g_ModulOpombe then begin
          sqlPonubdaOpombe.Close;
		      sqlPonubdaOpombe.paramByName('RezId').AsInteger:=dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
          if RezDol_id=0 then
            sqlPonubdaOpombe.paramByName('DolId').AsInteger:=0
          else
            sqlPonubdaOpombe.paramByName('DolId').AsInteger:=tblDolocilaDOLOCILO_ID.AsInteger;
          sqlPonubdaOpombe.paramByName('Verzija').AsString:=CurrVerzija;
          sqlPonubdaOpombe.Open;

          while (not sqlPonubdaOpombe.Eof) do begin

            if htmlStoritve_templateFrom <> '' then
            begin

              if (htmlStoritve_groupby_templateFrom <> '')
                then fndObratID := tblDolocilaOBRAT_ID.AsInteger
                else fndObratID := 0;

              Tds := TStoritve.Create;
              Tds.VrstaStoritve := 10000;
              Tds.StoritevID := 0;
              Tds.Naziv := sqlPonubdaOpombeNAZIV.AsString;
              Tds.DatumOd := tblDolocilaDATUM_ZAC.AsDateTime;
              Tds.DatumDo := tblDolocilaDATUM_ZAC.AsDateTime;
              Tds.Kolicina := sqlPonubdaOpombeKOLICINA.AsInteger;
              Tds.StDni := 1;
              Tds.Cena := sqlPonubdaOpombeCENA.AsFloat;
              Tds.Vrednost := sqlPonubdaOpombeKOLICINA.AsFloat * sqlPonubdaOpombeCENA.AsFloat;
              Tds.Popust := 0;
              Tds.ObratID := fndObratID;
              Tds.TarifaID := 0;
              Tds.TarifaProc := 0;
              TStoritveList.Add(Tds);

            end else
            begin
              Opis_vrstice := OpisHTML_vrstice;

    //<tr><td>$STORITEV</td><td>$DATUM</td><td>$DNI</td><td>$KOLICINA</td><td>$POPUST</td><td>$CENA</td><td>$VREDNOST</td></tr>

              StrFunc.Replace(Opis_vrstice,'$STORITEV', sqlPonubdaOpombeNAZIV.AsString ,false);

              polje := FormatDateTime('dd.mm.yyyy',tblDolocilaDATUM_ZAC.AsDateTime);
              StrFunc.Replace(Opis_vrstice,'$DATUM',    polje,false);


              StrFunc.Replace(Opis_vrstice,'$DNI',      FloatToStr(1),false);
              StrFunc.Replace(Opis_vrstice,'$KOLICINA', FloatToStr(sqlPonubdaOpombeKOLICINA.AsInteger),false);

              StrFunc.Replace(Opis_vrstice,'$POPUST',   '',false);

              StrFunc.Replace(Opis_vrstice,'$CENA',     FormatFloat('##,###,##0.00', sqlPonubdaOpombeCENA.AsFloat),false);
              StrFunc.Replace(Opis_vrstice,'$VREDNOST', FormatFloat('##,###,##0.00', sqlPonubdaOpombeKOLICINA.AsFloat * sqlPonubdaOpombeCENA.AsFloat),false);

              OpisHTML_ponudbe := OpisHTML_ponudbe + Opis_vrstice;
            end;

            Vrednost_dodatno := Vrednost_dodatno + sqlPonubdaOpombeKOLICINA.AsFloat * sqlPonubdaOpombeCENA.AsFloat;


            sqlPonubdaOpombe.Next;
          end;
        end;


      end;
    end;

    procedure ObdelajStoritve;
    var
      dmSQLtmp : TdmSql;
      Stavek : string;
      I,Iod9 ,Iti, StatusPop, Oseb, StDni, Prijavnina : integer;
      Znesek,VrP,VredPop,SumVredPop, C_TT : double;
      TT_ok,Prij_OK, OK : boolean;

      function Najdi_Iod9 : boolean;
      var ii : integer;
      begin
        Result := false;
        Iod9 := 0;

        for ii:=1 to I-1 do begin
          if (StorRez[ii].naziv = StorRez[I].naziv) AND (StorRez[ii].N_ti = StorRez[I].N_ti) then begin
            Iod9 := ii;
            Result := true;
            Break;
          end;
        end;
      end;

    begin
      dmSQLtmp:=TdmSql.Create(nil);

      if RezDol_id=0 then begin
        Stavek := 'select case when (REZERV_STORITVE.VRSTA_STORITVE in (3,4) OR (REZERV_STORITVE.VRSTA_STORITVE>=5 AND REZERV_STORITVE.OBLIKA_STORITVE=1)) '+
                                    ' AND C.CNT>1 then REZERV_DOLOCILA.DOLOCILO_ID else 0 end as DOLOCILO_ID, '+
                         'REZERV_STORITVE.VRSTA_STORITVE, REZERV_STORITVE.STORITEV_ID, STORITEV.NAZIV, STORITEV.CENA_NA_SOBO, '+
                         'REZERV_STORITVE.AG_POPUST_ODS, REZERV_STORITVE.CENA, REZERV_STORITVE.POGODBA_ID, '+
                         'REZERV_STORITVE.CENIK_AI, REZERV_STORITVE.OBLIKA_STORITVE, '+
                         'REZERV_DOLOCILA.DATUM_KON as DO, REZERV_DOLOCILA.DATUM_ZAC as OD, '+
                         'sum(REZERV_STORITVE.KOLICINA) as KOLICINA, '+
                         'sum(REZERV_DOLOCILA.KOLIKO_OSEB) as KOLIKO_OSEB, '+
                         'sum(REZERV_DOLOCILA.KOLIKO_OTROK) as KOLIKO_OTROK_1, '+
                         'sum(REZERV_DOLOCILA.KOLIKO_OTROK_1) as KOLIKO_OTROK_2, '+
                         'sum(REZERV_DOLOCILA.KOLIKO_OTROK_2) as KOLIKO_OTROK_3 '+
                   ' from REZERV_STORITVE, REZERV_DOLOCILA, STORITEV, '+
                        '(select REZERV_STORITVE.VRSTA_STORITVE, '+
                                'REZERV_STORITVE.STORITEV_ID, '+
                                'REZERV_STORITVE.AG_POPUST_ODS, '+
                                'REZERV_STORITVE.CENA, '+
                                'REZERV_STORITVE.POGODBA_ID, '+
                                'REZERV_STORITVE.CENIK_AI, '+
                                'REZERV_STORITVE.OBLIKA_STORITVE, '+
                                'count(1) CNT '+
                          ' FROM REZERV_STORITVE, REZERV_DOLOCILA '+
                         ' WHERE nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S''' +
                               ' and REZERV_STORITVE.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID '+
                               ' and REZERV_STORITVE.DOLOCILO_ID = REZERV_DOLOCILA.DOLOCILO_ID '+
                               ' and REZERV_STORITVE.REZERVACIJA_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
                       'GROUP BY REZERV_STORITVE.VRSTA_STORITVE, '+
                                'REZERV_STORITVE.STORITEV_ID, '+
                                'REZERV_STORITVE.AG_POPUST_ODS, '+
                                'REZERV_STORITVE.CENA, '+
                                'REZERV_STORITVE.POGODBA_ID, '+
                                'REZERV_STORITVE.CENIK_AI, '+
                                'REZERV_STORITVE.OBLIKA_STORITVE) C '+
                  ' where REZERV_STORITVE.VRSTA_STORITVE = C.VRSTA_STORITVE '+
                    ' and REZERV_STORITVE.STORITEV_ID = C.STORITEV_ID '+
                    ' and REZERV_STORITVE.AG_POPUST_ODS = C.AG_POPUST_ODS '+
                    ' and REZERV_STORITVE.CENA = C.CENA '+
                    ' and REZERV_STORITVE.POGODBA_ID = C.POGODBA_ID '+
                    ' and REZERV_STORITVE.CENIK_AI = C.CENIK_AI '+
                    ' and REZERV_STORITVE.OBLIKA_STORITVE = C.OBLIKA_STORITVE '+
                    ' and REZERV_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE '+
                    ' and REZERV_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID '+
                    ' and nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S''' +
                    ' and REZERV_STORITVE.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID '+
                    ' and REZERV_STORITVE.DOLOCILO_ID = REZERV_DOLOCILA.DOLOCILO_ID '+
                    ' and REZERV_STORITVE.REZERVACIJA_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger);

        Stavek := Stavek + ' group by case when (REZERV_STORITVE.VRSTA_STORITVE in (3,4) OR (REZERV_STORITVE.VRSTA_STORITVE>=5 AND REZERV_STORITVE.OBLIKA_STORITVE=1)) '+
                                                ' AND C.CNT>1 then REZERV_DOLOCILA.DOLOCILO_ID else 0 end, '+
                                     'REZERV_STORITVE.VRSTA_STORITVE, REZERV_STORITVE.STORITEV_ID, '+
                                     'STORITEV.NAZIV, STORITEV.CENA_NA_SOBO, REZERV_STORITVE.AG_POPUST_ODS, REZERV_STORITVE.CENA, '+
                                     'REZERV_STORITVE.POGODBA_ID, REZERV_STORITVE.CENIK_AI, '+
                                     'REZERV_STORITVE.OBLIKA_STORITVE, '+
                                     'REZERV_DOLOCILA.DATUM_KON, REZERV_DOLOCILA.DATUM_ZAC '+
                           ' order by REZERV_STORITVE.VRSTA_STORITVE, REZERV_STORITVE.STORITEV_ID';
      end
      else begin
        Stavek := 'select REZERV_DOLOCILA.DOLOCILO_ID, REZERV_STORITVE.VRSTA_STORITVE, REZERV_STORITVE.STORITEV_ID, STORITEV.NAZIV, STORITEV.CENA_NA_SOBO, '+
                         'REZERV_STORITVE.AG_POPUST_ODS, REZERV_STORITVE.CENA, REZERV_STORITVE.POGODBA_ID, '+
                         'REZERV_STORITVE.CENIK_AI, REZERV_STORITVE.OBLIKA_STORITVE, '+
                         'REZERV_DOLOCILA.DATUM_KON as DO, REZERV_DOLOCILA.DATUM_ZAC as OD, '+
                         'sum(REZERV_STORITVE.KOLICINA) as KOLICINA, '+
                         'sum(REZERV_DOLOCILA.KOLIKO_OSEB) as KOLIKO_OSEB, '+
                         'sum(REZERV_DOLOCILA.KOLIKO_OTROK) as KOLIKO_OTROK_1, '+
                         'sum(REZERV_DOLOCILA.KOLIKO_OTROK_1) as KOLIKO_OTROK_2, '+
                         'sum(REZERV_DOLOCILA.KOLIKO_OTROK_2) as KOLIKO_OTROK_3 '+
                   ' from REZERV_STORITVE, REZERV_DOLOCILA, STORITEV '+
                  ' where REZERV_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE '+
                    ' and REZERV_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID '+
                    ' and nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S''' +
                    ' and REZERV_STORITVE.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID '+
                    ' and REZERV_STORITVE.DOLOCILO_ID = REZERV_DOLOCILA.DOLOCILO_ID '+
                    ' and REZERV_STORITVE.REZERVACIJA_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger);

        if RezDol_id<>0 then
          Stavek := Stavek + ' and REZERV_STORITVE.DOLOCILO_ID = '+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger);

        Stavek := Stavek + ' group by REZERV_DOLOCILA.DOLOCILO_ID, REZERV_STORITVE.VRSTA_STORITVE, REZERV_STORITVE.STORITEV_ID, '+
                                     'STORITEV.NAZIV, STORITEV.CENA_NA_SOBO, REZERV_STORITVE.AG_POPUST_ODS, REZERV_STORITVE.CENA, '+
                                     'REZERV_STORITVE.POGODBA_ID, REZERV_STORITVE.CENIK_AI, '+
                                     'REZERV_STORITVE.OBLIKA_STORITVE, '+
                                     'REZERV_DOLOCILA.DATUM_KON, REZERV_DOLOCILA.DATUM_ZAC '+
  //		                   'REZERV_DOLOCILA.POPUST_ID,REZERV_DOLOCILA.POPUST_ID_1,REZERV_DOLOCILA.POPUST_ID_2 '+
                           ' order by REZERV_STORITVE.VRSTA_STORITVE, REZERV_STORITVE.STORITEV_ID';
      end;

      dmSQLtmp.Query(KonvertSQL.Prevedi_SQL(Stavek), 'dbRecepc');

      I := 1;
      Naz_rez := '';
      Znesek := Vrednost - Vred_Dajatev;
      SumVredPop := 0;
      StatusPop := 0;
      TT_ok := false;
      Prij_OK := false;
      Vrednost_TT := 0;
      Vrednost_dodatno := 0;

      while (not dmSQLtmp.SQL.Eof) AND (I<=MaxVrstic) do begin

        if dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger = 3 then
          Cenik_id := dmSQLtmp.SQL.FieldByName('POGODBA_ID').AsInteger;


        if ((dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger = 3) OR
            ((dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger > 5))) AND
           RezOtrokPopust_prm AND ((dmSQLtmp.SQL.FieldByName('KOLIKO_OTROK_1').AsInteger<>0)OR
                                   (dmSQLtmp.SQL.FieldByName('KOLIKO_OTROK_2').AsInteger<>0)OR
                                   (dmSQLtmp.SQL.FieldByName('KOLIKO_OTROK_3').AsInteger<>0)) then begin
          for Iti:=0 to 3 do begin

            if ((Iti=0) AND (dmSQLtmp.SQL.FieldByName('KOLIKO_OSEB').AsInteger-
                             dmSQLtmp.SQL.FieldByName('KOLIKO_OTROK_1').AsInteger-
                             dmSQLtmp.SQL.FieldByName('KOLIKO_OTROK_2').AsInteger-
                             dmSQLtmp.SQL.FieldByName('KOLIKO_OTROK_3').AsInteger<>0)) OR
               ((Iti=1) AND (dmSQLtmp.SQL.FieldByName('KOLIKO_OTROK_1').AsInteger<>0)) OR
               ((Iti=2) AND (dmSQLtmp.SQL.FieldByName('KOLIKO_OTROK_2').AsInteger<>0)) OR
               ((Iti=3) AND (dmSQLtmp.SQL.FieldByName('KOLIKO_OTROK_3').AsInteger<>0)) then begin

              if not TT_ok then
                TT_ok := dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger = 4;
              if not Prij_OK then
                Prij_OK := (dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger = 5) AND
                           (dmSQLtmp.SQL.FieldByName('STORITEV_ID').AsInteger = SifPrijavnina_prm);

              if JS>1 then
                PodajTujeNaziveStoritve_Obrat(Firma_id,JS,
                                              dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
                                              dmSQLtmp.SQL.FieldByName('STORITEV_ID').AsInteger,
                                              tblDolocilaOBRAT_ID.AsInteger,
                                              Naz_rac,Naz_rez);
//                PodajTujeNaziveStoritve(Firma_id,JS,dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
//                                           dmSQLtmp.SQL.FieldByName('STORITEV_ID').AsInteger, Naz_rac,Naz_rez);

              if Naz_rez<>'' then
                StorRez[I].naziv := Naz_rez
              else if Naz_rac<>'' then
                StorRez[I].naziv := Naz_rac
              else
                StorRez[I].naziv := dmSQLtmp.SQL.FieldByName('NAZIV').AsString;

              if PredponaNazivCenikovRacun_prm AND (JS>1) AND (dmSQLtmp.SQL.FieldByName('POGODBA_ID').AsInteger<SKU_CENIK) then begin
                PodajTujeNaziveStoritve_Obrat(Firma_id,JS,92,
                                              dmSQLtmp.SQL.FieldByName('POGODBA_ID').AsInteger,
                                              tblDolocilaOBRAT_ID.AsInteger,
                                              Naz_rac,Naz_rez);
//                PodajTujeNaziveStoritve(Firma_id,JS,92,dmSQLtmp.SQL.FieldByName('POGODBA_ID').AsInteger, Naz_rac,Naz_rez);

                if Naz_rez<>'' then
                  StorRez[I].naziv := Naz_rez + ' '+ StorRez[I].naziv
                else if Naz_rac<>'' then
                  StorRez[I].naziv := Naz_rac + ' '+ StorRez[I].naziv;
              end;


              StorRez[I].cena := FormatFloat('##,###,##0.00', dmSQLtmp.SQL.FieldByName('CENA').AsFloat);

              case Iti of
                0 : Oseb := dmSQLtmp.SQL.FieldByName('KOLIKO_OSEB').AsInteger-
                            dmSQLtmp.SQL.FieldByName('KOLIKO_OTROK_1').AsInteger-
                            dmSQLtmp.SQL.FieldByName('KOLIKO_OTROK_2').AsInteger-
                            dmSQLtmp.SQL.FieldByName('KOLIKO_OTROK_3').AsInteger;
                1 : Oseb := dmSQLtmp.SQL.FieldByName('KOLIKO_OTROK_1').AsInteger;
                2 : Oseb := dmSQLtmp.SQL.FieldByName('KOLIKO_OTROK_2').AsInteger;
                3 : Oseb := dmSQLtmp.SQL.FieldByName('KOLIKO_OTROK_3').AsInteger;
              end;

              if (RezDol_id=0) AND (dmSQLtmp.SQL.FieldByName('DOLOCILO_ID').AsInteger=0) then
                Znesek := dmDolocila.PodajVrednostRezervacije(Rez, 0, dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
                                                                      dmSQLtmp.SQL.FieldByName('STORITEV_ID').AsInteger,dmSQLtmp.SQL.FieldByName('CENIK_AI').AsInteger, valuta, Iti)
              else begin
                Dol := dmSQLtmp.SQL.FieldByName('DOLOCILO_ID').AsInteger;
                Znesek := dmDolocila.PodajVrednostRezervacije(Rez, Dol, dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
                                                                        dmSQLtmp.SQL.FieldByName('STORITEV_ID').AsInteger,dmSQLtmp.SQL.FieldByName('CENIK_AI').AsInteger, valuta, Iti);
              end;


              if (dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger in [3,4]) OR
                 ((dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger>=5) AND
                  (dmSQLtmp.SQL.FieldByName('OBLIKA_STORITVE').AsInteger=1)) then
                StDni := Trunc(dmSQLtmp.SQL.FieldByName('DO').AsDateTime)-
                         Trunc(dmSQLtmp.SQL.FieldByName('OD').AsDateTime)
              else
                StDni := 1;
              StorRez[I].stdni := FloatToStr(StDni);

              if (dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger>=5) AND
                 (dmSQLtmp.SQL.FieldByName('KOLICINA').AsInteger < Oseb) then begin
                StorRez[I].kolic := FloatToStr(dmSQLtmp.SQL.FieldByName('KOLICINA').AsInteger);
                StorRez[I].znes := FormatFloat('##,###,##0.00', Znesek);
                StorRez[I].cena := FormatFloat('##,###,##0.00', Znesek / dmSQLtmp.SQL.FieldByName('KOLICINA').AsInteger / StDni);
              end
              else begin
                StorRez[I].kolic := FloatToStr(Oseb);
                StorRez[I].znes := FormatFloat('##,###,##0.00', Znesek);
                if (dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger in [3]) AND (dmSQLtmp.SQL.FieldByName('CENA_NA_SOBO').AsInteger=1) AND (not CenaNaSobo_NaOsebo_prm) then
                  StorRez[I].cena := FormatFloat('##,###,##0.00', Znesek / StDni)
                else
                  StorRez[I].cena := FormatFloat('##,###,##0.00', Znesek / Oseb / StDni);
              end;

              if (dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger=9) then
                StorRez[I].N_ti := Iti;

              if (dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger=9) AND Najdi_Iod9 then begin
                if StrToInt(StorRez[Iod9].stdni) < StrToInt(StorRez[I].stdni) then
                  StorRez[Iod9].stdni := StorRez[I].stdni;

                StorRez[Iod9].znes := FormatFloat('##,###,##0.00', Str2Float(StorRez[Iod9].znes) + Str2Float(StorRez[I].znes));
                StorRez[Iod9].cena := FormatFloat('##,###,##0.00', Str2Float(StorRez[Iod9].znes) / StrToInt(StorRez[Iod9].kolic) / StrToInt(StorRez[Iod9].stdni));

                StorRez[I].naziv := '';
                StorRez[I].stdni := '';
                StorRez[I].kolic := '';
                StorRez[I].cena  := '';
                StorRez[I].znes  := '';
              end

              else if not ((dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger>=5) AND (Znesek= 0)) then
                Inc(I)

              else begin
                StorRez[I].naziv := '';
                StorRez[I].stdni := '';
                StorRez[I].kolic := '';
                StorRez[I].cena  := '';
                StorRez[I].znes  := '';
              end;
            end;
          end;

        end  { end if}
        else begin

          if not TT_ok then
            TT_ok := dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger = 4;
          if not Prij_OK then
            Prij_OK := (dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger = 5) AND
                       (dmSQLtmp.SQL.FieldByName('STORITEV_ID').AsInteger = SifPrijavnina_prm);

          if JS>1 then
            PodajTujeNaziveStoritve_Obrat(Firma_id,JS,
                                          dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
                                          dmSQLtmp.SQL.FieldByName('STORITEV_ID').AsInteger,
                                          tblDolocilaOBRAT_ID.AsInteger,
                                          Naz_rac,Naz_rez);
//            PodajTujeNaziveStoritve(Firma_id,JS,dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
//                                       dmSQLtmp.SQL.FieldByName('STORITEV_ID').AsInteger, Naz_rac,Naz_rez);

          if Naz_rez<>'' then
            StorRez[I].naziv := Naz_rez
          else if Naz_rac<>'' then
            StorRez[I].naziv := Naz_rac
          else
            StorRez[I].naziv := dmSQLtmp.SQL.FieldByName('NAZIV').AsString;

          if PredponaNazivCenikovRacun_prm AND (JS>1) AND (dmSQLtmp.SQL.FieldByName('POGODBA_ID').AsInteger<SKU_CENIK) then begin
            PodajTujeNaziveStoritve_Obrat(Firma_id,JS,92,
                                          dmSQLtmp.SQL.FieldByName('POGODBA_ID').AsInteger,
                                          tblDolocilaOBRAT_ID.AsInteger,
                                          Naz_rac,Naz_rez);
//            PodajTujeNaziveStoritve(Firma_id,JS,92,dmSQLtmp.SQL.FieldByName('POGODBA_ID').AsInteger, Naz_rac,Naz_rez);

            if Naz_rez<>'' then
              StorRez[I].naziv := Naz_rez + ' '+ StorRez[I].naziv
            else if Naz_rac<>'' then
              StorRez[I].naziv := Naz_rac + ' '+ StorRez[I].naziv;
          end;


          StorRez[I].cena := FormatFloat('##,###,##0.00', dmSQLtmp.SQL.FieldByName('CENA').AsFloat);

          if (dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger in [3,4]) OR
             ((dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger>=5) AND
              (dmSQLtmp.SQL.FieldByName('OBLIKA_STORITVE').AsInteger=1)) then begin

            if (RezDol_id=0) AND (dmSQLtmp.SQL.FieldByName('DOLOCILO_ID').AsInteger=0) then
              Znesek := dmDolocila.PodajVrednostRezervacije(Rez, 0, dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
                                                                    dmSQLtmp.SQL.FieldByName('STORITEV_ID').AsInteger,dmSQLtmp.SQL.FieldByName('CENIK_AI').AsInteger, valuta, -1)
            else begin
              Dol := dmSQLtmp.SQL.FieldByName('DOLOCILO_ID').AsInteger;
              Znesek := dmDolocila.PodajVrednostRezervacije(Rez, Dol, dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
                                                                      dmSQLtmp.SQL.FieldByName('STORITEV_ID').AsInteger,dmSQLtmp.SQL.FieldByName('CENIK_AI').AsInteger, valuta, -1);
            end;

            StDni := Trunc(dmSQLtmp.SQL.FieldByName('DO').AsDateTime)-
                     Trunc(dmSQLtmp.SQL.FieldByName('OD').AsDateTime);

            StorRez[I].stdni := IntToStr(Trunc(dmSQLtmp.SQL.FieldByName('DO').AsDateTime)-
                                         Trunc(dmSQLtmp.SQL.FieldByName('OD').AsDateTime));

            StorRez[I].znes := FormatFloat('##,###,##0.00', Znesek);

            if (dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger in [3]) then begin
              StorRez[I].kolic := IntToStr(dmSQLtmp.SQL.FieldByName('KOLIKO_OSEB').AsInteger);
              if (dmSQLtmp.SQL.FieldByName('CENA_NA_SOBO').AsInteger=1) AND (not CenaNaSobo_NaOsebo_prm) then
                StorRez[I].cena := FormatFloat('##,###,##0.00', Znesek / StDni)
              else
                StorRez[I].cena := FormatFloat('##,###,##0.00', Znesek / dmSQLtmp.SQL.FieldByName('KOLIKO_OSEB').AsInteger / StDni);
            end
            else if dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger=4 then begin
              StorRez[I].kolic := IntToStr(dmSQLtmp.SQL.FieldByName('KOLICINA').AsInteger);
              StorRez[I].cena := FormatFloat('##,###,##0.00', Znesek / dmSQLtmp.SQL.FieldByName('KOLICINA').AsInteger / StDni);
            end
            else begin
              StorRez[I].kolic := IntToStr(dmSQLtmp.SQL.FieldByName('KOLICINA').AsInteger);
            end;

          end
          else begin
            StorRez[I].stdni := FloatToStr(1);
            StorRez[I].kolic := FloatToStr(dmSQLtmp.SQL.FieldByName('KOLICINA').AsFloat);
            StorRez[I].znes := FormatFloat('##,###,##0.00', dmSQLtmp.SQL.FieldByName('KOLICINA').AsFloat *
                                                            dmSQLtmp.SQL.FieldByName('CENA').AsFloat);
          end;

          if (dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger=9) then
            StorRez[I].N_ti := 0;

          if (dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger=9) AND Najdi_Iod9 then begin
            if StrToInt(StorRez[Iod9].stdni) < StrToInt(StorRez[I].stdni) then
              StorRez[Iod9].stdni := StorRez[I].stdni;

            StorRez[Iod9].znes := FormatFloat('##,###,##0.00', Str2Float(StorRez[Iod9].znes) + Str2Float(StorRez[I].znes));
            StorRez[Iod9].cena := FormatFloat('##,###,##0.00', Str2Float(StorRez[Iod9].znes) / StrToInt(StorRez[Iod9].kolic) / StrToInt(StorRez[Iod9].stdni));

            StorRez[I].naziv := '';
            StorRez[I].stdni := '';
            StorRez[I].kolic := '';
            StorRez[I].cena  := '';
            StorRez[I].znes  := '';
          end
          else
            Inc(I);
        end;

        dmSQLtmp.SQL.Next;
      end;

      dmSQLtmp.Free;
      dmSQLtmp:=Nil;

      if (not TT_ok) AND TT_NaRez_prm AND (tblDolocilaNAC_OBR_TT.AsInteger=0) AND (I<=MaxVrstic) then begin

        if JS>1 then
          PodajTujeNaziveStoritve(Firma_id,JS,4,SifraDajatve1_prm, Naz_rac,Naz_rez);

        if Naz_rez<>'' then
          StorRez[I].naziv := Naz_rez
        else if Naz_rac<>'' then
          StorRez[I].naziv := Naz_rac
        else
          StorRez[I].naziv := NazivStoritve(4,SifraDajatve1_prm);

        if (Recepcija_prm='CATEZ') AND (tblDolocilaOBRAT_ID.AsInteger=2211) then
          Vrednost_TT := VrednostStoritve(999999,1111,4,SifraDajatve1_prm,Valuta_id,tblDolocilaDATUM_ZAC.AsDateTime, tblDolocilaDATUM_KON.AsDateTime)
        else
          Vrednost_TT := VrednostStoritve(999999,tblDolocilaOBRAT_ID.AsInteger,4,SifraDajatve1_prm,Valuta_id,tblDolocilaDATUM_ZAC.AsDateTime, tblDolocilaDATUM_KON.AsDateTime);
        Vrednost_TT := Vrednost_TT * StOseb;

        StorRez[I].stdni := FloatToStr(Trunc(tblDolocilaDATUM_KON.AsDateTime - tblDolocilaDATUM_ZAC.AsDateTime));
        StorRez[I].kolic := FloatToStr(StOseb);

        StorRez[I].znes := FormatFloat('##,###,##0.00', Vrednost_TT);
        StorRez[I].cena := FormatFloat('##,###,##0.00', Vrednost_TT / StOseb / Trunc(tblDolocilaDATUM_KON.AsDateTime - tblDolocilaDATUM_ZAC.AsDateTime));

//
//        if (Recepcija_prm='CATEZ') AND (tblDolocilaOBRAT_ID.AsInteger=2211) then
//          C_TT := CenaStoritveNaDan(999999,1111,4,SifraDajatve1_prm,Valuta_id,tblDolocilaDATUM_ZAC.AsDateTime, C_ai)
//        else
//          C_TT := CenaStoritveNaDan(999999,tblDolocilaOBRAT_ID.AsInteger,4,SifraDajatve1_prm,Valuta_id,tblDolocilaDATUM_ZAC.AsDateTime, C_ai);
//
//        StorRez[I].cena := FormatFloat('##,###,##0.00', C_TT);
//
//        StorRez[I].stdni := FloatToStr(Trunc(tblDolocilaDATUM_KON.AsDateTime - tblDolocilaDATUM_ZAC.AsDateTime));
//        StorRez[I].kolic := FloatToStr(StOseb);
//        Vrednost_TT := C_TT * StOseb * Trunc(tblDolocilaDATUM_KON.AsDateTime - tblDolocilaDATUM_ZAC.AsDateTime);
//        StorRez[I].znes := FormatFloat('##,###,##0.00', Vrednost_TT);

        Inc(I);
        if ZahtevaDajatve2_prm AND (SifraDajatve2_prm<>0) AND (Recepcija_prm='LARIX') AND (I<=MaxVrstic) then begin
          if JS>1 then
            PodajTujeNaziveStoritve(Firma_id,JS,4,SifraDajatve2_prm, Naz_rac,Naz_rez);

          if Naz_rez<>'' then
            StorRez[I].naziv := Naz_rez
          else if Naz_rac<>'' then
            StorRez[I].naziv := Naz_rac
          else
            StorRez[I].naziv := NazivStoritve(4,SifraDajatve2_prm);

          C_TT := CenaStoritveNaDan(999999,tblDolocilaOBRAT_ID.AsInteger,4,SifraDajatve2_prm,Valuta_id,tblDolocilaDATUM_ZAC.AsDateTime, C_ai);

          StorRez[I].cena := FormatFloat('##,###,##0.00', C_TT);

          StorRez[I].stdni := FloatToStr(Trunc(tblDolocilaDATUM_KON.AsDateTime - tblDolocilaDATUM_ZAC.AsDateTime));
          StorRez[I].kolic := FloatToStr(StOseb);
// Igor 30.07.2013 >>
          StorRez[I].znes := FormatFloat('##,###,##0.00', C_TT * StOseb * Trunc(tblDolocilaDATUM_KON.AsDateTime - tblDolocilaDATUM_ZAC.AsDateTime));
          Vrednost_TT := Vrednost_TT + (C_TT * StOseb * Trunc(tblDolocilaDATUM_KON.AsDateTime - tblDolocilaDATUM_ZAC.AsDateTime));
          Inc(I);
// Igor 30.07.2013 >>
        end;
      end;

// Igor 07.08.2013 >>
//      if (not Prij_OK) AND (SifPrijavnina_prm<>0) AND (PrijavninaNaRez_prm=1) AND (DefoltPrijavnina_prm=1) AND (I<=MaxVrstic) then begin
      if (not Prij_OK) AND (SifPrijavnina_prm<>0) AND (PrijavninaNaRez_prm=1) AND (tblDolocilaNAC_OBR_PRIJAVNINA.AsInteger=0) AND (I<=MaxVrstic) then begin
//        Prijavnina := 1;
//        OK := false;
//        try
//          if (dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger<>0) then begin
//            dmsql.query(KonvertSQL.Prevedi_SQL(
//                        'SELECT PRIJAVNINA FROM POGODBA '+
//                        'WHERE POGODBA_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger)),'DBRECEPC');
//            if (not dmsql.Prazno) then begin
//              if dmsql.sql.fieldbyname('PRIJAVNINA').AsInteger = 0 then begin
//                OK := false;
//              end
//              else begin
//                Prijavnina := dmsql.sql.fieldbyname('PRIJAVNINA').AsInteger-1;
//                OK := true;
//              end;
//            end;
//          end;
//
//
//          if not OK  then begin
//            dmsql.query(KonvertSQL.Prevedi_SQL(
//                        'SELECT PRIJAVNINA FROM TIP_GOST '+
//                        'WHERE TIP_GOST_ID='+IntToStr(tblDolocilaTIP_GOST_ID.AsInteger)),'DBRECEPC');
//
//            if not dmsql.Prazno then
//              Prijavnina := dmsql.sql.fieldbyname('PRIJAVNINA').AsInteger;
//          end;
//        except
//        end;
//
//        if (Prijavnina = 1) OR
//           ((Prijavnina = 2) AND (tblDolocilaNAC_OBR_PRIJAVNINA.AsInteger=0)) then begin

          if JS>1 then
            PodajTujeNaziveStoritve(Firma_id,JS,5,SifPrijavnina_prm, Naz_rac,Naz_rez);

          if Naz_rez<>'' then
            StorRez[I].naziv := Naz_rez
          else if Naz_rac<>'' then
            StorRez[I].naziv := Naz_rac
          else
            StorRez[I].naziv := NazivStoritve(5,SifPrijavnina_prm);

          C_TT := CenaStoritveNaDan(999999,tblDolocilaOBRAT_ID.AsInteger,5,SifPrijavnina_prm,Valuta_id,tblDolocilaDATUM_ZAC.AsDateTime, C_ai);

          StorRez[I].cena := FormatFloat('##,###,##0.00', C_TT);

          StorRez[I].stdni := FloatToStr(1);
          StorRez[I].kolic := FloatToStr(StOsebPrijavnina{StOseb});
          StorRez[I].znes := FormatFloat('##,###,##0.00', C_TT * StOsebPrijavnina{StOseb});
          Vrednost_TT := Vrednost_TT + (C_TT * StOsebPrijavnina{StOseb});
//        end;
      end;
// Igor 07.08.2013 <<
    end;

    procedure PodajOpisePoObratih;
    // Opis - obrat, sob/oseb, storitev, cena
    var
      dmSQLtmp : TdmSql;
      Stavek,OsnStavek : string;
    begin
      dmSQLtmp:=TdmSql.Create(nil);
      OpisObrati := '';
      OpisOsebe_obr := '';
      OpisCene_obr := '';

      OsnStavek := 'select REZERV_DOLOCILA.OBRAT_ID, STR_MESTO.NAZIV OBRAT, '+
                          'REZERV_DOLOCILA.KOLIKO_SOB, REZERV_DOLOCILA.KOLIKO_OSEB, '+
                          'STORITEV.NAZIV STORITEV, REZERV_STORITVE.CENA '+
                    ' from REZERV_DOLOCILA, REZERV_STORITVE, STR_MESTO, STORITEV '+
                   ' where REZERV_DOLOCILA.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
                     ' and REZERV_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) '+
                     ' and REZERV_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) '+
                     ' and REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STORITVE.REZERVACIJA_ID(+) '+
                     ' and REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STORITVE.DOLOCILO_ID(+) '+
                     ' and REZERV_STORITVE.VRSTA_STORITVE(+) = 3 '+
                     ' and nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S''' +
                     ' and REZERV_DOLOCILA.REZERVACIJA_ID = ' + IntToStr(Rez);
      if CurrVerzija <> '*' then
        OsnStavek := OsnStavek + ' and REZERV_DOLOCILA.VERZIJA = '''+CurrVerzija+'''';

     //------------------------
      Stavek := KonvertSQL.Prevedi_SQL(
                'select distinct OBRAT_ID, OBRAT from ('+
                OsnStavek +
                ') R order by OBRAT_ID');
      dmSQLtmp.Query(Stavek, 'dbRecepc');

      while (not dmSQLtmp.SQL.Eof) do begin

        if OpisObrati<>'' then
          OpisObrati := OpisObrati +', ';
        OpisObrati := OpisObrati + dmSQLtmp.SQL.FieldByName('OBRAT').AsString;

        dmSQLtmp.SQL.Next;
      end;

     //------------------------
      Stavek := KonvertSQL.Prevedi_SQL(
                'select OBRAT_ID, OBRAT, sum(KOLIKO_OSEB) KOLIKO_OSEB from ('+
                OsnStavek +
                ') R group by OBRAT_ID, OBRAT order by OBRAT_ID');

      dmSQLtmp.Query(Stavek, 'dbRecepc');

      while (not dmSQLtmp.SQL.Eof) do begin

        if OpisOsebe_obr<>'' then
          OpisOsebe_obr := OpisOsebe_obr +', ';

        OpisOsebe_obr := OpisOsebe_obr + dmSQLtmp.SQL.FieldByName('OBRAT').AsString +
                              ' oseb: '+ dmSQLtmp.SQL.FieldByName('KOLIKO_OSEB').AsString;

        dmSQLtmp.SQL.Next;
      end;

     //------------------------
      Stavek := KonvertSQL.Prevedi_SQL(
                'select distinct OBRAT_ID, OBRAT, STORITEV, CENA from ('+
                OsnStavek +
                ') R order by OBRAT_ID');

      dmSQLtmp.Query(Stavek, 'dbRecepc');

      while (not dmSQLtmp.SQL.Eof) do begin

        if OpisCene_obr<>'' then
          OpisCene_obr := OpisCene_obr +', ';

        OpisCene_obr := OpisCene_obr + dmSQLtmp.SQL.FieldByName('OBRAT').AsString +
                                 '  '+ dmSQLtmp.SQL.FieldByName('STORITEV').AsString +
                                 '  '+ FormatFloat('###,###,##0.00',dmSQLtmp.SQL.FieldByName('CENA').AsFloat)+'€';

        dmSQLtmp.SQL.Next;
      end;


      dmSQLtmp.Free;
      dmSQLtmp:=Nil;
    end;

    var
      CRM_Stanje_gost,CRM_Vred_obr : double;

    procedure Obdelaj_CRM;
    var Nivo_id : Integer;
        Nivo : string;
        Naz_rac,Naz_rez : widestring;
    begin
      CRM_Gost_id := '';
	  CRM_Nivo := '';
      CRM_Stanje := '';
      CRM_BrisiDatum_str := '';
      CRM_BrisiStanje_str := '';
      dmGlaveRezervacij.SifraGosta := 0;

      if SAVA_Tocka_prm AND dmGlaveRezervacij.GostIzSifranta AND (dmGlaveRezervacij.SifraGosta<>0) AND
         JeCRM_Gost_1(dmGlaveRezervacij.SifraGosta, Nivo_id, Nivo, CRM_Stanje_gost, CRM_BrisiDatum_str, CRM_BrisiStanje_str) then begin
        CRM_Gost_id := FloatToStr(dmGlaveRezervacij.SifraGosta);

        PodajTujeNaziveStoritve(Firma_id,JS,88,Nivo_id, Naz_rac,Naz_rez);
        if Naz_rez<>'' then
          CRM_Nivo := Naz_rez
        else if Naz_rac<>'' then
          CRM_Nivo := Naz_rac
        else
          CRM_Nivo := Nivo;

// Igor 09.09.2013 >>
        CRM_Stanje := FormatFloat('###,###,##0',CRM_Stanje_gost);
// Igor 09.09.2013 <<

        CRM_Vred_obr := VrednostCRM_Obrat_TP(tblDolocilaOBRAT_ID.AsInteger,tblDolocilaTIP_PROSTORA.AsInteger,
                                             Nivo_id,Int(tblDolocilaDATUM_ZAC.AsDateTime));

      end;
    end;

    procedure OpisPaketa_Destinacije;
    var
      ID : integer;
    begin
      CRM_tekst := '';
	  CRM_BrisiTekst := '';
      Cenik_tekst := '';
      Destinac_tekst := '';
      Destinac_1_tekst := '';
      Destinac_2_tekst := '';
      Destinac_3_tekst := '';
      Destinac_4_tekst := '';
      Destinac_5_tekst := '';
      Destinac_6_tekst := '';
      KontaktObr_tekst := '';
      OpombeObr_tekst  := '';
      OpombeObr2_tekst := '';
      Obrat_tekst := '';
      Ponudba_tekst := '';
      Cenik_naziv := '';

{ replace
  #9 - TAB
  #10 - LF    -->    <BR/>
  #13 - CR
}


      if SAVA_Tocka_prm then begin

        if CRM_Gost_id <> '' then
          ID := 1
        else
          ID := 2;

        try
          dmSQL.Query('select OPIS from STORITEV_NAZIVI ' +
                      ' where JEZIKOVNA_SKUPINA = '+IntToStr(JS) +
                        ' and (STORITEV_NAZIVI.FIRMA = '+IntToStr(Firma_id)+' OR STORITEV_NAZIVI.FIRMA = 0) '+
                        ' and VRSTA_STORITVE = '+IntToStr(86) +
                        ' and STORITEV_ID = '+IntToStr(ID), 'dbRecepc');
          if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('OPIS').AsString<>#0) then
            CRM_tekst := dmSQL.SQL.FieldByName('OPIS').AsString;
        except
        end;


        if ID=1 then begin
          if CRM_Stanje_gost > CRM_Vred_obr then begin
            try
              dmSQL.Query('select OPIS from STORITEV_NAZIVI ' +
                          ' where JEZIKOVNA_SKUPINA = '+IntToStr(JS) +
                            ' and (STORITEV_NAZIVI.FIRMA = '+IntToStr(Firma_id)+' OR STORITEV_NAZIVI.FIRMA = 0) '+
                            ' and VRSTA_STORITVE = '+IntToStr(86) +
                            ' and STORITEV_ID = '+IntToStr(3), 'dbRecepc');
              if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('OPIS').AsString<>#0) then
                CRM_tekst := CRM_tekst + dmSQL.SQL.FieldByName('OPIS').AsString;
            except
            end;
          end;

          if TipIzdelave > 0
          then StrFunc.Replace(CRM_tekst,'$$169',CRM_Stanje,false)
          else
          begin
            StrFunc.Replace(CRM_tekst,'$$','$',false);
            StrFunc.Replace(CRM_tekst,'$169',CRM_Stanje,false);
          end;
//          StrFunc.Replace(CRM_tekst,'$169',CRM_Stanje,false);


          if (CRM_BrisiDatum_str <> '') then begin

            try
              PodajTujeNaziveInOpis_obrat(Firma_id,JS,99,63,tblDolocilaOBRAT_ID.AsInteger, Naz_rez, Opis);
              if Naz_rez <> '' then begin
                CRM_BrisiTekst := Naz_rez;

                if TipIzdelave > 0 then
                begin
                  StrFunc.Replace(CRM_BrisiTekst,'##01',CRM_BrisiDatum_str,false);
                  StrFunc.Replace(CRM_BrisiTekst,'##02',Crm_BrisiStanje_str,false);
                end else
                begin
                  StrFunc.Replace(CRM_BrisiTekst,'##','#',false);
                  StrFunc.Replace(CRM_BrisiTekst,'#01',CRM_BrisiDatum_str,false);
                  StrFunc.Replace(CRM_BrisiTekst,'#02',Crm_BrisiStanje_str,false);
                end;

//                StrFunc.Replace(CRM_BrisiTekst,'#01',CRM_BrisiDatum_str,false);
//                StrFunc.Replace(CRM_BrisiTekst,'#02',Crm_BrisiStanje_str,false);
              end;

            except
            end;
          end;


        end
        else begin
          if TipIzdelave > 0 then StrFunc.Replace(CRM_tekst,'##34',Naziv_OS,false)
          else
          begin
            StrFunc.Replace(CRM_tekst,'##','#',false);
            StrFunc.Replace(CRM_tekst,'#34',Naziv_OS,false);
          end;
//          StrFunc.Replace(CRM_tekst,'#34',Naziv_OS,false);
        end;
      end;

//------------------------------
//      PodajTujeNaziveInOpis(Firma_id,JS,92,Cenik_id, Naz_rez, Opis);
      PodajTujeNaziveInOpis_obrat(Firma_id,JS,92,Cenik_id,tblDolocilaOBRAT_ID.AsInteger, Naz_rez, Opis);
      if Opis <> '' then
        Cenik_tekst := Opis;
      if Naz_rez <> '' then
        Cenik_naziv := Naz_rez;

      {dmSQL.Query('select NAZIV, NAZIV_REZ, OPIS from STORITEV_NAZIVI ' +
                  ' where JEZIKOVNA_SKUPINA = '+IntToStr(JS) +
                    ' and (STORITEV_NAZIVI.FIRMA = '+IntToStr(Firma_id)+' OR STORITEV_NAZIVI.FIRMA = 0) '+
                    ' and VRSTA_STORITVE = '+IntToStr(92) +
                    ' and STORITEV_ID = '+IntToStr(Cenik_id), 'dbRecepc');
      if (not dmSQL.Prazno) then begin

        try
          if (dmSQL.SQL.FieldByName('OPIS').AsString<>#0) then
            Cenik_tekst := dmSQL.SQL.FieldByName('OPIS').AsString;
        except
        end;

        if dmSQL.SQL.FieldByName('NAZIV_REZ').AsString <> '' then
          Cenik_naziv := dmSQL.SQL.FieldByName('NAZIV_REZ').AsString
        else if dmSQL.SQL.FieldByName('NAZIV').AsString <> '' then
          Cenik_naziv := dmSQL.SQL.FieldByName('NAZIV').AsString;
      end;}

      if Cenik_naziv = '' then
        Cenik_naziv := NazivCenika(Cenik_id);


//------------------------------
      PodajTujeNaziveInOpis(Firma_id,JS,87,Destinac_id, Naz_rez, Opis);
      if Opis <> '' then
        Destinac_tekst := Opis;

      {try
        dmSQL.Query('select OPIS from STORITEV_NAZIVI ' +
                    ' where JEZIKOVNA_SKUPINA = '+IntToStr(JS) +
                      ' and (STORITEV_NAZIVI.FIRMA = '+IntToStr(Firma_id)+' OR STORITEV_NAZIVI.FIRMA = 0) '+
                      ' and VRSTA_STORITVE = '+IntToStr(87) +
                      ' and STORITEV_ID = '+IntToStr(Destinac_id), 'dbRecepc');
        if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('OPIS').AsString<>#0) then
          Destinac_tekst := dmSQL.SQL.FieldByName('OPIS').AsWideString; //   .AsString;
      except
      end;}

//------------------------------
      PodajTujeNaziveInOpis(Firma_id,JS,85,tblDolocilaOBRAT_ID.AsInteger, Naz_rez, Opis);
      if Opis <> '' then
        KontaktObr_tekst := Opis;

      {try
        dmSQL.Query('select OPIS from STORITEV_NAZIVI ' +
                    ' where JEZIKOVNA_SKUPINA = '+IntToStr(JS) +
                      ' and (STORITEV_NAZIVI.FIRMA = '+IntToStr(Firma_id)+' OR STORITEV_NAZIVI.FIRMA = 0) '+
                      ' and VRSTA_STORITVE = '+IntToStr(85) +
                      ' and STORITEV_ID = '+IntToStr(tblDolocilaOBRAT_ID.AsInteger), 'dbRecepc');
        if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('OPIS').AsString<>#0) then
          KontaktObr_tekst := dmSQL.SQL.FieldByName('OPIS').AsString;
      except
      end;}

//------------------------------
      PodajTujeNaziveInOpis(Firma_id,JS,84,tblDolocilaOBRAT_ID.AsInteger, Naz_rez, Opis);
      if Opis <> '' then
      begin
        OpombeObr_tekst := Opis;
        if pTipIzdelave > 0 then
        begin
          StrFunc.ReplaceWide(OpombeObr_tekst,'##06',IntToStr(Rez),false);        // številka rezervacija - sklic
          StrFunc.ReplaceWide(OpombeObr_tekst,'##18',DanD,false);                 // datum opcije
          StrFunc.ReplaceWide(OpombeObr_tekst,'##41', IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPROC_AVANS.AsInteger),false); // Procent akontacije
          StrFunc.ReplaceWide(OpombeObr_tekst,'##42',Placati_str,false);          // vrednost akontacije
          StrFunc.ReplaceWide(OpombeObr_tekst,'$$235',Verzija_sklic,false);          // verzija za sklic

        end else
        begin
          StrFunc.ReplaceWide(OpombeObr_tekst,'##','#',false);
          StrFunc.ReplaceWide(OpombeObr_tekst,'$$','$',false);
          StrFunc.ReplaceWide(OpombeObr_tekst,'#06',IntToStr(Rez),false);        // številka rezervacija - sklic
          StrFunc.ReplaceWide(OpombeObr_tekst,'#18',DanD,false);                 // datum opcije
          StrFunc.ReplaceWide(OpombeObr_tekst,'#41', IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPROC_AVANS.AsInteger),false); // Procent akontacije
          StrFunc.ReplaceWide(OpombeObr_tekst,'#42',Placati_str,false);          // vrednost akontacije
          StrFunc.ReplaceWide(OpombeObr_tekst,'$235',Verzija_sklic,false);          // verzija za sklic
        end;
      end;

      {try
        dmSQL.Query('select OPIS from STORITEV_NAZIVI ' +
                    ' where JEZIKOVNA_SKUPINA = '+IntToStr(JS) +
                      ' and (STORITEV_NAZIVI.FIRMA = '+IntToStr(Firma_id)+' OR STORITEV_NAZIVI.FIRMA = 0) '+
                      ' and VRSTA_STORITVE = '+IntToStr(84) +
                      ' and STORITEV_ID = '+IntToStr(tblDolocilaOBRAT_ID.AsInteger), 'dbRecepc');
        if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('OPIS').AsString<>#0) then
          OpombeObr_tekst := dmSQL.SQL.FieldByName('OPIS').AsString;
      except
      end;}

//------------------------------
      PodajTujeNaziveInOpis(Firma_id,JS,94,tblDolocilaOBRAT_ID.AsInteger, Naz_rez, Opis);
      if Opis <> '' then
        Obrat_tekst := Opis;

      {try
        dmSQL.Query('select OPIS from STORITEV_NAZIVI ' +
                    ' where JEZIKOVNA_SKUPINA = '+IntToStr(JS) +
                      ' and (STORITEV_NAZIVI.FIRMA = '+IntToStr(Firma_id)+' OR STORITEV_NAZIVI.FIRMA = 0) '+
                      ' and VRSTA_STORITVE = '+IntToStr(94) +
                      ' and STORITEV_ID = '+IntToStr(tblDolocilaOBRAT_ID.AsInteger), 'dbRecepc');
        if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('OPIS').AsString<>#0) then
          Obrat_tekst := dmSQL.SQL.FieldByName('OPIS').AsString;
      except
      end;}

//------------------------------
      PodajTujeNaziveInOpis(Firma_id,JS,82,Destinac_id, Naz_rez, Opis);
      if Opis <> '' then
        Ponudba_tekst := Opis;

      {try
        dmSQL.Query('select OPIS from STORITEV_NAZIVI ' +
                    ' where JEZIKOVNA_SKUPINA = '+IntToStr(JS) +
                      ' and (STORITEV_NAZIVI.FIRMA = '+IntToStr(Firma_id)+' OR STORITEV_NAZIVI.FIRMA = 0) '+
                      ' and VRSTA_STORITVE = '+IntToStr(82) +
                      ' and STORITEV_ID = '+IntToStr(Destinac_id), 'dbRecepc');
        if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('OPIS').AsString<>#0) then
          Ponudba_tekst := dmSQL.SQL.FieldByName('OPIS').AsString;
      except
      end;}


      Verzija_oznaka := '';
      Verzija_sklic  := '';
      if VerzijaDok_prm and (CurrVerzija <> '*') then begin
        Verzija_oznaka := '-'+CurrVerzija;

        if      CurrVerzija = 'A' then Verzija_sklic := '-01'
        else if CurrVerzija = 'B' then Verzija_sklic := '-02'
        else if CurrVerzija = 'C' then Verzija_sklic := '-03'
        else if CurrVerzija = 'D' then Verzija_sklic := '-04'
        else if CurrVerzija = 'E' then Verzija_sklic := '-05'
        else if CurrVerzija = 'F' then Verzija_sklic := '-06'
        else if CurrVerzija = 'G' then Verzija_sklic := '-07'
        else if CurrVerzija = 'H' then Verzija_sklic := '-08'
        else if CurrVerzija = 'I' then Verzija_sklic := '-09';
      end;


      PodajTujeNaziveInOpis(Firma_id,JS,81,Destinac_id, Naz_rez, Opis);
      if Opis <> '' then begin
        Destinac_1_tekst := Opis;                                           // Opis - informacije za plaèilo, podatki prejemnika
        if pTipIzdelave > 0 then
        begin
          StrFunc.ReplaceWide(Destinac_1_tekst,'##06',IntToStr(Rez),false);        // številka rezervacija - sklic
          StrFunc.ReplaceWide(Destinac_1_tekst,'##18',DanD,false);                 // datum opcije
          StrFunc.ReplaceWide(Destinac_1_tekst,'##41', IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPROC_AVANS.AsInteger) + '%' ,false); // Procent akontacije
          StrFunc.ReplaceWide(Destinac_1_tekst,'##42',Placati_str,false);          // vrednost akontacije
          StrFunc.ReplaceWide(Destinac_1_tekst,'$$235',Verzija_sklic,false);          // verzija za sklic
          StrFunc.ReplaceWide(Destinac_1_tekst,'$$223',QRkoda_HTML,false);          // QR koda
          StrFunc.ReplaceWide(Destinac_1_tekst,'$$247',SklicRezervacijaSufix,false);          // sufix po katerem vemo da gre za rezervacijo -03
        end else
        begin
          StrFunc.ReplaceWide(Destinac_1_tekst,'##','#',false);
          StrFunc.ReplaceWide(Destinac_1_tekst,'$$','$',false);
          StrFunc.ReplaceWide(Destinac_1_tekst,'#06',IntToStr(Rez),false);        // številka rezervacija - sklic
          StrFunc.ReplaceWide(Destinac_1_tekst,'#18',DanD,false);                 // datum opcije
          StrFunc.ReplaceWide(Destinac_1_tekst,'#41', IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPROC_AVANS.AsInteger) + '%' ,false); // Procent akontacije
          StrFunc.ReplaceWide(Destinac_1_tekst,'#42',Placati_str,false);          // vrednost akontacije
          StrFunc.ReplaceWide(Destinac_1_tekst,'$235',Verzija_sklic,false);          // verzija za sklic
          StrFunc.ReplaceWide(Destinac_1_tekst,'$247',SklicRezervacijaSufix,false);
        end;
      end;

      PodajTujeNaziveInOpis(Firma_id,JS,80,Destinac_id, Naz_rez, Opis);
      if Opis <> '' then
        Destinac_2_tekst := Opis;

      PodajTujeNaziveInOpis(Firma_id,JS,79,Destinac_id, Naz_rez, Opis);
      if Opis <> '' then
        Destinac_3_tekst := Opis;

      PodajTujeNaziveInOpis_obrat(Firma_id,JS,78,Destinac_id,tblDolocilaOBRAT_ID.AsInteger, Naz_rez, Opis);
//      PodajTujeNaziveInOpis(Firma_id,JS,78,Destinac_id, Naz_rez, Opis);
      if Opis <> '' then
        Destinac_4_tekst := Opis;

      PodajTujeNaziveInOpis(Firma_id,JS,77,Destinac_id, Naz_rez, Opis);
      if Opis <> '' then
        Destinac_5_tekst := Opis;

      PodajTujeNaziveInOpis(Firma_id,JS,76,Destinac_id, Naz_rez, Opis);
      if Opis <> '' then
        Destinac_6_tekst := Opis;

//------------------------------
      PodajTujeNaziveInOpis(Firma_id,JS,74,tblDolocilaOBRAT_ID.AsInteger, Naz_rez, Opis);
      if Opis <> '' then
        OpombeObr2_tekst := Opis;

    end;

  begin
    TStoritveList := nil;
    try

      SklicRezervacijaSufix := SklicZaRezervacijoSufix_prm;

      // Poišèemo èe obstaja template za storitve v predlogi
      htmlStoritve_templateFrom := NajdiHtmlMedKomentarji (pHtml, '<!--ROS_HIS_REZERVACIJE_STORITVE_START-->', '<!--ROS_HIS_REZERVACIJE_STORITVE_END-->');
  //    htmlStoritve_nastavitve_templateFrom := '';
      htmlStoritve_groupby_templateFrom := '';
      if htmlStoritve_templateFrom <> '' then
      begin
  //      // Preberemo nastavitve
  //      htmlStoritve_nastavitve_templateFrom := NajdiHtmlMedKomentarji (htmlStoritve_templateFrom, '<!--ROS_HIS_REZERVACIJE_STORITVE_NASTAVITVE_START-->', '<!--ROS_HIS_REZERVACIJE_STORITVE_NASTAVITVE_END-->');
  //      // Nastavitve za enkrat ne
  //      //KreirajTabeloNastavitev(nastTag, '<!--ROS_MICE_REZERVACIJE_STORITVE_NASTAVITVE_START-->{', '}<!--ROS_MICE_REZERVACIJE_STORITVE_NASTAVITVE_END-->');
  ////        nastPrijavSkrijDatum := VrniNastavitev('PRIJAVNINA_SKRIJ_DATUM');
  ////        nastTtSkrijDatum :=  VrniNastavitev('TT_SKRIJ_DATUM');

        // Grupiranje po obratu
        htmlStoritve_groupby_templateFrom := NajdiHtmlMedKomentarji (htmlStoritve_templateFrom, '<!--ROS_HIS_REZERVACIJE_GROUPBY_OBRAT_HEADER_START-->', '<!--ROS_HIS_REZERVACIJE_GROUPBY_OBRAT_HEADER_END-->');

      end;

      // Ali imamo zraven kode za QR kodo še kodo za kateri znesek uporabit. $$231{##42}
      QRplaciloKoda := ObstajaQRznesek(pHtml);

      if pJS < 0 then // stari naèin
      begin

        // JS iz glave
        if dmGlaveRezervacij.tblGlaveRezervacijJEZIK_SK.AsInteger <> 0 then
        begin

          JS := dmGlaveRezervacij.tblGlaveRezervacijJEZIK_SK.AsInteger;

          if PodajPodatkeIzDrzave(dmGlaveRezervacij.tblGlaveRezervacijSPOL.AsString,
                                  JS,
                                  dmGlaveRezervacij.tblGlaveRezervacijDRZAVA_ID.AsInteger,
                                  Titula,
                                  Nagovor) then
          begin
            GoGa := Titula;
            Nag := Nagovor;
          end;

        end else
        // JS iz države
        begin

          if PodajPodatkeIzDrzave(dmGlaveRezervacij.tblGlaveRezervacijDRZAVA_ID.AsInteger,
                                  dmGlaveRezervacij.tblGlaveRezervacijSPOL.AsString,
                                  JS,Titula,Nagovor) then begin
            GoGa := Titula;
            Nag := Nagovor;

          end
          else begin
            if dmGlaveRezervacij.tblGlaveRezervacijSPOL.AsString='M' then
            begin
              GoGa := 'Gospod';
              Nag  := 'Spoštovani gospod';
            end else
            begin
              GoGa := 'Gospa';
              Nag  := 'Spoštovana gospa';
            end;
            JS := 1;
          end;

          if (dmGlaveRezervacij.tblGlaveRezervacijSPOL.AsString<>'M') and
             (dmGlaveRezervacij.tblGlaveRezervacijSPOL.AsString<>'Z') then
          begin
            GoGa := '';
            Nag  := '';
          end;

        end;
      end else
      if pJS > 0 then  // novi naèin kjer je jezikovna skupina podana skozi parameter
      begin
        JS := pJS;
        if PodajPodatkeIzDrzave(dmGlaveRezervacij.tblGlaveRezervacijSPOL.AsString,
                                JS,
                                dmGlaveRezervacij.tblGlaveRezervacijDRZAVA_ID.AsInteger,
                                Titula,
                                Nagovor) then
        begin
          GoGa := Titula;
          Nag := Nagovor;
        end;
      end else begin

        if dmGlaveRezervacij.tblGlaveRezervacijJEZIK_SK.AsInteger <> 0
          then JS := dmGlaveRezervacij.tblGlaveRezervacijJEZIK_SK.AsInteger;

        if dmGlaveRezervacij.tblGlaveRezervacijSPOL.AsString='M' then
          begin
            GoGa := 'Gospod';
            Nag  := 'Spoštovani gospod';
          end
        else if dmGlaveRezervacij.tblGlaveRezervacijSPOL.AsString='Z' then
          begin
            GoGa := 'Gospa';
            Nag  := 'Spoštovana gospa';
          end
        else
          begin
            GoGa := '';
            Nag  := 'Spoštovani';
          end;
        JS := 1;
      end;

      if JeRuscina then
        JS := JS_ruscina_prm;
        // Komentirano, ker se JS nastavlja skozi parameter pJS - ZL 23.05.25
  //    else if dmGlaveRezervacij.tblGlaveRezervacijJEZIK_SK.AsInteger <> 0 then
  //      JS := dmGlaveRezervacij.tblGlaveRezervacijJEZIK_SK.AsInteger;

      // Komentirano zato ker je v novi proceduri PodajPodatkeIzDrzave dodan nagovor za neopredeljen spol  ZL -07.02.2022
  //    if (dmGlaveRezervacij.tblGlaveRezervacijSPOL.AsString<>'M') AND
  //       (dmGlaveRezervacij.tblGlaveRezervacijSPOL.AsString<>'Z') then begin
  //      GoGa := '';
  //      Nag  := '';
  //    end;

      OsebaID := dmGlaveRezervacij.tblGlaveRezervacijOSEBA_ID.AsInteger;
      Pogodb := dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger;
      Cenik_id := 999999;

      try
        if not PodatkiOsebja(AppGlob.Uporabnik, Naziv_OS,Oddelek_OS,Tel_OS,Fax_OS,Email_OS) then begin
          Naziv_OS := AppGlob.UporabnikovNaziv;
          Oddelek_OS := '';
          Tel_OS := '';
          Fax_OS := '';
          Email_OS := '';
        end;
      except
        Naziv_OS := AppGlob.UporabnikovNaziv;
        Oddelek_OS := '';
        Tel_OS := '';
        Fax_OS := '';
        Email_OS := '';
      end;
      Referenca := dmGlaveRezervacij.tblGlaveRezervacijTUJA_SIFRA.AsString;
      Naziv_Nosilec := NazivOsebja(dmGlaveRezervacij.tblGlaveRezervacijNOSILEC_ID.AsInteger);

      DatumRez := dmGlaveRezervacij.tblGlaveRezervacijDAT_REZERVACIJA.AsDateTime;

  //    LinkWebPlacilo := '';
  //    LinkWebPlacilo := 'https://secure.sava.eu/cc.html?id=' + IntToStr(Rez);


      Destinac := '';
      try
        dmSQL.Query('select DESTINACIJA_ID,NAZIV,FIRMA from DESTINACIJE '+
                    ' where '+IntToStr(tblDolocilaOBRAT_ID.AsInteger)+' between STRM_ID_OD and STRM_ID_DO', 'dbRecepc');
        if not dmSQL.Prazno then begin
          Destinac := dmSQL.SQL.FieldByName('NAZIV').AsString;
          Destinac_id := dmSQL.SQL.FieldByName('DESTINACIJA_ID').AsInteger;
          Firma_id := dmSQL.SQL.FieldByName('FIRMA').AsInteger;
        end;
      except
      end;
      PodajTujeNaziveStoritve(Firma_id,JS,87,Destinac_id, Naz_rac,Naz_rez);
      if Naz_rez<>'' then
        Destinac := Naz_rez
      else if Naz_rac<>'' then
        Destinac := Naz_rac;

      Storitev_tekst := '';
      dmStoritveRezervacije.OpisBivanja(Rez,Dol,Firma_id,JS, NS,Opis,Cena,Valuta_id);
      if Opis <> '' then
        Storitev_tekst := Opis;

      C_biv_str := FormatFloat('###,###,##0.00',Cena);


      if (Recepcija_prm='CATEZ') AND dmStoritveRezervacije.DajatevZeIzbrana(Rez,Dol) then
        CenaTT := 0
      else begin
        {dmStoritveRezervacije.OpisDajatve(Rez,Dol, Cena);}
        if (Recepcija_prm='CATEZ') AND (tblDolocilaOBRAT_ID.AsInteger=2211) then
          CenaTT := CenaStoritveNaDan(999999,1111,4,SifraDajatve1_prm,Valuta_id,tblDolocilaDATUM_ZAC.AsDateTime, C_ai)
        else
          CenaTT := CenaStoritveNaDan(999999,tblDolocilaOBRAT_ID.AsInteger,4,SifraDajatve1_prm,Valuta_id,tblDolocilaDATUM_ZAC.AsDateTime, C_ai);
      end;
      C_tt_str := FormatFloat('###,###,##0.00',CenaTT);


      Z_obr := tblDolocilaTIP_OBROK_P.AsString;
      K_obr := tblDolocilaTIP_OBROK_O.AsString;
      Postrezba := dlgDolocila.cbObroki.Items.Strings[IndeksOdObrokov(tblDolocilaOBROKI.AsString)];
      OpisPrograma := NazivTipaPrograma(tblDolocilaTIP_PROGRAM_ID.AsInteger, VrsCen);
      Z_obr_opis := LowerCase(dlgDolocila.cbPrvaStoritev.Properties.Items.Strings[Pos(tblDolocilaTIP_OBROK_P.AsString,CrkeStoritve)-1]);
      K_obr_opis := LowerCase(dlgDolocila.cbPrvaStoritev.Properties.Items.Strings[Pos(tblDolocilaTIP_OBROK_O.AsString,CrkeStoritve)-1]);

  // Igor 22.10.2013 >>
      if JS>1 then begin

        Postrezba := dlgDolocila.cbObroki.Items.Strings[IndeksOdObrokov(tblDolocilaOBROKI.AsString)];
        PodajTujeNaziveStoritve(Firma_id,JS,2,IndeksOdObrokov(tblDolocilaOBROKI.AsString)+10, Naz_rac,Naz_rez);
        if Naz_rez<>'' then
          Postrezba := Naz_rez
        else if Naz_rac<>'' then
          Postrezba := Naz_rac;

        PodajTujeNaziveStoritve(Firma_id,JS,2,Pos(tblDolocilaTIP_OBROK_P.AsString,CrkeStoritve), Naz_rac,Naz_rez);
        if Naz_rez<>'' then
          Z_obr_opis := Naz_rez
        else if Naz_rac<>'' then
          Z_obr_opis := Naz_rac;

        PodajTujeNaziveStoritve(Firma_id,JS,2,Pos(tblDolocilaTIP_OBROK_O.AsString,CrkeStoritve), Naz_rac,Naz_rez);
        if Naz_rez<>'' then
          K_obr_opis := Naz_rez
        else if Naz_rac<>'' then
          K_obr_opis := Naz_rac;
      end;
  // Igor 22.10.2013 <<

      if g_ModulOpombe then begin
        OP1 := '';
        OP2 := '';
        OPG := '';
        OPW := '';
        OPP := '';
        OPGA := '';
        OP_TIPP7 := '';
        OP_TIPP8 := '';

        // Opomba prejemnik tip 1: Rezervacija
        if MSSQL
          then dmSQL.Query('select dbo.GET_OPOMBE_R_TXT('+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+',1) as OPOMBA', 'dbRecepc')
          else dmSQL.Query('select GET_OPOMBE_R_TXT('+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+',1) as OPOMBA from dual', 'dbRecepc');
        if not dmSQL.Prazno then
          OP1 := dmSQL.SQL.FieldByName('OPOMBA').AsString;

        // Opomba prejemnik tip 2: Prijava
        if MSSQL
          then dmSQL.Query('select dbo.GET_OPOMBE_D_TXT(' + IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger) + ','+
                                                            IntToStr(tblDolocilaDOLOCILO_ID.AsInteger) + ',2) as OPOMBA', 'dbRecepc')
          else dmSQL.Query('select GET_OPOMBE_D_TXT(' + IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger) + ','+
                                                        IntToStr(tblDolocilaDOLOCILO_ID.AsInteger) + ',2) as OPOMBA from dual', 'dbRecepc');
        if not dmSQL.Prazno then
          OP2 := dmSQL.SQL.FieldByName('OPOMBA').AsString;

        // Opomba prejemnik tip 4: Gospodinjstvo
        if MSSQL
          then dmSQL.Query('select dbo.GET_OPOMBE_D_TXT(' + IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger) + ','+
                                                            IntToStr(tblDolocilaDOLOCILO_ID.AsInteger) + ',4) as OPOMBA', 'dbRecepc')
          else dmSQL.Query('select GET_OPOMBE_D_TXT(' + IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger) + ','+
                                                        IntToStr(tblDolocilaDOLOCILO_ID.AsInteger) + ',4) as OPOMBA from dual', 'dbRecepc');
        if not dmSQL.Prazno then
          OPG := dmSQL.SQL.FieldByName('OPOMBA').AsString;

        // Opomba prejemnik tip 5: Gastro
        if MSSQL
          then dmSQL.Query('select dbo.GET_OPOMBE_D_TXT(' + IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger) + ','+
                                                            IntToStr(tblDolocilaDOLOCILO_ID.AsInteger) + ',5) as OPOMBA', 'dbRecepc')
          else dmSQL.Query('select GET_OPOMBE_D_TXT(' + IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger) + ','+
                                                        IntToStr(tblDolocilaDOLOCILO_ID.AsInteger) + ',5) as OPOMBA from dual', 'dbRecepc');
        if not dmSQL.Prazno then
          OPGA := dmSQL.SQL.FieldByName('OPOMBA').AsString;

        // Opomba prejemnik tip 6: Wellness
        if MSSQL
          then dmSQL.Query('select dbo.GET_OPOMBE_D_TXT(' + IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger) + ','+
                                                            IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+',6) as OPOMBA', 'dbRecepc')
          else dmSQL.Query('select GET_OPOMBE_D_TXT(' + IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger) + ','+
                                                        IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+',6) as OPOMBA from dual', 'dbRecepc');
        if not dmSQL.Prazno then
          OPW := dmSQL.SQL.FieldByName('OPOMBA').AsString;

        // Opomba prejemnik tip 7: Zdravstvo
        if MSSQL
          then dmSQL.Query('select dbo.GET_OPOMBE_D_TXT(' + IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger) + ','+
                                                            IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+',7) as OPOMBA', 'dbRecepc')
          else dmSQL.Query('select GET_OPOMBE_D_TXT(' + IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger) + ','+
                                                        IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+',7) as OPOMBA from dual', 'dbRecepc');
        if not dmSQL.Prazno then
          OP_TIPP7 := dmSQL.SQL.FieldByName('OPOMBA').AsString;

        // Opomba prejemnik tip 8: Golf
        if MSSQL
          then dmSQL.Query('select dbo.GET_OPOMBE_D_TXT(' + IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger) + ','+
                                                            IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+',8) as OPOMBA', 'dbRecepc')
          else dmSQL.Query('select GET_OPOMBE_D_TXT(' + IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger) + ','+
                                                        IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+',8) as OPOMBA from dual', 'dbRecepc');
        if not dmSQL.Prazno then
          OP_TIPP8 := dmSQL.SQL.FieldByName('OPOMBA').AsString;

      end
      else begin
        OP1 := Odstrani0A(dmGlaveRezervacij.tblGlaveRezervacijOPOMBA.AsString);
        OP2 := Odstrani0A(tblDolocilaOPOMBA.AsString);
        OPG := Odstrani0A(tblDolocilaOPOMBA_G.AsString);
        OPW := Odstrani0A(tblDolocilaOPOMBA_Z.AsString);
        OPGA := '';
        OP_TIPP7 := '';
        OP_TIPP8 := '';


        OPP := '';
        if Pogodb <> 0 then begin
          dmSQL.Query('select OPOMBE,OPOMBA2 from POGODBA where POGODBA_ID='+IntToStr(Pogodb), 'dbRecepc');
          if not dmSQL.Prazno then
    //        OPP := (dmSQL.SQL.FieldByName('OPOMBE').AsString + dmSQL.SQL.FieldByName('OPOMBA2').AsString);
            OPP := Odstrani0A(dmSQL.SQL.FieldByName('OPOMBE').AsString + dmSQL.SQL.FieldByName('OPOMBA2').AsString);
        end;
      end;

      // Dodano, da drzavo vzame iz doloèila. Èe ga tukaj ni potem vzame iz glave rezervacije - ZL 23.05.2023
      if (tblDolocilaDRZAVA_ID.AsInteger > 0)
        then Drzava := Naziv_Drzave(tblDolocilaDRZAVA_ID.AsInteger)
        else Drzava := Naziv_Drzave(dmGlaveRezervacij.tblGlaveRezervacijDRZAVA_ID.AsInteger);

      Gosti := '';
      TP := '';
      OpisStor := '';
      OpisBiv := '';
      StOseb := 0;
      StSob := 0;
      StNocitev := 0;
      StOtrok := 0;
      StOsebPrijavnina := 0;
      Kategorija := 0;

      bivaOdMin := NullDate;
      bivaDoMax := NullDate;

      if RezDol_id=0 then begin
        Bookmark := dmDolocila.tblDolocila.Bookmark;
        dmDolocila.tblDolocila.First;

        while not dmDolocila.tblDolocila.EOF do begin
          if (tblDolocilaSTATUS.AsString <> 'S') and JeVerzijaOK(tblDolocilaVERZIJA.AsString) then begin

            PostaviPodatkeIzDolocila;

          end;

          // Postavimo min zaèetek in max konec bivanja (gleda vsa doloèila) ZL-14.12.2023
          // Prviè se to zgodi v proceduri PostaviPodatkeIzDolocila, kje najde ustrezno verzijo doloèila
          // Èe ni verzioniranja dokumentov bo prviè in za vsa naslednja doloèila šel tukaj skozi.
          if (CurrVerzija = '*') or (VerzijaDok_prm = False) then
          begin
            if (tblDolocilaSTATUS.AsString <> 'S') and (Kaj <> 5 (*STORNO dokument*)) then
            begin
              NastaviMinMaxDatumBivanja (tblDolocilaDATUM_ZAC.AsDateTime, tblDolocilaDATUM_KON.AsDateTime);
            end else
            if (tblDolocilaSTATUS.AsString = 'S') and (Kaj = 5 (*STORNO dokument*)) then
            begin
              NastaviMinMaxDatumBivanja (tblDolocilaDATUM_ZAC.AsDateTime, tblDolocilaDATUM_KON.AsDateTime);
            end;
          end;

          dmDolocila.tblDolocila.Next;
        end;
        dmDolocila.tblDolocila.Bookmark := Bookmark;
      end
      else
        PostaviPodatkeIzDolocila;

      // Èe ni mogel doloèit min max datuma (VSI SO STORNIRANI) ga doloèi iz vseh doloèil ne glede na to ali so stornirana ali ne
      if (bivaOdMin = NullDate) or (bivaDoMax = NullDate) then
      begin
        Bookmark := dmDolocila.tblDolocila.Bookmark;
        dmDolocila.tblDolocila.First;
        while not dmDolocila.tblDolocila.EOF do
        begin
          NastaviMinMaxDatumBivanja (tblDolocilaDATUM_ZAC.AsDateTime, tblDolocilaDATUM_KON.AsDateTime);
          dmDolocila.tblDolocila.Next;
        end;
        dmDolocila.tblDolocila.Bookmark := Bookmark;
      end;

      // Omejitev dolžine opomb - velja samo èe ne gre za nove opombe in nove dokumente ŽL - 06.02.2023
      if (not g_ModulOpombe) and (TipIzdelave = 0) then
      begin
        if Length(TP) >= 255 then
          TP := copy(TP,1,250) + ' >>';
        if Length(Gosti) >= 255 then
          TP := copy(Gosti,1,250) + ' >>';
        if Length(OpisStor) >= 255 then
          OpisStor := copy(OpisStor,1,250) + ' >>';
        if Length(OpisBiv) >= 255 then
          OpisBiv := copy(OpisBiv,1,250) + ' >>';

        if Length(OP1) >= 255 then
          OP1 := copy(OP1,1,250) + ' >>';
        if Length(OP2) >= 255 then
          OP2 := copy(OP2,1,250) + ' >>';
    //    if Length(OPP) >= 255 then
    //      OPP := copy(OPP,1,250) + ' >>';
        if Length(OPG) >= 255 then
          OPG := copy(OPG,1,250) + ' >>';
        if Length(OPGA) >= 255 then
          OPGA := copy(OPGA,1,250) + ' >>';
      end;


      // Opis - obrat, sob/oseb, storitev, cena
      PodajOpisePoObratih;


      if DnevneCene_prm then begin
        if RezDol_id=0 then
          Vrednost := dmDolocila.VrednostRezervacije(Rez, 0, 0, CurrVerzija, Valuta_id)
        else
          Vrednost := dmDolocila.VrednostRezervacije(Rez, Dol, 0, CurrVerzija, Valuta_id);
      end
      else begin
        if RezDol_id=0 then
          Vrednost := dmDolocila.PodajVrednostRezervacije(Rez, 0, 0,0,0, Valuta_id, -1)
        else
          Vrednost := dmDolocila.PodajVrednostRezervacije(Rez, Dol, 0,0,0, Valuta_id, -1);
      end;

      Naz_val := NazivValute(Valuta_id, Oznaka_val);

      Popust  := '';

      if JePopustDovoljen(RezDol_id) then
        ProcPop := DolociProcentPop_ProvPartnerja
      else
        ProcPop := 0;

      if ProcPop<>0 then begin
        Popust := FloatToStr(ProcPop) + '%';

        Vred_Dajatev := 0;
        //if dmStoritveRezervacije.DajatevZeIzbrana(Rez,Dol) then begin
          if DnevneCene_prm then begin
            if RezDol_id=0 then
              Vred_Dajatev := dmDolocila.VrednostRezervacije(Rez, 0, 4, CurrVerzija, valuta)
            else
              Vred_Dajatev := dmDolocila.VrednostRezervacije(Rez, Dol, 4, CurrVerzija, valuta);
          end
          else begin
            if RezDol_id=0 then
              Vred_Dajatev := dmDolocila.PodajVrednostRezervacije(Rez, 0, 4,0,0, valuta, -1)
            else
              Vred_Dajatev := dmDolocila.PodajVrednostRezervacije(Rez, Dol, 4,0,0, valuta, -1);
          end;
        //end
        //else
        //  Vred_Dajatev := 0;

        ZnizVrednost := Vrednost - ((Vrednost-Vred_Dajatev) * ProcPop / 100);
        {ZnizVrednost := Vrednost * (100-ProcPop)  / 100;}
      end
      else
        ZnizVrednost := Vrednost;

      if DnevneCene_prm then
        ObdelajStoritve_Dnevne
      else
        ObdelajStoritve;
      ObdelajPopuste;

  //   ObdelajVR_BB;
        Neto_VR_BB_str := '';
  //    sqlVR_BB.Close;
  //    sqlVR_BB.paramByName('RezId').AsInteger:=dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger;
  //    if RezDol_id=0 then
  //      sqlVR_BB.paramByName('DolId').AsInteger:=0
  //    else
  //      sqlVR_BB.paramByName('DolId').AsInteger:=Dol;
  //  	sqlVR_BB.paramByName('Verzija').AsString:=CurrVerzija;
  //    sqlVR_BB.Open;
  //
  //    if not (sqlVR_BB.Eof and sqlVR_BB.Bof) then begin
  //      Neto_VR_BB_str := FormatFloat('###,###,##0.00',sqlVR_BBN_VR.AsFloat);
  //    end
  //    else begin
  //      Neto_VR_BB_str := '';
  //    end;

      VrednostQR := Vrednost;
      Vrednost := Vrednost + Vrednost_dodatno;
      ZnizVrednost := ZnizVrednost + Vrednost_dodatno;


      Vrednost_str := FormatFloat('###,###,##0.00',Vrednost)+' '+Oznaka_val;
      ZnizVrednost_str := FormatFloat('###,###,##0.00',ZnizVrednost)+' '+Oznaka_val;

      if dmGlaveRezervacij.tblGlaveRezervacijZNES_AVANS.AsFloat <> 0 then
        Placati_str := FormatFloat('###,###,##0.00',dmGlaveRezervacij.tblGlaveRezervacijZNES_AVANS.AsFloat)+' '+Oznaka_val
      else
        Placati_str  := FormatFloat('###,###,##0.00',ZnizVrednost * dmGlaveRezervacij.tblGlaveRezervacijPROC_AVANS.AsInteger / 100)+' '+Oznaka_val;

      Vrednost_plus_tt_str := FormatFloat('###,###,##0.00',Vrednost+Vrednost_TT);
      ZnizVrednost_plus_tt_str := FormatFloat('###,###,##0.00',ZnizVrednost+Vrednost_TT);
      Placati_plus_tt_str  := FormatFloat('###,###,##0.00',(ZnizVrednost+Vrednost_TT) * dmGlaveRezervacij.tblGlaveRezervacijPROC_AVANS.AsInteger / 100);


      if dmGlaveRezervacij.tblGlaveRezervacijZNES_AVANS.AsFloat <> 0 then
        VredAvansa_str := FormatFloat('###,###,##0.00',dmGlaveRezervacij.tblGlaveRezervacijZNES_AVANS.AsFloat)
      else begin
        if Recepcija_prm = 'DELFIN' then
          VredAvansa_str := FormatFloat('###,###,##0.00',AvansNaDan_prm * StNocitev)
        else
          VredAvansa_str := FormatFloat('###,###,##0.00',ZnizVrednost * dmGlaveRezervacij.tblGlaveRezervacijPROC_AVANS.AsInteger / 100);
      end;


      if PrenosEuro_prm OR (VodilnaValuta_prm=SifraEuro) then begin   // preraèunaj v tolar

        if Valuta_id=SifraTolar then begin
          VrednostEUR_str := Vrednost_str;
          ZnizVrednostEUR_str := ZnizVrednost_str;
          PlacatiEUR_str  := Placati_str;

          CenaBivEUR_str := C_biv_str+' '+Oznaka_val;
          CenaTT_EUR_str := C_tt_str+' '+Oznaka_val;

          VredAvansaEUR_str := VredAvansa_str+' '+Oznaka_val;
        end
        else begin
          if Valuta_id<>SifraEuro then begin
            Tecaj := dmTecaji.VrniTec(Date,1, Valuta_id);
            if EuroAktiven_prm then begin  { euro - teèajnica }
              VrednostSIT := Vrednost / Tecaj;
              ZnizVrednostSIT := ZnizVrednost / Tecaj;
              PlacatiSIT := (ZnizVrednost * dmGlaveRezervacij.tblGlaveRezervacijPROC_AVANS.AsInteger / 100) / Tecaj;
              CenaTT := CenaTT / Tecaj;
            end
            else begin
              VrednostSIT := Vrednost * Tecaj;
              ZnizVrednostSIT := ZnizVrednost * Tecaj;
              PlacatiSIT := (ZnizVrednost * dmGlaveRezervacij.tblGlaveRezervacijPROC_AVANS.AsInteger / 100) * Tecaj;
              CenaTT := CenaTT * Tecaj;
            end;
          end
          else begin
            VrednostSIT := Vrednost;
            ZnizVrednostSIT := ZnizVrednost;
            PlacatiSIT := ZnizVrednost * dmGlaveRezervacij.tblGlaveRezervacijPROC_AVANS.AsInteger / 100;
          end;

          Tecaj := 239.64;
          OznakaEUR := 'SIT';

          if true then begin  { euro - teèajnica }
            VrednostEUR_str := FormatFloat('###,###,##0.00',VrednostSIT * Tecaj)+' '+OznakaEUR;
            ZnizVrednostEUR_str := FormatFloat('###,###,##0.00',ZnizVrednostSIT * Tecaj)+' '+OznakaEUR;
            PlacatiEUR_str  := FormatFloat('###,###,##0.00',PlacatiSIT * Tecaj)+' '+OznakaEUR;

            CenaBivEUR_str := FormatFloat('###,###,##0.00',Cena * Tecaj)+' '+OznakaEUR;
            CenaTT_EUR_str := FormatFloat('###,###,##0.00',CenaTT * Tecaj)+' '+OznakaEUR;

            if dmGlaveRezervacij.tblGlaveRezervacijZNES_AVANS.AsFloat <> 0 then
              VredAvansaEUR_str := FormatFloat('###,###,##0.00',dmGlaveRezervacij.tblGlaveRezervacijZNES_AVANS.AsFloat * Tecaj)+' '+OznakaEUR
            else
              VredAvansaEUR_str := FormatFloat('###,###,##0.00',(AvansNaDan_prm * StNocitev) * Tecaj)+' '+OznakaEUR;
          end
          else begin
            VrednostEUR_str := FormatFloat('###,###,##0.00',VrednostSIT / Tecaj)+' '+OznakaEUR;
            ZnizVrednostEUR_str := FormatFloat('###,###,##0.00',ZnizVrednostSIT / Tecaj)+' '+OznakaEUR;
            PlacatiEUR_str  := FormatFloat('###,###,##0.00',PlacatiSIT / Tecaj)+' '+OznakaEUR;

            CenaBivEUR_str := FormatFloat('###,###,##0.00',Cena / Tecaj)+' '+OznakaEUR;
            CenaTT_EUR_str := FormatFloat('###,###,##0.00',CenaTT / Tecaj)+' '+OznakaEUR;

            if dmGlaveRezervacij.tblGlaveRezervacijZNES_AVANS.AsFloat <> 0 then
              VredAvansaEUR_str := FormatFloat('###,###,##0.00',dmGlaveRezervacij.tblGlaveRezervacijZNES_AVANS.AsFloat / Tecaj)+' '+OznakaEUR
            else
              VredAvansaEUR_str := FormatFloat('###,###,##0.00',(AvansNaDan_prm * StNocitev) / Tecaj)+' '+OznakaEUR;
          end;

        end;


      end
      else begin          // preraèunaj v evro
        if Valuta_id=SifraEuro then begin
          VrednostEUR_str := Vrednost_str;
          ZnizVrednostEUR_str := ZnizVrednost_str;
          PlacatiEUR_str  := Placati_str;

          CenaBivEUR_str := C_biv_str+' '+Oznaka_val;
          CenaTT_EUR_str := C_tt_str+' '+Oznaka_val;

          VredAvansaEUR_str := VredAvansa_str+' '+Oznaka_val;
        end
        else begin
          if Valuta_id<>VodilnaValuta_prm then begin
            Tecaj := dmTecaji.VrniTec(Date,1, Valuta_id);
            if EuroAktiven_prm then begin  { euro - teèajnica }
              VrednostSIT := Vrednost / Tecaj;
              ZnizVrednostSIT := ZnizVrednost / Tecaj;
              PlacatiSIT := (ZnizVrednost * dmGlaveRezervacij.tblGlaveRezervacijPROC_AVANS.AsInteger / 100) / Tecaj;
              CenaTT := CenaTT / Tecaj;
            end
            else begin
              VrednostSIT := Vrednost * Tecaj;
              ZnizVrednostSIT := ZnizVrednost * Tecaj;
              PlacatiSIT := (ZnizVrednost * dmGlaveRezervacij.tblGlaveRezervacijPROC_AVANS.AsInteger / 100) * Tecaj;
              CenaTT := CenaTT * Tecaj;
            end;
          end
          else begin
            VrednostSIT := Vrednost;
            ZnizVrednostSIT := ZnizVrednost;
            PlacatiSIT := ZnizVrednost * dmGlaveRezervacij.tblGlaveRezervacijPROC_AVANS.AsInteger / 100;
          end;

          Tecaj := dmTecaji.VrniTec(Date,1, SifraEuro);
          OznakaEUR := dmTecaji.VrniOznakoValute(SifraEuro);

          if EuroAktiven_prm then begin  { euro - teèajnica }
            VrednostEUR_str := FormatFloat('###,###,##0.00',VrednostSIT * Tecaj)+' '+OznakaEUR;
            ZnizVrednostEUR_str := FormatFloat('###,###,##0.00',ZnizVrednostSIT * Tecaj)+' '+OznakaEUR;
            PlacatiEUR_str  := FormatFloat('###,###,##0.00',PlacatiSIT * Tecaj)+' '+OznakaEUR;

            CenaBivEUR_str := FormatFloat('###,###,##0.00',Cena * Tecaj)+' '+OznakaEUR;
            CenaTT_EUR_str := FormatFloat('###,###,##0.00',CenaTT * Tecaj)+' '+OznakaEUR;

            if dmGlaveRezervacij.tblGlaveRezervacijZNES_AVANS.AsFloat <> 0 then
              VredAvansaEUR_str := FormatFloat('###,###,##0.00',dmGlaveRezervacij.tblGlaveRezervacijZNES_AVANS.AsFloat * Tecaj)+' '+OznakaEUR
            else
              VredAvansaEUR_str := FormatFloat('###,###,##0.00',(AvansNaDan_prm * StNocitev) * Tecaj)+' '+OznakaEUR;
          end
          else begin
            VrednostEUR_str := FormatFloat('###,###,##0.00',VrednostSIT / Tecaj)+' '+OznakaEUR;
            ZnizVrednostEUR_str := FormatFloat('###,###,##0.00',ZnizVrednostSIT / Tecaj)+' '+OznakaEUR;
            PlacatiEUR_str  := FormatFloat('###,###,##0.00',PlacatiSIT / Tecaj)+' '+OznakaEUR;

            CenaBivEUR_str := FormatFloat('###,###,##0.00',Cena / Tecaj)+' '+OznakaEUR;
            CenaTT_EUR_str := FormatFloat('###,###,##0.00',CenaTT / Tecaj)+' '+OznakaEUR;

            if dmGlaveRezervacij.tblGlaveRezervacijZNES_AVANS.AsFloat <> 0 then
              VredAvansaEUR_str := FormatFloat('###,###,##0.00',dmGlaveRezervacij.tblGlaveRezervacijZNES_AVANS.AsFloat / Tecaj)+' '+OznakaEUR
            else
              VredAvansaEUR_str := FormatFloat('###,###,##0.00',(AvansNaDan_prm * StNocitev) / Tecaj)+' '+OznakaEUR;
          end;

        end;
      end;



      with dmGlaveRezervacij do
        begin
          if tblGlaveRezervacijZZZS_ZDRAV.AsString = 'N' then
            ZZZSZdrav := 'nadomestno'
          else if tblGlaveRezervacijZZZS_ZDRAV.AsString = 'D' then
            ZZZSZdrav := 'nadaljevanje'
          else if tblGlaveRezervacijZZZS_ZDRAV.AsString = 'A' then
            ZZZSZdrav := 'ambulantno'
          else if tblGlaveRezervacijZZZS_ZDRAV.AsString = 'Z' then
            ZZZSZdrav := 'VVI'
          else
            ZZZSZdrav := '';

          if tblGlaveRezervacijSTAT_ZDRAV.AsString = 'A' then
            Zdrav := 'ambulantno'
          else if tblGlaveRezervacijSTAT_ZDRAV.AsString = 'S' then
            Zdrav := 'stacionarno'
          else if tblGlaveRezervacijSTAT_ZDRAV.AsString = 'Z' then
            Zdrav := 'zdraviliško'
          else
            Zdrav := '';

          if tblGlaveRezervacijPARTICIPAC.AsString = 'P' then
            Part := 'participacijo'
          else if tblGlaveRezervacijPARTICIPAC.AsString = 'H' then
            Part := 'hot.del in participacijo'
          else
            Part := '';

          Naslov_ulica := tblGlaveRezervacijNAS_ULICA.AsString;
          Naslov_posta := tblGlaveRezervacijPOSTA_ID.AsString+' '+tblGlaveRezervacijNAS_POSTA.AsString;

          if tblGlaveRezervacijPARTNER_ID.AsInteger>0 then
          begin
            Naziv_Partnerja := NazivPartnerja(tblGlaveRezervacijPARTNER_ID.AsInteger);
            PartnerID := tblGlaveRezervacijPARTNER_ID.AsInteger;
            if (tblGlaveRezervacijNAR_PARTNER_ID.AsInteger<>0) AND
               (tblGlaveRezervacijNAR_PARTNER_ID.AsInteger<>tblGlaveRezervacijPARTNER_ID.AsInteger)  then begin
              if PodatkiPartnerja(dmGlaveRezervacij.tblGlaveRezervacijNAR_PARTNER_ID.AsInteger, Naz,Ulic,Post) then begin
                Naziv_Partnerja := Naz;
                PartnerID := tblGlaveRezervacijNAR_PARTNER_ID.AsInteger;
                if (Ulic<>'') and (Post<>'') then begin
                  Naslov_ulica := Ulic;
                  Naslov_posta := Post;
                end;
              end;
            end;

          end
          else
          begin
            Naziv_Partnerja := '';
            PartnerID := 0;
          end;

          PartnerDavcnaSt := '';
          if PartnerID > 0 then
          begin
            dmSQL.Query('SELECT DAVCNAST, NAS_ULICA, POSTA_ID, NAZIVPOSTA, DRZAVA.NAZIV AS NAZIVDRZAVA FROM PARTNER ' +
                        'LEFT JOIN DRZAVA ON PARTNER.DRZAVA_ID = DRZAVA.DRZAVA_ID ' +
                        'WHERE PARTNER_ID = ' + IntToStr(PartnerID) , 'dbRecepc');
            if not dmSQL.Prazno then
            begin
              PartnerDavcnaSt := dmSQL.SQL.FieldByName('DAVCNAST').AsString;
              PartnerUlica := dmSQL.SQL.FieldByName('NAS_ULICA').AsString;
              PartnerPosta := dmSQL.SQL.FieldByName('POSTA_ID').AsString + ' ' + dmSQL.SQL.FieldByName('NAZIVPOSTA').AsString;
              PartnerDrzava := dmSQL.SQL.FieldByName('NAZIVDRZAVA').AsString;
            end;
          end;

          // Podatki o plaèniku
          PlacnikID := 0;
          PlacnikNaziv := '';
          PlacnikDavcnaSt := '';
          PlacnikUlica := '';
          PlacnikPosta := '';
          PlacnikDrzava := '';

          if pPlacnikID > 0  // Skozi parameter
            then PlacnikID := pPlacnikID
          else if (pPlacnikID = -1) and (tblGlaveRezervacijNAR_PARTNER_ID.AsInteger > 0)   // Stari naèin
            then PlacnikID := tblGlaveRezervacijNAR_PARTNER_ID.AsInteger;

          //if tblGlaveRezervacijNAR_PARTNER_ID.AsInteger > 0 then
          if PlacnikID > 0 then
          begin
  //          PlacnikID := tblGlaveRezervacijNAR_PARTNER_ID.AsInteger;
            PlacnikNaziv := NazivPartnerja(PlacnikID);
            dmSQL.Query('SELECT DAVCNAST, NAS_ULICA, POSTA_ID, NAZIVPOSTA, DRZAVA.NAZIV AS NAZIVDRZAVA FROM PARTNER ' +
                        'LEFT JOIN DRZAVA ON PARTNER.DRZAVA_ID = DRZAVA.DRZAVA_ID ' +
                        'WHERE PARTNER_ID = ' + IntToStr(PlacnikID) , 'dbRecepc');
            if not dmSQL.Prazno then
            begin
              PlacnikDavcnaSt := dmSQL.SQL.FieldByName('DAVCNAST').AsString;
              PlacnikUlica := dmSQL.SQL.FieldByName('NAS_ULICA').AsString;
              PlacnikPosta := dmSQL.SQL.FieldByName('POSTA_ID').AsString + ' ' + dmSQL.SQL.FieldByName('NAZIVPOSTA').AsString;
              PlacnikDrzava := dmSQL.SQL.FieldByName('NAZIVDRZAVA').AsString;

              // Ker smo podali plaènika -> Plaènik sedaj postane partner
              if pPlacnikID > 0 then
              begin
                PartnerID := PlacnikID;
                Naziv_Partnerja := PlacnikNaziv;
                PartnerDavcnaSt := PlacnikDavcnaSt;
                PartnerUlica := PlacnikUlica;
                PartnerPosta := PlacnikPosta;
                PartnerDrzava := PlacnikDrzava;
              end;
            end;
          end;


          Ura_prih := '';
          Ura_odh := '';
          try
            dmSQL.Query('select NAZIV,TEL,FAX,SKLIC,OPOMBA,KNJIG_SIFRA from STR_MESTO '+
                        'where STR_MESTO_ID='+IntToStr(tblDolocilaOBRAT_ID.AsInteger), 'dbRecepc');
            if not dmSQL.Prazno then
              NO := dmSQL.SQL.FieldByName('NAZIV').AsString;
              if dmSQL.SQL.FieldByName('KNJIG_SIFRA').AsString <> '' then
                SM_sklic := dmSQL.SQL.FieldByName('KNJIG_SIFRA').AsString
              else
                SM_sklic := IntToStr(tblDolocilaOBRAT_ID.AsInteger);

              TelObr := 'Tel.:' +Trim(dmSQL.SQL.FieldByName('TEL').AsString);
              if (Recepcija_prm<>'PALACE') AND (dmSQL.SQL.FieldByName('FAX').AsString <> '') then
                TelObr := TelObr + ',  Fax:'+Trim(dmSQL.SQL.FieldByName('FAX').AsString);

              if dmSQL.SQL.FieldByName('SKLIC').AsString <> '' then begin
                Ura_prih := dmSQL.SQL.FieldByName('SKLIC').AsString;
                Ura_odh  := dmSQL.SQL.FieldByName('OPOMBA').AsString;
              end;
          except
            NO := NazivObrata(tblDolocilaOBRAT_ID.AsInteger);
            SM_sklic := IntToStr(tblDolocilaOBRAT_ID.AsInteger);
            TelObr := '';
          end;
          PodajTujeNaziveStoritve(Firma_id,JS,94,tblDolocilaOBRAT_ID.AsInteger, Naz_rac,Naz_rez);
          if Naz_rez<>'' then
            NO := Naz_rez
          else if Naz_rac<>'' then
            NO := Naz_rac;


    //      DanD := DolociDanD(tblDolocilaDATUM_ZAC.AsDateTime);
    //      DanD := tblGlaveRezervacijDAT_OPCIJA.AsDateTime;
          if tblGlaveRezervacij['DAT_OPCIJA']<>Null then
            DanD := FormatDateTime('dd.mm.yyyy',tblGlaveRezervacijDAT_OPCIJA.AsDateTime)
          else
            DanD := '';

          SM := '';
          NazivKat := '';
          try
            dmSQL.Query('select STROSKOVNO_MESTO, NAZIV from KATEGORIJA '+
                        'where KATEGORIJA_ID='+IntToStr(Kategorija), 'dbRecepc');
            if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('STROSKOVNO_MESTO').AsInteger<>0) then
              SM := IntToStr(dmSQL.SQL.FieldByName('STROSKOVNO_MESTO').AsInteger)
            else
              SM := IntToStr(tblDolocilaOBRAT_ID.AsInteger);

            NazivKat := dmSQL.SQL.FieldByName('NAZIV').AsString;
          except
            SM := IntToStr(tblDolocilaOBRAT_ID.AsInteger);
          end;


          Placilo := '';
          PlaciloPlus := '';
          PlaciloMinus := '';
          VrPlac := 0;
          VrPlac_Plus := 0;
          VrPlac_Minus := 0;


          dmSQL1:=TdmSql.Create(nil);

          try
            dmSQL1.Query(KonvertSQL.Prevedi_SQL(
                        'select RACUNI_PLACILA.TIP_PLACILO_ID, PLACILO.TIP_PLACILO, '+
                               'sum(RACUNI_PLACILA.DEVIZNI_ZNESEK) ZNESEK, '+
                               'sum(decode(SIGN(RACUNI_PLACILA.DEVIZNI_ZNESEK),1,RACUNI_PLACILA.DEVIZNI_ZNESEK,0)) ZNESEK_PLUS, '+
                               'sum(decode(SIGN(RACUNI_PLACILA.DEVIZNI_ZNESEK),-1,RACUNI_PLACILA.DEVIZNI_ZNESEK,0)) ZNESEK_MINUS, '+
                               'VALUTA.OZNAKA '+
                        'from RACUNI_PLACILA, VALUTA, PLACILO '+
                        'where RACUNI_PLACILA.VALUTA_ID = VALUTA.VALUTA_ID '+
                         ' and RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
                         ' and RACUNI_PLACILA.STATUS <> 3 '+
                         ' and RACUNI_PLACILA.RACUN_ID = 0 '+
                         ' and RACUNI_PLACILA.REZERVACIJA_ID='+IntToStr(tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
                        ' group by RACUNI_PLACILA.TIP_PLACILO_ID, PLACILO.TIP_PLACILO, VALUTA.OZNAKA'), 'dbRecepc');

            while not dmSQL1.SQL.EOF do begin

              PodajTujeNaziveStoritve(Firma_id,JS,Placila,dmSQL1.SQL.FieldByName('TIP_PLACILO_ID').AsInteger, Naz_rac,Naz_rez);
              NazivPlaci := dmSQL1.SQL.FieldByName('TIP_PLACILO').AsString;
              if Naz_rez<>'' then
                NazivPlaci := Naz_rez
              else if Naz_rac<>'' then
                NazivPlaci := Naz_rac;


              if dmSQL1.SQL.FieldByName('ZNESEK').AsFloat <> 0 then begin

                VrPlac := VrPlac + dmSQL1.SQL.FieldByName('ZNESEK').AsFloat;

                if Placilo <> '' then
                  Placilo := Placilo + ', ';

                Placilo := Placilo + NazivPlaci +
                                     ' ' + FormatFloat('###,###,##0.00',dmSQL1.SQL.FieldByName('ZNESEK').AsFloat) +
                                     ' ' + dmSQL1.SQL.FieldByName('OZNAKA').AsString;
              end;

              if dmSQL1.SQL.FieldByName('ZNESEK_PLUS').AsFloat <> 0 then begin

                VrPlac_Plus := VrPlac_Plus + dmSQL1.SQL.FieldByName('ZNESEK_PLUS').AsFloat;

                if PlaciloPlus <> '' then
                  PlaciloPlus := PlaciloPlus + ', ';

                PlaciloPlus := PlaciloPlus + NazivPlaci +
                                       ' ' + FormatFloat('###,###,##0.00',dmSQL1.SQL.FieldByName('ZNESEK_PLUS').AsFloat) +
                                       ' ' + dmSQL1.SQL.FieldByName('OZNAKA').AsString;
              end;

              if dmSQL1.SQL.FieldByName('ZNESEK_MINUS').AsFloat <> 0 then begin

                VrPlac_Minus := VrPlac_Minus + dmSQL1.SQL.FieldByName('ZNESEK_MINUS').AsFloat;

                if PlaciloMinus <> '' then
                  PlaciloMinus := PlaciloMinus + ', ';

                PlaciloMinus := PlaciloMinus + NazivPlaci +
                                         ' ' + FormatFloat('###,###,##0.00',dmSQL1.SQL.FieldByName('ZNESEK_MINUS').AsFloat) +
                                         ' ' + dmSQL1.SQL.FieldByName('OZNAKA').AsString;
              end;

              dmSQL1.SQL.Next;
            end;

           // Znižana vrednost ( = Vrednost - popust ) + Vrednost TT - vrednost avansov ( VrPlac )
            ZnizVrednost_plus_tt_Avans_str := FormatFloat('###,###,##0.00',ZnizVrednost+Vrednost_TT - VrPlac );


            dmSQL.Query('select TARIFA_ID, NAZIV, DAVEK_PROC from TARIFA where TARIFA_ID = '+IntToStr(TarifaNocitev_prm), 'dbRecepc');

            VrPlac_Neto := VrPlac * 100 / (100 + dmSQL.SQL.FieldByName('DAVEK_PROC').AsFloat);
            VrPlac_Plus_Neto := VrPlac_Plus * 100 / (100 + dmSQL.SQL.FieldByName('DAVEK_PROC').AsFloat);
            VrPlac_Minus_Neto := VrPlac_Minus * 100 / (100 + dmSQL.SQL.FieldByName('DAVEK_PROC').AsFloat);

            VrPlac_DDV := VrPlac - VrPlac_Neto;
            VrPlac_Plus_DDV := VrPlac_Plus - VrPlac_Plus_Neto;
            VrPlac_Minus_DDV := VrPlac_Minus - VrPlac_Minus_Neto;

            ProcentTarife := dmSQL.SQL.FieldByName('DAVEK_PROC').AsFloat;
            NazivTarife := dmSQL.SQL.FieldByName('NAZIV').AsString;
            PodajTujeNaziveStoritve(Firma_id,JS,Tarife,dmSQL.SQL.FieldByName('TARIFA_ID').AsInteger, Naz_rac,Naz_rez);
            if Naz_rez<>'' then
              NazivTarife := Naz_rez
            else if Naz_rac<>'' then
              NazivTarife := Naz_rac;

          except

          end;
          dmSQL1.Free;
          dmSQL1:=Nil;

          if tblGlaveRezervacijSTEVILO_DNI.AsString='' then
            StDni := IntToStr(Trunc(tblDolocilaDATUM_KON.AsDateTime - tblDolocilaDATUM_ZAC.AsDateTime))
          else
            StDni := tblGlaveRezervacijSTEVILO_DNI.AsString;

          // Naredi zamenjavo storitev v HTML
          if htmlStoritve_templateFrom <> '' then
          begin
            // Sortiranje liste po ObratID in VrstaStoritve
            TStoritveList.Sort(TComparer<TStoritve>.Construct(function(const L, R: TStoritve): Integer
                                                              begin
                                                                Result := CompareValue(L.ObratID, R.ObratID);
                                                                if Result = 0 then
                                                                  Result := CompareValue(L.VrstaStoritve, R.VrstaStoritve);
                                                                if Result = 0 then
                                                                  Result := CompareValue(L.DatumOd, R.DatumOd);
                                                              end)
            );
            lastGroupByObratID := 0;
            for c := 0 to TStoritveList.Count - 1 do
            begin

              templ := templ_empty;
              tempo_empty := htmlStoritve_groupby_templateFrom;

              // Èe imamo grupiranje po obratih delamo zamenjavo
              if (TStoritveList[c].ObratID > 0) and (htmlStoritve_groupby_templateFrom <> '') and (lastGroupByObratID <> TStoritveList[c].ObratID) then
              begin

                lastGroupByObratID := TStoritveList[c].ObratID;

                StrFunc.ReplaceWide(tempo_empty,'<!--ROS_HIS_REZERVACIJE_GROUPBY_OBRAT_HEADER_START-->', '', false);
                StrFunc.ReplaceWide(tempo_empty,'<!--ROS_HIS_REZERVACIJE_GROUPBY_OBRAT_HEADER_END-->', '', false);

                StrFunc.ReplaceWide(tempo_empty,'$$OBRAT_ID$$', IntToStr(TStoritveList[c].ObratID), false);
                if AnsiPos('$$NAZIV_OBRATA$$', tempo_empty) > 0 then
                begin
                  PodajTujeNaziveStoritve(0, //Firma_id,
                                          JS,
                                          94,
                                          TStoritveList[c].ObratID,
                                          Naz_rac,
                                          Naz_rez);
                  // Zaradi save jemljem samo prevod iz raèuna!!!
                  if Naz_rac <> ''
                    then StrFunc.ReplaceWide(tempo_empty,'$$NAZIV_OBRATA$$', Naz_rac, false)
                  else
                  begin
                    dmSQL.Query('SELECT NAZIV FROM STR_MESTO WHERE STR_MESTO_ID = ' + IntToStr(TStoritveList[c].ObratID), 'dbRecepc');
                    if not dmSQL.Prazno then Naz_rac := dmSQL.SQL.Fields[0].AsString;
                    StrFunc.ReplaceWide(tempo_empty,'$$NAZIV_OBRATA$$', Naz_rac, false);
                  end;
                end;

                StrFunc.ReplaceWide(templ, htmlStoritve_groupby_templateFrom, tempo_empty, false);
  //                  end else StrFunc.ReplaceWide(templ, htmlStoritve_groupby_templateFrom, '', false);
  //                end else StrFunc.ReplaceWide(templ, htmlStoritve_groupby_templateFrom, '', false);

              end else
              begin
                // Èišèenje glave
                StrFunc.ReplaceWide(templ, htmlStoritve_groupby_templateFrom, '',false);
              end;

              StrFunc.ReplaceWide(templ,'$$STORITEV$$', TStoritveList[c].Naziv, false);

              if TStoritveList[c].DatumOd <> TStoritveList[c].DatumDo then
                tempStr := FormatDateTime('dd.mm.yyyy', TStoritveList[c].DatumOd) + ' - ' + FormatDateTime('dd.mm.yyyy',TStoritveList[c].DatumDo)
              else
                tempStr := FormatDateTime('dd.mm.yyyy',TStoritveList[c].DatumOd);

              StrFunc.ReplaceWide(templ,'$$DATUM$$',    tempStr,false);

              StrFunc.ReplaceWide(templ,'$$DNI$$',      IntToStr(TStoritveList[c].StDni), false);
              StrFunc.ReplaceWide(templ,'$$KOLICINA$$', IntToStr(TStoritveList[c].Kolicina), false);

              if TStoritveList[c].Popust <> 0
                then tempStr := FormatFloat('##,###,##0', TStoritveList[c].Popust)+'%'
                else tempStr := '';
              StrFunc.ReplaceWide(templ,'$$POPUST$$',   tempStr,false);

              StrFunc.ReplaceWide(templ,'$$CENA$$',     FormatFloat('##,###,##0.00', TStoritveList[c].Cena),false);
              StrFunc.ReplaceWide(templ,'$$VREDBREZDDV$$', FormatFloat('##,###,##0.00', (TStoritveList[c].Vrednost * 100 / (100 + TStoritveList[c].TarifaProc))),false);
              StrFunc.ReplaceWide(templ,'$$VREDNOST$$', FormatFloat('##,###,##0.00', TStoritveList[c].Vrednost),false);

              if TStoritveList[c].TarifaID <> 0 then begin
                StrFunc.ReplaceWide(templ,'$$TARIFA$$',   FormatFloat('##,###,##0.00', TStoritveList[c].TarifaProc),false);
                StrFunc.ReplaceWide(templ,'$$DDV$$',      FormatFloat('##,###,##0.00', TStoritveList[c].Vrednost - (TStoritveList[c].Vrednost * 100 / (100 + TStoritveList[c].TarifaProc))), false);
              end
              else begin
                StrFunc.ReplaceWide(templ,'$$TARIFA$$',   FormatFloat('##,###,##0.00', 0),false);
                StrFunc.ReplaceWide(templ,'$$DDV$$',      FormatFloat('##,###,##0.00', TStoritveList[c].Vrednost),false);
              end;

              htmlStoritve_templateTo := htmlStoritve_templateTo + templ;

            end;

            StrFunc.ReplaceWide(pHtml, htmlStoritve_templateFrom, htmlStoritve_templateTo, False);
          end;

          Obdelaj_CRM;
          OpisPaketa_Destinacije;

//  		    DolociPoljaPoloznice;
//          DolociPoljaPoloznice(f, False);

          QRkoda_HTML := '';
          QRkoda_DOC := nil;

          // Za pTipIzdelave > 0 klièemo servis samo, èe predloga vsebuje $$231
          // (èe je prisoten $$231{##XX}, se bo poklical kasneje z custom zneskom)
          QRkoda_HTML := '';
          QRkoda_DOC := nil;
          if (pTipIzdelave = 0) or ((Pos(WideString('$$231'), pHtml) > 0) and (QRplaciloKoda = ''))
            then DolociPoljaPoloznice(f, False);

          RezervGUID := tblGlaveRezervacijRGUID.AsString;

          if (svcURL_rez_prm <> '') and (RezervGUID <> '') then
          begin
  //        https://nekaj.neka-domena.si/rezervacija.html?r=RGUID-IZ-TABELE-REZERVACIJA
            //Online_placilo := svcURL_rez_prm + tblGlaveRezervacijRGUID.AsString
            PodajTujeNaziveInOpis(Firma_id,JS,68,Destinac_id, Naz_rez, Online_placilo);
            if Online_placilo <> '' then
            begin
              StrFunc.ReplaceWide(Online_placilo,'$$245', svcURL_rez_prm, False);  // URL do servisa za online plaèilo
              StrFunc.ReplaceWide(Online_placilo,'$$246', RezervGUID, False);      // Rezervacija GUID
            end;
          end
          else
            Online_placilo := '';
        end;

        HtmlParametri := VarArrayOf([(*0*) dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString,
                         Naslov_ulica, // tblGlaveRezervacijNAS_ULICA.AsString,
                         Naslov_posta, // tblGlaveRezervacijPOSTA_ID.AsString+' '+tblGlaveRezervacijNAS_POSTA.AsString,
                         Nag,
                         FormatDateTime('dd.mm.yyyy',Date),
                         IntToStr(Rez){+'-'+IntToStr(Dol)},
                         TP,
                         NO,
                         bivaOdMin,
                         bivaDoMax,
  //                       FormatDateTime('dd.mm.yyyy',tblDolocilaDATUM_ZAC.AsDateTime),
  //                       FormatDateTime('dd.mm.yyyy',tblDolocilaDATUM_KON.AsDateTime),
                         (*10*) NS,
                         Trim(C_biv_str),
                         Trim(C_tt_str),
                         OP1,
                         Drzava,
                         SM,
                         IntToStr(Rez),
                         DanD,
                         dmGlaveRezervacij.tblGlaveRezervacijTEL.AsString,
                         dmGlaveRezervacij.tblGlaveRezervacijFAX.AsString,
                         (*20*) dmGlaveRezervacij.tblGlaveRezervacijEMAIL.AsString,
                         GoGa,
                         Naziv_Partnerja,
                         StDni,
                         Zdrav,Part,
                         OpisStor,OpisBiv,IntToStr(StOseb),Z_obr,K_obr,
                         Popust,Placilo,
                         Naziv_OS,
                         dmGlaveRezervacij.tblGlaveRezervacijNAS_ZNAK.AsString,
                         OpisPrograma,
                         (*30*) IntToStr(OsebaID),
                         FormatDateTime('ddmmyyyy',DatumRez),
                         TelObr,
                         Trim(Vrednost_str),
                         IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPROC_AVANS.AsInteger),
                         Trim(Placati_str),                   // ##42	--	vrednost akontacije
                         FormatDateTime('dd.mm.yyyy',dmGlaveRezervacij.tblGlaveRezervacijDAT_ZDRAVNIK.AsDateTime),
                         FormatDateTime('h:nn',dmGlaveRezervacij.tblGlaveRezervacijDAT_ZDRAVNIK.AsDateTime),
                         Gosti,
                         Trim(ZnizVrednost_str),
                         (*40*) Oddelek_OS,
                         Tel_OS,
                         Fax_OS,
                         Email_OS,
                         Ura_prih,
                         Ura_odh,
                         Trim(VrednostEUR_str),
                         Trim(ZnizVrednostEUR_str),
                         Trim(PlacatiEUR_str),
                         Trim(CenaTT_EUR_str),
                         (*50*) VredAvansa_str,                     // ##57	--	vrednost avansa: vrednost ali '10' * št.oseb * št.dni   (10 --> parameter VREDNOS AVANSA NA DAN)
                         OP2,
                         Postrezba,
                         PlaciloPlus,
                         PlaciloMinus,
                         CenaBivEUR_str,
                         VredAvansaEUR_str,
                         Z_obr_opis,
                         K_obr_opis,
                         (*59*)  PopustiRez[1].naziv, PopustiRez[1].proc_s, PopustiRez[1].znes,
                         PopustiRez[2].naziv, PopustiRez[2].proc_s, PopustiRez[2].znes,
                         PopustiRez[3].naziv, PopustiRez[3].proc_s, PopustiRez[3].znes,
                         PopustiRez[4].naziv, PopustiRez[4].proc_s, PopustiRez[4].znes,
                         StorRez[1].naziv, StorRez[1].kolic, StorRez[1].cena, StorRez[1].znes,
                         StorRez[2].naziv, StorRez[2].kolic, StorRez[2].cena, StorRez[2].znes,
                         StorRez[3].naziv, StorRez[3].kolic, StorRez[3].cena, StorRez[3].znes,
                         StorRez[4].naziv, StorRez[4].kolic, StorRez[4].cena, StorRez[4].znes,
                         Trim(Vrednost_plus_tt_str),
                         Trim(ZnizVrednost_plus_tt_str),
                         Trim(Placati_plus_tt_str),                 //  ##96	--	vrednost akontacije z dadano takso
                         Oznaka_val,
                         StorRez[5].naziv, StorRez[5].kolic, StorRez[5].cena, StorRez[5].znes,
                         StorRez[6].naziv, StorRez[6].kolic, StorRez[6].cena, StorRez[6].znes,
                         StorRez[7].naziv, StorRez[7].kolic, StorRez[7].cena, StorRez[7].znes,
                         StorRez[8].naziv, StorRez[8].kolic, StorRez[8].cena, StorRez[8].znes,
                         OPW,
                         dmGlaveRezervacij.tblGlaveRezervacijAMBULANTA.AsString,  // 115
                         StorRez[9].naziv,  StorRez[9].kolic,  StorRez[9].cena,  StorRez[9].znes,
                         StorRez[10].naziv, StorRez[10].kolic, StorRez[10].cena, StorRez[10].znes,
                         StorRez[11].naziv, StorRez[11].kolic, StorRez[11].cena, StorRez[11].znes,
                         StorRez[12].naziv, StorRez[12].kolic, StorRez[12].cena, StorRez[12].znes,
                         StorRez[13].naziv, StorRez[13].kolic, StorRez[13].cena, StorRez[13].znes,
                         StorRez[14].naziv, StorRez[14].kolic, StorRez[14].cena, StorRez[14].znes,
                         StorRez[15].naziv, StorRez[15].kolic, StorRez[15].cena, StorRez[15].znes,
                         OPG,
                         IntToStr(Pogodb),
                         Naziv_Nosilec,
                         OPP,
                         OpisObrati,
                         OpisOsebe_obr,
                         OpisCene_obr,  //150
                         StorRez[1].stdni,  StorRez[2].stdni,  StorRez[3].stdni,  StorRez[4].stdni,
                         StorRez[5].stdni,  StorRez[6].stdni,  StorRez[7].stdni,  StorRez[8].stdni,
                         StorRez[9].stdni,  StorRez[10].stdni, StorRez[11].stdni, StorRez[12].stdni,
                         StorRez[13].stdni, StorRez[14].stdni, StorRez[15].stdni,
                         Destinac, //166
                         CRM_Gost_id,
                         CRM_Nivo,
                         CRM_Stanje,
                         CRM_tekst,
                         Cenik_tekst,
                         Destinac_tekst,
                         KontaktObr_tekst,
                         Obrat_tekst,
                         StOdrasli,
                         StOtrok,
                         Cenik_naziv,
                         OpombeObr_tekst,
                         SM_sklic,
                         FormatFloat('###,###,##0.00',VrPlac),
                         FormatFloat('###,###,##0.00',VrPlac_Neto),
                         FormatFloat('###,###,##0.00',VrPlac_DDV),
                         FormatFloat('###,###,##0.00',VrPlac_Plus),
                         FormatFloat('###,###,##0.00',VrPlac_Plus_Neto),
                         FormatFloat('###,###,##0.00',VrPlac_Plus_DDV),
                         FormatFloat('###,###,##0.00',VrPlac_Minus),
                         FormatFloat('###,###,##0.00',VrPlac_Minus_Neto),
                         FormatFloat('###,###,##0.00',VrPlac_Minus_DDV),
                         NazivTarife,
                         FormatFloat('###,###,##0.00',ProcentTarife),
                         NazivKat,
                         Ponudba_tekst,
                         Referenca,
                         IntToStr(StSob),
                         ZZZSZdrav,
                         Storitev_tekst,
                         StorRez[16].naziv, StorRez[16].kolic, StorRez[16].cena, StorRez[16].znes, StorRez[16].stdni,
                         StorRez[17].naziv, StorRez[17].kolic, StorRez[17].cena, StorRez[17].znes, StorRez[17].stdni,
                         StorRez[18].naziv, StorRez[18].kolic, StorRez[18].cena, StorRez[18].znes, StorRez[18].stdni,
                         StorRez[19].naziv, StorRez[19].kolic, StorRez[19].cena, StorRez[19].znes, StorRez[19].stdni,
                         StorRez[20].naziv, StorRez[20].kolic, StorRez[20].cena, StorRez[20].znes, StorRez[20].stdni,
                         ZnizVrednost_plus_tt_Avans_str,
                         Destinac_1_tekst,
                         Destinac_2_tekst,
                         Neto_VR_BB_str,
                         Destinac_3_tekst,
                         Destinac_4_tekst,
                         Destinac_5_tekst,
                         Destinac_6_tekst,
                         OpisHTML_ponudbe,
                         QRkoda_HTML,
                         OpombeObr2_tekst,
              { $$233 }  Online_placilo,
                         Verzija_oznaka,
                         Verzija_sklic,
                         CRM_BrisiTekst,
                         CRM_BrisiDatum_str,
                         CRM_BrisiStanje_str,
                         OpisHTML_ponudbe_2,
                         OPGA,
                         OP_TIPP7,
                         OP_TIPP8,
              { $$243 }  PartnerID,
              { $$244 }  PartnerDavcnaSt,
              { $$245 }  svcURL_rez_prm,
              { $$246 }  RezervGUID,
              { $$247 }  SklicRezervacijaSufix,
              { $$248 }  PartnerUlica,
              { $$249 }  PartnerPosta,
              { $$250 }  PartnerDrzava,
              { $$251 }  PlacnikNaziv,
              { $$252 }  IfThen(PlacnikID = 0, '', IntToStr(PlacnikID)),  //IfThen da ne izpisuje nièle èe ni plaènika
              { $$253 }  PlacnikDavcnaSt,
              { $$254 }  PlacnikUlica,
              { $$255 }  PlacnikPosta,
              { $$256 }  PlacnikDrzava
                         ]);

      // Imamo željeno kodo plaèila za QR kodo
      if QRplaciloKoda <> '' then
      begin
        tempStr := QRplaciloKoda;
        if (tempStr.StartsWith('##') or tempStr.StartsWith('$$')) and
           TryStrToInt(tempStr.Substring(2), idx) then
        begin
          Dec(idx); // 1-based oznaka -> 0-based indeks v HtmlParametri
          if (idx >= VarArrayLowBound(HtmlParametri, 1)) and
             (idx <= VarArrayHighBound(HtmlParametri, 1)) then
          begin
            tempZnes := Trim(VarToStr(HtmlParametri[idx]));
            // Odstranimo loèilo tisoèic in presledke (npr. '1.234,50 EUR' -> '1234,50EUR')
            tempZnes := StringReplace(tempZnes, FormatSettings.ThousandSeparator, '', [rfReplaceAll]);
            tempZnes := StringReplace(tempZnes, ' ', '', [rfReplaceAll]);
            // Izlušèimo vodilno število (brez morebitne oznake valute na koncu)
            m := TRegEx.Match(tempZnes, '^-?\d+(?:' + TRegEx.Escape(FormatSettings.DecimalSeparator) + '\d+)?');
            if m.Success and TryStrToFloat(m.Value, f) then
            begin
              DolociPoljaPoloznice(f, True);
              HtmlParametri[230] := QRkoda_HTML;
            end;
          end;
        end;

        // Oznako $$231{...} vedno zamenjamo z $$231, da se izriše vsaj privzeta QR koda
        StrFunc.ReplaceWide(pHtml, '$$231{' + tempStr + '}', '$$231', false);

      end;

    finally
      TStoritveList.Free;
    end;
  end;

  procedure PosljiWord(var ImeDok:string);
  var
    tipDok: string;
    OpisPonudbe,OpisPonudbe_2, QRkoda : Variant;
  begin
    if (pTipIzdelave = 2) {Predloga emaila} or (pTipIzdelave = 1) {Predloga dokumenta}
      then tipDok := '.HTML'
      else tipDok := UpperCase(ExtractFileExt(Template));
    // Opis ponudbe se za Word ali HTML razlikuje. Za HTML  so podatki v html tabeli, za Word pa v veèdimenzonalnem polju
    if (tipDok = '.HTM') OR (tipDok = '.HTML') OR (tipDok = '.RTF'){OR mail}
      then begin
        OpisPonudbe := OpisHTML_ponudbe;
        OpisPonudbe_2 := OpisHTML_ponudbe_2;
        QRkoda := QRkoda_HTML;
      end
      else begin
        OpisPonudbe := OpisWord_ponudbe;
        OpisPonudbe_2 := OpisWord_ponudbe;
        QRkoda := QRkoda_DOC;
      end;
    if (tipDok = '.RTF') then QRkoda := QRkoda_DOC;  //RTF QR koda
    RecpWord.TipIzdelave := pTipIzdelave;
    RecpWord.HtmlString := pHtml;

    with dmGlaveRezervacij do
      begin
        if Seznam OR (Mail AND (EmailTipDokumenta_prm='PDF')) then { direktno printanje seznama }
          RecpWord.PrintajDokument(Template,Dokument,Mail, HtmlParametri,
//           VarArrayOf([(*0*) tblGlaveRezervacijNAZIV_OSEBA.AsString,
//                       Naslov_ulica, // tblGlaveRezervacijNAS_ULICA.AsString,
//                       Naslov_posta, // tblGlaveRezervacijPOSTA_ID.AsString+' '+tblGlaveRezervacijNAS_POSTA.AsString,
//                       Nag,
//                       FormatDateTime('dd.mm.yyyy',Date),
//                       IntToStr(Rez){+'-'+IntToStr(Dol)},
//                       TP,
//                       NO,
//                       bivaOdMin,
//                       bivaDoMax,
////                       FormatDateTime('dd.mm.yyyy',tblDolocilaDATUM_ZAC.AsDateTime),
////                       FormatDateTime('dd.mm.yyyy',tblDolocilaDATUM_KON.AsDateTime),
//                       (*10*) NS,
//                       Trim(C_biv_str),
//                       Trim(C_tt_str),
//                       OP1,
//                       Drzava,
//                       SM,
//                       IntToStr(Rez),
//                       DanD,
//                       tblGlaveRezervacijTEL.AsString,
//                       tblGlaveRezervacijFAX.AsString,
//                       (*20*) tblGlaveRezervacijEMAIL.AsString,
//                       GoGa,
//                       Naziv_Partnerja,
//                       StDni,
//                       Zdrav,Part,
//                       OpisStor,OpisBiv,IntToStr(StOseb),Z_obr,K_obr,
//                       Popust,Placilo,
//                       Naziv_OS,
//                       tblGlaveRezervacijNAS_ZNAK.AsString,
//                       OpisPrograma,
//                       (*30*) IntToStr(OsebaID),
//                       FormatDateTime('ddmmyyyy',DatumRez),
//                       TelObr,
//                       Trim(Vrednost_str),
//                       IntToStr(tblGlaveRezervacijPROC_AVANS.AsInteger),
//                       Trim(Placati_str),                   // ##42	--	vrednost akontacije
//                       FormatDateTime('dd.mm.yyyy',tblGlaveRezervacijDAT_ZDRAVNIK.AsDateTime),
//                       FormatDateTime('h:nn',tblGlaveRezervacijDAT_ZDRAVNIK.AsDateTime),
//                       Gosti,
//                       Trim(ZnizVrednost_str),
//                       (*40*) Oddelek_OS,
//                       Tel_OS,
//                       Fax_OS,
//                       Email_OS,
//                       Ura_prih,
//                       Ura_odh,
//                       Trim(VrednostEUR_str),
//                       Trim(ZnizVrednostEUR_str),
//                       Trim(PlacatiEUR_str),
//                       Trim(CenaTT_EUR_str),
//                       (*50*) VredAvansa_str,                     // ##57	--	vrednost avansa: vrednost ali '10' * št.oseb * št.dni   (10 --> parameter VREDNOS AVANSA NA DAN)
//                       OP2,
//                       Postrezba,
//                       PlaciloPlus,
//                       PlaciloMinus,
//                       CenaBivEUR_str,
//                       VredAvansaEUR_str,
//                       Z_obr_opis,
//                       K_obr_opis,
//                       (*59*)  PopustiRez[1].naziv, PopustiRez[1].proc_s, PopustiRez[1].znes,
//                       PopustiRez[2].naziv, PopustiRez[2].proc_s, PopustiRez[2].znes,
//                       PopustiRez[3].naziv, PopustiRez[3].proc_s, PopustiRez[3].znes,
//                       PopustiRez[4].naziv, PopustiRez[4].proc_s, PopustiRez[4].znes,
//                       StorRez[1].naziv, StorRez[1].kolic, StorRez[1].cena, StorRez[1].znes,
//                       StorRez[2].naziv, StorRez[2].kolic, StorRez[2].cena, StorRez[2].znes,
//                       StorRez[3].naziv, StorRez[3].kolic, StorRez[3].cena, StorRez[3].znes,
//                       StorRez[4].naziv, StorRez[4].kolic, StorRez[4].cena, StorRez[4].znes,
//                       Trim(Vrednost_plus_tt_str),
//                       Trim(ZnizVrednost_plus_tt_str),
//                       Trim(Placati_plus_tt_str),                 //  ##96	--	vrednost akontacije z dadano takso
//                       Oznaka_val,
//                       StorRez[5].naziv, StorRez[5].kolic, StorRez[5].cena, StorRez[5].znes,
//                       StorRez[6].naziv, StorRez[6].kolic, StorRez[6].cena, StorRez[6].znes,
//                       StorRez[7].naziv, StorRez[7].kolic, StorRez[7].cena, StorRez[7].znes,
//                       StorRez[8].naziv, StorRez[8].kolic, StorRez[8].cena, StorRez[8].znes,
//                       OPW,
//                       tblGlaveRezervacijAMBULANTA.AsString,  // 115
//                       StorRez[9].naziv,  StorRez[9].kolic,  StorRez[9].cena,  StorRez[9].znes,
//                       StorRez[10].naziv, StorRez[10].kolic, StorRez[10].cena, StorRez[10].znes,
//                       StorRez[11].naziv, StorRez[11].kolic, StorRez[11].cena, StorRez[11].znes,
//                       StorRez[12].naziv, StorRez[12].kolic, StorRez[12].cena, StorRez[12].znes,
//                       StorRez[13].naziv, StorRez[13].kolic, StorRez[13].cena, StorRez[13].znes,
//                       StorRez[14].naziv, StorRez[14].kolic, StorRez[14].cena, StorRez[14].znes,
//                       StorRez[15].naziv, StorRez[15].kolic, StorRez[15].cena, StorRez[15].znes,
//                       OPG,
//                       IntToStr(Pogodb),
//                       Naziv_Nosilec,
//                       OPP,
//                       OpisObrati,
//                       OpisOsebe_obr,
//                       OpisCene_obr,  //150
//                       StorRez[1].stdni,  StorRez[2].stdni,  StorRez[3].stdni,  StorRez[4].stdni,
//                       StorRez[5].stdni,  StorRez[6].stdni,  StorRez[7].stdni,  StorRez[8].stdni,
//                       StorRez[9].stdni,  StorRez[10].stdni, StorRez[11].stdni, StorRez[12].stdni,
//                       StorRez[13].stdni, StorRez[14].stdni, StorRez[15].stdni,
//                       Destinac, //166
//                       CRM_Gost_id,
//                       CRM_Nivo,
//                       CRM_Stanje,
//                       CRM_tekst,
//                       Cenik_tekst,
//                       Destinac_tekst,
//                       KontaktObr_tekst,
//                       Obrat_tekst,
//                       StOdrasli,
//                       StOtrok,
//                       Cenik_naziv,
//                       OpombeObr_tekst,
//                       SM_sklic,
//                       FormatFloat('###,###,##0.00',VrPlac),
//                       FormatFloat('###,###,##0.00',VrPlac_Neto),
//                       FormatFloat('###,###,##0.00',VrPlac_DDV),
//                       FormatFloat('###,###,##0.00',VrPlac_Plus),
//                       FormatFloat('###,###,##0.00',VrPlac_Plus_Neto),
//                       FormatFloat('###,###,##0.00',VrPlac_Plus_DDV),
//                       FormatFloat('###,###,##0.00',VrPlac_Minus),
//                       FormatFloat('###,###,##0.00',VrPlac_Minus_Neto),
//                       FormatFloat('###,###,##0.00',VrPlac_Minus_DDV),
//                       NazivTarife,
//                       FormatFloat('###,###,##0.00',ProcentTarife),
//                       NazivKat,
//                       Ponudba_tekst,
//                       Referenca,
//                       IntToStr(StSob),
//                       ZZZSZdrav,
//                       Storitev_tekst,
//                       StorRez[16].naziv, StorRez[16].kolic, StorRez[16].cena, StorRez[16].znes, StorRez[16].stdni,
//                       StorRez[17].naziv, StorRez[17].kolic, StorRez[17].cena, StorRez[17].znes, StorRez[17].stdni,
//                       StorRez[18].naziv, StorRez[18].kolic, StorRez[18].cena, StorRez[18].znes, StorRez[18].stdni,
//                       StorRez[19].naziv, StorRez[19].kolic, StorRez[19].cena, StorRez[19].znes, StorRez[19].stdni,
//                       StorRez[20].naziv, StorRez[20].kolic, StorRez[20].cena, StorRez[20].znes, StorRez[20].stdni,
//                       ZnizVrednost_plus_tt_Avans_str,
//                       Destinac_1_tekst,
//                       Destinac_2_tekst,
//                       Neto_VR_BB_str,
//                       Destinac_3_tekst,
//                       Destinac_4_tekst,
//                       Destinac_5_tekst,
//                       Destinac_6_tekst,
//                       OpisPonudbe,
//                       QRkoda,
//                       OpombeObr2_tekst,
//            { $$233 }  Online_placilo,
//                       Verzija_oznaka,
//                       Verzija_sklic,
//                       CRM_BrisiTekst,
//                       CRM_BrisiDatum_str,
//                       CRM_BrisiStanje_str,
//                       OpisPonudbe_2,
//                       OPGA,
//                       OP_TIPP7,
//                       OP_TIPP8,
//            { $$243 }  PartnerID,
//            { $$244 }  PartnerDavcnaSt,
//            { $$245 }  svcURL_rez_prm,
//            { $$246 }  RezervGUID,
//            { $$247 }  SklicRezervacijaSufix,
//            { $$248 }  PartnerUlica,
//            { $$249 }  PartnerPosta,
//            { $$250 }  PartnerDrzava,
//            { $$251 }  PlacnikNaziv,
//            { $$252 }  PlacnikID,
//            { $$253 }  PlacnikDavcnaSt,
//            { $$254 }  PlacnikUlica,
//            { $$255 }  PlacnikPosta,
//            { $$256 }  PlacnikDrzava
//                       ])
                       1)


        else               { prikaz dokumenta v Wordu }
          RecpWord.PokliciDokument(Template, ImeDok {Dokument},Mail,
           VarArrayOf([tblGlaveRezervacijNAZIV_OSEBA.AsString,
                       Naslov_ulica, // tblGlaveRezervacijNAS_ULICA.AsString,
                       Naslov_posta, // tblGlaveRezervacijPOSTA_ID.AsString+' '+tblGlaveRezervacijNAS_POSTA.AsString,
                       Nag,
                       FormatDateTime('dd.mm.yyyy',Date),
                       IntToStr(Rez){+'-'+IntToStr(Dol)},
                       TP,
                       NO,
                       bivaOdMin,
                       bivaDoMax,
//                       FormatDateTime('dd.mm.yyyy',tblDolocilaDATUM_ZAC.AsDateTime),
//                       FormatDateTime('dd.mm.yyyy',tblDolocilaDATUM_KON.AsDateTime),
                       NS,
                       Trim(C_biv_str),
                       Trim(C_tt_str),
                       OP1,
                       Drzava,
                       SM,
                       IntToStr(Rez),
                       DanD,
                       tblGlaveRezervacijTEL.AsString,
                       tblGlaveRezervacijFAX.AsString,
                       tblGlaveRezervacijEMAIL.AsString,
                       GoGa,
                       Naziv_Partnerja,
                       StDni,
                       Zdrav,Part,
                       OpisStor,OpisBiv,IntToStr(StOseb),Z_obr,K_obr,
                       Popust,Placilo,
                       Naziv_OS,
                       tblGlaveRezervacijNAS_ZNAK.AsString,
                       OpisPrograma,
                       IntToStr(OsebaID),
                       FormatDateTime('ddmmyyyy',DatumRez),
                       TelObr,
                       Trim(Vrednost_str),
                       IntToStr(tblGlaveRezervacijPROC_AVANS.AsInteger),
                       Trim(Placati_str),
                       FormatDateTime('dd.mm.yyyy',tblGlaveRezervacijDAT_ZDRAVNIK.AsDateTime),
                       FormatDateTime('h:nn',tblGlaveRezervacijDAT_ZDRAVNIK.AsDateTime),
                       Gosti,
                       Trim(ZnizVrednost_str),
                       Oddelek_OS,
                       Tel_OS,
                       Fax_OS,
                       Email_OS,
                       Ura_prih,
                       Ura_odh,
                       Trim(VrednostEUR_str),
                       Trim(ZnizVrednostEUR_str),
                       Trim(PlacatiEUR_str),
                       Trim(CenaTT_EUR_str),
                       VredAvansa_str,
                       OP2,
                       Postrezba,
                       PlaciloPlus,
                       PlaciloMinus,
                       CenaBivEUR_str,
                       VredAvansaEUR_str,
                       Z_obr_opis,
                       K_obr_opis,
                       PopustiRez[1].naziv, PopustiRez[1].proc_s, PopustiRez[1].znes,
                       PopustiRez[2].naziv, PopustiRez[2].proc_s, PopustiRez[2].znes,
                       PopustiRez[3].naziv, PopustiRez[3].proc_s, PopustiRez[3].znes,
                       PopustiRez[4].naziv, PopustiRez[4].proc_s, PopustiRez[4].znes,
                       StorRez[1].naziv, StorRez[1].kolic, StorRez[1].cena, StorRez[1].znes,
                       StorRez[2].naziv, StorRez[2].kolic, StorRez[2].cena, StorRez[2].znes,
                       StorRez[3].naziv, StorRez[3].kolic, StorRez[3].cena, StorRez[3].znes,
                       StorRez[4].naziv, StorRez[4].kolic, StorRez[4].cena, StorRez[4].znes,
                       Trim(Vrednost_plus_tt_str),
                       Trim(ZnizVrednost_plus_tt_str),
                       Trim(Placati_plus_tt_str),
                       Oznaka_val,
                       StorRez[5].naziv, StorRez[5].kolic, StorRez[5].cena, StorRez[5].znes,
                       StorRez[6].naziv, StorRez[6].kolic, StorRez[6].cena, StorRez[6].znes,
                       StorRez[7].naziv, StorRez[7].kolic, StorRez[7].cena, StorRez[7].znes,
                       StorRez[8].naziv, StorRez[8].kolic, StorRez[8].cena, StorRez[8].znes,
                       OPW,
                       tblGlaveRezervacijAMBULANTA.AsString,
                       StorRez[9].naziv,  StorRez[9].kolic,  StorRez[9].cena,  StorRez[9].znes,
                       StorRez[10].naziv, StorRez[10].kolic, StorRez[10].cena, StorRez[10].znes,
                       StorRez[11].naziv, StorRez[11].kolic, StorRez[11].cena, StorRez[11].znes,
                       StorRez[12].naziv, StorRez[12].kolic, StorRez[12].cena, StorRez[12].znes,
                       StorRez[13].naziv, StorRez[13].kolic, StorRez[13].cena, StorRez[13].znes,
                       StorRez[14].naziv, StorRez[14].kolic, StorRez[14].cena, StorRez[14].znes,
                       StorRez[15].naziv, StorRez[15].kolic, StorRez[15].cena, StorRez[15].znes,
                       OPG,
                       IntToStr(Pogodb),
                       Naziv_Nosilec,
                       OPP,
                       OpisObrati,
                       OpisOsebe_obr,
                       OpisCene_obr,
                       StorRez[1].stdni,  StorRez[2].stdni,  StorRez[3].stdni,  StorRez[4].stdni,
                       StorRez[5].stdni,  StorRez[6].stdni,  StorRez[7].stdni,  StorRez[8].stdni,
                       StorRez[9].stdni,  StorRez[10].stdni, StorRez[11].stdni, StorRez[12].stdni,
                       StorRez[13].stdni, StorRez[14].stdni, StorRez[15].stdni,
                       Destinac,
                       CRM_Gost_id,
                       CRM_Nivo,
                       CRM_Stanje,
                       CRM_tekst,
                       Cenik_tekst,
                       Destinac_tekst,
                       KontaktObr_tekst,
                       Obrat_tekst,
                       StOdrasli,
                       StOtrok,
                       Cenik_naziv,
                       OpombeObr_tekst,
                       SM_sklic,
                       FormatFloat('###,###,##0.00',VrPlac),
                       FormatFloat('###,###,##0.00',VrPlac_Neto),
                       FormatFloat('###,###,##0.00',VrPlac_DDV),
                       FormatFloat('###,###,##0.00',VrPlac_Plus),
                       FormatFloat('###,###,##0.00',VrPlac_Plus_Neto),
                       FormatFloat('###,###,##0.00',VrPlac_Plus_DDV),
                       FormatFloat('###,###,##0.00',VrPlac_Minus),
                       FormatFloat('###,###,##0.00',VrPlac_Minus_Neto),
                       FormatFloat('###,###,##0.00',VrPlac_Minus_DDV),
                       NazivTarife,
                       FormatFloat('###,###,##0.00',ProcentTarife),
                       NazivKat,
                       Ponudba_tekst,
                       Referenca,
                       IntToStr(StSob),
                       ZZZSZdrav,
                       Storitev_tekst,
                       StorRez[16].naziv, StorRez[16].kolic, StorRez[16].cena, StorRez[16].znes, StorRez[16].stdni,
                       StorRez[17].naziv, StorRez[17].kolic, StorRez[17].cena, StorRez[17].znes, StorRez[17].stdni,
                       StorRez[18].naziv, StorRez[18].kolic, StorRez[18].cena, StorRez[18].znes, StorRez[18].stdni,
                       StorRez[19].naziv, StorRez[19].kolic, StorRez[19].cena, StorRez[19].znes, StorRez[19].stdni,
                       StorRez[20].naziv, StorRez[20].kolic, StorRez[20].cena, StorRez[20].znes, StorRez[20].stdni,
                       ZnizVrednost_plus_tt_Avans_str,
                       Destinac_1_tekst,
                       Destinac_2_tekst,
                       Neto_VR_BB_str,
                       Destinac_3_tekst,
                       Destinac_4_tekst,
                       Destinac_5_tekst,
                       Destinac_6_tekst,
                       OpisPonudbe,
                       QRkoda,
                       OpombeObr2_tekst,
            { $$233 }  Online_placilo,
                       Verzija_oznaka,
                       Verzija_sklic,
                       CRM_BrisiTekst,
                       CRM_BrisiDatum_str,
                       CRM_BrisiStanje_str,
                       OpisPonudbe_2,
                       OPGA,
                       OP_TIPP7,
                       OP_TIPP8,
            { $$243 }  PartnerID,
            { $$244 }  PartnerDavcnaSt,
            { $$245 }  svcURL_rez_prm,
            { $$246 }  RezervGUID,
            { $$247 }  SklicRezervacijaSufix,
            { $$248 }  PartnerUlica,
            { $$249 }  PartnerPosta,
            { $$250 }  PartnerDrzava,
            { $$251 }  PlacnikNaziv,
            { $$252 }  IfThen(PlacnikID = 0, '', IntToStr(PlacnikID)),  //IfThen da ne izpisuje nièle èe ni plaènika
            { $$253 }  PlacnikDavcnaSt,
            { $$254 }  PlacnikUlica,
            { $$255 }  PlacnikPosta,
            { $$256 }  PlacnikDrzava
                       ]));


        // Poklièemo konvertiran HTML
        if TipIzdelave > 0 then pHtml := RecpWord.HtmlString;

        if TipIzdelave = 0 then
          dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                           'KREIRANJE DOKUMENTA REZERVACIJE - REZ:'+
                           IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
                           ' - '     + dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString +
                           ' - DOK:' + ExtractFileName(ImeDok {Dokument}));

      end;
  end;


type priponka = record
  PriponkaPOT: string;
end;

var
  priponke: array [0..10] of priponka;
  Zadeva,Telo : string;

  function Podaj_ZadevoInTeloObvestilo : boolean;
  begin
    // predmet in telo
    Zadeva := '';
    Telo := '';

    Result := false;

    if JS>1 then begin
      PodajTujeNaziveStoritve(Firma_id,JS,EmailObvestilo,1, Naz_rac,Naz_rez);
      if Naz_rez<>'' then
        Zadeva := Naz_rez;

      try
        dmSQL.Query('select OPIS from STORITEV_NAZIVI ' +
                    ' where JEZIKOVNA_SKUPINA = '+IntToStr(JS) +
                      ' and (STORITEV_NAZIVI.FIRMA = '+IntToStr(Firma_id)+' OR STORITEV_NAZIVI.FIRMA = 0) '+
                      ' and VRSTA_STORITVE = '+IntToStr(EmailObvestilo) +
                      ' and STORITEV_ID = '+IntToStr(2), 'dbRecepc');
        if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('OPIS').AsString<>#0) then
          Telo := dmSQL.SQL.FieldByName('OPIS').AsString;

      except
      end;

      if Telo = '' then begin
        PodajTujeNaziveStoritve(Firma_id,JS,EmailObvestilo,2, Naz_rac,Naz_rez);
        if Naz_rez<>'' then
          Telo := Naz_rez;
      end;

      Result := (Zadeva<>'') AND (Telo<>'');
    end;

    StrFunc.Replace(Zadeva,'#06',IntToStr(Rez),false);
    StrFunc.Replace(Telo,'#04',Nag,false);
    StrFunc.Replace(Telo,'#01',dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString,false);
    StrFunc.Replace(Telo,'#06',IntToStr(Rez),false);
    StrFunc.Replace(Telo,'$180',FormatFloat('###,###,##0.00',VrPlac),false);
    StrFunc.Replace(Telo,'#34',Naziv_OS,false);
    StrFunc.Replace(Telo,'#47',Oddelek_OS,false);
    StrFunc.Replace(Telo,'#48',Tel_OS,false);
    StrFunc.Replace(Telo,'#49',Fax_OS,false);
    StrFunc.Replace(Telo,'#50',Email_OS,false);

    StrFunc.Replace(Telo,'#13',#13,false);

  end;


  function Podaj_ZadevoInTelo : boolean;
  var
    OK : boolean;
  begin
    // predmet in telo
    Zadeva := EmailZadeva_prm;
    Telo := EmailTelo1_prm+#13+#13+
            EmailTelo2_prm+#13+#13+
            EmailTelo3_prm;

    if JS>1 then begin
      PodajTujeNaziveStoritve(Firma_id,JS,EmailTelo,1, Naz_rac,Naz_rez);
      if Naz_rez<>'' then
        Zadeva := Naz_rez;

      OK := true;
      PodajTujeNaziveStoritve(Firma_id,JS,EmailTelo,2, Naz_rac,Naz_rez);
      if Naz_rez<>'' then
        Telo := Naz_rez+#13+#13
      else
        OK := false;

      PodajTujeNaziveStoritve(Firma_id,JS,EmailTelo,3, Naz_rac,Naz_rez);
      if Naz_rez<>'' then
        Telo := Telo + Naz_rez+#13+#13
      else
        OK := false;

      PodajTujeNaziveStoritve(Firma_id,JS,EmailTelo,4, Naz_rac,Naz_rez);
      if Naz_rez<>'' then
        Telo := Telo + Naz_rez
      else
        OK := false;

      if not OK then
        Telo := EmailTelo1_prm+#13+#13+
                EmailTelo2_prm+#13+#13+
                EmailTelo3_prm;
    end;

    StrFunc.Replace(Zadeva,'#06',IntToStr(Rez),false);
    StrFunc.Replace(Telo,'#34',Naziv_OS,false);
    StrFunc.Replace(Telo,'#47',Oddelek_OS,false);
    StrFunc.Replace(Telo,'#48',Tel_OS,false);
    StrFunc.Replace(Telo,'#49',Fax_OS,false);
    StrFunc.Replace(Telo,'#50',Email_OS,false);

    StrFunc.Replace(Telo,'#13',#13,false);

    Result := true;
  end;

  procedure PosljiMail_mapid;

  type prejemnik = record
    PrejIme, PrejNaslov: string;
  end;

  type TPosljimail = function(const Predmet, Telo: string;
    priponke: array of priponka;
    PosiljateljIme, PosiljateljNaslov: string;
    prejemniki: array of prejemnik; PrikaziDialog: boolean): Boolean;

  var
    prejemniki: array [0..10] of prejemnik;
    nit: Thandle;
    Posljimail: TPosljimail;
    EmailIme_from,EmailNaslov_from : string;
  begin
    FillChar(prejemniki, SizeOf(prejemniki), 0);
    nit := LoadLibrary(PCHAR(extractFilePath(Application.ExeName) + 'mapid.dll'));
    if nit > 0 then begin
      @Posljimail := GetprocAddress(nit, 'Posljimail');

      //prejemniki
      prejemniki[0].PrejIme := '';
      prejemniki[0].PrejNaslov := dmGlaveRezervacij.tblGlaveRezervacijEMAIL.AsString;

      // predmet in telo
      Podaj_ZadevoInTelo;

      if Email_OS<>'' then begin
        EmailIme_from := Email_OS;
        EmailNaslov_from := Email_OS;
      end
      else begin
        EmailIme_from := EmailIme_prm;
        EmailNaslov_from := EmailNaslov_prm;
      end;

      PosljiMail(Zadeva, Telo, priponke, EmailIme_from, EmailNaslov_from, prejemniki, true);
    end;

    if nit > 0 then
      freelibrary(nit);
  end;

  procedure PosljiMail_smtp;
  var
    nit: Thandle;
    dodajprejemnika: Tdodajprejemnika;
    dodajpriponko: Tdodajpriponko;
    dodaj_vrstico_k_telesu: Tdodaj_vrstico_k_telesu;
    posljimail: Tposljimail;
    i,Iti: Integer;
    n: ShortString;
    Email_from : string;
    Ok : boolean;
  begin
    nit := LoadLibrary('SMTP.dll');
    if nit > 0 then
    begin
      @dodajprejemnika := GetprocAddress(nit, 'dodajprejemnika');
      @dodajpriponko := GetprocAddress(nit, 'dodajpriponko');
      @dodaj_vrstico_k_telesu := GetprocAddress(nit, 'dodaj_vrstico_k_telesu');
      @posljimail := GetprocAddress(nit, 'posljimail');

      if Email_OS<>'' then
        Email_from := Email_OS
      else
        Email_from := EmailNaslov_prm;

      dodajprejemnika(dmGlaveRezervacij.tblGlaveRezervacijEMAIL.AsString, false);
      if EmailPosiljatelj then
        dodajprejemnika(Email_from, false);

      // predmet in telo
      if Kaj = 6 then // mail brez dokumenta
        Ok := Podaj_ZadevoInTeloObvestilo
      else
        Ok := Podaj_ZadevoInTelo;
      dodaj_vrstico_k_telesu(Telo);

      if Ok then begin
        if Kaj <> 6 then begin // mail brez dokumenta
          Iti := 0;
          repeat
            Ok := FileExists(priponke[0].PriponkaPOT);
            if not Ok then begin
              sleep(10);
              Inc(Iti);
            end;
          until Ok OR (Iti>100);

          sleep(5000);
          if Ok then begin
            for i := 0 to 10 do
              if priponke[i].PriponkaPOT <> '' then
                dodajpriponko(priponke[i].PriponkaPOT);
          end;
        end;
      end;


      if Ok AND posljimail(SMTP_host_prm, SMTP_port_prm, SMTP_user_prm, SMTP_pass_prm, AUTHm_prm,
                    Email_from, Zadeva, n) then
        MessageDlg(PrevedenTekst('Elektronska pošta je uspešno poslana!'),mtInformation,[mbOk],0)
      else
        MessageDlg(PrevedenTekst('Elektronska pošta NI uspešno poslana!  NAPAKA: ')+n,mtError,[mbOk],0);

      FreeLibrary(nit);
    end;
  end;

// Igor 28.1.2013 >> ok
  procedure ZapisiPotDokument_rez;
  var
    TipDok : string;

    function Obstaja(ID:Integer; dok : string) : boolean;
    var S_D1, S_D2 : string;
    begin
      Result := false;
      if (dok<>'') AND (ExtractFilePath(dok) = ExtractFilePath(Dokument)) then begin
        if Pos('-',ExtractFileName(dok)) <> 0 then
          S_D1 := LeftStr(ExtractFileName(dok), Pos('-',ExtractFileName(dok))-1)+'.'+TipDok
        else
          S_D1 := ExtractFileName(dok);

        if Pos('-',ExtractFileName(Dokument+'.'+TipDok)) <> 0 then
          S_D2 := LeftStr(ExtractFileName(Dokument+'.'+TipDok), Pos('-',ExtractFileName(Dokument+'.'+TipDok))-1)+'.'+TipDok
        else
          S_D2 := ExtractFileName(Dokument+'.'+TipDok);

        if S_D1 = S_D2 then begin
          case ID of
            1 : begin
                  dmGlaveRezervacij.tblGlaveRezervacij.Edit;
                  dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_1.AsString := Dokument+'.'+TipDok;
                  dmGlaveRezervacij.tblGlaveRezervacij.Post;
                end;
            2 : begin
                  dmGlaveRezervacij.tblGlaveRezervacij.Edit;
                  dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_2.AsString := Dokument+'.'+TipDok;
                  dmGlaveRezervacij.tblGlaveRezervacij.Post;
                end;
            3 : begin
                  dmGlaveRezervacij.tblGlaveRezervacij.Edit;
                  dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_3.AsString := Dokument+'.'+TipDok;
                  dmGlaveRezervacij.tblGlaveRezervacij.Post;
                end;
            4 : begin
                  dmGlaveRezervacij.tblGlaveRezervacij.Edit;
                  dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_4.AsString := Dokument+'.'+TipDok;
                  dmGlaveRezervacij.tblGlaveRezervacij.Post;
                end;
            5 : begin
                  dmGlaveRezervacij.tblGlaveRezervacij.Edit;
                  dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_5.AsString := Dokument+'.'+TipDok;
                  dmGlaveRezervacij.tblGlaveRezervacij.Post;
                end;
            6 : begin
                  dmGlaveRezervacij.tblGlaveRezervacij.Edit;
                  dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_6.AsString := Dokument+'.'+TipDok;
                  dmGlaveRezervacij.tblGlaveRezervacij.Post;
                end;
          end;
          Result := true;
        end;
      end
    end;

  begin
    // Konverzija v DOC
//    if (TipDokumenta = 'DOT') or (TipDokumenta = 'DOCX') or (TipDokumenta = 'DOTX') then
    if (TipDokumenta = 'DOT') then
      TipDok := 'DOC'
    else
      TipDok := TipDokumenta;

//    if (dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_1.AsString = Dokument+'.'+TipDok) OR
//       (dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_2.AsString = Dokument+'.'+TipDok) OR
//       (dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_3.AsString = Dokument+'.'+TipDok) OR
//       (dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_4.AsString = Dokument+'.'+TipDok) OR
//       (dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_5.AsString = Dokument+'.'+TipDok) OR
//       (dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_6.AsString = Dokument+'.'+TipDok) then
//      Exit;

    if Obstaja(1, dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_1.AsString) OR
       Obstaja(2, dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_2.AsString) OR
       Obstaja(3, dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_3.AsString) OR
       Obstaja(4, dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_4.AsString) OR
       Obstaja(5, dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_5.AsString) OR
       Obstaja(6, dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_6.AsString) then
      Exit;


    if dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_1.AsString = '' then begin
      dmGlaveRezervacij.tblGlaveRezervacij.Edit;
      dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_1.AsString := Dokument+'.'+TipDok;
      dmGlaveRezervacij.tblGlaveRezervacij.Post;
    end
    else if dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_2.AsString = '' then begin
      dmGlaveRezervacij.tblGlaveRezervacij.Edit;
      dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_2.AsString := Dokument+'.'+TipDok;
      dmGlaveRezervacij.tblGlaveRezervacij.Post;
    end
    else if dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_3.AsString = '' then begin
      dmGlaveRezervacij.tblGlaveRezervacij.Edit;
      dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_3.AsString := Dokument+'.'+TipDok;
      dmGlaveRezervacij.tblGlaveRezervacij.Post;
    end
    else if dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_4.AsString = '' then begin
      dmGlaveRezervacij.tblGlaveRezervacij.Edit;
      dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_4.AsString := Dokument+'.'+TipDok;
      dmGlaveRezervacij.tblGlaveRezervacij.Post;
    end
    else if dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_5.AsString = '' then begin
      dmGlaveRezervacij.tblGlaveRezervacij.Edit;
      dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_5.AsString := Dokument+'.'+TipDok;
      dmGlaveRezervacij.tblGlaveRezervacij.Post;
    end
    else if dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_6.AsString = '' then begin
      dmGlaveRezervacij.tblGlaveRezervacij.Edit;
      dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_6.AsString := Dokument+'.'+TipDok;
      dmGlaveRezervacij.tblGlaveRezervacij.Post;
    end;
  end;
// Igor 28.1.2013 <<

var
  CurrRez, I :  LongInt;
begin {IzpisVWord}
  tblDolocila.DisableControls;
  try

    CurrVerzija := '*';

    if Kaj <> 6 then  // mail brez dokumenta
    begin
      if pTipIzdelave = 0 then
      begin
      if not DolocitevVzorca then
        Exit;
      end else
      if (pTipIzdelave = 1) or (pTipIzdelave = 2) then
      begin
        CurrVerzija := pCurrVerzija;
  //      Template      := FPotZaWord+'VZORCI\' + pVzorec;
        Template      := pVzorec;
        // Ne bomo shranjevali v file system
  //      DokumentKoren := FPotZaWord+'DOKUMENT\' + PredponaPOT_prm;
        if Kaj=1 then
        begin
          DokumentKoren := PredponaPOT_prm;
          DokumentKoren_pdf := FPotZaPDF+'DOKUMENT\'+PredponaPOT_prm;
        end
        else if Kaj=2 then
        begin
          DokumentKoren := PredponaOPO_prm;
          DokumentKoren_pdf := FPotZaPDF+'DOKUMENT\'+PredponaOPO_prm;
        end
        else if Kaj=3 then
        begin
          DokumentKoren := PredponaBLG_prm;
          DokumentKoren_pdf := FPotZaPDF+'DOKUMENT\'+PredponaBLG_prm;
        end
        else if Kaj=4 then begin
          DokumentKoren := PredponaPON_prm;
          DokumentKoren_pdf := FPotZaPDF+'DOKUMENT\'+PredponaPON_prm;
        end
        else if Kaj=5 then begin
          DokumentKoren := PredponaSTO_prm;
          DokumentKoren_pdf := FPotZaPDF+'DOKUMENT\'+PredponaSTO_prm;
        end;
      end;
    end;


    if Seznam then begin
      dmGlaveRezervacij.sqlGlaveRezervacij.First;
      CurrRez := 0;
      CurrVerzija := '*';
      while not dmGlaveRezervacij.sqlGlaveRezervacij.EOF do begin

        if (CurrRez <> dmGlaveRezervacij.sqlGlaveRezervacijREZERVACIJA_ID.AsInteger) then begin

          CurrRez := dmGlaveRezervacij.sqlGlaveRezervacijREZERVACIJA_ID.AsInteger;

          if dmDolocila.SinhronizirajTabelo(dmGlaveRezervacij.sqlGlaveRezervacijREZERVACIJA_ID.AsInteger,dmGlaveRezervacij.sqlGlaveRezervacijDOLOCILO_ID.AsInteger) then begin
            Rez := tblDolocilaREZERVACIJA_ID.AsInteger;
            Dol := tblDolocilaDOLOCILO_ID.AsInteger;
            Dokument := DokumentKoren + IntToStr(Rez);
            Dokument_pdf := DokumentKoren_pdf + IntToStr(Rez);

            DolociPolja;
            PosljiWord(Dokument);
          end;
        end;

        dmGlaveRezervacij.sqlGlaveRezervacij.Next;
      end;
    end
    else begin
  // Igor 26.3.2013 >> ok
      Rez := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
      Dol := tblDolocilaDOLOCILO_ID.AsInteger;

      dmDolocila.RefreshDolocilo;

      FillChar(priponke, SizeOf(priponke), 0);

      if RezDol_id=2 then begin
        Bookmark := dmDolocila.tblDolocila.Bookmark;
        dmDolocila.tblDolocila.First;
        I := 0;

        while not dmDolocila.tblDolocila.EOF do begin
          if (tblDolocilaSTATUS.AsString <> 'S') and JeVerzijaOK(tblDolocilaVERZIJA.AsString) then begin

            Rez := tblDolocilaREZERVACIJA_ID.AsInteger;
            Dol := tblDolocilaDOLOCILO_ID.AsInteger;
            Dokument := DokumentKoren + IntToStr(Rez) +'_'+ IntToStr(Dol);
            Dokument_pdf := DokumentKoren_pdf + IntToStr(Rez) +'_'+ IntToStr(Dol);

            DolociPolja;
            PosljiWord(Dokument);

            //pripoke
            priponke[I].PriponkaPOT := Dokument_pdf+'.'+EmailTipDokumenta_prm;

          end;

          dmDolocila.tblDolocila.Next;
          Inc(I);
        end;
        dmDolocila.tblDolocila.Bookmark := Bookmark;
      end
      else begin

        if (CurrVerzija <> '*') OR (tblDolocilaSTATUS.AsString = 'S') then begin
          dmDolocila.tblDolocila.First;
          while not dmDolocila.tblDolocila.EOF do begin
            if (tblDolocilaSTATUS.AsString <> 'S') and JeVerzijaOK(tblDolocilaVERZIJA.AsString) then begin
              Rez := tblDolocilaREZERVACIJA_ID.AsInteger;
              Dol := tblDolocilaDOLOCILO_ID.AsInteger;
              Break;
            end;
            dmDolocila.tblDolocila.Next;
          end;
        end;

        tblDolocila.Locate('REZERVACIJA_ID;DOLOCILO_ID', VarArrayOf([Rez,Dol]),[]);


        if Kaj = 6 then begin // mail brez dokumenta
          Rez := tblDolocilaREZERVACIJA_ID.AsInteger;
          Dol := tblDolocilaDOLOCILO_ID.AsInteger;

          DolociPolja;
        end
        else begin
          Rez := tblDolocilaREZERVACIJA_ID.AsInteger;
          Dol := tblDolocilaDOLOCILO_ID.AsInteger;
          if RezDol_id=0 then begin
            Dokument := DokumentKoren + IntToStr(Rez);
            Dokument_pdf := DokumentKoren_pdf + IntToStr(Rez);
          end
          else begin
            Dokument := DokumentKoren + IntToStr(Rez) +'_'+ IntToStr(Dol);
            Dokument_pdf := DokumentKoren_pdf + IntToStr(Rez) +'_'+ IntToStr(Dol);
          end;

          if VerzijaDok_prm and (CurrVerzija <> '*') then
            Dokument := Dokument +'_'+ CurrVerzija;


          DolociPolja;
          pDokumentNaziv := Dokument;
          PosljiWord(Dokument);

          if PonudbaVzorec_prm AND (RezDol_id=0) and (pTipIzdelave = 0) then
            ZapisiPotDokument_rez;

          //pripoke
          priponke[0].PriponkaPOT := Dokument_pdf+'.'+EmailTipDokumenta_prm;
        end;
      end;



      if Mail AND (Recepcija_prm = 'BLED_GHT') then begin
        PosliMail_html(Rez, JS, Naziv_OS, Email_OS, dmGlaveRezervacij.tblGlaveRezervacijEMAIL.AsString, Dokument+'.'+TipDokumenta);
      end
      else if Mail AND (dmGlaveRezervacij.tblGlaveRezervacijEMAIL.AsString <> '') AND
                  (EmailIme_prm <> '') AND (EmailNaslov_prm <> '') then begin

        if Kaj = 6 then begin // mail brez dokumenta
          if EmailTipSMTP_prm then
            PosljiMail_smtp;
        end

        else if (EmailTipDokumenta_prm<>'DOC') OR
           ((EmailTipDokumenta_prm='DOC') AND (MessageDlg(PrevedenTekst('Ali je word dokument pripravljen? Potrdi pošiljanje elektronske pošte! '),mtConfirmation, [mbYes, mbNo], 0) = mrYes)) then begin

          if EmailTipSMTP_prm then
            PosljiMail_smtp
          else
            PosljiMail_mapid;
        end;
      end;

    end;
  finally
    tblDolocila.EnableControls;
  end;
end;


function TdmDolocila.PosliMail_html(Rez,JS : integer; Naziv_OS, Email_OS, Email_gost, PotW : string) : boolean;
var
  Zadeva :string;
  Naz_rac,Naz_rez : widestring;
begin
  Result := false;
  Zadeva := EmailZadeva_prm;

  if JS>1 then begin
    PodajTujeNaziveStoritve(RecpGlob.FirmaObrat,JS,EmailTelo,1, Naz_rac,Naz_rez);
    if Naz_rez<>'' then
      Zadeva := Naz_rez;
  end;
  StrFunc.Replace(Zadeva,'#06',IntToStr(Rez),false);

  if Email_OS = '' then begin
    MessageDlg(PrevedenTekst('Elektronski naslov rezervatorja ni podan!'),mtError,[mbOk],0);
    Exit;
  end;

  if Email_gost = '' then begin
    MessageDlg(PrevedenTekst('Elektronski naslov gosta ni podan!'),mtError,[mbOk],0);
    Exit;
  end;

  try
    dmSQL.Exec('insert into sms_mails (mailid, maildate, mailfrom, emailfrom, mailaddress, mailmessage, mailsubject, sended) '+
            'values ( sms_mail_seq.nextval, '+
                     'sysdate, '+
                     #39+Naziv_OS+#39+',' +
                     #39+Email_OS+#39+',' +
                     #39+Email_gost+#39+',' +
                     #39+'FILE '+PotW+#39+',' +
                     #39+Zadeva+#39+',' +
                     '0'+')', 'dbRecepc');
    if dmSQL.SQL.RowsAffected > 0 then begin
      MessageDlg(PrevedenTekst('Elektronska pošta je uspešno poslana!'),mtInformation,[mbOk],0);
      Result := true;
    end
    else
      MessageDlg(PrevedenTekst('NAPAKA! Elektronska pošta NI uspešno poslana!'),mtError,[mbOk],0);
  except
    MessageDlg(PrevedenTekst('NAPAKA! Elektronska pošta NI uspešno poslana!'),mtError,[mbOk],0);
  end;
end;

procedure TdmDolocila.IzpisPoloznice(ID : integer; Seznam : boolean);
var
  VredAvansa : Double;
  VredAvansa_str,Firma,Naslov,Kraj,Racun,Namen,TipProstora,
  Naziv_OS,Oddelek_OS,Tel_OS,Fax_OS,Email_OS : string;
  CurrRez, StNocitev : Integer;
  Sklic, SM_sklic, NazivKateg: string;

  procedure ObdelajPoloznico;
  var
    TekociTP : string;
    OK : boolean;
    Iti : integer;
  begin
    with dmGlaveRezervacij do begin
      StNocitev := 0;
      TipProstora := '';
      SM_sklic := '';
      NazivKateg := '';

      dmDolocila.tblDolocila.First;
      while not dmDolocila.tblDolocila.EOF do begin
        if tblDolocilaSTATUS.AsString <> 'S' then begin

          StNocitev := StNocitev + (tblDolocilaKOLIKO_OSEB.AsInteger *
                                    (Trunc(tblDolocilaDATUM_KON.AsDateTime) - Trunc(tblDolocilaDATUM_ZAC.AsDateTime)));

          dmSQL.Query('SELECT NAZIV, NAZIV_POTRD FROM TIP_PROSTOR '+
                       'WHERE TIP_PROSTOR_ID='+IntToStr(tblDolocilaTIP_PROSTORA.AsInteger),'dbRecepc');
          if not dmSQL.Prazno then begin
            if dmSQL.SQL.FieldByName('NAZIV_POTRD').AsString <> '' then
              TekociTP := tblDolocilaKOLIKO_SOB.AsString+' '+dmSQL.SQL.FieldByName('NAZIV_POTRD').AsString
            else
              TekociTP := tblDolocilaKOLIKO_SOB.AsString+' '+dmSQL.SQL.FieldByName('NAZIV').AsString;
          end
          else
            TekociTP := '';

          if TipProstora='' then
            TipProstora := TekociTP
          else
            TipProstora := TipProstora+', '+TekociTP;

          if SM_sklic = '' then
          begin
            dmSQL.Query('select KNJIG_SIFRA from STR_MESTO '+
                        'where STR_MESTO_ID='+IntToStr(tblDolocilaOBRAT_ID.AsInteger), 'dbRecepc');
            if not dmSQL.Prazno then
            begin
              if dmSQL.SQL.FieldByName('KNJIG_SIFRA').AsString <> '' then
                SM_sklic := dmSQL.SQL.FieldByName('KNJIG_SIFRA').AsString
              else
                SM_sklic := IntToStr(tblDolocilaOBRAT_ID.AsInteger);
            end;
          end;

          if NazivKateg = '' then
          begin
            dmSQL.Query('SELECT KATEGORIJA.NAZIV AS KAT_NAZIV ' +
                        'FROM TIP_PROSTOR ' +
                        'LEFT JOIN  KATEGORIJA ON TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID ' +
                        'WHERE TIP_PROSTOR_ID='+IntToStr(tblDolocilaTIP_PROSTORA.AsInteger), 'dbRecepc');
            if not dmSQL.Prazno then NazivKateg := dmSQL.SQL.FieldByName('KAT_NAZIV').AsString;
          end;

        end;
        dmDolocila.tblDolocila.Next;
      end;


      Sklic := IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger);
//      if Recepcija_prm = 'DELFIN' then
//        Sklic := '0100-'+Sklic
//      else if Recepcija_prm = 'BLED_GHT' then
//        Sklic := Sklic {+ Verzija_sklic} + '-03'
//      else if Recepcija_prm = 'KRKA_ZDR' then
//        Sklic := SM_sklic + '-' + Sklic + '-10';

      // Sufix za sklic je preko parametra - tam so nastavljeni defaulti - ZL 18.2.2025
      if Recepcija_prm = 'DELFIN' then
        Sklic := '0100-'+Sklic + SklicZaRezervacijoSufix_prm
      else if Recepcija_prm = 'BLED_GHT' then
        Sklic := Sklic {+ Verzija_sklic} + SklicZaRezervacijoSufix_prm
      else if Recepcija_prm = 'KRKA_ZDR' then
        Sklic := SM_sklic + '-' + Sklic + SklicZaRezervacijoSufix_prm;


      if dmGlaveRezervacij.tblGlaveRezervacij['ZNES_AVANS'] = null then begin
        VredAvansa := AvansNaDan_prm * StNocitev;
        VredAvansa_str := FormatFloat('###,###,##0.00',AvansNaDan_prm * StNocitev);
      end
      else if dmGlaveRezervacij.tblGlaveRezervacijZNES_AVANS.AsFloat <> 0 then begin
        VredAvansa := dmGlaveRezervacij.tblGlaveRezervacijZNES_AVANS.AsFloat;
        VredAvansa_str := FormatFloat('###,###,##0.00',dmGlaveRezervacij.tblGlaveRezervacijZNES_AVANS.AsFloat);
      end
      else begin
        VredAvansa := 0;
        VredAvansa_str := '';
      end;

    {  if dmGlaveRezervacij.tblGlaveRezervacijZNES_AVANS.AsFloat <> 0 then
        VredAvansa_str := FormatFloat('###,###,##0.00',dmGlaveRezervacij.tblGlaveRezervacijZNES_AVANS.AsFloat)
      else
        VredAvansa_str := FormatFloat('###,###,##0.00',AvansNaDan_prm * StNocitev);  }

      if Recepcija_prm = 'DELFIN' then begin
        if tblGlaveRezervacij['DAT_OPCIJA'] = null then
          Namen := 'Akontacija storitev'
        else
          Namen := 'Akontacija storitev Rok plaèila '+FormatDateTime('dd.mm.yyyy',tblGlaveRezervacijDAT_OPCIJA.AsDateTime);
        {if tblGlaveRezervacij['DAT_OPCIJA'] = null then
          Namen := 'Akontacija penzionskih storitev'
        else
          Namen := 'Akontacija penzionskih storitev; Rok plaèila '+FormatDateTime('dd.mm.yyyy',tblGlaveRezervacijDAT_OPCIJA.AsDateTime);}
      end
      else begin
        Namen := 'Plaèilo rezervacije '+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger);
      end;

      if PoloznicaObroki_prm then begin

        frmRezerv_poloznica.edZnesek.EditValue := FloatToStr(VredAvansa);
        OK := frmRezerv_poloznica.ShowModal = mrOk;

        if OK then begin
          dmDolocila.sqlR_obroki.First;
          Iti := 0;
          while not dmDolocila.sqlR_obroki.Eof do begin

            Inc(Iti);
            VredAvansa := dmDolocila.sqlR_obrokiZNESEK.AsFloat;
            VredAvansa_str := FormatFloat('###,###,##0.00',dmDolocila.sqlR_obrokiZNESEK.AsFloat);

            QR_Delfin_Poloznica_upn_qr.TiskajDelfin_poloznica(ID,
                                                           tblGlaveRezervacijNAZIV_OSEBA.AsString,
                                                           tblGlaveRezervacijNAS_ULICA.AsString,
                                                           tblGlaveRezervacijPOSTA_ID.AsString+' '+tblGlaveRezervacijNAS_POSTA.AsString,
                                                           Namen,
                                                           VredAvansa_str,
                                                           Sklic+'-'+IntToStr(Iti),
                                                           Firma, Naslov, Kraj, Racun, 'SI00', TipProstora,
                                                           dmDolocila.sqlR_obrokiDATUM.AsDateTime,
                                                           tblDolocilaDATUM_ZAC.AsDateTime,
                                                           tblDolocilaDATUM_KON.AsDateTime,
                                                           tblDolocilaREZERVACIJA_ID.AsInteger,
                                                           VredAvansa,
                                                           Naziv_OS, Oddelek_OS, SM_sklic, NazivKateg);

            dmDolocila.sqlR_obroki.Next;
          end;
        end;
        dmDolocila.sqlR_obroki.Close;

      end
      else begin
        if Poloznica_upn_prm then
          QR_Delfin_Poloznica_upn.TiskajDelfin_poloznica(ID,
                                                         tblGlaveRezervacijNAZIV_OSEBA.AsString,
                                                         tblGlaveRezervacijNAS_ULICA.AsString,
                                                         tblGlaveRezervacijPOSTA_ID.AsString+' '+tblGlaveRezervacijNAS_POSTA.AsString,
                                                         Namen,
                                                         VredAvansa_str,
                                                         Sklic,
                                                         Firma, Naslov, Kraj, Racun, 'SI00', TipProstora,
                                                         tblGlaveRezervacijDAT_OPCIJA.AsDateTime,
                                                         tblDolocilaDATUM_ZAC.AsDateTime,
                                                         tblDolocilaDATUM_KON.AsDateTime,
                                                         tblDolocilaREZERVACIJA_ID.AsInteger,
                                                         Naziv_OS, Oddelek_OS, SM_sklic, NazivKateg)
        else
          QR_Delfin_Poloznica_upn_qr.TiskajDelfin_poloznica(ID,
                                                         tblGlaveRezervacijNAZIV_OSEBA.AsString,
                                                         tblGlaveRezervacijNAS_ULICA.AsString,
                                                         tblGlaveRezervacijPOSTA_ID.AsString+' '+tblGlaveRezervacijNAS_POSTA.AsString,
                                                         Namen,
                                                         VredAvansa_str,
                                                         Sklic,
                                                         Firma, Naslov, Kraj, Racun, 'SI00', TipProstora,
                                                         tblGlaveRezervacijDAT_OPCIJA.AsDateTime,
                                                         tblDolocilaDATUM_ZAC.AsDateTime,
                                                         tblDolocilaDATUM_KON.AsDateTime,
                                                         tblDolocilaREZERVACIJA_ID.AsInteger,
                                                         VredAvansa,
                                                         Naziv_OS, Oddelek_OS, SM_sklic, NazivKateg);
      end;
  //        QR_Delfin_Poloznica.TiskajDelfin_poloznica(tblGlaveRezervacijNAZIV_OSEBA.AsString,
  //                                                   tblGlaveRezervacijNAS_ULICA.AsString,
  //                                                   tblGlaveRezervacijPOSTA_ID.AsString+' '+tblGlaveRezervacijNAS_POSTA.AsString,
  //                                                   Namen,
  //                                                   VredAvansa_str,
  //                                                   '0100-'+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger),
  //                                                   Firma, Naslov, Kraj, Racun, '00');

    end;
  end;

begin
  with dmGlaveRezervacij do
  try
    if Poloznica_upn_prm then begin
      if QR_Delfin_Poloznica_upn = nil then begin
        QR_Delfin_Poloznica_upn:=TQR_Delfin_Poloznica_upn.create(self);
      end;
    end
    else begin
      if QR_Delfin_Poloznica_upn_qr = nil then begin
        QR_Delfin_Poloznica_upn_qr:=TQR_Delfin_Poloznica_upn_qr.create(self);
      end;
    end;
//    else begin
//      if QR_Delfin_Poloznica = nil then begin
//        QR_Delfin_Poloznica:=TQR_Delfin_Poloznica.create(self);
//      end;
//    end;

    Firma := Poloznica_Firma_prm;
    Naslov := Poloznica_Naslov_prm;
    Kraj := Poloznica_Kraj_prm;
    Racun := Poloznica_Racun_prm;

    if (Poloznica_Firma_prm = '') OR (Poloznica_Racun_prm = '') then begin
//    if (Poloznica_Firma_prm = '') then begin
//       Poloznica_Naslov_prm, Poloznica_Kraj_prm,Poloznica_Racun_prm
      try
        dmSQL.Query('select NAZIV, NAS_ULICA, NAS_KRAJ, ZIRO from STR_MESTO '+
                    'where STR_MESTO_ID='+IntToStr(tblGlaveRezervacijOBRAT_ID.AsInteger), 'dbRecepc');
        if not dmSQL.Prazno then begin
          if (Poloznica_Firma_prm = '') then begin
            Firma := dmSQL.SQL.FieldByName('NAZIV').AsString;
            Naslov := dmSQL.SQL.FieldByName('NAS_ULICA').AsString;
            Kraj := dmSQL.SQL.FieldByName('NAS_KRAJ').AsString;
          end;
          Racun := dmSQL.SQL.FieldByName('ZIRO').AsString;
        end;
      except
      end;
    end;

    if not PodatkiOsebja(AppGlob.Uporabnik, Naziv_OS,Oddelek_OS,Tel_OS,Fax_OS,Email_OS) then begin
      Naziv_OS := AppGlob.UporabnikovNaziv;
      Oddelek_OS := '';
    end;

    if Seznam then begin
      dmGlaveRezervacij.sqlGlaveRezervacij.First;
      CurrRez := 0;
      while not dmGlaveRezervacij.sqlGlaveRezervacij.EOF do begin

        if (CurrRez <> dmGlaveRezervacij.sqlGlaveRezervacijREZERVACIJA_ID.AsInteger) AND
           (dmGlaveRezervacij.sqlGlaveRezervacij['DAT_OPCIJA']<>null) then begin

          CurrRez := dmGlaveRezervacij.sqlGlaveRezervacijREZERVACIJA_ID.AsInteger;

          if dmDolocila.SinhronizirajTabelo(dmGlaveRezervacij.sqlGlaveRezervacijREZERVACIJA_ID.AsInteger,dmGlaveRezervacij.sqlGlaveRezervacijDOLOCILO_ID.AsInteger) then
             ObdelajPoloznico;

        end;

        dmGlaveRezervacij.sqlGlaveRezervacij.Next;
      end;
    end
    else
      ObdelajPoloznico;


  finally
    if Poloznica_upn_prm then begin
      QR_Delfin_Poloznica_upn.Free;
      QR_Delfin_Poloznica_upn:=Nil;
    end
    else begin
      QR_Delfin_Poloznica_UPN.Free;
      QR_Delfin_Poloznica_UPN:=Nil;
    end;
  end;
end;

procedure TdmDolocila.tblDolocilaBeforeDelete(DataSet: TDataSet);
var
  KolikoR,KolikoP : LongInt;
  M_Z : integer;

  procedure ZapisiKronologijo;
  var
    tekst : string;
  begin
    tekst := 'BRISANJE REZERVACIJE    - REZ:';

    dmKronologija.VpisiKronologijo(tblDolocilaOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                     tekst+
                     IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+'/'+
                     IntToStr(tblDolocilaDOLOCILO_ID.AsInteger)+
                     ' - '  +tblDolocilaNAZIV_OSEBA.AsString);
  end;


begin
  if dmGlaveRezervacij.NiPonudba AND (tblDolocilaVRSTA_PROSTORA.AsInteger=0) AND (tblDolocilaSTATUS.AsString <> 'S') then begin
    M_Z := DolociM_Z;
    dmGlaveRezervacij.DolociKoliko(tblDolocilaKOLIKO_SOB.AsInteger,KolikoR,KolikoP);
    OdZasediSobe(tblDolocilaOBRAT_ID.AsInteger,
                 tblDolocilaDATUM_ZAC.AsDateTime,
                 tblDolocilaDATUM_KON.AsDateTime,
                 KolikoR,KolikoP,
                 tblDolocilaTIP_PROSTORA.AsInteger,
                 M_Z);
    dmSobeRezervacije.OdZasediFizicneSobe(
                 tblDolocilaDATUM_ZAC.AsDateTime,
                 tblDolocilaDATUM_KON.AsDateTime,
                 M_Z);
  end;

  ZapisiKronologijo;

  if Facility AND (tblDolocilaVRSTA_PROSTORA.AsInteger=0) AND (tblDolocilaSTATUS.AsString <> 'S') then
    dmSobeRezervacije.ObdelavaNadFizicnimiSobami(0,tblDolocilaREZERVACIJA_ID.AsInteger,tblDolocilaDOLOCILO_ID.AsInteger);

  dmSobeRezervacije.PobrisiSobeDolocila(tblDolocilaREZERVACIJA_ID.AsInteger,tblDolocilaDOLOCILO_ID.AsInteger);
  dmStoritveRezervacije.PobrisiStoritveDolocila(tblDolocilaREZERVACIJA_ID.AsInteger,tblDolocilaDOLOCILO_ID.AsInteger);
  dlgRezerv_obroki.ZbrisiObroke(tblDolocilaREZERVACIJA_ID.AsInteger,tblDolocilaDOLOCILO_ID.AsInteger,tblDolocilaDATUM_ZAC.AsDateTime, dmDolocila.tblDolocilaDATUM_KON.AsDateTime, true);

  try
  if g_ModulOpombe then
    frmOpombeDolocila.BrisanjeVsehOpomb(4,tblDolocilaREZERVACIJA_ID.AsInteger,tblDolocilaDOLOCILO_ID.AsInteger);
  except
  end;


end;

procedure TdmDolocila.tblDolocilaKOLIKO_SOBChange(Sender: TField);
begin
  inherited;
//  if tblDolocila.State=dsInsert then
  if tblDolocilaTIP_PROSTORA.AsInteger <> 0 then
    tblDolocila['KOLIKO_OSEB'] := SteviloOseb;
end;

procedure TdmDolocila.tblDolocilaVRSTA_PROSTORAChange(Sender: TField);
begin
  inherited;
  if tblDolocila.State=dsInsert then
    tblDolocilaKOLIKO_SOBChange(Sender);
end;

procedure TdmDolocila.dmOsnovaCreate(Sender: TObject);
begin
  inherited;
  FPotZaWord := 'c:\DELPHAP3\RECEPCIJA\';
  TipDokumenta_prm := 'DOC';
  PotrdiDolocilo_prm := false;
  if IniFileName<>'' then
  with TIniFile.Create(IniFileName) do
    begin
      FPotZaWord       := ReadString('PARAMETRI','POT ZA WORD',FPotZaWord);
      FPotZaPDF        := ReadString('PARAMETRI','POT ZA PDF','');
      if FPotZaPDF = '' then
        FPotZaPDF := FPotZaWord;
      TipDokumenta_prm := ReadString('PARAMETRI','TIP DOKUMENTA',TipDokumenta_prm);
      PotrdiDolocilo_prm := ReadString('PARAMETRI','POTRDITEV DOLOCILA','0') = '1';
      PonudbaVzorec_prm  := ReadString('PARAMETRI','VZOREC PONUDBA','0') = '1';
      StornoVzorec_prm   := ReadString('PARAMETRI','VZOREC STORNO','0') = '1';
      PotrdiloVzorec_prm := ReadString('PARAMETRI','VZOREC POTRDILO','0') = '1';

      PredponaPOT_prm  := ReadString('PARAMETRI','PREDPONA OBVESTILO','POT');
      PredponaOPO_prm  := ReadString('PARAMETRI','PREDPONA OPOZORILO','OPOM');
      PredponaBLG_prm  := ReadString('PARAMETRI','PREDPONA POTRDILO','BLG');
      PredponaPON_prm  := ReadString('PARAMETRI','PREDPONA PONUDBA','PON');
      PredponaSTO_prm  := ReadString('PARAMETRI','PREDPONA STORNO','STO');
      PredponaNAP_prm  := ReadString('PARAMETRI','PREDPONA NAPOTNICA','NAP');

      EmailTipDokumenta_prm := ReadString('PARAMETRI','E_MAIL TIP DOKUMENTA',TipDokumenta_prm);
      EmailIme_prm     := ReadString('PARAMETRI','E_MAIL IME','');
      EmailNaslov_prm  := ReadString('PARAMETRI','E_MAIL NASLOV','');
      EmailPosiljatelj := ReadString('PARAMETRI','E_MAIL DODAJ POSILJATELJA','0') = '1';
      EmailZadeva_prm  := ReadString('PARAMETRI','E_MAIL ZADEVA','Potrdite rezervacije');
      EmailTelo1_prm   := ReadString('PARAMETRI','E_MAIL TELO1','Spoštovani');
      EmailTelo2_prm   := ReadString('PARAMETRI','E_MAIL TELO2','Potrdite rezervacije');
      EmailTelo3_prm   := ReadString('PARAMETRI','E_MAIL TELO3','Lep pozdrav');
      PDF_Tiskalnik_prm := ReadString('PARAMETRI','PDF TISKALNIK', 'PDFCreator');

      Email_Posiljatelj_prioriteta_prm := ReadString('PARAMETRI','EMAIL_POSILJATELJ_PRIORITETA ','');
      Email_ReplayTo_prioriteta_prm := ReadString('PARAMETRI','EMAIL_REPLAY_TO_PRIORITETA ','');
      Email_bcc_prioriteta_prm := ReadString('PARAMETRI','EMAIL_BCC_PRIORITETA ','');

      EmailTipSMTP_prm := ReadString('PARAMETRI','E_MAIL SMTP','0') = '1';
      SMTP_host_prm    := ReadString('PARAMETRI','SMTP HOST','');
      SMTP_user_prm    := ReadString('PARAMETRI','SMTP USER','');
      SMTP_pass_prm    := ReadString('PARAMETRI','SMTP PASS','');
      SMTP_port_prm    := ReadInteger('PARAMETRI','SMTP PORT',25);
      AUTHm_prm        := ReadInteger('PARAMETRI','SMTP AUTHM',2);

      if Recepcija_prm = 'BLED_GHT' then
        VerzijaDok_prm   := ReadString('PARAMETRI','VERZIJA POTRDITVE','1') = '1'
      else
        VerzijaDok_prm   := ReadString('PARAMETRI','VERZIJA POTRDITVE','1') = '1';

      Free;
    end;

  if Recepcija_prm='CATEZ' then
    PotrdiDolocilo_prm := true;

  if MsSQL then begin
    sqlLomljenCenik.SQL.Text := sqlLomi_MsSql.SQL.Text;
    sqlCenaS.SQL.Text := sqlCenaS_MsSql.SQL.Text;

    sqlInsertRS_Dnevni.SQL.Text := sqlInsertRS_Dnevni_MsSQL.SQL.Text;
    sqlPodaljsajRS_Dnevni.SQL.Text := sqlPodaljsajRS_Dnevni_MsSQL.SQL.Text;
    sqlUpdateRS_Dnevni.SQL.Text := sqlUpdateRS_Dnevni_MsSQL.SQL.Text;

    sqlPonubdaRez.SQL.Text := sqlPonubdaRez_MsSql.SQL.Text;
    sqlPonubdaRez_html.SQL.Text := sqlPonubdaRez_html_MsSql.SQL.Text;

//    sqlVrRez_osn.SQL.Text := sqlVrRez_osn_MsSql.SQL.Text;

    // POnudba iz opombe - query
    sqlPonubdaOpombe.SQL.Text := KonvertSQL.Prevedi_SQL(sqlPonubdaOpombe.SQL.Text);

  end;

//!!!!  tblDol_Opombe.Open;

  if {MsSql OR} (Recepcija_prm='CATEZ') then
    //tblDolocila.IndexFieldNames := 'REZERVACIJA_ID;DOLOCILO_ID'
    tblDolocila.IndexFieldNames := 'REZERVACIJA_ID;OBRAT_ID;DATUM_ZAC;TIP_PROSTORA'
  else
    tblDolocila.IndexFieldNames := 'REZERVACIJA_ID;OBRAT_ID;TIP_PROSTORA;DATUM_ZAC';
end;

procedure TdmDolocila.tblDolocilaCalcFields(DataSet: TDataSet);
var
  NacObrac,vrstacenik:integer;
  procent : double;
begin
  inherited;

  tblDolocilaNazivtipagosta.AsString := NazivTipaGosta(tblDolocilaTIP_GOST_ID.AsInteger, NacObrac,vrstacenik);
  tblDolocilaNazivtipaprograma.AsString := NazivTipaPrograma(tblDolocilaTIP_PROGRAM_ID.AsInteger,vrstacenik);
  tblDolocilaNazivprodajnegakanala.AsString := NazivProdKanal(tblDolocilaTIP_PK_ID.AsInteger);
  tblDolocilaNazivtipaprostora.AsString := NazivTipaProstora(tblDolocilaOBRAT_ID.AsInteger,
                                                             tblDolocilaVRSTA_PROSTORA.AsInteger,tblDolocilaTIP_PROSTORA.AsInteger);

  tblDolocilaSteviloOseb.AsString := IntToStr(tblDolocilaKOLIKO_OSEB.AsInteger);
  if ((tblDolocilaKOLIKO_OTROK.AsInteger+tblDolocilaKOLIKO_OTROK_1.AsInteger+tblDolocilaKOLIKO_OTROK_2.AsInteger) <> 0) AND
     (RezOtrok_prm OR RezOtrokPopust_prm) then
    tblDolocilaSteviloOseb.AsString := tblDolocilaSteviloOseb.AsString +
                                       ' (' +IntToStr(tblDolocilaKOLIKO_OTROK.AsInteger+tblDolocilaKOLIKO_OTROK_1.AsInteger+tblDolocilaKOLIKO_OTROK_2.AsInteger)+')';


{  if VarIsNull(DataSet['OSEBA_ID']) or
     not dmPrijava.tblPrijava.Locate('OSEBA_ID',DataSet['OSEBA_ID'],[]) then
    DataSet['Zadnja sprememba'] := ''
  else
    DataSet['Zadnja sprememba'] := dmPrijava.tblPrijava['NAZIV']; }

  if tblDolocilaOSEBA_ID.AsInteger <> 0 then
    tblDolocila['Zadnja sprememba'] := NazivOsebja(tblDolocilaOSEBA_ID.AsInteger);


  try
    dmSQL.Query('select PROSTOR_ID from REZERV_PROSTORI '+
                'where REZERVACIJA_ID='+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger)+
                 ' AND DOLOCILO_ID='+IntToStr(tblDolocilaDOLOCILO_ID.AsInteger), 'dbRecepc');
    if not dmSQL.Prazno then
      DataSet['FizicnaSoba'] := dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger;
  except
  end;

  DataSet['Obrat'] := NazivObrata(tblDolocilaOBRAT_ID.AsInteger);


  if (tblDolocilaGOST_ID.Value<>0) and (Recepcija_prm = 'KRKA_ZDR') then
    tblDolocilaPomembnost.AsString := PomebnostGosta(tblDolocilaGOST_ID.Value)
  else
    tblDolocilaPomembnost.AsString := '';

end;

procedure TdmDolocila.tblDolocilaBeforeCancel(DataSet: TDataSet);
begin
  inherited;
  if tblDolocila.State=dsInsert then begin
    dmStoritveRezervacije.PobrisiStoritveDolocila(tblDolocilaREZERVACIJA_ID.AsInteger,tblDolocilaDOLOCILO_ID.AsInteger);
    if not JeRazbij then
      dmSobeRezervacije.PobrisiSobeDolocila(tblDolocilaREZERVACIJA_ID.AsInteger,tblDolocilaDOLOCILO_ID.AsInteger);
    if RezObroki_prm then
      dlgRezerv_obroki.ZbrisiObroke(tblDolocilaREZERVACIJA_ID.AsInteger,tblDolocilaDOLOCILO_ID.AsInteger,tblDolocilaDATUM_ZAC.AsDateTime, dmDolocila.tblDolocilaDATUM_KON.AsDateTime, true);

    if g_ModulOpombe then
      frmOpombeDolocila.BrisanjeVsehOpomb(4,tblDolocilaREZERVACIJA_ID.AsInteger,tblDolocilaDOLOCILO_ID.AsInteger);

  end;
end;

function TdmDolocila.PodajVrednostRezervacije (Rez,Dol, VrsS, StorId, CenAi : Integer; var Valuta : integer; ID_OdrasliOtrok:Integer) : double;
var
  dmSQL1 : TdmSql;
  Stavek : string;
  Vrednost,Vr_odbitka, ProcentPopusta, ProcentDodatni, AgPopust : Double;
  StDni,Dni,DovoljenPop,Cenik_ai : Integer;
  Kapac,KolikoDodatni : Integer;
  SU_OK,DPL_OK : boolean;
  SifraDPL, SifraSU,CurDol : Integer;
  CenaDPL, CenaSU : Double;

  Koliko_oseb,Koliko_sob,Na_sobo : integer;
  Zaseda_lez, FiksnaCena : string;


  function NiDovoljenaProvizija(VS,S_ID : integer) : boolean;
  begin
    Result := false;
    try
      dmsql.query('select NI_PROVIZIJA from storitev '+
                  ' where vrsta_storitve = '+IntToStr(VS) +
                    ' and storitev_id = '+IntToStr(S_ID),'dbRecepc');

      if not dmSQL.SQL.EOF then
        Result := dmSQL.SQL.FieldByName('NI_PROVIZIJA').AsInteger = 1;
    except
    end;
  end;

  function PopustZaOtroka : Double;
  var
    OK : boolean;
  begin
    Result := 0;
    if (Recepcija_prm = 'CATEZ') OR PopustObrat_prm then begin
      try
        dmsql.query(KonvertSQL.Prevedi_SQL(
                    'SELECT decode(nvl(POPUST_OBRAT.ODSTOTEK,0),0,POPUST.ODSTOTEK,POPUST_OBRAT.ODSTOTEK) ODSTOTEK '+
                     ' FROM POPUST,POPUST_OBRAT WHERE POPUST.VRSTA='+#39+'P'+#39+
                      ' AND POPUST.POPUST_ID=POPUST_OBRAT.POPUST_ID '+
                      ' AND POPUST_OBRAT.OBRAT_ID='+IntToStr(dmSQL1.SQL.FieldByName('OBRAT_ID').AsInteger) +
                      ' AND POPUST.LETO_OD > 0 and POPUST.LETO_DO < 99 '+
                  ' order by POPUST.DODATNO_L,POPUST.POPUST_ID'),'dbRecepc');

        OK := (not dmsql.Prazno);
      except
        OK := false;
      end;
    end
    else
      OK := false;

    try
      if not OK then
        dmsql.query('SELECT ODSTOTEK FROM POPUST WHERE VRSTA='+#39+'P'+#39+
                    ' and (OBRAT_ID is null OR OBRAT_ID = '+IntToStr(dmSQL1.SQL.FieldByName('OBRAT_ID').AsInteger)+') '+
                    ' and LETO_OD > 0 and LETO_DO < 99 '+
                    ' order by DODATNO_L,POPUST_ID','dbRecepc');

      if not dmSQL.SQL.EOF then
        Result := dmSQL.SQL.FieldByName('ODSTOTEK').AsFloat;
    except
    end;
  end;

  function PopustZaDodatni : Double;
  begin
    Result := 0;
    try
      dmsql.query('SELECT ODSTOTEK FROM POPUST WHERE VRSTA='+#39+'P'+#39+
                  ' and (OBRAT_ID is null OR OBRAT_ID = '+IntToStr(dmSQL1.SQL.FieldByName('OBRAT_ID').AsInteger)+') '+
                  ' and LETO_OD <> 0 and LETO_DO >= 99 '+
                  ' order by DODATNO_L,POPUST_ID','dbRecepc');

      if not dmSQL.SQL.EOF then
        Result := dmSQL.SQL.FieldByName('ODSTOTEK').AsFloat;
    except
    end;
  end;

  function Popust_OK(pop_id : integer; proc : double) : double;
  begin
    Result := proc;
    try
      dmsql.query('select POPUST_ID from POPUST '+
                  ' where VRSTA=''P'' and DODATNO_L=''D'' and lETO_DO>=99 '+
                    ' and POPUST_ID = '+IntToStr(pop_id),'dbRecepc');
      if not dmSQL.SQL.EOF AND (dmSQL.SQL.FieldByName('POPUST_ID').AsInteger = pop_id) then
        Result := 0;
    except
    end;
  end;

  function ValutnaCena(Cena : Double; Val : Integer) : Double;
  begin
    Result := Cena;

    if (Result <> 0) AND (Valuta <> Val) then begin
      if EuroAktiven_prm then begin  { euro - teèajnica }
        if Valuta = VodilnaValuta_prm then
          Result := Result / dmTecaji.VrniTec(Date,1, Val)  {v SIT}
        else begin
          if Val <> VodilnaValuta_prm then
            Result := Result / dmTecaji.VrniTec(Date,1, Val);  {v SIT}

          Result := Result * dmTecaji.VrniTec(Date,1, Valuta);  {v Valuto}
        end;
      end
      else begin
        if Valuta = VodilnaValuta_prm then
          Result := Result * dmTecaji.VrniTec(Date,1, Val)  {v SIT}
        else begin
          if Val <> VodilnaValuta_prm then
            Result := Result * dmTecaji.VrniTec(Date,1, Val);  {v SIT}

          Result := Result / dmTecaji.VrniTec(Date,1, Valuta);  {v Valuto}
        end;
      end;
    end;
  end;

  procedure PodajSifroDPL;
  var
    Val : Integer;

    procedure PodajCeno_DPL;
    var
      Cenik : Integer;
    begin
      { cena iz podanega cenika }
      Cenik := dmSQL1.SQL.FieldByName('POGODBA_ID').AsInteger;
      if dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger = VodilnaValuta_prm then begin
        Val := VodilnaValuta_prm;
        CenaDPL:= CenaStoritveNaDan(Cenik,dmSQL1.SQL.FieldByName('OBRAT_ID').AsInteger,5,SifraDPL,
                                    Val,dmSQL1.SQL.FieldByName('DATUM_ZAC').AsDateTime, Cenik_ai);
      end
      else begin
        Val := dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger;
        CenaDPL:= CenaStoritveNaDan(Cenik,dmSQL1.SQL.FieldByName('OBRAT_ID').AsInteger,5,SifraDPL,
                                    Val,dmSQL1.SQL.FieldByName('DATUM_ZAC').AsDateTime, Cenik_ai);
        if CenaDPL = 0 then begin
          Val := VodilnaValuta_prm;
          CenaDPL:= CenaStoritveNaDan(Cenik,dmSQL1.SQL.FieldByName('OBRAT_ID').AsInteger,5,SifraDPL,
                                      Val,dmSQL1.SQL.FieldByName('DATUM_ZAC').AsDateTime, Cenik_ai);
        end;
      end;

      if CenaDPL = 0 then begin
        { cena iz podanega cenika je 0 --> išèemo iz IND_CENIK }
        if dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger = VodilnaValuta_prm then begin
          Val := VodilnaValuta_prm;
          CenaDPL:= CenaStoritveNaDan(IND_CENIK,dmSQL1.SQL.FieldByName('OBRAT_ID').AsInteger,5,SifraDPL,
                                      Val,dmSQL1.SQL.FieldByName('DATUM_ZAC').AsDateTime, Cenik_ai);
        end
        else begin
          Val := dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger;
          CenaDPL:= CenaStoritveNaDan(IND_CENIK,dmSQL1.SQL.FieldByName('OBRAT_ID').AsInteger,5,SifraDPL,
                                      Val,dmSQL1.SQL.FieldByName('DATUM_ZAC').AsDateTime, Cenik_ai);
          if CenaDPL = 0 then begin
            Val := VodilnaValuta_prm;
            CenaDPL:= CenaStoritveNaDan(IND_CENIK,dmSQL1.SQL.FieldByName('OBRAT_ID').AsInteger,5,SifraDPL,
                                        Val,dmSQL1.SQL.FieldByName('DATUM_ZAC').AsDateTime, Cenik_ai);
          end;
        end;
      end;
    end;

  begin
    SifraDPL := 0;

    dmsql.Query('select STORITEV_ID_DPL from TIP_PROSTOR where TIP_PROSTOR_ID='+IntToStr(dmSQL1.SQL.FieldByName('TIP_PROSTORA').AsInteger), 'DBRECEPC');
    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('STORITEV_ID_DPL').AsInteger<>0) then begin

      SifraDPL := dmSQL.SQL.FieldByName('STORITEV_ID_DPL').AsInteger;

      PodajCeno_DPL;

      CenaDPL := ValutnaCena(CenaDPL, Val);


    end;
  end;

  procedure PodajSifroSU;
  var
    Val : Integer;

    procedure PodajCeno_SU;
    var
      Cenik : Integer;
    begin
      { cena iz podanega cenika }
      Cenik := dmSQL1.SQL.FieldByName('POGODBA_ID').AsInteger;
      if dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger = VodilnaValuta_prm then begin
        Val := VodilnaValuta_prm;
        CenaSU := CenaStoritveNaDan(Cenik,dmSQL1.SQL.FieldByName('OBRAT_ID').AsInteger,5,SifraSU,
                                    Val,dmSQL1.SQL.FieldByName('DATUM_ZAC').AsDateTime, Cenik_ai);
      end
      else begin
        Val := dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger;
        CenaSU := CenaStoritveNaDan(Cenik,dmSQL1.SQL.FieldByName('OBRAT_ID').AsInteger,5,SifraSU,
                                    Val,dmSQL1.SQL.FieldByName('DATUM_ZAC').AsDateTime, Cenik_ai);
        if CenaSU = 0 then begin
          Val := VodilnaValuta_prm;
          CenaSU := CenaStoritveNaDan(Cenik,dmSQL1.SQL.FieldByName('OBRAT_ID').AsInteger,5,SifraSU,
                                      Val,dmSQL1.SQL.FieldByName('DATUM_ZAC').AsDateTime, Cenik_ai);
        end;
      end;

      if CenaSU = 0 then begin
        { cena iz podanega cenika je 0 --> išèemo iz IND_CENIK }
        if dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger = VodilnaValuta_prm then begin
          Val := VodilnaValuta_prm;
          CenaSU := CenaStoritveNaDan(IND_CENIK,dmSQL1.SQL.FieldByName('OBRAT_ID').AsInteger,5,SifraSU,
                                      Val,dmSQL1.SQL.FieldByName('DATUM_ZAC').AsDateTime, Cenik_ai);
        end
        else begin
          Val := dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger;
          CenaSU := CenaStoritveNaDan(IND_CENIK,dmSQL1.SQL.FieldByName('OBRAT_ID').AsInteger,5,SifraSU,
                                      Val,dmSQL1.SQL.FieldByName('DATUM_ZAC').AsDateTime, Cenik_ai);
          if CenaSU = 0 then begin
            Val := VodilnaValuta_prm;
            CenaSU := CenaStoritveNaDan(IND_CENIK,dmSQL1.SQL.FieldByName('OBRAT_ID').AsInteger,5,SifraSU,
                                        Val,dmSQL1.SQL.FieldByName('DATUM_ZAC').AsDateTime, Cenik_ai);
          end;
        end;
      end;
    end;

  begin
    SifraSU := Sif_SU_prm;
    CenaSU := 0;

    dmsql.Query('select STORITEV_ID_SU from TIP_PROSTOR where TIP_PROSTOR_ID='+IntToStr(dmSQL1.SQL.FieldByName('TIP_PROSTORA').AsInteger), 'DBRECEPC');
    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('STORITEV_ID_SU').AsInteger>0) then begin
      SifraSU := dmSQL.SQL.FieldByName('STORITEV_ID_SU').AsInteger;

      PodajCeno_SU;
      if CenaSU=0 then begin
        SifraSU := Sif_SU_prm;
        PodajCeno_SU;
      end;
    end
    else if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('STORITEV_ID_SU').AsInteger<0) then begin
      SifraSU := 0;
    end
    else begin
      SifraSU := Sif_SU_prm;
      PodajCeno_SU;
    end;

    CenaSU := ValutnaCena(CenaSU, Val);

  end;

  function CenikJeLomljen : boolean;
  var
    OK : boolean;
  begin
    Result := false;

    sqlLomljenCenik.Close;
    sqlLomljenCenik.paramByName('Pog').AsInteger:=dmSQL1.SQL.FieldByName('POGODBA_ID').AsInteger;
    sqlLomljenCenik.paramByName('Obrat').AsInteger:=dmSQL1.SQL.FieldByName('OBRAT_ID').AsInteger;
    sqlLomljenCenik.paramByName('Vrsta').AsInteger:=dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger;
    sqlLomljenCenik.paramByName('Stor').AsInteger:=dmSQL1.SQL.FieldByName('STORITEV_ID').AsInteger;
    sqlLomljenCenik.paramByName('Val').AsInteger:=dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger;
    sqlLomljenCenik.paramByName('Dat_Od').AsDateTime:=dmSQL1.SQL.FieldByName('DATUM_ZAC').AsDateTime;
    sqlLomljenCenik.paramByName('Dat_Do').AsDateTime:=dmSQL1.SQL.FieldByName('DATUM_KON').AsDateTime;
    sqlLomljenCenik.Open;

    OK := false;
    while (not sqlLomljenCenik.Eof) AND (not OK) do begin

      OK := (sqlLomljenCenikCENIK_AI.AsInteger <> dmSQL1.SQL.FieldByName('CENIK_AI').AsInteger) AND
            (sqlLomljenCenikCENA.AsFloat <> dmSQL1.SQL.FieldByName('CENA').AsFloat) AND
            (sqlLomljenCenikCENA.AsFloat <> 0);

      if not OK then
        sqlLomljenCenik.Next;
    end;

    Result := OK;
  end;

  procedure ObdelajStoritevLomljenegaCenika;
  var
    Biv : boolean;
    Kolicina,KolicinaOtr : integer;
  begin
    sqlLomljenCenik.First;
    Biv := false;

    while not sqlLomljenCenik.Eof do begin

      Dni := Trunc(sqlLomljenCenikDAT_VELJ_DO.AsDateTime) - Trunc(sqlLomljenCenikDAT_VELJ_OD.AsDateTime);

      if (Recepcija_prm='PALACE') AND (dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger = Paketi) AND
         (dmSQL1.SQL.FieldByName('KOLICINA').AsInteger > dmSQL1.SQL.FieldByName('KOLIKO_OSEB').AsInteger) AND
         (dmSQL1.SQL.FieldByName('KOLIKO_OTROK').AsInteger > 0) then begin
        Kolicina := dmSQL1.SQL.FieldByName('KOLIKO_OSEB').AsInteger;
        KolicinaOtr := dmSQL1.SQL.FieldByName('KOLICINA').AsInteger - dmSQL1.SQL.FieldByName('KOLIKO_OSEB').AsInteger;

        if KolicinaOtr > dmSQL1.SQL.FieldByName('KOLIKO_OTROK').AsInteger then begin
          KolicinaOtr := dmSQL1.SQL.FieldByName('KOLIKO_OTROK').AsInteger;
          Kolicina := dmSQL1.SQL.FieldByName('KOLICINA').AsInteger - KolicinaOtr;
        end;
      end
      else begin
        Kolicina := dmSQL1.SQL.FieldByName('KOLICINA').AsInteger;
        KolicinaOtr := 0;
      end;


      if (dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger = 3) then begin
        Biv := true;
        if dmSQL1.SQL.FieldByName('CENA_NA_SOBO').AsInteger = 1 then begin  { cena sa sobo }
          if (ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=0) then
            Vrednost := Vrednost + (Dni * sqlLomljenCenikCENA.AsFloat *
                                          dmSQL1.SQL.FieldByName('KOLIKO_SOB').AsInteger);
        end
        else begin    { cena na osebo }
          if (ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=0) then begin
            Vrednost := Vrednost + (Dni * sqlLomljenCenikCENA.AsFloat *
                                          (dmSQL1.SQL.FieldByName('KOLIKO_OSEB').AsInteger-KolikoDodatni));

            if KolikoDodatni > 0 then
              Vrednost := Vrednost + (Dni * sqlLomljenCenikCENA.AsFloat *
                                            KolikoDodatni * ProcentDodatni);
          end;

          if RezOtrokPopust_prm then begin
            if (dmSQL1.SQL.FieldByName('KOLIKO_OTROK_1').AsInteger>0) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=1)) then begin
              if dmSQL1.SQL.FieldByName('POPUST_ZNES_1').AsFloat <> 0 then
                Vrednost := Vrednost + (Dni * dmSQL1.SQL.FieldByName('POPUST_ZNES_1').AsFloat *
                                              dmSQL1.SQL.FieldByName('KOLIKO_OTROK_1').AsInteger)
              else
                Vrednost := Vrednost + (Dni * sqlLomljenCenikCENA.AsFloat *
                                              dmSQL1.SQL.FieldByName('KOLIKO_OTROK_1').AsInteger *
                                              (100 - dmSQL1.SQL.FieldByName('POPUST_PROC_1').AsFloat) / 100);
            end;
            if (dmSQL1.SQL.FieldByName('KOLIKO_OTROK_2').AsInteger>0) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=2)) then begin
              if dmSQL1.SQL.FieldByName('POPUST_ZNES_2').AsFloat <> 0 then
                Vrednost := Vrednost + (Dni * dmSQL1.SQL.FieldByName('POPUST_ZNES_2').AsFloat *
                                              dmSQL1.SQL.FieldByName('KOLIKO_OTROK_2').AsInteger)
              else
                Vrednost := Vrednost + (Dni * sqlLomljenCenikCENA.AsFloat *
                                              dmSQL1.SQL.FieldByName('KOLIKO_OTROK_2').AsInteger *
                                              (100 - dmSQL1.SQL.FieldByName('POPUST_PROC_2').AsFloat) / 100);
            end;
            if (dmSQL1.SQL.FieldByName('KOLIKO_OTROK_3').AsInteger>0) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=3))  then begin
              if dmSQL1.SQL.FieldByName('POPUST_ZNES_3').AsFloat <> 0 then
                Vrednost := Vrednost + (Dni * dmSQL1.SQL.FieldByName('POPUST_ZNES_3').AsFloat *
                                              dmSQL1.SQL.FieldByName('KOLIKO_OTROK_3').AsInteger)
              else
                Vrednost := Vrednost + (Dni * sqlLomljenCenikCENA.AsFloat *
                                              dmSQL1.SQL.FieldByName('KOLIKO_OTROK_3').AsInteger *
                                              (100 - dmSQL1.SQL.FieldByName('POPUST_PROC_3').AsFloat) / 100);
            end;
          end
          else if dmSQL1.SQL.FieldByName('KOLIKO_OTROK').AsInteger > 0 then
            Vrednost := Vrednost + (Dni * sqlLomljenCenikCENA.AsFloat *
                                          dmSQL1.SQL.FieldByName('KOLIKO_OTROK').AsInteger * ProcentPopusta);
        end;

      end
      else if (dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger = 4) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=0)) then
        Vrednost := Vrednost + (Dni * ValutnaCena(sqlLomljenCenikCENA.AsFloat,dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger) *
                                      dmSQL1.SQL.FieldByName('KOLICINA').AsInteger)
                                      //dmSQL1.SQL.FieldByName('KOLIKO_OSEB').AsInteger)

      else if (dmSQL1.SQL.FieldByName('OBLIKA_STORITVE').AsInteger = 1) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=0)) then      { !!! }
        Vrednost := Vrednost + (Dni *
                                ValutnaCena(sqlLomljenCenikCENA.AsFloat,dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger)*
                                Kolicina {dmSQL1.SQL.FieldByName('KOLICINA').AsInteger})
      else if ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=0)) then
        Vrednost := Vrednost + (ValutnaCena(sqlLomljenCenikCENA.AsFloat,dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger)*
                                Kolicina {dmSQL1.SQL.FieldByName('KOLICINA').AsInteger});

      sqlLomljenCenik.Next;
    end;
    sqlLomljenCenik.Close;


    if Odbitek_prm AND Biv AND
      ( (dmSQL1.SQL.FieldByName('ODBITEK_DAN').AsInteger = 1) OR
        ((Trunc(dmSQL1.SQL.FieldByName('DATUM_KON').AsDateTime) - Trunc(dmSQL1.SQL.FieldByName('DATUM_ZAC').AsDateTime)) > 1) ) then begin

      dmSQL.Query('select CENIK_SEST.VRSTA_STORITVE,CENIK_SEST.STORITEV_ID, CENIK_SEST.DOVOLJEN_POPUST '+
                  'from CENIK_SEST, CENIK_SESTAV_VR '+
                  'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI '+
                   ' and CENIK_SESTAV_VR.VALUTA_ID = '+IntToStr(dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger) +
                   ' and CENIK_SESTAV_VR.CENA = 0 '+
                   ' and CENIK_SEST.VRSTA_STORITVE > 4 '+
                   ' and CENIK_SEST.CENIK_AI = '+IntToStr(dmSQL1.SQL.FieldByName('CENIK_AI').AsInteger),'dbRecepc');

      while not dmSQL.SQL.EOF do begin

        DovoljenPop := dmSQL.SQL.FieldByName('DOVOLJEN_POPUST').AsInteger; {0-DA, 1-NE}

        Vr_odbitka := VrednostOdbitka(dmSQL1.SQL.FieldByName('OBRAT_ID').AsInteger,
                                      dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
                                      dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger,
                                      dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger,
                                      dmSQL1.SQL.FieldByName('CENIK_AI').AsInteger,
                                      dmSQL1.SQL.FieldByName('DATUM_ZAC').AsDateTime,
                                      dmSQL1.SQL.FieldByName('DATUM_KON').AsDateTime,
                                      dmSQL1.SQL.FieldByName('OBLIKA_PAKETA').AsInteger);

        if AgPopust<>0 then
          Vr_odbitka := Vr_odbitka - (Vr_odbitka*AgPopust/100);


        if dmSQL1.SQL.FieldByName('CENA_NA_SOBO').AsInteger = 1 then begin  { cena sa sobo }

         if (ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=0) then
            Vrednost := Vrednost + (Vr_odbitka * dmSQL1.SQL.FieldByName('KOLIKO_SOB').AsInteger);

        end
        else begin    { cena na osebo }

          if (ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=0) then begin
            Vrednost := Vrednost + (Vr_odbitka * (dmSQL1.SQL.FieldByName('KOLIKO_OSEB').AsInteger-KolikoDodatni));

            if KolikoDodatni > 0 then begin
              if DovoljenPop=0 then
                Vrednost := Vrednost + (Vr_odbitka * KolikoDodatni * ProcentDodatni)
              else
                Vrednost := Vrednost + (Vr_odbitka * KolikoDodatni);
            end;
          end;

          if DovoljenPop=0 then begin
            if RezOtrokPopust_prm then begin
              if (dmSQL1.SQL.FieldByName('KOLIKO_OTROK_1').AsInteger>0) AND (dmSQL1.SQL.FieldByName('POPUST_ZNES_1').AsFloat=0) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=1)) then
                Vrednost := Vrednost + (Vr_odbitka * dmSQL1.SQL.FieldByName('KOLIKO_OTROK_1').AsInteger *
                                                     (100 - dmSQL1.SQL.FieldByName('POPUST_PROC_1').AsFloat) / 100);
              if (dmSQL1.SQL.FieldByName('KOLIKO_OTROK_2').AsInteger>0) AND (dmSQL1.SQL.FieldByName('POPUST_ZNES_2').AsFloat=0) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=2)) then
                Vrednost := Vrednost + (Vr_odbitka * dmSQL1.SQL.FieldByName('KOLIKO_OTROK_2').AsInteger *
                                                     (100 - dmSQL1.SQL.FieldByName('POPUST_PROC_2').AsFloat) / 100);
              if (dmSQL1.SQL.FieldByName('KOLIKO_OTROK_3').AsInteger>0) AND (dmSQL1.SQL.FieldByName('POPUST_ZNES_3').AsFloat=0) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=3)) then
                Vrednost := Vrednost + (Vr_odbitka * dmSQL1.SQL.FieldByName('KOLIKO_OTROK_3').AsInteger *
                                                     (100 - dmSQL1.SQL.FieldByName('POPUST_PROC_3').AsFloat) / 100);
            end
            else if dmSQL1.SQL.FieldByName('KOLIKO_OTROK').AsInteger > 0 then
              Vrednost := Vrednost + (Vr_odbitka * dmSQL1.SQL.FieldByName('KOLIKO_OTROK').AsInteger * ProcentPopusta);
          end
          else if dmSQL1.SQL.FieldByName('KOLIKO_OTROK').AsInteger > 0 then
            Vrednost := Vrednost + (Vr_odbitka * dmSQL1.SQL.FieldByName('KOLIKO_OTROK').AsInteger);

        end;

        dmSQL.SQL.Next;
      end;
    end;
  end;

  procedure ObdelajBivanjeRezervacije;
  var
    Kolicina,KolicinaOtr : integer;
  begin
    sqlCenaS.Close;
    sqlCenaS.paramByName('Pog').AsInteger:=dmSQL1.SQL.FieldByName('POGODBA_ID').AsInteger;
    sqlCenaS.paramByName('Obrat').AsInteger:=dmSQL1.SQL.FieldByName('OBRAT_ID').AsInteger;
    sqlCenaS.paramByName('Vrsta').AsInteger:=dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger;
    sqlCenaS.paramByName('Stor').AsInteger:=dmSQL1.SQL.FieldByName('STORITEV_ID').AsInteger;
    sqlCenaS.paramByName('Val').AsInteger:=dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger;
    sqlCenaS.paramByName('Dat_od').AsDateTime:=dmSQL1.SQL.FieldByName('DATUM_ZAC').AsDateTime;
    sqlCenaS.paramByName('Dat_do').AsDateTime:=dmSQL1.SQL.FieldByName('DATUM_KON').AsDateTime;
    sqlCenaS.paramByName('Dni').AsInteger:=Trunc(dmSQL1.SQL.FieldByName('DATUM_KON').AsDateTime) - Trunc(dmSQL1.SQL.FieldByName('DATUM_ZAC').AsDateTime);
    sqlCenaS.Open;

    Dni := Trunc(dmSQL1.SQL.FieldByName('DATUM_KON').AsDateTime) - Trunc(dmSQL1.SQL.FieldByName('DATUM_ZAC').AsDateTime);

    if (Recepcija_prm='PALACE') AND (dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger = Paketi) AND
       (dmSQL1.SQL.FieldByName('KOLICINA').AsInteger > dmSQL1.SQL.FieldByName('KOLIKO_OSEB').AsInteger) AND
       (dmSQL1.SQL.FieldByName('KOLIKO_OTROK').AsInteger > 0) then begin
      Kolicina := dmSQL1.SQL.FieldByName('KOLIKO_OSEB').AsInteger;
      KolicinaOtr := dmSQL1.SQL.FieldByName('KOLICINA').AsInteger - dmSQL1.SQL.FieldByName('KOLIKO_OSEB').AsInteger;

      if KolicinaOtr > dmSQL1.SQL.FieldByName('KOLIKO_OTROK').AsInteger then begin
        KolicinaOtr := dmSQL1.SQL.FieldByName('KOLIKO_OTROK').AsInteger;
        Kolicina := dmSQL1.SQL.FieldByName('KOLICINA').AsInteger - KolicinaOtr;
      end;
    end
    else begin
      Kolicina := dmSQL1.SQL.FieldByName('KOLICINA').AsInteger;
      KolicinaOtr := 0;
    end;


    if (dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger = 3) then begin
      if dmSQL1.SQL.FieldByName('CENA_NA_SOBO').AsInteger = 1 then begin  { cena sa sobo }
        if (ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=0) then
          Vrednost := Vrednost + (Dni * sqlCenaSCENA.AsFloat *
                                        dmSQL1.SQL.FieldByName('KOLIKO_SOB').AsInteger);
      end
      else begin    { cena na osebo }
        if (ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=0) then begin
          Vrednost := Vrednost + (Dni * sqlCenaSCENA.AsFloat *
                                        (dmSQL1.SQL.FieldByName('KOLIKO_OSEB').AsInteger-KolikoDodatni));

          if KolikoDodatni > 0 then
            Vrednost := Vrednost + (Dni * sqlCenaSCENA.AsFloat *
                                          KolikoDodatni * ProcentDodatni);
        end;

        if RezOtrokPopust_prm then begin
          if (dmSQL1.SQL.FieldByName('KOLIKO_OTROK_1').AsInteger>0) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=1)) then begin
            if dmSQL1.SQL.FieldByName('POPUST_ZNES_1').AsFloat <> 0 then
              Vrednost := Vrednost + (Dni * dmSQL1.SQL.FieldByName('POPUST_ZNES_1').AsFloat *
                                            dmSQL1.SQL.FieldByName('KOLIKO_OTROK_1').AsInteger)
            else
              Vrednost := Vrednost + (Dni * sqlCenaSCENA.AsFloat *
                                            dmSQL1.SQL.FieldByName('KOLIKO_OTROK_1').AsInteger *
                                            (100 - dmSQL1.SQL.FieldByName('POPUST_PROC_1').AsFloat) / 100);
          end;
          if (dmSQL1.SQL.FieldByName('KOLIKO_OTROK_2').AsInteger>0) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=2)) then begin
            if dmSQL1.SQL.FieldByName('POPUST_ZNES_2').AsFloat <> 0 then
              Vrednost := Vrednost + (Dni * dmSQL1.SQL.FieldByName('POPUST_ZNES_2').AsFloat *
                                            dmSQL1.SQL.FieldByName('KOLIKO_OTROK_2').AsInteger)
            else
              Vrednost := Vrednost + (Dni * sqlCenaSCENA.AsFloat *
                                            dmSQL1.SQL.FieldByName('KOLIKO_OTROK_2').AsInteger *
                                            (100 - dmSQL1.SQL.FieldByName('POPUST_PROC_2').AsFloat) / 100);
          end;
          if (dmSQL1.SQL.FieldByName('KOLIKO_OTROK_3').AsInteger>0) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=3))  then begin
            if dmSQL1.SQL.FieldByName('POPUST_ZNES_3').AsFloat <> 0 then
              Vrednost := Vrednost + (Dni * dmSQL1.SQL.FieldByName('POPUST_ZNES_3').AsFloat *
                                            dmSQL1.SQL.FieldByName('KOLIKO_OTROK_3').AsInteger)
            else
              Vrednost := Vrednost + (Dni * sqlCenaSCENA.AsFloat *
                                            dmSQL1.SQL.FieldByName('KOLIKO_OTROK_3').AsInteger *
                                            (100 - dmSQL1.SQL.FieldByName('POPUST_PROC_3').AsFloat) / 100);
          end;
        end
        else if dmSQL1.SQL.FieldByName('KOLIKO_OTROK').AsInteger > 0 then
          Vrednost := Vrednost + (Dni * sqlCenaSCENA.AsFloat *
                                        dmSQL1.SQL.FieldByName('KOLIKO_OTROK').AsInteger * ProcentPopusta);
      end;

    end
    else if (dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger = 4) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=0)) then
      Vrednost := Vrednost + (Dni * ValutnaCena(sqlCenaSCENA.AsFloat,dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger) *
                                    dmSQL1.SQL.FieldByName('KOLICINA').AsInteger)
                                    //dmSQL1.SQL.FieldByName('KOLIKO_OSEB').AsInteger)

    else if (dmSQL1.SQL.FieldByName('OBLIKA_STORITVE').AsInteger = 1) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=0)) then      { !!! }
      Vrednost := Vrednost + (Dni *
                              ValutnaCena(sqlCenaSCENA.AsFloat,dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger)*
                              Kolicina {dmSQL1.SQL.FieldByName('KOLICINA').AsInteger})
    else if ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=0)) then
      Vrednost := Vrednost + (ValutnaCena(sqlCenaSCENA.AsFloat,dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger)*
                              Kolicina {dmSQL1.SQL.FieldByName('KOLICINA').AsInteger});

    if Odbitek_prm AND
      ( (dmSQL1.SQL.FieldByName('ODBITEK_DAN').AsInteger = 1) OR
        ((Trunc(dmSQL1.SQL.FieldByName('DATUM_KON').AsDateTime) - Trunc(dmSQL1.SQL.FieldByName('DATUM_ZAC').AsDateTime)) > 1) ) then begin

      dmSQL.Query('select CENIK_SEST.VRSTA_STORITVE,CENIK_SEST.STORITEV_ID, CENIK_SEST.DOVOLJEN_POPUST '+
                  'from CENIK_SEST, CENIK_SESTAV_VR '+
                  'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI '+
                   ' and CENIK_SESTAV_VR.VALUTA_ID = '+IntToStr(dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger) +
                   ' and CENIK_SESTAV_VR.CENA = 0 '+
                   ' and CENIK_SEST.VRSTA_STORITVE > 4 '+
                   ' and CENIK_SEST.CENIK_AI = '+IntToStr(dmSQL1.SQL.FieldByName('CENIK_AI').AsInteger),'dbRecepc');

      while not dmSQL.SQL.EOF do begin

        DovoljenPop := dmSQL.SQL.FieldByName('DOVOLJEN_POPUST').AsInteger; {0-DA, 1-NE}

        Vr_odbitka := VrednostOdbitka(dmSQL1.SQL.FieldByName('OBRAT_ID').AsInteger,
                                      dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
                                      dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger,
                                      dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger,
                                      dmSQL1.SQL.FieldByName('CENIK_AI').AsInteger,
                                      dmSQL1.SQL.FieldByName('DATUM_ZAC').AsDateTime,
                                      dmSQL1.SQL.FieldByName('DATUM_KON').AsDateTime,
                                      dmSQL1.SQL.FieldByName('OBLIKA_PAKETA').AsInteger);

        if AgPopust<>0 then
          Vr_odbitka := Vr_odbitka - (Vr_odbitka*AgPopust/100);


        if dmSQL1.SQL.FieldByName('CENA_NA_SOBO').AsInteger = 1 then begin  { cena sa sobo }

         if (ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=0) then
            Vrednost := Vrednost + (Vr_odbitka * dmSQL1.SQL.FieldByName('KOLIKO_SOB').AsInteger);

        end
        else begin    { cena na osebo }

          if (ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=0) then begin
            Vrednost := Vrednost + (Vr_odbitka * (dmSQL1.SQL.FieldByName('KOLIKO_OSEB').AsInteger-KolikoDodatni));

            if KolikoDodatni > 0 then begin
              if DovoljenPop=0 then
                Vrednost := Vrednost + (Vr_odbitka * KolikoDodatni * ProcentDodatni)
              else
                Vrednost := Vrednost + (Vr_odbitka * KolikoDodatni);
            end;
          end;

          if DovoljenPop=0 then begin
            if RezOtrokPopust_prm then begin
              if (dmSQL1.SQL.FieldByName('KOLIKO_OTROK_1').AsInteger>0) AND (dmSQL1.SQL.FieldByName('POPUST_ZNES_1').AsFloat=0) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=1)) then
                Vrednost := Vrednost + (Vr_odbitka * dmSQL1.SQL.FieldByName('KOLIKO_OTROK_1').AsInteger *
                                                     (100 - dmSQL1.SQL.FieldByName('POPUST_PROC_1').AsFloat) / 100);
              if (dmSQL1.SQL.FieldByName('KOLIKO_OTROK_2').AsInteger>0) AND (dmSQL1.SQL.FieldByName('POPUST_ZNES_2').AsFloat=0) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=2)) then
                Vrednost := Vrednost + (Vr_odbitka * dmSQL1.SQL.FieldByName('KOLIKO_OTROK_2').AsInteger *
                                                     (100 - dmSQL1.SQL.FieldByName('POPUST_PROC_2').AsFloat) / 100);
              if (dmSQL1.SQL.FieldByName('KOLIKO_OTROK_3').AsInteger>0) AND (dmSQL1.SQL.FieldByName('POPUST_ZNES_3').AsFloat=0) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=3)) then
                Vrednost := Vrednost + (Vr_odbitka * dmSQL1.SQL.FieldByName('KOLIKO_OTROK_3').AsInteger *
                                                     (100 - dmSQL1.SQL.FieldByName('POPUST_PROC_3').AsFloat) / 100);
            end
            else if dmSQL1.SQL.FieldByName('KOLIKO_OTROK').AsInteger > 0 then
              Vrednost := Vrednost + (Vr_odbitka * dmSQL1.SQL.FieldByName('KOLIKO_OTROK').AsInteger * ProcentPopusta);
          end
          else if dmSQL1.SQL.FieldByName('KOLIKO_OTROK').AsInteger > 0 then
            Vrednost := Vrednost + (Vr_odbitka * dmSQL1.SQL.FieldByName('KOLIKO_OTROK').AsInteger);

        end;

        dmSQL.SQL.Next;
      end;
    end;

  end;

  procedure ObdelajStoritevRezervacije;
  var
    Kolicina,KolicinaOtr,Kol_1,Kol_2,Kol_3 : integer;
  begin
    Dni := Trunc(dmSQL1.SQL.FieldByName('DATUM_KON').AsDateTime) - Trunc(dmSQL1.SQL.FieldByName('DATUM_ZAC').AsDateTime);

    if (Recepcija_prm='PALACE') AND (dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger = Paketi) AND
       (dmSQL1.SQL.FieldByName('KOLICINA').AsInteger > dmSQL1.SQL.FieldByName('KOLIKO_OSEB').AsInteger) AND
       (dmSQL1.SQL.FieldByName('KOLIKO_OTROK').AsInteger > 0) then begin
      Kolicina := dmSQL1.SQL.FieldByName('KOLIKO_OSEB').AsInteger;
      KolicinaOtr := dmSQL1.SQL.FieldByName('KOLICINA').AsInteger - dmSQL1.SQL.FieldByName('KOLIKO_OSEB').AsInteger;

      if KolicinaOtr > dmSQL1.SQL.FieldByName('KOLIKO_OTROK').AsInteger then begin
        KolicinaOtr := dmSQL1.SQL.FieldByName('KOLIKO_OTROK').AsInteger;
        Kolicina := dmSQL1.SQL.FieldByName('KOLICINA').AsInteger - KolicinaOtr;
      end;

      if KolicinaOtr > 0 then begin
        if KolicinaOtr>=dmSQL1.SQL.FieldByName('KOLIKO_OTROK_1').AsInteger then
          Kol_1 := dmSQL1.SQL.FieldByName('KOLIKO_OTROK_1').AsInteger
        else
          Kol_1 := KolicinaOtr;

        if KolicinaOtr-Kol_1>=dmSQL1.SQL.FieldByName('KOLIKO_OTROK_2').AsInteger then
          Kol_2 := dmSQL1.SQL.FieldByName('KOLIKO_OTROK_2').AsInteger
        else
          Kol_2 := KolicinaOtr-Kol_1;

        if KolicinaOtr-Kol_1-Kol_2>=dmSQL1.SQL.FieldByName('KOLIKO_OTROK_3').AsInteger then
          Kol_3 := dmSQL1.SQL.FieldByName('KOLIKO_OTROK_3').AsInteger
        else
          Kol_3 := KolicinaOtr-Kol_1-Kol_2;
      end;
    end
    else begin
      Kolicina := dmSQL1.SQL.FieldByName('KOLICINA').AsInteger;
      KolicinaOtr := 0;
    end;


    if (dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger = 3) then begin
      if dmSQL1.SQL.FieldByName('CENA_NA_SOBO').AsInteger = 1 then begin  { cena sa sobo }
        if (ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=0) then
          Vrednost := Vrednost + (Dni * dmSQL1.SQL.FieldByName('CENA').AsFloat *
                                        dmSQL1.SQL.FieldByName('KOLIKO_SOB').AsInteger);
      end
      else begin    { cena na osebo }
        if (ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=0) then begin
          Vrednost := Vrednost + (Dni * dmSQL1.SQL.FieldByName('CENA').AsFloat *
                                        (dmSQL1.SQL.FieldByName('KOLIKO_OSEB').AsInteger-KolikoDodatni));

          if KolikoDodatni > 0 then
            Vrednost := Vrednost + (Dni * dmSQL1.SQL.FieldByName('CENA').AsFloat *
                                          KolikoDodatni * ProcentDodatni);
        end;

        if RezOtrokPopust_prm then begin
          if (dmSQL1.SQL.FieldByName('KOLIKO_OTROK_1').AsInteger>0) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=1)) then begin
            if dmSQL1.SQL.FieldByName('POPUST_ZNES_1').AsFloat <> 0 then
              Vrednost := Vrednost + (Dni * dmSQL1.SQL.FieldByName('POPUST_ZNES_1').AsFloat *
                                            dmSQL1.SQL.FieldByName('KOLIKO_OTROK_1').AsInteger)
            else
              Vrednost := Vrednost + (Dni * dmSQL1.SQL.FieldByName('CENA').AsFloat *
                                            dmSQL1.SQL.FieldByName('KOLIKO_OTROK_1').AsInteger *
                                            (100 - dmSQL1.SQL.FieldByName('POPUST_PROC_1').AsFloat) / 100);
          end;
          if (dmSQL1.SQL.FieldByName('KOLIKO_OTROK_2').AsInteger>0) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=2)) then begin
            if dmSQL1.SQL.FieldByName('POPUST_ZNES_2').AsFloat <> 0 then
              Vrednost := Vrednost + (Dni * dmSQL1.SQL.FieldByName('POPUST_ZNES_2').AsFloat *
                                            dmSQL1.SQL.FieldByName('KOLIKO_OTROK_2').AsInteger)
            else
              Vrednost := Vrednost + (Dni * dmSQL1.SQL.FieldByName('CENA').AsFloat *
                                            dmSQL1.SQL.FieldByName('KOLIKO_OTROK_2').AsInteger *
                                            (100 - dmSQL1.SQL.FieldByName('POPUST_PROC_2').AsFloat) / 100);
          end;
          if (dmSQL1.SQL.FieldByName('KOLIKO_OTROK_3').AsInteger>0) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=3)) then
            if dmSQL1.SQL.FieldByName('POPUST_ZNES_3').AsFloat <> 0 then
              Vrednost := Vrednost + (Dni * dmSQL1.SQL.FieldByName('POPUST_ZNES_3').AsFloat *
                                            dmSQL1.SQL.FieldByName('KOLIKO_OTROK_3').AsInteger)
            else
              Vrednost := Vrednost + (Dni * dmSQL1.SQL.FieldByName('CENA').AsFloat *
                                            dmSQL1.SQL.FieldByName('KOLIKO_OTROK_3').AsInteger *
                                            (100 - dmSQL1.SQL.FieldByName('POPUST_PROC_3').AsFloat) / 100);
        end
        else if dmSQL1.SQL.FieldByName('KOLIKO_OTROK').AsInteger > 0 then
          Vrednost := Vrednost + (Dni * dmSQL1.SQL.FieldByName('CENA').AsFloat *
                                        dmSQL1.SQL.FieldByName('KOLIKO_OTROK').AsInteger * ProcentPopusta);
      end;

    end
    else if (dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger = 4) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=0)) then
      Vrednost := Vrednost + (Dni * ValutnaCena(dmSQL1.SQL.FieldByName('CENA').AsFloat,dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger) *
                                    dmSQL1.SQL.FieldByName('KOLICINA').AsInteger)
                               //     dmSQL1.SQL.FieldByName('KOLIKO_OSEB').AsInteger)

    else if (dmSQL1.SQL.FieldByName('OBLIKA_STORITVE').AsInteger = 1) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=0)) then      { !!! }
      Vrednost := Vrednost + (Dni *
                              ValutnaCena(dmSQL1.SQL.FieldByName('CENA').AsFloat,dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger)*
                              Kolicina {dmSQL1.SQL.FieldByName('KOLICINA').AsInteger})
    else if ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=0)) then
      Vrednost := Vrednost + (ValutnaCena(dmSQL1.SQL.FieldByName('CENA').AsFloat,dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger)*
                              Kolicina {dmSQL1.SQL.FieldByName('KOLICINA').AsFloat});


    if Odbitek_prm AND (dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger = 3) AND
      ( (dmSQL1.SQL.FieldByName('ODBITEK_DAN').AsInteger = 1) OR (Dni > 1) ) then begin

      dmSQL.Query('select CENIK_SEST.VRSTA_STORITVE,CENIK_SEST.STORITEV_ID, CENIK_SEST.DOVOLJEN_POPUST '+
                  'from CENIK_SEST, CENIK_SESTAV_VR '+
                  'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI '+
                   ' and CENIK_SESTAV_VR.VALUTA_ID = '+IntToStr(dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger) +
                   ' and CENIK_SESTAV_VR.CENA = 0 '+
                   ' and CENIK_SEST.VRSTA_STORITVE > 4 '+
                   ' and CENIK_SEST.CENIK_AI = '+IntToStr(dmSQL1.SQL.FieldByName('CENIK_AI').AsInteger),'dbRecepc');

      while not dmSQL.SQL.EOF do begin

        DovoljenPop := dmSQL.SQL.FieldByName('DOVOLJEN_POPUST').AsInteger; {0-DA, 1-NE}

        Vr_odbitka := VrednostOdbitka(dmSQL1.SQL.FieldByName('OBRAT_ID').AsInteger,
                                      dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
                                      dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger,
                                      dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger,
                                      dmSQL1.SQL.FieldByName('CENIK_AI').AsInteger,
                                      dmSQL1.SQL.FieldByName('DATUM_ZAC').AsDateTime,
                                      dmSQL1.SQL.FieldByName('DATUM_KON').AsDateTime,
                                      dmSQL1.SQL.FieldByName('OBLIKA_PAKETA').AsInteger);

        if AgPopust<>0 then
          Vr_odbitka := Vr_odbitka - (Vr_odbitka*AgPopust/100);


        if dmSQL1.SQL.FieldByName('CENA_NA_SOBO').AsInteger = 1 then begin  { cena sa sobo }

          if (ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=0) then
            Vrednost := Vrednost + (Vr_odbitka * dmSQL1.SQL.FieldByName('KOLIKO_SOB').AsInteger);

        end
        else begin    { cena na osebo }
          if (ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=0) then begin
            Vrednost := Vrednost + (Vr_odbitka * (dmSQL1.SQL.FieldByName('KOLIKO_OSEB').AsInteger-KolikoDodatni));

            if KolikoDodatni > 0 then begin
              if DovoljenPop=0 then
                Vrednost := Vrednost + (Vr_odbitka * KolikoDodatni * ProcentDodatni)
              else
                Vrednost := Vrednost + (Vr_odbitka * KolikoDodatni);
            end;
          end;

          if DovoljenPop=0 then begin
            if RezOtrokPopust_prm then begin
              if (dmSQL1.SQL.FieldByName('KOLIKO_OTROK_1').AsInteger>0) AND (dmSQL1.SQL.FieldByName('POPUST_ZNES_1').AsFloat=0) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=1)) then
                Vrednost := Vrednost + (Vr_odbitka * dmSQL1.SQL.FieldByName('KOLIKO_OTROK_1').AsInteger *
                                                     (100 - dmSQL1.SQL.FieldByName('POPUST_PROC_1').AsFloat) / 100);
              if (dmSQL1.SQL.FieldByName('KOLIKO_OTROK_2').AsInteger>0) AND (dmSQL1.SQL.FieldByName('POPUST_ZNES_2').AsFloat=0) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=2)) then
                Vrednost := Vrednost + (Vr_odbitka * dmSQL1.SQL.FieldByName('KOLIKO_OTROK_2').AsInteger *
                                                     (100 - dmSQL1.SQL.FieldByName('POPUST_PROC_2').AsFloat) / 100);
              if (dmSQL1.SQL.FieldByName('KOLIKO_OTROK_3').AsInteger>0) AND (dmSQL1.SQL.FieldByName('POPUST_ZNES_3').AsFloat=0) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=3)) then
                Vrednost := Vrednost + (Vr_odbitka * dmSQL1.SQL.FieldByName('KOLIKO_OTROK_3').AsInteger *
                                                     (100 - dmSQL1.SQL.FieldByName('POPUST_PROC_3').AsFloat) / 100);
            end
            else if dmSQL1.SQL.FieldByName('KOLIKO_OTROK').AsInteger > 0 then
              Vrednost := Vrednost + (Vr_odbitka * dmSQL1.SQL.FieldByName('KOLIKO_OTROK').AsInteger * ProcentPopusta);
          end
          else if dmSQL1.SQL.FieldByName('KOLIKO_OTROK').AsInteger > 0 then
            Vrednost := Vrednost + (Vr_odbitka * dmSQL1.SQL.FieldByName('KOLIKO_OTROK').AsInteger);

        end;

        dmSQL.SQL.Next;
      end;
    end

    else if KolicinaOtr > 0 then begin
      if dmSQL1.SQL.FieldByName('OBLIKA_STORITVE').AsInteger <> 1 then
        Dni := 1;

      if RezOtrokPopust_prm then begin
        if (Kol_1>0) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=1)) then
          Vrednost := Vrednost + (Dni * dmSQL1.SQL.FieldByName('CENA').AsFloat *
                                        Kol_1 *
                                        (100 - Popust_OK(dmSQL1.SQL.FieldByName('POP_ID_1').AsInteger, dmSQL1.SQL.FieldByName('POPUST_PROC_1').AsFloat)) / 100);
        if (Kol_2>0) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=2)) then
          Vrednost := Vrednost + (Dni * dmSQL1.SQL.FieldByName('CENA').AsFloat *
                                        Kol_2 *
                                        (100 - Popust_OK(dmSQL1.SQL.FieldByName('POP_ID_2').AsInteger, dmSQL1.SQL.FieldByName('POPUST_PROC_2').AsFloat)) / 100);
        if (Kol_3>0) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=3)) then
          Vrednost := Vrednost + (Dni * dmSQL1.SQL.FieldByName('CENA').AsFloat *
                                        Kol_3 *
                                        (100 - Popust_OK(dmSQL1.SQL.FieldByName('POP_ID_3').AsInteger, dmSQL1.SQL.FieldByName('POPUST_PROC_3').AsFloat)) / 100);

{        if (dmSQL1.SQL.FieldByName('KOLIKO_OTROK_1').AsInteger>0) AND (KolicinaOtr>=dmSQL1.SQL.FieldByName('KOLIKO_OTROK_1').AsInteger) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=1)) then
          Vrednost := Vrednost + (Dni * dmSQL1.SQL.FieldByName('CENA').AsFloat *
                                        dmSQL1.SQL.FieldByName('KOLIKO_OTROK_1').AsInteger *
                                        (100 - dmSQL1.SQL.FieldByName('POPUST_PROC_1').AsFloat) / 100);
        if (dmSQL1.SQL.FieldByName('KOLIKO_OTROK_2').AsInteger>0) AND (KolicinaOtr>=dmSQL1.SQL.FieldByName('KOLIKO_OTROK_2').AsInteger) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=2)) then
          Vrednost := Vrednost + (Dni * dmSQL1.SQL.FieldByName('CENA').AsFloat *
                                        dmSQL1.SQL.FieldByName('KOLIKO_OTROK_2').AsInteger *
                                        (100 - dmSQL1.SQL.FieldByName('POPUST_PROC_2').AsFloat) / 100);
        if (dmSQL1.SQL.FieldByName('KOLIKO_OTROK_3').AsInteger>0) AND (KolicinaOtr>=dmSQL1.SQL.FieldByName('KOLIKO_OTROK_3').AsInteger) AND ((ID_OdrasliOtrok=-1)or(ID_OdrasliOtrok=3)) then
          Vrednost := Vrednost + (Dni * dmSQL1.SQL.FieldByName('CENA').AsFloat *
                                        dmSQL1.SQL.FieldByName('KOLIKO_OTROK_3').AsInteger *
                                        (100 - dmSQL1.SQL.FieldByName('POPUST_PROC_3').AsFloat) / 100);}
      end
      else if dmSQL1.SQL.FieldByName('KOLIKO_OTROK').AsInteger > 0 then
        Vrednost := Vrednost + (Dni * dmSQL1.SQL.FieldByName('CENA').AsFloat *
                                      KolicinaOtr * ProcentPopusta);
    end;
  end;


begin
  dmSQL1:=TdmSql.Create(nil);

  Vrednost := 0;

  Stavek := 'select REZERV_DOLOCILA.DOLOCILO_ID, REZERV_DOLOCILA.DATUM_ZAC, REZERV_DOLOCILA.DATUM_KON, '+
                   'REZERV_DOLOCILA.VRSTA_PROSTORA, REZERV_DOLOCILA.TIP_PROSTORA, '+
                   'REZERV_DOLOCILA.KOLIKO_SOB, '+
                   'REZERV_DOLOCILA.KOLIKO_OSEB - nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0) '+
                                               '- nvl(REZERV_DOLOCILA.KOLIKO_OTROK_1,0) '+
                                               '- nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0) KOLIKO_OSEB, '+
	           'nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0) + '+
                   'nvl(REZERV_DOLOCILA.KOLIKO_OTROK_1,0) + '+
                   'nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0) KOLIKO_OTROK, '+
	           'nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0) as KOLIKO_OTROK_1, POPUST_PROC as POPUST_PROC_1, POPUST_ZNES as POPUST_ZNES_1, '+
	           'nvl(REZERV_DOLOCILA.KOLIKO_OTROK_1,0) as KOLIKO_OTROK_2, POPUST_PROC_1 as POPUST_PROC_2, POPUST_ZNES_1 as POPUST_ZNES_2, '+
	           'nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0) as KOLIKO_OTROK_3, POPUST_PROC_2 as POPUST_PROC_3 , POPUST_ZNES_2 as POPUST_ZNES_3, '+
                   'POPUST_ID as POP_ID_1, POPUST_ID_1 as POP_ID_2, POPUST_ID_2 as POP_ID_3, '+
                   'REZERV_DOLOCILA.ALI_ZASEDA_LEZ, REZERV_STORITVE.VRSTA_STORITVE, REZERV_STORITVE.STORITEV_ID, '+
                   'REZERV_STORITVE.POGODBA_ID, REZERV_STORITVE.CENIK_AI, REZERV_STORITVE.OBLIKA_STORITVE, '+
	                 'REZERV_STORITVE.KOLICINA, VALUTA_ID, REZERV_STORITVE.OBRAT_ID, REZERV_STORITVE.AG_POPUST_ODS, REZERV_STORITVE.FIKSNA_CENA, '+
                   'STORITEV.ODBITEK_DAN, STORITEV.OBLIKA_PAKETA, STORITEV.CENA_NA_SOBO, '+
	                 'decode(REZERV_STORITVE.VRSTA_STORITVE,3,REZERV_STORITVE.CENA/nvl(CENIK_SEST.KOLICINA,1),'+
                                                           'REZERV_STORITVE.CENA) CENA '+
             ' from REZERV_DOLOCILA,'+
                   'REZERV_STORITVE LEFT OUTER JOIN CENIK_SEST ON case when REZERV_STORITVE.VRSTA_STORITVE=3 then REZERV_STORITVE.CENIK_AI else 0 end = CENIK_SEST.CENIK_AI '+
                                                           ' and nvl(CENIK_SEST.VRSTA_STORITVE,1) = 1 '+
                 ', STORITEV '+
//             'where REZERV_STORITVE.CENIK_AI = CENIK_SEST.CENIK_AI(+) '+
             'where REZERV_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE '+
              ' and REZERV_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID '+
              ' and REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STORITVE.REZERVACIJA_ID '+
              ' and REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STORITVE.DOLOCILO_ID '+
              ' and nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S''' +
              ' and REZERV_DOLOCILA.REZERVACIJA_ID = '+IntToStr(Rez);
  if Dol <> 0 then
    Stavek := Stavek + ' and REZERV_DOLOCILA.DOLOCILO_ID = '+IntToStr(Dol);
  if VrsS <> 0 then begin
    if (VrsS = 7) AND (StorId = 0) then
      VrsS := 6;

    if StorId <> 0 then begin
      Stavek := Stavek + ' and REZERV_STORITVE.VRSTA_STORITVE = '+IntToStr(VrsS)+
                         ' and REZERV_STORITVE.STORITEV_ID = '+IntToStr(StorId);
      if (VrsS = 3) AND (CenAi<>0) then
        Stavek := Stavek + ' and REZERV_STORITVE.CENIK_AI = '+IntToStr(CenAi);
    end
    else if VrsS = 4 then begin
      Stavek := Stavek + ' and (REZERV_STORITVE.VRSTA_STORITVE = '+IntToStr(VrsS)+' or (REZERV_STORITVE.VRSTA_STORITVE = 5 and STORITEV.NI_PROVIZIJA=1))';
    end
    else if VrsS = 6 then
      Stavek := Stavek + ' and STORITEV.POPUST_VRSTA in (6,7) '
    else
      Stavek := Stavek + ' and STORITEV.POPUST_VRSTA = '+IntToStr(VrsS);
  end;

  Stavek := Stavek + ' order by REZERV_DOLOCILA.DOLOCILO_ID,REZERV_STORITVE.VRSTA_STORITVE ';

  try
    dmSQL1.Query(KonvertSQL.Prevedi_SQL(Stavek),'dbRecepc');

    while not dmSQL1.SQL.EOF do begin
      CurDol := dmSQL1.SQL.FieldByName('DOLOCILO_ID').AsInteger;

      StDni := Trunc(dmSQL1.SQL.FieldByName('DATUM_KON').AsDateTime) - Trunc(dmSQL1.SQL.FieldByName('DATUM_ZAC').AsDateTime);
      Koliko_oseb := dmSQL1.SQL.FieldByName('KOLIKO_OSEB').AsInteger;
      Koliko_sob := dmSQL1.SQL.FieldByName('KOLIKO_SOB').AsInteger;
      Zaseda_lez := dmSQL1.SQL.FieldByName('ALI_ZASEDA_LEZ').AsString;
      Na_sobo := dmSQL1.SQL.FieldByName('CENA_NA_SOBO').AsInteger;
      Valuta := dmSQL1.SQL.FieldByName('VALUTA_ID').AsInteger;
      AgPopust := dmSQL1.SQL.FieldByName('AG_POPUST_ODS').AsFloat;
      FiksnaCena := dmSQL1.SQL.FieldByName('FIKSNA_CENA').AsString;

      if (not RezOtrokPopust_prm) AND (dmSQL1.SQL.FieldByName('KOLIKO_OTROK').AsInteger > 0) then
        ProcentPopusta := (100 - PopustZaOtroka) / 100
      else
        ProcentPopusta := 0;

      Kapac := dmTipiProstorov.KapacitetaSobe(dmSQL1.SQL.FieldByName('VRSTA_PROSTORA').AsInteger,
                                              dmSQL1.SQL.FieldByName('TIP_PROSTORA').AsInteger);
      KolikoDodatni := 0;
      if dmSQL1.SQL.FieldByName('KOLIKO_OSEB').AsInteger >
         (dmSQL1.SQL.FieldByName('KOLIKO_SOB').AsInteger*Kapac) then begin

        KolikoDodatni := dmSQL1.SQL.FieldByName('KOLIKO_OSEB').AsInteger -
                         (dmSQL1.SQL.FieldByName('KOLIKO_SOB').AsInteger*Kapac);
        ProcentDodatni := (100 - PopustZaDodatni) / 100;
      end;

      SU_OK := false;
      DPL_OK:= false;
      SifraDPL := 0;
      SifraSU  := 0;

      if (Na_sobo = 0) then
        PodajSifroDPL;

      if (Na_sobo = 0) AND (Sif_SU_prm<>0) then
        PodajSifroSU;

      if (SifraDPL<>0) AND (SifraDPL=SifraSU) then
        SifraSU := 0;


      while (not dmSQL1.SQL.EOF) AND (CurDol = dmSQL1.SQL.FieldByName('DOLOCILO_ID').AsInteger) do begin

        if (not DPL_OK) then
          DPL_OK := (dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger=5) AND
                    (dmSQL1.SQL.FieldByName('STORITEV_ID').AsInteger=SifraDPL);

        if (Sif_SU_prm<>0) AND (not SU_OK) then
          SU_OK := (dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger=5) AND
                   (dmSQL1.SQL.FieldByName('STORITEV_ID').AsInteger=SifraSU);

        if (dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger = 3) AND (FiksnaCena<>'D'){(AgPopust=0)} then
          ObdelajBivanjeRezervacije

        else if LomiCenik_prm AND
           ( ((dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger in [3,4]) AND (FiksnaCena<>'D'){(AgPopust=0)}) OR
             ((dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger>4) AND
              (dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger<>Paketi) AND
              (dmSQL1.SQL.FieldByName('OBLIKA_STORITVE').AsInteger=1))
           ) AND
           CenikJeLomljen then
          ObdelajStoritevLomljenegaCenika

        else
          ObdelajStoritevRezervacije;


        dmSQL1.SQL.Next;
      end;

      if VrsS <> 4 then begin
        if (SifraDPL<>0) AND (Vrednost<>0) AND (not DPL_OK) then begin
          if DoplacTP_NaOsebo_prm then
            Vrednost := Vrednost + (StDni * Koliko_oseb * CenaDPL)
          else
            Vrednost := Vrednost + (StDni * Koliko_sob * CenaDPL);
        end;

        if (Sif_SU_prm<>0) AND (SifraSU<>0) AND (Vrednost<>0) AND (Koliko_oseb = Koliko_sob) AND (Zaseda_lez<>'D') AND
                                                (Na_sobo <>1) AND (not SU_OK) then
          Vrednost := Vrednost + (StDni * Koliko_oseb * CenaSU);
      end
      else if VrsS = 4 then begin
        if (SifraDPL<>0) AND (Vrednost<>0) AND (not DPL_OK) AND NiDovoljenaProvizija(5,SifraDPL) then begin
          if DoplacTP_NaOsebo_prm then
            Vrednost := Vrednost + (StDni * Koliko_oseb * CenaDPL)
          else
            Vrednost := Vrednost + (StDni * Koliko_sob * CenaDPL);
        end;

        if (Sif_SU_prm<>0) AND (SifraSU<>0) AND (Vrednost<>0) AND (Koliko_oseb = Koliko_sob) AND (Zaseda_lez<>'D') AND
                                                (Na_sobo <>1) AND (not SU_OK) AND NiDovoljenaProvizija(5,SifraSU) then
          Vrednost := Vrednost + (StDni * Koliko_oseb * CenaSU);
      end;
    end;

  except
      on e:exception do begin
        Showmessage('NAPAKA:' + e.message );
      end;
  end;

  Result := Vrednost;

  dmSQL1.Free;
  dmSQL1:=Nil;
end;


function TdmDolocila.VrednostRezervacije(Rez,Dol, VS : integer; Verzija : string; var Valuta : integer) : double;
var
  StatusPopust : string;
begin
  try
    sqlVrednostRez.Close;
    if VS<>0 then begin

      if VS in [6,7] then
        StatusPopust := '6,7'
//      else if VS in [11,12] then
//        StatusPopust := '11,12'
      else
        StatusPopust := IntToStr(VS);

      sqlVrednostRez.SQL.Text :=
        'select sum( '+
           'case when VRSTA_STORITVE=3 AND CENA_NA_SOBO=1 then '+
             'KOLIKO_SOB * CENA '+
             '+ '+
             'KOL_OTROK_1 * case when POP_ZNES_1<>0 then POP_ZNES_1 else 0 end '+
             '+ '+
             'KOL_OTROK_2 * case when POP_ZNES_2<>0 then POP_ZNES_2 else 0 end '+
             '+ '+
             'KOL_OTROK_3 * case when POP_ZNES_3<>0 then POP_ZNES_3 else 0 end '+
           'else '+
             'case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA end * CENA '+
             '+ '+
             'case when VRSTA_STORITVE=3 then KOL_OTROK_1 else 0 end * case when POP_ZNES_1<>0 then POP_ZNES_1 else CENA * ((100-POP_PROC_1) / 100) end '+
             '+ '+
             'case when VRSTA_STORITVE=3 then KOL_OTROK_2 else 0 end * case when POP_ZNES_2<>0 then POP_ZNES_2 else CENA * ((100-POP_PROC_2) / 100) end '+
             '+ '+
             'case when VRSTA_STORITVE=3 then KOL_OTROK_3 else 0 end * case when POP_ZNES_3<>0 then POP_ZNES_3 else CENA * ((100-POP_PROC_3) / 100) end '+
           ' end) as VRED '+
        'from ( '+
        'select R.*,STORITEV.CENA_NA_SOBO from ( '+
        sqlVrRez_osn.SQL.Text +
        ') R '+
        ' inner join STORITEV on R.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE '+
                           ' and R.STORITEV_ID = STORITEV.STORITEV_ID '+
                           ' and STORITEV.POPUST_VRSTA in ('+StatusPopust+')'+
                           ' and coalesce(STORITEV.NI_POPUST,0)<>1 '+
        ') V';
    end
    else
      sqlVrednostRez.SQL.Text :=
        'select sum( '+
           'case when VRSTA_STORITVE=3 AND CENA_NA_SOBO=1 then '+
             'KOLIKO_SOB * CENA '+
             '+ '+
             'KOL_OTROK_1 * case when POP_ZNES_1<>0 then POP_ZNES_1 else 0 end '+
             '+ '+
             'KOL_OTROK_2 * case when POP_ZNES_2<>0 then POP_ZNES_2 else 0 end '+
             '+ '+
             'KOL_OTROK_3 * case when POP_ZNES_3<>0 then POP_ZNES_3 else 0 end '+
           'else '+
             'case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA end * CENA '+
             '+ '+
             'case when VRSTA_STORITVE=3 then KOL_OTROK_1 else 0 end * case when POP_ZNES_1<>0 then POP_ZNES_1 else CENA * ((100-POP_PROC_1) / 100) end '+
             '+ '+
             'case when VRSTA_STORITVE=3 then KOL_OTROK_2 else 0 end * case when POP_ZNES_2<>0 then POP_ZNES_2 else CENA * ((100-POP_PROC_2) / 100) end '+
             '+ '+
             'case when VRSTA_STORITVE=3 then KOL_OTROK_3 else 0 end * case when POP_ZNES_3<>0 then POP_ZNES_3 else CENA * ((100-POP_PROC_3) / 100) end '+
           ' end) as VRED '+
        'from ( '+
        'select R.*,STORITEV.CENA_NA_SOBO from ( '+
        sqlVrRez_osn.SQL.Text +
        ') R '+
        ' inner join STORITEV on R.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE '+
                           ' and R.STORITEV_ID = STORITEV.STORITEV_ID '+
        ') V';

    sqlVrednostRez.paramByName('RezId').AsInteger:=Rez;
    sqlVrednostRez.paramByName('DolId').AsInteger:=Dol;
    sqlVrednostRez.paramByName('Verzija').AsString:=Verzija;
    sqlVrednostRez.Open;

    Result := sqlVrednostRez.FieldByName('VRED').AsFloat;

    Valuta := VodilnaValuta_prm;
  except
  end;
end;



function TdmDolocila.ZapisiRezerv_storitve_DnevneCene(REZERVACIJA_ID, DOLOCILO_ID, OBRAT_ID : integer;
                                                       DATUM_ZAC, DATUM_KON : TDateTime;
                                                       KOLIKO_OSEB, TIP_PROSTORA : integer;
                                                       Pog, VS, S_ID, C_AI, Val : integer;
                                                       Cena, Pop : Double;
                                                       Oblika, Kol, NacObr, Plac, Obrat : integer;
                                                       FiksC : string;
                                                       Obroki: string; SM_Z,SM_K,SM_V, Kol_Z,Kol_K,Kol_V : integer) : boolean;
var
  ZadnjiDatum : TDateTime;
  Kolicina : integer;
begin
  Result := true;
  with dmDolocila do begin

    try
      if VS = 3 then
        Kolicina := KOLIKO_OSEB
      else
        Kolicina := Kol;

      if (Pop<>0) AND (Pop<>100) then
        Cena := Cena * 100 / (100 - Pop);


      if (VS in [3,4]) OR (Oblika=1) then begin   // bivanje, taksa, trajajoèe
        sqlInsertRS_Dnevni.Close;
        sqlInsertRS_Dnevni.ParamByName('Rez_id').AsInteger := REZERVACIJA_ID;
        sqlInsertRS_Dnevni.ParamByName('Dol_Id').AsInteger := DOLOCILO_ID;
        sqlInsertRS_Dnevni.ParamByName('Oseb').AsInteger := Kolicina;
        sqlInsertRS_Dnevni.ParamByName('Popust').AsFloat := Pop;
        sqlInsertRS_Dnevni.ParamByName('Oblika').AsInteger := Oblika;
        sqlInsertRS_Dnevni.ParamByName('Plac').AsInteger := Plac;
        sqlInsertRS_Dnevni.ParamByName('Obrat').AsInteger := Obrat;
        sqlInsertRS_Dnevni.ParamByName('Nac_obr').AsInteger := NacObr;
        sqlInsertRS_Dnevni.ParamByName('Fiks').AsString := FiksC;
        sqlInsertRS_Dnevni.ParamByName('PogId').AsInteger := Pog;
        sqlInsertRS_Dnevni.ParamByName('ObrId').AsInteger := OBRAT_ID;
        sqlInsertRS_Dnevni.ParamByName('DatOd').AsDateTime:= DATUM_ZAC;
        sqlInsertRS_Dnevni.ParamByName('DatDo').AsDateTime:= DATUM_KON-1;
        sqlInsertRS_Dnevni.ParamByName('VS').AsInteger := VS;
        sqlInsertRS_Dnevni.ParamByName('SId').AsInteger := S_ID;
        sqlInsertRS_Dnevni.ParamByName('ValId').AsInteger := Val;
        sqlInsertRS_Dnevni.ParamByName('TP_Id').AsInteger := TIP_PROSTORA;
        sqlInsertRS_Dnevni.ParamByName('Cena').AsFloat := Cena;

        sqlInsertRS_Dnevni.ParamByName('Obroki').AsString := Obroki;
        sqlInsertRS_Dnevni.ParamByName('SM_Z').AsInteger := SM_Z;
        sqlInsertRS_Dnevni.ParamByName('SM_K').AsInteger := SM_K;
        sqlInsertRS_Dnevni.ParamByName('SM_V').AsInteger := SM_V;

        sqlInsertRS_Dnevni.ParamByName('Kol_Z').AsInteger := Kol_Z;
        sqlInsertRS_Dnevni.ParamByName('Kol_K').AsInteger := Kol_K;
        sqlInsertRS_Dnevni.ParamByName('Kol_V').AsInteger := Kol_V;

        sqlInsertRS_Dnevni.ExecSQL;

        Result := (sqlInsertRS_Dnevni.RowsAffected <> 0);

        if sqlInsertRS_Dnevni.RowsAffected < Trunc(DATUM_KON) - Trunc(DATUM_ZAC) then begin
          MessageDlg('Cenik '+NazivCenika(Pog)+' je potekel!',mtError,[mbOk],0);

          dmsql.query('SELECT Max(DATUM) DATUM FROM REZERV_STORITVE_DNEVNI '+
                       'WHERE REZERVACIJA_ID='+IntToStr(REZERVACIJA_ID)+
                       ' AND DOLOCILO_ID='+IntToStr(DOLOCILO_ID)+
                       ' AND VRSTA_STORITVE='+IntToStr(VS)+
                       ' AND STORITEV_ID='+IntToStr(S_ID), 'dbRecepc');
          if not dmsql.Prazno then begin
            ZadnjiDatum := dmsql.sql.fieldbyname('DATUM').AsDateTime;

            sqlPodaljsajRS_Dnevni.Close;
            sqlPodaljsajRS_Dnevni.ParamByName('Rez_Id').AsInteger := REZERVACIJA_ID;
            sqlPodaljsajRS_Dnevni.ParamByName('Dol_Id').AsInteger := DOLOCILO_ID;
            sqlPodaljsajRS_Dnevni.ParamByName('DatOd').AsDateTime := ZadnjiDatum+1;
            sqlPodaljsajRS_Dnevni.ParamByName('DatDo').AsDateTime := DATUM_KON-1;
            sqlPodaljsajRS_Dnevni.ParamByName('Datum').AsDateTime := ZadnjiDatum;
//            sqlPodaljsajRS_Dnevni.ParamByName('DatPak').AsDateTime := DATUM_ZAC;
            sqlPodaljsajRS_Dnevni.ParamByName('TP_Id').AsInteger := TIP_PROSTORA;
            sqlPodaljsajRS_Dnevni.ParamByName('VS').AsInteger := VS;
            sqlPodaljsajRS_Dnevni.ParamByName('S_Id').AsInteger := S_ID;
            sqlPodaljsajRS_Dnevni.ExecSQL;
          end;

          Result := (sqlInsertRS_Dnevni.RowsAffected <> 0) or
                    (sqlPodaljsajRS_Dnevni.RowsAffected <> 0);


          dmKronologija.VpisiKronologijo(0,AppGlob.Uporabnik,Now,
                       'NAPAKA INSERT REZERV_STORITVE_DNEVNI - REZ:'+
                       IntToStr(REZERVACIJA_ID)+'/'+
                       IntToStr(DOLOCILO_ID)+
                       ' - cenik potekel:' + IntToStr(Pog)+'- vpis '+
                                             IntToStr(sqlInsertRS_Dnevni.RowsAffected)+'/'+
                                             IntToStr(sqlPodaljsajRS_Dnevni.RowsAffected));

        end;

      end
      else begin
        sqlInsertRS_Dnevni.Close;
        sqlInsertRS_Dnevni.ParamByName('Rez_id').AsInteger := REZERVACIJA_ID;
        sqlInsertRS_Dnevni.ParamByName('Dol_Id').AsInteger := DOLOCILO_ID;
        sqlInsertRS_Dnevni.ParamByName('Oseb').AsInteger := Kolicina;
        sqlInsertRS_Dnevni.ParamByName('Popust').AsFloat := Pop;
        sqlInsertRS_Dnevni.ParamByName('Oblika').AsInteger := Oblika;
        sqlInsertRS_Dnevni.ParamByName('Plac').AsInteger := Plac;
        sqlInsertRS_Dnevni.ParamByName('Obrat').AsInteger := Obrat;
        sqlInsertRS_Dnevni.ParamByName('Nac_obr').AsInteger := NacObr;
        sqlInsertRS_Dnevni.ParamByName('Fiks').AsString := FiksC;
        sqlInsertRS_Dnevni.ParamByName('PogId').AsInteger := Pog;
        sqlInsertRS_Dnevni.ParamByName('ObrId').AsInteger := OBRAT_ID;
        sqlInsertRS_Dnevni.ParamByName('DatOd').AsDateTime:= DATUM_ZAC;
        sqlInsertRS_Dnevni.ParamByName('DatDo').AsDateTime:= DATUM_ZAC;
        sqlInsertRS_Dnevni.ParamByName('VS').AsInteger := VS;
        sqlInsertRS_Dnevni.ParamByName('SId').AsInteger := S_ID;
        sqlInsertRS_Dnevni.ParamByName('ValId').AsInteger := Val;
        sqlInsertRS_Dnevni.ParamByName('TP_Id').AsInteger := TIP_PROSTORA;
        sqlInsertRS_Dnevni.ParamByName('Cena').AsFloat := Cena;

        sqlInsertRS_Dnevni.ParamByName('Obroki').AsString := Obroki;
        sqlInsertRS_Dnevni.ParamByName('SM_Z').AsInteger := SM_Z;
        sqlInsertRS_Dnevni.ParamByName('SM_K').AsInteger := SM_K;
        sqlInsertRS_Dnevni.ParamByName('SM_V').AsInteger := SM_V;

        sqlInsertRS_Dnevni.ParamByName('Kol_Z').AsInteger := Kol_Z;
        sqlInsertRS_Dnevni.ParamByName('Kol_K').AsInteger := Kol_K;
        sqlInsertRS_Dnevni.ParamByName('Kol_V').AsInteger := Kol_V;

        sqlInsertRS_Dnevni.ExecSQL;

      end;
    except
      on E:exception do begin
        dmKronologija.VpisiKronologijo(0,AppGlob.Uporabnik,Now,
                     'NAPAKA INSERT REZERV_STORITVE_DNEVNI - REZ:'+
                     IntToStr(REZERVACIJA_ID)+'/'+
                     IntToStr(DOLOCILO_ID)+ ' - ' + E.message);
      end;
    end;
  end;
end;



procedure TdmDolocila.tblDolocilaFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
  inherited;
  Accept := (tblDolocilaSTATUS.AsString <> 'S') OR OperacijaStorno;
end;


function TdmDolocila.NajdiHtmlMedKomentarji (pHTML: WideString; pStartString, pEndString: string): WideString;
var
  STORITVE_REGEX: string;
  regexpr: TRegEx;
  match: TMatch;
  midend: string;
begin
  if pHTML <> '' then
  begin
    midend := '';
    if pEndString <> '' then
    begin
      if pEndString.StartsWith('<!--',True) and pEndString.EndsWith('-->',True)
        then midend := pEndString.Substring(Length('<!--'), Length(pEndString) - Length('<!--') - Length('-->'));
    end;
    STORITVE_REGEX := pStartString + '([^<]*(?:<(?!!--' + midend + '-->)[^<]*)*)' + pEndString;
    regexpr := TRegEx.Create(STORITVE_REGEX,[roIgnoreCase,roMultiline]);
    match := regexpr.Match(pHTML);
    if match.Success
      then Result := match.Value
      else Result := '';
  end
  else Result := '';

end;

function TdmDolocila.ObstajaQRznesek(pHTML: WideString): String;
var
  QRKODA_REGEX: string;
  regexpr: TRegEx;
  match: TMatch;
  midend: string;
begin
  if pHTML <> '' then
  begin
    QRKODA_REGEX := '\$\$231\{((?:##|\$\$)\d+)\}';
    regexpr := TRegEx.Create(QRKODA_REGEX,[roIgnoreCase,roMultiline]);
    match := regexpr.Match(pHTML);
    if match.Success
      then Result := match.Groups[1].Value
      else Result := '';
  end
  else Result := '';

end;


// Dokumenti


end.


