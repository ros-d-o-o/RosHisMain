unit FormQR_AnaliticniRacuni;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, StdCtrls, ExtCtrls, quickrpt, Qrctrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TfrmQR_AnaliticniRacuni = class(TForm)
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
    QRShape4: TQRShape;
    QuickReport: TQuickRep;
    QRLabel5: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel7: TQRLabel;
    sqlStorRacun: TFDQuery;
    NogaStoritev: TQRBand;
    Skupaj: TQRLabel;
    NogaPlacil: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    Popusti: TQRLabel;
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
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    SkupajZnes: TQRLabel;
    Storitev: TQRDBText;
    Kolicina: TQRDBText;
    Cena: TQRDBText;
    Vrednost: TQRDBText;
    Racun_plac: TQRDBText;
    Partner: TQRDBText;
    ZnesekPlac: TQRDBText;
    SkupStor: TQRExpr;
    SkupPlac: TQRExpr;
    QRDBText1: TQRDBText;
    GlavaPrijav: TQRBand;
    QRLabel21: TQRLabel;
    GroupRacun: TQRGroup;
    NogaRacuna: TQRBand;
    QRShape1: TQRShape;
    NogaPrijav: TQRBand;
    QRLabel22: TQRLabel;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    sqlStorRacunVRSTA_STORITVE: TFloatField;
    sqlStorRacunSTORITEV_ID: TFloatField;
    sqlStorRacunNAZIV: TStringField;
    sqlStorRacunKOLICINA: TFloatField;
    sqlStorRacunCena_sit: TFloatField;
    sqlStorRacunVREDNOST: TFloatField;
    sqlPlacRac: TFDQuery;
    sqlPlacRacRACUN_ID: TFloatField;
    sqlPlacRacZNESEK: TFloatField;
    sqlPlacRacNETO_ZNESEK: TFloatField;
    sqlPlacRacPARTNER_ID: TFloatField;
    sqlPlacRacNAZIV: TStringField;
    sqlPlacRacTIP_PLACILO: TStringField;
    SkupGostov: TQRExpr;
    sqlPrijaveRac: TFDQuery;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    sqlPrijaveRacPRIJAVA_ID: TFloatField;
    sqlPrijaveRacImeGosta: TStringField;
    sqlPrijaveRacSoba: TIntegerField;
    sqlPrijaveRacPrihod: TDateTimeField;
    sqlPrijaveRacOdhod: TDateTimeField;
    QRDBText12: TQRDBText;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRDBText13: TQRDBText;
    QRLabel3: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel28: TQRLabel;
    StoritveRac: TQRLabel;
    QRLabel30: TQRLabel;
    PopustiRac: TQRLabel;
    QRLabel32: TQRLabel;
    ZnesekRac: TQRLabel;
    QRLabel34: TQRLabel;
    PlacilaRac: TQRLabel;
    QRLabel36: TQRLabel;
    ProvizijaRac: TQRLabel;
    QRLabel29: TQRLabel;
    NetoPlacio: TQRLabel;
    sqlPrijaveRacRojen: TDateTimeField;
    QRDBText14: TQRDBText;
    QRLabel31: TQRLabel;
    sqlStorRacunOZNAKA: TStringField;
    sqlStorRacunVREDNOST_VLT: TFloatField;
    sqlStorRacunCena_vlt: TFloatField;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRExpr1: TQRExpr;
    QRDBText18: TQRDBText;
    sqlRacuni_tarife: TFDQuery;
    sqlRacuni_tarifeTARIFA_ID: TFloatField;
    sqlRacuni_tarifeNAZIV: TStringField;
    sqlRacuni_tarifeDAVEK_PROC: TFloatField;
    sqlRacuni_tarifeBRUTO: TFloatField;
    sqlRacuni_tarifeNeto: TFloatField;
    sqlRacuni_tarifeDavek: TFloatField;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
    QRLabel33: TQRLabel;
    QRDBText21: TQRDBText;
    QRDBText22: TQRDBText;
    QRDBText23: TQRDBText;
    GlavaTarife: TQRBand;
    QRLabel35: TQRLabel;
    SubDetail_stor: TQRSubDetail;
    SubDetail_plac: TQRSubDetail;
    SubDetail_prij: TQRSubDetail;
    SubDetail_tarife: TQRSubDetail;
    NogaTarife: TQRBand;
    QRLabel37: TQRLabel;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRDBText24: TQRDBText;
    QRDBText25: TQRDBText;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    sqlPlacRacNazivDelovNalog: TStringField;
    QRDBText26: TQRDBText;
    sqlPlacRacSTAT_NALOG: TFloatField;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure DatumUraOdPrint(sender: TObject; var Value: string);
    procedure DatumUraDoPrint(sender: TObject; var Value: string);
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
    procedure NogaRacunaAfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure NogaPrijavAfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure sqlStorRacunCalcFields(DataSet: TDataSet);
    procedure sqlPrijaveRacCalcFields(DataSet: TDataSet);
    procedure NogaStoritevAfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure NogaPlacilAfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure GroupRacunBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure StoritveRacPrint(sender: TObject; var Value: String);
    procedure PopustiRacPrint(sender: TObject; var Value: String);
    procedure ZnesekRacPrint(sender: TObject; var Value: String);
    procedure PlacilaRacPrint(sender: TObject; var Value: String);
    procedure ProvizijaRacPrint(sender: TObject; var Value: String);
    procedure NetoPlacioPrint(sender: TObject; var Value: String);
    procedure NogaStoritevBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRDBText18Print(sender: TObject; var Value: String);
    procedure sqlRacuni_tarifeCalcFields(DataSet: TDataSet);
    procedure NogaTarifeAfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure sqlPlacRacCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
    ZnesRac,StorRac,PlacRac,PlacNRac,PopustRac,
    ZnesSkup,StorSkup,PlacSkup,PopustSkup : Double;
  public
    { Public declarations }
  end;

var
  frmQR_AnaliticniRacuni: TfrmQR_AnaliticniRacuni;

  procedure TiskajAnaliticniRacuni;

implementation

uses
  DataObracun, Global_params, FormAnaliticniRacuni, UnitListeREC;

{$R *.DFM}

procedure TiskajAnaliticniRacuni;
begin
  with frmQR_AnaliticniRacuni,dmObracun do begin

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


procedure TfrmQR_AnaliticniRacuni.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

procedure TfrmQR_AnaliticniRacuni.DatumUraOdPrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TfrmQR_AnaliticniRacuni.DatumUraDoPrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TfrmQR_AnaliticniRacuni.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  sqlStorRacun.Open;
  sqlPlacRac.Open;
  sqlPrijaveRac.Open;
  sqlRacuni_tarife.Open;

  ZnesRac := 0;
  StorRac := 0;
  PlacRac := 0;
  PlacNRac:= 0;
  PopustRac := 0;

  ZnesSkup := 0;
  StorSkup := 0;
  PlacSkup := 0;
  PopustSkup := 0;

  GroupRacun.ForceNewPage := frmAnaliticniRacuni.cbNewPage.Checked;
end;

procedure TfrmQR_AnaliticniRacuni.PopustiPrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do begin
   ZnesRac   := sqlAnalitRacuniZNESEK_RACUNA.AsFloat -
                sqlAnalitRacuniDOLG_RACUNA.AsFloat;

   PopustRac := sqlAnalitRacuniVR_PROC_POPUST_1.AsFloat +
                sqlAnalitRacuniZNESEK_POPUST_1.AsFloat +
                sqlAnalitRacuniVR_PROC_POPUST_2.AsFloat +
                sqlAnalitRacuniZNESEK_POPUST_2.AsFloat +
                sqlAnalitRacuniVR_PROC_POPUST_3.AsFloat +
                sqlAnalitRacuniZNESEK_POPUST_3.AsFloat +
                sqlAnalitRacuniVR_PROC_POPUST_4.AsFloat +
                sqlAnalitRacuniZNESEK_POPUST_4.AsFloat;

   Value := FormatFloat('###,###,##0.00',PopustRac);

   if (sqlAnalitRacuniSTATUS.AsInteger = 1) OR
      (sqlAnalitRacuniSTATUS.AsInteger = 2) then begin
     PopustSkup := PopustSkup + PopustRac;
     ZnesSkup := ZnesSkup + ZnesRac;
   end;
  end;
end;

procedure TfrmQR_AnaliticniRacuni.DetailRacBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  with dmObracun do begin
   if (sqlAnalitRacuniSTATUS.AsInteger = 1) OR
      (sqlAnalitRacuniSTATUS.AsInteger = 2) then begin
     ZnesRac   := sqlAnalitRacuniZNESEK_RACUNA.AsFloat -
                  sqlAnalitRacuniDOLG_RACUNA.AsFloat;

     PopustRac := sqlAnalitRacuniVR_PROC_POPUST_1.AsFloat +
                  sqlAnalitRacuniZNESEK_POPUST_1.AsFloat +
                  sqlAnalitRacuniVR_PROC_POPUST_2.AsFloat +
                  sqlAnalitRacuniZNESEK_POPUST_2.AsFloat +
                  sqlAnalitRacuniVR_PROC_POPUST_3.AsFloat +
                  sqlAnalitRacuniZNESEK_POPUST_3.AsFloat +
                  sqlAnalitRacuniVR_PROC_POPUST_4.AsFloat +
                  sqlAnalitRacuniZNESEK_POPUST_4.AsFloat;

     PopustSkup := PopustSkup + PopustRac;
     ZnesSkup := ZnesSkup + ZnesRac;
   end;
  end;

  PrintBand := false;
end;

procedure TfrmQR_AnaliticniRacuni.SubDetail_storBeforePrint(
  Sender: TQRCustomBand; var PrintBand: Boolean);
begin
  with dmObracun do begin
    if (sqlAnalitRacuniSTATUS.AsInteger = 1) OR
       (sqlAnalitRacuniSTATUS.AsInteger = 2) then begin
      StorRac := StorRac + sqlStorRacunVREDNOST.AsFloat;
      StorSkup := StorSkup + sqlStorRacunVREDNOST.AsFloat;
    end;

    if sqlStorRacunOZNAKA.AsString = SIT_str then begin
      QRDBText15.Enabled := false;
      QRDBText16.Enabled := false;
      QRDBText17.Enabled := false;
    end
    else begin
      QRDBText15.Enabled := true;
      QRDBText16.Enabled := true;
      QRDBText17.Enabled := true;
    end;
  end;
end;

procedure TfrmQR_AnaliticniRacuni.SubDetail_placBeforePrint(
  Sender: TQRCustomBand; var PrintBand: Boolean);
begin
  with dmObracun do begin
    if (sqlAnalitRacuniSTATUS.AsInteger <> 0) AND
       (sqlAnalitRacuniSTATUS.AsInteger <> 3) then begin
      PlacRac := PlacRac + sqlPlacRacZNESEK.AsFloat;
      PlacNRac:= PlacNRac+ sqlPlacRacNETO_ZNESEK.AsFloat;
      PlacSkup := PlacSkup + sqlPlacRacZNESEK.AsFloat;
    end;
  end;
end;

procedure TfrmQR_AnaliticniRacuni.SkupajStoritvePrint(sender: TObject;
  var Value: string);
begin
  Value := FormatFloat('###,###,##0.00',StorSkup);
end;

procedure TfrmQR_AnaliticniRacuni.SkupajPlacilaPrint(sender: TObject;
  var Value: string);
begin
  Value := FormatFloat('###,###,##0.00',PlacSkup);
end;

procedure TfrmQR_AnaliticniRacuni.SkupajPopustiPrint(sender: TObject;
  var Value: string);
begin
  Value := FormatFloat('###,###,##0.00',PopustSkup);
end;

procedure TfrmQR_AnaliticniRacuni.RazlikaPrint(sender: TObject;
  var Value: string);
begin
  Value := FormatFloat('###,###,##0.00',StorSkup-PopustSkup-PlacSkup);
end;

procedure TfrmQR_AnaliticniRacuni.SkupajZnesPrint(sender: TObject;
  var Value: string);
begin
  Value := FormatFloat('###,###,##0.00',ZnesSkup);
end;

procedure TfrmQR_AnaliticniRacuni.NogaRacunaAfterPrint(
  Sender: TQRCustomBand; BandPrinted: Boolean);
begin
  SubDetail_stor.Enabled := true;
  GlavaStor.Enabled := true;
  NogaStoritev.Enabled := true;

  SubDetail_plac.Enabled := true;
  GlavaPlac.Enabled := true;
  NogaPlacil.Enabled := true;

  SubDetail_prij.Enabled := true;
  GlavaPrijav.Enabled := true;
  NogaPrijav.Enabled := true;

  SubDetail_tarife.Enabled := true;
  GlavaTarife.Enabled := true;
  NogaTarife.Enabled := true;

  SkupGostov.Reset;
end;

procedure TfrmQR_AnaliticniRacuni.NogaStoritevAfterPrint(
  Sender: TQRCustomBand; BandPrinted: Boolean);
begin
  SubDetail_stor.Enabled := false;
  GlavaStor.Enabled := false;
  NogaStoritev.Enabled := false;
end;

procedure TfrmQR_AnaliticniRacuni.NogaPlacilAfterPrint(
  Sender: TQRCustomBand; BandPrinted: Boolean);
begin
  SubDetail_plac.Enabled := false;
  GlavaPlac.Enabled := false;
  NogaPlacil.Enabled := false;
end;

procedure TfrmQR_AnaliticniRacuni.NogaPrijavAfterPrint(
  Sender: TQRCustomBand; BandPrinted: Boolean);
begin
  SubDetail_prij.Enabled := false;
  GlavaPrijav.Enabled := false;
  NogaPrijav.Enabled := false;
end;

procedure TfrmQR_AnaliticniRacuni.sqlStorRacunCalcFields(
  DataSet: TDataSet);
begin
  if sqlStorRacunKOLICINA.AsFloat<>0 then begin
    sqlStorRacun['Cena_sit'] := sqlStorRacunVREDNOST.AsFloat /
                                sqlStorRacunKOLICINA.AsFloat;
    sqlStorRacun['Cena_vlt'] := sqlStorRacunVREDNOST_VLT.AsFloat /
                                sqlStorRacunKOLICINA.AsFloat;
  end
  else begin
    sqlStorRacun['Cena_sit'] := 0;
    sqlStorRacun['Cena_vlt'] := 0;
  end;
end;

procedure TfrmQR_AnaliticniRacuni.sqlPrijaveRacCalcFields(
  DataSet: TDataSet);
var
  Ime : string;
  Rojen,Prihod,Odhod : TDateTime;
begin
  with dmObracun do
    if NazivGostaPrihodOdhod_prijava(sqlPrijaveRacPRIJAVA_ID.AsInteger, Ime,Rojen,Prihod,Odhod) then begin
      sqlPrijaveRac['ImeGosta'] := Ime;
      sqlPrijaveRac['Rojen'] := Int(Rojen);
      sqlPrijaveRac['Prihod'] := Int(Prihod);
      sqlPrijaveRac['Odhod'] := Int(Odhod);
      sqlPrijaveRac['Soba'] := StevilkaSobeGosta(sqlPrijaveRacPRIJAVA_ID.AsInteger);
    end;
end;

procedure TfrmQR_AnaliticniRacuni.GroupRacunBeforePrint(
  Sender: TQRCustomBand; var PrintBand: Boolean);
begin
  ZnesRac := 0;
  StorRac := 0;
  PlacRac := 0;
  PlacNRac:= 0;
  PopustRac := 0;
end;

procedure TfrmQR_AnaliticniRacuni.StoritveRacPrint(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('###,###,##0.00',StorRac);
end;

procedure TfrmQR_AnaliticniRacuni.PopustiRacPrint(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('###,###,##0.00',PopustRac);
end;

procedure TfrmQR_AnaliticniRacuni.ZnesekRacPrint(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('###,###,##0.00',ZnesRac);
end;

procedure TfrmQR_AnaliticniRacuni.PlacilaRacPrint(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('###,###,##0.00',PlacRac);
end;

procedure TfrmQR_AnaliticniRacuni.ProvizijaRacPrint(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('###,###,##0.00',PlacRac-PlacNRac);
end;

procedure TfrmQR_AnaliticniRacuni.NetoPlacioPrint(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('###,###,##0.00',PlacNRac);
end;

procedure TfrmQR_AnaliticniRacuni.NogaStoritevBeforePrint(
  Sender: TQRCustomBand; var PrintBand: Boolean);
begin
  if QRExpr1.Value.dblResult = 0 then
    QRExpr1.Enabled := false
  else
    QRExpr1.Enabled := true;
end;

procedure TfrmQR_AnaliticniRacuni.QRDBText18Print(sender: TObject;
  var Value: String);
begin
  if Value <> 'storno' then
    Value := '';
end;

procedure TfrmQR_AnaliticniRacuni.sqlRacuni_tarifeCalcFields(
  DataSet: TDataSet);
begin
  sqlRacuni_tarife['Neto'] := sqlRacuni_tarifeBRUTO.AsFloat /
                             (100 + sqlRacuni_tarifeDAVEK_PROC.AsFloat) * 100;
  sqlRacuni_tarife['Davek'] := sqlRacuni_tarifeBRUTO.AsFloat - sqlRacuni_tarifeNeto.AsFloat;
end;

procedure TfrmQR_AnaliticniRacuni.NogaTarifeAfterPrint(
  Sender: TQRCustomBand; BandPrinted: Boolean);
begin
  SubDetail_tarife.Enabled := false;
  GlavaTarife.Enabled := false;
  NogaTarife.Enabled := false;
end;

procedure TfrmQR_AnaliticniRacuni.sqlPlacRacCalcFields(DataSet: TDataSet);
begin
  if DelovniNalog_prm AND (sqlPlacRac['STAT_NALOG'] <> NULL) then
    sqlPlacRacNazivDelovNalog.AsString := NazivDelovniNalog(sqlPlacRac['STAT_NALOG']);
end;

end.
