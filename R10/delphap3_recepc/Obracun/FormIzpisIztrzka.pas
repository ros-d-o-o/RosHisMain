unit FormIzpisIztrzka;

// QuickReport simple list
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, ExtCtrls, DB, quickrpt, Qrctrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TQRIztrzek = class(TForm)
    QuickReport: TQuickRep;
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QRLabel1: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    SkupajPlacila: TQRBand;
    QRShape2: TQRShape;
    QRLabel3: TQRLabel;
    DatumUraOd: TQRLabel;
    GlavaPacila: TQRBand;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRShape1: TQRShape;
    SkupajSpiska: TQRBand;
    QRShape5: TQRShape;
    NaslovSpiska: TQRBand;
    QRShape3: TQRShape;
    QRLabel5: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel13: TQRLabel;
    DatumUraDo: TQRLabel;
    QRShape4: TQRShape;
    sqlRacuni_placila: TFDQuery;
    sqlRacuni_placilaSTEVILKA: TStringField;
    sqlRacuni_placilaNAZIV: TStringField;
    sqlRacuni_placilaZNESEK: TFloatField;
    sqlRacuni_placilaNETO_ZNESEK: TFloatField;
    SubDetail_Placila: TQRSubDetail;
    NazivPlacila: TQRDBText;
    Znesek_placila: TQRDBText;
    QRExpr1: TQRExpr;
    SubDetail_Seznem: TQRSubDetail;
    NazivPlac_seznam: TQRDBText;
    SubDetail_SeznemPlacil: TQRSubDetail;
    StevilkaPlac: TQRDBText;
    Partner: TQRDBText;
    B_Znesek: TQRDBText;
    QRExpr2: TQRExpr;
    QRShape6: TQRShape;
    QRLabel14: TQRLabel;
    QRDBText1: TQRDBText;
    sqlRacuni_placilaDATUM_PLAC: TDateTimeField;
    sqlDevizna_placila: TFDQuery;
    sqlDevizna_placilaTIP_PLACILO_ID: TFloatField;
    sqlDevizna_placilaTIP_PLACILO: TStringField;
    sqlDevizna_placilaVALUTA_ID: TFloatField;
    sqlDevizna_placilaOZNAKA: TStringField;
    sqlDevizna_placilaZNESEK_DEV: TFloatField;
    sqlDevizna_placilaZNESEK_SIT: TFloatField;
    SubDetail_dev_plac: TQRSubDetail;
    Glava_dev_plac: TQRBand;
    QRLabel15: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRLabel16: TQRLabel;
    Group_dev_plac: TQRGroup;
    QRDBText7: TQRDBText;
    Skup_dev_plac_tip: TQRBand;
    SkupDevPlac_tip: TQRExpr;
    QRLabel18: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRShape8: TQRShape;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRDBText2: TQRDBText;
    QRLabel17: TQRLabel;
    QRShape7: TQRShape;
    sqlDevizna_placilaOZN_VAL: TFloatField;
    sqlRacuni_placilaOpis_zapored2: TStringField;
    sqlRacuni_placilaImeGosta2: TStringField;
    sqlRacuni_placilaSobaGosta2: TIntegerField;
    sqlRacuni_placilaRACUN_ID: TFloatField;
    sqlRacuni_placilaRACUN_ZAP: TFloatField;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRLabel19: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    sqlNeplacRac: TFDQuery;
    sqlNeplacRacRACUN_ID: TFloatField;
    sqlNeplacRacPRIJAVA_ID: TFloatField;
    sqlNeplacRacGOST_ID: TFloatField;
    sqlNeplacRacSTARI: TFloatField;
    sqlNeplacRacZNESEK: TFloatField;
    sqlNeplacRacDOLG: TFloatField;
    sqlNeplacRacSobaGosta: TIntegerField;
    sqlNeplacRacImeGosta: TStringField;
    SubDetail_NeplacRac: TQRSubDetail;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    NaslovNeplacRac: TQRBand;
    QRLabel12: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRShape9: TQRShape;
    SkupajNeplaRac: TQRBand;
    QRLabel32: TQRLabel;
    QRShape10: TQRShape;
    QRExpr3: TQRExpr;
    QRShape11: TQRShape;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRExpr4: TQRExpr;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRGroup1: TQRGroup;
    QRDBText18: TQRDBText;
    SkupajZavezanec: TQRBand;
    QRExpr5: TQRExpr;
    QRLabel36: TQRLabel;
    QRDBText19: TQRDBText;
    DokumID: TQRDBText;
    sqlRacuni_placilaDOKUMENT_ID: TStringField;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    MinR: TQRLabel;
    QRLabel39: TQRLabel;
    MaxR: TQRLabel;
    QRLabel42: TQRLabel;
    MinAvR: TQRLabel;
    QRLabel44: TQRLabel;
    MaxAvR: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    sqlRacuni_naptnina: TFDQuery;
    SubDetail_Napitnina: TQRSubDetail;
    QRDBText20: TQRDBText;
    QRDBText21: TQRDBText;
    QRDBText22: TQRDBText;
    QRDBText23: TQRDBText;
    QRDBText24: TQRDBText;
    QRDBText25: TQRDBText;
    Nalov_Napinina: TQRBand;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel46: TQRLabel;
    QRShape12: TQRShape;
    QRLabel47: TQRLabel;
    QRLabel48: TQRLabel;
    Skupaj_Napitnina: TQRBand;
    QRLabel49: TQRLabel;
    QRShape13: TQRShape;
    QRExpr6: TQRExpr;
    QRShape14: TQRShape;
    QRExpr7: TQRExpr;
    QRDBText26: TQRDBText;
    QRDBText27: TQRDBText;
    QRDBText28: TQRDBText;
    QRDBText29: TQRDBText;
    QRLabel50: TQRLabel;
    QRDBText30: TQRDBText;
    sqlRacuni_naptninaDOKUMENT: TStringField;
    sqlRacuni_naptninaRACUN: TStringField;
    sqlRacuni_naptninaIME_GOSTA: TStringField;
    sqlRacuni_naptninaSOBA: TFloatField;
    sqlRacuni_naptninaSKUPINA: TStringField;
    sqlRacuni_naptninaDATUM_RACUNA: TDateTimeField;
    sqlRacuni_naptninaZNESEK: TFloatField;
    sqlRacuni_naptninaNAPITNINA: TFloatField;
    sqlRacuni_naptninaTIP: TStringField;
    sqlRacuni_naptninaDATUM_NAPITNINA: TDateTimeField;
    sqlRacuni_naptninaVRSTA: TStringField;
    sqlRacuni_naptninaSTATUS: TStringField;
    sqlRacuni_naptninaOSEBA: TStringField;
    sqlRacuni_naptninaDATUM_OD: TDateTimeField;
    sqlRacuni_naptninaDATUM_DO: TDateTimeField;
    sqlRacuni_placila_osn: TFDQuery;
    sqlDevizna_placila_osn: TFDQuery;
    sqlNeplacRac_osn: TFDQuery;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure NazivPlac_seznamPrint(sender: TObject; var Value: string);
    procedure DatumUraOdPrint(sender: TObject; var Value: string);
    procedure DatumUraDoPrint(sender: TObject; var Value: string);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QuickReportNeedData(Sender: TObject; var MoreData: Boolean);
    procedure SubDetail_SeznemBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure Group_dev_placBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure sqlRacuni_placilaCalcFields(DataSet: TDataSet);
    procedure sqlNeplacRacCalcFields(DataSet: TDataSet);
    procedure QRLabel33Print(sender: TObject; var Value: String);
    procedure QRDBText18Print(sender: TObject; var Value: String);
    procedure Glava_dev_placBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRDBText19Print(sender: TObject; var Value: String);
    procedure SkupajPlacilaBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SubDetail_SeznemPlacilBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
    FPrvic : Boolean;
  public
    { Public declarations }
    ID_izpisa : Integer;
  end;

var
  QRIztrzek: TQRIztrzek;

implementation

uses
  DataObracun, DataSQL, Global_params, DataStor_Cenik, UnitPrevod, AppGlob, StrFunc,
  UnitListeREC, FormIztrzek;

{$R *.DFM}

procedure TQRIztrzek.Naziv_obratePrint(sender: TObject; var Value: string);
begin
  with dmObracun do
    if frmIztrzek.cbVsiVezaniObrati.Checked then
      Value := SeznamVezanihObratov(TekociObrat)
    else
      Value := NazivObrata(TekociObrat);
end;

procedure TQRIztrzek.DatumUraOdPrint(sender: TObject; var Value: string);
begin
  with dmObracun do
    Value := DateTimeToStr(DatumOd);
end;

procedure TQRIztrzek.DatumUraDoPrint(sender: TObject; var Value: string);
begin
  with dmObracun do
    Value := DateTimeToStr(DatumDo);
end;

procedure TQRIztrzek.NazivPlac_seznamPrint(sender: TObject;
  var Value: string);
begin
  Value := AnsiUpperCase(Value);
end;

procedure TQRIztrzek.SubDetail_SeznemBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Stavek : string;
begin
  with dmObracun do
    {if (tblTip_placil['METODA'] > 1) then begin}

    if ( (ID_izpisa = 1 ) AND ( (Recepcija_prm='PALACE') OR IztrzekTudiGotovina_prm OR
                                ((Recepcija_prm<>'PALACE') AND (tblTip_placil['METODA'] > 1)) ) ) OR

       ( (ID_izpisa <>1 ) AND ((ID_izpisa-2)=tblTip_placil['ZAVEZANEC']) ) then begin

      Stavek := sqlRacuni_placila_osn.SQL.Text;
      Stavek := Replace(Stavek, ':VezaniObrazi_replace', NizVezanihObratov(frmIztrzek.cbVsiVezaniObrati.Checked), False);
      sqlRacuni_placila.SQL.Text := Stavek;

      sqlRacuni_placila.Close;
      sqlRacuni_placila.ParamByName('Obrat').AsInteger := TekociObrat;
      sqlRacuni_placila.ParamByName('TipPlacilo').AsInteger := tblTip_placil['TIP_PLACILO_ID'];
      sqlRacuni_placila.ParamByName('DatumOd').AsDateTime := DatumOd;
      sqlRacuni_placila.ParamByName('DatumDo').AsDateTime:= DatumDo;
      sqlRacuni_placila.Open;

      if not (sqlRacuni_placila.Eof AND sqlRacuni_placila.Bof) then begin
        PrintBand := true;
        SubDetail_SeznemPlacil.Enabled := true;
        SkupajSpiska.Enabled := true;
        QRExpr2.Reset;
        {QRExpr3.Reset;}
      end
      else begin
        PrintBand := false;
        SubDetail_SeznemPlacil.Enabled := false;
        SkupajSpiska.Enabled := false;
      end;

    end
    else begin
      PrintBand := false;
      SubDetail_SeznemPlacil.Enabled := false;
      SkupajSpiska.Enabled := false;
    end;
end;

function JeFiskalnoPlacilo(Sif : integer) : boolean;
var
  Sif_S,Placila_S : string;
begin
  result := false;

  Sif_S := ','+IntToStr(Sif)+',';
  Placila_S := ','+PlacilaFiskalna_prm+',';

  Result := Pos(Sif_S, Placila_S) <> 0;
end;


procedure TQRIztrzek.SubDetail_SeznemPlacilBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if JeFiskalnoPlacilo(dmObracun.tblTip_placilTIP_PLACILO_ID.AsInteger) then begin
    DokumID.Left := 200;
    DokumID.Width := 95;
  end
  else begin
    DokumID.Left := 246;
    DokumID.Width := 40;
  end;
end;

procedure TQRIztrzek.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
var
  Valuta : integer;
  Stavek : string;
begin
  QRLabel42.Enabled := AvansJeRacun_prm AND Dokument_id_prm;
  MinAvR.Enabled := AvansJeRacun_prm AND Dokument_id_prm;
  QRLabel44.Enabled := AvansJeRacun_prm AND Dokument_id_prm;
  MaxAvR.Enabled := AvansJeRacun_prm AND Dokument_id_prm;

  if OutputBin_Izp_prm <> 0 then
    QuickReport.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

  FPrvic := true;

  Nalov_Napinina.Enabled := Napitnina_prm;
  SubDetail_Napitnina.Enabled := Napitnina_prm;
  Skupaj_Napitnina.Enabled := Napitnina_prm;


  if ID_izpisa > 1 then begin
    GlavaPacila.Enabled := false;
    QRGroup1.Enabled := false;
    SubDetail_Placila.Enabled := false;
    SkupajZavezanec.Enabled := false;
    SkupajPlacila.Enabled := false;

    Glava_dev_plac.Enabled := false;
    Group_dev_plac.Enabled := false;
    SubDetail_dev_plac.Enabled := false;
    Skup_dev_plac_tip.Enabled := false;

    NaslovNeplacRac.Enabled := false;
    SubDetail_NeplacRac.Enabled := false;
    SkupajNeplaRac.Enabled := false;

    Nalov_Napinina.Enabled := false;
    SubDetail_Napitnina.Enabled := false;
    Skupaj_Napitnina.Enabled := false;

    QRShape6.Enabled := false;
    QRLabel5.Enabled := false;

    if ID_izpisa = 2 then
      QRLabel1.Caption := PrevedenTekst('SPISEK RAÈUNOV')
    else
      QRLabel1.Caption := PrevedenTekst('SPISEK DOBAVNIC');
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

    Stavek := sqlDevizna_placila_osn.SQL.Text;
    Stavek := Replace(Stavek, ':VezaniObrazi_replace', NizVezanihObratov(frmIztrzek.cbVsiVezaniObrati.Checked), False);
    sqlDevizna_placila.SQL.Text := Stavek;

    sqlDevizna_placila.Close;
    sqlDevizna_placila.ParamByName('Obrat').AsInteger := TekociObrat;
    sqlDevizna_placila.ParamByName('VValuta').AsInteger := Valuta;
    sqlDevizna_placila.ParamByName('DatumOd').AsDateTime := DatumOd;
    sqlDevizna_placila.ParamByName('DatumDo').AsDateTime:= DatumDo;
    sqlDevizna_placila.Open;

    Stavek := sqlNeplacRac_osn.SQL.Text;
    Stavek := Replace(Stavek, ':VezaniObrazi_replace', NizVezanihObratov(frmIztrzek.cbVsiVezaniObrati.Checked), False);
    sqlNeplacRac.SQL.Text := Stavek;

    sqlNeplacRac.Close;
    sqlNeplacRac.ParamByName('Obrat').AsInteger := TekociObrat;
    sqlNeplacRac.ParamByName('OdDat').AsDateTime := DatumOd;
    sqlNeplacRac.ParamByName('DoDat').AsDateTime:= DatumDo;
    sqlNeplacRac.Open;

    if Napitnina_prm  then begin
      sqlRacuni_naptnina.Close;
      sqlRacuni_naptnina.ParamByName('Obrat').AsInteger := TekociObrat;
      sqlRacuni_naptnina.ParamByName('DatumOd').AsDateTime := DatumOd;
      sqlRacuni_naptnina.ParamByName('DatumDo').AsDateTime:= DatumDo;
      sqlRacuni_naptnina.Open;
    end;


    tblTip_placil.Close;

    if OmejitevPlacilIztrzek_prm then
      tblTip_placil.SQL.Text := 'select * from PLACILO where TIP_PLACILO_ID in (' + OmejitevPlacil_prm + ') order by TIP_PLACILO_ID';

    tblTip_placil.Open;

  end;

  if Dokument_id_prm then begin
    DokumID.Enabled := true;
    QRLabel37.Enabled := true;
    {Racun.Left := 38;}
  end
  else begin
    DokumID.Enabled := false;
    QRLabel37.Enabled := false;
    {Racun.Left := 24;}
  end;

end;

procedure TQRIztrzek.QuickReportNeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  MoreData := FPrvic;
  FPrvic := False;
end;

procedure TQRIztrzek.Group_dev_placBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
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

procedure TQRIztrzek.sqlRacuni_placilaCalcFields(DataSet: TDataSet);
var
  Prijava: Integer;
  Gost : Double;
begin
  case sqlRacuni_placilaRACUN_ZAP.AsInteger of
    0 :  sqlRacuni_placila['Opis_zapored'] := Koncni_str
    else sqlRacuni_placila['Opis_zapored'] := IntToStr(sqlRacuni_placila['RACUN_ZAP']) + Vmesni_str;
  end;

  sqlRacuni_placila['ImeGosta'] := '';
  sqlRacuni_placila['SobaGosta'] := 0;

  try
    dmSQL.Query('select DOKUMENT_ID,PRIJAVA_ID,GOST_ID,NAZIV_GOST from RACUNI '+
                 'where RACUN_ID='+IntToStr(sqlRacuni_placilaRACUN_ID.AsInteger)+
                  ' AND RACUN_ZAP='+IntToStr(sqlRacuni_placilaRACUN_ZAP.AsInteger), 'dbRecepc');
    if not dmSQL.Prazno then begin
      sqlRacuni_placila['DOKUMENT_ID'] := dmSQL.SQL.FieldByName('DOKUMENT_ID').AsString;
      Prijava := dmSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger;
      Gost    := dmSQL.SQL.FieldByName('GOST_ID').AsFloat;
      if Gost <> 0 then
        sqlRacuni_placila['ImeGosta'] := NazivGosta(Gost)
      else
        sqlRacuni_placila['ImeGosta'] := dmSQL.SQL.FieldByName('NAZIV_GOST').AsString;

      sqlRacuni_placila['SobaGosta'] := StevilkaSobeGosta(Prijava);
    end;
  except
  end;
end;

procedure TQRIztrzek.sqlNeplacRacCalcFields(DataSet: TDataSet);
begin
  sqlNeplacRac['ImeGosta'] := NazivGosta(sqlNeplacRacGOST_ID.AsFloat);
  sqlNeplacRac['SobaGosta'] := StevilkaSobeGosta(sqlNeplacRacPRIJAVA_ID.AsInteger);
end;

procedure TQRIztrzek.QRLabel33Print(sender: TObject; var Value: String);
begin
  Value := FormatFloat('##,###,##0.00', QRExpr4.Value.dblResult - QRExpr3.Value.dblResult);
end;

procedure TQRIztrzek.QRDBText18Print(sender: TObject; var Value: String);
begin
  if Prevedi_prm then begin
    if dmObracun.SqlIztrzekZAVEZANEC.AsInteger = 0 then
      Value := PrevedenTekst('RAÈUNI')
    else if  dmObracun.SqlIztrzekZAVEZANEC.AsInteger = 1 then
      Value := PrevedenTekst('DOSTAVNICE')
    else if  dmObracun.SqlIztrzekZAVEZANEC.AsInteger div 10 = 1 then
      Value := PrevedenTekst('* PREJEMEK - PREJETI')
    else if  dmObracun.SqlIztrzekZAVEZANEC.AsInteger div 10 = 2 then
      Value := PrevedenTekst('PREJEMEK - KORIŠTENI')
    else if  dmObracun.SqlIztrzekZAVEZANEC.AsInteger div 10 = 3 then
      Value := PrevedenTekst('PREJEMEK - PREJETI IN KORIŠTENI')
    else
      Value := PrevedenTekst('INTERNO PLAÈILO');
  end
  else if (Recepcija_prm = 'HIT') then begin
    if dmObracun.SqlIztrzekZAVEZANEC.AsInteger = 0 then
      Value := PrevedenTekst('RAÈUNI')
    else if  dmObracun.SqlIztrzekZAVEZANEC.AsInteger = 1 then
      Value := PrevedenTekst('DOBAVNICE')
    else if  dmObracun.SqlIztrzekZAVEZANEC.AsInteger div 10 = 1 then
      Value := PrevedenTekst('* REZERVACIJE - PREJETO')
    else if  dmObracun.SqlIztrzekZAVEZANEC.AsInteger div 10 = 2 then
      Value := PrevedenTekst('REZERVACIJE - KORIŠÈENO')
    else if  dmObracun.SqlIztrzekZAVEZANEC.AsInteger div 10 = 3 then
      Value := PrevedenTekst('REZERVACIJE - PREJETO IN KORIŠÈENO')
    else
      Value := PrevedenTekst('INTERNO PLAÈILO');
  end
  else begin
    if dmObracun.SqlIztrzekZAVEZANEC.AsInteger = 0 then
      Value := PrevedenTekst('RAÈUNI')
    else if  dmObracun.SqlIztrzekZAVEZANEC.AsInteger = 1 then
      Value := PrevedenTekst('DOBAVNICE')
    else if  dmObracun.SqlIztrzekZAVEZANEC.AsInteger div 10 = 1 then
      Value := PrevedenTekst('* PREJEMEK - PREJETI')
    else if  dmObracun.SqlIztrzekZAVEZANEC.AsInteger div 10 = 2 then
      Value := PrevedenTekst('PREJEMEK - KORIŠÈENI')
    else if  dmObracun.SqlIztrzekZAVEZANEC.AsInteger div 10 = 3 then
      Value := PrevedenTekst('PREJEMEK - PREJETI IN KORIŠÈENI')
    else
      Value := PrevedenTekst('INTERNO PLAÈILO');
  end;
end;

procedure TQRIztrzek.Glava_dev_placBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := not ((sqlDevizna_placilaOZN_VAL.AsInteger = 999) OR
                    (sqlDevizna_placila.EOF AND sqlDevizna_placila.BOF));
end;

procedure TQRIztrzek.QRDBText19Print(sender: TObject; var Value: String);
begin
  if (dmObracun.SqlIztrzekZAVEZANEC.AsInteger < 10) OR (Value = SIT_str) then
    Value := '';
end;

// Igor 18.07.2013 >>
procedure TQRIztrzek.SkupajPlacilaBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Min_R,Max_R : LongInt;
  Min_AvR,Max_AvR : string;
begin
  Min_R := 0;
  Max_R := 0;
  Min_AvR := '';
  Max_AvR := '';

  with dmObracun do begin

    if Dokument_id_prm then begin
      try
        if MsSQL then
          dmSQL.Query('select Min(RIGHT(REPLICATE('' '', 9) + DOKUMENT_ID, 9)) as MinRac, Max(RIGHT(REPLICATE('' '', 9) + DOKUMENT_ID, 9)) as MaxRac  from RACUNI '+
                      'where RACUNI.OBRAT_ID = '+IntToStr(TekociObrat)+
                       ' and RACUNI.DATUM_RACUNA >= '+FormatSQLDateTime(DatumOd)+
                       ' and RACUNI.DATUM_RACUNA <= '+FormatSQLDateTime(DatumDo)+
                       ' and RACUNI.VRSTA = 0 '+
                       ' and RACUNI.STATUS between 1 and 2 ', 'dbRecepc')
        else
          dmSQL.Query('select Min(LPAD(DOKUMENT_ID,9)) as MinRac, Max(LPAD(DOKUMENT_ID,9)) as MaxRac from RACUNI '+
                      'where RACUNI.OBRAT_ID = '+IntToStr(TekociObrat)+
                       ' and RACUNI.DATUM_RACUNA >= '+FormatSQLDateTime(DatumOd)+
                       ' and RACUNI.DATUM_RACUNA <= '+FormatSQLDateTime(DatumDo)+
                       ' and RACUNI.VRSTA = 0 '+
                       ' and RACUNI.STATUS between 1 and 2 ', 'dbRecepc');

        if not dmSQL.Prazno then begin
          Min_R := dmSQL.SQL.FieldByName('MinRac').AsInteger;
          Max_R := dmSQL.SQL.FieldByName('MaxRac').AsInteger;
        end;
      except
      end;

      if AvansJeRacun_prm then begin
        try
          dmSQL.Query('select Min(LPAD(DOKUMENT_ID,9)) as MinRac, Max(LPAD(DOKUMENT_ID,9)) as MaxRac  from RACUNI '+
                      'where RACUNI.OBRAT_ID = '+IntToStr(TekociObrat)+
                       ' and RACUNI.DATUM_RACUNA >= '+FormatSQLDateTime(DatumOd)+
                       ' and RACUNI.DATUM_RACUNA <= '+FormatSQLDateTime(DatumDo)+
                       ' and RACUNI.VRSTA = 1 '+
                       ' and RACUNI.STATUS between 1 and 2 ', 'dbRecepc');

          if not dmSQL.Prazno then begin
            Min_AvR := dmSQL.SQL.FieldByName('MinRac').AsString;
            Max_AvR := dmSQL.SQL.FieldByName('MaxRac').AsString;
          end;
        except
        end;
      end;

    end
    else begin
      try
        dmSQL.Query('select Min(RACUN_ID) as MinRac, Max(RACUN_ID) as MaxRac from RACUNI '+
                    'where RACUNI.OBRAT_ID = '+IntToStr(TekociObrat)+
                     ' and RACUNI.DATUM_RACUNA >= '+FormatSQLDateTime(DatumOd)+
                     ' and RACUNI.DATUM_RACUNA <= '+FormatSQLDateTime(DatumDo)+
                     ' and RACUNI.VRSTA = 0 '+
                     ' and RACUNI.STATUS between 1 and 2 ', 'dbRecepc');

        if not dmSQL.Prazno then begin
          Min_R := dmSQL.SQL.FieldByName('MinRac').AsInteger;
          Max_R := dmSQL.SQL.FieldByName('MaxRac').AsInteger;
        end;

      except
      end;
    end;

    MinR.Caption := IntToStr(Min_R);
    MaxR.Caption := IntToStr(Max_R);
    if AvansJeRacun_prm AND Dokument_id_prm then begin
      MinAvR.Caption := Trim(Min_AvR);
      MaxAvR.Caption := Trim(Max_AvR);
    end;
  end;
end;
// Igor 18.07.2013 >>

end.
