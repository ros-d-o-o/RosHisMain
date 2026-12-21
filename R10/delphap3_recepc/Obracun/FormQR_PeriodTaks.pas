unit FormQR_PeriodTaks;

interface

uses
  Windows, Variants, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, 
  ExtCtrls, Forms, Quickrpt, QRCtrls, Db, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TQRPeriodTaks = class(TQuickRep)
    QRBand1: TQRBand;
    QRLabel10: TQRLabel;
    DatumOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumDo: TQRLabel;
    Naslov: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    PageNumber: TQRSysData;
    QRShape1: TQRShape;
    QRGroup1: TQRGroup;
    QRBand3: TQRBand;
    tblSQL_PeriodTaks: TFDQuery;
    tblSQL_PeriodTaksVRSTA_STORITVE: TFloatField;
    tblSQL_PeriodTaksDOMACI_TUJ: TFloatField;
    tblSQL_PeriodTaksSTORITEV_ID: TFloatField;
    tblSQL_PeriodTaksNAZIV: TStringField;
    tblSQL_PeriodTaksKOLICINA: TFloatField;
    tblSQL_PeriodTaksZNESEK: TFloatField;
    tblSQL_PeriodTaksOBRAT_ID: TFloatField;
    tblSQL_PeriodTaksCena: TFloatField;
    tblSQL_PeriodTaksDAVEK_PROC: TFloatField;
    tblSQL_PeriodTaksOsnova: TFloatField;
    tblSQL_PeriodTaksDavek: TFloatField;
    QRBand4: TQRBand;
    QRDateTime: TQRSysData;
    QRBand2: TQRBand;
    QRDBText2: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    labelGosti: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRBand5: TQRBand;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRLabel2: TQRLabel;
    sqlTT_krit: TFDQuery;
    sqlTT_Racuni: TFDQuery;
    sqlTT_PS: TFDQuery;
    sqlTT_kritMS: TFDQuery;
    sqlTT_Racuni_old: TFDQuery;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure labelGostiPrint(sender: TObject; var Value: string);
    procedure DatumDoPrint(sender: TObject; var Value: string);
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure DatumOdPrint(sender: TObject; var Value: String);
    procedure tblSQL_PeriodTaksCalcFields(DataSet: TDataSet);

  private

  public

  end;

var
  QRPeriodTaks: TQRPeriodTaks;

  procedure TiskajPeriodTaks(Izpis : boolean);

implementation

uses
  DataObracun, DataStor_Cenik, OdjavaGlob, DataSQL, AppGlob, Global_params, 
  UnitKonvertSQL, StrFunc;

{$R *.DFM}

procedure TiskajPeriodTaks(Izpis : boolean);
var
  Stavek, Zav_str : string;
begin
  with QRPeriodTaks, dmObracun do begin
    tblSQL_PeriodTaks.Close;
//    if Prevedi_prm then
//      tblSQL_PeriodTaks.SQL.Text := KonvertSQL.Prevedi_SQL(Stavek);


    if (Prevedi_prm AND (SIT_str='EUR')) OR (Recepcija_prm='HIT') then begin
      tblSQL_PeriodTaks.SQL.Text := sqlTT_Racuni.SQL.Text;
      Stavek := sqlTT_Racuni.SQL.Text;
      Stavek := Replace(Stavek, ':KRITERIJ_replace', Kriterij_TT_prm, False);
      tblSQL_PeriodTaks.SQL.Text := Stavek;
    end
    else if MsSql then begin
      tblSQL_PeriodTaks.SQL.Text := sqlTT_kritMS.SQL.Text;
      Stavek := tblSQL_PeriodTaks.SQL.Text;
      Zav_str := IntToStr(SifraDajatve2_prm)+','+IntToStr(SifraDajatve22_prm)+','+IntToStr(SifraDajatve23_prm);
      ReplaceS(Stavek, 'ZAVAROVANJE', Zav_str);
      tblSQL_PeriodTaks.SQL.Text := Stavek;
    end
    else if TT_racuni_prm then begin
      tblSQL_PeriodTaks.SQL.Text := sqlTT_PS.SQL.Text;

      Stavek := sqlTT_PS.SQL.Text;
      Stavek := Replace(Stavek, ':KRITERIJ_replace', Kriterij_TT_prm, False);
      tblSQL_PeriodTaks.SQL.Text := Stavek;
    end
    else if Kriterij_prm then begin
      tblSQL_PeriodTaks.SQL.Text := sqlTT_krit.SQL.Text;

      Stavek := sqlTT_krit.SQL.Text;
      Stavek := Replace(Stavek, ':KRITERIJ_replace', Kriterij_TT_prm, False);
      tblSQL_PeriodTaks.SQL.Text := Stavek;
    end;


    tblSQL_PeriodTaks.ParamByName('OBRAT').AsInteger := TekociObrat;
    tblSQL_PeriodTaks.ParamByName('DATUMOD').AsDateTime := DatumOd;
    tblSQL_PeriodTaks.ParamByName('DATUMDO').AsDateTime:= DatumDo;

    if not MsSql then begin
      if ZahtevaDajatve2_prm then
        tblSQL_PeriodTaks.ParamByName('ZAVAROVANJE').AsInteger := SifraDajatve2_prm
      else
        tblSQL_PeriodTaks.ParamByName('ZAVAROVANJE').AsInteger := 0;
    end;
    tblSQL_PeriodTaks.Prepare;
    tblSQL_PeriodTaks.Open;

    if OutputBin_Izp_prm <> 0 then
      QRPeriodTaks.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);


    try
      if Izpis then
        QRPeriodTaks.Print
      else
        QRPeriodTaks.Preview;

    except
      QRPeriodTaks.QRPrinter.Free;
      QRPeriodTaks.QRPrinter := nil;
    end;
  end;
end;

procedure TQRPeriodTaks.DatumOdPrint(sender: TObject; var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQRPeriodTaks.DatumDoPrint(sender: TObject; var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;

procedure TQRPeriodTaks.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

procedure TQRPeriodTaks.labelGostiPrint(sender: TObject; var Value: string);
begin
  if Prevedi_prm then begin
    if tblSQL_PeriodTaksDOMACI_TUJ.AsInteger = 1 then
      Value := 'Strani gosti'
    else
      Value := 'Domaèi gosti';
  end
  else begin
    if tblSQL_PeriodTaksDOMACI_TUJ.AsInteger = 1 then
      Value := 'Tuji gosti'
    else
      Value := 'Domaèi gosti';
  end;
end;

procedure TQRPeriodTaks.tblSQL_PeriodTaksCalcFields(DataSet: TDataSet);
begin
  if tblSQL_PeriodTaksKOLICINA.AsFloat<>0 then
    tblSQL_PeriodTaks['Cena'] := tblSQL_PeriodTaksZNESEK.AsFloat /
                                tblSQL_PeriodTaksKOLICINA.AsFloat
  else
    tblSQL_PeriodTaks['Cena'] := 0;

//  tblSQL_PeriodTaks['Osnova'] := tblSQL_PeriodTaksZNESEK.AsFloat / (100 + tblSQL_PeriodTaksDAVEK_PROC.AsFloat) * 100;

//  tblSQL_PeriodTaks['Davek'] := tblSQL_PeriodTaksZNESEK.AsFloat - tblSQL_PeriodTaksOsnova.AsFloat;

end;

end.
