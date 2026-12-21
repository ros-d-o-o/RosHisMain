unit RecpGlob;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmRecpGlob = class(TDataModule)
    tblStrMesta: TFDTable;
    tblStrMestaSTR_MESTO_ID: TFloatField;
    tblStrMestaNAZIV: TStringField;
    tblStrMestaTIP_STR_MESTO: TFloatField;
    tblStrMestaOCE_STR_MESTO_ID: TFloatField;
    sqlStatusRez: TFDQuery;
    sqlStatusRezSTATUS: TStringField;
    sqlStatusRezOPIS_1: TStringField;
    sqlStatusRezOPIS_2: TStringField;
    sqlStatusRezZASEDA: TStringField;
    sqlStatusRezOPCIJA: TFloatField;
    sqlStatusRezOBLIKA_OPCIJE: TFloatField;
    sqlStatusRezObr: TFDQuery;
    sqlStatusRezObrTIP_GOST_ID: TFloatField;
    sqlStatusRezObrOPCIJA: TFloatField;
    procedure dmRecpGlobCreate(Sender: TObject);
  private
    { Private declarations }
    procedure Inicializacija;
  public
    { Public declarations }
    procedure CommitAfterPost(DataSet: TDataSet);
    function NapolniSatusRez : string;
    function OpisStatusRezervacije(ID : integer; S : string) : string;
    function StatusRezNeZaseda(Status : string) : boolean;
    function StatusRezPotrjena(Status : string) : boolean;
    function JeStatusZOpcijo(Status : string) : boolean;
    function JeStatusOpcijeDatumPrihoda(Status : string) : boolean;
    function DolociDatumOpcije(Status : string; DatumRez : TDateTime; Obrat,RezId : Integer) : TDateTime;
    function DolociDatumOpcijeDatumPrihoda(Status : string; DatumRez,DatumDol : TDateTime; Obrat,TipGost : Integer) : TDateTime;
//    function KreirajSeznamObratovRezD(ID_obr : Integer) : boolean;
  end;

var
  dmRecpGlob: TdmRecpGlob;
  SeznamObratov{,SeznamObratovRezD} : TStringList;
  TekociObratIzINI,
  TekociObrat,OceObrat,Destinacija_prm, FirmaObrat : Integer;
  KontrolaOce_prm, KontrolaPogOce_prm,KontrolaFirma_prm : boolean;
  NaborDestinacija_prm : string;
  UrejanjeSamoDolocenihDestinacijSeznam_prm: string;
  {ZacetniObrok_prm : string;}
  JeProdaja, JeIzPlahte, JeIzRCG : boolean;
  JeKopija,JeRazbij,JeDirekt : boolean;

  StopKronologija : boolean;

function NazivObrata(Obrat:Integer):string;
function PozicijaObrata(Obrat:Integer):Integer;
function SifraObrataIzPozicije(Pozicija:Integer):Integer;
//function PozicijaObrataRezD(Obrat:Integer):Integer;
//function SifraObrataIzPozicijeRezD(Pozicija:Integer):Integer;
function JePosebnaPogodba(Status : string):Boolean;

implementation
{$R *.DFM}
uses
  IniFiles, AppGlob, DataSQL, Global_params, UnitPrevod;


procedure TdmRecpGlob.Inicializacija;
var
  IniFile:TIniFile;
  TipSTRM : Integer;
  Stavek : string;
  Params : array[0..0] of Variant;
begin
  StopKronologija := false;

  TekociObrat := 1;
  OceObrat := 1;
  TipSTRM := 14;
  KontrolaOce_prm := false;
  KontrolaPogOce_prm := false;
  Destinacija_prm := -1;
  NaborDestinacija_prm := '';
  UrejanjeSamoDolocenihDestinacijSeznam_prm := '';
  {ZacetniObrok_prm     := 'K';}
  MsSql := false;
  Recepcija_prm        := '';

  if IniFileName<>'' then
    begin
      IniFile := TIniFile.Create(IniFileName);
      try
        TekociObrat := IniFile.ReadInteger('PARAMETRI','TekociObrat',1);
        TekociObratIzINI := TekociObrat;
        OceObrat := IniFile.ReadInteger('PARAMETRI','OceObrat',1);
        FirmaObrat := IniFile.ReadInteger('PARAMETRI','FirmaObrat',0);
        TipSTRM := IniFile.ReadInteger('PARAMETRI','TipSTRM',14);

        KontrolaOce_prm    := IniFile.ReadString('PARAMETRI','KontrolaOce','0') = '1';
        KontrolaPogOce_prm := IniFile.ReadString('PARAMETRI','KontrolaOce pogodbe','0') = '1';
        Destinacija_prm    := IniFile.ReadInteger('PARAMETRI','Destinacija',-1);
         NaborDestinacija_prm := IniFile.ReadString('PARAMETRI','Seznam destinacij','');
        UrejanjeSamoDolocenihDestinacijSeznam_prm := IniFile.ReadString('PARAMETRI','UREJANJE SAMO DOLOCENIH DESTINACIJ SEZNAM','');
        KontrolaFirma_prm  := IniFile.ReadString('PARAMETRI','KontrolaFirma','0') = '1';
        {ZacetniObrok_prm := IniFile.ReadString('PARAMETRI','ZACETNI OBROK','K');}
        MsSql := IniFile.ReadString('PARAMETRI','MSSQL','0') = '1';
        Recepcija_prm := IniFile.ReadString('PARAMETRI','RECEPCIJA','XX');
      finally
        IniFile.Free;
      end;
    end;

  SeznamObratov := TStringList.Create;
  SeznamObratov.Clear;


  if (Destinacija_prm=0) AND (NaborDestinacija_prm<>'') then begin
    Stavek := 'select SM.STR_MESTO_ID, SM.NAZIV '+
                 ' from DESTINACIJE D, STR_MESTO SM '+
                ' where SM.STR_MESTO_ID between D.STRM_ID_OD and D.STRM_ID_DO '+
                  ' and SM.TIP_STR_MESTO = :TipSTRM';
//                  ' and (D.DESTINACIJA_ID = '+IntToStr(IzbranaDestinac)+
//                       ' or 0 = '+IntToStr(IzbranaDestinac)+')';
    if NaborDestinacija_prm<>'' then
      Stavek := Stavek + ' and D.DESTINACIJA_ID in ('+NaborDestinacija_prm+')';

    if Recepcija_prm = 'KRKA_ZDR' then
      Stavek := Stavek + ' order by SM.STR_MESTO_ID'
    else
      Stavek := Stavek + ' order by D.DESTINACIJA_ID,SM.STR_MESTO_ID';

    Params[0] := TipSTRM;
    dmSQL.QueryPrm( Stavek, 'dbRecepc', Params);
  end
  else begin

    Stavek := 'select SM.STR_MESTO_ID, SM.NAZIV '+
               ' from STR_MESTO SM, STR_MESTO T_SM '+
              ' where T_SM.STR_MESTO_ID = :Obrat ';

    if TipSTRM <> 0 then
      Stavek := Stavek + ' and T_SM.TIP_STR_MESTO = SM.TIP_STR_MESTO ';

    if KontrolaOce_prm then
      Stavek := Stavek + ' and T_SM.OCE_STR_MESTO_ID = SM.OCE_STR_MESTO_ID ';

    if KontrolaFirma_prm then
      Stavek := Stavek + ' and T_SM.FIRMA = SM.FIRMA ';

    Stavek := Stavek + ' order by SM.STR_MESTO_ID';

    Params[0] := TekociObrat;
    dmSQL.QueryPrm( Stavek, 'dbRecepc', Params);
  end;

  while not dmSQL.SQL.EOF do
    begin
      SeznamObratov.AddObject(dmSQL.SQL.FieldByName('NAZIV').AsString,
                              Pointer(dmSQL.SQL.FieldByName('STR_MESTO_ID').AsInteger));
      dmSQL.SQL.Next;
    end;
end;

//function TdmRecpGlob.KreirajSeznamObratovRezD(ID_obr : Integer) : boolean;
//var
//  Stavek : string;
//  Params : array[0..0] of Variant;
//begin
//  SeznamObratovRezD := TStringList.Create;
//  SeznamObratovRezD.Clear;
//
//  Stavek := 'select SM.STR_MESTO_ID, SM.NAZIV '+
//             ' from STR_MESTO SM, STR_MESTO T_SM '+
//            ' where T_SM.STR_MESTO_ID = :Obrat '+
//              ' and T_SM.FIRMA = SM.FIRMA '+
//              ' and T_SM.TIP_STR_MESTO = SM.TIP_STR_MESTO ';
//
//  if KontrolaOce_prm then
//    Stavek := Stavek + ' and T_SM.OCE_STR_MESTO_ID = SM.OCE_STR_MESTO_ID ';
//
//  Stavek := Stavek + ' order by SM.STR_MESTO_ID';
//
//  Params[0] := ID_obr;
//  dmSQL.QueryPrm( Stavek, 'dbRecepc', Params);
//
//  while not dmSQL.SQL.EOF do
//    begin
//      SeznamObratovRezD.AddObject(dmSQL.SQL.FieldByName('NAZIV').AsString,
//                                  Pointer(dmSQL.SQL.FieldByName('STR_MESTO_ID').AsInteger));
//      dmSQL.SQL.Next;
//    end;
//end;

procedure TdmRecpGlob.dmRecpGlobCreate(Sender: TObject);
begin
  Inicializacija;
  sqlStatusRez.Open;
end;

procedure TdmRecpGlob.CommitAfterPost(DataSet: TDataSet);
begin
try
  if (not MsSql) AND CommitAfter_prm then
    with DataSet as TFDTable do
      begin
        {
        if Database.Intransaction then Database.Commit;
        Database.StartTransaction;
        try
          Database.Commit
        except
          Database.RollBack
        end;
        }
      end;
except
end;
end;

function NazivObrata(Obrat:Integer):string;
var
  I : integer;
begin
  Result := '';
  for I:=0 to SeznamObratov.Count-1 do
    if Integer(SeznamObratov.Objects[I])=Obrat then
      begin
        Result := SeznamObratov[I];
        Exit;
      end;
end;

function PozicijaObrata(Obrat:Integer):Integer;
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

function SifraObrataIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=SeznamObratov.Count) then
    Pozicija := 0;
  if SeznamObratov.Count=0 then
    Result := 0
  else
    Result := Integer(SeznamObratov.Objects[Pozicija]);
end;

//function PozicijaObrataRezD(Obrat:Integer):Integer;
//var
//  I : integer;
//begin
//  Result := -1;
//  for I:=0 to SeznamObratovRezD.Count-1 do
//    if Integer(SeznamObratovRezD.Objects[I])=Obrat then
//      begin
//        Result := I;
//        Exit;
//      end;
//end;
//
//function SifraObrataIzPozicijeRezD(Pozicija:Integer):Integer;
//begin
//  if (Pozicija<0) or (Pozicija>=SeznamObratovRezD.Count) then
//    Pozicija := 0;
//  if SeznamObratovRezD.Count=0 then
//    Result := 0
//  else
//    Result := Integer(SeznamObratovRezD.Objects[Pozicija]);
//end;

function JePosebnaPogodba(Status : string):Boolean;
begin
  Result := (Status = 'K') OR (Status = 'A') OR (Status = 'G');
end;

// statusi rezervacije

function TdmRecpGlob.NapolniSatusRez : string;
var
 status : string;
begin
  status := '';
  sqlStatusRez.First;
  while not sqlStatusRez.Eof do begin
    status := status + sqlStatusRezSTATUS.AsString;
    sqlStatusRez.Next;
  end;

  if Status='' then
    SatusRezTabela_prm := false;

  Result := status;
end;

function TdmRecpGlob.OpisStatusRezervacije(ID : integer; S : string) : string;
var
 status : string;
begin
  Result := S;

  if SatusRezTabela_prm then begin
    if sqlStatusRez.Locate('STATUS',S,[]) then
      case ID of
        1 : Result := sqlStatusRezOPIS_1.AsString;
        2 : Result := sqlStatusRezOPIS_2.AsString;
      end;
  end

  else begin
    if S = 'N' then
      case ID of
        1 : Result := PrevedenTekst('Nepot');
        2 : Result := PrevedenTekst('Nepotrjena');
      end

    else if S = 'P' then
      case ID of
        1 : Result := PrevedenTekst('Pot');
        2 : Result := PrevedenTekst('Potrjena');
      end

    else if S = 'A' then begin
      if Recepcija_prm='LARIX' then
        case ID of
          1 : Result := PrevedenTekst('Sem');
          2 : Result := PrevedenTekst('Seminar');
        end
      else if Recepcija_prm='HIT' then
        case ID of
          1 : Result := PrevedenTekst('Non ref.');
          2 : Result := PrevedenTekst('Non refundable');
        end
      else if Recepcija_prm='KRKA_ZDR' then
        case ID of
          1 : Result := PrevedenTekst('Alotma');
          2 : Result := PrevedenTekst('Alotmanska');
        end
      else
        case ID of
          1 : Result := PrevedenTekst('Pog');
          2 : Result := PrevedenTekst('Pogodbena');
        end
    end

    else if S = 'R' then begin
      if Recepcija_prm='KRKA_ZDR' then
        case ID of
          1 : Result := PrevedenTekst('RWL');
          2 : Result := PrevedenTekst('RLW rooming list waiting');
        end
      else
        Result := PrevedenTekst('Avans')
    end

    else if S = 'S' then
      Result := PrevedenTekst('Seminar')

    else if S = 'M' then
      case ID of
        1 : Result := PrevedenTekst('Pot.nepl');
        2 : Result := PrevedenTekst('Pot. neplaèana ');
      end

    else if S = 'T' then begin
      if Recepcija_prm='HIT' then
        Result := PrevedenTekst('Skupina')
      else
        Result := PrevedenTekst('V teku');
    end

    else if S = 'I' then begin
      if Recepcija_prm='KRKA_ZDR' then
        case ID of
          1 : Result := PrevedenTekst('Avans');
          2 : Result := PrevedenTekst('Avansna');
        end
      else
        case ID of
          1 : Result := PrevedenTekst('Info');
          2 : Result := PrevedenTekst('Informativna');
        end
    end

    else if S = 'O' then
      Result := PrevedenTekst('Opcija')

    else if S = 'U' then
      case ID of
        1 : Result := PrevedenTekst('PONUD');
        2 : Result := PrevedenTekst('Ponudba');
      end

    else if S = 'V' then begin
      if Recepcija_prm='BLED_GHT' then
        case ID of
          1 : Result := PrevedenTekst('S_opcija');
          2 : Result := PrevedenTekst('Potekla opcija');
        end
      else
        case ID of
          1 : Result := PrevedenTekst('S-Ponud');
          2 : Result := PrevedenTekst('Sprejeta ponudba');
        end
    end

    else if S = 'W' then
      case ID of
        1 : Result := PrevedenTekst('N_PONUD');
        2 : Result := PrevedenTekst('Neobvez. ponudba');
      end

    else if S = 'X' then
      case ID of
        1 : Result := PrevedenTekst('X_Povp');
        2 : Result := PrevedenTekst('Zavrn. povpraševanje');
      end

    else if S = 'L' then
      case ID of
        1 : Result := PrevedenTekst('Waiting');
        2 : Result := PrevedenTekst('Waiting lista');
      end
// Igor 01.08.2018
    else if S = 'Y' then
      case ID of
        1 : Result := PrevedenTekst('X_opcija');
        2 : Result := PrevedenTekst('Potekla opcija');
      end

    else if S = 'Z' then
      case ID of
        1 : Result := PrevedenTekst('NAPOT');
        2 : Result := PrevedenTekst('Napotnica');
      end
    else
      Result := S;
  end;

end;

function TdmRecpGlob.StatusRezNeZaseda(Status : string) : boolean;
begin
  if SatusRezTabela_prm then begin
    if sqlStatusRez.Locate('STATUS',Status,[]) then begin
       Result := sqlStatusRezZASEDA.AsString <> 'U';
    end;
  end
  else

    Result := (Status <> 'U') AND
              (Status <> 'V') AND
              (Status <> 'W') AND
              (Status <> 'X') AND
              (Status <> 'L') AND
              (Status <> 'Y');

end;


function TdmRecpGlob.StatusRezPotrjena(Status : string) : boolean;
begin
  if SatusRezTabela_prm then begin
    if sqlStatusRez.Locate('STATUS',Status,[]) then begin
       Result := sqlStatusRezZASEDA.AsString = 'P';
    end;
  end
  else

    Result := (Status = 'P') OR
              (Status = 'A') OR
              (Status = 'M') OR
              (Status = 'S') OR
              (Status = 'R');
end;

function TdmRecpGlob.JeStatusZOpcijo(Status : string) : boolean;
begin
  if SatusRezTabela_prm then begin
    if sqlStatusRez.Locate('STATUS',Status,[]) then begin
       Result := sqlStatusRez['OPCIJA'] <> null;
    end;
  end
  else begin
    Result := ((Recepcija_prm='KRKA_ZDR') AND (Status <> 'P')) OR
              ((Recepcija_prm<>'KRKA_ZDR') AND (not dmRecpGlob.StatusRezPotrjena(Status)));
  end;
end;

function TdmRecpGlob.JeStatusOpcijeDatumPrihoda(Status : string) : boolean;
begin
  if SatusRezTabela_prm then begin
    if sqlStatusRez.Locate('STATUS',Status,[]) then begin
       Result := (sqlStatusRez['OPCIJA'] <> null) AND (sqlStatusRezOBLIKA_OPCIJE.AsInteger=1);
    end;
  end
  else
    Result := OpcijaDni_prm <> 0;  // Delfin
end;


//procedure PreveriDatum(pDatum: TDate; pObrat: Integer; var pJeVikend: Byte; var pJePraznik: Byte; var pJePraznikCena2: Byte);
//var
//  QueryDan: TFDQuery;
//begin
//  QueryDan := TFDQuery.Create(nil);
//  QueryDan.ConnectionName := 'DBRECEPC';
//  // TODO: Test na MSSQL
//  if MSSQL then
//  begin
//    QueryDan.SQL.Text := 'SELECT SUM(JE_VIKEND) AS JE_VIKEND, SUM(JE_PRAZNIK) AS JE_PRAZNIK, SUM(PRAZNIK_CENA2) AS PRAZNIK_CENA2 FROM ( ' +
////                      '  -- PRAZEN ZAPIS ' +
//                      '  SELECT 0 AS JE_VIKEND, 0 AS JE_PRAZNIK, 0 AS PRAZNIK_CENA2 ' +
//                      '  UNION ALL ' +
////                      '  -- JE VIKEND ' +
//                      '  SELECT TOP 1 JE_VIKEND, 0 AS JE_PRAZNIK, 0 AS PRAZNIK_CENA2 FROM ( ' +
//                      '    SELECT * FROM YM_DAN Y ' +
//                      '    WHERE (Y.STR_MESTO_ID = :PAROBRAT OR Y.STR_MESTO_ID = 0) AND ' +
//                      '          (Y.DAN = UPPER(FORMAT(:PARDATUM, ''ddd'', ''en-US'')) ' +
//                      '    ORDER BY Y.STR_MESTO_ID DESC ' +
//                      '  ) TDAN ' +
//                      '  UNION ALL ' +
////                      '  -- JE PRAZNIK IN ALI JE CENA2 ' +
//                      '  SELECT TOP 1 0 AS JE_VIKEND, JE_PRAZNIK, PRAZNIK_CENA2 FROM ( ' +
//                      '    SELECT JE_PRAZNIK, PRAZNIK_CENA2 FROM ( ' +
//                      '      SELECT OBRAT_ID, 1 AS JE_PRAZNIK, OBRACUN_ODBITKA AS PRAZNIK_CENA2 FROM PRAZNIKI ' +
//                      '       WHERE (COALESCE(OBRAT_ID,0) = :PAROBRAT OR COALESCE(OBRAT_ID,0) = 0) AND (DATUM = :PARDATUM) ' +
//                      '    ORDER BY COALESCE(OBRAT_ID,0) DESC) ' +
//                      '  ) TPRAZNIK ' +
//                      ') PV';
//  end else
//  begin
//    QueryDan.SQL.Text := 'SELECT SUM(JE_VIKEND) AS JE_VIKEND, SUM(JE_PRAZNIK) AS JE_PRAZNIK, SUM(PRAZNIK_CENA2) AS PRAZNIK_CENA2 FROM ( ' +
////                      '  -- PRAZEN ZAPIS ' +
//                      '  SELECT 0 AS JE_VIKEND, 0 AS JE_PRAZNIK, 0 AS PRAZNIK_CENA2 FROM DUAL ' +
//                      '  UNION ALL ' +
////                      '  -- JE VIKEND ' +
//                      '  SELECT JE_VIKEND, 0 AS JE_PRAZNIK, 0 AS PRAZNIK_CENA2 FROM ( ' +
//                      '    SELECT * FROM YM_DAN Y ' +
//                      '    WHERE (Y.STR_MESTO_ID = :PAROBRAT OR Y.STR_MESTO_ID = 0) AND ' +
//                      '          (Y.DAN = TO_CHAR(:PARDATUM, ''DY'', ''NLS_DATE_LANGUAGE=ENGLISH'')) ' +
//                      '    ORDER BY Y.STR_MESTO_ID DESC ' +
//                      '  ) TDAN WHERE ROWNUM = 1 ' +
//                      '  UNION ALL ' +
////                      '  -- JE PRAZNIK IN ALI JE CENA2 ' +
//                      '  SELECT 0 AS JE_VIKEND, JE_PRAZNIK, PRAZNIK_CENA2 FROM ( ' +
//                      '    SELECT JE_PRAZNIK, PRAZNIK_CENA2 FROM ( ' +
//                      '      SELECT OBRAT_ID, 1 AS JE_PRAZNIK, OBRACUN_ODBITKA AS PRAZNIK_CENA2 FROM PRAZNIKI ' +
//                      '       WHERE (COALESCE(OBRAT_ID,0) = :PAROBRAT OR COALESCE(OBRAT_ID,0) = 0) AND (DATUM = :PARDATUM) ' +
//                      '    ORDER BY COALESCE(OBRAT_ID,0) DESC) ' +
//                      '  ) TPRAZNIK WHERE ROWNUM = 1 ' +
//                      ') PV ';
//  end;
//
//  QueryDan.ParamByName('PARDATUM').AsDateTime := pDatum;
//  QueryDan.ParamByName('PAROBRAT').AsInteger := pObrat;
//  QueryDan.Open();
//
//  if pObrat > 0 then
//  begin
//    if QueryDan.RecordCount = 0 then
//    begin
//      QueryDan.Close;
//      QueryDan.ParamByName('PARDATUM').AsDateTime := pDatum;
//      QueryDan.ParamByName('PAROBRAT').AsInteger := 0;
//      QueryDan.Open();
//    end;
//  end;
//
//  if QueryDan.RecordCount > 0 then
//  begin
//    pJeVikend := QueryDan.FieldByName('JE_VIKEND').AsInteger;
//    pJePraznik := QueryDan.FieldByName('JE_PRAZNIK').AsInteger;
//    pJePraznikCena2 := QueryDan.FieldByName('PRAZNIK_CENA2').AsInteger;
//  end;
//
//end;



function DatumJeVikendPraznik(Datum : TDateTime; Obrat : integer) : boolean;
begin
  Result := DayOfWeek(Datum) in [1,7];

  if (not Result) {AND (OdbitekVikend in [1,2])} then begin
    try
      dmsql.query('select DATUM from PRAZNIKI '+
                  ' where DATUM = '+FormatSQLDate(Datum)+
                    ' and coalesce(OBRACUN_ODBITKA,1) = 1 '+
                    ' and (OBRAT_ID is null OR OBRAT_ID = ' + IntToStr(Obrat) + ')','DBRECEPC');
      if (not dmsql.Prazno) then
        Result := true;
    except
    end;
  end;
end;

function TdmRecpGlob.DolociDatumOpcije(Status : string; DatumRez : TDateTime; Obrat,RezId : Integer) : TDateTime;
var
  Params : array[0..1] of Variant;
  Opcija,TipGost : Integer;
  DatumDol : TDateTime;
  JeVikend, JePraznik, JePraznikCena2 : Byte;
  OK : boolean;

  procedure PodajOpcijaTabelaObrat;
  begin
    sqlStatusRezObr.Close;
    sqlStatusRezObr.ParamByName('Obrat').AsInteger := Obrat;
    sqlStatusRezObr.ParamByName('Status').AsString := Status;
    sqlStatusRezObr.ParamByName('TipGost').AsInteger := TipGost;
    sqlStatusRezObr.Open;

    if not sqlStatusRezObr.Eof then
      Opcija := sqlStatusRezObrOPCIJA.AsInteger;
  end;

begin
  if SatusRezTabela_prm then begin
    if sqlStatusRez.Locate('STATUS',Status,[]) then begin

      Opcija := sqlStatusRezOPCIJA.AsInteger;
      TipGost  := 0;
      DatumDol := 0;
      if SatusRezTabelaObrat_prm then begin
        Params[0] := Date;
        Params[1] := RezId;
        dmSQL.QueryPrm('select min(DATUM_ZAC) DATUM, min(TIP_GOST_ID) TIP_GOST from REZERV_DOLOCILA '+
                       ' where coalesce(STATUS,'' '')<>''S'''+
                         ' and DATUM_ZAC >= :Danes'+
                         ' and REZERVACIJA_ID=:RezId', 'dbRecepc', Params);
        if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('DATUM').value<>null) AND (dmSQL.SQL.FieldByName('TIP_GOST').AsInteger<>0) then begin
          DatumDol := dmSQL.SQL.FieldByName('DATUM').AsDateTime;
          TipGost  := dmSQL.SQL.FieldByName('TIP_GOST').AsInteger;
        end;

        PodajOpcijaTabelaObrat;
      end
      else if sqlStatusRezOBLIKA_OPCIJE.AsInteger<>0 then begin
        Params[0] := Date;
        Params[1] := RezId;
        dmSQL.QueryPrm('select min(DATUM_ZAC) DATUM, min(TIP_GOST_ID) TIP_GOST from REZERV_DOLOCILA '+
                       ' where coalesce(STATUS,'' '')<>''S'''+
                         ' and DATUM_ZAC >= :Danes'+
                         ' and REZERVACIJA_ID=:RezId', 'dbRecepc', Params);
        if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('DATUM').value<>null) AND (dmSQL.SQL.FieldByName('TIP_GOST').AsInteger<>0) then
          DatumDol := dmSQL.SQL.FieldByName('DATUM').AsDateTime;
      end;

      if sqlStatusRezOBLIKA_OPCIJE.AsInteger=0 then
        Result := DatumRez + Opcija
      else begin
        if DatumDol<>0 then begin
          if (DatumDol - Opcija) < Date then
            Result := Date
          else
            Result := DatumDol - Opcija
        end

        else
          Result := DatumRez + Opcija;
      end;

      OK := false;
      while not OK do begin

//        PreveriDatum(Result,Obrat, JeVikend,JePraznik,JePraznikCena2);

        OK := not DatumJeVikendPraznik(Result,Obrat);

        if not OK then
          Result := Result + 1;

      end;

//       if sqlStatusRezOBLIKA_OPCIJE.AsInteger=0 then
//         Result := DatumRez + sqlStatusRezOPCIJA.AsInteger
//       else begin
//         Params[0] := RezId;
//         dmSQL.QueryPrm('select min(DATUM_ZAC) DATUM, min(TIP_GOST_ID) TIP_GOST from REZERV_DOLOCILA '+
//                        ' where coalesce(STATUS,'' '')<>''S'''+
//                          ' and REZERVACIJA_ID=:RezId', 'dbRecepc', Params);
//         if not dmSQL.Prazno then begin
//           if (dmSQL.SQL.FieldByName('DATUM').AsDateTime - sqlStatusRezOPCIJA.AsInteger) < Date then
//             Result := Date
//           else
//             Result := dmSQL.SQL.FieldByName('DATUM').AsDateTime - sqlStatusRezOPCIJA.AsInteger
//         end
//
//         else
//           Result := DatumRez + sqlStatusRezOPCIJA.AsInteger
//       end;
    end;
  end

  else begin

    if Status = 'Z' then
      Result := Date

    else if ((Recepcija_prm='KRKA_ZDR') AND (Status <> 'P')) OR
            ((Recepcija_prm<>'KRKA_ZDR') AND (not dmRecpGlob.StatusRezPotrjena(Status)))  then
      Result := DatumRez + DefOpcija_prm;


  end;
end;

function TdmRecpGlob.DolociDatumOpcijeDatumPrihoda(Status : string; DatumRez,DatumDol : TDateTime; Obrat,TipGost : Integer) : TDateTime;
var
  Opcija : Integer;
  OK : boolean;

  procedure PodajOpcijaTabelaObrat;
  begin
    sqlStatusRezObr.Close;
    sqlStatusRezObr.ParamByName('Obrat').AsInteger := Obrat;
    sqlStatusRezObr.ParamByName('Status').AsString := Status;
    sqlStatusRezObr.ParamByName('TipGost').AsInteger := TipGost;
    sqlStatusRezObr.Open;

    if not sqlStatusRezObr.Eof then
      Opcija := sqlStatusRezObrOPCIJA.AsInteger;
  end;

begin
  if SatusRezTabela_prm then begin
    if sqlStatusRez.Locate('STATUS',Status,[]) then begin

      Opcija := sqlStatusRezOPCIJA.AsInteger;
      if SatusRezTabelaObrat_prm then
        PodajOpcijaTabelaObrat;

      if sqlStatusRezOBLIKA_OPCIJE.AsInteger=0 then
        Result := DatumRez + Opcija
      else begin
        if (DatumDol - Opcija) < Date then
          Result := Date
        else
          Result := DatumDol - Opcija;
      end;

      OK := false;
      while not OK do begin

//        PreveriDatum(Result,Obrat, JeVikend,JePraznik,JePraznikCena2);

        OK := not DatumJeVikendPraznik(Result,Obrat);

        if not OK then
          Result := Result + 1;

      end;


    end;
  end
  else begin

    if Status = 'Z' then
      Result := Date

    else if ((Recepcija_prm='KRKA_ZDR') AND (Status <> 'P')) OR
            ((Recepcija_prm<>'KRKA_ZDR') AND (not dmRecpGlob.StatusRezPotrjena(Status)))  then
      Result := DatumRez + DefOpcija_prm;

   // dodaj kontrolo OpcijaDni_prm   // Delfin Delfin
  end;
end;


end.
