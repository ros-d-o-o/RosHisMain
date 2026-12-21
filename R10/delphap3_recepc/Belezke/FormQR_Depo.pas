{ QuickReport list template }

unit FormQR_Depo;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Qrctrls, quickrpt, DB, ExtCtrls, QRPDFFilt;

type
  TQR_Depo = class(TQuickRep)
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    SobaGosta: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel3: TQRLabel;
    QRMemo1: TQRMemo;
    PageHeaderBand1: TQRBand;
    Naslov: TQRLabel;
    QRDateTime: TQRSysData;
    QRPDFFilter1: TQRPDFFilter;
    procedure QR_DepoBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QR_DepoNeedData(Sender: TObject; var MoreData: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
    FPrvic : Boolean;
  public
    { Public declarations }
  end;

var
  QR_Depo: TQR_Depo;

  procedure TiskajDepo;

implementation

uses
  DataBelezke, Global_params;

{$R *.DFM}

procedure TiskajDepo;
begin
  with QR_Depo do begin
    Page.TopMargin := TopMarginDepo_prm;
    Page.LeftMargin := LeftMarginDepo_prm;
    Page.RightMargin := RightMarginDepo_prm;
    Page.BottomMargin := BottomMarginDepo_prm; {115;}


    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_Depo.QR_DepoBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  FPrvic := true;
end;

procedure TQR_Depo.QR_DepoNeedData(Sender: TObject; var MoreData: Boolean);
begin
  MoreData := FPrvic;
  FPrvic := False;
end;

procedure TQR_Depo.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if dmBelezke.sqlDepo['OPIS']<>null then
    QRMemo1.Lines.Text := dmBelezke.sqlDepo['OPIS']
  else
    QRMemo1.Lines.Text := '';
end;

end.
