unit FormQR_NapakeSob;

// QuickReport simple list 
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, QRExport, QRPDFFilt;

type
  TQRNapakeSob = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    Detail: TQRBand;
    ImeGosta: TQRDBText;
    DatumRojstva: TQRDBText;
    Datum_prih: TQRDBText;
    Datum_odh: TQRDBText;
    DrzavaGosta: TQRDBText;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    QRMemo1: TQRMemo;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel8: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure DetailBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QRNapakeSob: TQRNapakeSob;

  procedure TiskajNapakeSob;

implementation

uses DataBelezke, Global_params;

{$R *.DFM}

procedure TiskajNapakeSob;
begin
  with QRNapakeSob do begin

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

procedure TQRNapakeSob.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmBelezke do
    Value := NazivObrata(TekociObrat);
end;

procedure TQRNapakeSob.DetailBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  with dmBelezke do
    if (sqlNapakeSob['OPOMBA']<>'') AND (sqlNapakeSob['OPOMBA']<>Null) then begin
      Detail.Height := 40;
      QRMemo1.Lines.Text := sqlNapakeSob['OPOMBA'];
    end
    else begin
      QRMemo1.Lines.Text := '';
      Detail.Height := 22;
    end;
end;

end.
