unit FormQR_Slip;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, QuickRpt, ExtCtrls, QRCtrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRPDFFilt, qrpctrls;

type
  TfrmQR_Slip = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    sqlPriloge: TFDQuery;
    QRPDFFilter1: TQRPDFFilter;
    sqlPrilogeSLIP_PRINT: TStringField;
    sqlPrilogeSLIP_PRINTS: TStringField;
    QRMemo1: TQRMemo;
    QRLabel9: TQRLabel;
    QRDBText2: TQRDBText;
    sqlPrilogeRACUN_ID: TFloatField;
    sqlPrilogeRACUN_ZAP: TFloatField;
    QRShape2: TQRShape;
    sqlPrilogeDOKUMENT_ID: TStringField;
    sqlPrilogeIME_GOSTA: TStringField;
    QRLabel1: TQRLabel;
    QRDBText1: TQRDBText;
    QRLabel2: TQRLabel;
    QRDBText3: TQRDBText;
    ChildBand1: TQRChildBand;
    QRShape1: TQRShape;
    procedure QRBand2BeforePrint(Sender: TQRCustomBand; var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure TiskajSlip(Rac, Zap : LongInt);
  end;

var
  frmQR_Slip: TfrmQR_Slip;

implementation

uses
  Global_params, DataKronologija, DataOdjava, UnitPrevod;

{$R *.dfm}

procedure TfrmQR_Slip.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  QRMemo1.Lines.Text := sqlPrilogeSLIP_PRINT.AsString;
end;

procedure TfrmQR_Slip.TiskajSlip(Rac, Zap : LongInt);
begin
  if OutputBin_Izp_prm <> 0 then
    QuickRep1.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);


  sqlPriloge.Close;
  sqlPriloge.paramByName('Rac').AsInteger:=Rac;
  sqlPriloge.paramByName('Zap').AsInteger:=Zap;
  sqlPriloge.Open;

  if sqlPriloge.Eof and sqlPriloge.Bof then
    MessageDlg(PrevedenTekst('Ni informacije o kartiènem plaèilu !'),mtWarning,[mbOk],0)

  else begin

    try
      QuickRep1.Preview;
      {QuickReport.Print;}

    except
      QuickRep1.QRPrinter.Free;
      QuickRep1.QRPrinter := nil;
    end;

  end;

end;

end.
