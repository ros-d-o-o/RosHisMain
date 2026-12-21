unit FormQR_ZbirnikRac;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, StdCtrls, ExtCtrls, quickrpt, Qrctrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TfrmQR_ZbirnikRac = class(TForm)
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    DetailRac: TQRBand;
    Racun: TQRDBText;
    Zapored: TQRDBText;
    Gost: TQRDBText;
    Znesek: TQRDBText;
    Soba: TQRDBText;
    Status: TQRDBText;
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel3: TQRLabel;
    DatumUraOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumUraDo: TQRLabel;
    QRShape4: TQRShape;
    QuickReport: TQuickRep;
    QRLabel5: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel7: TQRLabel;
    sqlRacun: TFDQuery;
    sqlStorRacun: TFDQuery;
    sqlStorRacunRACUN_ID: TFloatField;
    sqlStorRacunRACUN_ZAP: TFloatField;
    sqlStorRacunSTORITEV_ID: TFloatField;
    sqlStorRacunCENA_SIT: TFloatField;
    sqlStorRacunKOLICINA: TFloatField;
    sqlStorRacunVREDNOST: TFloatField;
    sqlRacunRACUN_ID: TFloatField;
    sqlRacunRACUN_ZAP: TFloatField;
    sqlRacunZNESEK_RACUNA: TFloatField;
    sqlRacunPRIJAVA_ID: TFloatField;
    sqlRacunSTATUS: TFloatField;
    sqlRacunNAZIV: TStringField;
    sqlRacunOpis_zapored: TStringField;
    sqlRacunOpis_status: TStringField;
    sqlRacunStevilkaSobe: TIntegerField;
    sqlStorRacunNAZIV: TStringField;
    NogaStoritev: TQRBand;
    Skupaj: TQRLabel;
    NogaPlacil: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    Popusti: TQRLabel;
    sqlRacunVR_PROC_POPUST_1: TFloatField;
    sqlRacunVR_PROC_POPUST_2: TFloatField;
    sqlRacunVR_PROC_POPUST_3: TFloatField;
    sqlRacunVR_PROC_POPUST_4: TFloatField;
    sqlRacunZNESEK_POPUST_1: TFloatField;
    sqlRacunZNESEK_POPUST_2: TFloatField;
    sqlRacunZNESEK_POPUST_3: TFloatField;
    sqlRacunZNESEK_POPUST_4: TFloatField;
    GlavaStor: TQRBand;
    QRLabel4: TQRLabel;
    GlavaPlac: TQRBand;
    QRLabel6: TQRLabel;
    QRBand1: TQRBand;
    QRLabel12: TQRLabel;
    SkupajStoritve: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    SkupajPlacila: TQRLabel;
    SkupajPopusti: TQRLabel;
    Razlika: TQRLabel;
    QRLabel15: TQRLabel;
    sqlRacunDOLG_RACUNA: TFloatField;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    SkupajZnes: TQRLabel;
    QRShape1: TQRShape;
    SubDetail_stor: TQRSubDetail;
    Storitev: TQRDBText;
    Kolicina: TQRDBText;
    Cena: TQRDBText;
    Vrednost: TQRDBText;
    SubDetail_plac: TQRSubDetail;
    Racun_plac: TQRDBText;
    Partner: TQRDBText;
    ZnesekPlac: TQRDBText;
    SkupStor: TQRExpr;
    SkupPlac: TQRExpr;
    dsSqlRacun: TDataSource;
    lblSkupajMIR: TQRLabel;
    SkupajMIR: TQRLabel;
    lblSkupajSTOR: TQRLabel;
    SkupajSTOR: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    sqlRacunDATUM_OD: TDateTimeField;
    sqlRacunDATUM_DO: TDateTimeField;
    QRDBText3: TQRDBText;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    sqlRacunImeGosta: TStringField;
    sqlRacunGOST_ID: TFloatField;
    sqlRacunNAZIV_GOST: TStringField;
    DokumID: TQRDBText;
    sqlRacunDOKUMENT_ID: TStringField;
    sqlRacun_osn: TFDQuery;
    tblPlacRac: TFDQuery;
    tblPlacRacRACUN_ID: TFloatField;
    tblPlacRacRACUN_ZAP: TFloatField;
    tblPlacRacNAZIVPLACILA: TStringField;
    tblPlacRacNAZIVPARTNERJA: TStringField;
    tblPlacRacZNESEK: TFloatField;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure DatumUraOdPrint(sender: TObject; var Value: string);
    procedure DatumUraDoPrint(sender: TObject; var Value: string);
    procedure sqlRacunCalcFields(DataSet: TDataSet);
    procedure PopustiPrint(sender: TObject; var Value: string);
    procedure SkupajStoritvePrint(sender: TObject; var Value: string);
    procedure SkupajPlacilaPrint(sender: TObject; var Value: string);
    procedure SkupajPopustiPrint(sender: TObject; var Value: string);
    procedure RazlikaPrint(sender: TObject; var Value: string);
    procedure SkupajZnesPrint(sender: TObject; var Value: string);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure DetailRacBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SubDetail_storBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SubDetail_placBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SkupajMIRPrint(sender: TObject; var Value: String);
    procedure SkupajSTORPrint(sender: TObject; var Value: String);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
    ZnesRac,StorRac,PlacRac,PopustRac,
    ZnesSkup,StorSkup,PlacSkup,PopustSkup,
    ZnesMIR,ZnesSTOR : Double;
    ID_oper : byte;
  public
    { Public declarations }
  end;

var
  frmQR_ZbirnikRac: TfrmQR_ZbirnikRac;

  procedure TiskajZbirnikRacunov(ID : byte);

implementation

uses
  DataObracun, Global_params, AppGlob;

{$R *.DFM}

procedure TiskajZbirnikRacunov(ID : byte);
begin
  with frmQR_ZbirnikRac,dmObracun do begin
    ID_oper := ID;
    SqlRacun.Close;
    SqlRacun.SQL.Text := SqlRacun_osn.SQL.Text;
    if MSSql then
      SqlRacun.SQL.Text := SqlRacun.SQL.Text + ' order by RACUNI.DATUM_RACUNA'
    else
      SqlRacun.SQL.Text := SqlRacun.SQL.Text + ' order by LPAD(RACUNI.DOKUMENT_ID,9)';

    SqlRacun.ParamByName('Obrat').AsInteger := TekociObrat;
    SqlRacun.ParamByName('DatumOd').AsDateTime := DatumOd;
    SqlRacun.ParamByName('DatumDo').AsDateTime:= DatumDo;
    SqlRacun.Prepare;
    SqlRacun.Open;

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


procedure TfrmQR_ZbirnikRac.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

procedure TfrmQR_ZbirnikRac.DatumUraOdPrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := DateTimeToStr(DatumOd);
end;

procedure TfrmQR_ZbirnikRac.DatumUraDoPrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := DateTimeToStr(DatumDo);
end;

procedure TfrmQR_ZbirnikRac.sqlRacunCalcFields(DataSet: TDataSet);
begin
  case sqlRacunRACUN_ZAP.AsInteger of
    0 :  sqlRacun['Opis_zapored'] := Koncni_str
    else sqlRacun['Opis_zapored'] := IntToStr(sqlRacun['RACUN_ZAP']) + Vmesni_str;
  end;

  case sqlRacunSTATUS.AsInteger of
    0 : sqlRacun['Opis_status'] := Odprt_str;
    1 : sqlRacun['Opis_status'] := Izpisan_str;
    2 : sqlRacun['Opis_status'] := Zakljucen_str;
    3 : sqlRacun['Opis_status'] := Storno_str;
    4 : sqlRacun['Opis_status'] := Mirovanje_str;
  end;

  if sqlRacunGOST_ID.AsFloat <> 0 then
    sqlRacun['ImeGosta'] := sqlRacunNAZIV.AsString
  else
    sqlRacun['ImeGosta'] := sqlRacunNAZIV_GOST.AsString;


  if sqlRacun['PRIJAVA_ID'] <> NULL then
    sqlRacun['StevilkaSobe'] := StevilkaSobeGosta(sqlRacun['PRIJAVA_ID']);
end;

procedure TfrmQR_ZbirnikRac.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  if ID_oper = 2 then begin    { sinteticno }
    QRLabel2.Enabled := false;
    Popusti.Enabled := false;
    DetailRac.Height := 22;

    GlavaStor.Enabled := false;
    NogaStoritev.Enabled := false;

    GlavaPlac.Enabled := false;
    NogaPlacil.Enabled := false;
  end;

  if Dokument_id_prm then begin
    DokumID.Enabled := true;
    Racun.Left := 38;
  end
  else begin
    DokumID.Enabled := false;
    Racun.Left := 24;
    Racun.Font.Style := [fsBold];
  end;

  tblPlacRac.Open;
  sqlStorRacun.Open;

  ZnesRac := 0;
  StorRac := 0;
  PlacRac := 0;
  PopustRac := 0;

  ZnesSkup := 0;
  StorSkup := 0;
  PlacSkup := 0;
  PopustSkup := 0;

  ZnesMIR := 0;
  ZnesSTOR := 0;
end;

procedure TfrmQR_ZbirnikRac.PopustiPrint(sender: TObject;
  var Value: string);
begin
{  ZnesRac   := sqlRacunZNESEK_RACUNA.AsFloat -
               sqlRacunDOLG_RACUNA.AsFloat;

  PopustRac := sqlRacunVR_PROC_POPUST_1.AsFloat +
               sqlRacunZNESEK_POPUST_1.AsFloat +
               sqlRacunVR_PROC_POPUST_2.AsFloat +
               sqlRacunZNESEK_POPUST_2.AsFloat +
               sqlRacunVR_PROC_POPUST_3.AsFloat +
               sqlRacunZNESEK_POPUST_3.AsFloat +
               sqlRacunVR_PROC_POPUST_4.AsFloat +
              sqlRacunZNESEK_POPUST_4.AsFloat;

  Value := FormatFloat('###,###,##0.00',PopustRac);

  if (sqlRacunSTATUS.AsInteger <> 0) AND
     (sqlRacunSTATUS.AsInteger <> 3) then begin
    PopustSkup := PopustSkup + PopustRac;
    ZnesSkup := ZnesSkup + ZnesRac;
  end;

  if (sqlRacunSTATUS.AsInteger = 4) then
    ZnesMIR := ZnesMIR + sqlRacunZNESEK_RACUNA.AsFloat;

  if (sqlRacunSTATUS.AsInteger = 3) then
    ZnesSTOR := ZnesSTOR + ZnesRac;  }
end;

procedure TfrmQR_ZbirnikRac.DetailRacBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  ZnesRac := 0;
  StorRac := 0;
  PlacRac := 0;
  PopustRac := 0;
  SubDetail_plac.Enabled := true;
  QRDBText3.Enabled := true;


  ZnesRac   := sqlRacunZNESEK_RACUNA.AsFloat -
               sqlRacunDOLG_RACUNA.AsFloat;

  PopustRac := sqlRacunVR_PROC_POPUST_1.AsFloat +
               sqlRacunZNESEK_POPUST_1.AsFloat +
               sqlRacunVR_PROC_POPUST_2.AsFloat +
               sqlRacunZNESEK_POPUST_2.AsFloat +
               sqlRacunVR_PROC_POPUST_3.AsFloat +
               sqlRacunZNESEK_POPUST_3.AsFloat +
               sqlRacunVR_PROC_POPUST_4.AsFloat +
              sqlRacunZNESEK_POPUST_4.AsFloat;

  Popusti.Caption := FormatFloat('###,###,##0.00',PopustRac);

  if (sqlRacunSTATUS.AsInteger = 1) OR
     (sqlRacunSTATUS.AsInteger = 2) then begin
    PopustSkup := PopustSkup + PopustRac;
    ZnesSkup := ZnesSkup + ZnesRac;
  end;

  if (sqlRacunSTATUS.AsInteger = 4) then
    ZnesMIR := ZnesMIR + sqlRacunZNESEK_RACUNA.AsFloat;

  if (sqlRacunSTATUS.AsInteger = 3) then begin
    ZnesSTOR := ZnesSTOR + ZnesRac;

    QRDBText3.Enabled := false;
    if ID_oper = 2 then
      SubDetail_plac.Enabled := false;
  end;

end;

procedure TfrmQR_ZbirnikRac.SubDetail_storBeforePrint(
  Sender: TQRCustomBand; var PrintBand: Boolean);
begin
  StorRac := StorRac + sqlStorRacunVREDNOST.AsFloat;
  if (sqlRacunSTATUS.AsInteger = 1) OR
     (sqlRacunSTATUS.AsInteger = 2) then
    StorSkup := StorSkup + sqlStorRacunVREDNOST.AsFloat;

  if ID_oper = 2 then
    PrintBand := false;
end;

procedure TfrmQR_ZbirnikRac.SubDetail_placBeforePrint(
  Sender: TQRCustomBand; var PrintBand: Boolean);
begin
  PlacRac := PlacRac + tblPlacRacZNESEK.AsFloat;
  if (sqlRacunSTATUS.AsInteger <> 0) AND
     (sqlRacunSTATUS.AsInteger <> 3) then
    PlacSkup := PlacSkup + tblPlacRacZNESEK.AsFloat;
end;

procedure TfrmQR_ZbirnikRac.SkupajStoritvePrint(sender: TObject;
  var Value: string);
begin
  Value := FormatFloat('###,###,##0.00',StorSkup);
end;

procedure TfrmQR_ZbirnikRac.SkupajPlacilaPrint(sender: TObject;
  var Value: string);
begin
  Value := FormatFloat('###,###,##0.00',PlacSkup);
end;

procedure TfrmQR_ZbirnikRac.SkupajPopustiPrint(sender: TObject;
  var Value: string);
begin
  Value := FormatFloat('###,###,##0.00',PopustSkup);
end;

procedure TfrmQR_ZbirnikRac.RazlikaPrint(sender: TObject;
  var Value: string);
begin
  Value := FormatFloat('###,###,##0.00',StorSkup-PopustSkup-PlacSkup);
end;

procedure TfrmQR_ZbirnikRac.SkupajZnesPrint(sender: TObject;
  var Value: string);
begin
  Value := FormatFloat('###,###,##0.00',ZnesSkup);
end;

procedure TfrmQR_ZbirnikRac.SkupajMIRPrint(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('###,###,##0.00',ZnesMIR);
end;

procedure TfrmQR_ZbirnikRac.SkupajSTORPrint(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('###,###,##0.00',ZnesSTOR);
end;

procedure TfrmQR_ZbirnikRac.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  lblSkupajSTOR.Enabled := ZnesSTOR <> 0;
  SkupajSTOR.Enabled := ZnesSTOR <> 0;
  lblSkupajMIR.Enabled := ZnesMIR <> 0;
  SkupajMIR.Enabled := ZnesMIR <> 0;
end;

end.
