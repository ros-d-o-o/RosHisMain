unit Ceniki;
interface
uses
  Classes;

const
  VSE_VRSTE = 13;  { posebna oznaka za vse vrste storitev }
//  IND_CENIK = 999999;     { posebne sifre cenikov }
//  SKU_CENIK = IND_CENIK-1;
//  MAX_POG_CENIK = IND_CENIK-999;

type
  TMnozicaVrstStoritev = set of 0..VSE_VRSTE;

  PElementSeznamaStoritev = ^TElementSeznamaStoritev;
  TElementSeznamaStoritev = record
    Vrsta    : Integer;
    Sifra    : Integer;
    Kolicina : Double;
    Cena     : Double;
  end;

  TSeznamStoritev = class(TList)
    procedure Dodaj(Vrsta,Sifra:Integer;Kolicina,Cena:Double);
    procedure Clear;
    destructor Destroy;override;
  end;

procedure Inicializacija;
procedure VnosCenika(Pogodba:Integer;Obrat:Integer;LahkoSpreminjaObrat:Boolean);
{ Pogodba: Stevilka pogodbe na katero se nanasa cenik -
           lahko je tudi IND_CENIK ali SKU_CENIK
  Obrat:   Defolt obrat
  LahkoSpreminjaObrat: False=> obrat je zafiksiran }
procedure VnosStoritev;

function IzbiraVrsteStoritve(VseVrste:Boolean;var Vrsta:Integer):Boolean;
function IzbiraStoritve(const DovoljeneVrste:TMnozicaVrstStoritev;
                        DefoltVrsta:Integer;
                        var Vrsta,Sifra:Integer):Boolean;
function NazivStoritve(Vrsta,Sifra,Jezik:Integer):string;
function TarifaStoritve(Vrsta,Sifra,DefoltTarifa:Integer):Integer;
{ ce tarifa ni deolocena, se vrne defolt tarifa }

function IzbiraCenika(var Pogodba,Obrat:Integer;var Datum,DatumDo:TDateTime):Boolean;
function IzbiraIzCenika(Pogodba,Obrat:Integer;Datum,DatumDo:TDateTime;Valuta:Integer;
                        var Vrsta,Sifra:Integer;var Cena:Double;
                        SestavaStoritve:TSeznamStoritev):Boolean;
function IzbiraStoritveIzCenika(Pogodba,Obrat:Integer;Datum,DatumDo:TDateTime):Boolean;

implementation
uses
  Forms,
  DataStoritveOsnova   {dmStoritveOsnova: TDataModule},
  FormStoritveOsnova   {frmStoritveOsnova},
  DialogStoritveOsnova {dlgStoritveOsnova},
  DataStoritve         {dmStoritve: TDataModule},
  DataImena            {dmImena: TDataModule},
  AppGlob,
  DataJezikovneSkupine {dmJS: TDataModule},
  DataValuteOsnova     {dmValuteOsnova: TDataModule},
  FormIzbiraVrste      {frmIzbiraVrste},
  DataStoritveZaIzbiro {dmStoritveZaIzbiro: TDataModule},
  DataCenikOsnova      {dmCenikOsnova: TDataModule},
  DataCenik            {dmCenik: TDataModule},
  FormCenikOsnova      {frmCenikOsnova},
  FormIzbiraCenika     {frmIzbiraCenika},
  FormIzbiraCenikaZaKopiranje{frmIzbiraCenikaZaKopiranje},
  FormCitanjeDatuma    {frmCitanjeDatuma},
  DataCenikZaIzbiro    {dmCenikZaIzbiro: TDataModule},
  DataNaziviOsnova     {dmNaziviOsnova: TDataModule},
  DataNazivi           {dmNazivi: TDataModule},
  FormStoritveZaIzbiro {frmStoritveZaIzbiro},
  DataCeneOsnova       {dmCeneOsnova: TDataModule},
  DataCeneCenika       {dmCeneCenika: TDataModule},
  DataCeneSestave      {dmCeneSestave: TDataModule},
  DialogStoritve       {dlgStoritve},
  DataValute           {dmValute: TDataModule},
  FormValute           {frmValute},
  DataSestavaOsnova    {dmSestavaOsnova: TDataModule},
  DataSestava          {dmSestava: TDataModule},
  FormCeneEnostavneStoritve  {frmCeneEnostavneStoritve},
  DataCeneEnostavneStoritve  {dmCeneEnostavneStoritve: TDataModule},
  RecpGlob             {dmRecpGlob: TDataModule},
  FormCenikSestava     {frmCenikSestava},
  FormCeneSestave      {frmCeneSestave}
  ;

procedure TSeznamStoritev.Dodaj(Vrsta,Sifra:Integer;Kolicina,Cena:Double);
var
  P : PElementSeznamaStoritev;
begin
  New(P);
  P^.Vrsta    := Vrsta;
  P^.Sifra    := Sifra;
  P^.Kolicina := Kolicina;
  P^.Cena     := Cena;
  Add(P);
end;

procedure TSeznamStoritev.Clear;
var
  I : Integer;
begin
  for I:=0 to Count-1 do
    Dispose(PElementSeznamaStoritev(Items[I]));
  inherited Clear;
end;

destructor TSeznamStoritev.Destroy;
begin
  Clear;
  inherited Destroy;
end;

procedure Inicializacija;

procedure CreateForm(FormClass: TComponentClass; var Reference);
begin
  if not Assigned(TComponent(Reference)) then
    Application.CreateForm(FormClass, Reference);
end;

begin
  CreateForm(TdmRecpGlob, dmRecpGlob);
  CreateForm(TdmValuteOsnova, dmValuteOsnova);
  CreateForm(TdmImena, dmImena);
  CreateForm(TdmStoritveOsnova, dmStoritveOsnova);
  CreateForm(TdmStoritve, dmStoritve);
  CreateForm(TdmStoritveZaIzbiro, dmStoritveZaIzbiro);
  CreateForm(TdmCenikOsnova, dmCenikOsnova);
  CreateForm(TdmCeneOsnova, dmCeneOsnova);
  CreateForm(TdmCeneSestave, dmCeneSestave);
  CreateForm(TdmCeneCenika, dmCeneCenika);
  CreateForm(TfrmIzbiraVrste, frmIzbiraVrste);
  CreateForm(TdmCenik, dmCenik);
  CreateForm(TdmSestavaOsnova, dmSestavaOsnova);
  CreateForm(TdmSestava, dmSestava);
  CreateForm(TdmCenikZaIzbiro, dmCenikZaIzbiro);
  CreateForm(TfrmCenikOsnova, frmCenikOsnova);
  CreateForm(TfrmIzbiraCenika, frmIzbiraCenika);
  CreateForm(TfrmIzbiraCenikaZaKopiranje, frmIzbiraCenikaZaKopiranje);
  CreateForm(TfrmCitanjeDatuma, frmCitanjeDatuma);
  CreateForm(TdmJS, dmJS);
  CreateForm(TdmNaziviOsnova, dmNaziviOsnova);
  CreateForm(TdmNazivi, dmNazivi);
  CreateForm(TfrmStoritveZaIzbiro, frmStoritveZaIzbiro);
  CreateForm(TfrmStoritveOsnova, frmStoritveOsnova);
//  CreateForm(TdlgStoritve, dlgStoritve);
  CreateForm(TdmValute, dmValute);
  CreateForm(TfrmValute, frmValute);
  CreateForm(TfrmCeneEnostavneStoritve, frmCeneEnostavneStoritve);
  CreateForm(TdmCeneEnostavneStoritve, dmCeneEnostavneStoritve);
  CreateForm(TfrmCenikSestava, frmCenikSestava);
  CreateForm(TfrmCeneSestave, frmCeneSestave);
end;

procedure VnosCenika(Pogodba:Integer;Obrat:Integer;LahkoSpreminjaObrat:Boolean);
{ Pogodba: Stevilka pogodbe na katero se nanasa cenik -
           lahko je tudi IND_CENIK ali SKU_CENIK
  Obrat:   Defolt obrat
  LahkoSpreminjaObrat: False=> obrat je zafiksiran }
begin
  frmIzbiraCenika.VnosCenika(Pogodba,Obrat,LahkoSpreminjaObrat);
end;

function IzbiraCenika(var Pogodba,Obrat:Integer;var Datum,DatumDo:TDateTime):Boolean;
begin
  Result := frmIzbiraCenikaZaKopiranje.IzbiraCenika(Pogodba,Obrat,Datum,DatumDo,True,False);
end;

function IzbiraIzCenika(Pogodba,Obrat:Integer;Datum,DatumDo:TDateTime;Valuta:Integer;
                        var Vrsta,Sifra:Integer;var Cena:Double;
                        SestavaStoritve:TSeznamStoritev):Boolean;
var
  Povezava : Integer;
  C : Double;
begin
  with dmCenik do
    begin
      dmCenik.NastaviRange(Pogodba,Obrat,Datum,DatumDo,VSE_VRSTE);
      Result := frmCenikOsnova.Izbira([0..VSE_VRSTE],VSE_VRSTE,Valuta);
      if Result then
        begin
          Vrsta := tblCenik['VRSTA_STORITVE'];
          Sifra := tblCenik['STORITEV_ID'];
          Cena  := tblCenik['Cena0'];
          Povezava := tblCenik['CENIK_AI']
        end
      else
        Povezava := 0; { zaradi Warninga }
    end;
  { napolnimo seznam storitev }
  if Result and (SestavaStoritve<>nil) then
    with dmSestavaOsnova do
      begin
        SestavaStoritve.Clear;
        tblSestava.SetRange([Povezava],[Povezava]);
        while not tblSestava.EOF do
          begin
            C := dmCeneSestave.CenaStoritve(tblSestava['SES_CENIK_AI'],Valuta);
            SestavaStoritve.Dodaj(tblSestava['VRSTA_STORITVE'],
                                  tblSestava['STORITEV_ID'],
                                  tblSestava['KOLICINA'],
                                  C);
            tblSestava.Next;
          end;
        tblSestava.CancelRange;
      end;
end;

function IzbiraStoritveIzCenika(Pogodba,Obrat:Integer;Datum,DatumDo:TDateTime):Boolean;
begin
  with dmCenik do
    begin
      dmCenik.NastaviRange(Pogodba,Obrat,Datum,DatumDo,3{VSE_VRSTE});
      Result := frmCenikOsnova.Izbira([0..VSE_VRSTE],3{VSE_VRSTE},-1);
    end;
end;

procedure PodatkiTekocePozicijeCenika(var Vrsta,Sifra:Integer;var Cena:Double);
begin
  with dmCenik do
end;

procedure VnosStoritev;
begin
  frmStoritveOsnova.Prikaz([0..VSE_VRSTE]);
end;

function IzbiraVrsteStoritve(VseVrste:Boolean;var Vrsta:Integer):Boolean;
begin
  Result := frmIzbiraVrste.IzbiraVrsteStoritve(VseVrste,Vrsta);
end;

function IzbiraStoritve(const DovoljeneVrste:TMnozicaVrstStoritev;
                        DefoltVrsta:Integer;
                        var Vrsta,Sifra:Integer):Boolean;
begin
  Result := frmStoritveOsnova.IzbiraStoritve(DovoljeneVrste,DefoltVrsta,Vrsta,Sifra);
end;

function NazivStoritve(Vrsta,Sifra,Jezik:Integer):string;
{ zaenkrat jezika ne upostevamo }
begin
  Result := dmStoritveOsnova.ImeStoritve(Vrsta,Sifra);
end;

function TarifaStoritve(Vrsta,Sifra,DefoltTarifa:Integer):Integer;
{ ce tarifa ni deolocena, se vrne defolt tarifa }
begin
  Result := dmStoritveOsnova.TarifaStoritve(Vrsta,Sifra);
  if Result=0 then
    Result := DefoltTarifa;
end;

end.
