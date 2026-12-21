unit FormPrintPlahtaKreditor;

interface

uses
  Windows, SysUtils, Messages, Classes, Graphics, Controls, Dialogs, StdCtrls, 
  ExtCtrls, Forms, Quickrpt, QRCtrls, Db, Printers, DBCGrids, Mask, DBCtrls, 
  mxstore, mxDB, mxtables, mxpivsrc, mxgrid, ComCtrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  SumOznakaType = array[0..35] of Integer;

type
  TFrmPrintPlahtaKreditor = class(TForm)
    QuickRep1: TQuickRep;
    sqlPrnPlanKred: TFDQuery;
    PageHeader: TQRBand;
    PageFooter: TQRBand;
    QRSysData1: TQRSysData;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    Datum: TQRLabel;
    Detail: TQRBand;
    Partner: TQRLabel;
    Kolicine: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    OdDatuma: TQRLabel;
    DoDatuma: TQRLabel;
    QRLabel6: TQRLabel;
    NazivObrata: TQRLabel;
    sqlPrnPlanKredOZNAKA: TStringField;
    sqlPrnPlanKredNAZIVPARTNER: TStringField;
    sqlPrnPlanKredDATUM: TDateTimeField;
    sqlPrnPlanKredKOLIKO_S: TFloatField;
    sqlPrnPlanKredKOLIKO_O: TFloatField;
    NogaOznake: TQRBand;
    QRLabel3: TQRLabel;
    QRLabel7: TQRLabel;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape1: TQRShape;
    Kolicine_O: TQRLabel;
    QRBand1: TQRBand;
    QRLabel8: TQRLabel;
    Kolicine_S: TQRLabel;
    QRShape4: TQRShape;
    sqlPrnPlanKredKATEGORIJA: TStringField;
    grpOznaka: TQRGroup;
    grpKategorija: TQRGroup;
    QRLabel9: TQRLabel;
    QRShape5: TQRShape;
    NogaKat: TQRBand;
    QRLabel10: TQRLabel;
    Kolicine_K: TQRLabel;
    QRShape6: TQRShape;
    Kolicine_Z: TQRLabel;
    Kolicine_ZS: TQRLabel;
    Kolicine_K_Z: TQRLabel;
    Kolicine_SZ_S: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    Kolicine_P_S: TQRLabel;
    QRLabel17: TQRLabel;
    Kolicine_Pr_S: TQRLabel;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRLabel16: TQRLabel;
    Kolicine_KP_S: TQRLabel;
    QRLabel19: TQRLabel;
    Kolicine_KPr_S: TQRLabel;
    sqlPrnPlanKredKATEGORIJA_ID: TFloatField;
    Dan: TQRLabel;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRShape21: TQRShape;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRShape26: TQRShape;
    QRShape27: TQRShape;
    QRShape28: TQRShape;
    QRShape29: TQRShape;
    QRShape30: TQRShape;
    QRShape31: TQRShape;
    QRShape32: TQRShape;
    QRShape33: TQRShape;
    QRShape34: TQRShape;
    QRShape35: TQRShape;
    QRShape36: TQRShape;
    QRShape37: TQRShape;
    QRShape38: TQRShape;
    QRShape39: TQRShape;
    QRShape40: TQRShape;
    QRShape41: TQRShape;
    QRShape42: TQRShape;
    QRShape43: TQRShape;
    QRShape44: TQRShape;
    QRShape45: TQRShape;
    QRShape46: TQRShape;
    QRShape47: TQRShape;
    QRShape48: TQRShape;
    QRShape49: TQRShape;
    QRShape50: TQRShape;
    QRShape51: TQRShape;
    QRShape52: TQRShape;
    QRShape53: TQRShape;
    QRShape54: TQRShape;
    QRShape55: TQRShape;
    QRShape56: TQRShape;
    QRShape57: TQRShape;
    QRShape58: TQRShape;
    QRShape59: TQRShape;
    QRShape60: TQRShape;
    QRShape61: TQRShape;
    QRShape62: TQRShape;
    QRShape63: TQRShape;
    QRShape64: TQRShape;
    QRShape65: TQRShape;
    QRShape66: TQRShape;
    QRShape67: TQRShape;
    QRShape68: TQRShape;
    QRShape69: TQRShape;
    QRShape70: TQRShape;
    QRShape71: TQRShape;
    QRShape72: TQRShape;
    QRShape73: TQRShape;
    QRShape74: TQRShape;
    QRShape75: TQRShape;
    QRShape76: TQRShape;
    QRShape77: TQRShape;
    QRShape78: TQRShape;
    QRShape79: TQRShape;
    QRShape80: TQRShape;
    QRShape81: TQRShape;
    QRShape82: TQRShape;
    QRShape83: TQRShape;
    QRShape84: TQRShape;
    QRShape85: TQRShape;
    QRShape86: TQRShape;
    QRShape87: TQRShape;
    QRShape88: TQRShape;
    QRShape89: TQRShape;
    QRShape90: TQRShape;
    QRShape91: TQRShape;
    QRShape92: TQRShape;
    QRShape93: TQRShape;
    QRShape94: TQRShape;
    QRShape95: TQRShape;
    QRShape96: TQRShape;
    QRShape97: TQRShape;
    QRShape98: TQRShape;
    QRShape99: TQRShape;
    QRShape100: TQRShape;
    QRShape101: TQRShape;
    QRShape102: TQRShape;
    QRShape103: TQRShape;
    QRShape104: TQRShape;
    QRShape105: TQRShape;
    QRShape106: TQRShape;
    QRShape107: TQRShape;
    QRShape108: TQRShape;
    QRShape109: TQRShape;
    QRShape110: TQRShape;
    QRShape111: TQRShape;
    QRShape112: TQRShape;
    QRShape113: TQRShape;
    QRShape114: TQRShape;
    QRShape115: TQRShape;
    QRShape116: TQRShape;
    QRShape117: TQRShape;
    QRShape118: TQRShape;
    QRShape119: TQRShape;
    QRShape120: TQRShape;
    QRShape121: TQRShape;
    QRShape122: TQRShape;
    QRShape123: TQRShape;
    QRShape124: TQRShape;
    QRShape125: TQRShape;
    QRShape126: TQRShape;
    QRShape127: TQRShape;
    QRShape128: TQRShape;
    QRShape129: TQRShape;
    QRShape130: TQRShape;
    QRShape131: TQRShape;
    QRShape132: TQRShape;
    QRShape133: TQRShape;
    QRShape134: TQRShape;
    QRShape135: TQRShape;
    QRShape136: TQRShape;
    QRShape137: TQRShape;
    QRShape138: TQRShape;
    QRShape139: TQRShape;
    QRShape140: TQRShape;
    QRShape141: TQRShape;
    QRShape142: TQRShape;
    QRShape143: TQRShape;
    QRShape144: TQRShape;
    procedure DetailBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure OdDatumaPrint(sender: TObject; var Value: String);
    procedure DoDatumaPrint(sender: TObject; var Value: String);
    procedure DatumPrint(sender: TObject; var Value: String);
    procedure NazivObrataPrint(sender: TObject; var Value: String);
    procedure QRLabel3Print(sender: TObject; var Value: String);
    procedure NogaOznakeBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRLabel9Print(sender: TObject; var Value: String);
    procedure NogaKatBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure PageHeaderBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
    ID_oper : byte;
    CurrDan : TDateTime;
    CurrKat : Integer;
    CurrOzn,CurrPart : String;
    PoKat : boolean;
    SumOznaka,SumKat,SumSkup,SumZak,SumZakSk : SumOznakaType;
    function OznakaDneva : string;
    function Kolicina_Oznaka(Koliko : integer;Datum : TDateTime) : string;
    function OpisOznake(Oznaka : string) : string;
  public
    { Public declarations }
    procedure IzpisiPlahtoKreditor(ID : byte);
  end;

var
  FrmPrintPlahtaKreditor: TFrmPrintPlahtaKreditor;

implementation

uses
  FormPogoji, StrFunc, DataSQL, AppGlob, FormPlahtaKreditor, Global_params, 
  UnitPrevod;

{$R *.DFM}


procedure TFrmPrintPlahtaKreditor.IzpisiPlahtoKreditor(ID : byte);
var
  Stavek : string;
begin
  with frmPogoji do begin
    if (DatumDo - DatumOd) > 31{27} then
      DatumDo := DatumOd + 31;
  end;
  FillChar(SumOznaka, SizeOf(SumOznaka), 0);
  FillChar(SumKat, SizeOf(SumKat), 0);
  FillChar(SumSkup, SizeOf(SumSkup), 0);
  FillChar(SumZak, SizeOf(SumZak), 0);
  FillChar(SumZakSk, SizeOf(SumZakSk), 0);


  ID_oper := ID;
  PoKat := frmPlahtaKreditor.dsPlanKreditor.GetState(1) = dmOpen;

  if ID_oper=1 then begin
    grpOznaka.Expression := 'sqlPrnPlanKred.OZNAKA';
    QRShape2.Enabled := true;
    QRShape3.Enabled := true;
    QRLabel3.Left := 427;
    QRLabel3.Alignment := taCenter;
    QRLabel3.AutoSize := false;
    QRLabel3.Width := 193;

    QRLabel7.Enabled := true;
    Kolicine_O.Enabled := true;
    NogaOznake.Height := 26;

    QRShape5.Enabled := false;
  end
  else begin
    grpOznaka.Expression := 'sqlPrnPlanKred.NazivPartner';
    QRShape2.Enabled := false;
    QRShape3.Enabled := false;
    QRLabel3.Left := 0;
    QRLabel3.Alignment := taLeftJustify;
    QRLabel3.AutoSize := true;

    QRLabel7.Enabled := false;
    Kolicine_O.Enabled := false;
    NogaOznake.Height := 10;

    QRShape5.Enabled := true;
  end;

  sqlPrnPlanKred.Close;


  if PoKat then begin
    Stavek := 'select KATEGORIJA_ID, KATEGORIJA, OZNAKA, NazivPartner, DATUM, '+
              'SUM(KOLIKO_S) as KOLIKO_S, SUM(KOLIKO_O) as KOLIKO_O from (' +
              frmPlahtaKreditor.StavekPK +
              ' ) group by KATEGORIJA_ID, KATEGORIJA, OZNAKA, NazivPartner, DATUM ';
    if ID_oper=1 then
      Stavek := Stavek + ' order by KATEGORIJA, OZNAKA, NazivPartner, DATUM '
    else
      Stavek := Stavek + ' order by KATEGORIJA, NazivPartner,OZNAKA, DATUM ';
  end
  else begin
    Stavek := 'select 0.0 as KATEGORIJA_ID, ''                              '' as KATEGORIJA, OZNAKA, NazivPartner, DATUM, '+
              'SUM(KOLIKO_S) as KOLIKO_S, SUM(KOLIKO_O) as KOLIKO_O from (' +
              frmPlahtaKreditor.StavekPK +
              ' ) group by OZNAKA, NazivPartner, DATUM ';
    if ID_oper=1 then
      Stavek := Stavek + ' order by OZNAKA, NazivPartner, DATUM '
    else
      Stavek := Stavek + ' order by NazivPartner,OZNAKA, DATUM ';
  end;

  grpKategorija.Enabled := PoKat;
  NogaKat.Enabled := PoKat;
  

  sqlPrnPlanKred.SQL.Text := Stavek;

  if MSSql then begin
    sqlPrnPlanKred.paramByName('obr').AsInteger:=frmPogoji.Obrat;
    sqlPrnPlanKred.ParamByName('TipP').AsInteger := frmPlahtaKreditor.TipProstora;
  end
  else begin
    sqlPrnPlanKred.paramByName('OdObr').AsInteger:=frmPlahtaKreditor.OdObrata;
    sqlPrnPlanKred.paramByName('DoObr').AsInteger:=frmPlahtaKreditor.DoObrata;
    sqlPrnPlanKred.ParamByName('OpId').AsInteger := frmPlahtaKreditor.rgOblika.ItemIndex;
  end;
  sqlPrnPlanKred.paramByName('DOd').AsDateTime:=frmPogoji.DatumOd;
  sqlPrnPlanKred.paramByName('DDo').AsDateTime:=frmPogoji.DatumDo;
  sqlPrnPlanKred.ParamByName('OdKred').AsInteger := frmPlahtaKreditor.OdK;
  sqlPrnPlanKred.ParamByName('DoKred').AsInteger := frmPlahtaKreditor.DoK;
  sqlPrnPlanKred.Open;

  with QuickRep1 do
    try
      Preview;
    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;

  sqlPrnPlanKred.Close;
end;

function TFrmPrintPlahtaKreditor.OznakaDneva : string;
begin
  if DayOfWeek(CurrDan) = 1 then
    Result := ':'
  else
    Result := '.'
end;

function TFrmPrintPlahtaKreditor.Kolicina_Oznaka(Koliko : integer;Datum : TDateTime) : string;
begin
  Result := '';
  while Datum > CurrDan do begin
    Result := Result + RPad(OznakaDneva,4);
    CurrDan := CurrDan + 1;
  end;

  Result := Result + RPad(IntToStr(Koliko),4);
end;

function TFrmPrintPlahtaKreditor.OpisOznake(Oznaka : string) : string;
begin
  Oznaka := Trim(Oznaka);

  if Prevedi_prm then begin
    if Oznaka = 'Z' then
      Result := 'ZAKUP'
    else if Oznaka = 'A' then
      Result := 'ALOTMA'
    else if Oznaka = 'P' then
      Result := 'POTVRÐENE REZERVACIJE'
    else if Oznaka = 'Prosto' then
      Result := 'SLOBODNE KAPACITETE PREMA ZAKUPU'
    else if Oznaka = 'n' then
      Result := 'NEPOTVRÐENE REZERVACIJE'
    else
      Result :='----------';
  end
  else begin
    if Oznaka = 'Z' then
      Result := 'ZAKUP'
    else if Oznaka = 'A' then
      Result := 'ALOTMA'
    else if Oznaka = 'P' then
      Result := 'POTRJENE REZERVACIJE'
    else if Oznaka = 'Prosto' then
      Result := 'RAZPOLOŽLJIVE KAPACITETE'
    else if Oznaka = 'n' then
      Result := 'NEPOTRJENE REZERVACIJE'
    else
      Result :='----------';
  end;
  Result := PrevedenTekst(Result);
end;

procedure TFrmPrintPlahtaKreditor.DetailBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Vred,I : integer;
begin
  CurrDan  := frmPogoji.DatumOd;
  CurrKat  := sqlPrnPlanKredKATEGORIJA_ID.AsInteger;
  CurrOzn  := sqlPrnPlanKredOZNAKA.AsString;
  CurrPart := sqlPrnPlanKredNAZIVPARTNER.AsString;

  if ID_oper=1 then
    Partner.Caption := CurrPart
  else
    Partner.Caption := OpisOznake(CurrOzn);

  Kolicine.Caption := '';

  while (not sqlPrnPlanKred.Eof) AND
        (sqlPrnPlanKredKATEGORIJA_ID.AsInteger = CurrKat) AND
        (sqlPrnPlanKredOZNAKA.AsString = CurrOzn) AND
        (sqlPrnPlanKredNAZIVPARTNER.AsString = CurrPart) do begin

    Vred := sqlPrnPlanKredKOLIKO_S.AsInteger;
    if (CurrOzn = 'Prosto') AND (Vred >= 100) then
      repeat
        Vred := Vred-200;
      until (Vred < 100);

    Kolicine.Caption := Kolicine.Caption +
                        Kolicina_Oznaka(Vred,sqlPrnPlanKredDATUM.AsDateTime);

    I := Trunc(CurrDan) - Trunc(frmPogoji.DatumOd);
    SumOznaka[I] := SumOznaka[I] + Vred;
    if (Trim(CurrOzn) = 'Prosto') then begin
      SumZak[I] := SumZak[I] + Vred;
      SumZakSk[I] := SumZakSk[I] + Vred;
    end
    else if (Trim(CurrOzn) <> 'Prosto') AND (Trim(CurrOzn) <> 'Z') then begin
      SumKat[I] := SumKat[I] + Vred;
      SumSkup[I] := SumSkup[I] + Vred;
    end;
    sqlPrnPlanKred.Next;
    CurrDan := CurrDan + 1;
  end;

  if (not sqlPrnPlanKred.Eof) AND
     ((sqlPrnPlanKredKATEGORIJA_ID.AsInteger <> CurrKat) OR
      (sqlPrnPlanKredOZNAKA.AsString <> CurrOzn) OR
      (sqlPrnPlanKredNAZIVPARTNER.AsString <> CurrPart)) then
    sqlPrnPlanKred.Prior;

  CurrDan := CurrDan - 1;

  while CurrDan < frmPogoji.DatumDo do begin
    CurrDan := CurrDan + 1;
    Kolicine.Caption := Kolicine.Caption + RPad(OznakaDneva,4);
  end;
end;


procedure TFrmPrintPlahtaKreditor.DatumPrint(sender: TObject; var Value: String);
var
  CurrDate : TDateTime;
  OpisDatum : String;
  Year, Month, Day: Word;

  function FormatDan(Vrednost : word; Dolzina : Integer) : string;
  var
    L : Integer;
  begin
    Result := IntToStr(Vrednost) + '.';

    L := Length(Result);
    if L>Dolzina then
      SetLength(Result,Dolzina)
    else if L<Dolzina then
      Result := Result+StringOfChar(' ',Dolzina-L);
  end;

begin
  OpisDatum := '';
  CurrDate := frmPogoji.DatumOd;

  while CurrDate <= frmPogoji.DatumDo do begin
    DecodeDate(CurrDate, Year, Month, Day);
    OpisDatum := OpisDatum + FormatDan(Day,4);
//    OpisDatum := OpisDatum + PFD(FormatDateTime('ddd',CurrDate),4);
    CurrDate := CurrDate + 1;
  end;

  Value := OpisDatum;
end;

procedure TFrmPrintPlahtaKreditor.OdDatumaPrint(sender: TObject;
  var Value: String);
begin
  Value := DateToStr(frmPogoji.DatumOd);
end;

procedure TFrmPrintPlahtaKreditor.DoDatumaPrint(sender: TObject;
  var Value: String);
begin
  Value := DateToStr(frmPogoji.DatumDo);
end;

procedure TFrmPrintPlahtaKreditor.NazivObrataPrint(sender: TObject;
  var Value: String);
begin
  Value := frmPogoji.NazivObrata(frmPogoji.Obrat);
           {frmPogoji.SeznamObratov[frmPogoji.Obrat-1];}
end;

procedure TFrmPrintPlahtaKreditor.QRLabel3Print(sender: TObject;
  var Value: String);
begin
  if ID_oper=1 then
    Value := OpisOznake(sqlPrnPlanKredOZNAKA.AsString)
  else
    Value := sqlPrnPlanKredNAZIVPARTNER.AsString;
end;

procedure TFrmPrintPlahtaKreditor.NogaOznakeBeforePrint(
  Sender: TQRCustomBand; var PrintBand: Boolean);
var
  I : integer;
begin
  CurrDan  := frmPogoji.DatumOd;
  Kolicine_O.Caption := '';
  I := 0;

  while CurrDan <= frmPogoji.DatumDo do begin
    Kolicine_O.Caption := Kolicine_O.Caption +
                          Kolicina_Oznaka(SumOznaka[I], CurrDan);
    Inc(I);
    CurrDan := CurrDan + 1;
  end;
  FillChar(SumOznaka, SizeOf(SumOznaka), 0);
end;

procedure TFrmPrintPlahtaKreditor.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  I, Proc : integer;
  Z_OK : boolean;
begin
  Kolicine_S.Caption := '';
  Kolicine_ZS.Caption := '';
  Kolicine_SZ_S.Caption := '';
  Kolicine_P_S.Caption := '';
  Kolicine_Pr_S.Caption := '';
  Z_OK := false;

  try
    dmSQL.Query('select DATUM, sum(KAPACITETA) as Kapaciteta, ' +
                       'SUM(INVERTI.KAPACITETA - '+
                       '    ((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASEDENO_Z) / KAPACITETA_L)) + '+
                       '     (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERTI.REZERVIRANO_Z) / KAPACITETA_L)) + '+
                       '     (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTRJENO_Z) / KAPACITETA_L)))) AS Prosto '+
                '  from INVERTI '+
                ' where OBRAT_ID = '+IntToStr(frmPogoji.Obrat)+
                  ' and PROSTOR_ID = 0' +
                  ' and DATUM >= '+FormatSQLDate(frmPogoji.DatumOd) +
                  ' and DATUM <= '+FormatSQLDate(frmPogoji.DatumDo) +
                  ' group by DATUM', 'dbRecepc');
  except
  end;

  I := 0;
  CurrDan  := frmPogoji.DatumOd;
  while CurrDan <= frmPogoji.DatumDo do begin
    if SumZakSk[I] <> 0 then begin
      Z_OK := true;
      Break;
    end;
    Inc(I);
    CurrDan := CurrDan + 1;
  end;

  QRLabel13.Enabled := Z_OK;
  QRLabel14.Enabled := Z_OK;

  I := 0;
  CurrDan  := frmPogoji.DatumOd;
  while CurrDan <= frmPogoji.DatumDo do begin
    Kolicine_S.Caption := Kolicine_S.Caption +
                          Kolicina_Oznaka(SumSkup[I], CurrDan);
    if Z_OK then begin
      Kolicine_ZS.Caption := Kolicine_ZS.Caption +
                             Kolicina_Oznaka(SumZakSk[I], CurrDan);
      Kolicine_SZ_S.Caption := Kolicine_SZ_S.Caption +
                               Kolicina_Oznaka(SumSkup[I]+SumZakSk[I], CurrDan);
    end;

    if dmSQL.SQL.Locate('DATUM',CurrDan,[]) then begin

      Kolicine_P_S.Caption := Kolicine_P_S.Caption +
                              Kolicina_Oznaka(dmSQL.SQL.FieldByName('Prosto').AsInteger, CurrDan);

      if dmSQL.SQL.FieldByName('Kapaciteta').AsInteger <> 0 then begin
        Proc := Round((dmSQL.SQL.FieldByName('Kapaciteta').AsInteger - dmSQL.SQL.FieldByName('Prosto').AsInteger) * 100 / dmSQL.SQL.FieldByName('Kapaciteta').AsInteger);
        Kolicine_Pr_S.Caption := Kolicine_Pr_S.Caption +
                                 Kolicina_Oznaka(Proc, CurrDan);
      end;
    end;

    Inc(I);
    CurrDan := CurrDan + 1;
  end;

  QRLabel13.Enabled := Z_OK;
  Kolicine_ZS.Enabled := Z_OK;
  QRLabel14.Enabled := Z_OK;
  Kolicine_SZ_S.Enabled := Z_OK;
  QRShape9.Enabled := Z_OK;
  QRShape10.Enabled := Z_OK;

  if Z_OK then begin
    Kolicine_P_S.Top := 56;
    Kolicine_Pr_S.Top := 73;
    QRLabel15.Top := 56;
    QRLabel17.Top := 73;
    QRShape11.Top := 86;
    QRBand1.Height := 90;
  end
  else begin
    Kolicine_P_S.Top := 22;
    Kolicine_Pr_S.Top := 39;
    QRLabel15.Top := 22;
    QRLabel17.Top := 39;
    QRShape11.Top := 52;
    QRBand1.Height := 58;
  end;

  FillChar(SumSkup, SizeOf(SumSkup), 0);
  FillChar(SumZakSk, SizeOf(SumZakSk), 0);

(*
  CurrDan  := frmPogoji.DatumOd;
  Kolicine_S.Caption := '';

  dmSQL.Query('select INVERT_KRED.DATUM,'+
                     'SUM(INVERT_KRED.KOLIKO_S) as KOLIKO_S, SUM(INVERT_KRED.KOLIKO_O) as KOLIKO_O '+
              'from INVERT_KRED '+
              'where INVERT_KRED.DATUM >= '   + FormatSQLDate(frmPogoji.DatumOd) +
               ' and INVERT_KRED.DATUM <= '   + FormatSQLDate(frmPogoji.DatumDo) +
               ' and INVERT_KRED.OBRAT_ID = ' + IntToStr(frmPogoji.Obrat) +
              'group by INVERT_KRED.DATUM '+
              'order by INVERT_KRED.DATUM', 'dbRecepc');

  while not dmSQL.SQL.EOF do begin

    Kolicine_S.Caption := Kolicine_S.Caption +
                          Kolicina_Oznaka(dmSQL.SQL.FieldByName('KOLIKO_S').AsInteger,
                                          dmSQL.SQL.FieldByName('DATUM').AsDateTime);

    dmSQL.SQL.Next;
    CurrDan := CurrDan + 1;
  end;

  CurrDan := CurrDan - 1;

  while CurrDan < frmPogoji.DatumDo do begin
    CurrDan := CurrDan + 1;
    Kolicine_S.Caption := Kolicine_S.Caption + RPad(OznakaDneva,4);
  end;  *)
end;

procedure TFrmPrintPlahtaKreditor.QRLabel9Print(sender: TObject;
  var Value: String);
begin
  Value := sqlPrnPlanKredKATEGORIJA.AsString;
end;

procedure TFrmPrintPlahtaKreditor.NogaKatBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  I, Proc : integer;
  Z_OK : boolean;
begin
  Kolicine_K.Caption := '';
  Kolicine_Z.Caption := '';
  Kolicine_K_Z.Caption := '';
  Kolicine_KP_S.Caption := '';
  Kolicine_KPr_S.Caption := '';
  Z_OK := false;

  try
    dmSQL.Query('select INVERTI.DATUM, sum(INVERTI.KAPACITETA) as Kapaciteta, '+
                       'SUM(INVERTI.KAPACITETA - '+
                       '    ((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASEDENO_Z) / KAPACITETA_L)) + '+
                       '     (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERTI.REZERVIRANO_Z) / KAPACITETA_L)) + '+
                       '     (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTRJENO_Z) / KAPACITETA_L)))) AS Prosto '+
                 ' from INVERTI, TIP_PROSTOR ' +
                ' where INVERTI.OBRAT_ID = '+IntToStr(frmPogoji.Obrat)+
                  ' and INVERTI.PROSTOR_ID = 0' +
                  ' and INVERTI.DATUM >= '+FormatSQLDate(frmPogoji.DatumOd) +
                  ' and INVERTI.DATUM <= '+FormatSQLDate(frmPogoji.DatumDo) +
                  ' and INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID ' +
                  ' and TIP_PROSTOR.KATEGORIJA_ID = '+IntToStr(CurrKat) +
                  ' group by INVERTI.DATUM', 'dbRecepc');
  except
  end;

  I := 0;
  CurrDan  := frmPogoji.DatumOd;
  while CurrDan <= frmPogoji.DatumDo do begin
    if SumZak[I] <> 0 then begin
      Z_OK := true;
      Break;
    end;
    Inc(I);
    CurrDan := CurrDan + 1;
  end;

  QRLabel11.Enabled := Z_OK;
  QRLabel12.Enabled := Z_OK;

  I := 0;
  CurrDan  := frmPogoji.DatumOd;
  while CurrDan <= frmPogoji.DatumDo do begin
    Kolicine_K.Caption := Kolicine_K.Caption +
                          Kolicina_Oznaka(SumKat[I], CurrDan);
    if Z_OK then begin
      Kolicine_Z.Caption := Kolicine_Z.Caption +
                            Kolicina_Oznaka(SumZak[I], CurrDan);
      Kolicine_K_Z.Caption := Kolicine_K_Z.Caption +
                              Kolicina_Oznaka(SumKat[I]+SumZak[I], CurrDan);
    end;

    if dmSQL.SQL.Locate('DATUM',CurrDan,[]) then begin

      Kolicine_KP_S.Caption := Kolicine_KP_S.Caption +
                               Kolicina_Oznaka(dmSQL.SQL.FieldByName('Prosto').AsInteger, CurrDan);

      if dmSQL.SQL.FieldByName('Kapaciteta').AsInteger <> 0 then begin
        Proc := Round((dmSQL.SQL.FieldByName('Kapaciteta').AsInteger - dmSQL.SQL.FieldByName('Prosto').AsInteger) * 100 / dmSQL.SQL.FieldByName('Kapaciteta').AsInteger);
        Kolicine_KPr_S.Caption := Kolicine_KPr_S.Caption +
                                  Kolicina_Oznaka(Proc, CurrDan);
      end;
    end;

    Inc(I);
    CurrDan := CurrDan + 1;
  end;

  QRLabel11.Enabled := Z_OK;
  Kolicine_Z.Enabled := Z_OK;
  QRLabel12.Enabled := Z_OK;
  Kolicine_K_Z.Enabled := Z_OK;
  QRShape14.Enabled := Z_OK;
  QRShape15.Enabled := Z_OK;

  if Z_OK then begin
    Kolicine_KP_S.Top := 56;
    Kolicine_KPr_S.Top := 73;
    QRLabel16.Top := 56;
    QRLabel19.Top := 73;
    NogaKat.Height := 90;
  end
  else begin
    Kolicine_KP_S.Top := 22;
    Kolicine_KPr_S.Top := 39;
    QRLabel16.Top := 22;
    QRLabel19.Top := 39;
    NogaKat.Height := 58;
  end;

  FillChar(SumKat, SizeOf(SumKat), 0);
  FillChar(SumZak, SizeOf(SumZak), 0);
end;

procedure TFrmPrintPlahtaKreditor.PageHeaderBeforePrint(
  Sender: TQRCustomBand; var PrintBand: Boolean);
var
  CurrDate : TDateTime;
  OpisDatum,OpisDan : String;
  Year, Month, Day: Word;

  function FormatDan(Vrednost : word; Dolzina : Integer) : string;
  var
    L : Integer;
  begin
    Result := IntToStr(Vrednost) + '.';

    L := Length(Result);
    if L>Dolzina then
      SetLength(Result,Dolzina)
    else if L<Dolzina then
      Result := Result+StringOfChar(' ',Dolzina-L);
  end;

begin
  OpisDatum := '';
  OpisDan := '';
  CurrDate := frmPogoji.DatumOd;

  while CurrDate <= frmPogoji.DatumDo do begin
    DecodeDate(CurrDate, Year, Month, Day);
    OpisDatum := OpisDatum + FormatDan(Day,4);
    OpisDan   := OpisDan   + PFD(FormatDateTime('ddd',CurrDate),4);
    CurrDate := CurrDate + 1;
  end;

  Datum.Caption := OpisDatum;
  Dan.Caption := OpisDan;
end;

end.
