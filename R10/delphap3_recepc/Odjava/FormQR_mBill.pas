unit FormQR_mBill;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, QuickRpt, ExtCtrls, QRCtrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRPDFFilt;

type
  TfrmQR_mBill = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QrFurs2: TQRImage;
    QRLabel1: TQRLabel;
  private
    { Private declarations }
    QrkodaPicture : Tbitmap;
  public
    { Public declarations }
    procedure Tiskaj_mBill(InputOR : string);
  end;

var
  frmQR_mBill: TfrmQR_mBill;

implementation

uses
  Global_params, UnitListeREC;

{$R *.dfm}

procedure TfrmQR_mBill.Tiskaj_mBill(InputOR : string);
begin
  if OutputBin_Izp_prm <> 0 then
    QuickRep1.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);


              if QrkodaPicture=nil then
                 QrkodaPicture:=Tbitmap.Create;
              QrkodaPicture:=MakeQR(InputOR);
              qrfurs2.Picture.Bitmap:=QrkodaPicture;


  try
    QuickRep1.Preview;
    {QuickReport.Print;}

  except
    QuickRep1.QRPrinter.Free;
    QuickRep1.QRPrinter := nil;
  end;

end;

end.
