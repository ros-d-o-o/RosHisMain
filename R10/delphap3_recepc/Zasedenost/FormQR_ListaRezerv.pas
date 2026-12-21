unit FormQR_ListaRezerv;

// QuickReport simple list 
// - Connect a datasource to the QuickReport component
// - Put QRDBText components on the Detail band

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, ExtCtrls, DBCtrls, quickrpt, Qrctrls, Db, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TPodatki = class
    Rez  : LongInt;
    Sob  : LongInt;
    Oseb : LongInt;
    Noci : LongInt;
    Prom : Double;
    constructor Create(R,S,O,N:Integer;P:Double);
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
    StRez: TQRLabel;
    SkupRezerv: TQRLabel;
    SkupSobe: TQRLabel;
    SkupOsebe: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRMemo1: TQRMemo;
    QRSubDetail1: TQRSubDetail;
    QRDBText2: TQRDBText;
    QRBand2: TQRBand;
    sqlSobeRezervacije: TFDQuery;
    sqlSobeRezervacijePROSTOR_ID: TFloatField;
    sqlSobeRezervacijeKOLIKO_OSEB: TFloatField;
    sqlSobeRezervacijeKORISTI_OSEB: TFloatField;
    sqlSobeRezervacijeNAZIV_OSEBA: TStringField;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRLabel19: TQRLabel;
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
    QRBand4: TQRBand;
    QRLabel22: TQRLabel;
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
    QRMemo2: TQRMemo;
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
    procedure Naziv_obratePrint(sender: TObject; var Value: string);
    procedure Od_datumaPrint(sender: TObject; var Value: string);
    procedure Do_datumaPrint(sender: TObject; var Value: string);
    procedure ZacetObrokPrint(sender: TObject; var Value: string);
    procedure StRezPrint(sender: TObject; var Value: string);
    procedure QuickReportBeforePrint(Sender: TQuickRep;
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
  private
    { Private declarations }
    SkupajRezerv,SkupajSobe,SkupajOsebe,SkupajNocitev : LongInt;
    TG_Rezerv,TG_Sobe,TG_Osebe,TG_Nocitev : LongInt;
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
  DataZased, DataStor_Cenik, Global_params, FormListaRezerv, UnitListeREC, 
  StrFunc, DataSQL;

constructor TPodatki.Create(R,S,O,N:Integer;P:Double);
begin
  Rez  := R;
  Sob  := S;
  Oseb := O;
  Noci := N;
  Prom := P;
end;

procedure TiskajListoRezervacij(ID : byte);
begin
  with QRListRezerv,dmZased do begin
    SeznamPoTipih := TStringList.Create;
    SeznamPoTipih.Clear;

    ID_oper := ID;
    KompletOK := ID <> 2;

//    QRLabel18.Enabled := KompletOK;
//    QRLabel31.Enabled := not KompletOK;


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

{$R *.DFM}

procedure TQRListRezerv.Naziv_obratePrint(sender: TObject;
  var Value: string);
begin
  with dmZased do
    Value := NazivObrata(TekociObrat);
end;

procedure TQRListRezerv.Od_datumaPrint(sender: TObject; var Value: string);
begin
  with dmZased do
    Value := DateToStr(DatumOd);
end;

procedure TQRListRezerv.Do_datumaPrint(sender: TObject; var Value: string);
begin
  with dmZased do
    Value := DateToStr(DatumDo);
end;

procedure TQRListRezerv.ZacetObrokPrint(sender: TObject;
  var Value: string);
begin
  if KompletOK then begin
    if Value = 'Z' then
      Value := 'Zajtrk'
    else if Value = 'K' then
      Value := 'Kosilo'
    else if Value = 'V' then
      Value := 'Veèerja'
    else if Value = 'N' then
      Value := 'Noèitev';
  end;
end;

procedure TQRListRezerv.QuickReportBeforePrint(Sender: TQuickRep;
  var PrintReport: Boolean);
begin
  with dmZased do begin
    if frmListaRezerv.rgOblika.ItemIndex = 4 then begin
      Group_TG.Enabled := true;
      Skup_TG.Enabled := ID_oper=3;
    end
    else begin
      Group_TG.Enabled := false;
      Skup_TG.Enabled := false;
    end;


    if (DatumOd < Date) AND (DatumDo < Date) AND (frmListaRezerv.rgPrikaz.ItemIndex = 0) then
      Naslov.Caption := 'NON SHOW'
    else begin
      if Prevedi_prm then
        Naslov.Caption := 'LISTA DOLAZAKA - rezervacije'
      else
        Naslov.Caption := 'LISTA PRIHODOV - rezervacije';
    end;

    SeznamPoTipih.Clear;
    SeznamPoTipih.Sorted := True;

    SkupajRezerv := 0;
    SkupajSobe := 0;
    SkupajOsebe := 0;
    SkupajNocitev := 0;
    SkupajPromet := 0;


    TG_Rezerv := 0;
    TG_Sobe := 0;
    TG_Osebe := 0;
    TG_Nocitev := 0;
    TG_Promet := 0;

    sqlStoritveRezervacije.Close;
    sqlStoritveRezervacije.Open;

    sqlSobeRezervacije.Close;
    sqlSobeRezervacije.Open;

    if frmListaRezerv.rgPrikaz.ItemIndex = 0 then begin
      St_sob.DataField := 'Aktivnih_sob';
      St_oseb.DataField := 'Aktivnih_oseb';
      F_soba.Enabled := false;
      QRLabel13.Enabled := false;
    end
    else begin
      St_sob.DataField := 'KOLIKO_SOB';
      St_oseb.DataField := 'KOLIKO_OSEB';
      F_soba.Enabled := true;
      QRLabel13.Enabled := true;
    end;
  end;
end;

procedure TQRListRezerv.DetailBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Index,R,S,G,N : Integer;
  Sob,Oseb,Noci : Integer;
  Cena : Double;
  C_ai : LongInt;
  SS : string;
begin
  ChildBand1.Enabled := false;

//  CenaStor.Enabled := KompletOK;
//  QRDBText1.Enabled := KompletOK;
  QRLabel32.Enabled := not KompletOK;

  with dmZased do
    if (sqlRezerv_dolocSTATUS.value <> 'S') {AND (sqlRezerv_dolocSTATUS.value <> 'V')} then begin

      if frmListaRezerv.rgPrikaz.ItemIndex = 0 then begin
        Sob  := sqlRezerv_doloc['Aktivnih_sob'];
        Oseb := sqlRezerv_doloc['Aktivnih_oseb'];
        Noci := (Trunc(sqlRezerv_doloc['DATUM_KON'])-Trunc(sqlRezerv_doloc['DATUM_ZAC']))
                           * sqlRezerv_doloc['Aktivnih_oseb'];
      end
      else begin
        Sob  := sqlRezerv_doloc['KOLIKO_SOB'];
        Oseb := sqlRezerv_doloc['KOLIKO_OSEB'];
        Noci := (Trunc(sqlRezerv_doloc['DATUM_KON'])-Trunc(sqlRezerv_doloc['DATUM_ZAC']))
                           * sqlRezerv_doloc['KOLIKO_OSEB'];
      end;

      if SeznamPoTipih.Find(sqlRezerv_dolocTIP_PROSTORA.AsString, Index) then begin
        R := TPodatki(dmZased.SeznamPoTipih.Objects[Index]).Rez;
        S := TPodatki(dmZased.SeznamPoTipih.Objects[Index]).Sob;
        G := TPodatki(dmZased.SeznamPoTipih.Objects[Index]).Oseb;
        N := TPodatki(dmZased.SeznamPoTipih.Objects[Index]).Noci;
        SeznamPoTipih.Delete(Index);

        Inc(R);
        Inc(S,Sob);
        Inc(G,Oseb);
        Inc(N,Noci);

        SeznamPoTipih.AddObject(sqlRezerv_dolocTIP_PROSTORA.AsString,TObject(TPodatki.Create(R,S,G,N,0)));
      end
      else begin
        SeznamPoTipih.AddObject(sqlRezerv_dolocTIP_PROSTORA.AsString,TObject(TPodatki.Create(1,Sob,Oseb,Noci,0)));

        {SeznamPoTipih.AddObject(sqlRezerv_dolocTIP_PROSTORA.AsString,
                                Pointer(Sob*100000+Oseb));}
      end;


      Inc(SkupajRezerv);

      if frmListaRezerv.rgPrikaz.ItemIndex = 0 then begin
        SkupajSobe := SkupajSobe + sqlRezerv_doloc['Aktivnih_sob'];
        SkupajOsebe := SkupajOsebe + sqlRezerv_doloc['Aktivnih_oseb'];
        SkupajNocitev := SkupajNocitev +
                         ( (Trunc(sqlRezerv_doloc['DATUM_KON'])-Trunc(sqlRezerv_doloc['DATUM_ZAC']))
                           * sqlRezerv_doloc['Aktivnih_oseb']);
      end
      else begin
        SkupajSobe := SkupajSobe + sqlRezerv_doloc['KOLIKO_SOB'];
        SkupajOsebe := SkupajOsebe + sqlRezerv_doloc['KOLIKO_OSEB'];
        SkupajNocitev := SkupajNocitev +
                         ( (Trunc(sqlRezerv_doloc['DATUM_KON'])-Trunc(sqlRezerv_doloc['DATUM_ZAC']))
                           * sqlRezerv_doloc['KOLIKO_OSEB']);  {!!!!}
      end;
//      SkupajPromet := SkupajPromet + sqlRezerv_dolocPromet.AsFloat;

      Inc(TG_Rezerv);
      if frmListaRezerv.rgPrikaz.ItemIndex = 0 then begin
        TG_Sobe := TG_Sobe + sqlRezerv_doloc['Aktivnih_sob'];
        TG_Osebe := TG_Osebe + sqlRezerv_doloc['Aktivnih_oseb'];
        TG_Nocitev := TG_Nocitev +
                         ( (Trunc(sqlRezerv_doloc['DATUM_KON'])-Trunc(sqlRezerv_doloc['DATUM_ZAC']))
                           * sqlRezerv_doloc['Aktivnih_oseb']);
      end
      else begin
        TG_Sobe := TG_Sobe + sqlRezerv_doloc['KOLIKO_SOB'];
        TG_Osebe := TG_Osebe + sqlRezerv_doloc['KOLIKO_OSEB'];
        TG_Nocitev := TG_Nocitev +
                         ( (Trunc(sqlRezerv_doloc['DATUM_KON'])-Trunc(sqlRezerv_doloc['DATUM_ZAC']))
                           * sqlRezerv_doloc['KOLIKO_OSEB']);  {!!!!}
      end;
//      TG_Promet := TG_Promet + sqlRezerv_dolocPromet.AsFloat;



      if (sqlRezerv_doloc['Sif_OsnStoritev'] <> 0) AND (KompletOK) then begin
        if (sqlRezerv_dolocCENIK_AI.AsInteger <> 0) AND (sqlRezerv_dolocCENA.AsFloat <> 0) then
          Cena := sqlRezerv_dolocCENA.AsFloat
        else
//          Cena := CenaStoritveNaDan(sqlRezerv_dolocPogodbaID.AsInteger,TekociObrat,
//                                    Bivanje,sqlRezerv_doloc['Sif_OsnStoritev'],
//                                    sqlRezerv_dolocValutaID.AsInteger,
//                                    sqlRezerv_doloc['DATUM_ZAC'],C_ai);

        if SkrijPogodbeneCene(sqlRezerv_dolocPogodbaID.AsInteger) then
//          CenaStor.Caption := 'xxxxx'
        else
//          CenaStor.Caption := FormatFloat('##,###,##0.00', Cena);
      end
      else
//        CenaStor.Caption := '';

      if sqlRezerv_dolocZnesekAvansa.Value <> 0 then begin
//        Avans.Caption := FormatFloat('##,###,##0.00', sqlRezerv_doloc['ZnesekAvansa']);
      end
      else
//        Avans.Caption := '';

      if (sqlRezerv_doloc['OPOMBA']<>'') AND (sqlRezerv_doloc['OPOMBA']<>Null) then begin
        QRMemo1.Lines.Text := sqlRezerv_doloc['OPOMBA'];
        Detail.Height := 36;
      end
      else begin
        QRMemo1.Lines.Text := '';
        Detail.Height := 26;
      end;
      QRSubDetail1.Enabled := true;
      QRSubDetail2.Enabled := true;

      if (sqlRezerv_dolocPOGODBA_ID.AsInteger <> 0) AND (ID_oper=3) then begin
        dmSQL.Query('select OPOMBE from POGODBA where POGODBA_ID='+IntToStr(sqlRezerv_dolocPOGODBA_ID.AsInteger), 'dbRecepc');
        if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('OPOMBE').AsString <> '') then begin
          QRMemo3.Lines.Text := dmSQL.SQL.FieldByName('OPOMBE').AsString;
          ChildBand1.Enabled := true;
        end;
      end;
    end
    else begin
      PrintBand := false;
      QRSubDetail1.Enabled := false;
      QRSubDetail2.Enabled := false;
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
  SkupNocitev.Caption := IntToStr(SkupajNocitev);
  SkupPromet.Caption := Trim(FormatFloat('###,###,##0.00',SkupajPromet));

  QRMemo2.Lines.Text := '';
  for I:=0 to dmZased.SeznamPoTipih.Count-1 do
    QRMemo2.Lines.Text := QRMemo2.Lines.Text +
          RPad(NazivTipaSobe(StrToInt(dmZased.SeznamPoTipih.strings[I])),22) +
          RPad(IntToStr(TPodatki(dmZased.SeznamPoTipih.Objects[I]).Rez),10)+
          RPad(IntToStr(TPodatki(dmZased.SeznamPoTipih.Objects[I]).Sob),10)+
          RPad(IntToStr(TPodatki(dmZased.SeznamPoTipih.Objects[I]).Oseb),10)+
          RPad(IntToStr(TPodatki(dmZased.SeznamPoTipih.Objects[I]).Noci),6)+#13;

   { QRMemo2.Lines.Text := QRMemo2.Lines.Text +
          RPad(NazivTipaSobe(StrToInt(dmListe.SeznamPoTipih.strings[I])),22) +
          RPad(IntToStr(Integer(dmListe.SeznamPoTipih.Objects[I]) mod 100000),10)+
          RPad(IntToStr(Integer(dmListe.SeznamPoTipih.Objects[I]) div 100000),6)+#13;}
end;

procedure TQRListRezerv.StRezPrint(sender: TObject; var Value: string);
begin
  with dmZased do
    Value := IntToStr(sqlRezerv_dolocREZERVACIJA_ID.AsInteger) + '/' +
             IntToStr(sqlRezerv_dolocDOLOCILO_ID.AsInteger);
end;

procedure TQRListRezerv.QRSubDetail1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if (frmListaRezerv.rgPrikaz.ItemIndex = 0) AND
     (sqlSobeRezervacijeKOLIKO_OSEB.AsInteger <= sqlSobeRezervacijeKORISTI_OSEB.AsInteger) then
    PrintBand := false
  else
    PrintBand := true;

  if sqlSobeRezervacijeKORISTI_OSEB.AsInteger > 0 then begin
    QRLabel19.Enabled := true;
    QRDBText5.Enabled := true;
  end
  else begin
    QRLabel19.Enabled := false;
    QRDBText5.Enabled := false;
  end;
end;

procedure TQRListRezerv.sqlStoritveRezervacijeCalcFields(
  DataSet: TDataSet);
var
  C_ai : LongInt;
begin
  with dmZased do begin
    sqlStoritveRezervacije['Naziv storitve'] := NazivStoritve(sqlStoritveRezervacijeVRSTA_STORITVE.AsInteger,
                                                              sqlStoritveRezervacijeSTORITEV_ID.AsInteger);

    sqlStoritveRezervacije['Oznaka'] := OznakaValute(sqlStoritveRezervacijeVALUTA_ID.AsInteger);

    if sqlStoritveRezervacijeVRSTA_STORITVE.AsInteger in [5,6] then begin
      if sqlStoritveRezervacijeOBLIKA_STORITVE.AsInteger = 1 then
        sqlStoritveRezervacije['Oblika'] := 'trajajoèa'
      else begin
        sqlStoritveRezervacije['Oblika'] := 'kolièinska';
        sqlStoritveRezervacije['Koliko'] := sqlStoritveRezervacijeKOLICINA.AsInteger;
      end;
    end
    else
      sqlStoritveRezervacije['Oblika'] := '';

    if sqlStoritveRezervacijeCENIK_AI.AsInteger <> 0 then
      sqlStoritveRezervacije['CenaStor'] := sqlStoritveRezervacijeCENA.AsFloat
    else
      sqlStoritveRezervacije['CenaStor'] := CenaStoritveNaDan(sqlStoritveRezervacijePOGODBA_ID.AsInteger,TekociObrat,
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

  TG := NazivTipaGosta(dmZased.sqlRezerv_dolocTIP_GOST_ID.AsInteger, NacObrac,vrstacenik);

  Value := TG;

  if TipPrograma_prm then begin
    TP := NazivTipaPrograma(dmZased.sqlRezerv_dolocTIP_PROGRAM_ID.AsInteger,vrstacenik);
    Value := Value + '  -  ' + TP;
  end;
end;

procedure TQRListRezerv.Skup_TGBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  TGRezerv.Caption := IntToStr(TG_Rezerv);
  TGSobe.Caption := IntToStr(TG_Sobe);
  TGOsebe.Caption := IntToStr(TG_Osebe);
  TGNocitev.Caption := IntToStr(TG_Nocitev);
  TGPromet.Caption := Trim(FormatFloat('###,###,##0.00',TG_Promet));
end;

procedure TQRListRezerv.Group_TGBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  TG_Rezerv := 0;
  TG_Sobe := 0;
  TG_Osebe := 0;
  TG_Nocitev := 0;
  TG_Promet := 0;
end;

procedure TQRListRezerv.QRLabel32Print(sender: TObject; var Value: String);
var
  vrstacenik:integer;
begin
  if (not KompletOK) AND TipPrograma_prm then
    Value := NazivTipaPrograma(dmZased.sqlRezerv_dolocTIP_PROGRAM_ID.AsInteger,vrstacenik)
  else
    Value := '';
end;

end.
