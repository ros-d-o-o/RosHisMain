unit FormPrintPlahta;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Qrctrls, quickrpt, Printers, Db, ExtCtrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TFrmPrintPlahta = class(TForm)
    QuickRep1: TQuickRep;
    SqlR_pregled: TFDQuery;
    dsSqlR_pregled: TDataSource;
    PageHeader: TQRBand;
    PageFooter: TQRBand;
    QRSysData1: TQRSysData;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    Datum: TQRLabel;
    Detail: TQRBand;
    Soba: TQRLabel;
    Tip_zasedenosti: TQRLabel;
    SqlR_pregledDATUM: TDateTimeField;
    SqlR_pregledPROSTOR_ID: TStringField;
    SqlR_pregledTIP_ZASEDENOSTI: TFloatField;
    QRShape1: TQRShape;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    OdDatuma: TQRLabel;
    DoDatuma: TQRLabel;
    QRLabel6: TQRLabel;
    NazivObrata: TQRLabel;
    QRShape2: TQRShape;
    procedure DetailBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure OdDatumaPrint(sender: TObject; var Value: String);
    procedure DoDatumaPrint(sender: TObject; var Value: String);
    procedure DatumPrint(sender: TObject; var Value: String);
    procedure NazivObrataPrint(sender: TObject; var Value: String);
    procedure QuickRep1BeforePrint(Sender: TQuickRep;
      var PrintReport: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure IzpisiPlahto;
  end;

var
  FrmPrintPlahta: TFrmPrintPlahta;

implementation

uses
  FormPogoji;

{$R *.DFM}

procedure TFrmPrintPlahta.DetailBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  CurrSoba : String;

  function OpisZasedenosti(Zasedenost : string; Datum : TDateTime; Dolzina : Integer) : string;
  var
    L : Integer;
    Z,V : string;
  begin
    V := Trim(Zasedenost);
    Z := Copy(V,1,1);

    if Z='1' then begin    { prosto }
      if DayOfWeek(Datum) = 1 then
        Result := ':'
      else
        Result := '.'
    end
    else if Z='2' then begin    { zasedeno }
      if Copy(V,3,1)='1' then
        Result := 'X' + Copy(V,2,1) + 'm'
      else if Copy(V,3,1)='2' then
        Result := 'X' + Copy(V,2,1) + 'ž'
      else if Copy(V,3,1)='3' then
        Result := 'X' + Copy(V,2,1)
      else
        Result := 'X'
    end

    else if Z='7' then     { zakupljeno }
      Result := 'Z'

    else if Z='5' then begin   { potrjeno }
      if Copy(V,3,1)='1' then
        Result := 'P' + Copy(V,2,1) + 'm'
      else if Copy(V,3,1)='2' then
        Result := 'P' + Copy(V,2,1) + 'ž'
      else if Copy(V,3,1)='3' then
        Result := 'P' + Copy(V,2,1)
      else
        Result := 'P'
    end

    else if Z='6' then begin   { fizicno potrjeno }
      if Copy(V,3,1)='1' then
        Result := 'F' + Copy(V,2,1) + 'm'
      else if Copy(V,3,1)='2' then
        Result := 'F' + Copy(V,2,1) + 'ž'
      else if Copy(V,3,1)='3' then
        Result := 'F' + Copy(V,2,1)
      else
        Result := 'F'
    end

    else if Z='3' then begin   { fizicno rezervirano }
      if Copy(V,3,1)='1' then
        Result := 'f' + Copy(V,2,1) + 'm'
      else if Copy(V,3,1)='2' then
        Result := 'f' + Copy(V,2,1) + 'ž'
      else if Copy(V,3,1)='3' then
        Result := 'f' + Copy(V,2,1)
      else
        Result := 'f'
    end

    else begin                               { rezervirano }
      if Copy(V,3,1)='1' then
        Result := 'R' + Copy(V,2,1) + 'm'
      else if Copy(V,3,1)='2' then
        Result := 'R' + Copy(V,2,1) + 'ž'
      else if Copy(V,3,1)='3' then
        Result := 'R' + Copy(V,2,1)
      else
        Result := 'R';
    end;

  (*  if Trim(Zasedenost)='1' then begin    { prosto }
      if DayOfWeek(Datum) = 1 then
        Result := ':'
      else
        Result := '.'
    end
    else if Trim(Zasedenost)='2' then     { zasedeno }
      Result := 'X'
    else if Trim(Zasedenost)='7' then     { zakupljeno }
      Result := 'Z'
    else if Trim(Zasedenost)>='5' then    { potrjeno }
      Result := 'P'
    else                                  { rezervirano }
      Result := 'R';  *)


    L := Length(Result);
    if L>Dolzina then
      SetLength(Result,Dolzina)
    else if L<Dolzina then
      Result := Result+StringOfChar(' ',Dolzina-L);
  end;

begin
  CurrSoba := SqlR_pregledPROSTOR_ID.AsString;
  Soba.Caption := CurrSoba;
  Tip_zasedenosti.Caption := '';

  while (not SqlR_pregled.Eof) AND (SqlR_pregledPROSTOR_ID.AsString = CurrSoba) do begin

    Tip_zasedenosti.Caption := Tip_zasedenosti.Caption +
                               OpisZasedenosti(SqlR_pregledTIP_ZASEDENOSTI.AsString,
                                               SqlR_pregledDATUM.AsDateTime, 4);

    SqlR_pregled.Next;
  end;

  if (not SqlR_pregled.Eof) AND (SqlR_pregledPROSTOR_ID.AsString <> CurrSoba) then
    SqlR_pregled.Prior;
end;

procedure TFrmPrintPlahta.IzpisiPlahto;
begin
  SqlR_pregled.Close;
  SqlR_pregled.Open;

  with QuickRep1 do
    try
      Preview;
    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;

  SqlR_pregled.Close;
end;



procedure TFrmPrintPlahta.DatumPrint(sender: TObject; var Value: String);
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
    CurrDate := CurrDate + 1;
  end;

  Value := OpisDatum;
end;

procedure TFrmPrintPlahta.OdDatumaPrint(sender: TObject;
  var Value: String);
begin
  Value := DateToStr(frmPogoji.DatumOd);
end;

procedure TFrmPrintPlahta.DoDatumaPrint(sender: TObject;
  var Value: String);
begin
  Value := DateToStr(frmPogoji.DatumDo);
end;

procedure TFrmPrintPlahta.NazivObrataPrint(sender: TObject;
  var Value: String);
begin
  Value := frmPogoji.NazivObrata(frmPogoji.Obrat);
           {frmPogoji.SeznamObratov[frmPogoji.Obrat-1];}
end;

procedure TFrmPrintPlahta.QuickRep1BeforePrint(Sender: TQuickRep;
  var PrintReport: Boolean);
begin
  if frmPogoji.Tip_Recepcija_prm='ZDR_DOM' then begin
    QuickRep1.page.Orientation := poPortrait;
    Detail.Height := 18;
    Tip_zasedenosti.Font.Size := 6;
    Soba.Font.Size := 6;
    Datum.Font.Size := 6;
    QRLabel2.Font.Size := 6;
    QRShape1.Width := 700;
  end;
end;

end.
