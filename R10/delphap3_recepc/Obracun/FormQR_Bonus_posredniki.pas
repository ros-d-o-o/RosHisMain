unit FormQR_Bonus_posredniki;

interface

uses
  Windows, Variants, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, 
  ExtCtrls, Forms, Quickrpt, QRCtrls, Db, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TQR_Bonus_posredniki = class(TQuickRep)
    DetailBand1: TQRBand;
    QRDBText2: TQRDBText;
    PageFooterBand1: TQRBand;
    QRDateTime: TQRSysData;
    PageHeaderBand1: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel2: TQRLabel;
    QRShape1: TQRShape;
    QRLabel17: TQRLabel;
    QRLabel5: TQRLabel;
    QRDBText5: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText1: TQRDBText;
    sqlPosredniki: TFDQuery;
    sqlPosrednikiGOST_ID: TFloatField;
    sqlPosrednikiNAZIV: TStringField;
    sqlPosrednikiNAS_ULICA: TStringField;
    sqlPosrednikiNAS_POSTA: TStringField;
    sqlPosrednikiNAS_KRAJ: TStringField;
    sqlPosrednikiDRZAVA: TStringField;
    sqlPosrednikiSTATUS: TStringField;
    sqlPosrednikiBONUS: TFloatField;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText6: TQRDBText;
    QRSubDetail1: TQRSubDetail;
    sqlGosti: TFDQuery;
    QRDBText8: TQRDBText;
    dsPosredniki: TDataSource;
    sqlGostiPRIJAVA_ID: TFloatField;
    sqlGostiGOST_ID: TFloatField;
    sqlGostiNAZIV: TStringField;
    sqlGostiNAS_ULICA: TStringField;
    sqlGostiNAS_POSTA: TStringField;
    sqlGostiNAS_KRAJ: TStringField;
    sqlGostiDRZAVA: TStringField;
    sqlGostiSTATUS: TStringField;
    QRDBText14: TQRDBText;
    sqlGostiZNESEK: TFloatField;
    sqlGostiPOPUST: TFloatField;
    sqlGostiNOCITVE: TFloatField;
    sqlGostiPROMET_H: TFloatField;
    sqlGostiPROMET_D: TFloatField;
    sqlGostiPROMET_Z: TFloatField;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
    sqlGostiPROSTOR_ID: TFloatField;
    QRDBText21: TQRDBText;
    QRDBText9: TQRDBText;
    sqlGostiBonus: TFloatField;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    GroupFooterBand1: TQRBand;
    QRShape3: TQRShape;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    GroupHeaderBand1: TQRBand;
    QRLabel14: TQRLabel;
    QRSubDetail2: TQRSubDetail;
    GroupFooterBand2: TQRBand;
    GroupHeaderBand2: TQRBand;
    QRLabel16: TQRLabel;
    QRShape4: TQRShape;
    QRLabel21: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    sqlRacuni: TFDQuery;
    QRDBText10: TQRDBText;
    sqlRacuniRACUN_ID: TFloatField;
    sqlRacuniPRIJAVA_ID: TFloatField;
    sqlRacuniZNESEK: TFloatField;
    sqlRacuniPOPUST: TFloatField;
    sqlRacuniBONUS: TFloatField;
    sqlRacuniNOCITVE: TFloatField;
    sqlRacuniPROMET_H: TFloatField;
    sqlRacuniPROMET_D: TFloatField;
    sqlRacuniPROMET_Z: TFloatField;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText22: TQRDBText;
    QRDBText23: TQRDBText;
    QRDBText24: TQRDBText;
    QRDBText25: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel22: TQRLabel;
    QRShape5: TQRShape;
    QRExpr14: TQRExpr;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    QRExpr17: TQRExpr;
    QRExpr18: TQRExpr;
    QRExpr19: TQRExpr;
    QRExpr20: TQRExpr;
    sqlRacuniPROSTOR_ID: TFloatField;
    QRDBText26: TQRDBText;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure QR_Bonus_posrednikiBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure sqlGostiCalcFields(DataSet: TDataSet);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRSubDetail1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRExpr7Print(sender: TObject; var Value: String);
    procedure QRExpr14Print(sender: TObject; var Value: String);
    procedure QRSubDetail2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRExpr8Print(sender: TObject; var Value: String);
    procedure QRExpr15Print(sender: TObject; var Value: String);
    procedure QRExpr9Print(sender: TObject; var Value: String);
    procedure QRExpr16Print(sender: TObject; var Value: String);
    procedure QRExpr10Print(sender: TObject; var Value: String);
    procedure QRExpr17Print(sender: TObject; var Value: String);
    procedure QRExpr11Print(sender: TObject; var Value: String);
    procedure QRExpr18Print(sender: TObject; var Value: String);
    procedure QRExpr12Print(sender: TObject; var Value: String);
    procedure QRExpr19Print(sender: TObject; var Value: String);
    procedure QRExpr13Print(sender: TObject; var Value: String);
    procedure QRExpr20Print(sender: TObject; var Value: String);
  private
    P_N, R_N : Integer;
    P_Zn, P_P, P_H, P_D, P_Z, P_B,
    R_Zn, R_P, R_H, R_D, R_Z, R_B : Double;
  public

  end;

var
  QR_Bonus_posredniki: TQR_Bonus_posredniki;

  procedure TiskajBonus_posredniki;


implementation

uses
  DataObracun, Global_params, FormBonus_posredniki;


{$R *.DFM}

procedure TiskajBonus_posredniki;
begin
  with QR_Bonus_posredniki do begin

    if OutputBin_Izp_prm <> 0 then
      QR_Bonus_posredniki.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_Bonus_posredniki.QR_Bonus_posrednikiBeforePrint(
  Sender: TCustomQuickRep; var PrintReport: Boolean);
begin
  sqlPosredniki.Close;
  if frmBonus_posredniki.OdGostID<>0 then
    sqlPosredniki.SQL.Text := sqlPosredniki.SQL.Text +
                                ' and PRIJAVA_POSREDNIK.GOST_ID = ' + FloatToStr(frmBonus_posredniki.OdGostID);
  sqlPosredniki.Open;

 { sqlGosti.Close;
  sqlGosti.Open;

  sqlRacuni.Close;
  sqlRacuni.paramByName('Bonus_id').AsInteger:=BonusPopust_prm;
  sqlRacuni.paramByName('Bonus_id').AsInteger:=BonusPopust_prm;
  sqlRacuni.Open;  }

end;

procedure TQR_Bonus_posredniki.sqlGostiCalcFields(DataSet: TDataSet);
begin
  sqlGostiBonus.AsFloat := sqlGostiPROMET_H.AsFloat * BonusProcent_prm / 100;
end;

procedure TQR_Bonus_posredniki.DetailBand1BeforePrint(
  Sender: TQRCustomBand; var PrintBand: Boolean);
begin
  P_N := 0; R_N := 0;
  P_Zn:= 0; P_P := 0; P_H := 0; P_D := 0; P_Z := 0; P_B := 0;
  R_Zn:= 0; R_P := 0; R_H := 0; R_D := 0; R_Z := 0; R_B := 0;

  sqlGosti.Close;
  sqlGosti.paramByName('GOST_ID').AsInteger:=sqlPosrednikiGOST_ID.AsInteger;
  sqlGosti.Open;

  sqlRacuni.Close;
  sqlRacuni.paramByName('Bonus_id').AsInteger:=BonusPopust_prm;
  sqlRacuni.paramByName('GOST_ID').AsInteger:=sqlPosrednikiGOST_ID.AsInteger;
  sqlRacuni.Open;
end;

procedure TQR_Bonus_posredniki.QRSubDetail1BeforePrint(
  Sender: TQRCustomBand; var PrintBand: Boolean);
begin
  P_N := P_N + sqlGostiNOCITVE.AsInteger;
  P_Zn:= P_Zn+ sqlGostiZNESEK.AsFloat;
  P_P := P_P + sqlGostiPOPUST.AsFloat;
  P_H := P_H + sqlGostiPROMET_H.AsFloat;
  P_D := P_D + sqlGostiPROMET_D.AsFloat;
  P_Z := P_Z + sqlGostiPROMET_Z.AsFloat;
  P_B := P_B + sqlGostiBONUS.AsFloat;
end;

procedure TQR_Bonus_posredniki.QRExpr7Print(sender: TObject;
  var Value: String);
begin
  Value := IntToStr(P_N);
end;

procedure TQR_Bonus_posredniki.QRExpr14Print(sender: TObject;
  var Value: String);
begin
  Value := IntToStr(R_N);
end;

procedure TQR_Bonus_posredniki.QRSubDetail2BeforePrint(
  Sender: TQRCustomBand; var PrintBand: Boolean);
begin
  R_N := R_N + sqlRacuniNOCITVE.AsInteger;
  R_Zn:= R_Zn+ sqlRacuniZNESEK.AsFloat;
  R_P := R_P + sqlRacuniPOPUST.AsFloat;
  R_H := R_H + sqlRacuniPROMET_H.AsFloat;
  R_D := R_D + sqlRacuniPROMET_D.AsFloat;
  R_Z := R_Z + sqlRacuniPROMET_Z.AsFloat;
  R_B := R_B + sqlRacuniBONUS.AsFloat;
end;

procedure TQR_Bonus_posredniki.QRExpr8Print(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('##,###,##0.00', P_Zn);
end;

procedure TQR_Bonus_posredniki.QRExpr15Print(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('##,###,##0.00', R_Zn);
end;

procedure TQR_Bonus_posredniki.QRExpr9Print(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('##,###,##0.00', P_P);
end;

procedure TQR_Bonus_posredniki.QRExpr16Print(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('##,###,##0.00', R_P);
end;

procedure TQR_Bonus_posredniki.QRExpr10Print(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('##,###,##0.00', P_H);
end;

procedure TQR_Bonus_posredniki.QRExpr17Print(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('##,###,##0.00', R_H);
end;

procedure TQR_Bonus_posredniki.QRExpr11Print(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('##,###,##0.00', P_D);
end;

procedure TQR_Bonus_posredniki.QRExpr18Print(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('##,###,##0.00', R_D);
end;

procedure TQR_Bonus_posredniki.QRExpr12Print(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('##,###,##0.00', P_Z);
end;

procedure TQR_Bonus_posredniki.QRExpr19Print(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('##,###,##0.00', R_Z);
end;

procedure TQR_Bonus_posredniki.QRExpr13Print(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('##,###,##0.00', P_B);
end;

procedure TQR_Bonus_posredniki.QRExpr20Print(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('##,###,##0.00', R_B);
end;

end.
