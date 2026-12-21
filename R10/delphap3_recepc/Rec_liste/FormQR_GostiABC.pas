unit FormQR_GostiABC;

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
  TQRGostiABC = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    Detail: TQRBand;
    ImeGosta: TQRDBText;
    SobaGosta: TQRDBText;
    Storitev: TQRDBText;
    Datum_prih: TQRDBText;
    Datum_odh: TQRDBText;
    Drzava: TQRDBText;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    Skupina: TQRDBText;
    QRLabel3: TQRLabel;
    QRGroup1: TQRGroup;
    QRDBText1: TQRDBText;
    QRBand1: TQRBand;
    QRExpr1: TQRExpr;
    QRBand2: TQRBand;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRExpr2: TQRExpr;
    QRDBText2: TQRDBText;
    QRLabel11: TQRLabel;
    sqlStoritveGosta: TFDQuery;
    sqlStoritveGostaVRSTA_STORITVE: TFloatField;
    sqlStoritveGostaSTORITEV_ID: TFloatField;
    sqlStoritveGostaVRSTA: TStringField;
    sqlStoritveGostaSTORITEV: TStringField;
    sqlStoritveGostaKOLICINA: TFloatField;
    sqlStoritveGostaNAC_OBR_STORITEV: TFloatField;
    sqlStoritveGostaObracun: TStringField;
    SubDetailStoritve: TQRSubDetail;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    SkupStoritve: TQRBand;
    GlavaStoritev: TQRBand;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    sqlStoritveGostaZNESEK: TFloatField;
    sqlStoritveGostaCena: TFloatField;
    sqlStoritveGostaOBLIKA_STORITVE: TFloatField;
    sqlStoritveGostaVALUTA_ID: TFloatField;
    sqlStoritveGostaOZNAKA: TStringField;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRLabel12: TQRLabel;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRMemo1: TQRMemo;
    sqlStoritveGostaDATUM: TDateTimeField;
    QRDBText13: TQRDBText;
    sqlStoritve_Dnevi: TFDQuery;
    QRDBText14: TQRDBText;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    sqlStoritveGosta_mssql: TFDQuery;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure sqlStoritveGostaCalcFields(DataSet: TDataSet);
    procedure DetailBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
    ID_oper,ID_rd : byte;
  public
    { Public declarations }
  end;

var
  QRGostiABC: TQRGostiABC;

  procedure TiskajListoGostiABC(ID,RD : byte);

implementation

uses
  DataListe, FormGostiABC, Global_params, UnitPrevod, Appglob;

{$R *.DFM}

procedure TiskajListoGostiABC(ID,RD : byte);
begin
  with QRGostiABC do begin
    ID_oper := ID;
    ID_rd := RD;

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

procedure TQRGostiABC.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    if frmGostiABC.cbVsiObrati.Checked then
      Value := NazivObrata(OceObrat)
    else
      Value := NazivObrata(TekociObrat);
end;

procedure TQRGostiABC.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);

  procedure OdpriStortveGosta;
  begin
    sqlStoritveGosta.Close;
    if (Recepcija_prm='BLED_GHT')OR(Recepcija_prm='GOLF') then begin
      sqlStoritveGosta.SQL.Text := sqlStoritve_Dnevi.SQL.Text;
      QRDBText13.Enabled := true;
    end
    else begin
      QRDBText13.Enabled := false;

      if MsSql then
        sqlStoritveGosta.SQL.Text := sqlStoritveGosta_mssql.SQL.Text;
    end;

    sqlStoritveGosta.ParamByName('VValuta').AsInteger := VodilnaValuta_prm;
    sqlStoritveGosta.Open;
  end;

begin
  if Recepcija_prm = 'OLIMJE' then begin
    QRLabel12.Caption := PrevedenTekst('Telefon');
    QRDBText10.DataField := PrevedenTekst('Telefon');
  end;

  QRDBText14.Enabled := Recepcija_prm = 'HIT';

  if ID_rd=0 then begin
    {QRLabel11.Enabled := false;}
    QRDBText2.Enabled := false;
  end
  else begin
    {QRLabel11.Enabled := true;}
    QRDBText2.Enabled := true;
  end;

  if ID_oper in [0,2] then begin
    SubDetailStoritve.Enabled := false;
  end
  else begin
    OdpriStortveGosta;
    ImeGosta.Font.Style := [fsBold];
    SobaGosta.Font.Style := [fsBold];
  end;

  if Prevedi_prm then begin
    if frmGostiABC.rgOtroci.ItemIndex = 1 then
      Naslov.Caption := PrevedenTekst('LISTA GOSTIJU')
    else if frmGostiABC.rgOtroci.ItemIndex = 2 then
      Naslov.Caption := PrevedenTekst('LISTA GOSTIJU')
    else if frmGostiABC.rgOtroci.ItemIndex = 3 then
      Naslov.Caption := PrevedenTekst('LISTA GOSTIJU')
    else
      Naslov.Caption := PrevedenTekst('LISTA GOSTIJU');
  end
  else begin
    if frmGostiABC.rgOtroci.ItemIndex = 1 then
      Naslov.Caption := PrevedenTekst('SEZNAM MOŠKIH')
    else if frmGostiABC.rgOtroci.ItemIndex = 2 then
      Naslov.Caption := PrevedenTekst('SEZNAM ŽENSK')
    else if frmGostiABC.rgOtroci.ItemIndex = 3 then
      Naslov.Caption := PrevedenTekst('SEZNAM OTROK')
    else
      Naslov.Caption := PrevedenTekst('SEZNAM GOSTOV');
  end;

  if frmGostiABC.cbCene.Checked then begin
    QRDBText11.Enabled := true;
    QRDBText12.Enabled := true;
    QRDBText2.Enabled := false;
    QRLabel11.Caption := PrevedenTekst('Cena');
  end
  else begin
    QRDBText11.Enabled := false;
    QRDBText12.Enabled := false;
    if Prevedi_prm then
      QRLabel11.Caption := PrevedenTekst('Roðen')
    else
      QRLabel11.Caption := PrevedenTekst('Rojen');
  end;
end;

procedure TQRGostiABC.sqlStoritveGostaCalcFields(DataSet: TDataSet);
begin
  if sqlStoritveGostaNAC_OBR_STORITEV.AsInteger = 1 then
    sqlStoritveGosta['Obracun'] := Prosti_rac_str
  else
    sqlStoritveGosta['Obracun'] := Hotelski_rac_str;

  if sqlStoritveGostaKOLICINA.AsFloat <> 0 then
    sqlStoritveGosta['Cena'] := sqlStoritveGostaZNESEK.AsFloat /
                                sqlStoritveGostaKOLICINA.AsFloat
  else
    sqlStoritveGosta['Cena'] := 0;
end;

procedure TQRGostiABC.DetailBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);

  function RojstniDanOK : boolean;
  var
    D,M,Y,
    D1,M1,Y1,
    D2,M2,Y2 : word;
  begin
    Result := true;

    try
      DecodeDate(dmListe.tblSQL_PrijaveABCDAT_ROJSTVA.AsDateTime, Y,M,D);
      DecodeDate(Date, Y1,M1,D1);
      DecodeDate(Date, Y2,M2,D2);

      if (M1=M2) AND (M1=M) then
        Result := (D >= D1) AND (D <= D2)

      else if (M >= M1) AND (M <= M2) then begin
        if M = M1 then
          Result := D >= D1
        else if M = M2 then
          Result := D <= D2
        else
          Result := true;
      end
      else
        Result := false;
    except
    end;
  end;

begin
  if (ID_rd=0) AND (not frmGostiABC.cbCene.Checked) then begin
    if RojstniDanOK then
      QRDBText2.Enabled := true
    else
      QRDBText2.Enabled := false;
  end;

  if (ID_oper<>2) AND (dmListe.tblSQL_PrijaveABC['OPOMBA']<>'') AND (dmListe.tblSQL_PrijaveABC['OPOMBA']<>Null) then begin
    Detail.Height := 36;
    QRMemo1.Lines.Text := dmListe.tblSQL_PrijaveABC['OPOMBA'];
    QRMemo1.Enabled := true;
  end
  else begin
    QRMemo1.Lines.Text := '';
    if Recepcija_prm <> 'HIT' then
      Detail.Height := 24;
    QRMemo1.Enabled := false;
  end;
end;

end.
