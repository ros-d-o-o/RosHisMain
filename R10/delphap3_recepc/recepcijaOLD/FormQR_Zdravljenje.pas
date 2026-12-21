unit FormQR_Zdravljenje;

// QuickReport simple list
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, ExtCtrls, quickrpt, Qrctrls, Db, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TQRZdravljenje = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    Detail: TQRBand;
    SobaGosta: TQRDBText;
    Drzava: TQRDBText;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    QRBand2: TQRBand;
    QRLabel10: TQRLabel;
    QRDBText5: TQRDBText;
    QRExpr2: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr11: TQRExpr;
    QRLabel3: TQRLabel;
    sqlZdravljenje: TFDQuery;
    sqlZdravljenjeZZZS_ZDRAV: TStringField;
    sqlZdravljenjeST_NAPOTNIC: TFloatField;
    sqlZdravljenjeST_KORISTI: TFloatField;
    sqlZdravljenjeNekoriscene: TIntegerField;
    QRDBText1: TQRDBText;
    QRLabel8: TQRLabel;
    DatumOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumDo: TQRLabel;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure sqlZdravljenjeCalcFields(DataSet: TDataSet);
    procedure QRDBText1Print(sender: TObject; var Value: String);
    procedure DatumOdPrint(sender: TObject; var Value: String);
    procedure DatumDoPrint(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure TiskajZdravljenje;
  end;

var
  QRZdravljenje: TQRZdravljenje;



implementation

uses
  RecpGlob, UnitListeREC, FormPogojiOsnova;


{$R *.DFM}

procedure TQRZdravljenje.TiskajZdravljenje;
begin
  try
    QuickReport.Preview;
    {QuickReport.Print;}

  except
    QuickReport.QRPrinter.Free;
    QuickReport.QRPrinter := nil;
  end;
end;

procedure TQRZdravljenje.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  Value := NazivSTR_MEST(OceObrat);
end;

procedure TQRZdravljenje.sqlZdravljenjeCalcFields(DataSet: TDataSet);
begin
  sqlZdravljenjeNekoriscene.AsInteger := sqlZdravljenjeST_NAPOTNIC.AsInteger -
                                         sqlZdravljenjeST_KORISTI.AsInteger;
end;

procedure TQRZdravljenje.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  sqlZdravljenje.Close;
  sqlZdravljenje.ParamByName('OdDatum').AsDateTime := frmPogojiOsnova.DatumOd;
  sqlZdravljenje.ParamByName('DoDatum').AsDateTime:= frmPogojiOsnova.DatumDo;
  sqlZdravljenje.Prepare;
  sqlZdravljenje.Open;

end;

procedure TQRZdravljenje.QRDBText1Print(sender: TObject;
  var Value: String);
begin
  if      Value = 'N' then Value := 'nadomestno'
  else if Value = 'D' then Value := 'nadaljevanje'
  else if Value = 'A' then Value := 'ambulantno'
  else if Value = 'Z' then Value := 'V V I';
  {else if Value = 'Z' then Value := 'zdraviliško';}
end;

procedure TQRZdravljenje.DatumOdPrint(sender: TObject; var Value: String);
begin
  Value := DateToStr(frmPogojiOsnova.DatumOd);
end;

procedure TQRZdravljenje.DatumDoPrint(sender: TObject; var Value: String);
begin
  Value := DateToStr(frmPogojiOsnova.DatumDo);
end;

end.
