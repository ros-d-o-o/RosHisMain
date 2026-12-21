unit FormQR_IztrReceptor;

// QuickReport simple list
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Grids, MipsComp, StdCtrls, ExtCtrls, DB, Quickrpt, Qrctrls, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  QRExport, QRPDFFilt;

type
  TQRIztrzekReceptor = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    QRLabel3: TQRLabel;
    DatumUraOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumUraDo: TQRLabel;
    QRLabel1: TQRLabel;
    Naziv_recept: TQRLabel;
    SkupajPlacila: TQRBand;
    QRLabel6: TQRLabel;
    QRShape2: TQRShape;
    GlavaRacun: TQRBand;
    QRLabel5: TQRLabel;
    QRLabel7: TQRLabel;
    QRShape3: TQRShape;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRShape4: TQRShape;
    GlavaPlacila: TQRBand;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRShape1: TQRShape;
    QRLabel12: TQRLabel;
    QRLabel14: TQRLabel;
    SubDetail_Placila: TQRSubDetail;
    Naziv_placila: TQRDBText;
    Znesek_placila: TQRDBText;
    QRExpr1: TQRExpr;
    SubDetail_Racuni: TQRSubDetail;
    Racun: TQRDBText;
    Zapored: TQRDBText;
    Status: TQRDBText;
    Gost: TQRDBText;
    Soba: TQRDBText;
    Znesek: TQRDBText;
    SubDetail_PlacRacuna: TQRSubDetail;
    Racun_plac: TQRDBText;
    Partner: TQRDBText;
    ZnesekPlac: TQRDBText;
    sqlDevizna_placila: TFDQuery;
    sqlDevizna_placilaTIP_PLACILO_ID: TFloatField;
    sqlDevizna_placilaTIP_PLACILO: TStringField;
    sqlDevizna_placilaVALUTA_ID: TFloatField;
    sqlDevizna_placilaOZNAKA: TStringField;
    sqlDevizna_placilaZNESEK_DEV: TFloatField;
    sqlDevizna_placilaZNESEK_SIT: TFloatField;
    sqlDevizna_placilaOZN_VAL: TFloatField;
    Glava_dev_plac: TQRBand;
    QRLabel15: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRShape8: TQRShape;
    QRLabel24: TQRLabel;
    Group_dev_plac: TQRGroup;
    QRDBText7: TQRDBText;
    SubDetail_dev_plac: TQRSubDetail;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    Skup_dev_plac_tip: TQRBand;
    SkupDevPlac_tip: TQRExpr;
    QRLabel18: TQRLabel;
    QRLabel25: TQRLabel;
    QRDBText2: TQRDBText;
    QRShape7: TQRShape;
    DokumID: TQRDBText;
    tblPlacRac: TFDQuery;
    tblPlacRacRACUN_ID: TFloatField;
    tblPlacRacRACUN_ZAP: TFloatField;
    tblPlacRacNAZIVPLACILA: TStringField;
    tblPlacRacNAZIVPARTNERJA: TStringField;
    tblPlacRacZNESEK: TFloatField;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure Naziv_receptPrint(sender: TObject; var Value: string);
    procedure DatumUraOdPrint(sender: TObject; var Value: string);
    procedure DatumUraDoPrint(sender: TObject; var Value: string);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QuickReportNeedData(Sender: TObject; var MoreData: Boolean);
    procedure Group_dev_placBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure Glava_dev_placBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
    ZnesekSkup : Double;
    FPrvic : Boolean;
  public
    { Public declarations }
  end;

var
  QRIztrzekReceptor: TQRIztrzekReceptor;

  procedure TiskajIztrzekReceptorja(Skupaj : Double);


implementation

uses
  DataObracun, Global_params, DataStor_Cenik, UnitListeREC, FormIztrzekReceptor;

{$R *.DFM}

procedure TiskajIztrzekReceptorja(Skupaj : Double);
begin
  with QRIztrzekReceptor do begin
    ZnesekSkup := Skupaj;

    if OutputBin_Izp_prm <> 0 then
      QuickReport.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      QuickReport.Preview;
      {QuickReport.Print;}

    except
      QuickReport.QRPrinter.Free;
      QuickReport.QRPrinter := nil;
    end;
  end;
end;

procedure TQRIztrzekReceptor.DatumUraOdPrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQRIztrzekReceptor.DatumUraDoPrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TQRIztrzekReceptor.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    if frmIztrzekReceptor.cbVsiVezaniObrati.Checked then
      Value := SeznamVezanihObratov(TekociObrat)
    else
    Value := NazivObrata(TekociObrat);
end;

procedure TQRIztrzekReceptor.Naziv_receptPrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := ImeTekoceOsebe;
end;

procedure TQRIztrzekReceptor.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
var
  Valuta : integer;
begin
  if Dokument_id_prm then begin
    DokumID.Enabled := true;
    Racun.Left := 42;
  end
  else begin
    DokumID.Enabled := false;
    Racun.Left := 24;
    Racun.Font.Style := [fsBold];
  end;

  with dmObracun do begin
    if not (PrenosEuro_prm AND (Trunc(DatumDo) <= EuroDatum_prm)) then begin
      QRLabel16.Caption := SIT_str;
      QRLabel18.Caption := SIT_str;
    end;

    if PrenosEuro_prm AND (Trunc(DatumDo) <= EuroDatum_prm) then
      Valuta := SifraTolar
    else
      Valuta := VodilnaValuta_prm;

    sqlDevizna_placila.Close;
    sqlDevizna_placila.ParamByName('Obrat').AsInteger := TekociObrat;
    sqlDevizna_placila.ParamByName('Oseba').AsInteger := TekocaOseba;
    sqlDevizna_placila.ParamByName('VValuta').AsInteger := Valuta;
    sqlDevizna_placila.ParamByName('DatumOd').AsDateTime := DatumOd;
    sqlDevizna_placila.ParamByName('DatumDo').AsDateTime:= DatumDo;
    sqlDevizna_placila.Open;
  end;

  tblPlacRac.Open;
  FPrvic := true;
end;

procedure TQRIztrzekReceptor.QuickReportNeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  MoreData := FPrvic;
  FPrvic := False;
end;

procedure TQRIztrzekReceptor.Group_dev_placBeforePrint(
  Sender: TQRCustomBand; var PrintBand: Boolean);
begin
  if sqlDevizna_placilaOZN_VAL.AsInteger = 999 then begin
    PrintBand := false;
    SubDetail_dev_plac.Enabled := false;
    Skup_dev_plac_tip.Enabled := false;
    {Glava_dev_plac.Enabled := false;}
  end
  else begin
    PrintBand := true;
    SubDetail_dev_plac.Enabled := true;
    Skup_dev_plac_tip.Enabled := true;
    SkupDevPlac_tip.Reset;
    {Glava_dev_plac.Enabled := true;}
  end;
end;

procedure TQRIztrzekReceptor.Glava_dev_placBeforePrint(
  Sender: TQRCustomBand; var PrintBand: Boolean);
begin
  PrintBand := not ((sqlDevizna_placilaOZN_VAL.AsInteger = 999) OR
                    (sqlDevizna_placila.EOF AND sqlDevizna_placila.BOF));
end;

end.
