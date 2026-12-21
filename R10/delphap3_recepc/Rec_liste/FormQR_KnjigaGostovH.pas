unit FormQR_KnjigaGostovH;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, quickrpt, ExtCtrls, QRExport, QRPDFFilt;

type
  TQRKnjigaGostovH = class(TForm)
    QRKnjigaGostovH: TQuickRep;
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel15: TQRLabel;
    Od_datuma: TQRLabel;
    QRLabel16: TQRLabel;
    Do_datuma: TQRLabel;
    Detail: TQRBand;
    ImeGosta: TQRDBText;
    SobaGosta: TQRDBText;
    Storitev: TQRDBText;
    Datum_prih: TQRDBText;
    Datum_odh: TQRDBText;
    Drzava: TQRDBText;
    Skupina: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QRBand2: TQRBand;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRShape2: TQRShape;
    taksa: TQRLabel;
    bivanje: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    Cenabivanja: TQRLabel;
    CenaTakse: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    Valutabivanja: TQRLabel;
    Valutatakse: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel1: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure Od_datumaPrint(sender: TObject; var Value: String);
    procedure Do_datumaPrint(sender: TObject; var Value: String);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure DetailBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QRKnjigaGostovH: TQRKnjigaGostovH;

  procedure TiskajKnjigoGostovH;

implementation

uses DataListe, FormKnjigaGostov, Global_params, DataSQL, UnitKonvertSQL;

{$R *.DFM}

procedure TiskajKnjigoGostovH;
begin
  with QRKnjigaGostovH do begin

    if OutputBin_Izp_prm <> 0 then
      QRKnjigaGostovH.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      QRKnjigaGostovH.Preview;
      {QuickReport.Print;}

    except
      QRKnjigaGostovH.QRPrinter.Free;
      QRKnjigaGostovH.QRPrinter := nil;
    end;
  end;
end;

procedure TQRKnjigaGostovH.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    Value := NazivObrata(TekociObrat);
end;

procedure TQRKnjigaGostovH.Od_datumaPrint(sender: TObject;
  var Value: String);
begin
  with dmListe do
    Value := DateToStr(DatumOd);
end;

procedure TQRKnjigaGostovH.Do_datumaPrint(sender: TObject;
  var Value: String);
begin
  with dmListe do
    Value := DateToStr(DatumDo);
end;

procedure TQRKnjigaGostovH.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  if frmKnjigaGostov.rgTip_gostov.ItemIndex = 1 then begin
    if Prevedi_prm then
      Naslov.Caption := 'LISTA DOMAÆIH GOSTIJU'
    else
      Naslov.Caption := 'LISTA DOMAÈIH GOSTOV';
  end
  else if frmKnjigaGostov.rgTip_gostov.ItemIndex = 2 then begin
    if Prevedi_prm then
      Naslov.Caption := 'LISTA STRANIH GOSTIJU'
    else
      Naslov.Caption := 'LISTA TUJIH GOSTOV';
  end;

end;

procedure TQRKnjigaGostovH.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  QRLabel18.Caption := frmKnjigaGostov.Label5.Caption;
  QRLabel19.Caption := frmKnjigaGostov.SkupGostov.Text;
  QRLabel20.Caption := frmKnjigaGostov.Label8.Caption;
  QRLabel21.Caption := frmKnjigaGostov.SkupOtrok_0.Text;
  QRLabel22.Caption := frmKnjigaGostov.Label9.Caption;
  QRLabel23.Caption := frmKnjigaGostov.SkupOtrok_2.Text;
end;

procedure TQRKnjigaGostovH.DetailBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  try
    dmSQL.Query(KonvertSQL.Prevedi_SQL(
        'select PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.storitev_id,'+
               'STORITEV.NAZIV,'+
               'PREMESTITEV.cenik_ai, CENIK_VR.CENA, VALUTA.OZNAKA'+
        ' from PREMESTITEV, STORITEV, CENIK_VR, VALUTA'+
        ' where PREMESTITEV.prijava_id=' + IntToStr(frmKnjigaGostov.sqlKnjigaPRIJAVA_ID.AsInteger)+
         ' and PREMESTITEV.status=''A'''+
         ' and ( PREMESTITEV.vrsta_storitve=3 OR '+
               ' (PREMESTITEV.vrsta_storitve=4 and (STORITEV.KRITERIJ_ID_1 in ('+Kriterij_TT_prm+') or 0 in ('+Kriterij_TT_prm+'))) ) '+
         ' and PREMESTITEV.vrsta_storitve=STORITEV.VRSTA_STORITVE'+
         ' and PREMESTITEV.storitev_id=STORITEV.STORITEV_ID'+
         ' and CENIK_VR.VALUTA_ID = VALUTA.VALUTA_ID'+
         ' and PREMESTITEV.CENIK_AI=CENIK_VR.SES_CENIK_AI'+
         ' and PREMESTITEV.VALUTA_ID=CENIK_VR.VALUTA_ID'+
         ' order by PREMESTITEV.storitev_id'), 'dbRecepc');

    if dmSQL.Prazno then
      bivanje.Caption := 'Prazno';

    if not dmSQL.Prazno then
    while not dmSQL.sql.eof do
    begin
      if dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsInteger = 3 then
      begin
        Bivanje.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
        Valutabivanja.Caption := dmSQL.SQL.FieldByName('OZNAKA').AsString;
        Cenabivanja.Caption := FormatFloat('###,###,##0.00',dmSQL.SQL.FieldByName('CENA').AsFloat);
      end
      else begin
        if (not ZahtevaDajatve2_prm) OR
           (dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger <> SifraDajatve2_prm) then
          begin
            Taksa.Caption := dmSQL.SQL.FieldByName('NAZIV').AsString;
            Valutatakse.Caption := dmSQL.SQL.FieldByName('OZNAKA').AsString;
            Cenatakse.Caption := FormatFloat('###,###,##0.00',dmSQL.SQL.FieldByName('CENA').AsFloat);
          end;
        end;
      dmSQL.SQL.Next;
    end;
    except
  end;
end;

end.

