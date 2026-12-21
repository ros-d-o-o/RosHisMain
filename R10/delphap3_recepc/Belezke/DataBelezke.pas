unit DataBelezke;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Wwdatsrc, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmBelezke = class(TDataModule)
    sqlBujenje: TFDQuery;
    dsBujenje: TDataSource;
    sqlBujenjeBUJENJE_AI: TFloatField;
    sqlBujenjeOBRAT_ID: TFloatField;
    sqlBujenjePRIJAVA_ID: TFloatField;
    sqlBujenjePROSTOR_ID: TFloatField;
    sqlBujenjeDATUM_URA: TDateTimeField;
    sqlBujenjeOSEBA_ID: TFloatField;
    sqlBujenjeSTATUS: TStringField;
    sqlBujenjeImeGosta: TStringField;
    sqlBujenjePRENOS: TStringField;
    sqlPozabljeni: TFDQuery;
    sqlPozabljeniPOZABLJENI_AI: TFloatField;
    sqlPozabljeniOBRAT_ID: TFloatField;
    sqlPozabljeniIMEGOSTA: TStringField;
    sqlPozabljeniPROSTOR_ID: TFloatField;
    sqlPozabljeniDATUM_URA: TDateTimeField;
    sqlPozabljeniSTATUS: TStringField;
    sqlPozabljeniOPOMBA: TStringField;
    sqlPozabljeniOPIS: TStringField;
    sqlPozabljeniIMEDVIGNIL: TStringField;
    sqlPozabljeniOSEBA_ID: TFloatField;
    dsPozabljeni: TDataSource;
    sqlPozabljeniOpisStatus: TStringField;
    sqlSporocila: TFDQuery;
    dsSporocila: TDataSource;
    sqlSporocilaSPOROCILA_AI: TFloatField;
    sqlSporocilaOBRAT_ID: TFloatField;
    sqlSporocilaIMEGOSTA: TStringField;
    sqlSporocilaPROSTOR_ID: TFloatField;
    sqlSporocilaDATUM_URA: TDateTimeField;
    sqlSporocilaSTATUS: TStringField;
    sqlSporocilaOPIS: TStringField;
    sqlSporocilaOSEBA_ID: TFloatField;
    sqlSporocilaOpisStatus: TStringField;
    sqlDepo: TFDQuery;
    StringField4: TStringField;
    dmDepo: TDataSource;
    sqlDepoDEPO_AI: TFloatField;
    sqlDepoOBRAT_ID: TFloatField;
    sqlDepoIMEGOSTA: TStringField;
    sqlDepoPROSTOR_ID: TFloatField;
    sqlDepoDATUM_URA: TDateTimeField;
    sqlDepoSTATUS: TStringField;
    sqlDepoOPIS: TStringField;
    sqlDepoOSEBA_ID: TFloatField;
    sqlPozabljeniVpisal: TStringField;
    sqlPozabljeniGOST_ID: TFloatField;
    sqlSporocPYTV: TFDQuery;
    dsSporocPYTV: TDataSource;
    sqlSporocPYTVOBRAT_ID: TFloatField;
    sqlSporocPYTVPROSTOR_ID: TFloatField;
    sqlSporocPYTVIMEGOSTA: TStringField;
    sqlSporocPYTVDATUM_URA: TDateTimeField;
    sqlSporocPYTVDAT_PRI: TDateTimeField;
    sqlSporocPYTVSPOROCILO: TStringField;
    sqlSporocPYTVPRIJAVLJEN: TStringField;
    sqlSporocPYTVOpisStatus: TStringField;
    sqlNapakeSob: TFDQuery;
    dsNapakeSob: TwwDataSource;
    sqlNapakeSobOBRAT_ID: TFloatField;
    sqlNapakeSobPROSTOR_ID: TFloatField;
    sqlNapakeSobDATUM_VPISA: TDateTimeField;
    sqlNapakeSobNAPAKA_ID: TFloatField;
    sqlNapakeSobOSEBA_ID_VPISA: TFloatField;
    sqlNapakeSobSTATUS: TStringField;
    sqlNapakeSobDATUM_ZAC: TDateTimeField;
    sqlNapakeSobOSEBA_ID_ZAC: TFloatField;
    sqlNapakeSobDATUM_KON: TDateTimeField;
    sqlNapakeSobOSEBA_ID_KON: TFloatField;
    sqlNapakeSobOPOMBA: TStringField;
    sqlNapakeSobNazivNapake: TStringField;
    sqlNapakeSobNazivOsebaVpis: TStringField;
    sqlNapakeSobNazivOsebaZac: TStringField;
    sqlNapakeSobNazivOsebaKon: TStringField;
    sqlNapakeSobOpisStatus: TStringField;
    sqlBujenjeOpisStatus: TStringField;
    sqlPozabljeniIMEIZDAL: TStringField;
    sqlPozabljeniDATUMIZDAL: TDateTimeField;
    sqlSporocilaVpisal: TStringField;
    procedure sqlBujenjeCalcFields(DataSet: TDataSet);
    procedure sqlBujenjeNewRecord(DataSet: TDataSet);
    procedure dmBelezkeCreate(Sender: TObject);
    procedure sqlBujenjeBeforeEdit(DataSet: TDataSet);
    procedure sqlBujenjeAfterPost(DataSet: TDataSet);
    procedure sqlBujenjeBeforeDelete(DataSet: TDataSet);
    procedure sqlPozabljeniNewRecord(DataSet: TDataSet);
    procedure sqlPozabljeniCalcFields(DataSet: TDataSet);
    procedure sqlSporocilaNewRecord(DataSet: TDataSet);
    procedure sqlSporocilaCalcFields(DataSet: TDataSet);
    procedure sqlDepoNewRecord(DataSet: TDataSet);
    procedure sqlDepoCalcFields(DataSet: TDataSet);
    procedure sqlSporocPYTVCalcFields(DataSet: TDataSet);
    procedure sqlNapakeSobCalcFields(DataSet: TDataSet);
    procedure sqlNapakeSobNewRecord(DataSet: TDataSet);
    procedure sqlNapakeSobBeforePost(DataSet: TDataSet);
    procedure sqlNapakeSobBeforeDelete(DataSet: TDataSet);
  private
    { Private declarations }
    FTekociObrat : Integer;
    DatumOld   : TDateTime;
    ProstorOld : Integer;
    PrenosOld  : string;
  public
    { Public declarations }
    DatumOd,DatumDo : TDateTime;
    SeznamObratov : TStringList;

    property TekociObrat:Integer read FTekociObrat write FTekociObrat;
    procedure KreirajSeznamObratov;
    function PozicijaObrata(Obrat:Integer):Integer;
    function SifraObrataIzPozicije(Pozicija:Integer):Integer;
  end;

var
  dmBelezke: TdmBelezke;

  function NazivObrata(Sifra : LongInt) : string;
  function SobaZadnjePrijaveGosta(Gost : Double) : LongInt;

implementation

uses
  IniFiles, AppGlob, DataSQL, DataAutoincBuj, DataCheckPTT, DataAutoincPozab, 
  DataAutoincSporoc, DataAutoincDepo, UnitListeREC, UnitPrevod, Global_params,
  RecpGlob, DataKronologija;

{$R *.DFM}

procedure TdmBelezke.KreirajSeznamObratov;
var
  TipSTRM,OceObrat : Integer;
  KontrolaOce_prm,KontrolaFirma_prm : boolean;
  Stavek : string;
  Params : array[0..0] of Variant;
begin
  dmBelezke.TekociObrat := RecpGlob.TekociObrat;
  dmBelezke.SeznamObratov := RecpGlob.SeznamObratov;

//  TekociObrat := 1;
//  OceObrat := 1;
//  TipSTRM := 14;
//  KontrolaOce_prm := true;
//
//  if IniFileName<>'' then
//    with TIniFile.Create(IniFileName) do
//      begin
//        TekociObrat := ReadInteger('PARAMETRI','TekociObrat',1);
//        OceObrat    := ReadInteger('PARAMETRI','OceObrat',1);
//        TipSTRM     := ReadInteger('PARAMETRI','TipSTRM',14);
//        KontrolaOce_prm   := ReadString('PARAMETRI','KontrolaOce','1') = '1';
//        KontrolaFirma_prm := ReadString('PARAMETRI','KontrolaFirma','0') = '1';
//        Free;
//      end;
//
//  SeznamObratov := TStringList.Create;
//  SeznamObratov.Clear;
//
//  Stavek := 'select SM.STR_MESTO_ID, SM.NAZIV '+
//             ' from STR_MESTO SM, STR_MESTO T_SM '+
//            ' where T_SM.STR_MESTO_ID = :Obrat ';
//
//  if TipSTRM <> 0 then
//    Stavek := Stavek + ' and T_SM.TIP_STR_MESTO = SM.TIP_STR_MESTO ';
//
//  if KontrolaOce_prm then
//    Stavek := Stavek + ' and T_SM.OCE_STR_MESTO_ID = SM.OCE_STR_MESTO_ID ';
//
//  if KontrolaFirma_prm then
//    Stavek := Stavek + ' and T_SM.FIRMA = SM.FIRMA ';
//
//  Stavek := Stavek + ' order by SM.STR_MESTO_ID';
//
//  Params[0] := TekociObrat;
//  dmSQL.QueryPrm( Stavek, 'dbRecepc', Params);
//
//  while not dmSQL.SQL.EOF do
//    begin
//      SeznamObratov.AddObject(dmSQL.SQL.FieldByName('NAZIV').AsString,
//                              Pointer(dmSQL.SQL.FieldByName('STR_MESTO_ID').AsInteger));
//      dmSQL.SQL.Next;
//    end;
end;

function TdmBelezke.PozicijaObrata(Obrat:Integer):Integer;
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

function TdmBelezke.SifraObrataIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=SeznamObratov.Count) then
    Pozicija := 0;
  if SeznamObratov.Count=0 then
    Result := 0
  else
    Result := Integer(SeznamObratov.Objects[Pozicija]);
end;

function NazivObrata(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select NAZIV from STR_MESTO where STR_MESTO_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

function SobaZadnjePrijaveGosta(Gost : Double) : LongInt;
var
  Prijava : LongInt;
begin
  Result := 0;
  with dmBelezke do
    try
      dmSQL.Query('select Max(PRIJAVA_ID) as PRIJAVA from PRIJAVA '+
                  'where OBRAT_ID = '+IntToStr(TekociObrat) +
                   ' and PRIJAVLJEN<>'''+'S'+''''+
                   ' and GOST_ID='+FloatToStr(Gost), 'dbRecepc');

      if (not dmSQL.Prazno) then begin
        Prijava := dmSQL.SQL.FieldByName('PRIJAVA').AsInteger;

        dmSQL.Query('select PROSTOR_ID from PREMESTITEV where STATUS='+#39+'A'+#39+
                    ' and VRSTA_STORITVE=3 and PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
        if not dmSQL.Prazno then
          Result := dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger;

      end;
    except
    end;
end;

function NazivGosta_prijava(Prijava : LongInt) : string;
begin
  Result := '';
  with dmBelezke do
    try
      dmSQL.Query('select GOST.NAZIV from PRIJAVA,GOST where PRIJAVA.GOST_ID=GOST.GOST_ID and PRIJAVA.OBRAT_ID='+
                   IntToStr(TekociObrat)+' and PRIJAVA.PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
      if not dmSQL.Prazno then
        Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
    except
    end;
end;

procedure TdmBelezke.sqlBujenjeCalcFields(DataSet: TDataSet);
begin
  sqlBujenje['ImeGosta'] := NazivGosta_prijava(sqlBujenjePRIJAVA_ID.AsInteger);

  if sqlBujenjeSTATUS.AsString = '' then begin
    if sqlBujenjePRENOS.AsString = 'D' then
      sqlBujenje['OpisStatus'] := 'Naroèeno na REC.'
    else
      sqlBujenje['OpisStatus'] := 'Naroèeno na REC. (ni prenosa na centalo)'
  end
  else if sqlBujenjeSTATUS.AsString = 'S' then
    sqlBujenje['OpisStatus'] := 'Stornirano na REC.'

  else if Recepcija_prm='KRKA_ZDR' then begin

    if sqlBujenjeSTATUS.AsString = 'O' then
      sqlBujenje['OpisStatus'] := 'Naroèeno na TV'
    else if sqlBujenjeSTATUS.AsString = 'U' then
      sqlBujenje['OpisStatus'] := 'Ni potrjeno na TV'
    else if sqlBujenjeSTATUS.AsString = 'D' then
      sqlBujenje['OpisStatus'] := 'Potrjeno na TV'
    else if sqlBujenjeSTATUS.AsString = 'R' then
      sqlBujenje['OpisStatus'] := 'Potrjeno na REC.'
    else if sqlBujenjeSTATUS.AsString = 'C' then
      sqlBujenje['OpisStatus'] := 'Preklicano-spremenjeno';

  end
  else begin

    if sqlBujenjeSTATUS.AsString = 'A' then
      sqlBujenje['OpisStatus'] := 'Normalno javljanje'
    else if sqlBujenjeSTATUS.AsString = 'N' then
      sqlBujenje['OpisStatus'] := 'Klicani se ni javil'
    else if sqlBujenjeSTATUS.AsString = 'B' then
      sqlBujenje['OpisStatus'] := 'Telefonska linija je bila zasedena'
    else if sqlBujenjeSTATUS.AsString = 'O' then
      sqlBujenje['OpisStatus'] := 'Telefonska linija ni delovala'
    else if sqlBujenjeSTATUS.AsString = 'P' then
      sqlBujenje['OpisStatus'] := 'Programiranje bujenja'
    else if sqlBujenjeSTATUS.AsString = 'M' then
      sqlBujenje['OpisStatus'] := 'Sprememba bujenja'
    else if sqlBujenjeSTATUS.AsString = 'C' then
      sqlBujenje['OpisStatus'] := 'Preklic bujenja';

  end;

end;

procedure TdmBelezke.sqlBujenjeNewRecord(DataSet: TDataSet);
var
  Hour, Min, Sec, MSec: Word;
begin
  sqlBujenje['BUJENJE_AI'] := dmAIBujenje.NovaSifra('BUJENJE_AI');

  if DatumOd<=Date then begin
    DecodeTime(Now, Hour, Min, Sec, MSec);
    if Hour>7 then
       sqlBujenje['DATUM_URA'] := Date+1
    else
      sqlBujenje['DATUM_URA'] := Date;
  end
  else
    sqlBujenje['DATUM_URA'] := DatumOd;

  sqlBujenje['OBRAT_ID'] := TekociObrat;
  sqlBujenje['PRENOS'] := 'N';

  DatumOld   := 0;
  ProstorOld := 0;
  PrenosOld  := 'N';
end;

procedure TdmBelezke.sqlBujenjeBeforeEdit(DataSet: TDataSet);
begin
  DatumOld   := sqlBujenjeDATUM_URA.AsDateTime;
  ProstorOld := sqlBujenjePROSTOR_ID.AsInteger;
  PrenosOld  := sqlBujenjePRENOS.AsString;
end;

procedure TdmBelezke.dmBelezkeCreate(Sender: TObject);
begin
  sqlBujenje.Prepare;
  sqlPozabljeni.Prepare;
  sqlSporocila.Prepare;
  sqlDepo.Prepare;

  KreirajSeznamObratov;
end;

procedure TdmBelezke.sqlBujenjeAfterPost(DataSet: TDataSet);
begin
  if (ProstorOld <> 0) AND (PrenosOld = 'D') AND
     ((ProstorOld <> sqlBujenjePROSTOR_ID.AsInteger) OR
      (PrenosOld <> sqlBujenjePRENOS.AsString) OR
      (sqlBujenjeSTATUS.AsString = 'S')) AND
     (DatumOld>Now) then
    dmCheckPTT.SprostiBujenje(ProstorOld,TekociObrat,DatumOld);

  if (sqlBujenjePRENOS.AsString = 'D') AND (sqlBujenjeSTATUS.AsString <> 'S') AND
     (sqlBujenjeDATUM_URA.AsDateTime>Now) then
    dmCheckPTT.PostaviBujenje(sqlBujenjePROSTOR_ID.AsInteger,TekociObrat,sqlBujenjeDATUM_URA.AsDateTime);
end;

procedure TdmBelezke.sqlBujenjeBeforeDelete(DataSet: TDataSet);
begin
  if (sqlBujenjePRENOS.AsString = 'D') AND (sqlBujenjeSTATUS.AsString <> 'S') AND
     (sqlBujenjeDATUM_URA.AsDateTime>Now) then
    dmCheckPTT.SprostiBujenje(sqlBujenjePROSTOR_ID.AsInteger,TekociObrat,sqlBujenjeDATUM_URA.AsDateTime);
end;

procedure TdmBelezke.sqlPozabljeniNewRecord(DataSet: TDataSet);
begin
  sqlPozabljeni['POZABLJENI_AI'] := dmAIPozab.NovaSifra('POZABLJENI_AI');
  sqlPozabljeni['DATUM_URA'] := Now;
  sqlPozabljeni['OBRAT_ID'] := TekociObrat;
  sqlPozabljeni['OSEBA_ID'] := AppGlob.Uporabnik;
end;

procedure TdmBelezke.sqlPozabljeniCalcFields(DataSet: TDataSet);
begin
  if sqlPozabljeniSTATUS.AsString = 'I' then
    sqlPozabljeni['OpisStatus'] := PrevedenTekst('IZDAN')
  else
    sqlPozabljeni['OpisStatus'] := '';

  if sqlPozabljeniOSEBA_ID.AsInteger <> 0 then
    sqlPozabljeniVpisal.AsString := NazivOsebja(sqlPozabljeniOSEBA_ID.AsInteger);
end;

procedure TdmBelezke.sqlSporocilaNewRecord(DataSet: TDataSet);
begin
  sqlSporocila['SPOROCILA_AI'] := dmAISporoc.NovaSifra('SPOROCILA_AI');
  sqlSporocila['DATUM_URA'] := Now;
  sqlSporocila['OBRAT_ID'] := TekociObrat;
  sqlSporocila['OSEBA_ID'] := AppGlob.Uporabnik;
end;

procedure TdmBelezke.sqlSporocilaCalcFields(DataSet: TDataSet);
begin
  if sqlSporocilaSTATUS.AsString = 'I' then
    sqlSporocila['OpisStatus'] := PrevedenTekst('IZDANO')
  else
    sqlSporocila['OpisStatus'] := '';

  if sqlSporocilaOSEBA_ID.AsInteger <> 0 then
    sqlSporocilaVpisal.AsString := NazivOsebja(sqlSporocilaOSEBA_ID.AsInteger);
end;

procedure TdmBelezke.sqlDepoNewRecord(DataSet: TDataSet);
begin
  sqlDepo['DEPO_AI'] := dmAIDepo.NovaSifra('DEPO_AI');
  sqlDepo['DATUM_URA'] := Now;
  sqlDepo['OBRAT_ID'] := TekociObrat;
end;

procedure TdmBelezke.sqlDepoCalcFields(DataSet: TDataSet);
begin
  if sqlDepoSTATUS.AsString = 'I' then
    sqlDepo['OpisStatus'] := PrevedenTekst('IZDAN')
  else
    sqlDepo['OpisStatus'] := '';
end;

procedure TdmBelezke.sqlSporocPYTVCalcFields(DataSet: TDataSet);
begin
  if sqlSporocPYTVPRIJAVLJEN.AsString = 'A' then
    sqlSporocPYTV['OpisStatus'] := PrevedenTekst('Poslano')
  else if sqlSporocPYTVPRIJAVLJEN.AsString = 'X' then
    sqlSporocPYTV['OpisStatus'] := PrevedenTekst('V obdelavi')
  else if sqlSporocPYTVPRIJAVLJEN.AsString = 'Z' then
    sqlSporocPYTV['OpisStatus'] := PrevedenTekst('Prebrano')
  else
    sqlSporocPYTV['OpisStatus'] := '';
end;

procedure TdmBelezke.sqlNapakeSobBeforeDelete(DataSet: TDataSet);
var
  tekst : string;
begin
  tekst := 'BRISANJE NAPAKE SOBE - ';

  tekst := tekst +   ' Soba:' + IntToStr(sqlNapakeSobPROSTOR_ID.AsInteger)+
                     ' - ' + sqlNapakeSobNazivNapake.AsString+
                     '   ' + sqlNapakeSobOpisStatus.AsString+
                     ' Vpis ' + DateToStr(sqlNapakeSobDATUM_VPISA.AsDateTime);

  if dmBelezke.sqlNapakeSob['DATUM_ZAC'] <> null then
    tekst := tekst + ' Zaèetek ' + DateToStr(sqlNapakeSobDATUM_ZAC.AsDateTime);

  if dmBelezke.sqlNapakeSob['DATUM_KON'] <> null then
    tekst := tekst + ' Zakljuèek ' + DateToStr(sqlNapakeSobDATUM_KON.AsDateTime);

  tekst := tekst +   ' - ' + sqlNapakeSobOPOMBA.AsString;

  dmKronologija.VpisiKronologijo(sqlNapakeSobOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now, tekst);

end;

procedure TdmBelezke.sqlNapakeSobBeforePost(DataSet: TDataSet);
var
  tekst : string;
begin
  if sqlNapakeSob.State=dsInsert then
    tekst := 'VPIS NAPAKE SOBE     - '
  else
    tekst := 'SPREMEMBA NAPAKE SOBE- ';

  tekst := tekst +   ' Soba:' + IntToStr(sqlNapakeSobPROSTOR_ID.AsInteger)+
                     ' - ' + sqlNapakeSobNazivNapake.AsString+
                     '   ' + sqlNapakeSobOpisStatus.AsString+
                     ' Vpis ' + DateToStr(sqlNapakeSobDATUM_VPISA.AsDateTime);

  if dmBelezke.sqlNapakeSob['DATUM_ZAC'] <> null then
    tekst := tekst + ' Zaèetek ' + DateToStr(sqlNapakeSobDATUM_ZAC.AsDateTime);

  if dmBelezke.sqlNapakeSob['DATUM_KON'] <> null then
    tekst := tekst + ' Zakljuèek ' + DateToStr(sqlNapakeSobDATUM_KON.AsDateTime);

  tekst := tekst +   ' - ' + sqlNapakeSobOPOMBA.AsString;

  dmKronologija.VpisiKronologijo(sqlNapakeSobOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now, tekst);

end;

procedure TdmBelezke.sqlNapakeSobCalcFields(DataSet: TDataSet);
begin
  sqlNapakeSobNazivNapake.AsString := NazivNapake(sqlNapakeSobNAPAKA_ID.AsInteger);

  sqlNapakeSobNazivOsebaVpis.AsString := NazivOsebja(sqlNapakeSobOSEBA_ID_VPISA.AsInteger);
  if sqlNapakeSobOSEBA_ID_ZAC.AsInteger<>0 then
    sqlNapakeSobNazivOsebaZac.AsString := NazivOsebja(sqlNapakeSobOSEBA_ID_ZAC.AsInteger)
  else
    sqlNapakeSobNazivOsebaZac.AsString := '';

  if sqlNapakeSobOSEBA_ID_KON.AsInteger<>0 then
    sqlNapakeSobNazivOsebaKon.AsString := NazivOsebja(sqlNapakeSobOSEBA_ID_KON.AsInteger)
  else
    sqlNapakeSobNazivOsebaKon.AsString := '';

  if sqlNapakeSobSTATUS.AsString = '0' then
    sqlNapakeSobOpisStatus.AsString := PrevedenTekst('VPISANO')
  else if sqlNapakeSobSTATUS.AsString = '1' then
    sqlNapakeSobOpisStatus.AsString := PrevedenTekst('REŠEVANJE')
  else if sqlNapakeSobSTATUS.AsString = '2' then
    sqlNapakeSobOpisStatus.AsString := PrevedenTekst('ZAKLJUÈENO')
  else
    sqlNapakeSobOpisStatus.AsString := '';
end;

procedure TdmBelezke.sqlNapakeSobNewRecord(DataSet: TDataSet);
begin
  sqlNapakeSob['OBRAT_ID'] := TekociObrat;
  sqlNapakeSob['DATUM_VPISA'] := Now;
  sqlNapakeSob['OSEBA_ID_VPISA'] := AppGlob.Uporabnik;
  sqlNapakeSob['STATUS'] := '0';
end;

end.
