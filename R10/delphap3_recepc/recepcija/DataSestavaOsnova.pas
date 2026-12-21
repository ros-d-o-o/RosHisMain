unit DataSestavaOsnova;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmSestavaOsnova = class(TDataModule)
    tblSestava: TFDTable;
    tblSestavaCENIK_AI: TFloatField;
    tblSestavaVRSTA_STORITVE: TFloatField;
    tblSestavaKOLICINA: TFloatField;
    tblSestavaIZPIS_DANE: TFloatField;
    tblSestavaSES_CENIK_AI: TFloatField;
    tblSestavaNazivVrste: TStringField;
    tblSestavaSTORITEV_ID: TFloatField;
    tblSestavaDOVOLJEN_POPUST: TFloatField;
    tblSestavaOBLIKA_STORITVE: TFloatField;
    procedure dmSestavaOsnovaCreate(Sender: TObject);
    procedure tblSestavaCalcFields(DataSet: TDataSet);
    procedure tblSestavaNewRecord(DataSet: TDataSet);
    procedure tblSestavaBeforeCancel(DataSet: TDataSet);
    procedure tblSestavaBeforeDelete(DataSet: TDataSet);
    procedure tblSestavaBeforePost(DataSet: TDataSet);
    procedure tblSestavaBeforeEdit(DataSet: TDataSet);
  private
    { Private declarations }
    KOL_old,IZPIS_old,POP_old : Integer;
    function GetSESCenikAI:Integer;
  public
    { Public declarations }
    procedure PobrisiSestavo(Povezava:Integer);
    procedure PostaviKolicino(Kolicina:Double);
    procedure PostaviIzpis(SeIzpise:Boolean);

    procedure KopirajSestavo(Povezava,NPovezava:Integer);
    procedure KopirajTekocoSestavo(NPovezava:Integer);
    procedure KopirajTekocoStoritev(NPovezava:Integer);

    procedure BrisiValuto(Povezava,Valuta:Integer);
    procedure PoazurirajGlavo(Povezava:Integer);
    { izracuna nove cene v glavi }

    function KorigirajCene(Povezava,Vrsta,Storitev,Valuta:Integer;
                           Razlika:Double;OhraniCenoBivanja:Boolean):Boolean;
    { Vrne True, ce je potrebno korigirati ceno na visjem nivoju }
    function SpremeniCene(Povezava:Integer;Faktor:Double):Boolean;
    { Vrne True, ce je potrebno korigirati ceno na visjem nivoju }
    function SpremeniCeneEneValute(Povezava,Valuta:Integer;Faktor:Double):Boolean;
    { Vrne True, ce je potrebno korigirati ceno na visjem nivoju }

    procedure PoazurirajCenoBivanja(Povezava,Valuta:Integer;Delta:Double);
    { popravi ceno prostora znotraj sestave za vrednost Delta }
    procedure PoazurirajCenoDS(Povezava,Valuta:Integer;Delta:Double);
    { popravi ceno prve storitve znotraj sestave za vrednost Delta }

    property SESCenikAI : Integer read GetSESCenikAI;
  end;

var
  dmSestavaOsnova: TdmSestavaOsnova;

implementation

uses
  DataStoritveOsnova, DataImena, DataCeneSestave, DataCenik, DataCeneCenika, 
  DataAICeniki, RecpGlob, DataSQL, DataKronologija, AppGlob;

{$R *.DFM}


procedure TdmSestavaOsnova.PobrisiSestavo(Povezava:Integer);
begin
  dmSestavaOsnova.tblSestava.SetRange([Povezava],[Povezava]);
  while not dmSestavaOsnova.tblSestava.EOF do
    dmSestavaOsnova.tblSestava.Delete;
  dmSestavaOsnova.tblSestava.CancelRange;
end;

procedure TdmSestavaOsnova.KopirajSestavo(Povezava,NPovezava:Integer);
var
  Bookmark : TBookmarkStr;
begin
  dmSestavaOsnova.tblSestava.SetRange([Povezava],[Povezava]);
//  dmSestavaOsnova.tblSestava.CachedUpdates := True;
  while not dmSestavaOsnova.tblSestava.EOF do
    begin
      Bookmark := dmSestavaOsnova.tblSestava.Bookmark;
      dmSestavaOsnova.KopirajTekocoSestavo(NPovezava);
      dmSestavaOsnova.tblSestava.Bookmark := Bookmark;
      dmSestavaOsnova.tblSestava.Next;
    end;
//  dmSestavaOsnova.tblSestava.DataBase.ApplyUpdates([dmSestavaOsnova.tblSestava]);
//  dmSestavaOsnova.tblSestava.CachedUpdates := False;
  dmSestavaOsnova.tblSestava.CancelRange;
end;

  function PodajKolicinoProstora(AI : integer) : integer;
  begin
    Result := 1;

    try
      dmSQL.Query('select KOLICINA from CENIK_SEST '+
                  ' where VRSTA_STORITVE in (1,2,3,4) '+
                    ' and CENIK_AI='+IntToStr(AI) +
                  ' order by VRSTA_STORITVE', 'dbRecepc');
      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('KOLICINA').AsInteger > 0) then
        Result := dmSQL.SQL.FieldByName('KOLICINA').AsInteger;
    except
    end;
  end;

procedure TdmSestavaOsnova.KopirajTekocoSestavo(NPovezava:Integer);
var
  CurRec : array[0..1000] of Char;
  SSifraAI : Integer;
  NSifraAI : Integer;
begin
  SSifraAI := tblSestava['SES_CENIK_AI'];
  tblSestava.GetCurrentRecord(CurRec);
  tblSestava.Append;
  NSifraAI := tblSestava['SES_CENIK_AI'];
  Move(CurRec,tblSestava.ActiveBuffer[0],tblSestava.RecordSize);
  tblSestava['CENIK_AI']     := NPovezava;
  tblSestava['SES_CENIK_AI'] := NSifraAI;

  if (dmCenik.tblCenikVRSTA_STORITVE.AsInteger = 3) AND
     (tblSestavaVRSTA_STORITVE.AsInteger in [2,3,4]) then
    tblSestavaKOLICINA.AsInteger := PodajKolicinoProstora(tblSestavaCENIK_AI.AsInteger);

  tblSestava.Post;
  with dmCeneSestave do
    KopirajCeneSestaveTabela(tblCene,SSifraAI,NSifraAI,NPovezava,NoTransform);
end;

procedure TdmSestavaOsnova.KopirajTekocoStoritev(NPovezava:Integer);
begin
  with dmSestavaOsnova do
    begin
      tblSestava.Append;
      tblSestava['VRSTA_STORITVE'] := dmStoritveOsnova.tblStoritve['VRSTA_STORITVE'];
      tblSestava['STORITEV_ID'] := dmStoritveOsnova.tblStoritve['STORITEV_ID'];
      tblSestava['CENIK_AI']    := NPovezava;

      if (dmCenik.tblCenikVRSTA_STORITVE.AsInteger = 3) AND
         (tblSestavaVRSTA_STORITVE.AsInteger in [2,3,4]) then
        tblSestavaKOLICINA.AsInteger := PodajKolicinoProstora(tblSestavaCENIK_AI.AsInteger);

      tblSestava.Post;
    end;
end;

function  TdmSestavaOsnova.GetSESCenikAI:Integer;
begin
  Result := tblSestavaSES_CENIK_AI.AsInteger;
end;

procedure TdmSestavaOsnova.dmSestavaOsnovaCreate(Sender: TObject);
begin
//  tblSestava.AfterPost := dmRecpGlob.CommitAfterPost; { doda Commit za vsaki post }
  tblSestava.Active := True;
end;

procedure TdmSestavaOsnova.tblSestavaCalcFields(DataSet: TDataSet);
begin
  tblSestava['Naziv vrste'] := dmImena.ImeVrste[tblSestavaVRSTA_STORITVE.AsInteger];
end;

procedure TdmSestavaOsnova.tblSestavaNewRecord(DataSet: TDataSet);
begin
  tblSestavaVRSTA_STORITVE.AsInteger := 0;
  tblSestavaSTORITEV_ID.AsInteger    := 0;
  tblSestavaKOLICINA.AsInteger       := 1;
  tblSestavaIZPIS_DANE.AsInteger     := 1;
  tblSestavaSES_CENIK_AI.AsInteger   := dmAICeniki.NovaSifra('SES_CENIK_AI');
  tblSestavaOBLIKA_STORITVE.AsInteger:= 0;
end;

procedure TdmSestavaOsnova.tblSestavaBeforeCancel(DataSet: TDataSet);
begin
  if tblSestava.State = dsInsert then
    dmAICeniki.VrniSifro('SES_CENIK_AI',tblSestavaSES_CENIK_AI.AsInteger);
end;

procedure TdmSestavaOsnova.BrisiValuto(Povezava,Valuta:Integer);
begin
  dmSestavaOsnova.tblSestava.SetRange([Povezava],[Povezava]);
  while not dmSestavaOsnova.tblSestava.EOF do
    begin
      dmCeneSestave.BrisiCeno(dmSestavaOsnova.tblSestava['SES_CENIK_AI'],Valuta);
      dmSestavaOsnova.tblSestava.Next;
    end;
  dmSestavaOsnova.tblSestava.CancelRange;
end;

procedure TdmSestavaOsnova.PoazurirajCenoBivanja(Povezava,Valuta:Integer;Delta:Double);
{ popravi ceno prostora znotraj sestave za vrednost Delta }
var
  Kol : Double;
begin
  tblSestava.SetRange([Povezava],[Povezava]);
  tblSestava.First;
  while not tblSestava.EOF do
    begin
      if StoritevJeProstor(tblSestavaVRSTA_STORITVE.AsInteger) then
        begin
          Kol := tblSestavaKOLICINA.AsFloat;
          if Kol=0 then
            Kol := 1;
          dmCeneSestave.PopraviCeno(tblSestava['SES_CENIK_AI'],Valuta,-Delta/Kol);
          Break;
        end;
      tblSestava.Next;
    end;
  tblSestava.CancelRange;
end;

procedure TdmSestavaOsnova.PoazurirajCenoDS(Povezava,Valuta:Integer;Delta:Double);
{ popravi ceno prve storitve znotraj sestave za vrednost Delta }
var
  Kol : Double;
begin
  tblSestava.SetRange([Povezava],[Povezava]);
  tblSestava.First;
  while not tblSestava.EOF do
    begin
      if not StoritevJeObrok(tblSestavaVRSTA_STORITVE.AsInteger) then
        begin
          Kol := tblSestavaKOLICINA.AsFloat;
          if Kol=0 then
            Kol := 1;
          dmCeneSestave.PopraviCeno(tblSestava['SES_CENIK_AI'],Valuta,-Delta/Kol);
          Break;
        end;
      tblSestava.Next;
    end;
  tblSestava.CancelRange;
end;

procedure TdmSestavaOsnova.PoazurirajGlavo(Povezava:Integer);
{ izracuna nove cene v glavi }
//var
//  Cene : Array[0..30] of Double;
//  StValut : Integer;
begin
  tblSestava.SetRange([Povezava],[Povezava]);
(*
  StValut := dmCenik.SteviloValut;
  for i:=0 to StValut-1 do
    Cene[i] := 0;
  tblSestava.First;
  while not tblSestava.EOF do
    begin
      for i:=0 to StValut-1 do
        Cene[i] := Cene[i]+
         tblSestava['KOLICINA']*dmCeneSestave.CenaStoritve(SESCenikAI,dmCenik.Valute[i]);
      tblSestava.Next;
    end;
  for i:=0 to StValut-1 do
    dmCeneCenika.PostaviCeno(Povezava,dmCenik.Valute[i],Cene[i]);
  tblSestava.CancelRange;
*)
end;

procedure TdmSestavaOsnova.PostaviKolicino(Kolicina:Double);
begin
  tblSestava.Edit;
  tblSestava['KOLICINA'] := Kolicina;
  tblSestava.Post;
end;

procedure TdmSestavaOsnova.PostaviIzpis(SeIzpise:Boolean);
begin
  tblSestava.Edit;
  if SeIzpise then
    tblSestava['IZPIS_DANE'] := 1
  else
    tblSestava['IZPIS_DANE'] := 0;
  tblSestava.Post;
end;

procedure TdmSestavaOsnova.tblSestavaBeforeDelete(DataSet: TDataSet);
begin
  dmAICeniki.VrniSifro('SES_CENIK_AI',tblSestavaSES_CENIK_AI.AsInteger);
  dmCeneSestave.PobrisiVseCene(tblSestava['SES_CENIK_AI']);
end;

function TdmSestavaOsnova.KorigirajCene(Povezava,
                                        Vrsta,Storitev,
                                        Valuta:Integer;
                                        Razlika:Double;
                                        OhraniCenoBivanja:Boolean):Boolean;
{ Vrne True, ce je potrebno korigirati ceno na visjem nivoju }
var
  NasliStoritev,CenaObstaja,NasliProstor : Boolean;
  Kol : integer;
  Vred : Double;
begin
  with dmSestavaOsnova do
    begin
      tblSestava.SetRange([Povezava],[Povezava]);
      { prvi prehod - poiscemo osnovno storitev }
      NasliStoritev := False;
      CenaObstaja := True;
      Kol := 1;
      tblSestava.First;
      while not NasliStoritev and CenaObstaja and not dmSestavaOsnova.tblSestava.EOF do
        begin
          NasliStoritev := (tblSestavaVRSTA_STORITVE.AsInteger=Vrsta) and
                           (tblSestavaSTORITEV_ID.AsInteger=Storitev);
          if NasliStoritev then
            begin
              CenaObstaja := dmCeneSestave.CenaObstaja(tblSestava['SES_CENIK_AI'],Valuta);
              if CenaObstaja then begin
                Kol := dmSestavaOsnova.tblSestava['KOLICINA'];
                dmCeneSestave.PopraviCeno(tblSestava['SES_CENIK_AI'],Valuta,Razlika);
              end;
            end
          else
            tblSestava.Next;
        end;

      { prvi priblizek za spremembo skupne cene - se lahko se spremeni }
      Result := NasliStoritev and CenaObstaja;

      { v drugi prehod gremo samo ob dolocenih pogojih }
      if NasliStoritev and CenaObstaja and OhraniCenoBivanja then
        begin
          NasliProstor := False;
          tblSestava.First;
          while not NasliProstor and not dmSestavaOsnova.tblSestava.EOF do
            begin
              NasliProstor := StoritevJeProstor(tblSestavaVRSTA_STORITVE.AsInteger);
              if NasliProstor then begin
                { obstoja cene za valuto ne kontroliramo - naj bi obstajal }
                Vred := -Razlika*Kol/dmSestavaOsnova.tblSestava['KOLICINA'];
                dmCeneSestave.PopraviCeno(tblSestava['SES_CENIK_AI'],Valuta,Vred);
//                dmCeneSestave.PopraviCeno(tblSestava['SES_CENIK_AI'],Valuta,Vred{-Razlika})
              end
              else
                tblSestava.Next;
            end;
          { koncni rezultat za spremembo skupne cene }
          Result := not NasliProstor;
        end;
      tblSestava.CancelRange;
    end;
end;

function TdmSestavaOsnova.SpremeniCene(Povezava:Integer;Faktor:Double):Boolean;
{ Vrne True, ce je potrebno korigirati ceno na visjem nivoju }
begin
  Result := False;
  with dmSestavaOsnova do
    begin
      tblSestava.SetRange([Povezava],[Povezava]);
      while not dmSestavaOsnova.tblSestava.EOF do
        begin
          Result := True;
          dmCeneSestave.SpremeniCene(tblSestava['SES_CENIK_AI'],Faktor);
          tblSestava.Next;
        end;
      tblSestava.CancelRange;
    end;
end;

function TdmSestavaOsnova.SpremeniCeneEneValute(Povezava,Valuta:Integer;Faktor:Double):Boolean;
{ Vrne True, ce je potrebno korigirati ceno na visjem nivoju }
begin
  Result := False;
  with dmSestavaOsnova do
    begin
      tblSestava.SetRange([Povezava],[Povezava]);
      while not dmSestavaOsnova.tblSestava.EOF do
        begin
          if dmCeneSestave.CenaObstaja(tblSestava['SES_CENIK_AI'],Valuta) then
            begin
              Result := True;
              dmCeneSestave.SpremeniCeno(tblSestava['SES_CENIK_AI'],Valuta,Faktor);
            end;
          tblSestava.Next;
        end;
      tblSestava.CancelRange;
    end;
end;

procedure TdmSestavaOsnova.tblSestavaBeforePost(DataSet: TDataSet);
var
  Izpis_s, Pop_s : string;
begin
  if StopKronologija then
    Exit;

  if tblSestavaIZPIS_DANE.AsInteger=1 then
    Izpis_s := 'NE'
  else
    Izpis_s := 'DA';

  if tblSestavaDOVOLJEN_POPUST.AsInteger=1 then
    Pop_s := 'NE'
  else
    Pop_s := 'DA';

  if tblSestava.State = dsInsert then
    dmKronologija.VpisiKronologijo(dmCenik.tblCenikOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                 'NOVA SESTAVINA -  CENIK:'+ IntToStr(dmCenik.tblCenikPOGODBA_ID.AsInteger)+
                                  ' Datum:'+ DateToStr(dmCenik.tblCenikDAT_VELJ_OD.AsDateTime)+
                                 ' - STOR:'+ IntToStr(dmCenik.tblCenikVRSTA_STORITVE.AsInteger)+'/'+
                                             IntToStr(dmCenik.tblCenikSTORITEV_ID.AsInteger)+' '+
                                             dmCenik.tblCenikNAZIV.AsString+
                                 ' - SEST:'+ IntToStr(tblSestava['VRSTA_STORITVE'])+'/'+
                                             IntToStr(tblSestava['STORITEV_ID'])+' '+
                                             dmStoritveOsnova.ImeStoritve(tblSestava['VRSTA_STORITVE'],tblSestava['STORITEV_ID'])+' '+
                                    'kol: '+ IntToStr(tblSestavaKOLICINA.AsInteger)+' '+
                                  'izpis: '+ Izpis_s+' '+
                                 'popust: '+ Pop_s)
  else if (tblSestavaKOLICINA.AsInteger <> KOL_old) OR
          (tblSestavaIZPIS_DANE.AsInteger <> IZPIS_old) OR
          (tblSestavaDOVOLJEN_POPUST.AsInteger <> POP_old)  then
    dmKronologija.VpisiKronologijo(dmCenik.tblCenikOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                 'SPREMEMBA SESTAVINE - CENIK:'+ IntToStr(dmCenik.tblCenikPOGODBA_ID.AsInteger)+
                                      ' Datum:'+ DateToStr(dmCenik.tblCenikDAT_VELJ_OD.AsDateTime)+
                                     ' - STOR:'+ IntToStr(dmCenik.tblCenikVRSTA_STORITVE.AsInteger)+'/'+
                                                 IntToStr(dmCenik.tblCenikSTORITEV_ID.AsInteger)+' '+
                                                 dmCenik.tblCenikNAZIV.AsString+
                                     ' - SEST:'+ IntToStr(tblSestava['VRSTA_STORITVE'])+'/'+
                                                 IntToStr(tblSestava['STORITEV_ID'])+' '+
                                                 dmStoritveOsnova.ImeStoritve(tblSestava['VRSTA_STORITVE'],tblSestava['STORITEV_ID'])+' '+
                                        'kol: '+ IntToStr(tblSestavaKOLICINA.AsInteger)+' '+
                                      'izpis: '+ Izpis_s+' '+
                                     'popust: '+ Pop_s);

end;

procedure TdmSestavaOsnova.tblSestavaBeforeEdit(DataSet: TDataSet);
begin
  KOL_old := tblSestavaKOLICINA.AsInteger;
  IZPIS_old := tblSestavaIZPIS_DANE.AsInteger;
  POP_old := tblSestavaDOVOLJEN_POPUST.AsInteger;
end;

end.
