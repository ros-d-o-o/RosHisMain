unit DataTipiProstorov;

interface

uses
  SysUtils, Windows, Classes, Graphics, Controls, Forms, Dialogs, DB, Wwdatsrc, 
  Wwtable, Wwquery, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmTipiProstorov = class(TDataModule)
    tblStrMesta: TFDTable;
    tblStrMestaSTR_MESTO_ID: TFloatField;
    tblStrMestaOCE_STR_MESTO_ID: TFloatField;
    tblStrMestaTIP_STR_MESTO: TFloatField;
    tblStrMestaNAZIV: TStringField;
    tblStrMestaPOD_NAZIV: TStringField;
    tblStrMestaNAS_ULICA: TStringField;
    tblStrMestaNAS_KRAJ: TStringField;
    tblStrMestaTEL: TStringField;
    tblStrMestaFAX: TStringField;
    tblStrMestaKON_OSEBA: TStringField;
    tblStrMestaDIREKTOR: TStringField;
    tblStrMestaZIRO: TStringField;
    tblStrMestaSKLIC: TStringField;
    tblStrMestaBPIZD_ID: TFloatField;
    tblStrMestaOPOMBA: TStringField;
    dsStrMesta: TDataSource;
    tblTipiGostov: TwwTable;
    tblTipiGostovTIP_GOST_ID: TFloatField;
    tblTipiGostovNAZIV: TStringField;
    tblTipiGostovNAC_OBR_STORITEV: TFloatField;
    tblTipiGostovVRSTA_CENIK: TFloatField;
    tblTipiGostovPREOBLACENJE: TFloatField;
    dsTipiGostov: TwwDataSource;
    tblVrsteProstorov: TwwTable;
    dsVrsteProstorov: TwwDataSource;
    tblTipiProstorov: TwwTable;
    dsTipiProstorov: TwwDataSource;
    tblTipiProstorovVRSTA_PROSTORA: TFloatField;
    tblTipiProstorovTIP_PROSTOR_ID: TFloatField;
    tblTipiProstorovNAZIV: TStringField;
    tblTipiProstorovST_LEZISC: TFloatField;
    tblTipiProstorovST_POM_LEZISC: TFloatField;
    tblTipiProstorovNazivVrsteProstora: TStringField;
    tblProstori: TwwTable;
    dsProstori: TwwDataSource;
    tblProstoriOBRAT_ID: TFloatField;
    tblProstoriVRSTA_PROSTORA: TFloatField;
    tblProstoriPROSTOR_ID: TFloatField;
    tblProstoriTIP_PROSTOR_ID: TFloatField;
    tblProstoriSTATUS_PROSTOR: TFloatField;
    tblProstoriNADSTROPJE: TFloatField;
    tblProstoriOPIS_LEGE: TStringField;
    tblProstoriOPREMA: TStringField;
    tblProstoriBIVANJE: TFloatField;
    tblProstoriTEL: TFloatField;
    tblProstoriKAPACITETA: TFloatField;
    tblProstoriNazivVrsteProstora: TStringField;
    tblProstoriNazivTipaProstora: TStringField;
    tblTipiProstorovLookup: TwwTable;
    StringField2: TStringField;
    tblOsebje: TwwTable;
    dsOsebje: TwwDataSource;
    tblOsebjeOSEBA_ID: TFloatField;
    tblOsebjeNAZIV: TStringField;
    tblOsebjeNAS_ULICA: TStringField;
    tblOsebjeNAS_POSTA: TStringField;
    tblOsebjeNAS_KRAJ: TStringField;
    tblOsebjeFUNKCIJA: TFloatField;
    tblOsebjeSTR_MESTO_ID: TFloatField;
    tblOsebjeKAD_NORMATIV: TStringField;
    tblOsebjeREG_ST_ZDRAVNIK: TFloatField;
    tblOsebjeSIS_KONTO: TStringField;
    tblValute: TwwTable;
    dsValute: TwwDataSource;
    tblValuteVALUTA_ID: TFloatField;
    tblValuteOZNAKA: TStringField;
    tblValuteNAZIV: TStringField;
    tblDrzave: TwwTable;
    dsDrzave: TwwDataSource;
    tblDrzaveDRZAVA_ID: TFloatField;
    tblDrzaveOZNAKA: TStringField;
    tblDrzaveNAZIV: TStringField;
    tblDrzaveVALUTA_ID: TFloatField;
    tblDrzaveOznakaValute: TStringField;
    tblKategorije: TwwTable;
    dsKategorije: TwwDataSource;
    tblTipiProstorovKATEGORIJA_ID: TFloatField;
    tblTipiProstorovNazivKategorije: TStringField;
    tblStrMestaNAS_POSTA: TStringField;
    tblStrMestaKNJIG_SIFRA: TStringField;
    tblOsebjeKNJIG_SIFRA: TStringField;
    tblDrzaveDRZAVA_ID_SURS: TFloatField;
    tblDrzaveNAZIV_SURS: TStringField;
    sqlInvr_update: TFDQuery;
    sqlInvr_insert: TFDQuery;
    tblTipiProstorovLookupVRSTA_PROSTORA: TFloatField;
    tblTipiProstorovLookupTIP_PROSTOR_ID: TFloatField;
    tblTipiProstorovLookupNAZIV: TStringField;
    tblTipiProstorovLookupST_LEZISC: TFloatField;
    tblTipiProstorovLookupST_POM_LEZISC: TFloatField;
    tblTipiProstorovLookupKATEGORIJA_ID: TFloatField;
    sqlUpdate_soba: TFDQuery;
    sqlUpdate_sobaKLJUCNO_POLJE: TFloatField;
    sqlUpdate_sobaOBRAT_ID: TFloatField;
    sqlUpdate_sobaTIP_PROSTOR_ID: TFloatField;
    sqlUpdate_sobaPROSTOR_ID: TFloatField;
    sqlUpdate_sobaDATUM: TDateTimeField;
    sqlUpdate_sobaKAPACITETA: TFloatField;
    sqlUpdate_sobaZASEDENO: TFloatField;
    sqlUpdate_sobaKAPACITETA_L: TFloatField;
    sqlUpdate_sobaZASEDENO_M: TFloatField;
    sqlUpdate_sobaZASEDENO_Z: TFloatField;
    sqlUpdate_sobaREZERVIRANO: TFloatField;
    sqlUpdate_sobaREZERVIRANO_M: TFloatField;
    sqlUpdate_sobaREZERVIRANO_Z: TFloatField;
    sqlUpdate_sobaPOTRJENO: TFloatField;
    sqlUpdate_sobaPOTRJENO_M: TFloatField;
    sqlUpdate_sobaPOTRJENO_Z: TFloatField;
    tblTipiProgramov: TwwTable;
    dsTipiProgramov: TwwDataSource;
    tblTipiProgramovTIP_PROGRAM_ID: TFloatField;
    tblTipiProgramovNAZIV: TStringField;
    tblJezikSkup: TwwTable;
    dsJezikSkup: TwwDataSource;
    tblJezikSkupJEZIKOVNA_SKUPINA: TFloatField;
    tblJezikSkupNAZIV: TStringField;
    tblDrzaveNazivJezikSkup: TStringField;
    tblDrzaveTITULA_M: TStringField;
    tblDrzaveTITULA_Z: TStringField;
    tblTipiProstorovNAZIV_POTRD: TStringField;
    tblProstoriRAJON: TStringField;
    tblDrzaveNAGOVOR_M: TStringField;
    tblDrzaveNAGOVOR_Z: TStringField;
    tblDrzaveNARODNOST: TStringField;
    tblOsebjeUPORABNISKO_IME: TStringField;
    sqlTG_Popust: TFDQuery;
    dsTG_Popust: TDataSource;
    sqlTG_PopustTIP_GOST_ID: TFloatField;
    sqlTG_PopustPOPUST_ID: TFloatField;
    sqlTG_PopustNazivPopusta: TStringField;
    sqlTG_PopustProcent: TFloatField;
    sqlTG_PopustStratus: TStringField;
    sqlTG_TG: TFDQuery;
    dsTG_TG: TDataSource;
    sqlTG_TGNazivTipaGosta: TStringField;
    sqlTG_TGPTIP_GOST_ID: TFloatField;
    sqlTG_TGTIP_GOST_ID: TFloatField;
    tblStatGosta: TwwTable;
    dsStatGosta: TwwDataSource;
    tblStatGostaSTATUS_GOSTA_ID: TStringField;
    tblStatGostaNAZIV: TStringField;
    tblTipiGostovMAXPOP_H: TFloatField;
    tblTipiGostovMAXPOP_D: TFloatField;
    tblTipiGostovMAXPOP_Z: TFloatField;
    sqlTG_PopustNazivTipaGosta: TStringField;
    sqlTG_PopustObracStor: TStringField;
    sqlTG_TGObracStor: TStringField;
    sqlTG_TGNazivPovTipGosta: TStringField;
    tblPlacila: TwwTable;
    dsPlacila: TwwDataSource;
    tblPlacilaTIP_PLACILO_ID: TFloatField;
    tblPlacilaTIP_PLACILO: TStringField;
    tblPlacilaKNJ_SIFRA: TStringField;
    tblPlacilaMETODA: TFloatField;
    tblPlacilaTIP_PARTNER: TFloatField;
    tblPlacilaZAVEZANEC: TFloatField;
    tblTipiProgramovSTORITEV_ID_ZDR: TFloatField;
    sqlTG_PopustOBRAT_ID: TFloatField;
    sqlTG_PopustODSTOTEK: TFloatField;
    sqlTG_PopustNazivObrata: TStringField;
    tblProstoriDAT_NEUPORAB_DO: TDateTimeField;
    tblProstoriOBRACUN_SOBE: TStringField;
    tblKategorijeKATEGORIJA_ID: TFloatField;
    tblKategorijeNAZIV: TStringField;
    tblKategorijeSTROSKOVNO_MESTO: TFloatField;
    tblProstoriOPOMBA: TStringField;
    tblTipiProgramovCENIK_ID: TFloatField;
    tblOsebjeODDELEK: TStringField;
    tblOsebjeTEL: TStringField;
    tblOsebjeFAX: TStringField;
    tblOsebjeEMAIL: TStringField;
    tblTipiProstorovSTORITEV_ID_SU: TFloatField;
    tblTipiProstorovSTORITEV_ID_DPL: TFloatField;
    tblTipiProdKanal: TwwTable;
    dsTipiProdKanal: TwwDataSource;
    tblTipiProdKanalTIP_PK_ID: TFloatField;
    tblTipiProdKanalNAZIV: TStringField;
    tblPrazniki: TwwTable;
    dsPrazniki: TwwDataSource;
    tblPraznikiDATUM: TDateTimeField;
    tblPraznikiOPIS: TStringField;
    tblDokumenti: TwwTable;
    dsDokumenti: TwwDataSource;
    tblDokumentiDOKUMENT_ID: TFloatField;
    tblDokumentiNAZIV: TStringField;
    tblPrehodi: TwwTable;
    dsPrehodi: TwwDataSource;
    tblPrehodiPREHOD_ID: TFloatField;
    tblPrehodiNAZIV: TStringField;
    tblPrehodiVRSTA: TStringField;
    tblTipiGostovNEAKTIVNO: TStringField;
    tblTipiGostovOPROSCEN: TStringField;
    tblTipiProgramovOPROSCEN: TStringField;
    tblTipiProgramovNEAKTIVNO: TStringField;
    tblTipiProdKanalNEAKTIVNO: TStringField;
    tblPlacilaKONTO_ID: TStringField;
    tblProstoriOZNAKA: TStringField;
    tblRegija: TwwTable;
    dsRegija: TwwDataSource;
    tblRegijaREGIJA_ID: TFloatField;
    tblRegijaNAZIV: TStringField;
    tblRegijaOPIS: TStringField;
    tblDrzaveREGIJA_ID: TFloatField;
    tblDrzavePRIVZET_JEZIK_SK: TFloatField;
    tblDrzaveNazivRegije: TStringField;
    tblPosta: TwwTable;
    dsPosta: TwwDataSource;
    tblPostaPOSTA_ID: TStringField;
    tblPostaNAZIVPOSTA: TStringField;
    tblPostaREGIJA_ID: TFloatField;
    tblPostaNazivRegije: TStringField;
    tblPonudbe: TwwTable;
    dsPonudbe: TwwDataSource;
    tblPonudbePONUDBA_ID: TFloatField;
    tblPonudbeNAZIV: TStringField;
    tblPonudbeOPIS: TStringField;
    tblStatGostaBIV_OD: TFloatField;
    tblStatGostaBIV_DO: TFloatField;
    tblStatGostaNOC_OD: TFloatField;
    tblStatGostaNOC_DO: TFloatField;
    tblPlacilaVRSTA_PLACILA: TFloatField;
    tblTipiProstorovSORT_ID: TFloatField;
    tblProstoriPAY_TV: TFloatField;
    tblNapake: TwwTable;
    dsNapake: TwwDataSource;
    tblNapakeNAPAKA_ID: TFloatField;
    tblNapakeNAZIV: TStringField;
    tblProstoriSTATUS_Z: TFloatField;
    tblTipiProgramovSTORITEV_ID_WEL: TFloatField;
    SaveExcel: TSaveDialog;
    tblPlacilaF_PLACILO: TStringField;
    tblPostaDRZAVA_ID: TFloatField;
    sqlDrzava: TFDQuery;
    sqlDrzavaNAZIV: TStringField;
    sqlDrzavaOZNAKA: TStringField;
    sqlDrzavaDRZAVA_ID: TFloatField;
    tblPostaNazivDrzave: TStringField;
    tblPlacilaST_KOPIJ: TFloatField;
    procedure DataModuleCreate(Sender: TObject);
    procedure tblProstoriNewRecord(DataSet: TDataSet);
    procedure tblTipiProstorovNewRecord(DataSet: TDataSet);
    procedure tblTipiGostovNewRecord(DataSet: TDataSet);
    procedure tblProstoriBeforeEdit(DataSet: TDataSet);
    procedure tblProstoriAfterPost(DataSet: TDataSet);
    procedure tblProstoriBeforeDelete(DataSet: TDataSet);
    procedure tblTipiProstorovAfterPost(DataSet: TDataSet);
    procedure tblTipiProstorovBeforeEdit(DataSet: TDataSet);
    procedure tblTipiProstorovBeforeDelete(DataSet: TDataSet);
    procedure sqlTG_PopustNewRecord(DataSet: TDataSet);
    procedure sqlTG_PopustCalcFields(DataSet: TDataSet);
    procedure sqlTG_TGNewRecord(DataSet: TDataSet);
    procedure sqlTG_TGCalcFields(DataSet: TDataSet);
    procedure tblPlacilaNewRecord(DataSet: TDataSet);
    procedure tblProstoriBeforePost(DataSet: TDataSet);
  private
    { private declarations }
    FTekociObrat : Integer;
    Vrsta_old, Tip_old, Soba_old, Kap_old, Status_old : Integer;
    SamoNastavitev : boolean;

    MejniDatum : TDateTime;
  public
    { public declarations }
    SeznamObratov : TStringList;
    property TekociObrat:Integer read FTekociObrat write FTekociObrat;
    procedure KreirajSeznamObratov;
    function PozicijaObrata(Obrat:Integer):Integer;
    function SifraObrataIzPozicije(Pozicija:Integer):Integer;
    function PodajImeExcel(IniDir,IniFileName : string; var ImeDat : string) : boolean;
  end;

var
  dmTipiProstorov: TdmTipiProstorov;

implementation

uses
  IniFiles, AppGlob, DataSQL, BazeROS, DataPopusti, UnitListeREC, Global_params;

{$R *.DFM}

procedure TdmTipiProstorov.KreirajSeznamObratov;
var
  TipSTRM,OceObrat : Integer;
  KontrolaOce_prm : boolean;
begin
  TekociObrat := 1;
  OceObrat := 1;
  TipSTRM := 14;
  KontrolaOce_prm := true;
  SamoNastavitev := false;

  if IniFileName<>'' then
    with TIniFile.Create(IniFileName) do
      begin
        TekociObrat := ReadInteger('PARAMETRI','TekociObrat',1);
        OceObrat    := ReadInteger('PARAMETRI','OceObrat',1);
        TipSTRM     := ReadInteger('PARAMETRI','TipSTRM',14);
        KontrolaOce_prm := ReadString('PARAMETRI','KontrolaOce','1') = '1';

        SamoNastavitev := ReadString('PARAMETRI','SAMO NASTAVITEV','0') = '1';

        Free;
      end;

  SeznamObratov := TStringList.Create;
  SeznamObratov.Clear;
  if KontrolaOce_prm then
    dmSQL.Query('select STR_MESTO_ID,NAZIV from STR_MESTO ' +
                 'where TIP_STR_MESTO='+IntToStr(TipSTRM) +
                  ' and OCE_STR_MESTO_ID='+IntToStr(OceObrat), 'dbRecepc')
  else
    dmSQL.Query('select STR_MESTO_ID,NAZIV from STR_MESTO ' +
                 'where TIP_STR_MESTO='+IntToStr(TipSTRM), 'dbRecepc');

  while not dmSQL.SQL.EOF do
    begin
      SeznamObratov.AddObject(dmSQL.SQL.FieldByName('NAZIV').AsString,
                              Pointer(dmSQL.SQL.FieldByName('STR_MESTO_ID').AsInteger));
      dmSQL.SQL.Next;
    end;
end;

function TdmTipiProstorov.PozicijaObrata(Obrat:Integer):Integer;
var
  I : integer;
begin
  Result := -1;
  for I:=0 to SeznamObratov.Count-1 do
    if Integer(SeznamObratov.Objects[I])=Obrat then
      begin
        Result := I;
        Exit;
      end;
end;

function TdmTipiProstorov.SifraObrataIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=SeznamObratov.Count) then
    Pozicija := 0;
  if SeznamObratov.Count=0 then
    Result := 0
  else
    Result := Integer(SeznamObratov.Objects[Pozicija]);
end;

procedure TdmTipiProstorov.DataModuleCreate(Sender: TObject);
begin
  tblStrMesta.Open;

  tblVrsteProstorov.Open;
  tblKategorije.Open;
  tblTipiProstorov.Open;
  tblTipiProstorovLookup.Open;
  tblProstori.Open;

  tblTipiGostov.Open;
  tblTipiProgramov.Open;
  tblTipiProdKanal.Open;
  {sqlTG_Popust.Open;}
  sqlTG_TG.Open;
  tblStatGosta.Open;

  tblValute.Open;
  tblOsebje.Open;
  tblJezikSkup.Open;
  tblDrzave.Open;
  tblPlacila.Open;
  tblPrazniki.Open;
  tblDokumenti.Open;
  tblPrehodi.Open;
  tblRegija.Open;
  sqlDrzava.Open;
  tblPosta.Open;
  tblPonudbe.Open;
  tblNapake.Open;

  KreirajSeznamObratov;
  MejniDatum := EncodeDate(1990, 01, 01);
end;

procedure TdmTipiProstorov.tblTipiProstorovNewRecord(DataSet: TDataSet);
begin
  tblTipiProstorov['VRSTA_PROSTORA'] := 0;
  tblTipiProstorov['ST_LEZISC'] := 0;
  tblTipiProstorov['KATEGORIJA_ID'] := 1;
  tblTipiProstorov['ST_POM_LEZISC'] := 0;

  Vrsta_old := 0;
  Tip_old   := 0;
  Kap_old  := 0;
end;

procedure TdmTipiProstorov.tblTipiGostovNewRecord(DataSet: TDataSet);
begin
  tblTipiGostov['NAC_OBR_STORITEV'] := 0;
  tblTipiGostov['VRSTA_CENIK'] := 0;
  tblTipiGostov['PREOBLACENJE'] := 7;
end;

{-----------------------------------------------------------------}

{----------- inverti ---------------------------------------------}

function KapacitetaTipa(Sifra : LongInt) : LongInt;
begin
  Result := 0;
  try
    dmSQL.Query('select ST_LEZISC,ST_POM_LEZISC from TIP_PROSTOR where '+
                       'VRSTA_PROSTORA=0 and '+
                       'TIP_PROSTOR_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('ST_LEZISC').AsInteger +
                dmSQL.SQL.FieldByName('ST_POM_LEZISC').AsInteger;
  except
  end;
end;


function PostaviKljucnoPolje(Obrat, Tip, Soba : LongInt; Datum : TDateTime) : Double;
var
  Divid,I : integer;
begin
  with dmTipiProstorov do begin
    if TP_TRI_Invert_prm then begin

      if Obrat > 99 then begin
        Divid := 1;
        for I := 2 to DigitInvert_prm do
          Divid := Divid * 10;

        Obrat := Obrat div Divid;

        Obrat := Obrat mod ModInvert_prm;
      end;


      if Soba < 0 then
        Soba := ABS(Soba) + 10000;

      if Datum > MejniDatum then
        Datum := Int(Datum) - Int(MejniDatum)
      else
        Datum := 0;

      Result := (Obrat * 1000000000000.0) +
                (Tip   * 1000000000.0   ) +
                (Soba  * 10000.0        ) +
                 Datum;

    end
    else begin
      if (Recepcija_prm='BLED_GHT') AND NoviTP_prm then begin
        if Obrat < 200000 then
          Obrat := ((Obrat div 1000)*10) + (Obrat mod 10)
        else
          Obrat := Obrat div 100;
      end
      else if Obrat > 99 then begin
        Divid := 1;
        for I := 2 to DigitInvert_prm do
          Divid := Divid * 10;

        Obrat := Obrat div Divid;

        Obrat := Obrat mod ModInvert_prm;
      end;

      if Soba < 0 then
        Soba := ABS(Soba) + 10000;

      if Datum > MejniDatum then
        Datum := Int(Datum) - Int(MejniDatum)
      else
        Datum := 0;

      Result := (Obrat * 100000000000.0) +
                (Tip   * 1000000000.0  ) +
                (Soba  * 10000.0       ) +
                 Datum;
    end;
  end;
end;


procedure UpdateInvertov_tip(Obrat,Tip,Soba,Kapaciteta : integer);
begin
  with dmTipiProstorov do begin
    dmBazeROS.dbRecepcija.StartTransaction;
    sqlInvr_update.close;
    sqlInvr_update.sql.clear;
    sqlInvr_update.sql.add('update INVERTI set KAPACITETA=KAPACITETA+' + IntToStr(Kapaciteta) +
                           ' where OBRAT_ID=' + IntToStr(Obrat) +
                           ' AND TIP_PROSTOR_ID=' + IntToStr(Tip) +
                           ' AND PROSTOR_ID=' + IntToStr(Soba) +
                           ' AND DATUM>='+FormatSQLDate(Date));
    sqlInvr_update.execSQL;
    dmBazeROS.dbRecepcija.Commit;
  end;
end;

procedure InsertInvertov(Obrat,Tip,Soba,Kapaciteta : integer);
var
  TekociDatum,KoncniDatum : TDateTime;
  KljucPolje : Double;
  Kapac,Kapac_L : Integer;

  procedure PodajZac_KonDatum;
  var
    Year, Month, Day : word;
  begin
    with dmTipiProstorov do begin
      TekociDatum := Date;
      DecodeDate(TekociDatum, Year, Month, Day);

      if SamoNastavitev then
        KoncniDatum := TekociDatum
      else
        KoncniDatum := EncodeDate(Year+1, 1, 1);
    end;
  end;

  procedure KopirajDoKonca;
  begin
    with dmTipiProstorov do begin
      dmBazeROS.dbRecepcija.StartTransaction;
      while TekociDatum <= KoncniDatum do begin
        try
          sqlInvr_insert.Close;
          sqlInvr_insert.ParamByName('KLJUCNO_POLJE').AsFloat := KljucPolje;
          sqlInvr_insert.ParamByName('OBRAT_ID').AsInteger := Obrat;
          sqlInvr_insert.ParamByName('TIP_PROSTOR_ID').AsInteger := Tip;
          sqlInvr_insert.ParamByName('PROSTOR_ID').AsInteger := Soba;
          sqlInvr_insert.ParamByName('DATUM').AsDateTime := TekociDatum;
          sqlInvr_insert.ParamByName('KAPACITETA').AsInteger := Kapac;
          sqlInvr_insert.ParamByName('KAPACITETA_L').AsInteger := Kapac_L;
          sqlInvr_insert.execSQL;
        except
        end;

        TekociDatum := TekociDatum + 1;
        KljucPolje := KljucPolje + 1;

      end;
      dmBazeROS.dbRecepcija.Commit;
    end;
  end;

begin
  with dmTipiProstorov do begin
    PodajZac_KonDatum;

    if Soba=0 then begin
      Kapac := 0;
      Kapac_L := Kapaciteta;
    end
    else begin
      Kapac := Kapaciteta;
      Kapac_L := 0;
    end;

    KljucPolje := PostaviKljucnoPolje(Obrat,Tip,Soba,TekociDatum);

    KopirajDoKonca;
  end;
end;

procedure UpdateInvertov_soba(Obrat,T_old,S_old, T_new,S_new : integer);
var
  TekociDatum,KoncniDatum : TDateTime;
  KljucPolje : Double;
  Kapaciteta : Integer;

  procedure PodajZac_KonDatum;
  var
    Year, Month, Day : word;
  begin
    with dmTipiProstorov do begin
      TekociDatum := Date;
      DecodeDate(TekociDatum, Year, Month, Day);
      KoncniDatum := EncodeDate(Year+1, 1, 1);
    end;
  end;

  procedure UpdateDoKonca;
  begin
    with dmTipiProstorov do begin
      dmBazeROS.dbRecepcija.StartTransaction;

      while not sqlUpdate_soba.Eof do begin
        try
          KljucPolje := PostaviKljucnoPolje(Obrat,T_new,S_new,sqlUpdate_soba['DATUM']);

          sqlUpdate_soba.Edit;
          sqlUpdate_soba['KLJUCNO_POLJE'] := KljucPolje;
          sqlUpdate_soba['TIP_PROSTOR_ID'] := T_new;
          sqlUpdate_soba['PROSTOR_ID'] := S_new;
          sqlUpdate_soba['KAPACITETA'] := Kapaciteta;
          sqlUpdate_soba.Post;
        except
          sqlUpdate_soba.Cancel;
        end;

        sqlUpdate_soba.Next;
      end;

      dmBazeROS.dbRecepcija.Commit;
    end;
  end;

begin
  with dmTipiProstorov do begin
    Kapaciteta := tblTipiProstorovLookupST_LEZISC.AsInteger +
                  tblTipiProstorovLookupST_POM_LEZISC.AsInteger;

    PodajZac_KonDatum;

    sqlUpdate_soba.Close;
    sqlUpdate_soba.ParamByName('Obrat').AsInteger := Obrat;
    sqlUpdate_soba.ParamByName('Tip').AsInteger := T_old;
    sqlUpdate_soba.ParamByName('Soba').AsInteger := S_old;
    sqlUpdate_soba.ParamByName('Datum').AsDateTime := TekociDatum;
    sqlUpdate_soba.Open;


    UpdateDoKonca;
  end;
end;

procedure DeleteInvertov(Obrat,Tip,Soba : integer);
begin
  with dmTipiProstorov do begin
    dmBazeROS.dbRecepcija.StartTransaction;
    sqlInvr_update.close;
    sqlInvr_update.sql.clear;
    sqlInvr_update.sql.add('delete INVERTI ' +
                           ' where OBRAT_ID=' + IntToStr(Obrat) +
                           ' AND TIP_PROSTOR_ID=' + IntToStr(Tip) +
                           ' AND PROSTOR_ID=' + IntToStr(Soba) +
                           ' AND DATUM>='+FormatSQLDate(Date));
    sqlInvr_update.execSQL;
    dmBazeROS.dbRecepcija.Commit;
  end;
end;

{-----------------------------------------------------------------}

procedure TdmTipiProstorov.tblProstoriNewRecord(DataSet: TDataSet);
begin
  tblProstori['OBRAT_ID'] := TekociObrat;
  tblProstori['VRSTA_PROSTORA'] := 0;
  tblProstori['TIP_PROSTOR_ID'] := 1;
  tblProstori['PROSTOR_ID'] := 0;
  tblProstori['STATUS_PROSTOR'] := 0;
  tblProstori['NADSTROPJE'] := 0;
  tblProstori['BIVANJE'] := 0;
  tblProstori['TEL'] := 0;
  tblProstori['STATUS_Z'] := tblProstori['STATUS_PROSTOR'];

  Vrsta_old := 0;
  Tip_old   := 0;
  Soba_old  := 0;
  Status_old:= 0;
end;

procedure TdmTipiProstorov.tblProstoriBeforePost(DataSet: TDataSet);
begin
  if (Status_old = 3) OR (tblProstoriSTATUS_PROSTOR.AsInteger = 3) then
    tblProstoriSTATUS_PROSTOR.AsInteger := Status_old;

  tblProstori['STATUS_Z'] := tblProstori['STATUS_PROSTOR'];
end;

procedure TdmTipiProstorov.tblProstoriBeforeEdit(DataSet: TDataSet);
begin
  Vrsta_old := tblProstoriVRSTA_PROSTORA.AsInteger;
  Tip_old   := tblProstoriTIP_PROSTOR_ID.AsInteger;
  Soba_old  := tblProstoriPROSTOR_ID.AsInteger;
  Status_old:= tblProstoriSTATUS_PROSTOR.AsInteger;
end;

procedure TdmTipiProstorov.tblProstoriAfterPost(DataSet: TDataSet);
var
  Kapaciteta : LongInt;
begin
  Kapaciteta := KapacitetaTipa(tblProstoriTIP_PROSTOR_ID.AsInteger);

  if (Vrsta_old=0) AND (Status_old<>3) AND
     ((Tip_old<>0) OR (Soba_old<>0)) then begin   {spreminjanje obstojecega}


    if (tblProstoriVRSTA_PROSTORA.AsInteger <> 0) OR  { ni soba }
       (tblProstoriSTATUS_PROSTOR.AsInteger = 3) then begin {neuporabna}   {samo brisanje starega}
      DeleteInvertov(TekociObrat,Tip_old,Soba_old);
      UpdateInvertov_tip(TekociObrat,Tip_old,0, -1);
    end
    else begin
      if (Tip_old<>tblProstoriTIP_PROSTOR_ID.AsInteger) OR
         (Soba_old<>tblProstoriPROSTOR_ID.AsInteger) then begin {potrebna sprememba}

        UpdateInvertov_soba(TekociObrat,Tip_old,Soba_old,
                                   tblProstoriTIP_PROSTOR_ID.AsInteger,tblProstoriPROSTOR_ID.AsInteger);
        if (Tip_old<>tblProstoriTIP_PROSTOR_ID.AsInteger) then begin {sprememba tipa}
          UpdateInvertov_tip(TekociObrat,Tip_old,0, -1);
          UpdateInvertov_tip(TekociObrat,tblProstoriTIP_PROSTOR_ID.AsInteger,0, 1);
        end;
      end;
    end;

  end

  else if (tblProstoriVRSTA_PROSTORA.AsInteger = 0) AND    {je soba}
          (tblProstoriSTATUS_PROSTOR.AsInteger <> 3) then begin  {ni neupodabna}   {postavitev novega}
    InsertInvertov(TekociObrat,tblProstoriTIP_PROSTOR_ID.AsInteger,tblProstoriPROSTOR_ID.AsInteger,Kapaciteta);
    UpdateInvertov_tip(TekociObrat,tblProstoriTIP_PROSTOR_ID.AsInteger,0, 1);
  end;
end;

procedure TdmTipiProstorov.tblProstoriBeforeDelete(DataSet: TDataSet);
begin
  DeleteInvertov(TekociObrat,tblProstoriTIP_PROSTOR_ID.AsInteger,tblProstoriPROSTOR_ID.AsInteger);
  UpdateInvertov_tip(TekociObrat,tblProstoriTIP_PROSTOR_ID.AsInteger,0, -1);    {znizanje kapacitet tipa}
end;

procedure TdmTipiProstorov.tblTipiProstorovAfterPost(DataSet: TDataSet);
var
  Kapaciteta : LongInt;
begin
  Kapaciteta := tblTipiProstorovST_LEZISC.AsInteger +
                tblTipiProstorovST_POM_LEZISC.AsInteger;

  if (Vrsta_old=0) AND (tblTipiProstorovVRSTA_PROSTORA.AsInteger=0) then begin
    if Tip_old=0 then
      InsertInvertov(TekociObrat,tblTipiProstorovTIP_PROSTOR_ID.AsInteger,0,Kapaciteta)

    else if (Tip_old<>tblTipiProstorovTIP_PROSTOR_ID.AsInteger) OR (Kap_old<>Kapaciteta) then begin
      DeleteInvertov(TekociObrat,Tip_old,0);
      InsertInvertov(TekociObrat,tblTipiProstorovTIP_PROSTOR_ID.AsInteger,0,Kapaciteta);
    end;
  end;
end;

procedure TdmTipiProstorov.tblTipiProstorovBeforeEdit(DataSet: TDataSet);
begin
  Vrsta_old := tblTipiProstorovVRSTA_PROSTORA.AsInteger;
  Tip_old   := tblTipiProstorovTIP_PROSTOR_ID.AsInteger;
  Kap_old   := tblTipiProstorovST_LEZISC.AsInteger +
               tblTipiProstorovST_POM_LEZISC.AsInteger
end;

procedure TdmTipiProstorov.tblTipiProstorovBeforeDelete(DataSet: TDataSet);
begin
  DeleteInvertov(TekociObrat,tblTipiProstorovTIP_PROSTOR_ID.AsInteger,0);
end;

procedure TdmTipiProstorov.sqlTG_PopustNewRecord(DataSet: TDataSet);
begin
  sqlTG_Popust['TIP_GOST_ID'] := 0;
  sqlTG_Popust['POPUST_ID'] := 0;
end;

procedure TdmTipiProstorov.sqlTG_PopustCalcFields(DataSet: TDataSet);
var
  Naz : string;
  NacObrac,vrstacenik:integer;
begin
  if TG_TP_popust_prm = 1 then
    Naz := NazivTipaPrograma(sqlTG_PopustTIP_GOST_ID.AsInteger, vrstacenik)
  else
    Naz := NazivTipaGosta(sqlTG_PopustTIP_GOST_ID.AsInteger, NacObrac,vrstacenik);

  sqlTG_Popust['NazivTipaGosta'] := Naz;

  if TG_TP_popust_prm = 0 then begin
    if NacObrac = 1 then
      sqlTG_Popust['ObracStor'] := 'Prosti raèun'
    else
      sqlTG_Popust['ObracStor'] := 'Hotelski raèun';
  end;

  sqlTG_Popust['NazivObrata'] := NazivSTR_MEST(sqlTG_PopustOBRAT_ID.AsInteger);

  with dmPopusti do begin
    dmSQL.Query('select POPUST.POPUST_ID, POPUST.NAZIV, POPUST.ODSTOTEK, VRSTA_STORITVE.NAZIV as VRSTA '+
                'from POPUST, VRSTA_STORITVE '+
                'where POPUST.STATUS = VRSTA_STORITVE.VRSTA_STORITVE '+
                 ' and POPUST.POPUST_ID ='+ IntToStr(sqlTG_PopustPOPUST_ID.AsInteger), 'dbRecepc');

    if not dmSQL.Prazno then begin
      sqlTG_Popust['NazivPopusta'] := dmSQL.SQL.FieldByName('NAZIV').AsString;
      sqlTG_Popust['Procent'] := dmSQL.SQL.FieldByName('ODSTOTEK').AsFloat;
      sqlTG_Popust['Stratus'] := dmSQL.SQL.FieldByName('VRSTA').AsString;
    end;
  end;
end;

procedure TdmTipiProstorov.sqlTG_TGNewRecord(DataSet: TDataSet);
begin
  sqlTG_TG['TIP_GOST_ID'] := 0;
  sqlTG_TG['PTIP_GOST_ID'] := 0;
end;

procedure TdmTipiProstorov.sqlTG_TGCalcFields(DataSet: TDataSet);
var
  Naz : string;
  NacObrac,vrstacenik:integer;
begin
  Naz := NazivTipaGosta(sqlTG_TGTIP_GOST_ID.AsInteger, NacObrac,vrstacenik);

  sqlTG_TG['NazivTipaGosta'] := Naz;
  if NacObrac = 1 then
    sqlTG_TG['ObracStor'] := 'Prosti raèun'
  else
    sqlTG_TG['ObracStor'] := 'Hotelski raèun';

  Naz := NazivTipaGosta(sqlTG_TGPTIP_GOST_ID.AsInteger, NacObrac,vrstacenik);
  sqlTG_TG['NazivPovTipGosta'] := Naz;
end;

procedure TdmTipiProstorov.tblPlacilaNewRecord(DataSet: TDataSet);
begin
  tblPlacila['TIP_PLACILO_ID'] := 0;
  tblPlacila['KNJ_SIFRA'] := 0;
  tblPlacila['METODA'] := 1;
  tblPlacila['TIP_PARTNER'] := 0;
  tblPlacila['ZAVEZANEC'] := 0;
end;

function TdmTipiProstorov.PodajImeExcel(IniDir,IniFileName : string; var ImeDat : string) : boolean;
begin
//  SaveExcel.Filter:='*.csv';
  SaveExcel.InitialDir := IniDir;
  SaveExcel.FileName := IniFileName;
  ImeDat := IniFileName;

  Result := SaveExcel.Execute AND (Length(SaveExcel.FileName)<>0);

  if Result then
    ImeDat := SaveExcel.FileName;

end;

end.
