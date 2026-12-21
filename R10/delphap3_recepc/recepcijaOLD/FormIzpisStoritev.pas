unit FormIzpisStoritev;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, ExtCtrls, Db, quickrpt, Qrctrls;

type
  TfrmQRIzpisStoritev = class(TForm)
    QuickReport: TQuickRep;
    PageHeader: TQRBand;
    Master: TQRBand;
    PageNumber: TQRSysData;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QRLabel1: TQRLabel;
    NazivStoritve: TQRDBText;
    NazivVrste: TQRDBText;
    Storitev_id: TQRDBText;
    QRShape2: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel12: TQRLabel;
    QRDBText4: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText1: TQRDBText;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRDBText3: TQRDBText;
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
  private
    { Private declarations }
    ID_oper : byte;
  public
    { Public declarations }
    procedure IzpisStoritev(ID : byte);
  end;

var
  frmQRIzpisStoritev: TfrmQRIzpisStoritev;


implementation

uses
  RecpGlob, DataStoritve;


{$R *.DFM}



procedure TfrmQRIzpisStoritev.IzpisStoritev(ID : byte);
begin
  ID_oper := ID;
  try
    QuickReport.Preview;
    {QuickReport.Print;}

  except
    QuickReport.QRPrinter.Free;
    QuickReport.QRPrinter := nil;
  end;
end;

procedure TfrmQRIzpisStoritev.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  QRLabel5.Caption := 'Naziv davène tarife';
  QRDBText2.DataField := 'NazivTarife';

  if ID_oper = 1 then begin
    Master.Height := 24;
    QRLabel6.Enabled := false;
    QRDBText1.Enabled := false;
    QRLabel7.Enabled := false;
    QRDBText3.Enabled := false;
  end
  else if ID_oper = 2 then begin
    Master.Height := 58;
    QRLabel6.Enabled := true;
    QRDBText1.Enabled := true;
    QRLabel7.Enabled := true;
    QRDBText3.Enabled := true;
  end
  else if ID_oper = 3 then begin
    Master.Height := 24;
    QRLabel6.Enabled := false;
    QRDBText1.Enabled := false;
    QRLabel7.Enabled := false;
    QRDBText3.Enabled := false;

    QRLabel5.Caption := 'Naziv kriterija';
    QRDBText2.DataField := 'NazivKriterija';
  end;
end;

end.
