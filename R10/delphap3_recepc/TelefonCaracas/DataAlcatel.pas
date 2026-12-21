unit DataAlcatel;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls;

type
  TdmAlcatel = class(TDataModule)
    Timer: TTimer;
    procedure dmAlcatelCreate(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
  private
    FPot : string;
    FZakasnitev : Integer;
    { Private declarations }
    procedure Uvozi;
    procedure UvoziEno(const FileName:string);
    procedure UvoziSeznam(Seznam:TStringList);
    procedure UvoziVrstico(const Vrstica:string);
  public
    { Public declarations }
    procedure Inicializacija(const Pot:string;Zakasnitev:Integer);
    procedure InicializacijaIzIni(const IniFileName:string);
    procedure Zacni;
    procedure Prekini;

    property Pot : string read FPot write FPot;
    property Zakasnitev : Integer read FZakasnitev write FZakasnitev;
  end;

var
  dmAlcatel: TdmAlcatel;

implementation
uses
  IniFiles, DataPTT;

{$R *.DFM}

procedure TdmAlcatel.Inicializacija(const Pot:string;Zakasnitev:Integer);
begin
  FPot := Pot;
  FZakasnitev := Zakasnitev;
end;

procedure TdmAlcatel.InicializacijaIzIni(const IniFileName:string);
begin
  with TIniFile.Create(IniFileName) do
    begin
      FPot := ReadString('ALCATEL','POT',FPot);
      FZakasnitev := ReadInteger('ALCATEL','ZAKASNITEV',FZakasnitev);
      Free;
    end;
end;

procedure TdmAlcatel.UvoziEno(const FileName:string);
var
  Seznam : TStringList;

 { function BrisiFile : boolean;
  var
    F: Textfile;
  begin
    Result := false;
    AssignFile(F, FileName);
    try
      Reset(F);
      CloseFile(F);
      Erase(F);
      Result := true;
    except
      on EInOutError do
        MessageDlg('File I/O error.', mtError, [mbOk], 0);
    end;
  end;  }

begin
  if not FileExists(FileName) then Exit;
  Seznam := TStringList.Create;
  try
    Seznam.LoadFromFile(FileName);
    if DeleteFile(FileName) then
      UvoziSeznam(Seznam);
  finally
    Seznam.Free;
  end;
end;

procedure TdmAlcatel.Uvozi;
begin
  UvoziEno(FPot+'ALTDATA.DTA');
  UvoziEno(FPot+'ALTDATA.000');
  UvoziEno(FPot+'ALTDATA.001');
  UvoziEno(FPot+'ALTDATA.002');
  UvoziEno(FPot+'ALTDATA.003');
  UvoziEno(FPot+'ALTDATA.004');
  UvoziEno(FPot+'ALTDATA.005');
  UvoziEno(FPot+'ALTDATA.006');
  UvoziEno(FPot+'ALTDATA.007');
  UvoziEno(FPot+'ALTDATA.008');
  UvoziEno(FPot+'ALTDATA.009');
  UvoziEno(FPot+'ALTDATA.010');
end;

procedure TdmAlcatel.UvoziSeznam(Seznam:TStringList);
var
  I : Integer;
begin
  for I:=0 to Seznam.Count-1 do
    UvoziVrstico(Seznam[I]);
end;

procedure TdmAlcatel.UvoziVrstico(const Vrstica:string);
var
  Klical,Impulzi : Integer;
  Cena : Double;
  Klicna : string;
  D,M,Y,H,N,S : Word;
  DatumKlic : TDateTime;
  Trajanje  : TDateTime;
  T : Integer;
begin
  if Length(Vrstica)<59 then Exit;

  { RIVIERA
    Klical := StrToInt(System.Copy(Vrstica,1,4));
    Klicna := Trim(System.Copy(Vrstica,6,16));
    Impulzi := StrToInt(System.Copy(Vrstica,44,6));
    D := StrToInt(System.Copy(Vrstica,23,2));
    M := StrToInt(System.Copy(Vrstica,25,2));
    Y := StrToInt(System.Copy(Vrstica,27,2));

    H := StrToInt(System.Copy(Vrstica,30,2));
    N := StrToInt(System.Copy(Vrstica,32,2));

    T := StrToInt(System.Copy(Vrstica,37,6));
    if Y>90 then
      Y := 1900+Y
    else
      Y := 2000+Y;
    DatumKlic := EncodeDate(Y,M,D)+EncodeTime(H,N,0,0);
    S := T mod 60;
    N := T div 60;
    H := N div 60;
    N := N mod 60;
    Trajanje  := EncodeTime(H,N,S,0);    }

  Klical := StrToInt(Trim(System.Copy(Vrstica,1,4)));
  Klicna := Trim(System.Copy(Vrstica,6,16));
  Impulzi := StrToInt(Trim(System.Copy(Vrstica,46,6)));
  {Cena := StrToFloat(Trim(System.Copy(Vrstica,53,7)));}

  D := StrToInt(System.Copy(Vrstica,23,2));
  M := StrToInt(System.Copy(Vrstica,25,2));
  Y := StrToInt(System.Copy(Vrstica,27,4));

  H := StrToInt(System.Copy(Vrstica,32,2));
  N := StrToInt(System.Copy(Vrstica,34,2));
  S := StrToInt(System.Copy(Vrstica,36,2));

  DatumKlic := EncodeDate(Y,M,D)+EncodeTime(H,N,S,0);

  T := StrToInt(Trim(System.Copy(Vrstica,39,6)));

  S := T mod 60;
  N := T div 60;
  H := N div 60;
  N := N mod 60;
  Trajanje  := EncodeTime(H,N,S,0);

  if Impulzi<>0 then
    dmPTT.VpisiPTTImpulze(Klical,Impulzi,Klicna,DatumKlic,DatumKlic+Trajanje,Now,Trajanje);
end;

procedure TdmAlcatel.dmAlcatelCreate(Sender: TObject);
begin
  FPot := '';
  FZakasnitev := 40000;
end;

procedure TdmAlcatel.Zacni;
begin
  Timer.Interval := FZakasnitev;
  Timer.Enabled := True;
end;

procedure TdmAlcatel.Prekini;
begin
  Timer.Enabled := False;
end;

procedure TdmAlcatel.TimerTimer(Sender: TObject);
begin
  Timer.Interval := FZakasnitev;
  Uvozi;
end;

end.
