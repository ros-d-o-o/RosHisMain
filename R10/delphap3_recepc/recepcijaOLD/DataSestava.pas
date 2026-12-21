unit DataSestava;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DataSestavaOsnova, DB;

type
  TdmSestava = class(TdmSestavaOsnova)
    dsSestava: TDataSource;
    tblCenikValuta0: TStringField;
    tblCenikCena0: TFloatField;
    tblCenikValuta1: TStringField;
    tblCenikCena1: TFloatField;
    tblCenikValuta2: TStringField;
    tblCenikCena2: TFloatField;
    tblCenikValuta3: TStringField;
    tblCenikCena3: TFloatField;
    tblCenikValuta4: TStringField;
    tblCenikCena4: TFloatField;
    tblCenikValuta5: TStringField;
    tblCenikCena5: TFloatField;
    tblCenikValuta6: TStringField;
    tblCenikCena6: TFloatField;
    tblCenikValuta7: TStringField;
    tblCenikCena7: TFloatField;
    tblCenikValuta8: TStringField;
    tblCenikCena8: TFloatField;
    tblCenikValuta9: TStringField;
    tblCenikCena9: TFloatField;
    tblSestavaNazivstoritve: TStringField;
    tblSestavaNazivizpis: TStringField;
    tblSestavaProcentTarife: TFloatField;
    tblSestavaNazivpopust: TStringField;
    tblSestavaOblikaStor: TStringField;
    procedure tblSestavaBeforeDelete(DataSet: TDataSet);
    procedure tblSestavaCalcFields(DataSet: TDataSet);
    procedure tblSestavaBeforePost(DataSet: TDataSet);
    procedure tblSestavaBeforeEdit(DataSet: TDataSet);
    procedure tblSestavaAfterPost(DataSet: TDataSet);
  private
    { Private declarations }
    Kolicina_old : integer;
    function GetTekociCenikAI:Integer;
  public
    { Public declarations }

    procedure DodajStoritev(Vrsta,Sifra:Integer);
    procedure BrisiStoritev(Vrsta,Sifra:Integer);
    function  StoritevZeObstaja(Vrsta,Sifra:Integer):Boolean;
    function  ValutaZeObstaja(Valuta:Integer):Boolean;
    procedure PobrisiTekocoSestavo;
    procedure PoazurirajGlavoTekoce; { izracuna nove cene v glavi }
    function  CenaTekoceSestavine(Valuta:Integer;var Cena:Double):Boolean;
    procedure DodajValuto(Povezava,Valuta:Integer);
    function  NajdiValuto(Indeks:Integer):Integer;
    { Vrsne kodo i-te valute }

    property TekociCenikAI : Integer read GetTekociCenikAI;
  end;

var
  dmSestava: TdmSestava;

implementation

uses
  DataStoritveOsnova, DataCeneSestave, DataCenik, DataCeneCenika, DataImena, 
  DataCeneOsnova, DataValuteOsnova, DataSQL, Global_params, DataKronologija, 
  AppGlob;

{$R *.DFM}


function PrenesenaCenaSestavine(Obr,P_ID,AI, Vrsta,Sifra,Valuta : integer) : double;
begin
  Result := 0;

  try
    dmSQL.Query('select cenik_sestav_vr.CENA as Cena '+
                'from cenik_sestav_vr,cenik_sest '+
                'where cenik_sest.SES_CENIK_AI = cenik_sestav_vr.SES_CENIK_AI '+
                 ' and cenik_sest.VRSTA_STORITVE = '+IntToStr(Vrsta) +
                 ' and cenik_sest.STORITEV_ID = '+IntToStr(Sifra) +
                 ' and cenik_sestav_vr.VALUTA_ID = '+IntToStr(Valuta) +
                 ' and cenik_sest.SES_CENIK_AI = (select Max(cenik_sest.SES_CENIK_AI) '+
		                                 'from cenik_sest,cenik '+
		                                 'where cenik_sest.VRSTA_STORITVE = '+IntToStr(Vrsta) +
	                                         ' and cenik_sest.STORITEV_ID = '+IntToStr(Sifra) +
                                                 ' and cenik.OBRAT_ID = '+IntToStr(Obr) +
                                                 ' and cenik.POGODBA_ID = '+IntToStr(P_ID) +
                                                 ' and cenik.CENIK_AI = cenik_sest.CENIK_AI '+
                                                 ' and cenik.CENIK_AI <> '+IntToStr(AI) +')', 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('CENA').AsFloat;
  except
  end;

end;

procedure TdmSestava.DodajStoritev(Vrsta,Sifra:Integer);
var
  i : Integer;
  Cene : TSeznamCen;
  Cena : Double;
begin
  { napolnimo seznam cen }
  Cene := TSeznamCen.Create;

  if not tblSestava.EOF or not tblSestava.BOF then { nekaj je ze podanega }
    dmCeneSestave.NapolniSeznamCen(tblSestava['SES_CENIK_AI'],Cene);

  { generiramo storitev }
  if dmStoritveOsnova.tblStoritve.Locate('VRSTA_STORITVE;STORITEV_ID',
                                         VarArrayOf([Vrsta,Sifra]),[]) then
    begin
      KopirajTekocoStoritev(TekociCenikAI);
      tblSestava.GotoCurrent(dmSestavaOsnova.tblSestava);
    end;

  for i:=0 to Cene.Count-1 do begin
    if Vrsta=2 then
      Cena := PrenesenaCenaSestavine(dmCenik.TekociObrat,dmCenik.TekocaPogodba,TekociCenikAI,
                                     Vrsta,Sifra,TElSeznamaCen(Cene.Items[i]).Valuta)
    else
      Cena := 0;

    dmCeneSestave.PostaviCeno(SESCenikAI,TElSeznamaCen(Cene.Items[i]).Valuta, Cena);
    dmCeneSestave.PopraviCeno(SESCenikAI,TElSeznamaCen(Cene.Items[i]).Valuta, Cena);
  end;

  Cene.Free;
end;

procedure TdmSestava.DodajValuto(Povezava,Valuta:Integer);
var
  Cena : Double;
begin
  dmSestavaOsnova.tblSestava.SetRange([Povezava],[Povezava]);
  while not dmSestavaOsnova.tblSestava.EOF do
    begin
      if dmSestavaOsnova.tblSestava['VRSTA_STORITVE']=2 then
        Cena := PrenesenaCenaSestavine(dmCenik.tblCenikOBRAT_ID.AsInteger{dmCenik.TekociObrat},dmCenik.TekocaPogodba,TekociCenikAI,
                                       dmSestavaOsnova.tblSestava['VRSTA_STORITVE'],
                                       dmSestavaOsnova.tblSestava['STORITEV_ID'],Valuta)
      else
        Cena := 0;


      dmCeneSestave.PostaviCeno(dmSestavaOsnova.tblSestava['SES_CENIK_AI'],Valuta,0);
      if Cena <> 0 then
        dmCeneSestave.PopraviCeno(dmSestavaOsnova.tblSestava['SES_CENIK_AI'],Valuta,Cena);
      dmSestavaOsnova.tblSestava.Next;
    end;
  dmSestavaOsnova.tblSestava.CancelRange;
end;

function TdmSestava.NajdiValuto(Indeks:Integer):Integer;
{ Vrsne kodo i-te valute }
var
  Cene : TSeznamCen;
begin
  Result := -1;
  { napolnimo seznam cen }
  Cene := TSeznamCen.Create;

  if not tblSestava.EOF or not tblSestava.BOF then { nekaj je ze podanega }
    dmCeneSestave.NapolniSeznamCen(tblSestava['SES_CENIK_AI'],Cene);

  if (Indeks>=0) and (Indeks<=Cene.Count-1) then
    Result := TElSeznamaCen(Cene.Items[Indeks]).Valuta;

  Cene.Free;
end;

procedure TdmSestava.BrisiStoritev(Vrsta,Sifra:Integer);
begin
  if StoritevZeObstaja(Vrsta,Sifra) then
    begin
      dmSestavaOsnova.tblSestava.Delete;
      tblSestava.Refresh;
      PoazurirajGlavoTekoce;
    end;
end;

function TdmSestava.StoritevZeObstaja(Vrsta,Sifra:Integer):Boolean;
begin
  Result := dmSestavaOsnova.tblSestava.Locate(
      'CENIK_AI;VRSTA_STORITVE;STORITEV_ID',
      VarArrayOf([TekociCenikAI,Vrsta,Sifra]),[]);
end;

function TdmSestava.ValutaZeObstaja(Valuta:Integer):Boolean;
begin
  Result := False;
(*
  dmSestavaOsnova.tblSestava.SetRange([TekociCenikAI],[TekociCenikAI]);
  while not dmSestavaOsnova.tblSestava.EOF and not Result do
    begin
      Result := dmSestavaOsnova.tblSestava['VALUTA_ID']=Valuta;
      dmSestavaOsnova.tblSestava.Next;
    end;
  dmSestavaOsnova.tblSestava.CancelRange;
*)
end;

function TdmSestava.GetTekociCenikAI:Integer;
begin
  Result := dmCenik.CenikAI;
end;

procedure TdmSestava.tblSestavaBeforeDelete(DataSet: TDataSet);
var
  Izpis_s, Pop_s : string;
begin
  inherited;
  dmCeneCenika.PobrisiVseCene(SESCenikAI);

  if tblSestavaIZPIS_DANE.AsInteger=1 then
    Izpis_s := 'NE'
  else
    Izpis_s := 'DA';

  if tblSestavaDOVOLJEN_POPUST.AsInteger=1 then
    Pop_s := 'NE'
  else
    Pop_s := 'DA';

  dmKronologija.VpisiKronologijo(dmCenik.tblCenikOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
               'BRISANJE SESTAVINE -  CENIK:'+ IntToStr(dmCenik.tblCenikPOGODBA_ID.AsInteger)+
                                    ' Datum:'+ DateToStr(dmCenik.tblCenikDAT_VELJ_OD.AsDateTime)+
                                   ' - STOR:'+ IntToStr(dmCenik.tblCenikVRSTA_STORITVE.AsInteger)+'/'+
                                               IntToStr(dmCenik.tblCenikSTORITEV_ID.AsInteger)+' '+
                                               dmCenik.tblCenikNAZIV.AsString+
                                   ' - SEST:'+ IntToStr(tblSestava['VRSTA_STORITVE'])+'/'+
                                               IntToStr(tblSestava['STORITEV_ID'])+' '+
                                               tblSestavaNazivstoritve.AsString+' '+
                                      'kol: '+ IntToStr(tblSestavaKOLICINA.AsInteger)+' '+
                                    'izpis: '+ Izpis_s+' '+
                                   'popust: '+ Pop_s);

end;

procedure TdmSestava.PobrisiTekocoSestavo;
begin
  PobrisiSestavo(SESCenikAI);
end;

procedure TdmSestava.PoazurirajGlavoTekoce; { izracuna nove cene v glavi }
begin
  dmSestavaOsnova.PoazurirajGlavo(TekociCenikAI);
end;

function TdmSestava.CenaTekoceSestavine(Valuta:Integer;var Cena:Double):Boolean;
begin
  Result := dmCeneSestave.CenaObstaja(SESCenikAI,Valuta);
  if Result then
    Cena := dmCeneSestave.tblCene['CENA']
  else
    Cena := 0;
end;

procedure TdmSestava.tblSestavaCalcFields(DataSet: TDataSet);
var
  I : Integer;
  Cene : TSeznamCen;
begin
  inherited;
  tblSestava['Naziv storitve'] :=
    dmStoritveOsnova.ImeStoritve(tblSestavaVRSTA_STORITVE.AsInteger,tblSestavaSTORITEV_ID.AsInteger);

  tblSestava['ProcentTarife'] :=
    dmStoritveOsnova.ProcentTarifeStoritve(tblSestavaVRSTA_STORITVE.AsInteger,tblSestavaSTORITEV_ID.AsInteger);

  if tblSestavaOBLIKA_STORITVE.AsInteger<>0 then
    tblSestava['OblikaStor'] := Stor_traja_str
  else
    tblSestava['OblikaStor'] := Stor_kolic_str;

  if tblSestavaIZPIS_DANE.AsInteger<>0 then
    tblSestava['Naziv izpis'] := 'NE'
  else
    tblSestava['Naziv izpis'] := 'DA';

  if tblSestavaDOVOLJEN_POPUST.AsInteger<>0 then
    tblSestava['Naziv popust'] := 'NE'
  else
    tblSestava['Naziv popust'] := 'DA';

  Cene := TSeznamCen.Create;
  try
    dmCeneSestave.NapolniSeznamCen(tblSestavaSES_CENIK_AI.AsInteger,Cene);
    for I:=0 to Cene.Count-1 do
      with TElSeznamaCen(Cene[I]) do
        begin
          tblSestava['Valuta'+IntToStr(I)] := dmValuteOsnova.ImeValute(Valuta);
          tblSestava.FieldByName('Cena'+IntToStr(I)).AsFloat := Cena;
        end;
  finally
    Cene.Free;
  end;
end;

procedure TdmSestava.tblSestavaBeforePost(DataSet: TDataSet);
begin
  if (tblSestavaVRSTA_STORITVE.AsInteger>=5) AND
     (tblSestavaIZPIS_DANE.AsInteger <> 0) AND
     (dmStoritveOsnova.ProcentTarifeStoritve(dmCenik.tblCenik['VRSTA_STORITVE'],
                                             dmCenik.tblCenik['STORITEV_ID'])<>
      tblSestavaProcentTarife.AsFloat) AND
     (not SkrijPaket_prm) then
    tblSestavaIZPIS_DANE.AsInteger := 0;

  inherited;
end;

procedure TdmSestava.tblSestavaBeforeEdit(DataSet: TDataSet);
begin
  inherited;
  Kolicina_old := tblSestavaKOLICINA.AsInteger;
end;

procedure TdmSestava.tblSestavaAfterPost(DataSet: TDataSet);
begin
  inherited;
  if (dmCenik.tblCenikVRSTA_STORITVE.AsInteger = 3) AND
     (tblSestavaVRSTA_STORITVE.AsInteger in [1,2,3,4]) AND
     (tblSestavaKOLICINA.AsInteger <> Kolicina_old) then begin
    dmsql.exec('update CENIK_SEST set KOLICINA = '+IntToStr(tblSestavaKOLICINA.AsInteger)+
               ' where VRSTA_STORITVE in (1,2,3,4) '+
                 ' and SES_CENIK_AI <> '+IntToStr(tblSestavaSES_CENIK_AI.AsInteger) +
                 ' and CENIK_AI = '+IntToStr(tblSestavaCENIK_AI.AsInteger), 'dbRecepc');
    tblSestava.Refresh;
  end;

{  dmKronologija.VpisiKronologijo(dmCenik.tblCenikOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
               'SPREMEMBA SESTAVINE - CEN:'+
               IntToStr(dmCenik.tblCenikVRSTA_STORITVE.AsInteger)+'/'+
               IntToStr(dmCenik.tblCenikSTORITEV_ID.AsInteger)+'/'+
               IntToStr(dmCenik.tblCenikPOGODBA_ID.AsInteger)+'/'+
               DateToStr(dmCenik.tblCenikDAT_VELJ_OD.AsDateTime)+' '+
               dmCenik.tblCenikNAZIV.AsString+' '+
               ' - SES:'  + IntToStr(tblSestava['VRSTA_STORITVE'])+'/'+
                            IntToStr(tblSestava['STORITEV_ID'])+' '+
                            tblSestavaNazivstoritve.AsString);}
end;

end.
