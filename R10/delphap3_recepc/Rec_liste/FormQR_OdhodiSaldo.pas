unit FormQR_OdhodiSaldo;

// QuickReport simple list
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TQROdhodiSaldo = class(TForm)
    QuickReport: TQuickRep;
    PageHeader: TQRBand;
    Detail: TQRBand;
    PageNumber: TQRSysData;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    ImeGosta: TQRDBText;
    SobaGosta: TQRDBText;
    Datum_prih: TQRDBText;
    Prijavljen: TQRDBText;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel3: TQRLabel;
    Datum_odhoda: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    OpisRac: TQRDBText;
    QRLabel11: TQRLabel;
    QRDBText3: TQRDBText;
    QRLabel10: TQRLabel;
    QRLabel12: TQRLabel;
    QRBand1: TQRBand;
    QRShape2: TQRShape;
    SkupPosam: TQRLabel;
    SkupDolg: TQRLabel;
    QRLabel13: TQRLabel;
    SkupGosti: TQRLabel;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText1: TQRDBText;
    QRMemo1: TQRMemo;
    QRLabel14: TQRLabel;
    SkupSobe: TQRLabel;
    QRMemo2: TQRMemo;
    QRShape4: TQRShape;
    QRDBText2: TQRDBText;
    QRLabel15: TQRLabel;
    SubDetailStoritve: TQRSubDetail;
    GroupFooterBand1: TQRBand;
    GroupHeaderBand1: TQRBand;
    QRShape5: TQRShape;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRLabel16: TQRLabel;
    QRDBText15: TQRDBText;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRShape3: TQRShape;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRDBText18: TQRDBText;
    QRLabel28: TQRLabel;
    QRDBText19: TQRDBText;
    QRLabel29: TQRLabel;
    QRDBText20: TQRDBText;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure Datum_odhodaPrint(sender: TObject; var Value: string);
    procedure SkupDolgPrint(sender: TObject; var Value: String);
    procedure SkupPosamPrint(sender: TObject; var Value: String);
    procedure SkupGostiPrint(sender: TObject; var Value: String);
    procedure DetailBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SkupSobePrint(sender: TObject; var Value: String);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
    ID_oper : byte;
  public
    { Public declarations }
  end;

var
  QROdhodiSaldo: TQROdhodiSaldo;

  procedure TiskajListoOdhodovSaldi(ID : byte);

implementation

uses DataListe, FormOdhodiSaldo, Global_params, StrFunc, UnitListeREC,
  UnitPrevod;

{$R *.DFM}

procedure TiskajListoOdhodovSaldi(ID : byte);
begin
  with QROdhodiSaldo do begin
    ID_oper := ID;

    if OutputBin_Izp_prm <> 0 then
      QuickReport.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      QuickReport.Preview;
      {QuickReport.Print;}

    except
      QuickReport.QRPrinter.Free;
      QuickReport.QRPrinter := nil;
    end;
  end;
end;

procedure TQROdhodiSaldo.Naziv_obratePrint(sender: TObject; var Value: string);
begin
  with dmListe do
    Value := NazivObrata(TekociObrat);
end;

procedure TQROdhodiSaldo.Datum_odhodaPrint(sender: TObject; var Value: string);
begin
  with dmListe do
    Value := DateToStr(DatumDo);
end;

procedure TQROdhodiSaldo.SkupDolgPrint(sender: TObject; var Value: String);
begin
  Value := frmOdhodiSaldo.SkupajDolg.Text;
end;

procedure TQROdhodiSaldo.SkupPosamPrint(sender: TObject;
  var Value: String);
begin
  Value := frmOdhodiSaldo.SkupajPosam.Text;
end;

procedure TQROdhodiSaldo.SkupGostiPrint(sender: TObject;
  var Value: String);
begin
  Value := frmOdhodiSaldo.SkupajGostov.Text;
end;

procedure TQROdhodiSaldo.DetailBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if (frmOdhodiSaldo.sqlSaldoOdhodi['OPOMBA']<>'') AND (frmOdhodiSaldo.sqlSaldoOdhodi['OPOMBA']<>Null) then begin
    Detail.Height := 36;
    QRMemo1.Lines.Text := frmOdhodiSaldo.sqlSaldoOdhodi['OPOMBA'];
    QRMemo1.Enabled := true;
  end
  else begin
    QRMemo1.Lines.Text := '';
    if Recepcija_prm <> 'HIT' then
      Detail.Height := 26;
    QRMemo1.Enabled := false;
  end;
end;

procedure TQROdhodiSaldo.SkupSobePrint(sender: TObject; var Value: String);
begin
  Value := frmOdhodiSaldo.SkupajSob.Text;
end;

procedure TQROdhodiSaldo.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);

  procedure OdpriStortveGosta;
  begin
    with frmOdhodiSaldo do begin
      sqlStoritveGosta.Close;
      sqlStoritveGosta.ParamByName('VValuta').AsInteger := VodilnaValuta_prm;
      sqlStoritveGosta.Open;
    end;
  end;

begin
  QRDBText18.Enabled := Recepcija_prm = 'HIT';
  QRLabel28.Enabled := Recepcija_prm = 'HIT';
  QRDBText20.Enabled := Recepcija_prm = 'HIT';

  if ID_oper <> 1 then begin
    GroupHeaderBand1.Enabled := false;
    GroupFooterBand1.Enabled := false;
    SubDetailStoritve.Enabled := false;
  end
  else begin
    OdpriStortveGosta;
    ImeGosta.Font.Style := [fsBold];
    SobaGosta.Font.Style := [fsBold];
  end;

  if Auto_Agenc_prm OR PrikazPlacnik_prm OR (Recepcija_prm='CATEZ') OR (Recepcija_prm='BLED_GHT') OR (Recepcija_prm='PALACE') then begin
    QRLabel11.Caption := PrevedenTekst('Plaèilo');
    OpisRac.DataField := 'Placilo';
  end
  else begin
    QRLabel11.Caption := PrevedenTekst('Opis raè.');
    OpisRac.DataField := 'OpisRacuna';
  end;

  if {(Recepcija_prm='KRKA_ZDR') OR} (Recepcija_prm = 'DELFIN') then begin
//    Detail.Font.Size := 10;
//    SobaGosta.Font.Size := 10;
    SobaGosta.Font.Style :=[fsBold];
    QRShape4.Enabled := true;
  end;
end;

procedure TQROdhodiSaldo.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  I : integer;
begin
  QRMemo2.Lines.Text := '';
  for I:=0 to dmListe.SeznamPoTipih.Count-1 do
    QRMemo2.Lines.Text := QRMemo2.Lines.Text +
          RPad(NazivTipaSobe(StrToInt(dmListe.SeznamPoTipih.strings[I])),22) +
          RPad(IntToStr(Integer(dmListe.SeznamPoTipih.Objects[I]) mod 1000),10)+
          RPad(IntToStr(Integer(dmListe.SeznamPoTipih.Objects[I]) div 1000),6)+#13;
end;

end.
