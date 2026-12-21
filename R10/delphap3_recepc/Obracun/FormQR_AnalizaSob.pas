unit FormQR_AnalizaSob;

interface

uses
  Windows, Variants, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, 
  ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBCGrids, Mask, DBCtrls,ComCtrls,
  QRExport, QRPDFFilt;


type
  TQR_AnalizaSob = class(TQuickRep)
    DetailBand1: TQRBand;
    PageFooterBand1: TQRBand;
    QRDateTime: TQRSysData;
    PageHeaderBand1: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRShape1: TQRShape;
    QRLabel8: TQRLabel;
    DatumOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumDo: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    GroupSoba: TQRGroup;
    QRBand1: TQRBand;
    QRLabel7: TQRLabel;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRDBText11: TQRDBText;
    QRDBText2: TQRDBText;
    QRLabel9: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel11: TQRLabel;
    QRDBText7: TQRDBText;
    QRBand2: TQRBand;
    QRExpr8: TQRExpr;
    QRLabel15: TQRLabel;
    QRShape2: TQRShape;
    QRDBText10: TQRDBText;
    QRShape3: TQRShape;
    QRLabel10: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel5: TQRLabel;
    QRDBText8: TQRDBText;
    QRExpr1: TQRExpr;
    QRExpr4: TQRExpr;
    QRDBText1: TQRDBText;
    QRDBText4: TQRDBText;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRLabel3: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel14: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure DatumOdPrint(sender: TObject; var Value: String);
    procedure DatumDoPrint(sender: TObject; var Value: String);
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    ID_oper : byte;
  public

  end;

var
  QR_AnalizaSob: TQR_AnalizaSob;

  procedure TiskajAnalizoSob;


implementation

uses
  DataObracun, Global_params, FormAnalizaSob, UnitPrevod;


{$R *.DFM}

procedure TiskajAnalizoSob;
begin
  with QR_AnalizaSob,dmObracun,frmAnalizaSob do begin

    case rgOblika.ItemIndex of
      0 :  begin
             GroupSoba.Enabled := true;
             QRBand2.Enabled := true;

             QRDBText8.Enabled := false;
             QRLabel2.Enabled := false;

             QRDBText1.Enabled := false;
             QRDBText4.Enabled := false;

             QRDBText7.DataField := 'DATUM';
             QRLabel9.Caption := PrevedenTekst('Datum');
             QRExpr2.Enabled := false;
           end;
      1 :  begin
             GroupSoba.Enabled := false;
             QRBand2.Enabled := false;

             QRDBText8.Enabled := true;
             QRLabel2.Enabled := true;

             QRDBText7.DataField := 'GOSTOV';
             QRLabel9.Caption := PrevedenTekst('Gostov');
             QRExpr2.Enabled := true;
           end;
        else begin
             GroupSoba.Enabled := false;
             QRBand2.Enabled := false;

             QRDBText8.Enabled := true;
             QRLabel2.Enabled := true;

             QRDBText3.Enabled := false;
             QRLabel4.Enabled := false;

             QRDBText7.DataField := 'GOSTOV';
             QRLabel9.Caption := PrevedenTekst('Gostov');
             QRExpr2.Enabled := true;
        end;
    end;


    if OutputBin_Izp_prm <> 0 then
      QR_AnalizaSob.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_AnalizaSob.DatumOdPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQR_AnalizaSob.DatumDoPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TQR_AnalizaSob.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

procedure TQR_AnalizaSob.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  QRLabel12.Caption := frmAnalizaSob.ZasedS.Text;
  QRLabel14.Caption := frmAnalizaSob.ZasedL.Text;
end;

end.
