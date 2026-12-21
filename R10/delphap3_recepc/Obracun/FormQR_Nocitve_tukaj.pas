unit FormQR_Nocitve_tukaj;

interface

uses Windows,Variants, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, QRExport, QRPDFFilt;

type
  TQR_Nocitve_tukaj = class(TQuickRep)
    DetailBand1: TQRBand;
    QRDBText2: TQRDBText;
    PageFooterBand1: TQRBand;
    QRDateTime: TQRSysData;
    PageHeaderBand1: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel2: TQRLabel;
    QRShape1: TQRShape;
    QRLabel8: TQRLabel;
    DatumOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumDo: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    GroupPartner: TQRGroup;
    SkupPartner: TQRBand;
    K_Gostov: TQRExpr;
    QRBand1: TQRBand;
    QRLabel7: TQRLabel;
    QRDBText1: TQRDBText;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRDBText11: TQRDBText;
    QRLabel16: TQRLabel;
    QRShape2: TQRShape;
    QRLabel17: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel19: TQRLabel;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr9: TQRExpr;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel9: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure DatumOdPrint(sender: TObject; var Value: String);
    procedure DatumDoPrint(sender: TObject; var Value: String);
    procedure SkupPartnerBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    function KapacitetaLezisc(Obr_1,Obr_2 : LongInt) : LongInt;
  public

  end;

var
  QR_Nocitve_tukaj: TQR_Nocitve_tukaj;

  procedure TiskajNocitve_Tukajsnji(ID : byte);


implementation

uses DataObracun, Global_params, FormNocitve_tukaj, DataSQL, AppGlob,
  UnitPrevod;


{$R *.DFM}

procedure TiskajNocitve_Tukajsnji(ID : byte);
begin
  with QR_Nocitve_tukaj do begin

    if frmNocitve_tukaj.cbVsiObrati.Checked then
      SkupPartner.Enabled := true
    else
      SkupPartner.Enabled := false;

    case ID of
      1 : begin
            QRLabel2.Caption := PrevedenTekst('Tip gosta');
          end;
      2 : begin
            QRLabel2.Caption := PrevedenTekst('Tip programa');
          end;
      3 : begin
            QRLabel2.Caption := PrevedenTekst('Država');
            QRLabel17.Enabled := false;
            QRDBText3.Enabled := false;
            K_Gostov.Enabled := false;
            QRExpr6.Enabled := false;

            QRLabel5.Enabled := false;
            QRDBText4.Enabled := false;
            QRExpr1.Enabled := false;
            QRExpr7.Enabled := false;
          end;
    end;

    if OutputBin_Izp_prm <> 0 then
      QR_Nocitve_tukaj.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_Nocitve_tukaj.DatumOdPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQR_Nocitve_tukaj.DatumDoPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

function TQR_Nocitve_tukaj.KapacitetaLezisc(Obr_1,Obr_2 : LongInt) : LongInt;
begin
  with dmObracun do begin
    Result := 0;

    try
      dmSQL.Query('select sum(KAPACITETA*KAPACITETA_L) as Kapaciteta from INVERTI ' +
                  ' where PROSTOR_ID = 0' +
                    ' and OBRAT_ID >= ' + IntToStr(Obr_1)+
                    ' and OBRAT_ID <= ' + IntToStr(Obr_2)+
                    ' and DATUM >= '+FormatSQLDate(DatumOd) +
                    ' and DATUM <= '+FormatSQLDate(DatumDo), 'dbRecepc');

      if not dmSQL.Prazno then
        Result := dmSQL.SQL.FieldByName('Kapaciteta').AsInteger;
    except
    end;

    {Result := Result * ABS(Trunc(DatumDo) - Trunc(DatumOd) + 1);}

  end;
end;



procedure TQR_Nocitve_tukaj.SkupPartnerBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  SkupLezisc : LongInt;
  SkupProc : Double;
begin
  SkupLezisc := KapacitetaLezisc(dmObracun.sqlNoci_tukajOBRAT_ID.AsInteger,dmObracun.sqlNoci_tukajOBRAT_ID.AsInteger);

  if SkupLezisc <> 0 then
    SkupProc := (QRExpr4.Value.intResult) / SkupLezisc * 100
  else
    SkupProc := 0;

  QRLabel6.Caption := FormatFloat('####0.00',SkupProc) + ' %';
end;

procedure TQR_Nocitve_tukaj.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  SkupLezisc : LongInt;
  SkupProc : Double;
begin
  SkupLezisc := KapacitetaLezisc(frmNocitve_tukaj.OdObrata,frmNocitve_tukaj.DoObrata);

  if SkupLezisc <> 0 then
    SkupProc := (QRExpr8.Value.intResult) / SkupLezisc * 100
  else
    SkupProc := 0;

  QRLabel9.Caption := FormatFloat('####0.00',SkupProc) + ' %';
end;

end.
