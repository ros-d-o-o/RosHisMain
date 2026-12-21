unit FormQR_Analiza_kreditor;

interface

uses
  Windows, Variants, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, 
  ExtCtrls, Forms, Quickrpt, QRCtrls, Db, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TQR_Analiza_kreditor = class(TQuickRep)
    PageFooterBand1: TQRBand;
    QRDateTime: TQRSysData;
    PageHeaderBand1: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel8: TQRLabel;
    DatumOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumDo: TQRLabel;
    GroupPartner: TQRGroup;
    SkupPartner: TQRBand;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    K_Gostov: TQRExpr;
    K_Nocitev: TQRExpr;
    K_BRUTO: TQRExpr;
    QRBand1: TQRBand;
    QRLabel7: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    sqlStorRacun: TFDQuery;
    sqlStorRacunVRSTA_STORITVE: TFloatField;
    sqlStorRacunSTORITEV_ID: TFloatField;
    sqlStorRacunNAZIV: TStringField;
    sqlStorRacunKOLICINA: TFloatField;
    sqlStorRacunCena_sit: TFloatField;
    sqlStorRacunVREDNOST: TFloatField;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    SubDetail_stor: TQRSubDetail;
    Storitev: TQRDBText;
    Kolicina: TQRDBText;
    Cena: TQRDBText;
    Vrednost: TQRDBText;
    NogaStoritev: TQRBand;
    Skupaj: TQRLabel;
    SkupStor: TQRExpr;
    dsProm_kred: TDataSource;
    GlavaStor: TQRBand;
    QRLabel9: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRSubDetail1: TQRSubDetail;
    QRDBText7: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRSubDetail2: TQRSubDetail;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
    QRDBText21: TQRDBText;
    QRDBText22: TQRDBText;
    QRDBText23: TQRDBText;
    QRDBText24: TQRDBText;
    QRDBText25: TQRDBText;
    QRDBText26: TQRDBText;
    GroupHeaderBand1: TQRBand;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRShape4: TQRShape;
    QRGroup1: TQRGroup;
    QRDBText27: TQRDBText;
    QRBand2: TQRBand;
    QRLabel41: TQRLabel;
    QRShape5: TQRShape;
    SkupS_Prij: TQRLabel;
    SkupS_Rez: TQRLabel;
    SkupS_Stor: TQRLabel;
    SkupG_Prij: TQRLabel;
    SkupG_Rez: TQRLabel;
    SkupG_Stor: TQRLabel;
    SkupN_Prij: TQRLabel;
    SkupN_Rez: TQRLabel;
    SkupN_Stor: TQRLabel;
    SkupS_Non: TQRLabel;
    SkupG_Non: TQRLabel;
    SkupN_Non: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel47: TQRLabel;
    QRLabel48: TQRLabel;
    GroupHeaderBand2: TQRBand;
    QRLabel49: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRShape1: TQRShape;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure DatumOdPrint(sender: TObject; var Value: String);
    procedure DatumDoPrint(sender: TObject; var Value: String);
    procedure GroupPartnerBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure sqlStorRacunCalcFields(DataSet: TDataSet);
    procedure QR_Prom_kreditorBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure SkupPartnerBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QR_Analiza_kreditorNeedData(Sender: TObject;
      var MoreData: Boolean);
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    ID_oper : byte;
    FPrvic : Boolean;
  public

  end;

var
  QR_Analiza_kreditor: TQR_Analiza_kreditor;

  procedure TiskajAnalizaKreditorjev(ID : byte);


implementation

uses
  FormAnaliza_kreditor, DataObracun, Global_params, UnitKonvertSQL;


{$R *.DFM}

procedure TiskajAnalizaKreditorjev(ID : byte);
begin
  with QR_Analiza_kreditor do begin
    ID_oper := ID;


    if OutputBin_Izp_prm <> 0 then
      QR_Analiza_kreditor.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_Analiza_kreditor.DatumOdPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQR_Analiza_kreditor.DatumDoPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TQR_Analiza_kreditor.GroupPartnerBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := ID_oper = 1;
end;

procedure TQR_Analiza_kreditor.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
//  PrintBand := ID_oper = 1;
  QRSubDetail1.Enabled := ID_oper = 1;
  SubDetail_stor.Enabled := ID_oper = 1;
  NogaStoritev.Enabled := ID_oper = 1;
  GlavaStor.Enabled := ID_oper = 1;
end;

procedure TQR_Analiza_kreditor.sqlStorRacunCalcFields(DataSet: TDataSet);
begin
  if sqlStorRacunKOLICINA.AsFloat<>0 then
    sqlStorRacun['Cena_sit'] := sqlStorRacunVREDNOST.AsFloat /
                                sqlStorRacunKOLICINA.AsFloat
  else
    sqlStorRacun['Cena_sit'] := 0;
end;

procedure TQR_Analiza_kreditor.QR_Prom_kreditorBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  FPrvic := true;

  sqlStorRacun.SQL.Text := KonvertSQL.Prevedi_SQL(sqlStorRacun.SQL.Text);
  sqlStorRacun.Open;

  QRLabel1.Enabled := ID_oper <> 1;
  QRLabel2.Enabled := ID_oper <> 1;
  QRLabel10.Enabled := ID_oper = 1;

  QRDBText8.Enabled := ID_oper <> 1;
  QRDBText9.Enabled := ID_oper <> 1;
  QRLabel11.Enabled := ID_oper = 1;

  if ID_oper = 1 then
    SkupPartner.Height := 40
  else
    SkupPartner.Height := 24;


  if ID_oper = 0 then begin
    QRGroup1.Enabled := false;
    QRDBText16.Enabled := false;
    QRLabel27.Enabled := false;
    QRDBText15.Enabled := true;
  end
  else begin
    QRGroup1.Enabled := true;
    QRDBText16.Enabled := true;
    QRLabel27.Enabled := true;
    QRDBText15.Enabled := false;
  end;


end;

procedure TQR_Analiza_kreditor.SkupPartnerBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if QRExpr6.Value.dblResult + QRExpr7.Value.dblResult <> 0 then
    QRLabel16.Caption := FormatFloat('##,###,##0.00',(QRExpr5.Value.dblResult * 100 /
                                                      (QRExpr6.Value.dblResult + QRExpr7.Value.dblResult)))
  else
    QRLabel16.Caption := '0';


  if K_Nocitev.Value.dblResult <> 0 then
    QRLabel17.Caption := FormatFloat('##,###,##0.00',(QRExpr6.Value.dblResult + QRExpr7.Value.dblResult - QRExpr5.Value.dblResult) /
                                                     K_Nocitev.Value.dblResult)
  else
    QRLabel17.Caption := '0';
end;

procedure TQR_Analiza_kreditor.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if QRExpr8.Value.dblResult + QRExpr9.Value.dblResult <> 0 then
    QRLabel18.Caption := FormatFloat('##,###,##0.00',(QRExpr4.Value.dblResult * 100 /
                                                      (QRExpr8.Value.dblResult + QRExpr9.Value.dblResult)))
  else
    QRLabel18.Caption := '0';


  if QRExpr2.Value.dblResult <> 0 then
    QRLabel19.Caption := FormatFloat('##,###,##0.00',(QRExpr8.Value.dblResult + QRExpr9.Value.dblResult - QRExpr4.Value.dblResult) /
                                                     QRExpr2.Value.dblResult)
  else
    QRLabel19.Caption := '0';
end;

procedure TQR_Analiza_kreditor.QR_Analiza_kreditorNeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  MoreData := FPrvic;
  FPrvic := False;
end;

procedure TQR_Analiza_kreditor.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
    SkupS_Prij.Caption := frmAnaliza_kreditor.SkupGostiS.Text;
    SkupS_Rez.Caption := frmAnaliza_kreditor.SkupRezervS.Text;
    SkupS_Stor.Caption := frmAnaliza_kreditor.SkupStornoS.Text;
    SkupS_Non.Caption := frmAnaliza_kreditor.SkupNoShowS.Text;

    SkupG_Prij.Caption := frmAnaliza_kreditor.SkupGosti.Text;
    SkupG_Rez.Caption := frmAnaliza_kreditor.SkupRezerv.Text;
    SkupG_Stor.Caption := frmAnaliza_kreditor.SkupStorno.Text;
    SkupG_Non.Caption := frmAnaliza_kreditor.SkupNoShow.Text;

    SkupN_Prij.Caption := frmAnaliza_kreditor.SkupGostiN.Text;
    SkupN_Rez.Caption := frmAnaliza_kreditor.SkupRezervN.Text;
    SkupN_Stor.Caption := frmAnaliza_kreditor.SkupStornoN.Text;
    SkupN_Non.Caption := frmAnaliza_kreditor.SkupNoShowN.Text;
end;

end.
