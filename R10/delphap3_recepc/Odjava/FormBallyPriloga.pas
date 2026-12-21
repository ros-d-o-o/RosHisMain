unit FormBallyPriloga;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, QuickRpt, ExtCtrls, QRCtrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRPDFFilt;

type
  TfrmQR_BallyPriloga = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    sqlPriloge: TFDQuery;
    sqlPrilogeRACUN_ID: TFloatField;
    sqlPrilogeRACUN_ZAP: TFloatField;
    sqlPrilogePLACILO: TStringField;
    sqlPrilogeNAZIV_PRIZE: TStringField;
    sqlPrilogeCMP_VR_AWARD: TFloatField;
    sqlPrilogeCMP_TOCKE: TFloatField;
    sqlPrilogeCMP_GOST_NAZIV: TStringField;
    sqlPrilogeCMP_GOST_ID: TFloatField;
    sqlPrilogeVRS_ID: TFloatField;
    sqlPrilogeVRSTA_STROSKA: TStringField;
    sqlPrilogeSM_ID: TFloatField;
    sqlPrilogeSTROSKOVNO_MESTO: TStringField;
    sqlPrilogeLIKV_ID: TFloatField;
    sqlPrilogeLIKVIDATOR: TStringField;
    sqlPrilogeSTN_ID: TFloatField;
    sqlPrilogeSTATISTICNI_NALOG: TStringField;
    QRDBText1: TQRDBText;
    sqlPrilogePRILOGA: TStringField;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRShape1: TQRShape;
    sqlPrilogeST_PRIZE: TFloatField;
    QRDBText12: TQRDBText;
    QRPDFFilter1: TQRPDFFilter;
  private
    { Private declarations }
  public
    { Public declarations }
    procedure TiskajBallyPrilogo(Rac, Zap : LongInt);
  end;

var
  frmQR_BallyPriloga: TfrmQR_BallyPriloga;

implementation

uses
  Global_params, DataKronologija, DataOdjava;

{$R *.dfm}

procedure TfrmQR_BallyPriloga.TiskajBallyPrilogo(Rac, Zap : LongInt);
begin
  if OutputBin_Izp_prm <> 0 then
    QuickRep1.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);


  sqlPriloge.Close;
  sqlPriloge.paramByName('Rac').AsInteger:=Rac;
  sqlPriloge.paramByName('Zap').AsInteger:=Zap;
  sqlPriloge.Open;


  sqlPriloge.First;
  while not sqlPriloge.Eof do begin

    dmKronologija.gdpr_racun(dmOdjava.TekocaOseba, Rac, 1, 'HIS', c_gdrp_gost_vpogled+'  Bally_id:'+FloatToStr(sqlPrilogeCMP_GOST_ID.AsFloat));

    sqlPriloge.Next;
  end;
  sqlPriloge.First;



  try
    QuickRep1.Preview;
    {QuickReport.Print;}

  except
    QuickRep1.QRPrinter.Free;
    QuickRep1.QRPrinter := nil;
  end;

end;

end.
