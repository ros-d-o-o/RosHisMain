unit FormQR_TP;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, ExtCtrls, DB, quickrpt, Qrctrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TQR_TipiProgramov = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel2: TQRLabel;
    Detail: TQRBand;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    sqlTP: TFDQuery;
    QRDBText10: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText3: TQRDBText;
    sqlTPTIP_PROGRAM_ID: TFloatField;
    sqlTPNAZIV: TStringField;
    sqlTPSTORITEV_ID_ZDR: TFloatField;
    sqlTPOPROSCEN: TStringField;
    sqlTPCENIK_ID: TFloatField;
    sqlTPNEAKTIVNO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QR_TipiProgramov: TQR_TipiProgramov;

  procedure TiskajTipiProgramov;

implementation

uses
  Global_params;

{$R *.DFM}


procedure TiskajTipiProgramov;
begin
  with QR_TipiProgramov do begin
    sqlTP.Close;
    sqlTP.Open;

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


end.
