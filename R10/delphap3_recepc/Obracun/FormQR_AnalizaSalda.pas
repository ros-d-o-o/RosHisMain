{ QuickReport list template }

unit FormQR_AnalizaSalda;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Qrctrls, quickrpt, DB, ExtCtrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TQR_AnalizaSalda = class(TQuickRep)
    DetailBand1: TQRBand;
    PageFooterBand1: TQRBand;
    PageHeaderBand1: TQRBand;
    QRDateTime: TQRSysData;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    QRShape1: TQRShape;
    QRLabel3: TQRLabel;
    QRDatum_od: TQRLabel;
    sqlPeriodReal: TFDQuery;
    QRBand1: TQRBand;
    QRShape3: TQRShape;
    QRLabel7: TQRLabel;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    Sk_stor: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    sqlAS_obrat: TFDQuery;
    sqlAS_vsi: TFDQuery;
    sqlPeriodRealKRITERIJ_ID: TFloatField;
    sqlPeriodRealNAZIV: TStringField;
    sqlPeriodRealKOLICINA: TFloatField;
    sqlPeriodRealZNESEK: TFloatField;
    sqlPeriodRealCena: TFloatField;
    sqlPeriodRealOsnova: TFloatField;
    sqlPeriodRealDavek: TFloatField;
    sqlAS_kat: TFDQuery;
    sqlPeriodRealKATEGORIJA_ID: TFloatField;
    grpKategorija: TQRGroup;
    skupKategorija: TQRBand;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRLabel6: TQRLabel;
    QRLabel13: TQRLabel;
    sqlAS_dnev_obrat: TFDQuery;
    QRLabel8: TQRLabel;
    QRDatumOd: TQRLabel;
    QRLabel10: TQRLabel;
    QRDatumDo: TQRLabel;
    sqlPeriodRealDAVEK_PROC: TFloatField;
    QRDBText11: TQRDBText;
    QRLabel22: TQRLabel;
    sqlAS_dnev_vsi: TFDQuery;
    sqlAS_dnev_kat: TFDQuery;
    sqlPeriodRealSTR_MESTO_ID: TFloatField;
    sqlPeriodRealKONTO_ID: TStringField;
    sqlAS_MS: TFDQuery;
    sqlAS_O: TFDQuery;
    sqlAS_A: TFDQuery;
    sqlAS_K: TFDQuery;
    sqlAS__MS: TFDQuery;
    sqlAS_Stor: TFDQuery;
    sqlAS_Stor__MS: TFDQuery;
    sqlASeur_obrat: TFDQuery;
    sqlASeur_vsi: TFDQuery;
    sqlASeur_kat: TFDQuery;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    sqlAS__MS_SINT: TFDQuery;
    sqlAS_Stor__MS_SINT: TFDQuery;
    procedure QRDatum_odPrint(sender: TObject; var Value: String);
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
    procedure sqlPeriodRealCalcFields(DataSet: TDataSet);
    procedure QRLabel13Print(sender: TObject; var Value: String);
    procedure QRDatumOdPrint(sender: TObject; var Value: String);
    procedure QRDatumDoPrint(sender: TObject; var Value: String);
  private
    { Private declarations }
    ID_oper,Vsi_Da_oper : byte;
    procedure PripraviPodatke;
  public
    { Public declarations }
  end;

var
  QR_AnalizaSalda: TQR_AnalizaSalda;

  procedure TiskajAnalizoSalda(ID, Vsi_Da : byte);
  procedure IzvoziAnalizoSalda(ID, Vsi_Da : byte);


implementation

uses
  DataObracun, UnitKonvertSQL, StrFunc, AppGlob, Global_params, AsciiStandard, 
  OdjavaGlob, DataStor_Cenik;

{$R *.DFM}



procedure IzvoziAnalizoSalda(ID, Vsi_Da : byte);
var
  ImeDat : string;
begin
  with QR_AnalizaSalda,dmObracun do begin

    ID_oper := ID;
    Vsi_Da_oper := Vsi_Da;

    PripraviPodatke;

    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'ANALIZA_SALDA', ImeDat) then begin
        SaveToAscii(sqlPeriodReal,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(sqlPeriodReal,PotGosti_prm+'ANALIZA_SALDA.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

    sqlPeriodReal.Close;
  end;
end;


procedure TiskajAnalizoSalda(ID, Vsi_Da : byte);
begin
  with QR_AnalizaSalda,dmObracun do begin

    ID_oper := ID;
    Vsi_Da_oper := Vsi_Da;

    PripraviPodatke;

//    grpKategorija.Enabled := ID_oper<>4;//(ID_oper=3) OR (not SaldoNaDan_prm);
//    skupKategorija.Enabled := ID_oper<>4;//(ID_oper=3) OR (not SaldoNaDan_prm);

    if grpKategorija.Enabled then begin
      if ID_oper=3 then
        grpKategorija.Expression := 'sqlPeriodReal.KATEGORIJA_ID'
      else if ID_oper=4 then
        grpKategorija.Expression := 'sqlPeriodReal.KATEGORIJA_ID'
      else if SaldoNaDan_prm then
        grpKategorija.Expression := 'Str(sqlPeriodReal.STR_MESTO_ID) + sqlPeriodReal.KONTO_ID'
      else
        grpKategorija.Expression := 'Str(sqlPeriodReal.STR_MESTO_ID) + sqlPeriodReal.KONTO_ID';
    end;

    if OutputBin_Izp_prm <> 0 then
      QR_AnalizaSalda.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_AnalizaSalda.PripraviPodatke;
var
  Stavek : string;
  D_Od,D_Do : TDateTime;
begin
  with dmObracun do begin
    if ZacetniDatum_prm=-1 then begin
      D_Od := DatumOd;
      D_Do := DatumDo;

      QRLabel3.Enabled := false;
      QRDatum_od.Enabled := false;

      QRLabel8.Enabled := true;
      QRDatumOd.Enabled := true;
      QRLabel10.Enabled := true;
      QRDatumDo.Enabled := true;
    end
    else begin
      D_Od := ZacetniDatum_prm;
      D_Do := DatumObracuna;

      QRLabel3.Enabled := true;
      QRDatum_od.Enabled := true;

      QRLabel8.Enabled := false;
      QRDatumOd.Enabled := false;
      QRLabel10.Enabled := false;
      QRDatumDo.Enabled := false;
    end;




{ preraèun v EUR
.....
       sum(decode(sign(to_char(SINT_STORITVE.DATUM,'yyyy')-2007),
	          -1, SINT_STORITVE.ZNESEK / 239.64,
			      SINT_STORITVE.ZNESEK)) as Znesek_K,
.....
       sum(decode(sign(to_char(PLACANE_STOR.DATUM,'yyyy')-2007),
	          -1, PLACANE_STOR.ZNESEK / 239.64,
			      PLACANE_STOR.ZNESEK)) as Znesek_P

}

    if MsSql then begin
      {sqlPeriodReal.SQL.Text := sqlAS_MS.SQL.Text;}
      if Vsi_Da_oper = 9 then begin// ANALIZA_SALDA_SINT
        if ID_oper=4 then
          sqlPeriodReal.SQL.Text := sqlAS_Stor__MS_SINT.SQL.Text
        else
          sqlPeriodReal.SQL.Text := sqlAS__MS_SINT.SQL.Text;
      end
      else begin
        if ID_oper=4 then
          sqlPeriodReal.SQL.Text := sqlAS_Stor__MS.SQL.Text
        else
          sqlPeriodReal.SQL.Text := sqlAS__MS.SQL.Text;
      end;

      sqlPeriodReal.Close;
      if ID_oper in [1,3,4] then
        sqlPeriodReal.ParamByName('Obrat').AsInteger := TekociObrat;
      {sqlPeriodReal.ParamByName('Tec_prm').AsInteger := 3;}
      sqlPeriodReal.ParamByName('DoDat').AsDateTime:= D_Do;
      if Vsi_Da_oper = 1 then { samo promet DA --> <> 'N' }
        sqlPeriodReal.ParamByName('DaNe').AsString := 'N'
      else              { ves promet DA --> <> 'X' }
        sqlPeriodReal.ParamByName('DaNe').AsString := 'X';
      sqlPeriodReal.Prepare;
      sqlPeriodReal.Open;
    end
    else if SaldoNaDan_prm then begin
      {if ID_oper=2 then
        sqlPeriodReal.SQL.Text := sqlAS_dnev_vsi.SQL.Text
      else if ID_oper=3 then
        sqlPeriodReal.SQL.Text := sqlAS_dnev_kat.SQL.Text
      else
        sqlPeriodReal.SQL.Text := sqlAS_dnev_obrat.SQL.Text;}

      if ID_oper=2 then
        sqlPeriodReal.SQL.Text := sqlAS_A.SQL.Text
      else if ID_oper=3 then
        sqlPeriodReal.SQL.Text := sqlAS_K.SQL.Text
      else if ID_oper=4 then
        sqlPeriodReal.SQL.Text := sqlAS_Stor.SQL.Text
      else
        sqlPeriodReal.SQL.Text := sqlAS_O.SQL.Text;


      sqlPeriodReal.Close;
      if ID_oper in [1,3,4] then
        sqlPeriodReal.ParamByName('Obrat').AsInteger := TekociObrat;
      {sqlPeriodReal.ParamByName('Tec_prm').AsInteger := 3;}
      sqlPeriodReal.ParamByName('DoDat').AsDateTime:= D_Do;
      if Vsi_Da_oper = 1 then { samo promet DA --> <> 'N' }
        sqlPeriodReal.ParamByName('DaNe').AsString := 'N'
      else              { ves promet DA --> <> 'X' }
        sqlPeriodReal.ParamByName('DaNe').AsString := 'X';
      sqlPeriodReal.Prepare;
      sqlPeriodReal.Open;
    end
    else begin
      if PrenosEuro_prm AND (D_Od < EuroDatum_prm) AND (D_Do >= EuroDatum_prm) then begin
        if ID_oper=2 then
          sqlPeriodReal.SQL.Text := sqlASeur_vsi.SQL.Text
        else if ID_oper=3 then
          sqlPeriodReal.SQL.Text := sqlASeur_kat.SQL.Text
        else
          sqlPeriodReal.SQL.Text := sqlASeur_obrat.SQL.Text;
      end
      else begin
        if ID_oper=2 then
          sqlPeriodReal.SQL.Text := sqlAS_vsi.SQL.Text
        else if ID_oper=3 then
          sqlPeriodReal.SQL.Text := sqlAS_kat.SQL.Text
        else
          sqlPeriodReal.SQL.Text := sqlAS_obrat.SQL.Text;
      end;

      sqlPeriodReal.Close;
      if ID_oper=1 then
        sqlPeriodReal.ParamByName('Obrat').AsInteger := TekociObrat;
      sqlPeriodReal.ParamByName('OdDat').AsDateTime:= D_Od;
      sqlPeriodReal.ParamByName('DoDat').AsDateTime:= D_Do;
      if Vsi_Da_oper = 1 then { samo promet DA --> <> 'N' }
        sqlPeriodReal.ParamByName('DaNe').AsString := 'N'
      else              { ves promet DA --> <> 'X' }
        sqlPeriodReal.ParamByName('DaNe').AsString := 'X';

      sqlPeriodReal.Prepare;
      sqlPeriodReal.Open;
    end;
  end;
end;

procedure TQR_AnalizaSalda.QRDatum_odPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumObracuna);
end;

procedure TQR_AnalizaSalda.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    if ID_oper<>1 then
      Value := NazivObrata(OceObrat)
    else
      Value := NazivObrata(TekociObrat);
end;

procedure TQR_AnalizaSalda.sqlPeriodRealCalcFields(DataSet: TDataSet);
begin
  if sqlPeriodRealKOLICINA.AsFloat<>0 then
    sqlPeriodReal['Cena'] := sqlPeriodRealZNESEK.AsFloat /
                             sqlPeriodRealKOLICINA.AsFloat
  else
    sqlPeriodReal['Cena'] := 0;

  sqlPeriodReal['Osnova'] := sqlPeriodRealZNESEK.AsFloat / (100 + sqlPeriodRealDAVEK_PROC.AsFloat) * 100;

  sqlPeriodReal['Davek'] := sqlPeriodRealZNESEK.AsFloat - sqlPeriodRealOsnova.AsFloat;
end;

procedure TQR_AnalizaSalda.QRLabel13Print(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    if ID_oper=3 then
      Value := NazivKategorije(sqlPeriodRealKATEGORIJA_ID.AsInteger)
    else if ID_oper=4 then
      Value := NazivVrsteStoritve(sqlPeriodRealKATEGORIJA_ID.AsInteger)
    else if SaldoNaDan_prm then
      Value := IntToStr(sqlPeriodRealSTR_MESTO_ID.AsInteger) + ' - ' + sqlPeriodRealKONTO_ID.AsString
    else
      Value := IntToStr(sqlPeriodRealSTR_MESTO_ID.AsInteger) + ' - ' + sqlPeriodRealKONTO_ID.AsString;
end;

procedure TQR_AnalizaSalda.QRDatumOdPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumOd);
end;

procedure TQR_AnalizaSalda.QRDatumDoPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(DatumDo);
end;


end.

