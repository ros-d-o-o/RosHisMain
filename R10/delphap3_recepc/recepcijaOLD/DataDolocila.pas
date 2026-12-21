unit DataDolocila;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DataDolocilaOsnova, DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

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
    tblDol_OpombeOPOMBA2: TMemoField;
    tblDol_OpombeOPOMBA_G: TMemoField;
    tblDolocilaSteviloOseb: TStringField;
    tblDol_OpombeOPOMBA_Z2: TMemoField;
    tblDolocilatpN: TStringField;
    sqlCenaS: TFDQuery;
    sqlCenaSVREDNOST: TFloatField;
    sqlCenaSCENA: TFloatField;
    sqlCenaS_MsSql: TFDQuery;
    FloatField3: TFloatField;
    FloatField4: TFloatField;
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
  private
    { Private declarations }
    FPrejsnjiObrat       : Integer;
    FPrejsnjeObdobjeOd   : TDateTime;
    FPrejsnjeObdobjeDo   : TDateTime;
    FPrejsnjiTipSobe     : Integer;
    FPrejsnjiM_Z         : Integer;

    FPrejsnjiP_ID,FPrejsnjiPP_ID,FPrejsnjiD_ID,FPrejsnjiTG_ID,FPrejsnjiTP_ID,FPrejsnjiPK_ID,FPrejsnjiTT : integer;
    FPrejsnjiG_ID : Double;
    FPrejsnjiNAZ,FPrejsnjiSG,FPrejsnjiO_P,FPrejsnjiO_O,FPrejsnjiO,FPrejsnjiD,FPrejsnjiF,FPrejsnjiZL,
    FPrejsnjiO1,FPrejsnjiO2,FPrejsnjiOG,FPrejsnjiOZ,FPrejsnjiOZ2 : string;


    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
    { napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
      'naziv=seznam polj za kljuc' }
    procedure PopraviGosta; { popravi naziv in spol }
 public
    { Public declarations }
    JeKopija,JeRazbij,JeDirekt : boolean;
    StOsnSob_razbij : integer;
    OpombaJePolna : boolean;
    RecKopija : array[0..3000] of Char;
    DatumZac_direkt,DatumKon_direkt : TDateTime;
    TipProstor_direkt : Integer;

    FPrejsnjeSteviloSob  : Integer;
    FPrejsnjeSteviloOseb : Integer;

    PrvoSteviloSob  : Integer;
    PrvoSteviloOseb : Integer;

    function NovaSifraSQL(Rezervacija:Integer):Integer;

    function  SinhronizirajTabelo:Boolean;

    procedure StorniranjeDolocila(var R_prehod : Integer);

    procedure PopraviKontingent;

    procedure SpremembaStatusaDolocila(St1,St2 : string; NaPotrjeno:Boolean);
    procedure SpremembaStatusaDolocilRezervacije(St1,St2 : string; NaPotrjeno:Boolean);

    procedure SpremembaPogodbeDolocilRezervacije(Rez, Pog,Part, TT : LongInt);

    procedure IzpisVWord(Kaj,RezDol_id : Integer; Seznam,Mail : boolean);
    procedure PosliMail_html(Rez,JS : integer; Naziv_OS, Email_OS, Email_gost, PotW : string);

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

  end;

var
  dmDolocila: TdmDolocila;

implementation

uses
  DataRezervacije, DataSobeRezervacije, DataStoritveRezervacije, AppGlob, 
  DataProstori, RecpWord, RecpGlob, DataGosti, FormIzbiraDokumenta, IniFiles, 
  DataSQL, DataTipiProstorov, DataGostiIzbira, DataKronologija, UnitListeREC, 
  Global_params, UnitKonvertSQL, DataStor_Cenik, DataTecaji, DialogDolocila, 
  FormQR_Delfin_poloznica, DataPlacilaRez, UnitPrevod, DialogRezervacije, 
  StrFunc, DialogRezerv_obroki, FormQR_Delfin_poloznica_upn;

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
  Dat1_pog,Dat2_pog : TDateTime;
  Stat_pog,Op1,Op2 : string;
  ObrTT, TG, TP, PK : Integer;

  procedure KopirajPodatke;
  var
    SifRez,SifDol,
    SifRez_osn,SifDol_osn : Integer;

    procedure KopirajStoritve;
    begin
      with dmStoritveRezervacije do begin
        try
          dmSQL.Exec('INSERT INTO REZERV_STORITVE '+
                               '( REZERVACIJA_ID, DOLOCILO_ID, VRSTA_STORITVE, STORITEV_ID, '+
                                 'POGODBA_ID, VALUTA_ID, AG_POPUST_ODS, OBRAT_ID, '+
                                 'CENA, CENIK_AI, OBLIKA_STORITVE, KOLICINA, PLACNIK ) '+
                     '(select '+IntToStr(tblDolocila['REZERVACIJA_ID'])+','+
                                IntToStr(tblDolocila['DOLOCILO_ID'])+','+
                                'VRSTA_STORITVE, STORITEV_ID, '+
                                'POGODBA_ID, VALUTA_ID, AG_POPUST_ODS, OBRAT_ID, '+
                                'CENA, CENIK_AI, OBLIKA_STORITVE, KOLICINA, PLACNIK '+
                      'from REZERV_STORITVE '+
                      'where REZERVACIJA_ID='+IntToStr(SifRez_osn)+
                       ' AND DOLOCILO_ID='+IntToStr(SifDol_osn)+')', 'dbRecepc');
        except
        end;
      end;
    end;

    procedure KopirajObroke;
    begin
      try
        if JeRazbij then
          dmSQL.Exec('insert into PRIJAVA_OBROKI '+
                           '(OBRAT_ID, DATUM, PRIJAVA_ID, KOLICINA_Z, KOLICINA_K, KOLICINA_V, '+
                            'DIETA, FLAMBE, REZERVACIJA_ID, DOLOCILO_ID) '+
                    '(select OBRAT_ID, DATUM'+
                          ', '+IntToStr(tblDolocilaKOLIKO_OSEB.AsInteger)+
                          ', decode(KOLICINA_Z,0,0,'+IntToStr(tblDolocilaKOLIKO_OSEB.AsInteger)+')'+
                          ', decode(KOLICINA_K,0,0,'+IntToStr(tblDolocilaKOLIKO_OSEB.AsInteger)+')'+
                          ', decode(KOLICINA_V,0,0,'+IntToStr(tblDolocilaKOLIKO_OSEB.AsInteger)+')'+
                          ', DIETA, FLAMBE, '+
                            IntToStr(tblDolocila['REZERVACIJA_ID'])+','+
                            IntToStr(tblDolocila['DOLOCILO_ID'])+
                      ' from PRIJAVA_OBROKI '+
                      'where REZERVACIJA_ID='+IntToStr(SifRez_osn)+
                       ' AND DOLOCILO_ID='+IntToStr(SifDol_osn)+')', 'dbRecepc')
        else
          dmSQL.Exec('insert into PRIJAVA_OBROKI '+
                           '(OBRAT_ID, DATUM, PRIJAVA_ID, KOLICINA_Z, KOLICINA_K, KOLICINA_V, '+
                            'DIETA, FLAMBE, REZERVACIJA_ID, DOLOCILO_ID) '+
                    '(select OBRAT_ID, DATUM, PRIJAVA_ID, KOLICINA_Z, KOLICINA_K, KOLICINA_V, '+
                            'DIETA, FLAMBE, '+
                            IntToStr(tblDolocila['REZERVACIJA_ID'])+','+
                            IntToStr(tblDolocila['DOLOCILO_ID'])+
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

        dlgDolocila.Memo1.Text := TrimRight(tblDolocilaOPOMBA.AsString + tblDol_OpombeOPOMBA2.AsString);
        dlgDolocila.Memo2.Text := TrimRight(tblDol_OpombeOPOMBA_G.AsString);
        dlgDolocila.Memo4.Text := TrimRight(tblDolocilaOPOMBA_Z.AsString + tblDol_OpombeOPOMBA_Z2.AsString);
        OpombaJePolna := true;
     { end; }
    end;

  begin
    SifRez := tblDolocilaREZERVACIJA_ID.AsInteger;
    SifDol := tblDolocilaDOLOCILO_ID.AsInteger;

    Move(RecKopija,tblDolocila.ActiveBuffer[0],tblDolocila.RecordSize);

    SifRez_osn := tblDolocilaREZERVACIJA_ID.AsInteger;
    SifDol_osn := tblDolocilaDOLOCILO_ID.AsInteger;

    tblDolocila['REZERVACIJA_ID'] := SifRez;
    tblDolocila['DOLOCILO_ID'] := SifDol;
    tblDolocila['STATUS'] := '';
    tblDolocila['KORISTI_OSEB']:= 0;
    if tblDolocila['VRSTA_PROSTORA'] = null then
      tblDolocila['VRSTA_PROSTORA'] := 0;


    if JeRazbij then begin
      tblDolocila['KOLIKO_SOB']:= 1;
//      tblDolocila['KOLIKO_OSEB']:= 0;
      tblDolocila['KOLIKO_OSEB'] := SteviloOseb;
      tblDolocila['KOLIKO_OTROK'] := 0;
      tblDolocila['KOLIKO_OTROK_1'] := 0;
      tblDolocila['KOLIKO_OTROK_2'] := 0;
      tblDolocila['POPUST_ID']:= null;
      tblDolocila['POPUST_ID_1']:= null;
      tblDolocila['POPUST_ID_2']:= null;
      tblDolocila['POPUST_PROC']:= null;
      tblDolocila['POPUST_PROC_1']:= null;
      tblDolocila['POPUST_PROC_2']:= null;
    end;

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

  function PodatkiIzPogodbe(Pog : LongInt; var D1,D2 : TDateTime; var Obr : Integer;
                            var Stat,O1,O2 : string; var t_g,t_p,p_k : integer) : boolean;
  begin
    Result := false;
    try
      dmSQL.Query('select DAT_VELJ_OD,DAT_VELJ_DO, STATUS, OPOMBE,OPOMBA2, NAC_OBR_TT, TIP_GOST_ID, TIP_PROGRAM_ID, TIP_PK_ID '+
                   ' from POGODBA where POGODBA_ID='+IntToStr(Pog), 'dbRecepc');
      if not dmSQL.Prazno then begin
        Result := true;
        D1 := dmSQL.SQL.FieldByName('DAT_VELJ_OD').AsDateTime;
        D2 := dmSQL.SQL.FieldByName('DAT_VELJ_DO').AsDateTime;
        Stat:= dmSQL.SQL.FieldByName('STATUS').AsString;
        Obr:= dmSQL.SQL.FieldByName('NAC_OBR_TT').AsInteger;
        O1 := dmSQL.SQL.FieldByName('OPOMBE').AsString;
        O2 := dmSQL.SQL.FieldByName('OPOMBA2').AsString;
        t_g:= dmSQL.SQL.FieldByName('TIP_GOST_ID').AsInteger;
        t_p:= dmSQL.SQL.FieldByName('TIP_PROGRAM_ID').AsInteger;
        p_k:= dmSQL.SQL.FieldByName('TIP_PK_ID').AsInteger;
      end;
    except
    end;
  end;

begin
  inherited;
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

  if ((Recepcija_prm<>'BLED_GHT') AND (not DefDrzavaNullRez_prm)) OR (tblDolocilaPARTNER_ID.AsInteger = 0) then
    tblDolocila['DRZAVA_ID']  := dmGlaveRezervacij.tblGlaveRezervacij['DRZAVA_ID'];

  dmGlaveRezervacij.JeKongres := false;
  if (dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger <> 0) AND
     PodatkiIzPogodbe(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger,
                      Dat1_pog,Dat2_pog, ObrTT, Stat_pog, Op1,Op2,
                      TG, TP, PK) then begin

    dmGlaveRezervacij.JeKongres := JePosebnaPogodba(Stat_pog);
    tblDolocila['NAC_OBR_TT']  := ObrTT;

    if ((Recepcija_prm = 'LARIX') OR PrenosOpombePog_prm) AND (not JeKopija) then begin
 //     tblDolocilaOPOMBA.AsString := Op1;
 //     tblDol_OpombeOPOMBA2.AsString := Op2;
      //tblDolocilaOPOMBA2.AsString := Op2;
      dlgDolocila.Memo1.Text := Op1 + Op2;

      if ((Recepcija_prm='PALACE') OR KopiOpombeRec_G_prm) then
        dlgDolocila.Memo2.Lines := dlgDolocila.Memo1.Lines
      else
        dlgDolocila.Memo2.Text := '';

      if KopiOpombeRec_Z_prm then
        dlgDolocila.Memo4.Lines := dlgDolocila.Memo1.Lines
      else
        dlgDolocila.Memo4.Text := '';

      OpombaJePolna := true;
    end;
  end;

  if dmGlaveRezervacij.JeNapotnica AND (Recepcija_prm = 'DOBRNA') then begin
    tblDolocila['TIP_GOST_ID'] := 1;
    tblDolocila['TIP_PROGRAM_ID'] := 1;
    tblDolocila['TIP_PK_ID'] := 0;
  end
  else if dmGlaveRezervacij.JeNapotnica AND (Recepcija_prm = 'KRKA_ZDR') then begin
    tblDolocila['TIP_GOST_ID'] := 600;
    tblDolocila['TIP_PROGRAM_ID'] := 0;
    tblDolocila['TIP_PK_ID'] := 90;
    tblDolocila['DRZAVA_ID']  := DrzavaDomaci_prm;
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
    if DefTP_nap_prm <> 0 then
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
     (not JeKopija) AND (dmGlaveRezervacij.JeKongres) then begin                         { KONGRES }
    tblDolocila['DATUM_ZAC']    := Dat1_pog;
    tblDolocila['DATUM_KON']    := Dat2_pog;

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

  FPrejsnjiO_P := tblDolocilaTIP_OBROK_P.AsString;
  FPrejsnjiO_O := tblDolocilaTIP_OBROK_O.AsString;
  FPrejsnjiO := tblDolocilaOBROKI.AsString;
  FPrejsnjiD := tblDolocilaDIETA.AsString;
  FPrejsnjiF := tblDolocilaFLAMBE.AsString;
  FPrejsnjiZL := tblDolocilaALI_ZASEDA_LEZ.AsString;

  FPrejsnjiO1 := tblDolocilaOPOMBA.AsString;
  FPrejsnjiO2 := TrimRight(tblDol_OpombeOPOMBA2.AsString);
  FPrejsnjiOG := TrimRight(tblDol_OpombeOPOMBA_G.AsString);
//  FPrejsnjiO2 := tblDolocilaOPOMBA2.AsString;
//  FPrejsnjiOG := tblDolocilaOPOMBA_G.AsString;
  FPrejsnjiOZ := tblDolocilaOPOMBA_Z.AsString;
  FPrejsnjiOZ2:= TrimRight(tblDol_OpombeOPOMBA_Z2.AsString);

end;


procedure TdmDolocila.tblDolocilaBeforePost(DataSet: TDataSet);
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
  Fokus : boolean;
begin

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
end;

procedure TdmDolocila.tblDolocilaAfterPost(DataSet: TDataSet);
var
  Op_2, Op_G : string;
  Rez, Dol : Integer;
  OK : boolean;
begin
  if tblDolocilaSTATUS.AsString = 'S' then exit;

  if not ((TrimRight(FPrejsnjiO2) <> TrimRight(Copy(dlgDolocila.Memo1.Text,256,Length(dlgDolocila.Memo1.Text)-255))) OR
          (TrimRight(FPrejsnjiOG) <> TrimRight(Copy(dlgDolocila.Memo2.Text,1,1000))) OR
          (TrimRight(FPrejsnjiOZ2)<> TrimRight(Copy(dlgDolocila.Memo4.Text,151,Length(dlgDolocila.Memo4.Text)-150)))) then exit;

  OK := true;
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
  if OK then begin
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

begin
  tblDolocila.Edit;
  PrvoSteviloSob  := tblDolocilaKOLIKO_SOB.AsInteger;
  PrvoSteviloOseb := tblDolocilaKOLIKO_OSEB.AsInteger;

  if not PreveriPodatke(False,False) then
    begin
      tblDolocila.Cancel;
      Exit;
    end;

  if ((Recepcija_prm='CATEZ') OR (tblDolocilaKORISTI_OSEB.AsInteger<>0)) AND
     AkontacijaRezervacije(tblDolocilaREZERVACIJA_ID.AsInteger) then begin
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

  dlgDolocila.Memo1.Text := dmDolocila.tblDolocilaOPOMBA.AsString + dmDolocila.tblDol_OpombeOPOMBA2.AsString;
  dlgDolocila.Memo2.Text := dmDolocila.tblDol_OpombeOPOMBA_G.AsString;
  dlgDolocila.Memo4.Text := dmDolocila.tblDolocilaOPOMBA_Z.AsString + dmDolocila.tblDol_OpombeOPOMBA_Z2.AsString;
  {dlgDolocila.Memo1.Text := dmDolocila.tblDolocilaOPOMBA.AsString + dmDolocila.tblDolocilaOPOMBA2.AsString;}
  {dlgDolocila.Memo2.Text := dmDolocila.tblDolocilaOPOMBA_G.AsString;}
  tblDolocilaSTATUS.AsString := 'S';
  tblDolocila.Post;
  if dmGlaveRezervacij.NiPonudba AND (tblDolocilaVRSTA_PROSTORA.AsInteger=0) then
    begin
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

  if Trim(dmGlaveRezervacij.tblGlaveRezervacijNAS_ZNAK.AsString) <> ''
     {dmGlaveRezervacij.IzNapotnice} then begin

    if MessageDlg(PrevedenTekst('Rezervacija je povazana z napotnico. Postavitev napotnice z oznako "Odprta"?'),mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      dmsql.Exec('update NAPOTNICA set STATUS='+#39+'0'+#39+
                 ' where NAPOTNICA_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijNAS_ZNAK.AsInteger), 'dbRecepc');
  end;

  if dmDolocila.tblDolocilaPOGODBA_ID.AsInteger <> 0 then begin
    dmSQL.Query('select STATUS from POGODBA where POGODBA_ID='+IntToStr(dmDolocila.tblDolocilaPOGODBA_ID.AsInteger), 'dbRecepc');
    if (not dmSQL.Prazno) AND JePosebnaPogodba(dmSQL.SQL.FieldByName('STATUS').AsString) then
      PopraviKontingent;
  end;


  R_prehod := 0;
  if dmGlaveRezervacij.NiPonudba AND (tblDolocilaVRSTA_PROSTORA.AsInteger=0) AND CakalnaVrsta_prm then begin

    dmSQL.Query('select REZERV_DOLOCILA.REZERVACIJA_ID as Rezervacija, REZERV_DOLOCILA.DOLOCILO_ID as Dolocilo '+
                 ' from REZERVACIJA, REZERV_DOLOCILA '+
                ' where REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID '+
                  ' and REZERVACIJA.STATUS in ('+#39+'U'+#39+','+#39+'V'+#39+','+#39+'W'+#39+','+#39+'X'+#39+')'+
                  ' and nvl(REZERV_DOLOCILA.STATUS,'+#39+' '+#39+') <> '+#39+'S'+#39+
                  ' and REZERV_DOLOCILA.OBRAT_ID = '+IntToStr(dmDolocila.tblDolocilaOBRAT_ID.AsInteger)+
                  ' and REZERV_DOLOCILA.DATUM_ZAC >= '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime)+
                  ' and REZERV_DOLOCILA.DATUM_KON <= '+FormatSQLDate(dmDolocila.tblDolocilaDATUM_KON.AsDateTime)+
        ' order by REZERV_DOLOCILA.REZERVACIJA_ID', 'dbRecepc');
    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('Rezervacija').AsInteger<>0) then begin

      if MessageDlg(PrevedenTekst('Za sproèšeno obdobje obstaja seznam rezervacij iz èakalne vrste. PRIKAŽI?'),mtConfirmation, [mbYes, mbNo], 0) = mrYes then
        if ListaPonudbenihRezervacij(dmDolocila.tblDolocilaOBRAT_ID.AsInteger,
                                     dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime,
                                     dmDolocila.tblDolocilaDATUM_KON.AsDateTime,
                                     Rez,Dol) then begin
          R_prehod := Rez;
        end;
    end;
  end;
end;

procedure TdmDolocila.PopraviKontingent;
var
  Rez,Dol, Kat : LongInt;
  PrejSteviloSob,PrejSteviloOseb, Stev_S,Stev_O, OsnOseb : Integer;
  Stavek : string;
  OK : boolean;
begin
  with dmDolocila do begin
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

    if (PrejSteviloSob <> Stev_S) OR (PrejSteviloOseb <> Stev_O) then begin

      Stavek :=  'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID '+
                   'from REZERV_DOLOCILA,TIP_PROSTOR '+
                  'where REZERV_DOLOCILA.REZERVACIJA_ID=(SELECT min(REZERVACIJA.REZERVACIJA_ID) '+
                                                         ' FROM REZERVACIJA, REZERV_DOLOCILA '+
                                                        ' WHERE nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S''' +
                                                          ' AND nvl(REZERVACIJA.STATUS,'''+' '+''') = '''+'I''' +
                                                     //     ' AND nvl(REZERVACIJA.STATUS,'''+' '+''') in ('''+'N'+''','''+'I'+''')'+
                                                          ' AND REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID '+
                                                          ' AND REZERVACIJA.POGODBA_ID = '+IntToStr(dmDolocila.tblDolocilaPOGODBA_ID.AsInteger)+') '+
                   ' AND REZERV_DOLOCILA.TIP_PROSTORA=TIP_PROSTOR.TIP_PROSTOR_ID '+
                   ' AND TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
                   ' AND REZERV_DOLOCILA.REZERVACIJA_ID<>'+IntToStr(dmGlaveRezervacij.tblGlaveRezervacij['REZERVACIJA_ID']) +
                   ' AND nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S''';
      if PrejSteviloSob = 0 then
        Stavek := Stavek + ' AND REZERV_DOLOCILA.KOLIKO_SOB > 1 ';


      OK := false;

      { kontrola Tip sobe, datum_zac }
      dmSQL.Query(KonvertSQL.Prevedi_SQL(Stavek +' AND REZERV_DOLOCILA.TIP_PROSTORA = '+IntToStr(tblDolocilaTIP_PROSTORA.AsInteger) +
                                                 ' AND REZERV_DOLOCILA.DATUM_ZAC = '+FormatSQLDate(tblDolocilaDATUM_ZAC.AsDateTime) +
                                                 ' order by REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID'), 'dbRecepc');
      OK := (not dmSQL.Prazno);

      if not OK then begin
      { kontrola Tip sobe }
        dmSQL.Query(KonvertSQL.Prevedi_SQL(Stavek +' AND REZERV_DOLOCILA.TIP_PROSTORA = '+IntToStr(tblDolocilaTIP_PROSTORA.AsInteger) +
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
                                                   ' order by REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID'), 'dbRecepc');
        OK := (not dmSQL.Prazno);
      end;

      if not OK then begin
        dmSQL.Query(KonvertSQL.Prevedi_SQL(Stavek + ' order by REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID'), 'dbRecepc');
        OK := (not dmSQL.Prazno);
      end;

      if OK then begin
        Rez := dmSQL.SQL.FieldByName('REZERVACIJA_ID').AsInteger;
        Dol := dmSQL.SQL.FieldByName('DOLOCILO_ID').AsInteger;

        dmDolocila.TekociPrikaz := Rez;
        tblDolocila.Refresh;
        if tblDolocila.Locate('REZERVACIJA_ID;DOLOCILO_ID', VarArrayOf([Rez,Dol]),[]) then begin
          tblDolocila.Edit;
          OsnOseb := tblDolocilaKOLIKO_OSEB.AsInteger;

          if tblDolocilaKOLIKO_SOB.AsInteger - (Stev_S-PrejSteviloSob) > 1 then begin
            tblDolocilaKOLIKO_SOB.AsInteger := tblDolocilaKOLIKO_SOB.AsInteger - (Stev_S-PrejSteviloSob);
            tblDolocilaKOLIKO_OSEB.AsInteger := OsnOseb -                        (Stev_O-PrejSteviloOseb);
          end
          else begin
            tblDolocilaKOLIKO_SOB.AsInteger := 1;
            {tblDolocilaKOLIKO_OSEB.AsInteger := 1;}
          end;
          if tblDolocilaKOLIKO_OSEB.AsInteger < tblDolocilaKOLIKO_SOB.AsInteger then
            tblDolocilaKOLIKO_OSEB.AsInteger := tblDolocilaKOLIKO_SOB.AsInteger;

          dlgDolocila.Memo1.Text := tblDolocilaOPOMBA.AsString + tblDol_OpombeOPOMBA2.AsString;
          dlgDolocila.Memo2.Text := tblDol_OpombeOPOMBA_G.AsString;
          dlgDolocila.Memo4.Text := tblDolocilaOPOMBA_Z.AsString + tblDol_OpombeOPOMBA_Z2.AsString;
          {dlgDolocila.Memo1.Text := tblDolocilaOPOMBA.AsString + tblDolocilaOPOMBA2.AsString;}
          {dlgDolocila.Memo2.Text := tblDolocilaOPOMBA_G.AsString;}

          tblDolocila.Post;
        end;
        dmDolocila.TekociPrikaz := dmGlaveRezervacij.tblGlaveRezervacij['REZERVACIJA_ID'];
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
      if tblDolocilaSTATUS.AsString <> 'S' then
        SpremembaStatusaDolocila(St1,St2, NaPotrjeno);

      tblDolocila.Next;
    end;
end;

procedure TdmDolocila.SpremembaPogodbeDolocilRezervacije(Rez, Pog,Part, TT : LongInt);
var
  ObrTT, TG,TP,PK : Integer;
  Stavek, Op1,Op2 : string;
begin
  if TT = 99 then
    ObrTT := ObracunTT_prm
  else
    ObrTT := TT;

  TG := 0;
  TP := 0;
  PK := 0;

  if Pog<>0 then begin
    dmSQL.Query('select NAC_OBR_TT,OPOMBE,OPOMBA2, TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID from POGODBA where POGODBA_ID='+IntToStr(Pog), 'dbRecepc');
    if not dmSQL.Prazno then begin
      if TT = 99 then
        ObrTT := dmSQL.SQL.FieldByName('NAC_OBR_TT').AsInteger;
      Op1 := DvaApostrofa(RTrimS(Trim(dmSQL.SQL.FieldByName('OPOMBE').AsString),#$D));
      Op2 := DvaApostrofa(Trim(dmSQL.SQL.FieldByName('OPOMBA2').AsString));

      TG := dmSQL.SQL.FieldByName('TIP_GOST_ID').AsInteger;
      TP := dmSQL.SQL.FieldByName('TIP_PROGRAM_ID').AsInteger;
      PK := dmSQL.SQL.FieldByName('TIP_PK_ID').AsInteger;
    end;
  end;

  Stavek := 'update REZERV_DOLOCILA set POGODBA_ID='+IntToStr(Pog)+
                                     ', PARTNER_ID='+IntToStr(Part)+
                                     ', NAC_OBR_TT='+IntToStr(ObrTT);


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


{  if ((Recepcija_prm = 'LARIX') OR PrenosOpombePog_prm) AND ( (Op1<>'') OR (Op2<>'')) then begin
    dmsql.Exec('update REZERV_DOLOCILA set POGODBA_ID='+IntToStr(Pog)+
                                        ', PARTNER_ID='+IntToStr(Part)+
                                        ', NAC_OBR_TT='+IntToStr(ObrTT)+
                                        ', OPOMBA='+#39+Op1+#39+
                                        ', OPOMBA2='+#39+Op2+#39+
               ' where REZERVACIJA_ID='+IntToStr(Rez), 'dbRecepc');
  end
  else
    dmsql.Exec('update REZERV_DOLOCILA set POGODBA_ID='+IntToStr(Pog)+
                                        ', PARTNER_ID='+IntToStr(Part)+
                                        ', NAC_OBR_TT='+IntToStr(ObrTT)+
               ' where REZERVACIJA_ID='+IntToStr(Rez), 'dbRecepc');
 }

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

function TdmDolocila.SinhronizirajTabelo:Boolean;
begin
  Result := True;
  with dmGlaveRezervacij do
    if UporabiSQL then
      begin
        Result := dmGlaveRezervacij.SinhronizirajTabelo;
        if Result then
          begin
            if MsSql then begin
//              tblDolocila.Refresh;
              tblDolocila.IndexFieldNames := 'REZERVACIJA_ID;DOLOCILO_ID';
              tblDolocila.Refresh;
            end;

            Self.TekociPrikaz := sqlGlaveRezervacij['REZERVACIJA_ID'];

            Result := tblDolocila.Locate('REZERVACIJA_ID;DOLOCILO_ID',
                  VarArrayOf([sqlGlaveRezervacij['REZERVACIJA_ID'],sqlGlaveRezervacij['DOLOCILO_ID']]),
                  []);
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


procedure TdmDolocila.IzpisVWord(Kaj,RezDol_id : Integer; Seznam,Mail : boolean);
{ Izpise tekoce dolocilo. Predpostavlja, da je tudi glava rezervacije postavljena !}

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


var
  PopustiRez : array[1..4] of PopustType;
  StorRez : array[1..15] of StorType;
var
  Vrednost_TT : double;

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
  OP1,OP2,OPG,OPP,OPW,SM_sklic,Z_obr,K_obr,Postrezba,
  Popust,Placilo,PlaciloPlus,PlaciloMinus,TelObr  : string;

  TekociTP,TP,NP,NO,Destinac,OpisStor,OpisBiv,SM,NazivKat,Z_obr_opis,K_obr_opis,NS : widestring;

  Pogodb,Rez,Dol,Kategorija,StOseb,StSob,StNocitev, StOdrasli, StOtrok,
  Valuta_id, OsebaID, Cenik_id : Integer;
  Referenca, Naziv_Nosilec,Naziv_OS,Oddelek_OS,Tel_OS,Fax_OS,Email_OS,Ura_prih,Ura_odh, StDni : string;
  DanD : string;
  DatumRez : TDateTime;
  Bookmark : TBookmarkStr;
  Rezultat : Variant;
  Cena,CenaTT,Vrednost,ZnizVrednost,Vred_Dajatev,ProcPop : Double;
  Cena_str,C_biv_str,C_tt_str,Vrednost_str,ZnizVrednost_str,Placati_str,VredAvansa_str,VredAvansaEUR_str : string;
  Vrednost_plus_tt_str,ZnizVrednost_plus_tt_str,Placati_plus_tt_str : string;
  Tecaj,VrednostSIT,ZnizVrednostSIT,PlacatiSIT : Double;
  VrednostEUR_str,ZnizVrednostEUR_str,PlacatiEUR_str,CenaBivEUR_str,CenaTT_EUR_str : string;
  Zdrav,Part : string;
  Naz_val,Oznaka_val,OznakaEUR : string;
  JS : integer;
  JeRuscina : boolean;
  Naz_rac,Naz_rez,Opis : widestring;
  OpisObrati,OpisOsebe_obr,OpisCene_obr : string;
// Igor 01.10.2013 >>
  CRM_Gost_id,
// Igor 01.10.2013 <<
  CRM_Nivo,CRM_Stanje, CRM_tekst  : string;
  Cenik_naziv, Cenik_tekst, KontaktObr_tekst, OpombeObr_tekst, Obrat_tekst, Ponudba_tekst, Destinac_tekst : widestring;
  Destinac_id, Firma_id : integer;
  dmSQL1 : TdmSql;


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
      if IzbiraDokumenta('POT','.'+TipDokumenta, FPotZaWord+'VZORCI\*.'+TipDokumenta, Template) then begin
        Template      := FPotZaWord+'VZORCI\'+Template;
        DokumentKoren := FPotZaWord+'DOKUMENT\'+PredponaPOT_prm;
        DokumentKoren_pdf := FPotZaPDF+'DOKUMENT\'+PredponaPOT_prm;
        Result := true;
      end;
    end
    else if Kaj=2 then begin
      if IzbiraDokumenta('OPO','.'+TipDokumenta, FPotZaWord+'VZORCI\*.'+TipDokumenta, Template) then begin
        Template      := FPotZaWord+'VZORCI\'+Template;
        DokumentKoren := FPotZaWord+'DOKUMENT\'+PredponaOPO_prm;
        DokumentKoren_pdf := FPotZaPDF+'DOKUMENT\'+PredponaOPO_prm;
        Result := true;
      end;
    end
    else if Kaj=3 then begin
      if IzbiraDokumenta('BLG','.'+TipDokumenta, FPotZaWord+'VZORCI\*.'+TipDokumenta, Template) then begin
        Template      := FPotZaWord+'VZORCI\'+Template;
        DokumentKoren := FPotZaWord+'DOKUMENT\'+PredponaBLG_prm;
        DokumentKoren_pdf := FPotZaPDF+'DOKUMENT\'+PredponaBLG_prm;
        Result := true;
      end;
    end
    else if Kaj=4 then begin
      if IzbiraDokumenta('PON','.'+TipDokumenta, FPotZaWord+'VZORCI\*.'+TipDokumenta, Template) then begin
        Template      := FPotZaWord+'VZORCI\'+Template;
        DokumentKoren := FPotZaWord+'DOKUMENT\'+PredponaPON_prm;
        DokumentKoren_pdf := FPotZaPDF+'DOKUMENT\'+PredponaPON_prm;
        Result := true;
      end;
    end
    else if Kaj=5 then begin
      if IzbiraDokumenta('STO','.'+TipDokumenta, FPotZaWord+'VZORCI\*.'+TipDokumenta, Template) then begin
        Template      := FPotZaWord+'VZORCI\'+Template;
        DokumentKoren := FPotZaWord+'DOKUMENT\'+PredponaSTO_prm;
        DokumentKoren_pdf := FPotZaPDF+'DOKUMENT\'+PredponaSTO_prm;
        Result := true;
      end;
    end;
  end;

  procedure DolociPolja;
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


    procedure PostaviPodatkeIzDolocila;
    begin
      if tblDolocilaSTATUS.AsString = 'S' then Exit;

      with dmDolocila do begin
        Rezultat := dmSQL.Lookup('SELECT NAZIV,KATEGORIJA_ID,NAZIV_POTRD FROM TIP_PROSTOR '+
                                 'WHERE TIP_PROSTOR_ID='+IntToStr(tblDolocilaTIP_PROSTORA.AsInteger),
                                 tblDolocila.ConnectionName);
        if not dmSQL.Prazno then
          begin
            if JS>1 then
              PodajTujeNaziveStoritve(Firma_id,JS,TipiPros,tblDolocilaTIP_PROSTORA.AsInteger, Naz_rac,Naz_rez);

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
        else
          Gosti := Gosti+', '+tblDolocilaNAZIV_OSEBA.AsString;

        dmStoritveRezervacije.OpisBivanja(Rez,tblDolocilaDOLOCILO_ID.AsInteger, Firma_id,JS, N_S,Cena,Valuta_id);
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
      end;
    end;

    procedure ObdelajPopuste;
    var
      dmSQLtmp : TdmSql;
      Stavek : string;
      I,StatusPop : integer;
      Znesek,VrP,VredPop,SumVredPop : double;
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
              {  'union '+
                'select PARTNER_POPUST.POPUST_ID,POPUST.NAZIV, PARTNER_POPUST.ODSTOTEK, 0 as ZNESEK, POPUST.STATUS, 5 as POZICIJA '+
                 ' from PARTNER_POPUST,POPUST '+
                ' where PARTNER_POPUST.POPUST_ID = POPUST.POPUST_ID '+
                  ' and PARTNER_POPUST.PART_GOST = 0 '+
                  ' and PARTNER_POPUST.PARTNER_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger) +
                  ' and (PARTNER_POPUST.OBRAT_ID is null OR PARTNER_POPUST.OBRAT_ID = '+IntToStr(tblDolocilaOBRAT_ID.AsInteger)+') '+
                  ' and PARTNER_POPUST.POPUST_ID not in (select REZERV_POPUSTI.POPUST_ID '+
                                                         ' from REZERV_POPUSTI '+
                                                        ' where REZERV_POPUSTI.POG_REZ_ID = '+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+') '+ }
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
        Stavek := Stavek + ' order by STATUS,ZNESEK,POZICIJA'
      else
        Stavek := Stavek + ' order by STATUS,ZNESEK desc,POZICIJA';
// Igor 26.03.2013 <<

      dmSQLtmp.Query(KonvertSQL.Prevedi_SQL(Stavek), 'dbRecepc');

      I := 1;
      Naz_rez := '';
      Znesek := Vrednost - Vred_Dajatev;
      SumVredPop := 0;
      StatusPop := 0;

      while (not dmSQLtmp.SQL.Eof) AND (I<=4) do begin

        if StatusPop <> dmSQLtmp.SQL.FieldByName('STATUS').AsInteger then begin
          StatusPop := dmSQLtmp.SQL.FieldByName('STATUS').AsInteger;
          if RezDol_id=0 then
            Znesek := PodajVrednostRezervacije(Rez, 0, dmSQLtmp.SQL.FieldByName('STATUS').AsInteger,0,0, valuta, -1)
          else
            Znesek := PodajVrednostRezervacije(Rez, Dol, dmSQLtmp.SQL.FieldByName('STATUS').AsInteger,0,0, valuta, -1);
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
                         'REZERV_STORITVE.VRSTA_STORITVE, REZERV_STORITVE.STORITEV_ID, STORITEV.NAZIV, '+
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
                                     'STORITEV.NAZIV, REZERV_STORITVE.AG_POPUST_ODS, REZERV_STORITVE.CENA, '+
                                     'REZERV_STORITVE.POGODBA_ID, REZERV_STORITVE.CENIK_AI, '+
                                     'REZERV_STORITVE.OBLIKA_STORITVE, '+
                                     'REZERV_DOLOCILA.DATUM_KON, REZERV_DOLOCILA.DATUM_ZAC '+
                           ' order by REZERV_STORITVE.VRSTA_STORITVE, REZERV_STORITVE.STORITEV_ID';
      end
      else begin
        Stavek := 'select REZERV_DOLOCILA.DOLOCILO_ID, REZERV_STORITVE.VRSTA_STORITVE, REZERV_STORITVE.STORITEV_ID, STORITEV.NAZIV, '+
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
                                     'STORITEV.NAZIV, REZERV_STORITVE.AG_POPUST_ODS, REZERV_STORITVE.CENA, '+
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

      while (not dmSQLtmp.SQL.Eof) AND (I<=15) do begin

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
                PodajTujeNaziveStoritve(Firma_id,JS,dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
                                           dmSQLtmp.SQL.FieldByName('STORITEV_ID').AsInteger, Naz_rac,Naz_rez);

              if Naz_rez<>'' then
                StorRez[I].naziv := Naz_rez
              else if Naz_rac<>'' then
                StorRez[I].naziv := Naz_rac
              else
                StorRez[I].naziv := dmSQLtmp.SQL.FieldByName('NAZIV').AsString;

              if PredponaNazivCenikov_prm AND (JS>1) AND (dmSQLtmp.SQL.FieldByName('POGODBA_ID').AsInteger<SKU_CENIK) then begin
                PodajTujeNaziveStoritve(Firma_id,JS,92,dmSQLtmp.SQL.FieldByName('POGODBA_ID').AsInteger, Naz_rac,Naz_rez);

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
            PodajTujeNaziveStoritve(Firma_id,JS,dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger,
                                       dmSQLtmp.SQL.FieldByName('STORITEV_ID').AsInteger, Naz_rac,Naz_rez);

          if Naz_rez<>'' then
            StorRez[I].naziv := Naz_rez
          else if Naz_rac<>'' then
            StorRez[I].naziv := Naz_rac
          else
            StorRez[I].naziv := dmSQLtmp.SQL.FieldByName('NAZIV').AsString;

          if PredponaNazivCenikov_prm AND (JS>1) AND (dmSQLtmp.SQL.FieldByName('POGODBA_ID').AsInteger<SKU_CENIK) then begin
            PodajTujeNaziveStoritve(Firma_id,JS,92,dmSQLtmp.SQL.FieldByName('POGODBA_ID').AsInteger, Naz_rac,Naz_rez);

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

          //if dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger>=5 then begin
            if dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger>=4 then begin
              StorRez[I].kolic := IntToStr(dmSQLtmp.SQL.FieldByName('KOLICINA').AsInteger);
          //    StorRez[I].cena := FormatFloat('##,###,##0.00', Znesek / dmSQLtmp.SQL.FieldByName('KOLICINA').AsInteger);
            end
            else
              StorRez[I].kolic := IntToStr(dmSQLtmp.SQL.FieldByName('KOLIKO_OSEB').AsInteger);

            StorRez[I].znes := FormatFloat('##,###,##0.00', Znesek);
            if (dmSQLtmp.SQL.FieldByName('VRSTA_STORITVE').AsInteger in [3]) then
              StorRez[I].cena := FormatFloat('##,###,##0.00', Znesek / dmSQLtmp.SQL.FieldByName('KOLIKO_OSEB').AsInteger / StDni);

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

      if (not TT_ok) AND (tblDolocilaNAC_OBR_TT.AsInteger=0) AND (I<=15) then begin

        if JS>1 then
          PodajTujeNaziveStoritve(Firma_id,JS,4,SifraDajatve1_prm, Naz_rac,Naz_rez);

        if Naz_rez<>'' then
          StorRez[I].naziv := Naz_rez
        else if Naz_rac<>'' then
          StorRez[I].naziv := Naz_rac
        else
          StorRez[I].naziv := NazivStoritve(4,SifraDajatve1_prm);

        if (Recepcija_prm='CATEZ') AND (tblDolocilaOBRAT_ID.AsInteger=2211) then
          C_TT := CenaStoritveNaDan(999999,1111,4,SifraDajatve1_prm,Valuta_id,tblDolocilaDATUM_ZAC.AsDateTime, C_ai)
        else
          C_TT := CenaStoritveNaDan(999999,tblDolocilaOBRAT_ID.AsInteger,4,SifraDajatve1_prm,Valuta_id,tblDolocilaDATUM_ZAC.AsDateTime, C_ai);

        StorRez[I].cena := FormatFloat('##,###,##0.00', C_TT);

        StorRez[I].stdni := FloatToStr(Trunc(tblDolocilaDATUM_KON.AsDateTime - tblDolocilaDATUM_ZAC.AsDateTime));
        StorRez[I].kolic := FloatToStr(StOseb);
        Vrednost_TT := C_TT * StOseb * Trunc(tblDolocilaDATUM_KON.AsDateTime - tblDolocilaDATUM_ZAC.AsDateTime);
        StorRez[I].znes := FormatFloat('##,###,##0.00', Vrednost_TT);

        Inc(I);
        if ZahtevaDajatve2_prm AND (SifraDajatve2_prm<>0) AND (Recepcija_prm='LARIX') AND (I<=15) then begin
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
      if (not Prij_OK) AND (SifPrijavnina_prm<>0) AND (PrijavninaNaRez_prm=1) AND (DefoltPrijavnina_prm=1) AND (I<=15) then begin
        Prijavnina := 1;
        OK := false;
        try
          if (dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger<>0) then begin
            dmsql.query(KonvertSQL.Prevedi_SQL(
                        'SELECT PRIJAVNINA FROM POGODBA '+
                        'WHERE POGODBA_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijPOGODBA_ID.AsInteger)),'DBRECEPC');
            if (not dmsql.Prazno) then begin
              if dmsql.sql.fieldbyname('PRIJAVNINA').AsInteger = 0 then begin
                OK := false;
              end
              else begin
                Prijavnina := dmsql.sql.fieldbyname('PRIJAVNINA').AsInteger-1;
                OK := true;
              end;
            end;
          end;


          if not OK  then begin
            dmsql.query(KonvertSQL.Prevedi_SQL(
                        'SELECT PRIJAVNINA FROM TIP_GOST '+
                        'WHERE TIP_GOST_ID='+IntToStr(tblDolocilaTIP_GOST_ID.AsInteger)),'DBRECEPC');

            if not dmsql.Prazno then
              Prijavnina := dmsql.sql.fieldbyname('PRIJAVNINA').AsInteger;
          end;
        except
        end;

        if (Prijavnina = 1) OR
           ((Prijavnina = 2) AND (tblDolocilaNAC_OBR_TT.AsInteger=0)) then begin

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
          StorRez[I].kolic := FloatToStr(StOseb);
          StorRez[I].znes := FormatFloat('##,###,##0.00', C_TT * StOseb);
          Vrednost_TT := Vrednost_TT + (C_TT * StOseb);
        end;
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
      dmGlaveRezervacij.SifraGosta := 0;
      if SAVA_Tocka_prm AND dmGlaveRezervacij.GostIzSifranta AND (dmGlaveRezervacij.SifraGosta<>0) AND
         JeCRM_Gost_1(dmGlaveRezervacij.SifraGosta, Nivo_id, Nivo, CRM_Stanje_gost) then begin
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
      Cenik_tekst := '';
      Destinac_tekst := '';
      KontaktObr_tekst := '';
      OpombeObr_tekst := '';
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

          StrFunc.Replace(CRM_tekst,'$169',CRM_Stanje,false);
        end
        else begin
          StrFunc.Replace(CRM_tekst,'#34',Naziv_OS,false);
        end;
      end;

//------------------------------
      PodajTujeNaziveInOpis(Firma_id,JS,92,Cenik_id, Naz_rez, Opis);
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
        OpombeObr_tekst := Opis;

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

    end;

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
        end
      else
        begin
          GoGa := 'Gospa';
          Nag  := 'Spoštovana gospa';
        end;
      JS := 1;
    end;

    if JeRuscina then
      JS := JS_ruscina_prm
    else if dmGlaveRezervacij.tblGlaveRezervacijJEZIK_SK.AsInteger <> 0 then
      JS := dmGlaveRezervacij.tblGlaveRezervacijJEZIK_SK.AsInteger;

    if (dmGlaveRezervacij.tblGlaveRezervacijSPOL.AsString<>'M') AND
       (dmGlaveRezervacij.tblGlaveRezervacijSPOL.AsString<>'Z') then begin
      GoGa := '';
      Nag  := '';
    end;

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


    dmStoritveRezervacije.OpisBivanja(Rez,Dol,Firma_id,JS, NS,Cena,Valuta_id);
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
    Z_obr_opis := LowerCase(dlgDolocila.cbPrvaStoritev.Items.Strings[Pos(tblDolocilaTIP_OBROK_P.AsString,CrkeStoritve)-1]);
    K_obr_opis := LowerCase(dlgDolocila.cbPrvaStoritev.Items.Strings[Pos(tblDolocilaTIP_OBROK_O.AsString,CrkeStoritve)-1]);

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

    OP1 := Odstrani0A(dmGlaveRezervacij.tblGlaveRezervacijOPOMBA.AsString);
    OP2 := Odstrani0A(tblDolocilaOPOMBA.AsString);
    OPG := Odstrani0A(tblDol_OpombeOPOMBA_G.AsString);
    OPW := Odstrani0A(tblDolocilaOPOMBA_Z.AsString);

    OPP := '';
    if Pogodb <> 0 then begin
      dmSQL.Query('select OPOMBE,OPOMBA2 from POGODBA where POGODBA_ID='+IntToStr(Pogodb), 'dbRecepc');
      if not dmSQL.Prazno then
//        OPP := (dmSQL.SQL.FieldByName('OPOMBE').AsString + dmSQL.SQL.FieldByName('OPOMBA2').AsString);
        OPP := Odstrani0A(dmSQL.SQL.FieldByName('OPOMBE').AsString + dmSQL.SQL.FieldByName('OPOMBA2').AsString);
    end;

    Drzava := Naziv_Drzave(dmGlaveRezervacij.tblGlaveRezervacijDRZAVA_ID.AsInteger);

    Gosti := '';
    TP := '';
    OpisStor := '';
    OpisBiv := '';
    StOseb := 0;
    StSob := 0;
    StNocitev := 0;
    Kategorija := 0;

    if RezDol_id=0 then begin
      Bookmark := dmDolocila.tblDolocila.Bookmark;
      dmDolocila.tblDolocila.First;

      while not dmDolocila.tblDolocila.EOF do begin
        if tblDolocilaSTATUS.AsString <> 'S' then begin

          PostaviPodatkeIzDolocila;

        end;

        dmDolocila.tblDolocila.Next;
      end;
      dmDolocila.tblDolocila.Bookmark := Bookmark;
    end
    else
      PostaviPodatkeIzDolocila;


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


    // Opis - obrat, sob/oseb, storitev, cena
    PodajOpisePoObratih;


    if RezDol_id=0 then
      Vrednost := dmDolocila.PodajVrednostRezervacije(Rez, 0, 0,0,0, Valuta_id, -1)
    else
      Vrednost := dmDolocila.PodajVrednostRezervacije(Rez, Dol, 0,0,0, Valuta_id, -1);


    Naz_val := NazivValute(Valuta_id, Oznaka_val);

    Popust  := '';

    if JePopustDovoljen(RezDol_id) then
      ProcPop := DolociProcentPop_ProvPartnerja
    else
      ProcPop := 0;

    if ProcPop<>0 then begin
      Popust := FloatToStr(ProcPop) + '%';

      if dmStoritveRezervacije.DajatevZeIzbrana(Rez,Dol) then begin
        if RezDol_id=0 then
          Vred_Dajatev := dmDolocila.PodajVrednostRezervacije(Rez, 0, 4,0,0, valuta, -1)
        else
          Vred_Dajatev := dmDolocila.PodajVrednostRezervacije(Rez, Dol, 4,0,0, valuta, -1);
      end
      else
        Vred_Dajatev := 0;

      ZnizVrednost := Vrednost - ((Vrednost-Vred_Dajatev) * ProcPop / 100);
      {ZnizVrednost := Vrednost * (100-ProcPop) / 100;}
    end
    else
      ZnizVrednost := Vrednost;

    ObdelajStoritve;
    ObdelajPopuste;

    Vrednost_str := FormatFloat('###,###,##0.00',Vrednost)+' '+Oznaka_val;
    ZnizVrednost_str := FormatFloat('###,###,##0.00',ZnizVrednost)+' '+Oznaka_val;

    Placati_str  := FormatFloat('###,###,##0.00',ZnizVrednost * dmGlaveRezervacij.tblGlaveRezervacijPROC_AVANS.AsInteger / 100)+' '+Oznaka_val;

    Vrednost_plus_tt_str := FormatFloat('###,###,##0.00',Vrednost+Vrednost_TT);
    ZnizVrednost_plus_tt_str := FormatFloat('###,###,##0.00',ZnizVrednost+Vrednost_TT);
    Placati_plus_tt_str  := FormatFloat('###,###,##0.00',(ZnizVrednost+Vrednost_TT) * dmGlaveRezervacij.tblGlaveRezervacijPROC_AVANS.AsInteger / 100);


    if dmGlaveRezervacij.tblGlaveRezervacijZNES_AVANS.AsFloat <> 0 then
      VredAvansa_str := FormatFloat('###,###,##0.00',dmGlaveRezervacij.tblGlaveRezervacijZNES_AVANS.AsFloat)
    else
      VredAvansa_str := FormatFloat('###,###,##0.00',AvansNaDan_prm * StNocitev);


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


        if tblGlaveRezervacijPARTNER_ID.AsInteger>0 then
          NP := NazivPartnerja(tblGlaveRezervacijPARTNER_ID.AsInteger)
          {NP := tblGlaveRezervacijNazivPartnerja.AsString}
        else
          NP := '';


        Ura_prih := '';
        Ura_odh := '';
        try
          dmSQL.Query('select NAZIV,TEL,FAX,SKLIC,OPOMBA,KNJIG_SIFRA from STR_MESTO '+
                      'where STR_MESTO_ID='+IntToStr(tblDolocilaOBRAT_ID.AsInteger), 'dbRecepc');
          if not dmSQL.Prazno then
            NO := dmSQL.SQL.FieldByName('NAZIV').AsString;
            SM_sklic := dmSQL.SQL.FieldByName('KNJIG_SIFRA').AsString;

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
                      'where RACUNI_PLACILA.VALUTA_ID=VALUTA.VALUTA_ID '+
                       ' and RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID '+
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


        Obdelaj_CRM;
        OpisPaketa_Destinacije;

      end;
  end;

  procedure PosljiWord;
  begin
    with dmGlaveRezervacij do
      begin
        if Seznam OR (Mail AND (EmailTipDokumenta_prm='PDF')) then { direktno printanje seznama }
          RecpWord.PrintajDokument(Template,Dokument,Mail,
           VarArrayOf([tblGlaveRezervacijNAZIV_OSEBA.AsString,
                       tblGlaveRezervacijNAS_ULICA.AsString,
                       tblGlaveRezervacijPOSTA_ID.AsString+' '+tblGlaveRezervacijNAS_POSTA.AsString,
                       Nag,
                       FormatDateTime('dd.mm.yyyy',Date),
                       IntToStr(Rez){+'-'+IntToStr(Dol)},
                       TP,
                       NO,
                       FormatDateTime('dd.mm.yyyy',tblDolocilaDATUM_ZAC.AsDateTime),
                       FormatDateTime('dd.mm.yyyy',tblDolocilaDATUM_KON.AsDateTime),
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
                       NP,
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
                       IntToStr(StSob)

                       ]), 1)
                       {AppGlob.tblPrijava['NAZIV']]))}
        else               { prikaz dokumenta v Wordu }
          RecpWord.PokliciDokument(Template,Dokument,Mail,
           VarArrayOf([tblGlaveRezervacijNAZIV_OSEBA.AsString,
                       tblGlaveRezervacijNAS_ULICA.AsString,
                       tblGlaveRezervacijPOSTA_ID.AsString+' '+tblGlaveRezervacijNAS_POSTA.AsString,
                       Nag,
                       FormatDateTime('dd.mm.yyyy',Date),
                       IntToStr(Rez){+'-'+IntToStr(Dol)},
                       TP,
                       NO,
                       FormatDateTime('dd.mm.yyyy',tblDolocilaDATUM_ZAC.AsDateTime),
                       FormatDateTime('dd.mm.yyyy',tblDolocilaDATUM_KON.AsDateTime),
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
                       NP,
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
                       IntToStr(StSob)

                       ]))
                       {AppGlob.tblPrijava['NAZIV']]));}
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
  begin
    if (dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_1.AsString = Dokument+'.'+TipDokumenta) OR
       (dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_2.AsString = Dokument+'.'+TipDokumenta) OR
       (dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_3.AsString = Dokument+'.'+TipDokumenta) then
      Exit;

    if dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_1.AsString = '' then begin
      dmGlaveRezervacij.tblGlaveRezervacij.Edit;
      dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_1.AsString := Dokument+'.'+TipDokumenta;
      dmGlaveRezervacij.tblGlaveRezervacij.Post;
    end
    else if dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_2.AsString = '' then begin
      dmGlaveRezervacij.tblGlaveRezervacij.Edit;
      dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_2.AsString := Dokument+'.'+TipDokumenta;
      dmGlaveRezervacij.tblGlaveRezervacij.Post;
    end
    else if dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_3.AsString = '' then begin
      dmGlaveRezervacij.tblGlaveRezervacij.Edit;
      dmGlaveRezervacij.tblGlaveRezervacijPOT_DOKUMENT_3.AsString := Dokument+'.'+TipDokumenta;
      dmGlaveRezervacij.tblGlaveRezervacij.Post;
    end;
  end;
// Igor 28.1.2013 <<

var
  CurrRez, I :  LongInt;
begin {IzpisVWord}

  if Kaj <> 6 then  // mail brez dokumenta
    if not DolocitevVzorca then
      Exit;


  if Seznam then begin
    dmGlaveRezervacij.sqlGlaveRezervacij.First;
    CurrRez := 0;
    while not dmGlaveRezervacij.sqlGlaveRezervacij.EOF do begin

      if (CurrRez <> dmGlaveRezervacij.sqlGlaveRezervacijREZERVACIJA_ID.AsInteger) then begin

        CurrRez := dmGlaveRezervacij.sqlGlaveRezervacijREZERVACIJA_ID.AsInteger;

        if dmDolocila.SinhronizirajTabelo then begin
          Rez := tblDolocilaREZERVACIJA_ID.AsInteger;
          Dol := tblDolocilaDOLOCILO_ID.AsInteger;
          Dokument := DokumentKoren + IntToStr(Rez);
          Dokument_pdf := DokumentKoren_pdf + IntToStr(Rez);

          DolociPolja;
          PosljiWord;
        end;
      end;

      dmGlaveRezervacij.sqlGlaveRezervacij.Next;
    end;
  end
  else begin
// Igor 26.3.2013 >> ok
    Rez := dmGlaveRezervacij.tblGlaveRezervacij['REZERVACIJA_ID'];
    Dol := tblDolocilaDOLOCILO_ID.AsInteger;
    dmDolocila.TekociPrikaz := Null;
    dmDolocila.TekociPrikaz := dmGlaveRezervacij.tblGlaveRezervacij['REZERVACIJA_ID'];
    tblDolocila.Locate('REZERVACIJA_ID;DOLOCILO_ID', VarArrayOf([Rez,Dol]),[]);
// Igor 26.3.2013 <<

    FillChar(priponke, SizeOf(priponke), 0);

    if RezDol_id=2 then begin
      Bookmark := dmDolocila.tblDolocila.Bookmark;
      dmDolocila.tblDolocila.First;
      I := 0;

      while not dmDolocila.tblDolocila.EOF do begin
        if tblDolocilaSTATUS.AsString <> 'S' then begin

          Rez := tblDolocilaREZERVACIJA_ID.AsInteger;
          Dol := tblDolocilaDOLOCILO_ID.AsInteger;
          Dokument := DokumentKoren + IntToStr(Rez) +'_'+ IntToStr(Dol);
          Dokument_pdf := DokumentKoren_pdf + IntToStr(Rez) +'_'+ IntToStr(Dol);

          DolociPolja;
          PosljiWord;

          //pripoke
          priponke[I].PriponkaPOT := Dokument_pdf+'.'+EmailTipDokumenta_prm;

        end;

        dmDolocila.tblDolocila.Next;
        Inc(I);
      end;
      dmDolocila.tblDolocila.Bookmark := Bookmark;
    end
    else if Kaj = 6 then begin // mail brez dokumenta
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

      DolociPolja;
      PosljiWord;

      if PonudbaVzorec_prm AND (RezDol_id=0) then
        ZapisiPotDokument_rez;

      //pripoke
      priponke[0].PriponkaPOT := Dokument_pdf+'.'+EmailTipDokumenta_prm;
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
end;

procedure TdmDolocila.PosliMail_html(Rez,JS : integer; Naziv_OS, Email_OS, Email_gost, PotW : string);
var
  Zadeva :string;
  Naz_rac,Naz_rez : widestring;
begin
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
    if dmSQL.SQL.RowsAffected > 0 then
      MessageDlg(PrevedenTekst('Elektronska pošta je uspešno poslana!'),mtInformation,[mbOk],0)
    else
      MessageDlg(PrevedenTekst('NAPAKA! Elektronska pošta NI uspešno poslana!'),mtError,[mbOk],0);
  except
    MessageDlg(PrevedenTekst('NAPAKA! Elektronska pošta NI uspešno poslana!'),mtError,[mbOk],0);
  end;
end;

procedure TdmDolocila.IzpisPoloznice(ID : integer; Seznam : boolean);
var
  VredAvansa_str,Firma,Naslov,Kraj,Racun,Namen,TipProstora,
  Naziv_OS,Oddelek_OS,Tel_OS,Fax_OS,Email_OS : string;
  CurrRez, StNocitev : Integer;

  procedure ObdelajPoloznico;
  var
    TekociTP : string;
  begin
    with dmGlaveRezervacij do begin
      StNocitev := 0;
      TipProstora := '';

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

        end;
        dmDolocila.tblDolocila.Next;
      end;

      if dmGlaveRezervacij.tblGlaveRezervacij['ZNES_AVANS'] = null then
        VredAvansa_str := FormatFloat('###,###,##0.00',AvansNaDan_prm * StNocitev)
      else if dmGlaveRezervacij.tblGlaveRezervacijZNES_AVANS.AsFloat <> 0 then
        VredAvansa_str := FormatFloat('###,###,##0.00',dmGlaveRezervacij.tblGlaveRezervacijZNES_AVANS.AsFloat)
      else
        VredAvansa_str := '';

    {  if dmGlaveRezervacij.tblGlaveRezervacijZNES_AVANS.AsFloat <> 0 then
        VredAvansa_str := FormatFloat('###,###,##0.00',dmGlaveRezervacij.tblGlaveRezervacijZNES_AVANS.AsFloat)
      else
        VredAvansa_str := FormatFloat('###,###,##0.00',AvansNaDan_prm * StNocitev);  }

      if tblGlaveRezervacij['DAT_OPCIJA'] = null then
        Namen := 'Akontacija storitev'
      else
        Namen := 'Akontacija storitev; Rok plaèila '+FormatDateTime('dd.mm.yyyy',tblGlaveRezervacijDAT_OPCIJA.AsDateTime);
      {if tblGlaveRezervacij['DAT_OPCIJA'] = null then
        Namen := 'Akontacija penzionskih storitev'
      else
        Namen := 'Akontacija penzionskih storitev; Rok plaèila '+FormatDateTime('dd.mm.yyyy',tblGlaveRezervacijDAT_OPCIJA.AsDateTime);}

      if Poloznica_upn_prm then
        QR_Delfin_Poloznica_upn.TiskajDelfin_poloznica(ID,
                                                       tblGlaveRezervacijNAZIV_OSEBA.AsString,
                                                       tblGlaveRezervacijNAS_ULICA.AsString,
                                                       tblGlaveRezervacijPOSTA_ID.AsString+' '+tblGlaveRezervacijNAS_POSTA.AsString,
                                                       Namen,
                                                       VredAvansa_str,
                                                       '0100-'+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger),
                                                       Firma, Naslov, Kraj, Racun, 'SI00', TipProstora,
                                                       tblGlaveRezervacijDAT_OPCIJA.AsDateTime,
                                                       tblDolocilaDATUM_ZAC.AsDateTime,
                                                       tblDolocilaDATUM_KON.AsDateTime,
                                                       tblDolocilaREZERVACIJA_ID.AsInteger,
                                                       Naziv_OS, Oddelek_OS)
      else
        QR_Delfin_Poloznica.TiskajDelfin_poloznica(tblGlaveRezervacijNAZIV_OSEBA.AsString,
                                                   tblGlaveRezervacijNAS_ULICA.AsString,
                                                   tblGlaveRezervacijPOSTA_ID.AsString+' '+tblGlaveRezervacijNAS_POSTA.AsString,
                                                   Namen,
                                                   VredAvansa_str,
                                                   '0100-'+IntToStr(tblDolocilaREZERVACIJA_ID.AsInteger),
                                                   Firma, Naslov, Kraj, Racun, '00');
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
      if QR_Delfin_Poloznica = nil then begin
        QR_Delfin_Poloznica:=TQR_Delfin_Poloznica.create(self);
      end;
    end;

    Firma := '';
    Naslov := '';
    Kraj := '';
    Racun := '';

    try
      dmSQL.Query('select NAZIV, NAS_ULICA, NAS_KRAJ, ZIRO from STR_MESTO '+
                  'where STR_MESTO_ID='+IntToStr(tblGlaveRezervacijOBRAT_ID.AsInteger), 'dbRecepc');
      if not dmSQL.Prazno then begin
        Firma := dmSQL.SQL.FieldByName('NAZIV').AsString;
        Naslov := dmSQL.SQL.FieldByName('NAS_ULICA').AsString;
        Kraj := dmSQL.SQL.FieldByName('NAS_KRAJ').AsString;
        Racun := dmSQL.SQL.FieldByName('ZIRO').AsString;
      end;
    except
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

          if dmDolocila.SinhronizirajTabelo then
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
      QR_Delfin_Poloznica.Free;
      QR_Delfin_Poloznica:=Nil;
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
  if dmGlaveRezervacij.NiPonudba AND (tblDolocilaVRSTA_PROSTORA.AsInteger=0) AND (tblDolocilaSTATUS.AsString <> 'S') then
    begin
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

      ZapisiKronologijo;
    end;
  dmSobeRezervacije.PobrisiSobeDolocila(tblDolocila['REZERVACIJA_ID'],tblDolocila['DOLOCILO_ID']);
  dmStoritveRezervacije.PobrisiStoritveDolocila(tblDolocila['REZERVACIJA_ID'],tblDolocila['DOLOCILO_ID']);
  dlgRezerv_obroki.ZbrisiObroke(tblDolocila['REZERVACIJA_ID'],tblDolocila['DOLOCILO_ID'],tblDolocilaDATUM_ZAC.AsDateTime, dmDolocila.tblDolocilaDATUM_KON.AsDateTime, true);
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

      EmailTipSMTP_prm := ReadString('PARAMETRI','E_MAIL SMTP','0') = '1';
      SMTP_host_prm    := ReadString('PARAMETRI','SMTP HOST','');
      SMTP_user_prm    := ReadString('PARAMETRI','SMTP USER','');
      SMTP_pass_prm    := ReadString('PARAMETRI','SMTP PASS','');
      SMTP_port_prm    := ReadInteger('PARAMETRI','SMTP PORT',25);
      AUTHm_prm        := ReadInteger('PARAMETRI','SMTP AUTHM',2);

      Free;
    end;

  if Recepcija_prm='CATEZ' then
    PotrdiDolocilo_prm := true;

  if MsSQL then begin
    sqlLomljenCenik.SQL.Text := sqlLomi_MsSql.SQL.Text;
    sqlCenaS.SQL.Text := sqlCenaS_MsSql.SQL.Text;
  end;

  tblDol_Opombe.Open;

  if MsSql OR (Recepcija_prm='CATEZ') then
    tblDolocila.IndexFieldNames := 'REZERVACIJA_ID;DOLOCILO_ID'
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

end;

procedure TdmDolocila.tblDolocilaBeforeCancel(DataSet: TDataSet);
begin
  inherited;
  if tblDolocila.State=dsInsert then begin
    dmStoritveRezervacije.PobrisiStoritveDolocila(tblDolocila['REZERVACIJA_ID'],tblDolocila['DOLOCILO_ID']);
    if not JeRazbij then
      dmSobeRezervacije.PobrisiSobeDolocila(tblDolocila['REZERVACIJA_ID'],tblDolocila['DOLOCILO_ID']);
    if RezObroki_prm then
      dlgRezerv_obroki.ZbrisiObroke(tblDolocila['REZERVACIJA_ID'],tblDolocila['DOLOCILO_ID'],tblDolocilaDATUM_ZAC.AsDateTime, dmDolocila.tblDolocilaDATUM_KON.AsDateTime, true);
  end;
end;

function TdmDolocila.PodajVrednostRezervacije(Rez,Dol, VrsS, StorId, CenAi : Integer; var Valuta : integer; ID_OdrasliOtrok:Integer) : double;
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
  Zaseda_lez : string;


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
	                 'REZERV_STORITVE.KOLICINA, VALUTA_ID, REZERV_STORITVE.OBRAT_ID, REZERV_STORITVE.AG_POPUST_ODS, '+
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
    else if VrsS = 4 then
      Stavek := Stavek + ' and REZERV_STORITVE.VRSTA_STORITVE = '+IntToStr(VrsS)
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

        if (dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger = 3) AND (AgPopust=0) then
          ObdelajBivanjeRezervacije

        else if LomiCenik_prm AND
           ( ((dmSQL1.SQL.FieldByName('VRSTA_STORITVE').AsInteger in [3,4]) AND (AgPopust=0)) OR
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

procedure TdmDolocila.tblDolocilaFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
  inherited;
  Accept := tblDolocilaSTATUS.AsString <> 'S';
end;

end.
