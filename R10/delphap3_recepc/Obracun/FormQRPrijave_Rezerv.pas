unit FormQRPrijave_Rezerv;

interface

uses
  Windows, Variants, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, 
  ExtCtrls, Forms, Quickrpt, QRCtrls, Db, QRExport, QRPDFFilt;

type
  TQRPrijave_Rezerv = class(TQuickRep)
    DetailBand1: TQRBand;
    PageFooterBand1: TQRBand;
    QRDateTime: TQRSysData;
    PageHeaderBand1: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRShape1: TQRShape;
    QRLabel6: TQRLabel;
    QRLabel8: TQRLabel;
    DatumOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumDo: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText6: TQRDBText;
    QRBand1: TQRBand;
    QRLabel7: TQRLabel;
    QRLabel10: TQRLabel;
    QRDBText2: TQRDBText;
    QRLabel9: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel14: TQRLabel;
    QRDBText7: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRGroup1: TQRGroup;
    QRDBText13: TQRDBText;
    QRShape2: TQRShape;
    SkupS_Prij: TQRLabel;
    SkupS_Rez: TQRLabel;
    SkupS_Stor: TQRLabel;
    SkupG_Prij: TQRLabel;
    SkupG_Rez: TQRLabel;
    SkupG_Stor: TQRLabel;
    SkupN_Prij: TQRLabel;
    SkupN_Rez: TQRLabel;
    SkupN_Stor: TQRLabel;
    SkupS_Non: TQRLabel;
    SkupG_Non: TQRLabel;
    SkupN_Non: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure DatumOdPrint(sender: TObject; var Value: String);
    procedure DatumDoPrint(sender: TObject; var Value: String);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    ID_oper : byte;
  public

  end;

var
  QRPrijave_Rezerv: TQRPrijave_Rezerv;

  procedure TiskajPrijaveInRezervacije;


implementation

uses
  DataObracun, FormPrijave_Rezerv, Global_params;


{$R *.DFM}

procedure TiskajPrijaveInRezervacije;
begin
  with QRPrijave_Rezerv do begin

    if frmPrijave_Rezerv.rgOblika.ItemIndex = 0 then begin
      QRGroup1.Enabled := false;
      QRDBText4.Enabled := false;
      QRLabel9.Enabled := false;
      QRDBText7.Enabled := true;
    end
    else begin
      QRGroup1.Enabled := true;
      QRDBText4.Enabled := true;
      QRLabel9.Enabled := true;
      QRDBText7.Enabled := false;
    end;

    if OutputBin_Izp_prm <> 0 then
      QRPrijave_Rezerv.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQRPrijave_Rezerv.DatumOdPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQRPrijave_Rezerv.DatumDoPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TQRPrijave_Rezerv.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
    SkupS_Prij.Caption := frmPrijave_Rezerv.SkupGostiS.Text;
    SkupS_Rez.Caption := frmPrijave_Rezerv.SkupRezervS.Text;
    SkupS_Stor.Caption := frmPrijave_Rezerv.SkupStornoS.Text;
    SkupS_Non.Caption := frmPrijave_Rezerv.SkupNoShowS.Text;

    SkupG_Prij.Caption := frmPrijave_Rezerv.SkupGosti.Text;
    SkupG_Rez.Caption := frmPrijave_Rezerv.SkupRezerv.Text;
    SkupG_Stor.Caption := frmPrijave_Rezerv.SkupStorno.Text;
    SkupG_Non.Caption := frmPrijave_Rezerv.SkupNoShow.Text;

    SkupN_Prij.Caption := frmPrijave_Rezerv.SkupGostiN.Text;
    SkupN_Rez.Caption := frmPrijave_Rezerv.SkupRezervN.Text;
    SkupN_Stor.Caption := frmPrijave_Rezerv.SkupStornoN.Text;
    SkupN_Non.Caption := frmPrijave_Rezerv.SkupNoShowN.Text;

end;

end.
