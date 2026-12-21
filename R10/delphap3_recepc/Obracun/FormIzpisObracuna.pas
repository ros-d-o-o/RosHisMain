unit FormIzpisObracuna;

// QuickReport simple list 
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, ExtCtrls, quickrpt, Qrctrls, Db, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;

type
  TQRDnevniObrac = class(TForm)
    QuickReport: TQuickRep;
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRShape1: TQRShape;
    NogaVrste: TQRBand;
    NetoPromet: TQRBand;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    GlavaPlacil: TQRBand;
    QRLabel8: TQRLabel;
    NogaPlacil: TQRBand;
    QRLabel13: TQRLabel;
    KoncniSaldo: TQRDBText;
    QRShape3: TQRShape;
    QRShape5: TQRShape;
    Glava_popust: TQRBand;
    QRLabel14: TQRLabel;
    Noga_popust: TQRBand;
    QRLabel15: TQRLabel;
    QRLabel11: TQRLabel;
    ZacetniSaldo: TQRDBText;
    QRShape2: TQRShape;
    QRLabel12: TQRLabel;
    GlavaPrijav: TQRBand;
    QRLabel16: TQRLabel;
    NogaPrijav: TQRBand;
    QRLabel17: TQRLabel;
    GlavaStatist: TQRBand;
    QRLabel18: TQRLabel;
    NogaStatist: TQRBand;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel3: TQRLabel;
    Naziv_obrate: TQRLabel;
    sqlStoritve_obr: TFDQuery;
    sqlStoritve_obrDOMACI_TUJ: TFloatField;
    sqlStoritve_obrVRSTA_STORITVE: TFloatField;
    sqlStoritve_obrSTORITEV_ID: TFloatField;
    sqlStoritve_obrNAZIV: TStringField;
    sqlStoritve_obrKOLICINA: TFloatField;
    sqlStoritve_obrCENA: TFloatField;
    sqlStoritve_obrZNESEK: TFloatField;
    SubDetail_Storitve: TQRSubDetail;
    NazivStoritve: TQRDBText;
    Kolicina: TQRDBText;
    Cena: TQRDBText;
    Znesek: TQRDBText;
    Group_storitve: TQRGroup;
    OpisVrste: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    ZnesekStoritev: TQRExpr;
    SubDetail_Popusti: TQRSubDetail;
    NazivPopusta: TQRDBText;
    ZnestekPopust: TQRDBText;
    ZnesekPopustov: TQRExpr;
    SubDetail_Placila: TQRSubDetail;
    NazivPlacila: TQRDBText;
    ZnesekPlac: TQRDBText;
    ZnesekPlacil: TQRExpr;
    SubDetail_Prijave: TQRSubDetail;
    SobaGosta: TQRDBText;
    Prijava: TQRDBText;
    Koristi: TQRDBText;
    Placa: TQRDBText;
    Popust: TQRDBText;
    Dolg: TQRDBText;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    sqlStatistika_obr: TFDQuery;
    sqlStatistika_obrDRZAVA_ID: TFloatField;
    sqlStatistika_obrOZNAKA: TStringField;
    sqlStatistika_obrNAZIV: TStringField;
    sqlStatistika_obrSTEV_PRIJAV: TFloatField;
    sqlStatistika_obrSTEV_NOCITEV: TFloatField;
    SubDetail_Statist: TQRSubDetail;
    Drzava_id: TQRDBText;
    StevPrijav: TQRDBText;
    StevNocitev: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    BrutoZnesek: TQRLabel;
    Prijavljen: TQRDBText;
    sqlStornoRacuni: TFDQuery;
    sqlStornoRacuniRACUN_ID: TFloatField;
    sqlStornoRacuniRACUN_ZAP: TFloatField;
    sqlStornoRacuniZNESEK_RACUNA: TFloatField;
    sqlStornoRacuniNAZIV: TStringField;
    sqlStornoRacuniPRIJAVA_ID: TFloatField;
    sqlStornoRacuniOpis_zapored: TStringField;
    sqlStornoRacuniStevilkaSobe: TIntegerField;
    SubDetail_StornoRacuni: TQRSubDetail;
    Racun: TQRDBText;
    Zapored: TQRDBText;
    Gost: TQRDBText;
    Soba: TQRDBText;
    QRDBText3: TQRDBText;
    GlavaStornoRacuni: TQRBand;
    QRLabel10: TQRLabel;
    NogaStornoRacuni: TQRBand;
    QRLabel22: TQRLabel;
    QRExpr10: TQRExpr;
    QRLabel23: TQRLabel;
    MinR: TQRLabel;
    QRLabel24: TQRLabel;
    MaxR: TQRLabel;
    QRLabel9: TQRLabel;
    sqlObracun: TFDQuery;
    sqlObracunDATUM: TDateTimeField;
    sqlObracunDATUM_URA_OD: TDateTimeField;
    sqlObracunDATUM_URA_DO: TDateTimeField;
    sqlObracunZACETNI_SALDO: TFloatField;
    sqlObracunKONCNI_SALDO: TFloatField;
    sqlSint_placila: TFDQuery;
    sqlSint_placilaNAZIVPLACILA: TStringField;
    sqlSint_placilaZNESEK: TFloatField;
    sqlSint_popusti: TFDQuery;
    sqlSint_popustiNAZIVPOPUSTA: TStringField;
    sqlSint_popustiZNESEK: TFloatField;
    sqlSint_prijave: TFDQuery;
    sqlSint_prijavePROSTOR_ID: TFloatField;
    sqlSint_prijavePRIJAVA_ID: TFloatField;
    sqlSint_prijavePRIJAVLJEN: TStringField;
    sqlSint_prijaveNAZIV: TStringField;
    sqlSint_prijaveKORISTI: TFloatField;
    sqlSint_prijavePLACA: TFloatField;
    sqlSint_prijavePOPUST: TFloatField;
    sqlSint_prijaveDOLG: TFloatField;
    QRDBText4: TQRDBText;
    QRLabel42: TQRLabel;
    MinAvR: TQRLabel;
    QRLabel44: TQRLabel;
    MaxAvR: TQRLabel;
    sqlSint_prijaveDAT_ODH: TDateTimeField;
    QRDBText5: TQRDBText;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure QRLabel21Print(sender: TObject; var Value: string);
    procedure OpisVrstePrint(sender: TObject; var Value: string);
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure QuickReportNeedData(Sender: TObject; var MoreData: Boolean);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure ZnesekStoritevPrint(sender: TObject; var Value: String);
    procedure ZnesekPopustovPrint(sender: TObject; var Value: String);
    procedure BrutoZnesekPrint(sender: TObject; var Value: string);
    procedure ZnesekPlacilPrint(sender: TObject; var Value: String);
    procedure PrijavljenPrint(sender: TObject; var Value: String);
    procedure sqlStornoRacuniCalcFields(DataSet: TDataSet);
    procedure NogaPlacilBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure SubDetail_PrijaveBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure Noga_popustBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
    FPrvic : Boolean;
    SkupajStoritev,SkupajPopusti : Double;
  public
    { Public declarations }
    AnalitikaPrijav : boolean;
  end;

var
  QRDnevniObrac: TQRDnevniObrac;

implementation

uses
  DataObracun, DataStor_Cenik, OdjavaGlob, DataSQL, AppGlob, Global_params, 
  UnitPrevod;

{$R *.DFM}

procedure TQRDnevniObrac.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  QRLabel42.Enabled := AvansJeRacun_prm AND Dokument_id_prm;
  MinAvR.Enabled := AvansJeRacun_prm AND Dokument_id_prm;
  QRLabel44.Enabled := AvansJeRacun_prm AND Dokument_id_prm;
  MaxAvR.Enabled := AvansJeRacun_prm AND Dokument_id_prm;


  FPrvic := true;
  SkupajStoritev := 0;
  SkupajPopusti := 0;

  with dmObracun do begin
    sqlObracun.Close;
    sqlObracun.ParamByName('Obrat').AsInteger := TekociObrat;
    sqlObracun.ParamByName('Datum').AsDateTime := DatumObracuna;
    sqlObracun.Open;

    sqlStoritve_obr.Close;
    sqlStoritve_obr.ParamByName('Obrat').AsInteger := TekociObrat;
    sqlStoritve_obr.ParamByName('Datum').AsDateTime := DatumObracuna;
    sqlStoritve_obr.Open;

    sqlSint_placila.Close;
    sqlSint_placila.ParamByName('Obrat').AsInteger := TekociObrat;
    sqlSint_placila.ParamByName('Datum').AsDateTime := DatumObracuna;
    sqlSint_placila.Open;

    sqlSint_popusti.Close;
    sqlSint_popusti.ParamByName('Obrat').AsInteger := TekociObrat;
    sqlSint_popusti.ParamByName('Datum').AsDateTime := DatumObracuna;
    sqlSint_popusti.Open;

    sqlSint_prijave.Close;
    sqlSint_prijave.ParamByName('Obrat').AsInteger := TekociObrat;
    sqlSint_prijave.ParamByName('Datum').AsDateTime := DatumObracuna;
    sqlSint_prijave.Open;

    sqlStatistika_obr.Close;
    sqlStatistika_obr.ParamByName('Obrat').AsInteger := TekociObrat;
    sqlStatistika_obr.ParamByName('Datum').AsDateTime := DatumObracuna;
    sqlStatistika_obr.Open;


    sqlStornoRacuni.Close;
    sqlStornoRacuni.ParamByName('Obrat').AsInteger := TekociObrat;
    sqlStornoRacuni.ParamByName('DatumOd').AsDateTime := DatumOd;
    sqlStornoRacuni.ParamByName('DatumDo').AsDateTime:= DatumDo;
    sqlStornoRacuni.Open;
  end;
end;

procedure TQRDnevniObrac.QuickReportNeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  MoreData := FPrvic;
  FPrvic := False;
end;

procedure TQRDnevniObrac.QRLabel21Print(sender: TObject; var Value: string);
begin
  with dmObracun do
    Value := DateToStr(DatumObracuna);
end;

procedure TQRDnevniObrac.OpisVrstePrint(sender: TObject; var Value: string);
begin
  with dmObracun do begin
    Value := NazivVrsteStoritve(sqlStoritve_obrVRSTA_STORITVE.AsInteger);
    if sqlStoritve_obrDOMACI_TUJ.Value = 0 then
      Value := Value + PrevedenTekst('  -  domaèi gosti')
    else
      Value := Value + PrevedenTekst('  -  tuji gosti');
  end;
end;

procedure TQRDnevniObrac.ZnesekStoritevPrint(sender: TObject;
  var Value: String);
var
  Code : Integer;
  ValStr : string;
begin
  ValStr := Unformat(Value);
  Val(ValStr, SkupajStoritev, Code);
  if Code <> 0 then begin
    Value := '0,00';
    SkupajStoritev := 0;
  end;
end;

procedure TQRDnevniObrac.ZnesekPopustovPrint(sender: TObject;
  var Value: String);
var
  Code : Integer;
  ValStr : string;
begin
  ValStr := Unformat(Value);
  Val(ValStr, SkupajPopusti, Code);
  if Code <> 0 then begin
    Value := '0,00';
    SkupajPopusti := 0;
  end;
end;

procedure TQRDnevniObrac.ZnesekPlacilPrint(sender: TObject;
  var Value: String);
var
  Code : Integer;
  ValStr : string;
  Plac : Double;
begin
  ValStr := Unformat(Value);
  Val(ValStr, Plac, Code);
  if Code <> 0 then
    Value := '0,00';
end;

procedure TQRDnevniObrac.BrutoZnesekPrint(sender: TObject; var Value: string);
begin
  with dmObracun do
    Value := FormatFloat('##,###,##0.00', (sqlObracunZACETNI_SALDO.AsFloat +
                                           SkupajStoritev - SkupajPopusti));
    {TQREvResult record structure - see QRPRNTR.PAS}
end;

procedure TQRDnevniObrac.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

procedure TQRDnevniObrac.PrijavljenPrint(sender: TObject;
  var Value: String);
begin
  if Value='D' then
    Value := '';
end;

procedure TQRDnevniObrac.sqlStornoRacuniCalcFields(DataSet: TDataSet);
begin
  case sqlStornoRacuniRACUN_ZAP.AsInteger of
    0 :  sqlStornoRacuni['Opis_zapored'] := Koncni_str
    else sqlStornoRacuni['Opis_zapored'] := IntToStr(sqlStornoRacuni['RACUN_ZAP']) + Vmesni_str;
  end;

  if sqlStornoRacuni['PRIJAVA_ID'] <> NULL then
    sqlStornoRacuni['StevilkaSobe'] := StevilkaSobeGosta(sqlStornoRacuni['PRIJAVA_ID']);
end;

procedure TQRDnevniObrac.Noga_popustBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
    if (Recepcija_prm='KRKA_ZDR') OR (SkrijSaldo_prm) then begin
      QRLabel11.Enabled := false;
      ZacetniSaldo.Enabled := false;
      QRLabel12.Enabled := false;
      BrutoZnesek.Enabled := false;
    end;
end;

procedure TQRDnevniObrac.NogaPlacilBeforePrint(Sender: TQRCustomBand;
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


    if (Recepcija_prm='KRKA_ZDR') OR (SkrijSaldo_prm) then begin
      QRLabel13.Enabled := false;
      KoncniSaldo.Enabled := false;
    end;
  end;
end;

procedure TQRDnevniObrac.SubDetail_PrijaveBeforePrint(
  Sender: TQRCustomBand; var PrintBand: Boolean);
begin
  PrintBand := AnalitikaPrijav;
end;

end.
