unit FormQR_Blokirane;

// QuickReport simple list 
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, quickrpt, Qrctrls,Variants, QRExport, QRPDFFilt;

type
  TQRBlokirane = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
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
  QRBlokirane: TQRBlokirane;

  procedure TiskajBlokiraneSobe;

implementation

uses Global_params, DataBlokirane, UnitListeREC;

{$R *.DFM}

procedure TiskajBlokiraneSobe;
begin
  with QRBlokirane do begin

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

procedure TQRBlokirane.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmBlokirane do
    Value := NazivSTR_MEST(TekociObrat);
end;

procedure TQRBlokirane.DetailBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  with dmBlokirane do
    if (sqlBlok_lista['OPOMBA']<>'') AND (sqlBlok_lista['OPOMBA']<>Null) then begin
      QRMemo1.Lines.Text := sqlBlok_lista['OPOMBA'];
      Detail.Height := 40;
    end
    else begin
      QRMemo1.Lines.Text := '';
      Detail.Height := 22;
    end;
end;

end.
