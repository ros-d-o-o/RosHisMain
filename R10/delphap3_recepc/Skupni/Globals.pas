unit Globals;

interface
uses
  Classes;


var
 hextodec:boolean;
 METRAHEXTODEC:Boolean=False;
 METRAAREACODE:STRING;
 METRACITALEC:BOOLEAN=False;
 METRAPOS:STRING='5001';
 METRAURL:STRING='http://localhost:6781/';
 METRADEVICE:STRING='550';
 METRAISSUECOUNT:STRING;
 METRAUSERDATA:STRING='xyz';
 METRATIMEOUT:STRING='5000';
 METRAUSER:STRING='9999';
 METRAITEM:STRING='500001';
 METRAKARTICA:STRING;
 logtxt:string;


var


  { defolti za celotno aplikacijo }
   GExceptionShow      : Boolean=false;
   TekociObrat         : Integer=1;
   TekocaOseba         : Integer=0;
   TekociGost          : double=0;

   TekociSpol          : string;
   DrzavaId            : LongInt=0;
   JezikSKId           : LongInt=0;
   DatRojen            : TDateTime;
   KrajRojen,NasUlica,NasKraj : string;
   Gsm, email : string;
   TipDokumenta,IdDokumenta : string;

   TekocaPrijava       : Integer=0;
   TekocaPremestitev   : Integer=0;
   TekocaObravnava     : Integer=0;
   TekociPrihod        : Tdatetime;
   TekociOdhod         : Tdatetime;
   DatumCenika         : TdateTime;
//   TekocaValuta        : Integer=705;
   IzbranaSoba         : integer=0;
   IzbranaRez          : integer=0;
   IzbranaRez_dol      : integer=0;
   IzbranKart_ai       : integer=0;
   IzbranGost_id       : double=0;
   IzbraniNazivGosta   : string;
   DatumObracuna       : Tdatetime;

// Igor 05.02.2013 >> ok
   FirmaObrat : Integer;
// Igor 05.02.2013 <<
   TekociNazivObrata   : string;
   TekociNazivOsebe    : string;

   TekociDnevnik       : Integer;
   Tekocatemeljnica    : Integer=0;
   Provizija           : Double=0.03; {popravi z ini}
   ProvizijaCek        : Double=0;
   Kapital             : Double=100000;  {popravi z ini}
   MenjavaCekov        : Boolean=False;
   TekocePlacilo       : Integer=0;
   TekociTip           : string='M';
  TekoceLeto      : Integer;
  Prefiks             : string;
  ZacetnaFaktura      : string;
  SkupinaPrometa      : Integer=3;
  VrstaPrometa        : Integer=1;
  IzSTRM              : Integer;
  Direktor            : Integer;
  NazivDirektorja     : string;
  Fakturist           : Integer;
  Konto           : string;
  DniZaPlacilo    : Integer;
  ZdravstvoDaNe   : Boolean;
  MetodaObracuna      : string;
  EnotaMere           : Integer;
  NazivEnoteMere      : string;
  NazivFaktureZaIzpis : string;
  IniPopust           : Integer;
  GlavaDaNe           : Boolean;
  DvojnaRecepcija     : Boolean; { ali se recepcijske datoteke hranijo na dveh lokacijah }
  PreslikavaObratov   : TStringList; { pove kateri obrat se preslika na katero recepcijo }
  TarifaZaStoritve    : Integer;
//  ObracunskaValuta    : Integer=705;  { osnovna valuta }
//  SeznamObratov       : TStringList;
  SeznamKategorij     : TStringList;

procedure InicializirajGlobalneSpremenljivke;
//function ZaokroziSIT(Znesek:Double):Double;

implementation

uses
  SysUtils,IniFiles,AppGlob;

procedure InicializirajGlobalneSpremenljivke;
begin
  {poišèi in postavi default listke, ...}

end;

function Slo2Latin(Niz : string) : string;

var I,Dolz : byte;
    OutNiz : string;

begin
  Dolz := Length(Niz);
  for I:=1 to Dolz do
    case Niz[I] of
      '^' : OutNiz[I] := '¬';
      '~' : OutNiz[I] := 'Ÿ';
      '[' : OutNiz[I] := 'æ';
      '{' : OutNiz[I] := 'ç';
      '@' : OutNiz[I] := '¦';
      '`' : OutNiz[I] := '§';
      ']' : OutNiz[I] := '';
      '}' : OutNiz[I] := '†';
      '\' : OutNiz[I] := 'Ñ';
      '|' : OutNiz[I] := 'Ð';

      else  OutNiz[I] := Niz[I];
    end;
//  OutNiz[0] := Chr(Dolz);
  Slo2Latin := OutNiz;
end;

(*function ZaokroziSIT(Znesek:Double):Double;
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
end;*)


end.

