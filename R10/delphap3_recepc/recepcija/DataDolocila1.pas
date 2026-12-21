unit DataDolocila1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataDolocilaOsnova, DB;

type
  TdmDolocilaOsnova1 = class(TdmDolocilaOsnova)
    dsDolocila: TDataSource;
    tblDolocilaNazivpartnerja: TStringField;
    tblDolocilaNazivtipagosta: TStringField;
    tblDolocilaNazivtipaprostora: TStringField;
    tblDolocilaNazivpopusta: TStringField;
    tblDolocilaNazivvalutepopusta: TStringField;
    tblDolocilaNazivvaluteakontacije: TStringField;
    procedure tblDolocilaNewRecord(DataSet: TDataSet);
    procedure tblDolocilaBeforeEdit(DataSet: TDataSet);
    procedure tblDolocilaBeforeDelete(DataSet: TDataSet);
    procedure tblDolocilaBeforePost(DataSet: TDataSet);
    procedure tblDolocilaPOPUST_IDChange(Sender: TField);
  private
    { Private declarations }
    FPrejsnjeSteviloSob  : Integer;
    FPrejsnjeObdobjeOd   : TDateTime;
    FPrejsnjeObdobjeDo   : TDateTime;
    FPrejsnjiTipSobe     : Integer;
  public
    { Public declarations }
  end;

var
  dmDolocilaOsnova1: TdmDolocilaOsnova1;

implementation

{$R *.DFM}

procedure TdmDolocilaOsnova1.tblDolocilaNewRecord(DataSet: TDataSet);
begin
  inherited;
  tblDolocila['DOLOCILO_ID'] := NovaSifra(tblDolocila['REZERVACIJA_ID']);
  tblDolocila['OBRAT_ID']    := dmGlaveRezervacij.tblGlaveRezervacij['OBRAT_ID'];
  tblDolocila['PARTNER_ID']  := dmGlaveRezervacij.tblGlaveRezervacij['PARTNER_ID'];
end;

procedure TdmDolocilaOsnova1.tblDolocilaBeforeDelete(DataSet: TDataSet);
begin
  { poskrbimo za fizicne rezervacije sob }
  if dmGlaveRezervacij.NiPonudba then
    begin
      OdZasediSobe(tblDolocilaDATUM_ZAC.AsDateTime,
                   tblDolocilaDATUM_KON.AsDateTime,
                   tblDolocilaKOLIKO_SOB.AsInteger,
                   tblDolocilaTIP_PROSTORA.AsInteger);
      dmSobeRezervacije.OdZasediFizicneSobe(
                   tblDolocilaDATUM_ZAC.AsDateTime,
                   tblDolocilaDATUM_KON.AsDateTime,
                   DolociM_Z);
    end;
  dmSobeRezervacije.PobrisiSobeDolocila(tblDolocila['REZERVACIJA_ID'],tblDolocila['DOLOCILO_ID']);
  dmStoritveRezervacije.PobrisiStoritveDolocila(tblDolocila['REZERVACIJA_ID'],tblDolocila['DOLOCILO_ID']);
end;

procedure TdmDolocilaOsnova1.tblDolocilaBeforeEdit(DataSet: TDataSet);
begin
  FPrejsnjeSteviloSob := tblDolocilaKOLIKO_SOB.AsInteger;
  FPrejsnjeObdobjeOd := tblDolocilaDATUM_ZAC.AsDateTime;
  FPrejsnjeObdobjeDo := tblDolocilaDATUM_KON.AsDateTime;
  FPrejsnjiTipSobe   := tblDolocilaTIP_PROSTORA.AsInteger;
end;

procedure TdmDolocilaOsnova1.tblDolocilaBeforePost(DataSet: TDataSet);
var
  FSedanjeSteviloSob : Integer;
  FSedanjeObdobjeOd  : TDateTime;
  FSedanjeObdobjeDo  : TDateTime;
  FSedanjiTipSobe    : Integer;
  SezZas             : TList;
  FOd,FDo            : TDateTime;

procedure Dodaj(DOd,DDo:TDateTime;Kol:Integer);
begin
  SezZas.Add(Pointer(TElSezZas.Create(DOd,DDo,Kol)));
end;

function TestirajPoSeznamu:Boolean;
var
  I : Integer;
begin
  Result := True;
  for I:=0 to SezZas.Count-1 do
    with TElSezZas(SezZas.Items[I]) do
      begin
        if Stevilo>0 then
          Result := AliSobeProste(DatumOd,DatumDo,Stevilo,FSedanjiTipSobe) and
                    dmSobeRezervacije.FizicneSobeProste(DatumOd,DatumDo);
        if not Result then
          Exit;
      end;
end;

procedure ZasediInSprostiPoSeznamu;
{ zasedamo po novem tipu sobe, sproscamo po starem }
var
  I : Integer;
begin
  for I:=0 to SezZas.Count-1 do
    with TElSezZas(SezZas.Items[I]) do
      if Stevilo>0 then
        begin
          ZasediSobe(DatumOd,DatumDo,Stevilo,FSedanjiTipSobe);
          dmSobeRezervacije.ZasediFizicneSobe(DatumOd,DatumDo,DolociM_Z);
        end
      else if Stevilo<0 then
        begin
          OdZasediSobe(DatumOd,DatumDo,-Stevilo,FPrejsnjiTipSobe);
          dmSobeRezervacije.OdZasediFizicneSobe(DatumOd,DatumDo,DolociM_Z);
        end;
end;

procedure ZasediPoSeznamu;
var
  I : Integer;
begin
  for I:=0 to SezZas.Count-1 do
    with TElSezZas(SezZas.Items[I]) do
      if Stevilo>0 then
        ZasediSobe(DatumOd,DatumDo,Stevilo,FSedanjiTipSobe);
end;

procedure PobrisiSeznam;
var
  I : Integer;
begin
  for I:=0 to SezZas.Count-1 do
    TElSezZas(SezZas.Items[I]).Free;
  SezZas.Free;
end;

begin
  { poazuriramo stevilo rezerviranih sob }
  if not PreveriPodatke(False) then
    Abort
  else if dmGlaveRezervacij.NiPonudba then
    begin
      FSedanjeSteviloSob := tblDolocilaKOLIKO_SOB.AsInteger;
      FSedanjeObdobjeOd := tblDolocilaDATUM_ZAC.AsDateTime;
      FSedanjeObdobjeDo := tblDolocilaDATUM_KON.AsDateTime;
      FSedanjiTipSobe := tblDolocilaTIP_PROSTORA.AsInteger;
      SezZas := TList.Create; { seznam sprememb v zasedanjih }
      if tblDolocila.State=dsInsert then { samo dodajanje }
        { poskusamo zasesti vse }
        Dodaj(FSedanjeObdobjeOd,FSedanjeObdobjeDo,FSedanjeSteviloSob)
      else if (FSedanjiTipSobe<>FPrejsnjiTipSobe) or { spremenili smo tip sobe }
              (FPrejsnjeObdobjeDo<=FSedanjeObdobjeOd) or { premik zunaj obmocja }
              (FPrejsnjeObdobjeOd>=FSedanjeObdobjeDo) then
        begin { med starim in novim ni prekrivanja}
          { poskusamo zasesti vse novo }
          Dodaj(FSedanjeObdobjeOd,FSedanjeObdobjeDo,FSedanjeSteviloSob);
          { in sprostiti vse staro }
          Dodaj(FPrejsnjeObdobjeOd,FPrejsnjeObdobjeDo,-FPrejsnjeSteviloSob);
        end
      else { obmocji se vsaj delno prekrivata - obdelamo posamezne sekcije }
        begin
          { obmocje prekrivanja }
          FOd := FPrejsnjeObdobjeOd;
          FDo := FPrejsnjeObdobjeDo;
          if FSedanjeObdobjeOd<FPrejsnjeObdobjeOd then { premik zacetka nazaj }
            Dodaj(FSedanjeObdobjeOd,FPrejsnjeObdobjeOd,FSedanjeSteviloSob)
          else if FSedanjeObdobjeOd>FPrejsnjeObdobjeOd then { premik zacetka naprej }
            begin  { sprostimo nepokrito obdobje }
              Dodaj(FPrejsnjeObdobjeOd,FSedanjeObdobjeOd,-FPrejsnjeSteviloSob);
              FOd := FSedanjeObdobjeOd; { zacetek prekrivanja premaknemo naprej }
            end;
          if FSedanjeObdobjeDo>FPrejsnjeObdobjeDo then { premik konca naprej }
            Dodaj(FPrejsnjeObdobjeDo,FSedanjeObdobjeDo,FSedanjeSteviloSob)
          else if FSedanjeObdobjeDo<FPrejsnjeObdobjeDo then { premik konca nazaj }
            begin { sprostimo nepokrito obdobje }
              Dodaj(FSedanjeObdobjeDo,FPrejsnjeObdobjeDo,-FPrejsnjeSteviloSob);
              FDo := FSedanjeObdobjeDo; { konec prekrivanja premaknemo nazaj }
            end;
          { na obdobju, ki se prekriva, upostevamo spremembo stevila sob }
          Dodaj(FOd,FDo,FSedanjeSteviloSob-FPrejsnjeSteviloSob);
        end;

      { skusamo zasesti vsa pozitivna obmocja }
      if TestirajPoSeznamu then { zasedanje uspelo }
        begin
          ZasediInSprostiPoSeznamu;  { zasedemo in sprostimo morebitni visek }
          PobrisiSeznam;
        end
      else
        begin
          PobrisiSeznam;
          SplosnaNapaka('Podanega števila sob ni možno rezervirati !');
          Abort;
        end;
    end;
end;

procedure TdmDolocilaOsnova1.tblDolocilaPOPUST_IDChange(Sender: TField);
begin
  if (tblDolocila['POPUST_ID']=Null) or (tblDolocilaPOPUST_ID.AsInteger=0) then
    tblDolocilaPOPUST_PROC.AsFloat := 0.0
  else
    with dmPopusti do
      if tblPopustiLookup.Locate('POPUST_ID',tblDolocilaPOPUST_ID.AsInteger,[]) then
        tblDolocilaPOPUST_PROC.AsFloat := tblPopustiLookupODSTOTEK.AsFloat
      else
        begin
          SplosnaNapaka('Neznana vrsta popusta !');
          tblDolocila['POPUST_ID'] := Null;  { Rekurzija !!! }
          tblDolocilaPOPUST_ID.FocusControl;
        end;
end;

procedure TdmDolocilaOsnova.StorniranjeDolocila;
begin
  tblDolocila.Edit;
  tblDolocilaSTATUS.AsString := 'S';
  tblDolocila.Post;
  if dmGlaveRezervacij.NiPonudba then
    begin
      OdZasediSobe(tblDolocilaDATUM_ZAC.AsDateTime,
                   tblDolocilaDATUM_KON.AsDateTime,
                   tblDolocilaKOLIKO_SOB.AsInteger,
                   tblDolocilaTIP_PROSTORA.AsInteger);
      dmSobeRezervacije.OdZasediFizicneSobe(
                   tblDolocilaDATUM_ZAC.AsDateTime,
                   tblDolocilaDATUM_KON.AsDateTime,
                   DolociM_Z);
    end;
end;

end.
