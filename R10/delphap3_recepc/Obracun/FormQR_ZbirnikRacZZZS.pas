unit FormQR_ZbirnikRacZZZS;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, StdCtrls, ExtCtrls, quickrpt, Qrctrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TfrmQR_ZbirnikRacZZZS = class(TForm)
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
    sqlRacunRACUN_ID: TFloatField;
    sqlRacunRACUN_ZAP: TFloatField;
    sqlRacunZNESEK_RACUNA: TFloatField;
    sqlRacunPRIJAVA_ID: TFloatField;
    sqlRacunSTATUS: TFloatField;
    sqlRacunNAZIV: TStringField;
    sqlRacunOpis_zapored: TStringField;
    sqlRacunOpis_status: TStringField;
    sqlRacunStevilkaSobe: TIntegerField;
    NogaPlacil: TQRBand;
    sqlRacunVR_PROC_POPUST_1: TFloatField;
    sqlRacunVR_PROC_POPUST_2: TFloatField;
    sqlRacunVR_PROC_POPUST_3: TFloatField;
    sqlRacunVR_PROC_POPUST_4: TFloatField;
    sqlRacunZNESEK_POPUST_1: TFloatField;
    sqlRacunZNESEK_POPUST_2: TFloatField;
    sqlRacunZNESEK_POPUST_3: TFloatField;
    sqlRacunZNESEK_POPUST_4: TFloatField;
    QRBand1: TQRBand;
    QRLabel15: TQRLabel;
    sqlRacunDOLG_RACUNA: TFloatField;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    SubDetail_plac: TQRSubDetail;
    Racun_plac: TQRDBText;
    Partner: TQRDBText;
    ZnesekPlac: TQRDBText;
    dsSqlRacun: TDataSource;
    sqlRacunDATUM_OD: TDateTimeField;
    sqlRacunDATUM_DO: TDateTimeField;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    SkupajZnesek: TQRLabel;
    QRLabel4: TQRLabel;
    SkupajZZZS: TQRLabel;
    tblPlacRac: TFDQuery;
    tblPlacRacRACUN_ID: TFloatField;
    tblPlacRacRACUN_ZAP: TFloatField;
    tblPlacRacNAZIVPLACILA: TStringField;
    tblPlacRacNAZIVPARTNERJA: TStringField;
    tblPlacRacZNESEK: TFloatField;
    tblPlacRacTIP_PLACILO_ID: TFloatField;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure DatumUraOdPrint(sender: TObject; var Value: string);
    procedure DatumUraDoPrint(sender: TObject; var Value: string);
    procedure sqlRacunCalcFields(DataSet: TDataSet);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure DetailRacBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure ZnesekPrint(sender: TObject; var Value: String);
    procedure SkupajZnesekPrint(sender: TObject; var Value: String);
    procedure ZnesekPlacPrint(sender: TObject; var Value: String);
    procedure SkupajZZZSPrint(sender: TObject; var Value: String);
  private
    { Private declarations }
    ZnesekSkup,ZnesekZZZS : Double;
  public
    { Public declarations }
  end;

var
  frmQR_ZbirnikRacZZZS: TfrmQR_ZbirnikRacZZZS;

  procedure TiskajZbirnikRacunovZZZS;

implementation

uses
  DataObracun, DataSQL, Global_params;

{$R *.DFM}

procedure TiskajZbirnikRacunovZZZS;
begin
  with frmQR_ZbirnikRacZZZS,dmObracun do begin
    SqlRacun.Close;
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


procedure TfrmQR_ZbirnikRacZZZS.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := NazivObrata(OceObrat);
end;

procedure TfrmQR_ZbirnikRacZZZS.DatumUraOdPrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TfrmQR_ZbirnikRacZZZS.DatumUraDoPrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TfrmQR_ZbirnikRacZZZS.sqlRacunCalcFields(DataSet: TDataSet);
begin
  case sqlRacunRACUN_ZAP.AsInteger of
    0 :  sqlRacun['Opis_zapored'] := Koncni_str
    else sqlRacun['Opis_zapored'] := IntToStr(sqlRacun['RACUN_ZAP']) + Vmesni_str;
  end;

  case sqlRacunSTATUS.AsInteger of
    0 : sqlRacun['Opis_status'] := 'odprt';
    1 : sqlRacun['Opis_status'] := 'izpisan';
    2 : sqlRacun['Opis_status'] := 'zakljuèen';
    3 : sqlRacun['Opis_status'] := 'storno';
    4 : sqlRacun['Opis_status'] := 'MIROVANJE';
  end;

  if sqlRacun['PRIJAVA_ID'] <> NULL then
    sqlRacun['StevilkaSobe'] := StevilkaSobeGosta(sqlRacun['PRIJAVA_ID']);
end;

procedure TfrmQR_ZbirnikRacZZZS.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  tblPlacRac.Open;
  ZnesekSkup := 0;
  ZnesekZZZS := 0;
end;

procedure TfrmQR_ZbirnikRacZZZS.DetailRacBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);

  function PlaciloJeZZZS : boolean;
  begin
    Result := false;

    try
      dmSQL.Query('select TIP_PLACILO_ID from RACUNI_PLACILA where RACUN_ID='+
                   IntToStr(sqlRacunRACUN_ID.AsInteger)+' and RACUN_ZAP='+
                   IntToStr(sqlRacunRACUN_ZAP.AsInteger)+' and TIP_PLACILO_ID='+
                   IntToStr(PlacZZZS_prm), 'dbRecepc');
      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('TIP_PLACILO_ID').AsInteger = PlacZZZS_prm) then
        Result := true;
    except
    end;
  end;

begin
  PrintBand := PlaciloJeZZZS;
  SubDetail_plac.Enabled := PrintBand;
  NogaPlacil.Enabled := PrintBand;
end;

procedure TfrmQR_ZbirnikRacZZZS.ZnesekPrint(sender: TObject;
  var Value: String);
begin
  ZnesekSkup := ZnesekSkup + sqlRacunZNESEK_RACUNA.AsFloat;
end;

procedure TfrmQR_ZbirnikRacZZZS.SkupajZnesekPrint(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('###,###,##0.00',ZnesekSkup);
end;

procedure TfrmQR_ZbirnikRacZZZS.ZnesekPlacPrint(sender: TObject;
  var Value: String);
begin
  if tblPlacRacTIP_PLACILO_ID.AsInteger = PlacZZZS_prm then
    ZnesekZZZS := ZnesekZZZS + tblPlacRacZNESEK.AsFloat;
end;

procedure TfrmQR_ZbirnikRacZZZS.SkupajZZZSPrint(sender: TObject;
  var Value: String);
begin
  Value := FormatFloat('###,###,##0.00',ZnesekZZZS);
end;

end.
