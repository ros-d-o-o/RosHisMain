unit ReportEventProstor;

interface

uses
  Windows, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, ExtCtrls, 
  Forms, Quickrpt, QRCtrls, Db, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TQREventProstor = class(TQuickRep)
    QRBand1: TQRBand;
    QRNaslov: TQRSysData;
    QRDodText: TQRLabel;
    sqlProstor: TFDQuery;
    sqlProstorEVENT_ID: TFloatField;
    sqlProstorNAZIV: TStringField;
    sqlProstorPRODAJNIK_ID: TFloatField;
    sqlProstorOPIS_LEGE: TStringField;
    sqlProstorNAZIVSTRM: TStringField;
    sqlProstorPROSTOR_ID: TFloatField;
    sqlProstorTIP_REZERVACIJE: TStringField;
    sqlProstorKOLICINA: TFloatField;
    sqlProstorDATUM: TDateTimeField;
    sqlProstorDATUM_DO: TDateTimeField;
    sqlProstorURA_ZAC: TDateTimeField;
    sqlProstorURA_KON: TDateTimeField;
    sqlProstorURA_POSTAVITVE: TDateTimeField;
    sqlProstorURA_SERVING: TDateTimeField;
    sqlProstorURA_BAR: TDateTimeField;
    sqlProstorURA_PROSTO: TDateTimeField;
    sqlProstorSTATUS: TStringField;
    sqlProstorPARTNER_ID: TFloatField;
    sqlProstorST_GOSTOV: TFloatField;
    sqlProstorOSEBA_ID: TFloatField;
    sqlProstorPROSTOR_ID_1: TFloatField;
    sqlProstorPOSTAVITEV_ID: TFloatField;
    QRBand2: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRGroup1: TQRGroup;
    Lnazivgrupe: TQRLabel;
    QRBand3: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRBand4: TQRBand;
    PageFooterBand1: TQRBand;
    QRSysData2: TQRSysData;
    QRDateTime: TQRSysData;
    QRShape1: TQRShape;
    procedure QRDBText8Print(sender: TObject; var Value: String);
    procedure QRDBText9Print(sender: TObject; var Value: String);
    procedure QRDBText6Print(sender: TObject; var Value: String);
    procedure LnazivgrupePrint(sender: TObject; var Value: String);
  private

  public

  end;

var
  QREventProstor: TQREventProstor;

implementation

uses
  FormPogojiProstor, DataSQL;

{$R *.DFM}

procedure TQREventProstor.QRDBText8Print(sender: TObject;
  var Value: String);
begin
  if frmPogojiProstor.cbEvent.checked then
      Value:=sqlProstorPROSTOR_ID.asstring+ ' - '+sqlProstorOPIS_LEGE.asstring
  else
      Value:=sqlProstorEVENT_ID.asstring+ ' - '+ sqlProstorNAZIV.asstring;
      
end;

procedure TQREventProstor.QRDBText9Print(sender: TObject;
  var Value: String);
begin
  try
//    value:=value+' '+dmPartnerji.NazivIzPartnerja(strtoint(value));
    dmSql.Query('SELECT NAZIV FROM PARTNER WHERE PARTNER_ID='+IntToStr(sqlProstor.FieldByName('PARTNER_ID').AsInteger),'DBRECEPC');
    value:=value+' - '+dmsql.SQL.FieldByName('Naziv').AsString;    
  except
  end;
end;

procedure TQREventProstor.QRDBText6Print(sender: TObject;
  var Value: String);
begin
  try
    dmSql.Query('SELECT * FROM EVENTPOSTAVITEV WHERE POSTAVITEV_ID='+IntToStr(sqlProstor.FieldByName('POSTAVITEV_ID').AsInteger),'DBRECEPC');
    value:=value+' - '+dmsql.SQL.FieldByName('NAZIV').AsString;
  except
  end;

end;

procedure TQREventProstor.LnazivgrupePrint(sender: TObject;
  var Value: String);
begin
  if frmPogojiProstor.cbEvent.checked then
      Value:=sqlProstorEVENT_ID.asstring+ ' - '+ sqlProstorNAZIV.asstring
  else
      Value:=sqlProstorPROSTOR_ID.asstring+ ' - '+sqlProstorOPIS_LEGE.asstring;
end;

end.
