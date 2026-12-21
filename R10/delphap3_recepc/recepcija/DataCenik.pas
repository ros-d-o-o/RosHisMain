unit DataCenik;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataCenikOsnova, DB, Variants, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmCenik = class(TdmCenikOsnova)
    dsCenik: TDataSource;
    tblCenikCena1: TFloatField;
    tblCenikCena0: TFloatField;
    tblCenikCena2: TFloatField;
    tblCenikCena3: TFloatField;
    tblCenikCena4: TFloatField;
    tblCenikCena5: TFloatField;
    tblCenikCena9: TFloatField;
    tblCenikCena6: TFloatField;
    tblCenikCena7: TFloatField;
    tblCenikCena8: TFloatField;
    tblCenikValuta0: TStringField;
    tblCenikValuta1: TStringField;
    tblCenikValuta3: TStringField;
    tblCenikValuta4: TStringField;
    tblCenikValuta5: TStringField;
    tblCenikValuta6: TStringField;
    tblCenikValuta7: TStringField;
    tblCenikValuta8: TStringField;
    tblCenikValuta9: TStringField;
    tblCenikValuta2: TStringField;
    tblCenikNazivobrata: TStringField;
    Pribitek_proc: TFDStoredProc;
    procedure tblCenikBeforeDelete(DataSet: TDataSet);
    procedure tblCenikCalcFields(DataSet: TDataSet);
    procedure dmCenikOsnovaCreate(Sender: TObject);
  private
    { Private declarations }
    FTekocaPogodba : Integer;
    FTekociObrat  : Integer;
    FTekociDatum,
    FTekociDatumDo: TDateTime;
    FTekocaVrsta  : Integer;
    FTekociSort   : Integer;
    FTekocaValuta : Integer;

    FPogodbeniCenik : Boolean;

    procedure SetTekocaPogodba(Value:Integer);
    procedure SetTekociObrat(Value:Integer);
    procedure SetTekociDatum(Value:TDateTime);
    procedure SetTekociDatumDo(Value:TDateTime);
    procedure SetTekocaVrsta(Value:Integer);
    procedure SetTekociSort(Value:Integer);
    procedure SetTekocaValuta(Value:Integer);
    procedure PostaviRangeInSort;
    procedure UpostevajSprememboValute; { zaenkrat prazno ! }
  public
    { Public declarations }
    ListaZaPrenos : TList;
    procedure NastaviRange(Pogodba,Obrat:Integer;Datum,DatumDo:TDateTime;Vrsta:Integer);
    procedure PobrisiTekociCenik;
    function Search(SearchStr : string):Boolean;

    procedure DodajStoritev(Vrsta,Sifra,TT:Integer);
    procedure BrisiStoritev(Vrsta,Sifra:Integer);
    function StoritevZeObstaja(Vrsta,Sifra:Integer):Boolean;
    function Sinhroniziraj(Vrsta,Sifra:Integer):Boolean;

    property TekocaPogodba : Integer read FTekocaPogodba write SetTekocaPogodba;
    property TekociObrat : Integer read FTekociObrat write SetTekociObrat;
    property TekociDatum : TDateTime read FTekociDatum write SetTekociDatum;
    property TekociDatumDo : TDateTime read FTekociDatumDo write SetTekociDatumDo;
    property TekocaVrsta : Integer read FTekocaVrsta write SetTekocaVrsta;
    property TekociSort  : Integer read FTekociSort write SetTekociSort;
    property TekocaValuta : Integer read FTekocaValuta write SetTekocaValuta;
    procedure RazdeliPoTerminih(Pog : integer);
  end;

var
  dmCenik: TdmCenik;

implementation

uses
  FinGlob, DataStoritveOsnova, DataStoritve, DataCeneOsnova, DataCeneCenika, 
  DataSestavaOsnova, DataImena, FormIzbiraCenika, DataValuteOsnova, RecpGlob, 
  FormCenikOsnova, Global_params, DataKronologija, AppGlob;

{$R *.DFM}

procedure TdmCenik.SetTekocaPogodba(Value:Integer);
begin
  if FTekocaPogodba<>Value then
    begin
      FTekocaPogodba := Value;
      PostaviRangeInSort;
    end;
end;

procedure TdmCenik.SetTekociObrat(Value:Integer);
begin
  if FTekociObrat<>Value then
    begin
      FTekociObrat := Value;
      PostaviRangeInSort;
    end;
end;

procedure TdmCenik.SetTekociDatum(Value:TDateTime);
begin
  if FTekociDatum<>Value then
    begin
      FTekociDatum := Value;
      PostaviRangeInSort;
    end;
end;

procedure TdmCenik.SetTekociDatumDo(Value:TDateTime);
begin
  if FTekociDatumDo<>Value then
    begin
      FTekociDatumDo := Value;
    end;
end;

procedure TdmCenik.SetTekocaVrsta(Value:Integer);
begin
  if FTekocaVrsta<>Value then
    begin
      FTekocaVrsta := Value;
      PostaviRangeInSort;
    end;
end;

procedure TdmCenik.SetTekociSort(Value:Integer);
begin
  if FTekociSort<>Value then
    begin
      FTekociSort := Value;
      PostaviRangeInSort;
    end;
end;

procedure TdmCenik.SetTekocaValuta(Value:Integer);
begin
  if FTekocaValuta<>Value then
    begin
      FTekocaValuta := Value;
      UpostevajSprememboValute;
    end;
end;

procedure TdmCenik.UpostevajSprememboValute;
begin
  if FTekocaValuta>=0 then { prikazujemo samo eno valuto }
    begin
    end
  else { prikazujemo vec valut }
    begin
    end;
end;

procedure TdmCenik.NastaviRange(Pogodba,Obrat:Integer;Datum,DatumDo:TDateTime;Vrsta:Integer);
begin
  FTekocaPogodba := Pogodba;
  FTekociObrat   := Obrat;
  FTekociDatum   := Datum;
  FTekociDatumDo   := DatumDo;
  FTekocaVrsta   := Vrsta;
  PostaviRangeInSort;
end;

procedure TdmCenik.PostaviRangeInSort;
var
  Kljuc : string;
begin
  FPogodbeniCenik := FTekocaPogodba<=MAX_POG_CENIK;
  if FPogodbeniCenik then
    begin
      {Kljuc := 'POGODBA_ID;';
      if FTekocaVrsta<>VSE_VRSTE then
        Kljuc := Kljuc+'VRSTA_STORITVE;NAZIV;DAT_VELJ_OD'
      else
        Kljuc := Kljuc+'NAZIV;DAT_VELJ_OD';}
      if TekociSort=0 then
        Kljuc := 'POGODBA_ID;OBRAT_ID;DAT_VELJ_OD;VRSTA_STORITVE;NAZIV'
      else
        Kljuc := 'POGODBA_ID;OBRAT_ID;DAT_VELJ_OD;VRSTA_STORITVE;STORITEV_ID';
    end
  else
    begin
      Kljuc := 'POGODBA_ID;OBRAT_ID;DAT_VELJ_OD;';
      if FTekocaVrsta<>VSE_VRSTE then
        begin
          if TekociSort=0 then
            Kljuc := Kljuc+'VRSTA_STORITVE;NAZIV'
          else
            Kljuc := Kljuc+'VRSTA_STORITVE;STORITEV_ID';
        end
      else
        Kljuc := Kljuc+'NAZIV';
    end;
  tblCenik.IndexFieldNames := Kljuc;
  tblCenik.CancelRange;

  if FTekocaVrsta<>VSE_VRSTE then
    {if FPogodbeniCenik then   !!!!
      tblCenik.SetRange([FTekocaPogodba,FTekocaVrsta],
                        [FTekocaPogodba,FTekocaVrsta])
    else}
      tblCenik.SetRange([FTekocaPogodba,FTekociObrat,FTekociDatum,FTekocaVrsta],
                        [FTekocaPogodba,FTekociObrat,FTekociDatum,FTekocaVrsta])
  else
    
    if FPogodbeniCenik AND (not frmCenikOsnova.FIzvajamoIzbiro) then
      tblCenik.SetRange([FTekocaPogodba],[FTekocaPogodba])
    else
      tblCenik.SetRange([FTekocaPogodba,FTekociObrat,FTekociDatum],
                        [FTekocaPogodba,FTekociObrat,FTekociDatum]);
  tblCenik.Refresh;
end;

procedure TdmCenik.PobrisiTekociCenik;
begin
  PobrisiCenik(FTekocaPogodba,FTekociObrat,FTekociDatum);
end;

function TdmCenik.Search(SearchStr : string):Boolean;
begin
  Result := True;
  if SearchStr='' then Exit; { nic }
  if FTekocaVrsta<>VSE_VRSTE then
    begin
      if FtekociSort=0 then
        Result := tblCenik.Locate(tblCenik.IndexFieldNames,
            VarArrayOf([FTekocaPogodba,FTekociObrat,FTekociDatum,FTekocaVrsta,SearchStr]),
            [loCaseInsensitive,loPartialKey])
      else
        begin
          Result := IsNumber(SearchStr);
          if Result then
            tblCenik.FindNearest([FTekocaPogodba,FTekociObrat,FTekociDatum,FTekocaVrsta,StrToIntDef(SearchStr,0)]);
        end;
    end
  else
    Result := tblCenik.Locate(tblCenik.IndexFieldNames,
            VarArrayOf([FTekocaPogodba,FTekociObrat,FTekociDatum,SearchStr]),
            [loCaseInsensitive,loPartialKey]);
end;

procedure TdmCenik.DodajStoritev(Vrsta,Sifra,TT:integer);
begin
  if dmStoritveOsnova.tblStoritve.Locate('VRSTA_STORITVE;STORITEV_ID',VarArrayOf([Vrsta,Sifra]),[]) then
    begin
      KopirajTekocoStoritev(FTekocaPogodba,FTekociObrat,FTekociDatum,FTekociDatumDo,TT);
      tblCenik.GotoCurrent(dmCenikOsnova.tblCenik);
    end;
end;

procedure TdmCenik.BrisiStoritev(Vrsta,Sifra:Integer);
begin
  if StoritevZeObstaja(Vrsta,Sifra) then
    begin
      dmCenikOsnova.tblCenik.Delete;
      tblCenik.Refresh;
    end;
end;

function TdmCenik.StoritevZeObstaja(Vrsta,Sifra:Integer):Boolean;
begin
  Result := dmCenikOsnova.tblCenik.Locate(
      'POGODBA_ID;OBRAT_ID;DAT_VELJ_OD;VRSTA_STORITVE;STORITEV_ID',
      VarArrayOf([FTekocaPogodba,FTekociObrat,FTekociDatum,Vrsta,Sifra]),[]);
end;

function TdmCenik.Sinhroniziraj(Vrsta,Sifra:Integer):Boolean;
begin
  Result := tblCenik.Locate(
      'POGODBA_ID;OBRAT_ID;DAT_VELJ_OD;VRSTA_STORITVE;STORITEV_ID',
      VarArrayOf([FTekocaPogodba,FTekociObrat,FTekociDatum,Vrsta,Sifra]),[]);
end;

procedure TdmCenik.tblCenikBeforeDelete(DataSet: TDataSet);
begin
  inherited;
  dmCeneCenika.PobrisiVseCene(CenikAI);
  dmSestavaOsnova.PobrisiSestavo(CenikAI);

  dmKronologija.VpisiKronologijo(dmCenik.tblCenikOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
               'BRISANJE STORITVE CENIKA -  CENIK:'+ IntToStr(dmCenik.tblCenikPOGODBA_ID.AsInteger)+
                                          ' Datum:'+ DateToStr(dmCenik.tblCenikDAT_VELJ_OD.AsDateTime)+
                                         ' - STOR:'+ IntToStr(dmCenik.tblCenikVRSTA_STORITVE.AsInteger)+'/'+
                                                     IntToStr(dmCenik.tblCenikSTORITEV_ID.AsInteger)+' '+
                                                     dmCenik.tblCenikNAZIV.AsString);

end;

procedure TdmCenik.tblCenikCalcFields(DataSet: TDataSet);
var
  I : Integer;
  Cene : TSeznamCen;
  ECena : Double; { ena cena }
begin
  inherited;
  if frmIzbiraCenika=nil then Exit;
  if (tblCenik['OBRAT_ID']<>Null) AND tblCenik.FieldByName('Naziv obrata').Visible then
    {tblCenik['Naziv obrata'] := frmIzbiraCenika.cbObrat.Items[tblCenik['OBRAT_ID']-1];}
    tblCenik['Naziv obrata'] := frmIzbiraCenika.cbObrat.Items[PozicijaObrata(tblCenik['OBRAT_ID'])];
  if FTekocaValuta<0 then { prikazujemo vse valute }
    begin
      Cene := TSeznamCen.Create;
      try
        dmCeneCenika.NapolniSeznamCen(CenikAI,Cene);
        for I:=0 to Cene.Count-1 do
          with TElSeznamaCen(Cene[I]) do
            begin
              tblCenik['Valuta'+IntToStr(I)] := dmValuteOsnova.ImeValute(Valuta);
              tblCenik.FieldByName('Cena'+IntToStr(I)).AsFloat := Cena;
            end;
      finally
        Cene.Free;
      end;
    end
  else { prikazujemo samo eno valuto }
    begin
      ECena := dmCeneCenika.CenaStoritve(CenikAI,FTekocaValuta); { ena cena }
      tblCenik['Valuta0'] := dmValuteOsnova.ImeValute(FTekocaValuta);
      tblCenik.FieldByName('Cena0').AsFloat := ECena;
    end;
end;

procedure TdmCenik.dmCenikOsnovaCreate(Sender: TObject);
begin
  FTekocaValuta := -999;
  inherited;
end;

procedure TdmCenik.RazdeliPoTerminih(Pog : integer);
begin
  Pribitek_proc.ParamByName('in_cenik_id').asinteger:=Pog;
  Pribitek_proc.ExecProc;
end;


end.
