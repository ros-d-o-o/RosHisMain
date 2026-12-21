unit ReportPPrireditev;

interface

uses
  Windows, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, ExtCtrls, 
  Forms, Quickrpt, QRCtrls, Db, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TQRPrireditev = class(TQuickRep)
    QRBand1: TQRBand;
    QRNaslov: TQRSysData;
    QRDodText: TQRLabel;
    QRBand2: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    sqlPrireditev: TFDQuery;
    sqlOpomba: TFDQuery;
    sqlNaprave: TFDQuery;
    sqlStoritve: TFDQuery;
    QRDBText1: TQRDBText;
    sqlPrireditevNAZIV: TStringField;
    sqlPrireditevSTATUS: TStringField;
    sqlPrireditevDATUM: TDateTimeField;
    sqlPrireditevDATUM_DO: TDateTimeField;
    sqlPrireditevURA_ZAC: TDateTimeField;
    sqlPrireditevURA_KON: TDateTimeField;
    sqlPrireditevPARTNER_ID: TFloatField;
    sqlPrireditevKON_OSEBA: TStringField;
    sqlPrireditevSTR_MESTO_ID: TFloatField;
    sqlPrireditevOSEBA_ID: TFloatField;
    sqlPrireditevPRODAJNIK_ID: TFloatField;
    sqlPrireditevST_GOSTOV: TFloatField;
    sqlPrireditevPROSTOR_ID: TFloatField;
    sqlPrireditevTIP_PROSTOR_ID: TFloatField;
    sqlPrireditevVRSTA_PROSTORA: TFloatField;
    sqlPrireditevURA_PZ: TDateTimeField;
    sqlPrireditevURA_PK: TDateTimeField;
    sqlPrireditevPOSTAVITEV_ID: TFloatField;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRBand3: TQRBand;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRBand4: TQRBand;
    QRMemo1: TQRMemo;
    QRMemo2: TQRMemo;
    QRMemo3: TQRMemo;
    QRBand5: TQRBand;
    QRSysData2: TQRSysData;
    QRDateTime: TQRSysData;
    QRSysData1: TQRSysData;
    lSestavil: TQRLabel;
    dbSestavil: TQRDBText;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRDBText10: TQRDBText;
    procedure QRPrireditevBeforePrint(Sender: TQuickRep;
      var PrintReport: Boolean);
    procedure sqlOpombaBeforeOpen(DataSet: TDataSet);
    procedure QRDBText2Print(sender: TObject; var Value: String);
    procedure QRDBText6Print(sender: TObject; var Value: String);
    procedure QRDBText9Print(sender: TObject; var Value: String);
    procedure dbSestavilPrint(sender: TObject; var Value: String);
    procedure QRDBText10Print(sender: TObject; var Value: String);
  private

  public
    sifra : Integer;
  end;

var
  QRPrireditev: TQRPrireditev;

implementation

uses
  DataSQL;

{$R *.DFM}

procedure TQRPrireditev.QRPrireditevBeforePrint(Sender: TQuickRep;
  var PrintReport: Boolean);
var stev:integer;
begin
 try
    sqlOpomba.close;
    sqlOpomba.Open;
    QRMemo1.Lines.Clear;
    stev:=0;
    While not sqlOpomba.eof do Begin
       stev:=stev+1;
       if stev=1 then
         QRMemo1.Lines.Add('Opombe : ');
       QRMemo1.Lines.add(sqlOpomba['OPOMBA']);
       sqlOpomba.next;
    end;
    QRMemo1.Height:=15*(QRMemo1.lines.Count);
    QRBand4.Height:=90+15*(QRMemo1.lines.Count-1);
    LSestavil.Top:=QRBand4.Height;
    dbSestavil.Top:=LSestavil.Top;
  except
  end;
 try
    stev:=0;
    sqlNaprave.close;
    sqlNaprave.Open;
    If (sqlNaprave.Bof and sqlNaprave.Eof) then
       QRMemo2.Enabled:=False
    else Begin
    QRMemo2.Top:=QRMemo1.top+QRMemo1.Height+4;
    QRMemo2.Lines.Clear;
    While not sqlNaprave.eof do Begin
       stev:=stev+1;
       if stev=1 then
          QRMemo2.Lines.Add('Naprave : ');
       QRMemo2.Lines.add(sqlNaprave.FieldByName('KOLICINA').AsString+' x '+
       sqlNaprave.FieldByName('NAZIV').AsString+' , '+
       FormatDateTime('dd.mm.yyyy',sqlNaprave.FieldByName('DATUM').AsDateTime)+' , '+
       FormatDateTime('hh:nn:ss',sqlNaprave.FieldByName('URA_POSTAVITVE').AsDateTime)+' , '+
       sqlNaprave.FieldByName('OPOMBA').AsString+' NO :'+
       sqlNaprave.FieldByName('NOPOMBA').AsString);
       sqlNaprave.next;
    end;
    if QRMemo2.lines.Count>1 then
      QRMemo2.Height:=15*(QRMemo2.lines.Count)
    else
      QRMemo2.Height:=15;
    QRBand4.Height:=QRBand4.Height+15*(QRMemo2.lines.Count-1);
    LSestavil.Top:=QRBand4.Height;
    dbSestavil.Top:=LSestavil.Top;
    end;
  except
  end;
 try
    stev:=0;
    sqlStoritve.close;
    sqlStoritve.Open;
    If (sqlStoritve.Bof and sqlStoritve.Eof) then
       QRMemo3.Enabled:=False
    else Begin
    QRMemo3.Top:=QRMemo2.top+QRMemo2.Height+8;
    QRMemo3.Lines.Clear;
    While not sqlStoritve.eof do Begin
       stev:=stev+1;
       if stev=1 then
         QRMemo3.Lines.Add('Storitve : ');
       QRMemo3.Lines.add(sqlStoritve.FieldByName('KOLICINA').AsString+' x '+
       sqlStoritve.FieldByName('NAZIV').AsString+' , '+
       FormatDateTime('dd.mm.yyyy',sqlStoritve.FieldByName('DATUM').AsDateTime)+' , '+
       FormatDateTime('hh:nn:ss',sqlStoritve.FieldByName('URA_SERVING').AsDateTime)+' , '+
       sqlStoritve.FieldByName('STRM').AsString+' , '+
       sqlStoritve.FieldByName('OSEBA').AsString+' , '+
       sqlStoritve.FieldByName('OPOMBA').AsString);
       sqlStoritve.next;
    end;
    if QRMemo3.lines.Count>1 then
      QRMemo3.Height:=15*(QRMemo3.lines.Count)
    else
      QRMemo3.Height:=15;
    QRBand4.Height:=QRBand4.Height+15*(QRMemo3.lines.Count-1);
    LSestavil.Top:=QRBand4.Height;
    dbSestavil.Top:=LSestavil.Top;
    end;
  except
  end;

end;


procedure TQRPrireditev.sqlOpombaBeforeOpen(DataSet: TDataSet);
begin
  (Dataset As TFDQuery).ParamByName('Event').AsInteger:=Sifra;
end;

procedure TQRPrireditev.QRDBText2Print(sender: TObject; var Value: String);
begin
  try
  dmSQL.Query('SELECT NAZIV FROM PARTNER WHERE PARTNER_ID='+IntToStr(sqlPrireditev.FieldByName('PARTNER_ID').AsInteger),'DBRECEPC');
  value := value + ' - ' + dmsql.SQL.FieldByName('Naziv').AsString;
  except;
  End;
end;

procedure TQRPrireditev.QRDBText6Print(sender: TObject; var Value: String);
begin
  try
  dmsql.Query('SELECT OPIS_LEGE FROM PROSTOR WHERE PROSTOR_ID='+IntToStr(sqlPrireditev.FieldByName('PROSTOR_ID').AsInteger),'DBRECEPC');
  value := value + ' - ' + dmsql.SQL.FieldByName('OPIS_LEGE').AsString;
  except;
  End;
end;

procedure TQRPrireditev.QRDBText9Print(sender: TObject; var Value: String);
begin
  try
  dmsql.Query('SELECT NAZIV FROM EVENTPOSTAVITEV WHERE POSTAVITEV_ID='+IntToStr(sqlPrireditev.FieldByName('POSTAVITEV_ID').AsInteger),'DBRECEPC');
  value := value + ' - ' + dmsql.SQL.FieldByName('NAZIV').AsString;
  except;
  End;
end;

procedure TQRPrireditev.dbSestavilPrint(sender: TObject;
  var Value: String);
begin
  try
  dmsql.Query('SELECT NAZIV FROM OSEBJE WHERE OSEBA_ID='+IntToStr(sqlPrireditev.FieldByName('OSEBA_ID').AsInteger),'DBRECEPC');
  value := value + ' - ' + dmsql.SQL.FieldByName('NAZIV').AsString;
  except;
  End;
end;

procedure TQRPrireditev.QRDBText10Print(sender: TObject;
  var Value: String);
begin
  dmsql.Query('SELECT NAZIV FROM STR_MESTO WHERE STR_MESTO_ID='+IntToStr(sqlPrireditev.FieldByName('STR_MESTO_ID').AsInteger),'DBRECEPC');
  value := value + ' - ' + dmsql.SQL.FieldByName('NAZIV').AsString;
end;

end.
