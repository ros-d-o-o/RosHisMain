unit DataPrijavaOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB;

type
  TdmPrijavaOsnova = class(TDataModule)
    procedure dmPrijavaOsnovaCreate(Sender: TObject);
  private
    { Private declarations }
    FUporabnik   : Integer;
    FImeUp       : string;
    FPrioriteta  : Integer;
    FPrivilegiji : string;
  protected
    procedure PostaviUporabnika(Up,Prio:Integer;const Ime,Priv:string);
  public
    { Public declarations }
    function  KodiranoGeslo(Geslo:string):string;
    function  PrijaviUporabnika(Ime,Geslo:string):Integer;virtual;
    procedure OdjaviUporabnika;virtual;
    function  SpremeniGeslo(Uporabnik:Integer;Staro,Novo:string):Integer;virtual;
    function  GesliEnaki(Geslo1,Geslo2:string;Kodiraj1,Kodiraj2:Boolean):Boolean;
    function  JeSupervisor:Boolean;virtual;

    function  Prijava:Boolean;
    procedure Odjava;
    function  SpremembaGesla(LahkoEnako,LahkoPrazno:Boolean):Boolean;

    property UporabniskoIme : string read FImeUp;
    property Uporabnik : Integer read FUporabnik;
    property Prioriteta : Integer read FPrioriteta;
    property Privilegiji : string read FPrivilegiji;
  end;

var
  dmPrijavaOsnova: TdmPrijavaOsnova;

implementation

uses
  FormPrijava, FormSpremembaGesla;

{$R *.DFM}

var
  KodaZaKodiranje : string = 'Btrieve';
  CaseInsensitive : Boolean = True;

procedure TdmPrijavaOsnova.PostaviUporabnika(Up,Prio:Integer;const Ime,Priv:string);
begin
  FImeUp       := Ime;
  FUporabnik   := Up;
  FPrioriteta  := Prio;
  FPrivilegiji := Priv;
end;

function TdmPrijavaOsnova.PrijaviUporabnika(Ime,Geslo:string):Integer;
begin
  PostaviUporabnika(0,0,'','');
  Result := 0;
end;

procedure TdmPrijavaOsnova.OdjaviUporabnika;
begin
  PostaviUporabnika(-1,-1,'','');
end;

function TdmPrijavaOsnova.SpremeniGeslo(Uporabnik:Integer;Staro,Novo:string):Integer;
begin
  Result := 0;
end;

function TdmPrijavaOsnova.GesliEnaki(Geslo1,Geslo2:string;Kodiraj1,Kodiraj2:Boolean):Boolean;
begin
  if Kodiraj1 then
    begin
      if CaseInsensitive then
        Geslo1 := UpperCase(Geslo1);
      Geslo1 := KodiranoGeslo(Geslo1);
    end;
  if Kodiraj2 then
    begin
      if CaseInsensitive then
        Geslo2 := UpperCase(Geslo2);
      Geslo2 := KodiranoGeslo(Geslo2);
    end;

  Result := Geslo1=Geslo2;
end;

function TdmPrijavaOsnova.KodiranoGeslo(Geslo:string):string;
var
  I,J : Integer;
begin
  Result := Geslo;
  {if CaseInsensitive then
    Result := UpperCase(Result);}
  J := 1;
  for I:=1 to Length(Result) do
    begin
      Result[I] := Chr(Ord(Result[I]) xor Ord(KodaZaKodiranje[J]));
      Inc(J);
      if J>Length(KodaZaKodiranje) then
        J := 1;
    end;
end;

function TdmPrijavaOsnova.Prijava:Boolean;

begin
   with TfrmPrijava.Create(Self) do  { kreiranje on-the-fly }
     begin
       Result := Prijava(Self);
       Release;
     end;
end;

procedure TdmPrijavaOsnova.Odjava;
begin
  OdjaviUporabnika;
end;


function TdmPrijavaOsnova.SpremembaGesla(LahkoEnako,LahkoPrazno:Boolean):Boolean;
begin
   with TfrmSpremembaGesla.Create(Self) do  { kreiranje on-the-fly }
     begin
       Result := SpremembaGesla(Self,LahkoEnako,LahkoPrazno);
       Release;
     end;
end;

function TdmPrijavaOsnova.JeSupervisor:Boolean;
begin
  Result := UporabniskoIme = 'SUPERVISOR';
end;

procedure TdmPrijavaOsnova.dmPrijavaOsnovaCreate(Sender: TObject);
begin
  OdjaviUporabnika;
end;

end.
