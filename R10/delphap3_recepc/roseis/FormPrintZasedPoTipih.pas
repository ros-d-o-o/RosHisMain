unit FormPrintZasedPoTipih;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Qrctrls, quickrpt, Printers, Db, ExtCtrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TFrmPrintZasedPoTipih = class(TForm)
    QuickRep1: TQuickRep;
    PageHeader: TQRBand;
    PageFooter: TQRBand;
    QRSysData1: TQRSysData;
    Datum: TQRLabel;
    Detail: TQRBand;
    Soba: TQRLabel;
    Tip_zasedenosti: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    OdDatuma: TQRLabel;
    DoDatuma: TQRLabel;
    QRLabel6: TQRLabel;
    NazivObrata: TQRLabel;
    QRShape2: TQRShape;
    Naslov: TQRLabel;
    sqlZasedTipi: TFDQuery;
    sqlZasedTipiDATUM: TDateTimeField;
    sqlZasedTipiTIP_PROSTOR_ID: TFloatField;
    sqlZasedTipiZASED: TFloatField;
    sqlZasedTipiREZERV: TFloatField;
    sqlZasedTipiPROSTO: TFloatField;
    sqlZasedTipiNAZIV_KAT: TStringField;
    sqlZasedTipiNAZIV_TIP: TStringField;
    QRGroup1: TQRGroup;
    QRDBText1: TQRDBText;
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    Tip_zasedenosti_kat: TQRLabel;
    Tip_zasedenosti_obr: TQRLabel;
    sqlZased_kat: TFDQuery;
    sqlZased_obr: TFDQuery;
    sqlZased_katDATUM: TDateTimeField;
    sqlZased_katZASED: TFloatField;
    sqlZased_katREZERV: TFloatField;
    sqlZased_katPROSTO: TFloatField;
    sqlZased_obrDATUM: TDateTimeField;
    sqlZased_obrZASED: TFloatField;
    sqlZased_obrREZERV: TFloatField;
    sqlZased_obrPROSTO: TFloatField;
    sqlZasedTipiKATEGORIJA_ID: TFloatField;
    QRShape3: TQRShape;
    QRLabel3: TQRLabel;
    sqlTip_osn: TFDQuery;
    Dan: TQRLabel;
    sqlTip_osnZ: TFDQuery;
    procedure DetailBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure OdDatumaPrint(sender: TObject; var Value: String);
    procedure DoDatumaPrint(sender: TObject; var Value: String);
    procedure NazivObrataPrint(sender: TObject; var Value: String);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRLabel3Print(sender: TObject; var Value: String);
    procedure PageHeaderBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure TiskajZasedenostTipiDnevi;
  end;

var
  FrmPrintZasedPoTipih: TFrmPrintZasedPoTipih;

implementation

uses
  FormPogoji, StrFunc, AppGlob, Global_params, UnitPrevod, FormZpoTipih;

{$R *.DFM}

procedure TFrmPrintZasedPoTipih.DetailBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  CurrTip,Koliko : integer;
begin
  CurrTip := sqlZasedTipiTIP_PROSTOR_ID.AsInteger;
  Soba.Caption := sqlZasedTipiNAZIV_TIP.AsString;
  Tip_zasedenosti.Caption := '';

  while (not sqlZasedTipi.Eof) AND (sqlZasedTipiTIP_PROSTOR_ID.AsInteger = CurrTip) do begin

    Koliko := sqlZasedTipiPROSTO.AsInteger;

    Tip_zasedenosti.Caption := Tip_zasedenosti.Caption + RPad(IntToStr(Koliko),4);

    sqlZasedTipi.Next;
  end;

  if (not sqlZasedTipi.Eof) AND (sqlZasedTipiTIP_PROSTOR_ID.AsInteger <> CurrTip) then
    sqlZasedTipi.Prior;
end;

procedure TFrmPrintZasedPoTipih.TiskajZasedenostTipiDnevi;
begin
  with QuickRep1 do begin
    sqlZasedTipi.Close;

    if frmZpoTipih.cbZakup.Checked then
      sqlZasedTipi.SQL.Text := sqlTip_osnZ.SQL.Text
    else
      sqlZasedTipi.SQL.Text := sqlTip_osn.SQL.Text;

    if Tip_prostor_sort_prm then
      sqlZasedTipi.SQL.Text := sqlZasedTipi.SQL.Text +
                               ' ORDER BY KATEGORIJA.KATEGORIJA_ID,TIP_PROSTOR.SORT_ID,INVERTI.DATUM'
    else
      sqlZasedTipi.SQL.Text := sqlZasedTipi.SQL.Text +
                               ' ORDER BY KATEGORIJA.KATEGORIJA_ID,INVERTI.TIP_PROSTOR_ID,INVERTI.DATUM';

    sqlZasedTipi.ParamByName('D_od').AsDateTime := frmPogoji.DatumOd;
    sqlZasedTipi.ParamByName('D_do').AsDateTime := frmPogoji.DatumDo;
    sqlZasedTipi.ParamByName('obr').AsInteger := frmPogoji.Obrat;
    sqlZasedTipi.Open;

    try
      Preview;
    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;

  end;
end;



procedure TFrmPrintZasedPoTipih.OdDatumaPrint(sender: TObject;
  var Value: String);
begin
  Value := DateToStr(frmPogoji.DatumOd);
end;

procedure TFrmPrintZasedPoTipih.DoDatumaPrint(sender: TObject;
  var Value: String);
begin
  Value := DateToStr(frmPogoji.DatumDo);
end;

procedure TFrmPrintZasedPoTipih.NazivObrataPrint(sender: TObject;
  var Value: String);
begin
  Value := frmPogoji.NazivObrata(frmPogoji.Obrat);
           {frmPogoji.SeznamObratov[frmPogoji.Obrat-1];}
end;

procedure TFrmPrintZasedPoTipih.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Koliko : Integer;
begin
  sqlZased_kat.Close;
  sqlZased_kat.ParamByName('D_od').AsDateTime := frmPogoji.DatumOd;
  sqlZased_kat.ParamByName('D_do').AsDateTime := frmPogoji.DatumDo;
  sqlZased_kat.ParamByName('obr').AsInteger := frmPogoji.Obrat;
  sqlZased_kat.ParamByName('Kat').AsInteger := sqlZasedTipiKATEGORIJA_ID.AsInteger;
  sqlZased_kat.Open;

  Tip_zasedenosti_kat.Caption := '';

  while (not sqlZased_kat.Eof) do begin

    Koliko := sqlZased_katPROSTO.AsInteger;

    Tip_zasedenosti_kat.Caption := Tip_zasedenosti_kat.Caption + RPad(IntToStr(Koliko),4);

    sqlZased_kat.Next;
  end;
end;

procedure TFrmPrintZasedPoTipih.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Koliko : Integer;
begin
  sqlZased_obr.Close;
  sqlZased_obr.ParamByName('D_od').AsDateTime := frmPogoji.DatumOd;
  sqlZased_obr.ParamByName('D_do').AsDateTime := frmPogoji.DatumDo;
  sqlZased_obr.ParamByName('obr').AsInteger := frmPogoji.Obrat;
  sqlZased_obr.Open;

  Tip_zasedenosti_obr.Caption := '';

  while (not sqlZased_obr.Eof) do begin

    Koliko := sqlZased_obrPROSTO.AsInteger;

    Tip_zasedenosti_obr.Caption := Tip_zasedenosti_obr.Caption + RPad(IntToStr(Koliko),4);

    sqlZased_obr.Next;
  end;
end;

procedure TFrmPrintZasedPoTipih.QRLabel3Print(sender: TObject;
  var Value: String);
begin
  if Prevedi_prm then begin
    Value := PrevedenTekst('- slobodne kapacitete');
  end
  else begin
    Value := PrevedenTekst('- proste kapacitete');
  end;
end;

procedure TFrmPrintZasedPoTipih.PageHeaderBeforePrint(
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
