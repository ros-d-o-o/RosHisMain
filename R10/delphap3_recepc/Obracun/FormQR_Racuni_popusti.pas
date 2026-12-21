unit FormQR_Racuni_popusti;

interface

uses
  Windows, Variants, SysUtils, Messages, Classes, Graphics, Controls, StdCtrls, 
  ExtCtrls, Forms, Quickrpt, QRCtrls, Db, Printers, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, QRExport, QRPDFFilt;


type
  TQR_Racuni_popusti = class(TQuickRep)
    DetailBand1: TQRBand;
    QRDBText2: TQRDBText;
    SobaGosta: TQRDBText;
    QRDBText3: TQRDBText;
    PageFooterBand1: TQRBand;
    QRDateTime: TQRSysData;
    PageHeaderBand1: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRShape1: TQRShape;
    QRLabel3: TQRLabel;
    QRDBText1: TQRDBText;
    QRBand1: TQRBand;
    QRShape2: TQRShape;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRExpr3: TQRExpr;
    QRDBText7: TQRDBText;
    QRMemo1: TQRMemo;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    ChildBand1: TQRChildBand;
    sqlRacuni_popusti: TFDQuery;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    sqlRacuni_popustiRACUN_ID: TFloatField;
    sqlRacuni_popustiRACUN_ZAP: TFloatField;
    sqlRacuni_popustiHOTEL_PROST: TFloatField;
    sqlRacuni_popustiIME_GOSTA: TStringField;
    sqlRacuni_popustiNAZIV_GOST: TStringField;
    sqlRacuni_popustiNAZIV: TStringField;
    sqlRacuni_popustiDATUM: TDateTimeField;
    sqlRacuni_popustiZNESEK_RACUNA: TFloatField;
    sqlRacuni_popustiPOPUST_ID_1: TFloatField;
    sqlRacuni_popustiPROC_POPUST_1: TFloatField;
    sqlRacuni_popustiVR_PROC_POPUST_1: TFloatField;
    sqlRacuni_popustiZNESEK_POPUST_1: TFloatField;
    sqlRacuni_popustiPOPUST_ID_2: TFloatField;
    sqlRacuni_popustiPROC_POPUST_2: TFloatField;
    sqlRacuni_popustiVR_PROC_POPUST_2: TFloatField;
    sqlRacuni_popustiZNESEK_POPUST_2: TFloatField;
    sqlRacuni_popustiPOPUST_ID_3: TFloatField;
    sqlRacuni_popustiPROC_POPUST_3: TFloatField;
    sqlRacuni_popustiVR_PROC_POPUST_3: TFloatField;
    sqlRacuni_popustiZNESEK_POPUST_3: TFloatField;
    sqlRacuni_popustiPOPUST_ID_4: TFloatField;
    sqlRacuni_popustiPROC_POPUST_4: TFloatField;
    sqlRacuni_popustiVR_PROC_POPUST_4: TFloatField;
    sqlRacuni_popustiZNESEK_POPUST_4: TFloatField;
    sqlRacuni_popustiOPOMBA: TStringField;
    ChildBand2: TQRChildBand;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    sqlRacuni_popustiNazivPopusta_1: TStringField;
    sqlRacuni_popustiNazivPopusta_2: TStringField;
    sqlRacuni_popustiNazivPopusta_3: TStringField;
    sqlRacuni_popustiNazivPopusta_4: TStringField;
    QRLabel8: TQRLabel;
    DatumUraOd: TQRLabel;
    QRLabel13: TQRLabel;
    DatumUraDo: TQRLabel;
    sqlRacuni_popustiOpis_zapored: TStringField;
    sqlRacuni_popustiImeGosta: TStringField;
    sqlRacuni_popustiGOST_ID: TFloatField;
    sqlRacuni_popustiPRIJAVA_ID: TFloatField;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    ChildBand3: TQRChildBand;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    ChildBand4: TQRChildBand;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
    QRDBText21: TQRDBText;
    QRDBText22: TQRDBText;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    sqlRacuni_popustiSkupaj_procent: TFloatField;
    sqlRacuni_popustiSkupajZneskonvo: TFloatField;
    sqlRacuni_popustiSkupajPopust: TFloatField;
    ChildBand5: TQRChildBand;
    QRDBText23: TQRDBText;
    QRDBText24: TQRDBText;
    QRDBText25: TQRDBText;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRLabel14: TQRLabel;
    QRShape3: TQRShape;
    QRLabel15: TQRLabel;
    sqlRacuni_popustiSkupaj_P_1: TFloatField;
    sqlRacuni_popustiSkupaj_P_2: TFloatField;
    sqlRacuni_popustiSkupaj_P_3: TFloatField;
    sqlRacuni_popustiSkupaj_P_4: TFloatField;
    QRDBText26: TQRDBText;
    QRDBText27: TQRDBText;
    QRDBText28: TQRDBText;
    QRDBText29: TQRDBText;
    sqlRacuni_popustiRECEPTOR: TStringField;
    QRDBText30: TQRDBText;
    QRLabel16: TQRLabel;
    sqlRacuni_popustiPROSTOR_ID: TFloatField;
    sqlRacuni_popusti_DN: TFDQuery;
    sqlRacuni_popustiNOCITEV: TFloatField;
    sqlRacuni_popustiDN_ID: TStringField;
    sqlRacuni_popustiDELOVNI_NALOG: TStringField;
    QRDBText31: TQRDBText;
    QRDBText32: TQRDBText;
    QRDBText33: TQRDBText;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    sqlRacuni_popustiTIP_PLACILO_ID: TFloatField;
    QRGroup1: TQRGroup;
    OpisR_D: TQRLabel;
    QRBand2: TQRBand;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRShape4: TQRShape;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure Naziv_obratePrint(sender: TObject; var Value: String);
    procedure sqlRacuni_popustiCalcFields(DataSet: TDataSet);
    procedure DatumUraOdPrint(sender: TObject; var Value: String);
    procedure DatumUraDoPrint(sender: TObject; var Value: String);
    procedure ChildBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure ChildBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure ChildBand3BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure ChildBand4BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure OpisR_DPrint(sender: TObject; var Value: String);
  private

  public

  end;

var
  QR_Racuni_popusti: TQR_Racuni_popusti;

  procedure TiskajRacuni_popusti;


implementation

uses
  DataObracun, Global_params, UnitKonvertSQL, UnitPrevod;


{$R *.DFM}

procedure TiskajRacuni_popusti;
begin
  with dmObracun,QR_Racuni_popusti do begin
    sqlRacuni_popusti.Close;
    if DelovniNalog_prm then
      sqlRacuni_popusti.SQL.Text := KonvertSQL.Prevedi_SQL(sqlRacuni_popusti_DN.SQL.Text)
    else
      sqlRacuni_popusti.SQL.Text := KonvertSQL.Prevedi_SQL(sqlRacuni_popusti.SQL.Text);

    sqlRacuni_popusti.ParamByName('Obr').AsInteger := TekociObrat;
    sqlRacuni_popusti.ParamByName('DatOd').AsDateTime := DatumOd;
    sqlRacuni_popusti.ParamByName('DatDo').AsDateTime := DatumDo;
    sqlRacuni_popusti.Open;

    if DelovniNalog_prm then begin
      QR_Racuni_popusti.Page.Orientation := poLandscape;
      QRDBText31.Enabled := true;
      QRDBText32.Enabled := true;
      QRDBText33.Enabled := true;
      QRLabel17.Enabled := true;
      QRLabel18.Enabled := true;
      QRShape1.Width := DetailBand1.Width;
      QRShape2.Width := DetailBand1.Width;
      QRShape4.Width := DetailBand1.Width;
    end
    else begin
      QR_Racuni_popusti.Page.Orientation := poPortrait;
      QRDBText31.Enabled := false;
      QRDBText32.Enabled := false;
      QRDBText33.Enabled := false;
      QRLabel17.Enabled := false;
      QRLabel18.Enabled := false;
      QRShape1.Width := DetailBand1.Width;
      QRShape2.Width := DetailBand1.Width;
      QRShape4.Width := DetailBand1.Width;
    end;

    if OutputBin_Izp_prm <> 0 then
      QR_Racuni_popusti.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_Racuni_popusti.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  with dmObracun do begin
    if (sqlRacuni_popusti['OPOMBA']<>'') AND (sqlRacuni_popusti['OPOMBA']<>Null) then begin
      DetailBand1.Height := 40;
      QRMemo1.Lines.Text := sqlRacuni_popusti['OPOMBA'];
    end
    else begin
      QRMemo1.Lines.Text := '';
      DetailBand1.Height := 26;
    end;
  end;
end;

procedure TQR_Racuni_popusti.Naziv_obratePrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := NazivObrata(TekociObrat);
end;

procedure TQR_Racuni_popusti.sqlRacuni_popustiCalcFields(
  DataSet: TDataSet);
begin
  with dmObracun do begin
    case sqlRacuni_popustiRACUN_ZAP.AsInteger of
      0 :  sqlRacuni_popusti['Opis_zapored'] := Koncni_str
      else sqlRacuni_popusti['Opis_zapored'] := IntToStr(sqlRacuni_popusti['RACUN_ZAP']) + Vmesni_str;
    end;

    if sqlRacuni_popustiGOST_ID.Value <> 0 then
      sqlRacuni_popusti['ImeGosta'] := sqlRacuni_popustiIME_GOSTA.AsString
    else
      sqlRacuni_popusti['ImeGosta'] := sqlRacuni_popustiNAZIV_GOST.AsString;

   { if sqlRacuni_popusti['PRIJAVA_ID'] <> NULL then
      sqlRacuni_popusti['StevilkaSobe'] := StevilkaSobeGosta(sqlRacuni_popusti['PRIJAVA_ID']); }

    if sqlRacuni_popustiPOPUST_ID_1.Value <> 0 then
      sqlRacuni_popusti['NazivPopusta_1'] := NazivPopusta(sqlRacuni_popusti['POPUST_ID_1']);

    if sqlRacuni_popustiPOPUST_ID_2.Value <> 0 then
      sqlRacuni_popusti['NazivPopusta_2'] := NazivPopusta(sqlRacuni_popusti['POPUST_ID_2']);

    if sqlRacuni_popustiPOPUST_ID_3.Value <> 0 then
      sqlRacuni_popusti['NazivPopusta_3'] := NazivPopusta(sqlRacuni_popusti['POPUST_ID_3']);

    if sqlRacuni_popustiPOPUST_ID_4.Value <> 0 then
      sqlRacuni_popusti['NazivPopusta_4'] := NazivPopusta(sqlRacuni_popusti['POPUST_ID_4']);

    sqlRacuni_popustiSkupaj_P_1.AsFloat := sqlRacuni_popustiVR_PROC_POPUST_1.AsFloat +
                                           sqlRacuni_popustiZNESEK_POPUST_1.AsFloat;
    sqlRacuni_popustiSkupaj_P_2.AsFloat := sqlRacuni_popustiVR_PROC_POPUST_2.AsFloat +
                                           sqlRacuni_popustiZNESEK_POPUST_2.AsFloat;
    sqlRacuni_popustiSkupaj_P_3.AsFloat := sqlRacuni_popustiVR_PROC_POPUST_3.AsFloat +
                                           sqlRacuni_popustiZNESEK_POPUST_3.AsFloat;
    sqlRacuni_popustiSkupaj_P_4.AsFloat := sqlRacuni_popustiVR_PROC_POPUST_4.AsFloat +
                                           sqlRacuni_popustiZNESEK_POPUST_4.AsFloat;

    sqlRacuni_popustiSkupaj_procent.AsFloat := sqlRacuni_popustiVR_PROC_POPUST_1.AsFloat +
                                               sqlRacuni_popustiVR_PROC_POPUST_2.AsFloat +
                                               sqlRacuni_popustiVR_PROC_POPUST_3.AsFloat +
                                               sqlRacuni_popustiVR_PROC_POPUST_4.AsFloat;

    sqlRacuni_popustiSkupajZneskonvo.AsFloat :=sqlRacuni_popustiZNESEK_POPUST_1.AsFloat +
                                               sqlRacuni_popustiZNESEK_POPUST_2.AsFloat +
                                               sqlRacuni_popustiZNESEK_POPUST_3.AsFloat +
                                               sqlRacuni_popustiZNESEK_POPUST_4.AsFloat;

    sqlRacuni_popustiSkupajPopust.AsFloat := sqlRacuni_popustiSkupaj_procent.AsFloat +
                                             sqlRacuni_popustiSkupajZneskonvo.AsFloat;

  end;
end;

procedure TQR_Racuni_popusti.DatumUraOdPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(Int(DatumGlavaOd));
end;

procedure TQR_Racuni_popusti.DatumUraDoPrint(sender: TObject;
  var Value: String);
begin
  with dmObracun do
    Value := DateToStr(Int(DatumGlavaDo));
end;

procedure TQR_Racuni_popusti.ChildBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := sqlRacuni_popustiPOPUST_ID_1.Value <> 0;
end;

procedure TQR_Racuni_popusti.ChildBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := sqlRacuni_popustiPOPUST_ID_2.Value <> 0;
end;

procedure TQR_Racuni_popusti.ChildBand3BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := sqlRacuni_popustiPOPUST_ID_3.Value <> 0;
end;

procedure TQR_Racuni_popusti.ChildBand4BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PrintBand := sqlRacuni_popustiPOPUST_ID_4.Value <> 0;
end;

procedure TQR_Racuni_popusti.OpisR_DPrint(sender: TObject;
  var Value: String);
begin
  if sqlRacuni_popustiTIP_PLACILO_ID.AsInteger = 0 then
    Value := PrevedenTekst('***  RAÈUNI')
  else
    Value := PrevedenTekst('***  DOBAVNICE');
end;

end.
