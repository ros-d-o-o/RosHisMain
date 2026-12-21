{ QuickReport list template }

unit ReportOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Qrctrls, quickrpt, DB, ExtCtrls;

type
  TQROsnova = class(TQuickRep)
    DetailBand1: TQRBand;
    PageFooterBand1: TQRBand;
    TitleBand1: TQRBand;
    QRSysData1: TQRSysData;
    QRSysData2: TQRSysData;
    ColumnHeaderBand1: TQRBand;
    QRSysData3: TQRSysData;
    lMaticna: TQRLabel;
    lmenjalec: TQRLabel;
    imenjalnomesto: TQRLabel;
    Iblagajnik: TQRLabel;
    procedure ColumnHeaderBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QROsnova: TQROsnova;

implementation

uses
  Globals;

{$R *.DFM}


procedure TQROsnova.ColumnHeaderBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  lMaticna.Caption:='Matièna številka : '+MaticnaStevilka;
  lMenjalec.Caption:='Menjalec : '+Menjalec+ '    Banka : '+Banka;
  imenjalnomesto.Caption:='Menjalno mesto : '+MenjalnoMesto+' , '+Naslov;
  Iblagajnik.Caption:='Blagajnik : '+Blagajnik;

end;

end.
