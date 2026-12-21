unit FormQR_RacuniMirovanje;

interface

uses Windows,Variants, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, QRExport, QRPDFFilt;

type
  TQR_RacuniMirovanje = class(TQuickRep)
    DetailBand1: TQRBand;
    QRDBText2: TQRDBText;
    SobaGosta: TQRDBText;
    QRDBText3: TQRDBText;
    PageFooterBand1: TQRBand;
    QRDateTime: TQRSysData;
    PageHeaderBand1: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRShape1: TQRShape;
    QRDBText4: TQRDBText;
    QRLabel3: TQRLabel;
    QRDBText1: TQRDBText;
    QRBand1: TQRBand;
    QRShape2: TQRShape;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRDBText7: TQRDBText;
    QRMemo1: TQRMemo;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
  private

  public

  end;

var
  QR_RacuniMirovanje: TQR_RacuniMirovanje;

  procedure TiskajRacuniMorovanje;


implementation

uses DataObracun, Global_params;


{$R *.DFM}

procedure TiskajRacuniMorovanje;
begin
  with dmObracun do begin
    sqlRacuniVMir.Close;
    sqlRacuniVMir.ParamByName('Obr').AsInteger := TekociObrat;
    sqlRacuniVMir.Open;
  end;

  with QR_RacuniMirovanje do begin

    if OutputBin_Izp_prm <> 0 then
      QR_RacuniMirovanje.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_RacuniMirovanje.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  with dmObracun do
    if (sqlRacuniVMir['OPOMBA']<>'') AND (sqlRacuniVMir['OPOMBA']<>Null) then begin
      DetailBand1.Height := 36;
      QRMemo1.Lines.Text := sqlRacuniVMir['OPOMBA'];
    end
    else begin
      QRMemo1.Lines.Text := '';
      DetailBand1.Height := 26;
    end;
end;

procedure TQR_RacuniMirovanje.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

end.
