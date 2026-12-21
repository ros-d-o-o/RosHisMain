unit FormPrintPlahta;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Qrctrls, quickrpt, Db, ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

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
  begin
    if Trim(Zasedenost)='1' then begin    { prosto }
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
      Result := 'R';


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

  try
    {QRprinter.Cleanup;
    QuickRep1.Prepare;}
    QuickRep1.Preview;
    {QRprinter.Cleanup;}
  except
    {QRprinter.Cleanup;}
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
  Value := frmPogoji.SeznamObratov[frmPogoji.Obrat-1];
end;

end.
