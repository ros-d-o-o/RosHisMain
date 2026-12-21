unit FormQRSestavljen;

interface

uses Windows,Variants, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Printers, QRExport, QRPDFFilt;

type
  TQRSestavljen = class(TQuickRep)
    PageHeaderAll: TQRBand;
    G1: TQRGroup;
    G2: TQRGroup;
    G3: TQRGroup;
    G4: TQRGroup;
    G5: TQRGroup;
    F1: TQRBand;
    F2: TQRBand;
    F3: TQRBand;
    F4: TQRBand;
    F5: TQRBand;
    Detail: TQRBand;
    Header: TQRBand;
    PageFooterBand1: TQRBand;
    QRBand1: TQRBand;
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
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRDBText1: TQRDBText;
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
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRExprS_1: TQRExpr;
    QRExprS_2: TQRExpr;
    QRExprS_3: TQRExpr;
    QRExprS_4: TQRExpr;
    QRSysData2: TQRSysData;
    QRSysData1: TQRSysData;
    Text1: TQRDBText;
    Text2: TQRDBText;
    Text3: TQRDBText;
    Text4: TQRDBText;
    Text5: TQRDBText;
    QRExpr1_1: TQRExpr;
    QRExpr1_2: TQRExpr;
    QRExpr1_3: TQRExpr;
    QRExpr1_4: TQRExpr;
    QRExpr2_1: TQRExpr;
    QRExpr2_2: TQRExpr;
    QRExpr2_3: TQRExpr;
    QRExpr2_4: TQRExpr;
    QRExpr3_1: TQRExpr;
    QRExpr3_2: TQRExpr;
    QRExpr3_3: TQRExpr;
    QRExpr3_4: TQRExpr;
    QRExpr4_1: TQRExpr;
    QRExpr4_2: TQRExpr;
    QRExpr4_3: TQRExpr;
    QRExpr4_4: TQRExpr;
    QRExpr5_1: TQRExpr;
    QRExpr5_2: TQRExpr;
    QRExpr5_3: TQRExpr;
    QRExpr5_4: TQRExpr;
    QRShape1: TQRShape;
    QRExprS_5: TQRExpr;
    QRExpr1_5: TQRExpr;
    QRExpr2_5: TQRExpr;
    QRExpr3_5: TQRExpr;
    QRExpr4_5: TQRExpr;
    QRExpr5_5: TQRExpr;
    QRExpr1_6: TQRExpr;
    QRExpr2_6: TQRExpr;
    QRExpr3_6: TQRExpr;
    QRExpr4_6: TQRExpr;
    QRExpr5_6: TQRExpr;
    QRExprS_6: TQRExpr;
    QRExprS_7: TQRExpr;
    QRExpr1_7: TQRExpr;
    QRExpr2_7: TQRExpr;
    QRExpr3_7: TQRExpr;
    QRExpr4_7: TQRExpr;
    QRExpr5_7: TQRExpr;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRLbText1: TQRLabel;
    QRLbText2: TQRLabel;
    QRLbText3: TQRLabel;
    QRLbText4: TQRLabel;
    QRLbText5: TQRLabel;
    QRHText1: TQRDBText;
    QRHText2: TQRDBText;
    QRHText3: TQRDBText;
    QRHText4: TQRDBText;
    QRHText5: TQRDBText;
    QRExprText1: TQRDBText;
    QRExprText2: TQRDBText;
    QRExprText3: TQRDBText;
    QRExprText4: TQRDBText;
    QRExprText5: TQRDBText;
    TitleBandAll: TQRBand;
    QRNaslov: TQRSysData;
    QRDodText: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure QRSestavljenBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
  private

  public

  end;

var
  QRSestavljen: TQRSestavljen;

implementation

uses DataSQL, FormSestavljenIzpis;

{$R *.DFM}

procedure TQRSestavljen.QRSestavljenBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  if frmSestavljenIzpis.cbLandscape.checked Then
  Begin
    qrSestavljen.Page.Orientation := poLandscape;
    qrShape1.Width := 1047;
    qrShape2.Width := 1047;
    qrShape3.Width := 1047;
    QRNaslov.Left  := 175;
  End Else
  Begin
    qrSestavljen.Page.Orientation := poPortrait;
    qrShape1.Width := 720;
    qrShape2.Width := 720;
    qrShape3.Width := 720;
    QRNaslov.Left  := 10;
  End;

 Try
   dmSQL.Query(' SELECT NAZIV1 AS NAZIV_FIRMA, '+
               ' NAZIV2 AS NAZIV_OBRAT, '+
               ' NAZIV3 AS DODATEK1, '+
               ' NAZIV4 AS DODATEK2, '+
               ' VISINA_GLAVE  AS VISINA_GLAVE FROM INI_PRINTER ','DBRECEPC');

//   GlIme1.Caption := dmSQL.SQL.FieldByName('NAZIV_FIRMA').AsString;
//   GlIme2.Caption := dmSQL.SQL.FieldByName('NAZIV_OBRAT').AsString;
//   GlDod1.Caption :=    dmSQL.SQL.FieldByName('DODATEK1').AsString;
//   GlDod2.Caption :=    dmSQL.SQL.FieldByName('DODATEK2').AsString;
//   PageHeaderAll.Height := dmSQL.SQL.FieldByName('VISINA_GLAVE').AsInteger;
 Except
 End;


end;

end.
