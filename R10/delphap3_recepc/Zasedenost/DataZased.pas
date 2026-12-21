unit DataZased;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  Wwdatsrc, Wwquery, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDmZased = class(TDataModule)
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
    sqlRezerv_dolocIMESKUPINE: TStringField;
    sqlRezerv_dolocNAZIVTIPPROSTOR: TStringField;
    sqlRezerv_dolocSif_OsnStoritev: TIntegerField;
    sqlRezerv_dolocOsnovnaStoritev: TStringField;
    sqlRezerv_dolocFizicnaSoba: TStringField;
    sqlRezerv_dolocZnesekAvansa: TFloatField;
    sqlRezerv_dolocPogodbaID: TIntegerField;
    sqlRezerv_dolocValutaID: TIntegerField;
    sqlRezerv_dolocOznakaValute: TStringField;
    sqlRezerv_dolocCena: TFloatField;
    sqlRezerv_dolocCenik_ai: TIntegerField;
    sqlRezerv_dolocAktivnih_sob: TIntegerField;
    sqlRezerv_dolocAktivnih_oseb: TIntegerField;
    sqlRezerv_dolocTIP_PROGRAM_ID: TFloatField;
    sqlRezerv_dolocPromet: TFloatField;
    sqlRezerv_dolocPOGODBA_ID: TFloatField;
    dsRezerv_doloc: TDataSource;
    sqlInverti: TFDQuery;
    sqlInvertiTIP_PROSTOR_ID: TFloatField;
    sqlInvertiNAZIVTIPA: TStringField;
    sqlInvertiDATUM: TDateTimeField;
    sqlInvertiKAPACITETA: TFloatField;
    sqlInvertiStZasedeno: TStringField;
    sqlInvertiStPotrjeno: TStringField;
    sqlInvertiStZas_rez: TStringField;
    sqlInvertiStRezervirano: TStringField;
    sqlInvertiZAKUP: TIntegerField;
    sqlInvertiStProsto: TStringField;
    sqlInvertiOBRAT_ID: TFloatField;
    sqlInvertiZ_S: TFloatField;
    sqlInvertiZ_M: TFloatField;
    sqlInvertiZ_Z: TFloatField;
    sqlInvertiP_S: TFloatField;
    sqlInvertiP_M: TFloatField;
    sqlInvertiP_Z: TFloatField;
    sqlInvertiR_S: TFloatField;
    sqlInvertiR_M: TFloatField;
    sqlInvertiR_Z: TFloatField;
    sqlInvertiF_S: TFloatField;
    sqlInvertiF_M: TFloatField;
    sqlInvertiF_Z: TFloatField;
    sqlInvertiKAPACITETA_L: TFloatField;
    sqlInvertiZ: TFloatField;
    dsSqlInverti: TwwDataSource;
    sqlRezerv_stor: TFDQuery;
    sqlRezerv_storVRSTA_STORITVE: TFloatField;
    sqlRezerv_storSTORITEV_ID: TFloatField;
    sqlRezerv_storPOGODBA_ID: TFloatField;
    sqlRezerv_storVALUTA_ID: TFloatField;
    sqlRezerv_storCENA: TFloatField;
    sqlRezerv_storCENIK_AI: TFloatField;
    sqlRezerv_storOBLIKA_STORITVE: TFloatField;
    sqlRezerv_storKOLICINA: TFloatField;
    sqlRezerv_sobe: TFDQuery;
    sqlRezerv_sobePROSTOR_ID: TFloatField;
    SqlAvansRezerv: TFDQuery;
    SqlAvansRezervZNESEK: TFloatField;
    SqlAvansRezervDOLOCILO: TFloatField;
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
    sqlStat_tgTIP_GOST_ID: TFloatField;
    dsStat_tg: TwwDataSource;
    SaveExcel: TSaveDialog;
    dsStatTG_TP: TwwDataSource;
    sqlStatTG_TP: TFDQuery;
    sqlStatTG_TPSTRMESTO: TStringField;
    sqlStatTG_TPTIPGOSTA: TStringField;
    sqlStatTG_TPTIPPROGRAMA: TStringField;
    sqlStatTG_TPPRODKANAL: TStringField;
    sqlStatTG_TPDRZAVA: TStringField;
    sqlStatTG_TPPRIJAVE: TFloatField;
    sqlStatTG_TPNOCITVE: TFloatField;
    sqlStatTG_TPPROMET_H: TFloatField;
    sqlStatTG_TPPROMET_D: TFloatField;
    sqlStatTG_TPPROMET_Z: TFloatField;
    sqlStatTG_TPPROMET_T: TFloatField;
    sqlStatTG_TPPROMET: TFloatField;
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
    procedure DmZasedCreate(Sender: TObject);
    procedure sqlInvertiCalcFields(DataSet: TDataSet);
    procedure sqlRezerv_dolocCalcFields(DataSet: TDataSet);
    procedure sqlStat_tgCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
    FTekociObrat : Integer;
  public
    { Public declarations }
    OceObrat : Integer;
    SeznamObratov : TStringList;
    SeznamPoTipih : TStringList;
    DatumOd,DatumDo : TDateTime;
    TipSTRM,Sob_lez,Aktiv_vsi : Integer;
    PrikazTP_MZ_OK : boolean;
    TekocaOseba : LongInt;
    DatumGlavaOd,DatumGlavaDo,DatumObracuna : TDateTime;
    KategorijaOd,KategorijaDo : LongInt;
    Sum_Noci : LongInt;    

    property TekociObrat:Integer read FTekociObrat write FTekociObrat;
    procedure KreirajSeznamObratov;
    function PozicijaObrata(Obrat:Integer):Integer;
    function SifraObrataIzPozicije(Pozicija:Integer):Integer;
    function PodajImeExcel(IniDir,IniFileName : string; var ImeDat : string) : boolean;

  end;

var
  DmZased: TDmZased;

  function NazivObrata(Sifra : LongInt) : string;
  function NazivKategorije(Sifra : LongInt) : string;

implementation

uses
  IniFiles, AppGlob, DataSQL, DataStor_Cenik, DataTecaji;
  
{$R *.DFM}

procedure TdmZased.KreirajSeznamObratov;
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

function TdmZased.PozicijaObrata(Obrat:Integer):Integer;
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

function TdmZased.SifraObrataIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=SeznamObratov.Count) then
    Pozicija := 0;
  if SeznamObratov.Count=0 then
    Result := 0
  else
    Result := Integer(SeznamObratov.Objects[Pozicija]);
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


procedure TDmZased.DmZasedCreate(Sender: TObject);
begin
  KreirajSeznamObratov;
end;

procedure TDmZased.sqlInvertiCalcFields(DataSet: TDataSet);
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
    sqlInvertiZAKUP.AsInteger := sqlInvertiZ.AsInteger * sqlInvertiKAPACITETA_L.AsInteger
  else
    sqlInvertiZAKUP.AsInteger := sqlInvertiZ.AsInteger;

  if (Sob_lez=1) OR (not PrikazTP_MZ_OK) then begin
    sqlInverti['StZasedeno'] := FormatFloat('0.##',sqlInvertiZ_S.Value);
    sqlInverti['StPotrjeno'] := FormatFloat('0.##',sqlInvertiP_S.Value);
    sqlInverti['StZas_rez'] := FormatFloat('0.##',sqlInvertiZ_S.Value + sqlInvertiP_S.Value);
    sqlInverti['StRezervirano'] := FormatFloat('0.##',sqlInvertiR_S.Value);
    sqlInverti['StProsto'] := FormatFloat('0.##',sqlInvertiF_S.Value-sqlInvertiZAKUP.Value);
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

    sqlInverti['StProsto'] := IntToStr(sqlInvertiF_S.AsInteger-sqlInvertiZAKUP.AsInteger)+' '+
                                                  PrikaziMZ(sqlInvertiF_M.AsInteger,'m')+
                                                  PrikaziMZ(sqlInvertiF_Z.AsInteger,'z');

  end;
end;

function Tolarska_Cena(Cena_SIT,Cena_VLT : Double; Valuta : LongInt; Datum : TDateTime) : Double;
begin
  Result := Cena_SIT;

  if (Cena_SIT = 0) AND (Cena_VLT <> 0) then begin
    try
      Result := Cena_VLT * dmTecaji.VrniTec(Datum,1, Valuta);
    except
    end;
  end;
end;

procedure TDmZased.sqlRezerv_dolocCalcFields(DataSet: TDataSet);
var
  K,Cena,Promet : double;
  Dni : Integer; 
begin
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

(*
  { dolocitev osnovne storitve }
  sqlRezerv_stor.Close;
  sqlRezerv_stor.paramByName('Rezervacija').AsInteger:= sqlRezerv_doloc['REZERVACIJA_ID'];
  sqlRezerv_stor.paramByName('Dolocilo').AsInteger:= sqlRezerv_doloc['DOLOCILO_ID'];
  {sqlRezerv_stor.paramByName('VrstaStor').AsInteger:= Bivanje;}
  sqlRezerv_stor.Open;

  sqlRezerv_doloc['Sif_OsnStoritev'] := 0;
  sqlRezerv_doloc['OsnovnaStoritev'] := '';

  if Aktiv_vsi = 0 then
    Dni := (Trunc(sqlRezerv_doloc['DATUM_KON'])-Trunc(sqlRezerv_doloc['DATUM_ZAC']))
                       * sqlRezerv_dolocAktivnih_oseb.AsInteger
  else
    Dni := (Trunc(sqlRezerv_doloc['DATUM_KON'])-Trunc(sqlRezerv_doloc['DATUM_ZAC']))
                       * sqlRezerv_dolocKOLIKO_OSEB.AsInteger;
  Promet := 0;

  while not sqlRezerv_stor.EOF do begin

    if sqlRezerv_storVRSTA_STORITVE.AsInteger = 3 then begin
      sqlRezerv_doloc['Sif_OsnStoritev'] := sqlRezerv_stor['STORITEV_ID'];
      sqlRezerv_doloc['OsnovnaStoritev'] := NazivStoritve(sqlRezerv_storVRSTA_STORITVE.AsInteger,
                                                          sqlRezerv_storSTORITEV_ID.AsInteger);
      sqlRezerv_doloc['PogodbaID'] := sqlRezerv_stor['POGODBA_ID'];
      sqlRezerv_doloc['ValutaID'] := sqlRezerv_stor['VALUTA_ID'];
      sqlRezerv_doloc['OznakaValute'] := OznakaValute(sqlRezerv_dolocValutaID.AsInteger);

      sqlRezerv_doloc['Cena'] := sqlRezerv_storCena.AsFloat;
      sqlRezerv_doloc['Cenik_ai'] := sqlRezerv_storCenik_ai.AsInteger;
    end;

    if sqlRezerv_storVALUTA_ID.AsInteger = SifraTolar then
      Cena := sqlRezerv_storCENA.AsFloat
    else
      Cena := Tolarska_Cena(0, sqlRezerv_storCENA.AsFloat,
                               sqlRezerv_storVALUTA_ID.AsInteger,
                               Date);

    if (sqlRezerv_storVRSTA_STORITVE.AsInteger in [3,4]) OR
       (sqlRezerv_storOBLIKA_STORITVE.AsInteger = 1) then
      Promet := Promet + (Dni * Cena)
    else
      Promet := Promet + (sqlRezerv_storKOLICINA.AsFloat * Cena);

    sqlRezerv_stor.Next;
  end;

  sqlRezerv_doloc['Promet'] := Promet;


  { dolocitev fiziène sobe }
  sqlRezerv_sobe.Close;
  sqlRezerv_sobe.paramByName('Rezervacija').AsInteger:= sqlRezerv_doloc['REZERVACIJA_ID'];
  sqlRezerv_sobe.paramByName('Dolocilo').AsInteger:= sqlRezerv_doloc['DOLOCILO_ID'];
  sqlRezerv_sobe.Open;

  if not sqlRezerv_sobe.EOF then
    sqlRezerv_doloc['FizicnaSoba'] := IntToStr(sqlRezerv_sobePROSTOR_ID.AsInteger)
  else
    sqlRezerv_doloc['FizicnaSoba'] := '';


  { dolocitev avansa }
  SqlAvansRezerv.Close;
  SqlAvansRezerv.paramByName('Rezervacija').AsInteger:= sqlRezerv_doloc['REZERVACIJA_ID'];
  SqlAvansRezerv.Open;

  if (not (SqlAvansRezerv.EOF AND SqlAvansRezerv.BOF)) AND
     (SqlAvansRezervDOLOCILO.AsInteger=sqlRezerv_doloc['DOLOCILO_ID']) then
    sqlRezerv_doloc['ZnesekAvansa'] := SqlAvansRezervZNESEK.AsFloat
  else
    sqlRezerv_doloc['ZnesekAvansa'] := 0;
*)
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


procedure TDmZased.sqlStat_tgCalcFields(DataSet: TDataSet);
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

function TdmZased.PodajImeExcel(IniDir,IniFileName : string; var ImeDat : string) : boolean;
begin
//  SaveExcel.Filter:='*.csv';
  SaveExcel.InitialDir := IniDir;
  SaveExcel.FileName := IniFileName;
  ImeDat := IniFileName;

  Result := SaveExcel.Execute AND (Length(SaveExcel.FileName)<>0);

  if Result then
    ImeDat := SaveExcel.FileName;

end;

end.
