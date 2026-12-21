unit FormListek;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, ExtCtrls, QuickRpt, QRCtrls, psReportQuick, DB, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmListek = class(TForm)
    qrListek: TQuickRep;
    QRBand1: TQRBand;
    LNaslov: TQRLabel;
    QRLabel1: TQRLabel;
    LAI: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    Opomba2: TQRLabel;
    sqlListek: TFDQuery;
    sqlListekBIV_VS: TFloatField;
    sqlListekBIV_ID: TFloatField;
    sqlListekNAZIV_PAKETA: TStringField;
    sqlListekDAT_OD: TDateTimeField;
    sqlListekDAT_DO: TDateTimeField;
    sqlListekVELJA: TDateTimeField;
    sqlListekSTOR_VS: TFloatField;
    sqlListekSTOR_ID: TFloatField;
    sqlListekNAZIV_STORITVE: TStringField;
    sqlListekOPIS_STORITVE: TStringField;
    sqlListekBC_1: TStringField;
    sqlListekBC_2: TStringField;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    sqlListekIME_GOSTA: TStringField;
    QRDBText7: TQRDBText;
    Barkoda: TpsQrBarcode;
    Barkoda2: TpsQrBarcode;
    sqlListek_All: TFDQuery;
    StringField1: TStringField;
    FloatField1: TFloatField;
    FloatField2: TFloatField;
    StringField2: TStringField;
    DateTimeField1: TDateTimeField;
    DateTimeField2: TDateTimeField;
    DateTimeField3: TDateTimeField;
    FloatField3: TFloatField;
    FloatField4: TFloatField;
    StringField3: TStringField;
    StringField4: TStringField;
    StringField5: TStringField;
    StringField6: TStringField;
    sqlListekID: TFloatField;
    sqlListek_AllID: TFloatField;
    sqlListekGOST_ID: TFloatField;
    sqlListek_AllGOST_ID: TFloatField;
    Barkoda_G: TpsQrBarcode;
    QRLabel6: TQRLabel;
    Opomba3: TQRLabel;
    procedure qrListekBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand; var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure Tiskaj_Listke(P_id : integer; Status : string);
  end;

var
  frmListek: TfrmListek;

implementation

uses
  Printers, Global_params, DataAIOsnovaSeqRCP, DataKronologija, Appglob, 
  Globals;

{$R *.dfm}

procedure TfrmListek.Tiskaj_Listke(P_id : integer; Status : string);
var
  IndexBarKodaTiskalnik : integer;

  procedure PostaviIndexBarKodaTiskalnik;
  var
    I : integer;
  begin
    IndexBarKodaTiskalnik := -1;

    for I := 0 to Printer.Printers.Count-1 do begin
      if Printer.Printers[I] = HotSpotTiskalnik_prm then begin
        IndexBarKodaTiskalnik := I;
        Break;
      end;
    end;
  end;

begin
  sqlListek_All.Close;
  sqlListek_All.paramByName('P_ID').AsInteger:=P_id;
  sqlListek_All.paramByName('Status').AsString:=Status;
  sqlListek_All.paramByName('JS').AsInteger:=ListekJS_prm;
  sqlListek_All.Open;

  if (not (sqlListek_All.Eof AND sqlListek_All.Bof)) AND
     (MessageDlg('Potrditev tiskanja listkov? ',mtConfirmation,[mbYes,mbNo],0)=mrYes) then begin

    PostaviIndexBarKodaTiskalnik;

    if IndexBarKodaTiskalnik <> -1 then
      frmListek.qrListek.PrinterSettings.PrinterIndex := IndexBarKodaTiskalnik;

    while not sqlListek_All.Eof do begin
      sqlListek.Close;
      sqlListek.paramByName('ID').AsInteger:=sqlListek_AllID.AsInteger;
      sqlListek.paramByName('P_ID').AsInteger:=P_id;
      sqlListek.paramByName('Status').AsString:=Status;
      sqlListek.paramByName('JS').AsInteger:=ListekJS_prm;
      sqlListek.Open;

    //    frmListek.qrListek.Preview;
      frmListek.qrListek.Print;

      sqlListek_All.Next
    end;

  end;

end;


procedure TfrmListek.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  bkoda, Stavek : string;
begin
  if ListekGlava_prm <> '' then
    LNaslov.Caption := ListekGlava_prm;

  if ListekOpis1_prm <> '' then
    Opomba2.Caption := ListekOpis1_prm;

  if ListekOpis2_prm <> '' then
    Opomba3.Caption := ListekOpis2_prm;


  LAI.Caption := IntToStr(dmAIOsnovaSeqRCP.NovaSifra('LISTEK_'+IntToStr(sqlListekSTOR_VS.AsInteger)+'_'+IntToStr(sqlListekSTOR_ID.AsInteger)+'_ID'));

  Opomba2.Enabled := (sqlListekBC_1.AsString <> '') OR (sqlListekBC_2.AsString <> '');
  Opomba3.Enabled := Opomba2.Enabled;

  Barkoda_G.Enabled := sqlListekBC_1.AsString <> '';
  bkoda := FormatFloat('00000000000000',sqlListekGOST_ID.AsFloat);
  try
    Barkoda_G.BarCode := bkoda;
  except
  end;

  Barkoda.Enabled := sqlListekBC_1.AsString <> '';
  if sqlListekBC_1.AsString <> '' then
    try
      Barkoda.BarCode := sqlListekBC_1.AsString;
    except
    end;

  Barkoda2.Enabled := sqlListekBC_2.AsString <> '';
  if sqlListekBC_2.AsString <> '' then
    Barkoda2.BarCode := sqlListekBC_2.AsString;

  QRLabel6.Caption := ' ';

  Stavek := 'IZPIS LISTKA: '+ sqlListekIME_GOSTA.AsString +
                     ' No: '+ LAI.Caption + ' ' + sqlListekNAZIV_STORITVE.AsString +
                   ' velja '+ FormatDateTime('dd.mm.yyyy',sqlListekDAT_OD.AsDateTime)+'-'+FormatDateTime('dd.mm.yyyy',sqlListekDAT_DO.AsDateTime);
  dmKronologija.VpisiKronologijo(TekociObrat,AppGlob.Uporabnik,Now, Stavek);

end;

procedure TfrmListek.qrListekBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
{  qrNalepka.Page.Width := 84.93;
  qrNalepka.Page.Length := 169.86;
  qrNalepka.Page.Orientation :=}
end;

end.
