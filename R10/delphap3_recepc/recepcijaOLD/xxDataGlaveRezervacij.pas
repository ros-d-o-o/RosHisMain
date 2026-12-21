unit DataGlaveRezervacij;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataGlaveRezervacijOsnova, DB, Wwdatsrc, Wwquery, Wwtable, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmGlaveRezervacij = class(TdmGlaveRezervacijOsnova)
    dsGlaveRezervacij: TwwDataSource;
    sqlGlaveRezervacij: TFDQuery;
    dsGlaveRezervacijSQL: TDataSource;
    sqlGlaveRezervacijREZERVACIJA_ID: TFloatField;
    sqlGlaveRezervacijDOLOCILO_ID: TFloatField;
    sqlGlaveRezervacijDATUM_ZAC: TDateTimeField;
    sqlGlaveRezervacijDATUM_KON: TDateTimeField;
    sqlGlaveRezervacijNAZIV_OSEBA: TStringField;
    sqlGlaveRezervacijSTATUS: TStringField;
    sqlGlaveRezervacijPARTNER_ID: TFloatField;
    sqlGlaveRezervacijNAZIV: TStringField;
    sqlGlaveRezervacijTIP_PROSTORA: TFloatField;
    sqlGlaveRezervacijNAZIVTIPA: TStringField;
    sqlGlaveRezervacijFizicnaSoba: TIntegerField;
    sqlGlaveRezervacijDAT_OPCIJA: TDateTimeField;
    sqlGlaveRezervacijOBRAT_ID: TFloatField;
    sqlGlaveRezervacijSTATUS_R: TStringField;
    sqlGlaveRezervacijDAT_REZERVACIJA: TDateTimeField;
    sqlGlaveRezervacijStat_Rez: TStringField;
    sqlGlaveRezervacijPOGODBA_ID: TFloatField;
    sqlGlaveRezervacijKOLIKO_SOB: TFloatField;
    sqlGlaveRezervacijObrat: TStringField;
    sqlGlaveRezervacijOSEBA_ID: TFloatField;
    sqlGlaveRezervacijZadnjasprememba: TStringField;
    sqlGlaveRezervacijKOLIKO_OSEB: TFloatField;
    sqlGlaveRezervacijKORISTI_OSEB: TFloatField;
    sqlGlaveRezervacijNAZIV_TG: TStringField;
    sqlGlaveRezervacijTIP_OBROK_P: TStringField;
    sqlGlaveRezervacijTIP_GOST_ID: TFloatField;
    sqlGlaveRezervacijTIP_PROGRAM_ID: TFloatField;
    sqlGlaveRezervacijNAS_ZNAK: TStringField;
    sqlGlaveRezervacijPrviVpis: TStringField;
    sqlGlaveRezervacijNosilecPogodbe: TStringField;
    sqlGlaveRezervacijOSEBA_ID_R: TFloatField;
    sqlGlaveRezervacijOPOMBA: TStringField;
    sqlGlaveRezervacijZnesekAk: TFloatField;
    sqlGlaveRezervacijDatumAk: TDateField;
    sqlGlaveRezervacijRacunAk: TStringField;
    sqlGlaveRezervacijOpisPogodbe: TStringField;
    sqlGlaveRezervacijNAR_PARTNER_ID: TFloatField;
    sqlGlaveRezervacijPostrezba: TStringField;
    sqlGlaveRezervacijTIP_OBROK_O: TStringField;
    sqlGlaveRezervacijOBROKI: TStringField;
    sqlGlaveRezervacijPlacnik: TStringField;
    sqlGlaveRezervacijDATUM_UPDATE: TDateTimeField;
    SaveExcel: TSaveDialog;
    sqlGlaveRezervacijNOSILEC_ID: TFloatField;
    sqlGlaveRezervacijSteviloOseb: TStringField;
    sqlGlaveRezervacijKOLIKO_OTROK: TFloatField;
    procedure tblGlaveRezervacijNewRecord(DataSet: TDataSet);
    procedure dmGlaveRezervacijCreate(Sender: TObject);
    procedure tblGlaveRezervacijBeforePost(DataSet: TDataSet);
    procedure tblGlaveRezervacijPARTNER_IDChange(Sender: TField);
    procedure tblGlaveRezervacijPOSTA_IDChange(Sender: TField);
    procedure sqlGlaveRezervacijCalcFields(DataSet: TDataSet);
    procedure tblGlaveRezervacijBeforeEdit(DataSet: TDataSet);
    procedure tblGlaveRezervacijBeforeInsert(DataSet: TDataSet);
    procedure tblGlaveRezervacijBeforeDelete(DataSet: TDataSet);
  private
    { Private declarations }
    FTekociSort  : Integer;
    FTekociObrat : Integer;
    FTekocaPogodba : Integer;
    FIzPogodbe   : Boolean;
    FTekociStatus : string;
    FUpostevajOpcijo : Boolean;
    FDatumOd,FDatumDo : TDateTime;
    FFilter : string;
    FVsi : Boolean;

    FPrejStatus : string;
    FPrejPotrjena : Boolean; { ali je bila rezervacija na zacetku potrjena }
    FPog_id,FPart_id : LongInt;

    procedure SetTekociSort(Value:Integer);
    procedure SetTekociObrat(Value:Integer);
    procedure SetTekocaPogodba(Value:Integer);
    procedure SetIzPogodbe(Value:Boolean);
    procedure SetTekociStatus(Value:string);
    procedure SetUpostevajOpcijo(Value:Boolean);
    procedure SetDatumOd(Value:TDateTime);
    procedure SetDatumDo(Value:TDateTime);
    procedure SetVsi(Value:Boolean);
    procedure PostaviFilter;
    procedure PobrisiFilter;
    procedure PostaviRangeInSort;
    procedure PostaviRange;
    procedure PoazurirajPodatkePartnerja;
  public
    { Public declarations }
    SifraGosta : double;
    JeNapotnica : boolean;
    IzNapotnice : boolean;
    JeKongres : boolean;

    function Search(Niz:string):Boolean;
    function SearchSQL(Niz:string;Sort:Integer):Boolean;
    function PreveriPodatke:Boolean;
    function PreveriPartnerja:Boolean;
    function PreveriPlacnika:Boolean;
    function PreveriDrzavo:Boolean;
    function PreveriSeznam:Boolean;

    procedure RefreshSQL;
    procedure RefreshSQLDol;
    function  SinhronizirajTabelo:Boolean;
    function  SinhronizirajSQL:Boolean;
    function  SinhronizirajSQLDol:Boolean;
    procedure PostaviRangeIzPogodbe;

    function NovaRezervacija:Integer;
    { Kreira novo prazno rezervacijo in vrne njeno sifro }
    procedure PobrisiRezervacijo(Rezervacija:Integer);
    function  DolociloJeStorniranoSQL:Boolean;

    function  RezervacijaPotrjena:Boolean;
    procedure DolociKoliko(Koliko:LongInt;var KolikoR,KolikoP:LongInt);

    property TekociSort : Integer read FTekociSort write SetTekociSort;
    property TekociObrat : Integer read FTekociObrat write SetTekociObrat;
    property TekocaPogodba : Integer read FTekocaPogodba write SetTekocaPogodba;
    property IzPogodbe : Boolean read FIzPogodbe write SetIzPogodbe;
    property TekociStatus : string read FTekociStatus write SetTekociStatus;
    property UpostevajOpcijo : Boolean read FUpostevajOpcijo write SetUpostevajOpcijo;
    property DatumOd : TDateTime read FDatumOd write SetDatumOd;
    property DatumDo : TDateTime read FDatumDo write SetDatumDo;
    property Vsi : Boolean read FVsi write SetVsi;
    function PodajImeExcel(IniDir,IniFileName : string; var ImeDat : string) : boolean;
  end;

var
  dmGlaveRezervacij: TdmGlaveRezervacij;
  UporabiSQL : Boolean = True;

implementation

uses
  DataPartner, FinGlob, DataDolocila, RecpGlob, DataPogodbe, DataSQL, AppGlob, 
  Global_params, UnitListeREC, DataTipiProstorov, DialogDolocila, 
  DataKronologija, UnitPrevod, UnitKonvertSQL;

{$R *.DFM}

procedure TdmGlaveRezervacij.SetIzPogodbe(Value:Boolean);
begin
  if Value<>FIzPogodbe then
    begin
      FIzPogodbe := Value;
      PostaviRangeInSort;
    end;
end;

procedure TdmGlaveRezervacij.PostaviRangeInSort;
begin
  if not UporabiSQL then
    if FIzPogodbe then
      tblGlaveRezervacij.IndexFieldNames := 'POGODBA_ID;REZERVACIJA_ID'
    else
      tblGlaveRezervacij.IndexFieldNames := 'OBRAT_ID;REZERVACIJA_ID';
  PostaviRange;
end;

procedure TdmGlaveRezervacij.PostaviRangeIzPogodbe;
begin
  if FIzPogodbe then
    begin
      sqlGlaveRezervacij.Close;
      sqlGlaveRezervacij.SQL.Text :=
      'SELECT REZERV_DOLOCILA.REZERVACIJA_ID ,'#13+
      'REZERV_DOLOCILA.DOLOCILO_ID ,'#13+
      'REZERV_DOLOCILA.DATUM_ZAC ,'#13+
      'REZERV_DOLOCILA.DATUM_KON ,REZERVACIJA.DAT_OPCIJA, REZERVACIJA.NAS_ZNAK,'#13+
      'REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.OBRAT_ID,REZERV_DOLOCILA.KOLIKO_SOB,'#13+
      'REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB, '#13+
      'REZERV_DOLOCILA.KOLIKO_OTROK + REZERV_DOLOCILA.KOLIKO_OTROK_1 + REZERV_DOLOCILA.KOLIKO_OTROK_2 as KOLIKO_OTROK,'#13+
      'REZERV_DOLOCILA.TIP_OBROK_P, REZERV_DOLOCILA.TIP_OBROK_O, REZERV_DOLOCILA.OBROKI,'#13+
      'REZERV_DOLOCILA.TIP_GOST_ID, TIP_GOST.NAZIV as Naziv_TG, REZERV_DOLOCILA.TIP_PROGRAM_ID,'#13+
      'REZERVACIJA.STATUS as STATUS_R, REZERVACIJA.DAT_REZERVACIJA, REZERVACIJA.POGODBA_ID, '#13+
      'REZERV_DOLOCILA.STATUS, REZERVACIJA.PARTNER_ID, REZERVACIJA.NAR_PARTNER_ID, REZERV_DOLOCILA.TIP_PROSTORA,'#13+
      'REZERV_DOLOCILA.OSEBA_ID, REZERV_DOLOCILA.DATUM_UPDATE, REZERVACIJA."OSEBA_ID" as OSEBA_ID_R,REZERVACIJA.NOSILEC_ID,'+
      'REZERV_DOLOCILA.OPOMBA '#13+
      'FROM REZERV_DOLOCILA , REZERVACIJA, TIP_GOST '#13+
      'WHERE'#13+
      '( REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID )'#13+
      'AND( REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID )'#13+
      'AND'#13+
      '( REZERVACIJA.POGODBA_ID = :TEKOCI )'#13;


      if not dmPogodbe.PrikaziVseRez then begin
        sqlGlaveRezervacij.SQL.Text := sqlGlaveRezervacij.SQL.Text +
                                       ' AND (REZERV_DOLOCILA.DATUM_ZAC >= '+FormatSQLDate(dmPogodbe.DatumOd)+')';
        if dmPogodbe.DatumDo  <> 0 then
          sqlGlaveRezervacij.SQL.Text := sqlGlaveRezervacij.SQL.Text +
                                         ' AND (REZERV_DOLOCILA.DATUM_ZAC <= '+FormatSQLDate(dmPogodbe.DatumDo)+')';
      end;

      if not dmPogodbe.PrikaziStorno then
        sqlGlaveRezervacij.SQL.Text := sqlGlaveRezervacij.SQL.Text + ' AND (nvl(REZERV_DOLOCILA.STATUS,'''+' '+''')<>'''+'S'+''')';

      if JePosebnaPogodba(dmPogodbe.StatusPogodbe) then
        sqlGlaveRezervacij.SQL.Text := sqlGlaveRezervacij.SQL.Text +
        ' ORDER BY REZERVACIJA.STATUS, REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.REZERVACIJA_ID, REZERV_DOLOCILA.DOLOCILO_ID'
      else
        sqlGlaveRezervacij.SQL.Text := sqlGlaveRezervacij.SQL.Text +
        ' ORDER BY REZERV_DOLOCILA.REZERVACIJA_ID, REZERV_DOLOCILA.DOLOCILO_ID';

      sqlGlaveRezervacij.SQL.Text := KonvertSQL.Prevedi_SQL(sqlGlaveRezervacij.SQL.Text);
      sqlGlaveRezervacij.ParamByName('TEKOCI').AsInteger := TekocaPogodba;
      sqlGlaveRezervacij.Open;
    end;
end;

procedure TdmGlaveRezervacij.PostaviRange;
var
  Pogoj : string;
begin
  Exit;
  if FIzPogodbe then
    begin
      PobrisiFilter;
      sqlGlaveRezervacij.ParamByName('TEKOCI').AsInteger := TekocaPogodba;
      Pogoj := 'REZERV_DOLOCILA."REZERVACIJA_ID", REZERV_DOLOCILA."DOLOCILO_ID"';
      sqlGlaveRezervacij.SQL[11-1] := '( REZERVACIJA."POGODBA_ID" = :TEKOCI )'+FFilter;
      sqlGlaveRezervacij.SQL[13-1] := Pogoj;
      sqlGlaveRezervacij.Close;
      sqlGlaveRezervacij.Open;
    end
  else
    begin
      PostaviFilter;
      sqlGlaveRezervacij.ParamByName('TEKOCI').AsInteger := TekociObrat;
      case FTekociSort of
      0 : Pogoj := 'REZERV_DOLOCILA."OBRAT_ID", REZERV_DOLOCILA."REZERVACIJA_ID", REZERV_DOLOCILA."DOLOCILO_ID"';
      1 : Pogoj := 'REZERV_DOLOCILA."OBRAT_ID", REZERV_DOLOCILA."NAZIV_OSEBA"';
      2 : Pogoj := 'REZERV_DOLOCILA."OBRAT_ID", REZERV_DOLOCILA."DATUM_ZAC"';
      end;
      sqlGlaveRezervacij.SQL[11-1] := '( REZERV_DOLOCILA."OBRAT_ID" = :TEKOCI )'+FFilter;
      sqlGlaveRezervacij.SQL[13-1] := Pogoj;
      sqlGlaveRezervacij.Close;
      sqlGlaveRezervacij.Open;
    end;
end;

procedure TdmGlaveRezervacij.RefreshSQL;
begin
  sqlGlaveRezervacij.Close;
  sqlGlaveRezervacij.Open;
  SinhronizirajSQL;
end;

procedure TdmGlaveRezervacij.RefreshSQLDol;
begin
  sqlGlaveRezervacij.Close;
  sqlGlaveRezervacij.Open;
  SinhronizirajSQLDol;
end;

function TdmGlaveRezervacij.SinhronizirajTabelo:Boolean;
begin
  Result := True;
  if UporabiSQL then
    begin
      tblGlaveRezervacij.Refresh;
      Result := tblGlaveRezervacij.Locate('REZERVACIJA_ID',
                                  sqlGlaveRezervacij['REZERVACIJA_ID'],[]);
      if not Result then
        SplosnaNapaka('Napaka pri sinhronizaciji zapisov !');
    end;
end;

function TdmGlaveRezervacij.SinhronizirajSQL:Boolean;
begin
  Result := True;
  if UporabiSQL {and not FIzPogodbe} then
    begin
      Result := sqlGlaveRezervacij.Locate('REZERVACIJA_ID',
                                  tblGlaveRezervacij['REZERVACIJA_ID'],[]);
      if not Result then
        sqlGlaveRezervacij.First;
//        SplosnaNapaka('Napaka pri sinhronizaciji zapisov !');
    end;
end;

function TdmGlaveRezervacij.SinhronizirajSQLDol:Boolean;
begin
  Result := True;
  if UporabiSQL then
    begin
      with dmDolocila do
        Result := sqlGlaveRezervacij.Locate('REZERVACIJA_ID;DOLOCILO_ID',
                  VarArrayOf([tblDolocila['REZERVACIJA_ID'],tblDolocila['DOLOCILO_ID']]),[]);
      if not Result then
        sqlGlaveRezervacij.First;
//        SplosnaNapaka('Napaka pri sinhronizaciji zapisov !');
    end;
end;

procedure TdmGlaveRezervacij.SetTekociSort(Value:Integer);
begin
  if Value<>FTekociSort then
    begin
      FTekociSort := Value;
      PostaviRange;
    end;
end;

procedure TdmGlaveRezervacij.SetTekociObrat(Value:Integer);
begin
  if Value<>FTekociObrat then
    begin
      FTekociObrat := Value;
      PostaviRange;
    end;
end;

procedure TdmGlaveRezervacij.SetTekociStatus(Value:string);
begin
  if Value<>FTekociStatus then
    begin
      FTekociStatus := Value;
      JeNapotnica := Value = 'Z';
      PostaviRange;
    end;
end;

procedure TdmGlaveRezervacij.SetUpostevajOpcijo(Value:Boolean);
begin
  if Value<>FUpostevajOpcijo then
    begin
      FUpostevajOpcijo := Value;
      PostaviRange;
    end;
end;

procedure TdmGlaveRezervacij.SetDatumOd(Value:TDateTime);
begin
  if Value<>FDatumOd then
    begin
      FDatumOd := Value;
      PostaviRange;
    end;
end;

procedure TdmGlaveRezervacij.SetDatumDo(Value:TDateTime);
begin
  if Value<>FDatumDo then
    begin
      FDatumDo := Value;
      PostaviRange;
    end;
end;

procedure TdmGlaveRezervacij.SetVsi(Value:Boolean);
begin
  if Value<>FVsi then
    begin
      FVsi := Value;
      PostaviRange;
    end;
end;


function TdmGlaveRezervacij.Search(Niz:string):Boolean;
begin
  Result := True;
  if Niz<>'' then
    begin
      if UporabiSQL then
        if FIzPogodbe then
          sqlGlaveRezervacij.Locate('POGODBA_ID;REZERVACIJA_ID',
                                    VarArrayOf([TekocaPogodba,StrToInt(Niz)]),[])
        else
          sqlGlaveRezervacij.Locate('OBRAT_ID;REZERVACIJA_ID',
                                      VarArrayOf([TekociObrat,StrToInt(Niz)]),[])
      else
        if FIzPogodbe then
          tblGlaveRezervacij.Locate('POGODBA_ID;REZERVACIJA_ID',
                                    VarArrayOf([TekocaPogodba,StrToInt(Niz)]),[])
        else
          tblGlaveRezervacij.Locate('OBRAT_ID;REZERVACIJA_ID',
                                    VarArrayOf([TekociObrat,StrToInt(Niz)]),[]);
    end;
end;

function TdmGlaveRezervacij.SearchSQL(Niz:string;Sort:Integer):Boolean;
var
  Datum : TDateTime;

{function UstrezaDatumu(const Niz:string):Boolean;
var
  I : Integer;
  Crka : Char;
begin
  Result := Length(Niz)<=8;
  if not Result then Exit;
  I:=1;
  while Result and (I<=Length(Niz)) do
    begin
      Crka := Niz[I];
      case I of
      1,2,4,5,7,8 : Result := Crka in ['0'..'9'];
      3,6 : Result := Crka = '.';
      end;
      Inc(I);
    end;
end; }

begin
  Result := True;
  if Niz='' then Exit;

  if IsNumber(Niz) then
    {Result := }sqlGlaveRezervacij.Locate('REZERVACIJA_ID',StrToInt(Niz),[])
  else
    Result := sqlGlaveRezervacij.Locate('NAZIV_OSEBA',AnsiUpperCase(Niz),[loPartialKey]);

 { case Sort of
  0 : begin
        Result := IsNumber(Niz);
        if not Result then Exit;
        sqlGlaveRezervacij.Locate('OBRAT_ID;REZERVACIJA_ID',VarArrayOf([TekociObrat,StrToInt(Niz)]),[])
      end;
  1 : begin
        Result := sqlGlaveRezervacij.Locate('OBRAT_ID;NAZIV_OSEBA',VarArrayOf([TekociObrat,AnsiUpperCase(Niz)]),[loPartialKey]);
      end;
  2 : begin
        Result := UstrezaDatumu(Niz);
        if not Result or (Length(Niz)<>8) then Exit;
        try
          Datum := StrToDate(Niz);
        except
          Result := False;
          Datum := 0;
        end;
        if not Result then Exit;
        Result := sqlGlaveRezervacij.Locate('OBRAT_ID;DATUM_ZAC',VarArrayOf([TekociObrat,Datum]),[]);
      end;
  end; }
end;

procedure TdmGlaveRezervacij.SetTekocaPogodba(Value:Integer);
begin
  if Value<>FTekocaPogodba then
    begin
      FTekocaPogodba := Value;
      PostaviRange;
    end;
end;

procedure TdmGlaveRezervacij.tblGlaveRezervacijNewRecord(
  DataSet: TDataSet);
begin
  inherited;
  {TekociStatus := tblGlaveRezervacij['STATUS'];}
  if FIzPogodbe then
    begin
      tblGlaveRezervacij['POGODBA_ID'] := TekocaPogodba;
      tblGlaveRezervacij['OBRAT_ID'] := TekociObrat;
      tblGlaveRezervacij['PARTNER_ID'] := dmPogodbe.tblPogodbePOG_PARTNER_ID.AsInteger;
      PoazurirajPodatkePartnerja;
      if dmPogodbe.tblPogodbeOSEBA_ID.AsInteger<>0 then
        tblGlaveRezervacij['NOSILEC_ID'] := dmPogodbe.tblPogodbeOSEBA_ID.AsInteger;
    end
  else
    begin
      tblGlaveRezervacij['POGODBA_ID'] := Null;
      tblGlaveRezervacij['OBRAT_ID'] := TekociObrat;
    end;

  FPrejStatus := tblGlaveRezervacijSTATUS.AsString;
  SifraGosta := 0;
end;

procedure TdmGlaveRezervacij.dmGlaveRezervacijCreate(Sender: TObject);
begin
  inherited;
  tblGlaveRezervacij.AfterPost := dmRecpGlob.CommitAfterPost; { doda Commit za vsaki post }
  tblGlaveRezervacij.Active := True;
//  sqlGlaveRezervacij.Active := True;
  FDatumOd := Date;
  FDatumDo := Date;
  {PostaviRangeInSort;}
end;

function TdmGlaveRezervacij.RezervacijaPotrjena:Boolean;
begin
  Result := (tblGlaveRezervacijSTATUS.AsString = 'P') OR
            (tblGlaveRezervacijSTATUS.AsString = 'A'); {OR
            (tblGlaveRezervacijSTATUS.AsString = 'Z');   { ??? napotnice v potrjeno }
end;

procedure TdmGlaveRezervacij.DolociKoliko(Koliko:LongInt;var KolikoR,KolikoP:LongInt);
begin
  if RezervacijaPotrjena then
    begin
      KolikoR := 0;
      KolikoP := Koliko;
    end
  else
    begin
      KolikoR := Koliko;
      KolikoP := 0;
    end;
end;

procedure TdmGlaveRezervacij.tblGlaveRezervacijBeforePost(
  DataSet: TDataSet);
begin
  inherited;
  if not PreveriPodatke then
    Abort;
  { preverimo ali se je spremenil status rezervacije }
  if (JePonudba(FPrejStatus) <> JePonudba(tblGlaveRezervacijSTATUS.AsString) ) OR
     (FPrejPotrjena <> RezervacijaPotrjena) then  { sprememba }
    dmDolocila.SpremembaStatusaDolocilRezervacije(FPrejStatus,tblGlaveRezervacijSTATUS.AsString,
                                                  RezervacijaPotrjena);

  { preverimo ali se je spremenila pogodba ali partner }
  if (tblGlaveRezervacij.State = dsEdit) AND
     ((FPog_id <> tblGlaveRezervacijPOGODBA_ID.AsInteger) OR
      (FPart_id <> tblGlaveRezervacijPARTNER_ID.AsInteger)) then  { sprememba }
    dmDolocila.SpremembaPogodbeDolocilRezervacije(tblGlaveRezervacijREZERVACIJA_ID.AsInteger,
                                                  tblGlaveRezervacijPOGODBA_ID.AsInteger,
                                                  tblGlaveRezervacijPARTNER_ID.AsInteger, 99);


  if (tblGlaveRezervacij.State = dsEdit) AND
     (FPrejStatus<>tblGlaveRezervacijSTATUS.AsString) then begin
    dmKronologija.VpisiKronologijo(tblGlaveRezervacijOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                     'SPREMEMBA STATUSA REZERVACIJE - REZ:'+
                     IntToStr(tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
                     ' - '     + tblGlaveRezervacijNAZIV_OSEBA.AsString+
                     ' status: '+ tblGlaveRezervacijSTATUS.AsString);
  end;
end;

function TdmGlaveRezervacij.PreveriPodatke:Boolean;
begin
  Result := PreveriPartnerja and PreveriPlacnika and PreveriDrzavo;
end;

function TdmGlaveRezervacij.PreveriSeznam:Boolean;
begin
  with dmDolocila do
    Result := not (tblDolocila.EOF and tblDolocila.BOF);
  if not Result then
    SplosnaNapaka('Seznam doloèil ne sme biti prazen !');
end;

function TdmGlaveRezervacij.PreveriPartnerja:Boolean;
begin
  Result := tblGlaveRezervacijPARTNER_ID.AsInteger>0;
  if not Result then
    begin
      { partnerj je lahko prazen }
      Result := True;
    end
  else
    begin
      Result := dmPartner.PartnerObstaja(tblGlaveRezervacijPARTNER_ID.AsInteger);
      if not Result then begin
        if Prevedi_prm then
          SplosnaNapaka('Agencija ili grupa ne postoji !')
        else
          SplosnaNapaka('Napaèna številka partnerja !');
        tblGlaveRezervacijPARTNER_ID.FocusControl;
      end
    end;
end;

function TdmGlaveRezervacij.PreveriPlacnika:Boolean;
begin
  Result := tblGlaveRezervacijNAR_PARTNER_ID.AsInteger>0;
  if not Result then
    begin
      { partnerj je lahko prazen }
      Result := True;
    end
  else
    begin
      Result := dmPartner.PartnerObstaja(tblGlaveRezervacijNAR_PARTNER_ID.AsInteger);
      if not Result then begin
        if Prevedi_prm then
          SplosnaNapaka('Agencija ili grupa ne postoji !')
        else
          SplosnaNapaka('Napaèna številka partnerja !');
        tblGlaveRezervacijNAR_PARTNER_ID.FocusControl;
      end
    end;
end;

function TdmGlaveRezervacij.PreveriDrzavo:Boolean;
begin
  Result := tblGlaveRezervacijDRZAVA_ID.AsInteger>0;
  if not Result then begin
    Result := True;
{    if Prevedi_prm then
      SplosnaNapaka('Drzava nije upisana !')
    else
      SplosnaNapaka('Država ni doloèena !');
    tblGlaveRezervacijDRZAVA_ID.FocusControl;}
  end
  else begin
    dmSQL.Query('SELECT DRZAVA_ID FROM DRZAVA '+
                'WHERE DRZAVA_ID='+IntToStr(tblGlaveRezervacijDRZAVA_ID.AsInteger), 'dbRecepc');
    if dmSQL.Prazno then begin
      Result := false;
      if Prevedi_prm then
        SplosnaNapaka('Agencija ili grupa ne postoji !')
      else
        SplosnaNapaka('Napaèna številka države !');
      tblGlaveRezervacijDRZAVA_ID.FocusControl;
    end;
  end;
end;

procedure TdmGlaveRezervacij.PoazurirajPodatkePartnerja;
begin
  with dmPartner do
    begin
      if (tblGlaveRezervacij.State in [dsBrowse,dsInactive]) OR IzNapotnice then Exit;

      if PartnerObstaja(tblGlaveRezervacijPARTNER_ID.AsInteger) then begin
        tblGlaveRezervacij['NAZIV_OSEBA;NAS_ULICA;POSTA_ID;NAS_POSTA;TEL;FAX;EMAIL;DRZAVA_ID'] :=
          wstblPartner['KON_OSEBA;NAS_ULICA;POSTA_ID;NAZIVPOSTA;TEL;FAX;EMAIL;DRZAVA_ID'];
      {if tblPartnerji.Locate('PARTNER_ID',tblGlaveRezervacijPARTNER_ID.AsInteger,[]) then begin
        tblGlaveRezervacij['NAZIV_OSEBA;NAS_ULICA;POSTA_ID;NAS_POSTA;TEL;FAX;EMAIL;DRZAVA_ID'] :=
          tblPartnerji['KON_OSEBA;NAS_ULICA;POSTA_ID;NAZIVPOSTA;TEL;FAX;EMAIL;DRZAVA_ID'];}
        if tblGlaveRezervacij['DRZAVA_ID'] = null then
          tblGlaveRezervacij['DRZAVA_ID'] := 1;
      end;
    end;
end;

procedure TdmGlaveRezervacij.tblGlaveRezervacijPARTNER_IDChange(
  Sender: TField);
begin
  inherited;
  PoazurirajPodatkePartnerja;
end;

procedure TdmGlaveRezervacij.tblGlaveRezervacijPOSTA_IDChange(
  Sender: TField);
begin
  inherited;
  tblGlaveRezervacijNAS_POSTA.AsString := NazivPoste(tblGlaveRezervacijPOSTA_ID.AsString);
end;

function TdmGlaveRezervacij.NovaRezervacija:Integer;
{ Kreira novo prazno rezervacijo in vrne njeno sifro }
begin
  tblGlaveRezervacij.Insert;
  Result := tblGlaveRezervacij['REZERVACIJA_ID'];
  tblGlaveRezervacij.Post;
end;

procedure TdmGlaveRezervacij.PobrisiRezervacijo(Rezervacija:Integer);
begin
  inherited;
  tblGlaveRezervacij.Refresh;
end;

function TdmGlaveRezervacij.DolociloJeStorniranoSQL:Boolean;
begin
  if UporabiSQL then
    Result := not VarIsNull(sqlGlaveRezervacij['STATUS']) and
              (sqlGlaveRezervacij['STATUS']='S')
  else
    Result := False;
end;

procedure TdmGlaveRezervacij.sqlGlaveRezervacijCalcFields(
  DataSet: TDataSet);
var
  Partner : Integer;
begin
  inherited;
  Partner := sqlGlaveRezervacijPARTNER_ID.AsInteger;
  if Partner>0 then
    sqlGlaveRezervacijNAZIV.AsString := NazivPartnerja(Partner);

  try
    dmSQL.Query('select PROSTOR_ID from REZERV_PROSTORI '+
                'where REZERVACIJA_ID='+IntToStr(sqlGlaveRezervacijREZERVACIJA_ID.AsInteger)+
                 ' AND DOLOCILO_ID='+IntToStr(sqlGlaveRezervacijDOLOCILO_ID.AsInteger), 'dbRecepc');
    if not dmSQL.Prazno then
      DataSet['FizicnaSoba'] := dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger;
  except
  end;

  if sqlGlaveRezervacijSTATUS_R.AsString = 'N' then
    DataSet['Stat_Rez'] := PrevedenTekst('Nepot')
  else if sqlGlaveRezervacijSTATUS_R.AsString = 'P' then
    DataSet['Stat_Rez'] := PrevedenTekst('Pot')
  else if sqlGlaveRezervacijSTATUS_R.AsString = 'A' then begin
    if Recepcija_prm='LARIX' then
      DataSet['Stat_Rez'] := PrevedenTekst('Sem')
    else
      DataSet['Stat_Rez'] := PrevedenTekst('Pog')
  end
  else if sqlGlaveRezervacijSTATUS_R.AsString = 'I' then
    DataSet['Stat_Rez'] := PrevedenTekst('Info')
  else if sqlGlaveRezervacijSTATUS_R.AsString = 'O' then
    DataSet['Stat_Rez'] := PrevedenTekst('Opcija')
  else if sqlGlaveRezervacijSTATUS_R.AsString = 'U' then
    DataSet['Stat_Rez'] := PrevedenTekst('Ponud')
  else if sqlGlaveRezervacijSTATUS_R.AsString = 'V' then
    DataSet['Stat_Rez'] := PrevedenTekst('S-Ponud')
  else if sqlGlaveRezervacijSTATUS_R.AsString = 'Z' then
    DataSet['Stat_Rez'] := PrevedenTekst('NAPOT')
  else
    DataSet['Stat_Rez'] := sqlGlaveRezervacijSTATUS_R.AsString;

  sqlGlaveRezervacijObrat.AsString := NazivObrata(sqlGlaveRezervacijOBRAT_ID.AsInteger);

  sqlGlaveRezervacijSteviloOseb.AsString := IntToStr(sqlGlaveRezervacijKOLIKO_OSEB.AsInteger);
  if (sqlGlaveRezervacijKOLIKO_OTROK.AsInteger <> 0) AND (RezOtrok_prm OR RezOtrokPopust_prm) then
    sqlGlaveRezervacijSteviloOseb.AsString := sqlGlaveRezervacijSteviloOseb.AsString +
                                           ' (' +IntToStr(sqlGlaveRezervacijKOLIKO_OTROK.AsInteger)+')';

{  if VarIsNull(DataSet['OSEBA_ID']) or
     not dmPrijava.tblPrijava.Locate('OSEBA_ID',DataSet['OSEBA_ID'],[]) then
    DataSet['Zadnja sprememba'] := ''
  else
    DataSet['Zadnja sprememba'] := dmPrijava.tblPrijava['NAZIV'];}

  if sqlGlaveRezervacijOSEBA_ID.AsInteger <> 0 then
    sqlGlaveRezervacij['Zadnja sprememba'] := NazivOsebja(sqlGlaveRezervacijOSEBA_ID.AsInteger);

  if sqlGlaveRezervacijOSEBA_ID_R.AsInteger <> 0 then
    sqlGlaveRezervacij['PrviVpis'] := NazivOsebja(sqlGlaveRezervacijOSEBA_ID_R.AsInteger);

  if sqlGlaveRezervacijPOGODBA_ID.AsInteger <> 0 then begin
    sqlGlaveRezervacij['NosilecPogodbe'] := NazivNosilcaPogodbe(sqlGlaveRezervacijPOGODBA_ID.AsInteger);
    sqlGlaveRezervacijOpisPogodbe.AsString := OpisIzPogodbe(sqlGlaveRezervacijPOGODBA_ID.AsInteger);
  end
  else if sqlGlaveRezervacijNOSILEC_ID.AsInteger <> 0 then
    sqlGlaveRezervacij['NosilecPogodbe'] := NazivOsebja(sqlGlaveRezervacijNOSILEC_ID.AsInteger);

  if sqlGlaveRezervacijNAR_PARTNER_ID.AsInteger <> 0 then
    sqlGlaveRezervacijPlacnik.AsString := NazivPartnerja(sqlGlaveRezervacijNAR_PARTNER_ID.AsInteger);

  sqlGlaveRezervacij['Postrezba'] := dlgDolocila.cbObroki.Items.Strings[dmDolocila.IndeksOdObrokov(sqlGlaveRezervacijOBROKI.AsString)];

  if Recepcija_prm = 'DELFIN' then begin
    try
      dmSQL.Query('select RACUNI_PLACILA.ZNESEK, RACUNI.DOKUMENT_ID as RACUN,'+
                         'trunc(RACUNI.DATUM_RACUNA) as DATUM '+
                   'from RACUNI,RACUNI_PLACILA '+
                  'where RACUNI.RACUN_ID = RACUNI_PLACILA.RACUN_ID '+
                   ' and RACUNI.RACUN_ZAP = RACUNI_PLACILA.RACUN_ZAP '+
                   ' and RACUNI.VRSTA = 1 '+
                   ' and RACUNI.STATUS <> 3 '+
                   ' and nvl(RACUNI_PLACILA.STATUS,0) <> 3 '+
                   ' and RACUNI_PLACILA.REZERVACIJA_ID = '+IntToStr(sqlGlaveRezervacijREZERVACIJA_ID.AsInteger), 'dbRecepc');

      if not dmSQL.Prazno then begin
        sqlGlaveRezervacijZnesekAk.AsFloat := dmSQL.SQL.FieldByName('ZNESEK').AsFloat;
        sqlGlaveRezervacijRacunAk.AsString := dmSQL.SQL.FieldByName('RACUN').AsString;
        sqlGlaveRezervacijDatumAk.AsDateTime := dmSQL.SQL.FieldByName('DATUM').AsDateTime;
      end;
    except
    end;
  end;
end;

procedure TdmGlaveRezervacij.PostaviFilter;

begin
  FFilter := '';
  if FTekociStatus<>'' then
    FFilter := ' AND REZERVACIJA."STATUS"='''+FTekociStatus+'''';
  if FUpostevajOpcijo then
    begin
      if DatumOd<>0 then
        FFilter := FFilter+' AND REZERVACIJA."DAT_OPCIJA" >= '+FormatSQLDate(FDatumOd);
      if DatumDo<>0 then
        FFilter := FFilter+' AND REZERVACIJA."DAT_OPCIJA" <= '+FormatSQLDate(FDatumDo);
    end;
  if not FVsi then
    FFilter := FFilter + ' AND ( REZERV_DOLOCILA."DATUM_KON" >'+FormatSQLDate(Date)+')';
end;

procedure TdmGlaveRezervacij.PobrisiFilter;
begin
  FFilter := '';
end;

procedure TdmGlaveRezervacij.tblGlaveRezervacijBeforeEdit(
  DataSet: TDataSet);
begin
  inherited;
  { zapomnimo si ali je bila rezervacija na zacetku potrjena }
  FPrejPotrjena := RezervacijaPotrjena;
  FPrejStatus := tblGlaveRezervacijSTATUS.AsString;
  FPog_id := tblGlaveRezervacijPOGODBA_ID.AsInteger;
  FPart_id := tblGlaveRezervacijPARTNER_ID.AsInteger;
end;

procedure TdmGlaveRezervacij.tblGlaveRezervacijBeforeInsert(
  DataSet: TDataSet);
begin
  inherited;
  FPog_id := 0;
  FPart_id := 0;

  if (Recepcija_prm = 'TERME_MB') OR (Recepcija_prm = 'KRKA_ZDR') OR (Recepcija_prm = 'HIT') OR
     (Recepcija_prm = 'LARIX') OR (Recepcija_prm = 'OLIMJE') OR (DefStatusRez_prm='P') then
    FPrejPotrjena := true
  else
    FPrejPotrjena := False; { rezervacija na zacetku ni bila potrjena }
end;

procedure TdmGlaveRezervacij.tblGlaveRezervacijBeforeDelete(
  DataSet: TDataSet);
begin
  inherited;

  if IzNapotnice then begin
    dmsql.Exec('update NAPOTNICA set STATUS='+#39+'0'+#39+
               ' where NAPOTNICA_ID='+IntToStr(tblGlaveRezervacijNAS_ZNAK.AsInteger), 'dbRecepc');
  end;
end;

function TdmGlaveRezervacij.PodajImeExcel(IniDir,IniFileName : string; var ImeDat : string) : boolean;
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
