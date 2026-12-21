unit Globals;

interface
uses
  Classes;

var
  { defolti za celotno aplikacijo }
  DatumBlagajne   : TdateTime;
  BlagMax         : Double=100000;
  TekocaValuta    : Integer=705;
  TekociTecaj     : Double=1;
  TekocaKnjizba   : Integer;
  TekoceBesedilo  : Integer;
  TekocaOseba     : Integer;
  GostCenikStrm   : Integer;
  GostCenik       : Integer;
  IniVrstaVozila  : Integer=1;
  IniVozilo       : Integer=1;
  TekociPotnik    :Integer=1;
  OdgovornaOseba  : String='Marjan OsvaldiË'; {(VARCHAR2 50) }
  Blagajnik       : String='Bl.'; {inicializiraj po prijavi}
  Saldirano       : Boolean=False; //za kontrolo ali je saldo OK
  EditPrivilegij  : Boolean=False;
  PrintListek     : Integer;
  PrintDnevnik    : Integer;
  PrintTip        : String;
  PrintTemeljnica : Integer=1;
  Kapital         : Double=100000;  {popravi z ini}
  MenjavaCekov   : Boolean=False;
  TekocePlacilo   : Integer=1;
  IniTime         : String='13:00:00';
  Kopije1         : Integer=1;
  Kopije2         : Integer=1;
  PP              : Boolean=False; {preview}
  TekociTip       : string='M';
  Firma1           : String='ROS d.o.o.';
  Firma2           : String='';
  Naslov1          : String='ObradoviËeva 4';
  Naslov2          : String='2000 Maribor';
  MaticnaStevilka  : String;
  TekociObrat      : Integer=1;
  NazivObrata      : String='STRM';
  VrstaIzpisa      : Integer;
  GlavaListka      : Boolean;
  Prefiks         : string;
  ZacetnaFaktura  : string;
  SkupinaPrometa  : Integer=9;
  VrstaPrometa    : Integer=1;
  NazivVp         : String='';
  IzSTRM          : Integer;
  Direktor        : Integer;
  NazivDirektorja : string;
  Fakturist       : Integer;
  MetodaObracuna  : string;
  EnotaMere       : Integer;
  NazivEnoteMere  : string;
  TekocaVrstaTecaja     : Integer=1; {pove kaksen tecaj vrnemo , 1-odkup = nakupni 3, srednji, 4-prodajni}
  IniPopust       : Integer;
  GlavaDaNe       : Boolean;
  DvojnaRecepcija : Boolean; { ali se recepcijske datoteke hranijo na dveh lokacijah }
  PreslikavaObratov : TStringList; { pove kateri obrat se preslika na katero recepcijo }
  TarifaZaStoritve : Integer;
  ObracunskaValuta : Integer=705;  { osnovna valuta }
  OdDnevnika, DoDnevnika : Integer;
  DatumDnevnika : String;
  KrajDnevnika : String='V Mariboru, ';
  StanjeAzurno : Boolean=False;
  DatumOD, DatumDO : TdateTime;

procedure InicializirajGlobalneSpremenljivke;
function ZaokroziSIT(Znesek:Double):Double;

implementation

uses
  SysUtils,IniFiles,AppGlob;

procedure InicializirajGlobalneSpremenljivke;
begin
  {poiöËi in postavi default listke, ...}

end;

function Slo2Latin(Niz : string) : string;

var I,Dolz : byte;
    OutNiz : string;

begin
  Dolz := Length(Niz);
  for I:=1 to Dolz do
    case Niz[I] of
      '^' : OutNiz[I] := '¨';
      '~' : OutNiz[I] := 'ü';
      '[' : OutNiz[I] := 'Ê';
      '{' : OutNiz[I] := 'Á';
      '@' : OutNiz[I] := '¶';
      '`' : OutNiz[I] := 'ß';
      ']' : OutNiz[I] := 'è';
      '}' : OutNiz[I] := 'Ü';
      '\' : OutNiz[I] := '—';
      '|' : OutNiz[I] := '–';

      else  OutNiz[I] := Niz[I];
    end;
//  OutNiz[0] := Chr(Dolz);
  Slo2Latin := OutNiz;
end;

function ZaokroziSIT(Znesek:Double):Double;
{ Zaokrozitev tolarskih zneskov }
var
  Celo : string;
  Pare : string;
  Povecaj:Boolean;
begin
Celo := FormatFloat('############0.00',Znesek);
  Pare := Copy(Celo,Length(celo)-1,2); {od celega -2 decimalke}
  Celo := Copy(Celo,1,Length(celo)-3); {od celega -3 decimalke, + decimalna vejica}
  Povecaj := False;
  if Pare<'25' then
    Pare := '00'
  else if Pare<='75' then
    Pare := '50'
  else
    begin
      Pare := '00';
      Povecaj := True;
    end;
  Result := StrToFloat(Celo+DecimalSeparator+Pare);
  if Povecaj then
    Result := Result+1;
end;

end.

