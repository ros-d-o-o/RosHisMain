unit FormQR_ListaRezerv;

// QuickReport simple list
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, ExtCtrls, DBCtrls, quickrpt, Qrctrls, Db, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  QRExport, QRPDFFilt;

type
  TPodatki = class
    Rez  : LongInt;
    Sob  : LongInt;
    Oseb : LongInt;
    Otrok: LongInt;
    Noci : LongInt;
    Prom : Double;
    constructor Create(R,S,O,C,N:Integer;P:Double);
  end;

type
  TQRListRezerv = class(TForm)
    PageHeader: TQRBand;
    PageNumber: TQRSysData;
    Naslov: TQRLabel;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel3: TQRLabel;
    Od_datuma: TQRLabel;
    QRLabel9: TQRLabel;
    Naziv_obrate: TQRLabel;
    Detail: TQRBand;
    ZaOsebo: TQRDBText;
    ImeSkupine: TQRDBText;
    Datum_prih: TQRDBText;
    Datum_odh: TQRDBText;
    ZacetObrok: TQRDBText;
    St_sob: TQRDBText;
    PageFooter: TQRBand;
    QRDateTime: TQRSysData;
    QuickReport: TQuickRep;
    QRLabel10: TQRLabel;
    Do_datuma: TQRLabel;
    QRLabel2: TQRLabel;
    TipProstora: TQRDBText;
    St_oseb: TQRDBText;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    F_soba: TQRDBText;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    OsnStoritev: TQRDBText;
    QRLabel18: TQRLabel;
    CenaStor: TQRLabel;
    StRez: TQRLabel;
    SkupRezerv: TQRLabel;
    SkupSobe: TQRLabel;
    SkupOsebe: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRMemo1: TQRMemo;
    QRDBText1: TQRDBText;
    QRSubDetail1: TQRSubDetail;
    QRBand2: TQRBand;
    sqlSobeRezervacije: TFDQuery;
    sqlSobeRezervacijePROSTOR_ID: TFloatField;
    sqlSobeRezervacijeKOLIKO_OSEB: TFloatField;
    sqlSobeRezervacijeKORISTI_OSEB: TFloatField;
    sqlSobeRezervacijeNAZIV_OSEBA: TStringField;
    QRLabel21: TQRLabel;
    SkupNocitev: TQRLabel;
    sqlStoritveRezervacije: TFDQuery;
    QRSubDetail2: TQRSubDetail;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRBand3: TQRBand;
    sqlStoritveRezervacijeVRSTA_STORITVE: TFloatField;
    sqlStoritveRezervacijeSTORITEV_ID: TFloatField;
    sqlStoritveRezervacijePOGODBA_ID: TFloatField;
    sqlStoritveRezervacijeCENIK_AI: TFloatField;
    sqlStoritveRezervacijeKOLICINA: TFloatField;
    sqlStoritveRezervacijeCENA: TFloatField;
    sqlStoritveRezervacijeVALUTA_ID: TFloatField;
    sqlStoritveRezervacijeOBLIKA_STORITVE: TFloatField;
    sqlStoritveRezervacijeNazivstoritve: TStringField;
    sqlStoritveRezervacijeOznaka: TStringField;
    sqlStoritveRezervacijeCenaStor: TFloatField;
    sqlStoritveRezervacijeOblika: TStringField;
    sqlStoritveRezervacijeKoliko: TFloatField;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRBand5: TQRBand;
    QRLabel23: TQRLabel;
    Group_TG: TQRGroup;
    lbl_TG: TQRLabel;
    Skup_TG: TQRBand;
    QRLabel24: TQRLabel;
    TGRezerv: TQRLabel;
    QRLabel26: TQRLabel;
    TGSobe: TQRLabel;
    QRLabel28: TQRLabel;
    TGOsebe: TQRLabel;
    QRLabel30: TQRLabel;
    TGNocitev: TQRLabel;
    QRLabel25: TQRLabel;
    QRShape3: TQRShape;
    QRShape2: TQRShape;
    QRLabel27: TQRLabel;
    TGPromet: TQRLabel;
    QRLabel29: TQRLabel;
    SkupPromet: TQRLabel;
    QRShape4: TQRShape;
    ChildBand1: TQRChildBand;
    QRMemo3: TQRMemo;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRDBText11: TQRDBText;
    QRLabel33: TQRLabel;
    QRSubDetail3: TQRSubDetail;
    StatG: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    Soba_1: TQRLabel;
    Kol_1: TQRLabel;
    Ime_1: TQRLabel;
    Soba_2: TQRLabel;
    Kol_2: TQRLabel;
    Ime_2: TQRLabel;
    Soba_3: TQRLabel;
    Kol_3: TQRLabel;
    Ime_3: TQRLabel;
    Soba_4: TQRLabel;
    Kol_4: TQRLabel;
    Ime_4: TQRLabel;
    Soba_5: TQRLabel;
    Kol_5: TQRLabel;
    Ime_5: TQRLabel;
    Soba_6: TQRLabel;
    Kol_6: TQRLabel;
    Ime_6: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel47: TQRLabel;
    QRLabel48: TQRLabel;
    QRLabel49: TQRLabel;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRSubDetail4: TQRSubDetail;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRLabel51: TQRLabel;
    QRDBText5: TQRDBText;
    GroupFooterBand1: TQRBand;
    QRLabel52: TQRLabel;
    SkupOtrok: TQRLabel;
    QRLabel53: TQRLabel;
    TGOtrok: TQRLabel;
    QRDBText16: TQRDBText;
    QRLabel54: TQRLabel;
    QRLabel56: TQRLabel;
    QRLabel57: TQRLabel;
    QRLabel58: TQRLabel;
    QRMemo2: TQRMemo;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    QRLabel55: TQRLabel;
    QRInfo: TQRLabel;
    QRDBInfo: TQRDBText;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRDBText19: TQRDBText;
    QRLabel59: TQRLabel;
    QRPDFFilter1: TQRPDFFilter;
    QRExcelFilter1: TQRExcelFilter;
    QRDBText20: TQRDBText;
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure Od_datumaPrint(sender: TObject; var Value: string);
    procedure Do_datumaPrint(sender: TObject; var Value: string);
    procedure ZacetObrokPrint(sender: TObject; var Value: string);
    procedure StRezPrint(sender: TObject; var Value: string);
    procedure QuickReportBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure DetailBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRSubDetail1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure sqlStoritveRezervacijeCalcFields(DataSet: TDataSet);
    procedure lbl_TGPrint(sender: TObject; var Value: String);
    procedure Skup_TGBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure Group_TGBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRLabel32Print(sender: TObject; var Value: String);
    procedure QRDBText14Print(sender: TObject; var Value: String);
    procedure QRSubDetail3BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure Datum_prihPrint(sender: TObject; var Value: String);
  private
    { Private declarations }
    SkupajRezerv,SkupajSobe,SkupajOsebe,SkupajOtrok,SkupajNocitev : LongInt;
    TG_Rezerv,TG_Sobe,TG_Osebe,TG_Otrok,TG_Nocitev : LongInt;
    SkupajPromet, TG_Promet : Double;
    KompletOK : boolean;
    ID_oper : byte;
  public
    { Public declarations }
  end;

var
  QRListRezerv: TQRListRezerv;

  procedure TiskajListoRezervacij(ID : byte);

implementation

uses
  DataListe, DataStor_Cenik, Global_params, FormListaRezerv, UnitListeREC, 
  StrFunc, DataSQL, UnitPrevod;

{$R *.DFM}

constructor TPodatki.Create(R,S,O,C,N:Integer;P:Double);
begin
  Rez  := R;
  Sob  := S;
  Oseb := O;
  Otrok:= C;
  Noci := N;
  Prom := P;
end;

procedure TiskajListoRezervacij(ID : byte);
begin
  with QRListRezerv,dmListe do begin
    if Recepcija_prm='DELFIN' then
      StRez.Font.Style := [fsBold];


    StatG.Enabled := (Recepcija_prm='PALACE') OR (Recepcija_prm='HIT') OR SAVA_Tocka_prm OR RezStatusGosta_prm;
    if StatG.Enabled then begin
      QRDBText11.Left := QRDBText11.Left + 30;
      ImeSkupine.Left := ImeSkupine.Left + 30;
      Datum_prih.Left := Datum_prih.Left + 30;
      Datum_odh.Left := Datum_odh.Left + 30;
      TipProstora.Left := TipProstora.Left + 30;
      QRLabel33.Left := QRLabel33.Left + 30;
      QRLabel4.Left := QRLabel4.Left + 30;
      QRLabel5.Left := QRLabel5.Left + 30;
      QRLabel6.Left := QRLabel6.Left + 30;
      QRLabel12.Left := QRLabel12.Left + 30;
    end;

    if (Recepcija_prm = 'BLED_GHT') or (Recepcija_prm='PALACE') or (Recepcija_prm='HIT') or (Recepcija_prm='LARIX') then
      Detail.Height := 38
    else
      Detail.Height := 26;

    QRDBText16.Enabled := (Recepcija_prm = 'BLED_GHT') or (Recepcija_prm='PALACE') or (Recepcija_prm='HIT');
    QRDBText14.Enabled := (Recepcija_prm = 'BLED_GHT') or (Recepcija_prm='PALACE') or (Recepcija_prm='HIT') or (Recepcija_prm='LARIX');
    QRDBText15.Enabled := (Recepcija_prm = 'BLED_GHT') or (Recepcija_prm='PALACE') or (Recepcija_prm='HIT') or (Recepcija_prm='LARIX');
    QRDBText13.Enabled := (Recepcija_prm = 'BLED_GHT') or (Recepcija_prm='PALACE') or (Recepcija_prm='HIT') or (Recepcija_prm='LARIX');
    QRDBText12.Enabled := (Recepcija_prm = 'BLED_GHT') or (Recepcija_prm='PALACE') or (Recepcija_prm='HIT') or (Recepcija_prm='LARIX');
    QRDBText18.Enabled := (Recepcija_prm = 'BLED_GHT') or (Recepcija_prm='PALACE') or (Recepcija_prm='HIT') or (Recepcija_prm='LARIX');

    QRLabel54.Enabled := (Recepcija_prm = 'BLED_GHT') or (Recepcija_prm='PALACE') or (Recepcija_prm='HIT');
    QRLabel58.Enabled := (Recepcija_prm = 'BLED_GHT') or (Recepcija_prm='PALACE') or (Recepcija_prm='HIT') or (Recepcija_prm='LARIX');
    QRLabel56.Enabled := (Recepcija_prm = 'BLED_GHT') or (Recepcija_prm='PALACE') or (Recepcija_prm='HIT') or (Recepcija_prm='LARIX');
    QRLabel57.Enabled := (Recepcija_prm = 'BLED_GHT') or (Recepcija_prm='PALACE') or (Recepcija_prm='HIT') or (Recepcija_prm='LARIX');
    QRLabel55.Enabled := (Recepcija_prm = 'BLED_GHT') or (Recepcija_prm='PALACE') or (Recepcija_prm='HIT') or (Recepcija_prm='LARIX');

    QRDBText20.Enabled := PromoKoda_prm;

    {QRInfo.Enabled := Recepcija_prm = 'LARIX';
    QRDBInfo.Enabled := Recepcija_prm = 'LARIX';}
    QRInfo.Enabled := False;
    QRDBInfo.Enabled := False;

    QRLabel59.Enabled := False;
    QRDBText19.Enabled := False;

    if Recepcija_prm = 'LARIX' then begin
      QRInfo.Enabled := true;
      QRDBInfo.Enabled := true;
    end
    else if Recepcija_prm = 'CATEZ' then begin
      QRInfo.Enabled := true;
      QRDBInfo.Enabled := true;

      QRInfo.Caption := 'Soba';
      QRDBInfo.DataField := 'FizicnaSoba';

      QRLabel59.Enabled := true;
      QRDBText19.Enabled := true;
    end;


    SeznamPoTipih := TStringList.Create;
    SeznamPoTipih.Clear;

    ID_oper := ID;
    KompletOK := ID <> 2;

    QRLabel18.Enabled := KompletOK;
    QRLabel31.Enabled := not KompletOK;

    if KompletOK then
      OsnStoritev.Width := 161
    else
      OsnStoritev.Width := 135;

    if not KompletOK then begin
      QRLabel29.Enabled := false;
      SkupPromet.Enabled := false;
    end;

    if OutputBin_Izp_prm <> 0 then
      QuickReport.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

    try
      QuickReport.Preview;
      {QuickReport.Print;}

    except
      QuickReport.QRPrinter.Free;
      QuickReport.QRPrinter := nil;
    end;

    SeznamPoTipih.Free;
  end;
end;

procedure TQRListRezerv.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmListe do
    Value := NazivObrata(frmListaRezerv.IzbraniObrat);
end;

procedure TQRListRezerv.Od_datumaPrint(sender: TObject; var Value: string);
begin
  with dmListe do
    Value := DateToStr(DatumOd);
end;

procedure TQRListRezerv.Do_datumaPrint(sender: TObject; var Value: string);
begin
  with dmListe do
    Value := DateToStr(DatumDo);
end;

procedure TQRListRezerv.ZacetObrokPrint(sender: TObject;
  var Value: string);
begin
  if KompletOK then begin
    if Value = 'Z' then
      Value := PrevedenTekst('Zajtrk')
    else if Value = 'K' then
      Value := PrevedenTekst('Kosilo')
    else if Value = 'V' then
      Value := PrevedenTekst('Veèerja')
    else if Value = 'N' then
      Value := PrevedenTekst('Noèitev');
  end;
end;

procedure TQRListRezerv.QuickReportBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  with dmListe do begin
    if frmListaRezerv.rgOblika.ItemIndex = 5 then begin
      Group_TG.Enabled := true;
      Skup_TG.Enabled := ID_oper=3;
    end
    else begin
      Group_TG.Enabled := false;
      Skup_TG.Enabled := false;
    end;


    QRBand5.Enabled := SobeStolpic_prm;
    QRSubDetail1.Enabled := SobeStolpic_prm;
    QRBand2.Enabled := SobeStolpic_prm;

//    GroupHeaderBand1.Enabled := not SobeStolpic_prm;
    QRSubDetail3.Enabled := not SobeStolpic_prm;
    GroupFooterBand1.Enabled := not SobeStolpic_prm;

    if ShowRelacija_prm and (frmListaRezerv.rgPrevoz.ItemIndex = 1) then
      Naslov.Caption := PrevedenTekst('LISTA PRIHODOV - prevozi')

    else if (DatumOd < Date) AND (DatumDo < Date) AND (frmListaRezerv.rgPrikaz.ItemIndex = 0) then
      Naslov.Caption := 'NON SHOW'
    else begin
      if Prevedi_prm then
        Naslov.Caption := PrevedenTekst('LISTA DOLAZAKA - rezervacije')
      else
        Naslov.Caption := PrevedenTekst('LISTA PRIHODOV - rezervacije');
    end;

    SeznamPoTipih.Clear;
    SeznamPoTipih.Sorted := True;

    SkupajRezerv := 0;
    SkupajSobe := 0;
    SkupajOsebe := 0;
    SkupajOtrok := 0;
    SkupajNocitev := 0;
    SkupajPromet := 0;


    TG_Rezerv := 0;
    TG_Sobe := 0;
    TG_Osebe := 0;
    TG_Otrok := 0;
    TG_Nocitev := 0;
    TG_Promet := 0;

    sqlStoritveRezervacije.Close;
    sqlStoritveRezervacije.Open;

    sqlSobeRezervacije.Close;
    sqlSobeRezervacije.Open;

    if frmListaRezerv.rgPrikaz.ItemIndex = 0 then begin
      St_sob.DataField := 'Aktivnih_sob';
      St_oseb.DataField := 'SteviloOseb'; //''Aktivnih_oseb';
      F_soba.Enabled := false;
      QRLabel13.Enabled := false;
    end
    else begin
      St_sob.DataField := 'KOLIKO_SOB';
      St_oseb.DataField := 'SteviloOseb'; //'KOLIKO_OSEB';
      F_soba.Enabled := true;
      QRLabel13.Enabled := true;
    end;
  end;
end;

procedure TQRListRezerv.DetailBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Index,R,S,G,O,N : Integer;
  Sob,Oseb,Otrok,Noci : Integer;
  Cena : Double;
  C_ai : LongInt;
  SS : string;
  OpombaD1,OpombaD2,OpombaR,OpombaT, OpombaG, OpombaZ : string;
  Params : array[0..0] of Variant;
  dmSQLL : TdmSql;
begin
  QRShape4.Pen.Style := psDot;
  QRShape10.Enabled := false;
  QRShape11.Enabled := false;

  if SAVA_Tocka_prm AND (dmListe.sqlRezerv_dolocJeCRM.AsInteger=1) then begin
    QRShape4.Pen.Style := psSolid;
    QRShape10.Enabled := true;
    QRShape11.Enabled := true;
  end;

  if Pos('VIP',UpperCase(dmListe.sqlRezerv_dolocOpisStatG.AsString)) <> 0 then begin
    StatG.Font.Style := [fsBold];
    StatG.Font.Size := 10; //12;
  end
  else begin
    StatG.Font.Style := [fsBold];
    StatG.Font.Size := 8;
  end;

  ChildBand1.Enabled := false;

  CenaStor.Enabled := KompletOK;
  QRDBText1.Enabled := KompletOK;
  QRLabel32.Enabled := not KompletOK;

  with dmListe do
    if (sqlRezerv_dolocSTATUS.value <> 'S') {AND (sqlRezerv_dolocSTATUS.value <> 'V')} then begin

      if frmListaRezerv.rgPrikaz.ItemIndex = 0 then begin
        Sob  := sqlRezerv_doloc['Aktivnih_sob'];
        Oseb := sqlRezerv_doloc['Aktivnih_oseb'];
        Otrok:= sqlRezerv_dolocAktivnih_otrok.AsInteger;
        Noci := (Trunc(sqlRezerv_doloc['DATUM_KON'])-Trunc(sqlRezerv_doloc['DATUM_ZAC']))
                           * sqlRezerv_doloc['Aktivnih_oseb'];
      end
      else begin
        Sob  := sqlRezerv_doloc['KOLIKO_SOB'];
        Oseb := sqlRezerv_doloc['KOLIKO_OSEB'];
        Otrok:= sqlRezerv_dolocKOLIKO_OTROK.AsInteger;
        Noci := (Trunc(sqlRezerv_doloc['DATUM_KON'])-Trunc(sqlRezerv_doloc['DATUM_ZAC']))
                           * sqlRezerv_doloc['KOLIKO_OSEB'];
      end;

      if SeznamPoTipih.Find(sqlRezerv_dolocTIP_PROSTORA.AsString, Index) then begin
        R := TPodatki(dmListe.SeznamPoTipih.Objects[Index]).Rez;
        S := TPodatki(dmListe.SeznamPoTipih.Objects[Index]).Sob;
        G := TPodatki(dmListe.SeznamPoTipih.Objects[Index]).Oseb;
        O := TPodatki(dmListe.SeznamPoTipih.Objects[Index]).Otrok;
        N := TPodatki(dmListe.SeznamPoTipih.Objects[Index]).Noci;
        SeznamPoTipih.Delete(Index);

        Inc(R);
        Inc(S,Sob);
        Inc(G,Oseb);
        Inc(O,Otrok);
        Inc(N,Noci);

        SeznamPoTipih.AddObject(sqlRezerv_dolocTIP_PROSTORA.AsString,TObject(TPodatki.Create(R,S,G,O,N,0)));
      end
      else begin
        SeznamPoTipih.AddObject(sqlRezerv_dolocTIP_PROSTORA.AsString,TObject(TPodatki.Create(1,Sob,Oseb,Otrok,Noci,0)));

        {SeznamPoTipih.AddObject(sqlRezerv_dolocTIP_PROSTORA.AsString,
                                Pointer(Sob*100000+Oseb));}
      end;


      Inc(SkupajRezerv);

      if frmListaRezerv.rgPrikaz.ItemIndex = 0 then begin
        SkupajSobe := SkupajSobe + sqlRezerv_doloc['Aktivnih_sob'];
        SkupajOsebe := SkupajOsebe + sqlRezerv_doloc['Aktivnih_oseb'];
        SkupajOtrok := SkupajOtrok + sqlRezerv_dolocAktivnih_otrok.AsInteger;
        SkupajNocitev := SkupajNocitev +
                         ( (Trunc(sqlRezerv_doloc['DATUM_KON'])-Trunc(sqlRezerv_doloc['DATUM_ZAC']))
                           * sqlRezerv_doloc['Aktivnih_oseb']);
      end
      else begin
        SkupajSobe := SkupajSobe + sqlRezerv_doloc['KOLIKO_SOB'];
        SkupajOsebe := SkupajOsebe + sqlRezerv_doloc['KOLIKO_OSEB'];
        SkupajOtrok := SkupajOtrok + sqlRezerv_dolocKOLIKO_OTROK.AsInteger;
        SkupajNocitev := SkupajNocitev +
                         ( (Trunc(sqlRezerv_doloc['DATUM_KON'])-Trunc(sqlRezerv_doloc['DATUM_ZAC']))
                           * sqlRezerv_doloc['KOLIKO_OSEB']);  {!!!!}
      end;
      SkupajPromet := SkupajPromet + sqlRezerv_dolocPromet.AsFloat;

      Inc(TG_Rezerv);
      if frmListaRezerv.rgPrikaz.ItemIndex = 0 then begin
        TG_Sobe := TG_Sobe + sqlRezerv_doloc['Aktivnih_sob'];
        TG_Osebe := TG_Osebe + sqlRezerv_doloc['Aktivnih_oseb'];
        TG_Otrok := TG_Otrok + sqlRezerv_dolocAktivnih_otrok.AsInteger;
        TG_Nocitev := TG_Nocitev +
                         ( (Trunc(sqlRezerv_doloc['DATUM_KON'])-Trunc(sqlRezerv_doloc['DATUM_ZAC']))
                           * sqlRezerv_doloc['Aktivnih_oseb']);
      end
      else begin
        TG_Sobe := TG_Sobe + sqlRezerv_doloc['KOLIKO_SOB'];
        TG_Osebe := TG_Osebe + sqlRezerv_doloc['KOLIKO_OSEB'];
        TG_Otrok := TG_Otrok + sqlRezerv_dolocKOLIKO_OTROK.AsInteger;
        TG_Nocitev := TG_Nocitev +
                         ( (Trunc(sqlRezerv_doloc['DATUM_KON'])-Trunc(sqlRezerv_doloc['DATUM_ZAC']))
                           * sqlRezerv_doloc['KOLIKO_OSEB']);  {!!!!}
      end;
      TG_Promet := TG_Promet + sqlRezerv_dolocPromet.AsFloat;



      if (sqlRezerv_doloc['Sif_OsnStoritev'] <> 0) AND (KompletOK) then begin
        if (sqlRezerv_dolocCENIK_AI.AsInteger <> 0) AND (sqlRezerv_dolocCENA.AsFloat <> 0) then
          Cena := sqlRezerv_dolocCENA.AsFloat
        else
          Cena := CenaStoritveNaDan(sqlRezerv_dolocPogodbaID.AsInteger,frmListaRezerv.IzbraniObrat,
                                    Bivanje,sqlRezerv_doloc['Sif_OsnStoritev'],
                                    sqlRezerv_dolocValutaID.AsInteger,
                                    sqlRezerv_doloc['DATUM_ZAC'],C_ai);

        if SkrijPogodbeneCene(sqlRezerv_dolocPogodbaID.AsInteger) then
          CenaStor.Caption := 'xxxxx'
        else
          CenaStor.Caption := FormatFloat('##,###,##0.00', Cena);
      end
      else
        CenaStor.Caption := '';

//      if sqlRezerv_dolocZnesekAvansa.Value <> 0 then begin
//        Avans.Caption := FormatFloat('##,###,##0.00', sqlRezerv_doloc['ZnesekAvansa']);
//      end
//      else
//        Avans.Caption := '';

      QRMemo1.Lines.Text := '';
//      Detail.Height := 26;

      try
        OpombaD1 := TrimS(sqlRezerv_dolocOPOMBA1.AsString,#13#10);
      except
        OpombaD1 := 'Error!';
        {on e:Exception do
          OpombaD1  := 'Error D1!'+e.Message;

         rešitev: ini- BLOBS TO CACHE=-1
          }
      end;

      try
        OpombaD2 := TrimS(sqlRezerv_dolocOPOMBA2.AsString,#13#10);
      except
        OpombaD2 := 'Error!';
        {on e:Exception do
          OpombaD2  := 'Error D2!'+e.Message;}
      end;

      try
        OpombaR  := TrimS(sqlRezerv_dolocOPOMBA_R.AsString,#13#10);
      except
        OpombaR := 'Error!';
        {on e:Exception do
          OpombaR  := 'Error R!'+e.Message;}
      end;


      if g_ModulOpombe then begin
        Detail.Height := 38;

        if ID_oper=2 then
          dmSQL.Query(
               'select GET_OPOMBE_M_TXT('+IntToStr(sqlRezerv_dolocREZERVACIJA_ID.AsInteger)+','+
                                          IntToStr(sqlRezerv_dolocDOLOCILO_ID.AsInteger)+','+
                                          'array_of_numbers(4,5)) as OPOMBA '+
                ' from dual', 'dbRecepc')
//          dmSQL.Query(
//               'select GET_OPOMBE_D_TXT('+IntToStr(sqlRezerv_dolocREZERVACIJA_ID.AsInteger)+','+
//                                          IntToStr(sqlRezerv_dolocDOLOCILO_ID.AsInteger)+',4) as OPOMBA '+
//                ' from dual', 'dbRecepc')
        else
          dmSQL.Query(
               'select GET_OPOMBE_D_TXT('+IntToStr(sqlRezerv_dolocREZERVACIJA_ID.AsInteger)+','+
                                          IntToStr(sqlRezerv_dolocDOLOCILO_ID.AsInteger)+',2) as OPOMBA '+
                ' from dual', 'dbRecepc');

        if not dmSQL.Prazno then
          QRMemo1.Lines.Text := dmSQL.SQL.FieldByName('OPOMBA').AsString
        else
          QRMemo1.Lines.Text := '';
      end

      else begin

        OpombaG := '';
        OpombaZ := '';
        if Recepcija_prm='KRKA_ZDR' then begin

          try
            OpombaG  := TrimS(sqlRezerv_dolocOPOMBA_G.AsString,#13#10);
          except
            OpombaG := 'Error!';
            {on e:Exception do
              OpombaR  := 'Error R!'+e.Message;}
          end;

          try
            OpombaZ  := TrimS(sqlRezerv_dolocOPOMBA_Z.AsString,#13#10);
          except
            OpombaZ := 'Error!';
            {on e:Exception do
              OpombaR  := 'Error R!'+e.Message;}
          end;

          try
            OpombaZ  := OpombaZ + TrimS(sqlRezerv_dolocOPOMBA_Z2.AsString,#13#10);
          except
            OpombaZ := 'Error!';
            {on e:Exception do
              OpombaR  := 'Error R!'+e.Message;}
          end;
        end;

        if ShowRelacija_prm and (frmListaRezerv.rgPrevoz.ItemIndex = 1) AND (sqlRezerv_dolocPREVOZ.AsInteger=1) then begin
  //                                   NAS_ULICA, REZERVACIJA.POSTA_ID, REZERVACIJA.NAS_POSTA, REZERVACIJA.TEL, REZERVACIJA.TEL_GSM
          OpombaT := 'Naslov: '    + sqlRezerv_dolocNAS_ULICA.AsString + #13#10 +
                     'Pošta:   '   + Trim(sqlRezerv_dolocPOSTA_ID.AsString + ' ' +sqlRezerv_dolocNAS_POSTA.AsString) + #13#10 +
                     'Tel.:      ' + Trim(sqlRezerv_dolocTEL.AsString + ' ' + sqlRezerv_dolocTEL_GSM.AsString) + #13#10#13#10;

          if sqlRezerv_dolocRELACIJA.AsString <> '' then begin
            OpombaT  := OpombaT + 'Dodatni naslov: ' + #13#10;

            try
              OpombaT := OpombaT + TrimS(sqlRezerv_dolocRELACIJA.AsString,#13#10);
            except
              OpombaT := OpombaT + 'Error!';
              {on e:Exception do
                OpombaR  := 'Error R!'+e.Message;}
            end;
          end;
        end;


        if (OpombaT<>'') OR (OpombaR<>'') OR (OpombaD1<>'') OR (OpombaG<>'') OR (OpombaZ<>'') OR (sqlRezerv_dolocPROMO_KODA.AsString<>'') then begin

          Detail.Height := 38;

          if (OpombaT<>'') then
            QRMemo1.Lines.Text := OpombaT
          else
            QRMemo1.Lines.Text := '';

          if (OpombaR<>'') then
            QRMemo1.Lines.Text := QRMemo1.Lines.Text + OpombaR;

          if (OpombaD1<>'') then
            QRMemo1.Lines.Text := QRMemo1.Lines.Text + OpombaD1;

          if (OpombaD2<>'') then
            QRMemo1.Lines.Text := QRMemo1.Lines.Text + OpombaD2;

          if (OpombaG<>'') then
            QRMemo1.Lines.Text := QRMemo1.Lines.Text + OpombaG;

          if (OpombaZ<>'') then
            QRMemo1.Lines.Text := QRMemo1.Lines.Text + OpombaZ;
        end
        else begin
          QRMemo1.Lines.Text := '';
          if (Recepcija_prm = 'BLED_GHT') or (Recepcija_prm='PALACE') or (Recepcija_prm='HIT') or (Recepcija_prm='LARIX') then
            Detail.Height := 38
          else
            Detail.Height := 26;
        end;

//        if KompletOK and ((OpombaR<>'') OR (OpombaD1<>'')) then begin
//
//          Detail.Height := 38;
//
//          if (OpombaR<>'') then
//            QRMemo1.Lines.Text := OpombaR
//          else
//            QRMemo1.Lines.Text := '';
//
//          if (OpombaD1<>'') then
//            QRMemo1.Lines.Text := QRMemo1.Lines.Text + OpombaD1;
//
//          if (OpombaD2<>'') then
//            QRMemo1.Lines.Text := QRMemo1.Lines.Text + OpombaD2;
//
//        end
//        else begin
//          QRMemo1.Lines.Text := '';
//          if (Recepcija_prm = 'BLED_GHT') or (Recepcija_prm='PALACE') or (Recepcija_prm='HIT') or (Recepcija_prm='LARIX') then
//            Detail.Height := 38
//          else
//            Detail.Height := 26;
//        end;

      end;


      QRSubDetail2.Enabled := true;

      QRBand5.Enabled := SobeStolpic_prm;
      QRSubDetail1.Enabled := SobeStolpic_prm;
      QRBand2.Enabled := SobeStolpic_prm;

//      GroupHeaderBand1.Enabled := not SobeStolpic_prm;
      QRSubDetail3.Enabled := not SobeStolpic_prm;
      GroupFooterBand1.Enabled := not SobeStolpic_prm;

      QRSubDetail4.Enabled := Recepcija_prm = 'CATEZ';

      if Recepcija_prm='CATEZ' then begin

        if not sqlSobeRezervacije.Eof then begin
          sqlSobeRezervacije.Next;

          if not sqlSobeRezervacije.Eof then begin
            sqlSobeRezervacije.Prior;
            QRDBInfo.Enabled := false;
          end
          else begin
            QRDBInfo.Enabled := true;
            QRBand5.Enabled := false;
            QRSubDetail1.Enabled := false;
            QRBand2.Enabled := false;

//            GroupHeaderBand1.Enabled := false;
            QRSubDetail3.Enabled := false;
            GroupFooterBand1.Enabled := false;

            Detail.Height := 38;
          end;
        end;

        if sqlRezerv_dolocStBivanj.AsInteger > 0 then begin
          QRDBText19.Enabled := true;
          Detail.Height := 38;
        end
        else
          QRDBText19.Enabled := false;

      end;

      QRMemo3.Lines.Text := '';
      if (not g_ModulOpombe) AND (sqlRezerv_dolocPOGODBA_ID.AsInteger <> 0) AND (ID_oper=3) then begin
        dmSQLL:=TdmSql.Create(self);
        Params[0] := sqlRezerv_dolocPOGODBA_ID.AsInteger;
        dmSQLL.QueryPrm('select OPOMBE,OPOMBA2 from POGODBA where POGODBA_ID=:pog', 'dbRecepc',Params);
        if (not dmSQLL.Prazno) AND (TrimS(dmSQLL.SQL.FieldByName('OPOMBE').AsString,#13#10) <> '') then begin
          QRMemo3.Lines.Text := TrimS(dmSQLL.SQL.FieldByName('OPOMBE').AsString,#13#10);

          if (TrimS(dmSQLL.SQL.FieldByName('OPOMBA2').AsString,#13#10) <> '') then
            QRMemo3.Lines.Text := QRMemo3.Lines.Text + TrimS(dmSQLL.SQL.FieldByName('OPOMBA2').AsString,#13#10);

          ChildBand1.Enabled := true;
        end;
        dmSQLL.Free;
        dmSQLL:=Nil;
      end;
    {  if (sqlRezerv_dolocGOST_ID.AsInteger <> 0) AND (ID_oper=3) then begin
        dmSQL.Query('select OPOMBA from GOST where GOST_ID='+IntToStr(sqlRezerv_dolocGOST_ID.AsInteger), 'dbRecepc');
        if (not dmSQL.Prazno) AND (TrimS(dmSQL.SQL.FieldByName('OPOMBA').AsString,#13#10) <> '') then begin
          QRMemo3.Lines.Text := QRMemo3.Lines.Text + TrimS(dmSQL.SQL.FieldByName('OPOMBA').AsString,#13#10);
          ChildBand1.Enabled := true;
        end;
      end;  }


    end
    else begin
      PrintBand := false;
      QRSubDetail1.Enabled := false;
      QRSubDetail2.Enabled := false;
//      GroupHeaderBand1.Enabled := false;
      QRSubDetail3.Enabled := false;
      QRSubDetail4.Enabled := false;
    end;
end;

procedure TQRListRezerv.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  I : integer;
begin
  SkupRezerv.Caption := IntToStr(SkupajRezerv);
  SkupSobe.Caption := IntToStr(SkupajSobe);
  SkupOsebe.Caption := IntToStr(SkupajOsebe);
  SkupOtrok.Caption := IntToStr(SkupajOtrok);
  SkupNocitev.Caption := IntToStr(SkupajNocitev);
  SkupPromet.Caption := Trim(FormatFloat('###,###,##0.00',SkupajPromet));

  QRMemo2.Lines.Text := '';
  for I:=0 to dmListe.SeznamPoTipih.Count-1 do
    QRMemo2.Lines.Text := QRMemo2.Lines.Text +
          RPad(NazivTipaSobe(StrToInt(dmListe.SeznamPoTipih.strings[I])),22) +
          RPad(IntToStr(TPodatki(dmListe.SeznamPoTipih.Objects[I]).Rez),10)+
          RPad(IntToStr(TPodatki(dmListe.SeznamPoTipih.Objects[I]).Sob),10)+
          RPad(IntToStr(TPodatki(dmListe.SeznamPoTipih.Objects[I]).Oseb),10)+
          RPad(IntToStr(TPodatki(dmListe.SeznamPoTipih.Objects[I]).Otrok),10)+
          RPad(IntToStr(TPodatki(dmListe.SeznamPoTipih.Objects[I]).Noci),6)+#13;

   { QRMemo2.Lines.Text := QRMemo2.Lines.Text +
          RPad(NazivTipaSobe(StrToInt(dmListe.SeznamPoTipih.strings[I])),22) +
          RPad(IntToStr(Integer(dmListe.SeznamPoTipih.Objects[I]) mod 100000),10)+
          RPad(IntToStr(Integer(dmListe.SeznamPoTipih.Objects[I]) div 100000),6)+#13;}
end;

procedure TQRListRezerv.StRezPrint(sender: TObject; var Value: string);
begin
  with dmListe do
    Value := IntToStr(sqlRezerv_dolocREZERVACIJA_ID.AsInteger) + '/' +
             IntToStr(sqlRezerv_dolocDOLOCILO_ID.AsInteger);
end;

procedure TQRListRezerv.QRSubDetail1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  I : integer;
begin
  Soba_1.Caption := '';
  Soba_2.Caption := '';
  Soba_3.Caption := '';
  Soba_4.Caption := '';
  Soba_5.Caption := '';
  Soba_6.Caption := '';

  Kol_1.Caption := '';
  Kol_2.Caption := '';
  Kol_3.Caption := '';
  Kol_4.Caption := '';
  Kol_5.Caption := '';
  Kol_6.Caption := '';

  Ime_1.Caption := '';
  Ime_2.Caption := '';
  Ime_3.Caption := '';
  Ime_4.Caption := '';
  Ime_5.Caption := '';
  Ime_6.Caption := '';

  if (frmListaRezerv.rgPrikaz.ItemIndex = 0) AND
     (sqlSobeRezervacijeKOLIKO_OSEB.AsInteger <= sqlSobeRezervacijeKORISTI_OSEB.AsInteger) then
    PrintBand := false
  else
    PrintBand := true;


  for I:=1 to 6 do begin

    while (not sqlSobeRezervacije.Eof) AND (frmListaRezerv.rgPrikaz.ItemIndex = 0) AND
          (sqlSobeRezervacijeKOLIKO_OSEB.AsInteger <= sqlSobeRezervacijeKORISTI_OSEB.AsInteger) do
      sqlSobeRezervacije.Next;

    if not sqlSobeRezervacije.Eof then begin
      case I of
        1 : begin
              Soba_1.Caption := IntToStr(sqlSobeRezervacijePROSTOR_ID.AsInteger);
              Kol_1.Caption := IntToStr(sqlSobeRezervacijeKOLIKO_OSEB.AsInteger);
              if dmListe.sqlRezerv_dolocNAZIV_OSEBA.AsString <> sqlSobeRezervacijeNAZIV_OSEBA.AsString then
                Ime_1.Caption := sqlSobeRezervacijeNAZIV_OSEBA.AsString;
            end;
        2 : begin
              Soba_2.Caption := IntToStr(sqlSobeRezervacijePROSTOR_ID.AsInteger);
              Kol_2.Caption := IntToStr(sqlSobeRezervacijeKOLIKO_OSEB.AsInteger);
              if dmListe.sqlRezerv_dolocNAZIV_OSEBA.AsString <> sqlSobeRezervacijeNAZIV_OSEBA.AsString then
                Ime_2.Caption := sqlSobeRezervacijeNAZIV_OSEBA.AsString;
            end;
        3 : begin
              Soba_3.Caption := IntToStr(sqlSobeRezervacijePROSTOR_ID.AsInteger);
              Kol_3.Caption := IntToStr(sqlSobeRezervacijeKOLIKO_OSEB.AsInteger);
              if dmListe.sqlRezerv_dolocNAZIV_OSEBA.AsString <> sqlSobeRezervacijeNAZIV_OSEBA.AsString then
                Ime_3.Caption := sqlSobeRezervacijeNAZIV_OSEBA.AsString;
            end;
        4 : begin
              Soba_4.Caption := IntToStr(sqlSobeRezervacijePROSTOR_ID.AsInteger);
              Kol_4.Caption := IntToStr(sqlSobeRezervacijeKOLIKO_OSEB.AsInteger);
              if dmListe.sqlRezerv_dolocNAZIV_OSEBA.AsString <> sqlSobeRezervacijeNAZIV_OSEBA.AsString then
                Ime_4.Caption := sqlSobeRezervacijeNAZIV_OSEBA.AsString;
            end;
        5 : begin
              Soba_5.Caption := IntToStr(sqlSobeRezervacijePROSTOR_ID.AsInteger);
              Kol_5.Caption := IntToStr(sqlSobeRezervacijeKOLIKO_OSEB.AsInteger);
              if dmListe.sqlRezerv_dolocNAZIV_OSEBA.AsString <> sqlSobeRezervacijeNAZIV_OSEBA.AsString then
                Ime_5.Caption := sqlSobeRezervacijeNAZIV_OSEBA.AsString;
            end;
        6 : begin
              Soba_6.Caption := IntToStr(sqlSobeRezervacijePROSTOR_ID.AsInteger);
              Kol_6.Caption := IntToStr(sqlSobeRezervacijeKOLIKO_OSEB.AsInteger);
              if dmListe.sqlRezerv_dolocNAZIV_OSEBA.AsString <> sqlSobeRezervacijeNAZIV_OSEBA.AsString then
                Ime_6.Caption := sqlSobeRezervacijeNAZIV_OSEBA.AsString;
            end;
      end;
    end;


    if (not sqlSobeRezervacije.Eof) AND (I<6) then
      sqlSobeRezervacije.Next;
  end;
end;

procedure TQRListRezerv.QRSubDetail3BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if sqlSobeRezervacijeKORISTI_OSEB.AsInteger > 0 then begin
    QRLabel51.Enabled := true;
    QRDBText5.Enabled := true;
  end
  else begin
    QRLabel51.Enabled := false;
    QRDBText5.Enabled := false;
  end;
end;

procedure TQRListRezerv.sqlStoritveRezervacijeCalcFields(
  DataSet: TDataSet);
var
  C_ai : LongInt;
begin
  with dmListe do begin
    sqlStoritveRezervacije['Naziv storitve'] := NazivStoritve(sqlStoritveRezervacijeVRSTA_STORITVE.AsInteger,
                                                              sqlStoritveRezervacijeSTORITEV_ID.AsInteger);

    sqlStoritveRezervacije['Oznaka'] := OznakaValute(sqlStoritveRezervacijeVALUTA_ID.AsInteger);

    if sqlStoritveRezervacijeVRSTA_STORITVE.AsInteger > Dajatve then begin
      sqlStoritveRezervacije['Koliko'] := sqlStoritveRezervacijeKOLICINA.AsInteger;
      if sqlStoritveRezervacijeOBLIKA_STORITVE.AsInteger = 1 then
        sqlStoritveRezervacije['Oblika'] := Stor_traja_str
      else
        sqlStoritveRezervacije['Oblika'] := Stor_kolic_str;
    end
    else if sqlStoritveRezervacijeVRSTA_STORITVE.AsInteger = Dajatve then begin
      sqlStoritveRezervacije['Koliko'] := sqlStoritveRezervacijeKOLICINA.AsInteger;
      sqlStoritveRezervacije['Oblika'] := '';
    end
    else
      sqlStoritveRezervacije['Oblika'] := '';

    if sqlStoritveRezervacijeCENIK_AI.AsInteger <> 0 then
      sqlStoritveRezervacije['CenaStor'] := sqlStoritveRezervacijeCENA.AsFloat
    else
      sqlStoritveRezervacije['CenaStor'] := CenaStoritveNaDan(sqlStoritveRezervacijePOGODBA_ID.AsInteger,frmListaRezerv.IzbraniObrat,
                                                              sqlStoritveRezervacijeVRSTA_STORITVE.AsInteger,
                                                              sqlStoritveRezervacijeSTORITEV_ID.AsInteger,
                                                              sqlStoritveRezervacijeVALUTA_ID.AsInteger,
                                                              sqlRezerv_doloc['DATUM_ZAC'],C_ai);
  end;
end;

procedure TQRListRezerv.lbl_TGPrint(sender: TObject; var Value: String);
var
  NacObrac,vrstacenik:integer;
  TG,TP : string;
begin

  TG := NazivTipaGosta(dmListe.sqlRezerv_dolocTIP_GOST_ID.AsInteger, NacObrac,vrstacenik);

  Value := TG;

  if TipPrograma_prm then begin
    TP := NazivTipaPrograma(dmListe.sqlRezerv_dolocTIP_PROGRAM_ID.AsInteger,vrstacenik);
    Value := Value + '  -  ' + TP;
  end;
end;

procedure TQRListRezerv.Skup_TGBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  TGRezerv.Caption := IntToStr(TG_Rezerv);
  TGSobe.Caption := IntToStr(TG_Sobe);
  TGOsebe.Caption := IntToStr(TG_Osebe);
  TGOtrok.Caption := IntToStr(TG_Otrok);
  TGNocitev.Caption := IntToStr(TG_Nocitev);
  TGPromet.Caption := Trim(FormatFloat('###,###,##0.00',TG_Promet));
end;

procedure TQRListRezerv.Group_TGBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  TG_Rezerv := 0;
  TG_Sobe := 0;
  TG_Osebe := 0;
  TG_Otrok := 0;
  TG_Nocitev := 0;
  TG_Promet := 0;
end;

procedure TQRListRezerv.QRLabel32Print(sender: TObject; var Value: String);
var
  vrstacenik:integer;
begin
  if (not KompletOK) AND TipPrograma_prm then
    Value := NazivTipaPrograma(dmListe.sqlRezerv_dolocTIP_PROGRAM_ID.AsInteger,vrstacenik)
  else
    Value := '';
end;

procedure TQRListRezerv.QRDBText14Print(sender: TObject;
  var Value: String);
begin
  if Value <> '' then
    Value := 'Pog. '+Value;
end;

procedure TQRListRezerv.Datum_prihPrint(sender: TObject;
  var Value: String);
begin
  if Frac(dmListe.sqlRezerv_dolocDATUM_ZAC.AsDateTime) <> 0 then
    Value := FormatDateTime('dd.mm.yyyy hh:nn', dmListe.sqlRezerv_dolocDATUM_ZAC.AsDateTime);
end;

end.
