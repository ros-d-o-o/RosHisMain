unit AutoKDEKartica;

interface

uses
  ComObj, ActiveX, AutoKDE_TLB;

type
  TAutoKarticaKDE = class(TAutoObject, IKarticaKDE)
  protected
    function InicializacijaKomunikacije(ComNum, Hitrost, DataBitov,
      StopBitov, Pariteta: Integer): WordBool; safecall;
    function PrecitajKartico(var SifraOsebja, StKartice: Integer): WordBool;
      safecall;
    function ZapisiKartico(SifraOsebja, StKartice: Integer): WordBool;
      safecall;
    function IzvrziKartico: WordBool; safecall;
    function ZadrziKartico: WordBool; safecall;
    function KarticaPrisotna: WordBool; safecall;
    function SetRetry(RetrCount: Integer): WordBool; safecall;
  end;

function PreveriCreate:Boolean;

implementation

uses ComServ,KDEKartica,KodDekodKartice;

function PreveriCreate:Boolean;
var
  Odgovor : string;
begin
  if KDE=nil then
    begin
      KDE := TKDEKartica.Create;
      Result := (KDE.Inicializacija(2,9600,8,1,0)=0) and
                (KDE.UkazSetRetryCount(1,Odgovor)=0) and (Odgovor[1]='P')
    end
  else
    Result := True;
end;

function TAutoKarticaKDE.InicializacijaKomunikacije(ComNum,
  Hitrost, DataBitov, StopBitov, Pariteta: Integer): WordBool;
begin
  if KDE=nil then
    KDE := TKDEKartica.Create;
  Result := KDE.Inicializacija(ComNum,Hitrost, DataBitov, StopBitov, Pariteta)=0;
end;

function TAutoKarticaKDE.PrecitajKartico(var SifraOsebja,StKartice: Integer): WordBool;
var
  Odgovor : string;
begin
  if not PreveriCreate or (KDE.UkazRead('2',Odgovor)<>0) or (Odgovor[1]='N') then
    Result := False
  else
    Result := DekodirajKartico(System.Copy(Odgovor,6,37),SifraOsebja,StKartice);
end;

function TAutoKarticaKDE.SetRetry(RetrCount: Integer): WordBool;
var
  Odgovor : string;
begin
  Result := PreveriCreate and (KDE.UkazSetRetryCount(RetrCount,Odgovor)=0) and (Odgovor[1]='P');
end;

function TAutoKarticaKDE.ZapisiKartico(SifraOsebja,
  StKartice: Integer): WordBool;
var
  Podatki,Odgovor : string;
begin
  Podatki := ZakodirajKartico(SifraOsebja,StKartice);
  Result := PreveriCreate and (KDE.UkazWrite('2',Podatki,Odgovor)=0) and (Odgovor[1]='P');
end;

function TAutoKarticaKDE.IzvrziKartico: WordBool;
var
  Odgovor : string;
begin
  Result := PreveriCreate and (KDE.UkazEjectFront(Odgovor)=0) and (Odgovor[1]='P');
end;

function TAutoKarticaKDE.ZadrziKartico: WordBool;
var
  Odgovor : string;
begin
  Result := PreveriCreate and (KDE.UkazEjectBack(Odgovor)=0) and (Odgovor[1]='P');
end;

function TAutoKarticaKDE.KarticaPrisotna:WordBool;
var
  Odgovor : string;
begin
  Result := PreveriCreate and (KDE.UkazStatus(Odgovor)=0) and (Odgovor[1]='P') and
            (Odgovor<>'P1000');
end;

initialization
  TAutoObjectFactory.Create(ComServer, TAutoKarticaKDE, Class_KarticaKDE, ciMultiInstance);
end.
