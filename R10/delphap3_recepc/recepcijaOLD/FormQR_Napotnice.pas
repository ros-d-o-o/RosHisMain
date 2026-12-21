unit FormQR_Napotnice;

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
  TQRNapotnice = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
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
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRDBText2: TQRDBText;
    QRLabel13: TQRLabel;
    sqlNapotnice: TFDQuery;
    Status: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    sqlNapotnicePARTNER_NAZIV: TStringField;
    sqlNapotnicePARTNER_OCE: TFloatField;
    sqlNapotniceST_NAPOTNIC_AZ: TFloatField;
    sqlNapotniceST_KORISTI_AZ: TFloatField;
    sqlNapotniceST_NAPOTNIC_S: TFloatField;
    sqlNapotniceST_KORISTI_S: TFloatField;
    sqlNapotniceNekoriscene_AZ: TIntegerField;
    sqlNapotniceNekoriscene_S: TIntegerField;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRLabel14: TQRLabel;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRExpr2: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRShape3: TQRShape;
    QRLabel3: TQRLabel;
    QRLabel6: TQRLabel;
    DatumOd: TQRLabel;
    QRLabel7: TQRLabel;
    DatumDo: TQRLabel;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure sqlNapotniceCalcFields(DataSet: TDataSet);
    procedure QRLabel13Print(sender: TObject; var Value: String);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure DatumOdPrint(sender: TObject; var Value: String);
    procedure DatumDoPrint(sender: TObject; var Value: String);
  private
    { Private declarations }
    ID_oper : byte;
  public
    { Public declarations }
    procedure TiskajKnjigoNapotnic(ID : byte);
  end;

var
  QRNapotnice: TQRNapotnice;



implementation

uses
  RecpGlob, UnitListeREC, FormPogojiOsnova;


{$R *.DFM}

procedure TQRNapotnice.TiskajKnjigoNapotnic(ID : byte);
begin
  ID_oper := ID;

  try
    QuickReport.Preview;
    {QuickReport.Print;}

  except
    QuickReport.QRPrinter.Free;
    QuickReport.QRPrinter := nil;
  end;
end;

procedure TQRNapotnice.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  Value := NazivSTR_MEST(OceObrat);
end;

procedure TQRNapotnice.sqlNapotniceCalcFields(DataSet: TDataSet);
begin
  sqlNapotniceNekoriscene_AZ.AsInteger := sqlNapotniceST_NAPOTNIC_AZ.AsInteger -
                                          sqlNapotniceST_KORISTI_AZ.AsInteger;
  sqlNapotniceNekoriscene_S.AsInteger  := sqlNapotniceST_NAPOTNIC_S.AsInteger -
                                          sqlNapotniceST_KORISTI_S.AsInteger;
end;

procedure TQRNapotnice.QRLabel13Print(sender: TObject; var Value: String);
begin
  Value := NazivPartnerja(sqlNapotnicePARTNER_OCE.AsInteger);
end;

procedure TQRNapotnice.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  sqlNapotnice.Close;

  if ID_oper=1 then begin
    sqlNapotnice.ParamByName('Stat1').AsString := 'A';
    sqlNapotnice.ParamByName('Stat2').AsString := 'S';
  end
  else begin
    sqlNapotnice.ParamByName('Stat1').AsString := 'Z';
    sqlNapotnice.ParamByName('Stat2').AsString := 'Z';
  end;

  sqlNapotnice.ParamByName('OdDatum').AsDateTime := frmPogojiOsnova.DatumOd;
  sqlNapotnice.ParamByName('DoDatum').AsDateTime:= frmPogojiOsnova.DatumDo;
  sqlNapotnice.Prepare;
  sqlNapotnice.Open;

  if ID_oper=1 then begin
    Naslov.Caption := 'ZBIRNIK NAPOTNIC';

    QRLabel2.Enabled := true;
    Status.Enabled := true;
    QRLabel15.Enabled := true;
    QRDBText3.Enabled := true;
    QRDBText4.Enabled := true;
    QRDBText6.Enabled := true;

    QRLabel16.Enabled := true;
    QRLabel17.Enabled := true;
    QRExpr5.Enabled := true;
    QRExpr6.Enabled := true;
    QRExpr7.Enabled := true;

    QRLabel18.Enabled := true;
    QRLabel19.Enabled := true;
    QRExpr8.Enabled := true;
    QRExpr10.Enabled := true;
    QRExpr12.Enabled := true;

    Detail.Height := 45;
    QRBand1.Height := 60;
  end
  else begin
    Naslov.Caption := 'ZBIRNIK ZDRAVILIŠKEGA ZDRAVLJENJA';

    QRLabel2.Enabled := false;
    Status.Enabled := false;
    QRLabel15.Enabled := false;
    QRDBText3.Enabled := false;
    QRDBText4.Enabled := false;
    QRDBText6.Enabled := false;

    QRLabel16.Enabled := false;
    QRLabel17.Enabled := false;
    QRExpr5.Enabled := false;
    QRExpr6.Enabled := false;
    QRExpr7.Enabled := false;

    QRLabel18.Enabled := false;
    QRLabel19.Enabled := false;
    QRExpr8.Enabled := false;
    QRExpr10.Enabled := false;
    QRExpr12.Enabled := false;

    Detail.Height := 25;
    QRBand1.Height := 60;
  end;
end;

procedure TQRNapotnice.DatumOdPrint(sender: TObject; var Value: String);
begin
  Value := DateToStr(frmPogojiOsnova.DatumOd);
end;

procedure TQRNapotnice.DatumDoPrint(sender: TObject; var Value: String);
begin
  Value := DateToStr(frmPogojiOsnova.DatumDo);
end;

end.
