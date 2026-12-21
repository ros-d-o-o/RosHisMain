unit FormQR_StoritveGostov;

// QuickReport simple list
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Grids, MipsComp, StdCtrls, ExtCtrls, DB, Quickrpt, Qrctrls, QRExport,
  QRPDFFilt;

type
  TQRStoritveGostov = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    GlavaRacun: TQRBand;
    QRLabel5: TQRLabel;
    QRLabel7: TQRLabel;
    QRShape3: TQRShape;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    GlavaPlacila: TQRBand;
    QRShape1: TQRShape;
    QRLabel14: TQRLabel;
    SubDetail_Racuni: TQRSubDetail;
    Racun_plac: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRLabel1: TQRLabel;
    QRDBText10: TQRDBText;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel12: TQRLabel;
    GroupFooterBand1: TQRBand;
    QRShape4: TQRShape;
    QRDBText17: TQRDBText;
    ChildBand1: TQRChildBand;
    QRBand1: TQRBand;
    Naziv_placila: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRLabel15: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel13: TQRLabel;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRLabel30: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRDBText15: TQRDBText;
    QRLabel16: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure SubDetail_RacuniBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QRStoritveGostov: TQRStoritveGostov;

  procedure TiskajStoritveGostovSobe;


implementation

uses
  Globals, Global_params, FormSaldoSobe;

{$R *.DFM}

procedure TiskajStoritveGostovSobe;
begin
  with QRStoritveGostov do begin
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

procedure TQRStoritveGostov.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  Value := TekociNazivObrata;
end;

procedure TQRStoritveGostov.SubDetail_RacuniBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  ChildBand1.Enabled := false;

  if (frmPodatkiSobe.cdsStor_PrikazVRSTA_STORITVE.AsInteger in [7,8,12]) AND
     (frmPodatkiSobe.cdsStor_PrikazOBRAT.AsString <> '') then begin
    QRLabel29.Caption := frmPodatkiSobe.cdsStor_PrikazOBRAT.AsString;
    QRLabel32.Caption := frmPodatkiSobe.cdsStor_prikazGastRac.AsString;
    ChildBand1.Enabled := true;
  end;
end;

end.
