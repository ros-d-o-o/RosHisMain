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
    Pripona : Integer;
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
  IniFiles, DataPTT, Global_params, BazeROS, StrFunc;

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
    try
    Seznam.LoadFromFile(FileName);
      if DeleteFile(FileName) then begin
        if FiksnaPripona_prm <> 0 then
          Pripona := FiksnaPripona_prm
        else if UpperCase(FileName) = UpperCase(FPot+FilePripona_prm) then
          Pripona := Pripona_prm

        else if UpperCase(FileName) = UpperCase(FPot+'ALTDATA1.DTA') then
          Pripona := 10000
        else if UpperCase(FileName) = UpperCase(FPot+'ALTDATA2.DTA') then
          Pripona := 20000
        else if UpperCase(FileName) = UpperCase(FPot+'ALTDATA3.DTA') then
          Pripona := 30000
        else if UpperCase(FileName) = UpperCase(FPot+'ALTDATA4.DTA') then
          Pripona := 40000

        else
          Pripona := 0;

        UvoziSeznam(Seznam);
      end;
    except;
    end;
  finally
    Seznam.Free;
  end;
end;

procedure TdmAlcatel.Uvozi;
begin
  UvoziEno(FPot+'ALTDATA.DTA');
  UvoziEno(FPot+'ALTDATA.DAT');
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

  UvoziEno(FPot+'ALTDATA1.DTA');
  UvoziEno(FPot+'ALTDATA2.DTA');
  UvoziEno(FPot+'ALTDATA3.DTA');
  UvoziEno(FPot+'ALTDATA4.DTA');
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
  Znesek : Double;
  Klicna : string;
  D,M,Y,H,N,S : Word;
  DatumKlic : TDateTime;
  Trajanje  : TDateTime;
  T, I : Integer;

  Podatek, Stavek : string;
begin
  try
    Znesek := 0;

    if Separator_prm <> '' then begin
      Stavek :=   Vrstica;
      Stavek := Replace(Stavek,'ï»¿','',false);
      Stavek := Replace(Stavek,'ÄŒ','È',false);
      I := System.Pos(Separator_prm, Stavek);
      Podatek := System.Copy(Stavek,1,I-1);
      Klical := StrToInt(Podatek);

      Stavek := System.Copy(Stavek,I+1,Length(Stavek));
      I := System.Pos(Separator_prm, Stavek);
      Podatek := System.Copy(Stavek,1,I-1);
      Klicna := Trim(Podatek);

      Stavek := System.Copy(Stavek,I+1,Length(Stavek));
      I := System.Pos(Separator_prm, Stavek);
      Podatek := System.Copy(Stavek,1,I-1);
        D := StrToInt(System.Copy(Podatek,1,2));
        M := StrToInt(System.Copy(Podatek,3,2));
        Y := StrToInt(System.Copy(Podatek,5,4));

      Stavek := System.Copy(Stavek,I+1,Length(Stavek));
      I := System.Pos(Separator_prm, Stavek);
      Podatek := System.Copy(Stavek,1,I-1);
        H := StrToInt(System.Copy(Podatek,1,2));
        N := StrToInt(System.Copy(Podatek,3,2));
        S := StrToInt(System.Copy(Podatek,5,2));
      DatumKlic := EncodeDate(Y,M,D)+EncodeTime(H,N,S,0);

      Stavek := System.Copy(Stavek,I+1,Length(Stavek));
      I := System.Pos(Separator_prm, Stavek);
      Podatek := System.Copy(Stavek,1,I-1);
      T := StrToInt(Podatek);
        S := T mod 60;
        N := T div 60;
        H := N div 60;
        N := N mod 60;
      Trajanje  := EncodeTime(H,N,S,0);

      Stavek := System.Copy(Stavek,I+1,Length(Stavek));
      I := System.Pos(Separator_prm, Stavek);
      Podatek := System.Copy(Stavek,1,I-1);
      Impulzi := StrToInt(Podatek);

      Stavek := System.Copy(Stavek,I+1,Length(Stavek));
      I := System.Pos(Separator_prm, Stavek);
      Podatek := System.Copy(Stavek,1,I-1);
      if ZnesekPTT_prm then
        Znesek := Str2Float(Trim(Podatek));

      {}
      Stavek := System.Copy(Stavek,I+1,Length(Stavek));
//      I := System.Pos(Separator_prm, Stavek);
//      Podatek := System.Copy(Stavek,1,I-1);
      Podatek := Replace(Stavek,'"','',false);
      Lokacija_klica := Podatek;
      {}

      if (Impulzi<>0) OR (Znesek<>0) OR (H<>0) OR (N<>0) OR (S<>0) then
        dmPTT.VpisiPTTImpulze(Klical,Impulzi,Znesek,Klicna,DatumKlic,DatumKlic+Trajanje,Now,Trajanje);

    end

    else if System.Copy(Vrstica,6,1)='*' then begin  { sobarica }
      Klical := StrToInt(System.Copy(Vrstica,1,4));
      if Pripona<>0 then
        Klical := Pripona + Klical;

      Klicna := Trim(System.Copy(Vrstica,7,1));
      {if Klicna = KodaSobarica_prm then}

      if Klicna = '0' then              { prosta soba }
        dmPTT.SprostiSobo(Klical,0)
      else if Klicna = '1' then         { neoèišèena soba }
        dmPTT.SprostiSobo(Klical,2);

    end
    else begin                                  { telefon }

      if Length(Vrstica)<57 then Exit;

      if System.Copy(Vrstica,29,1) = ' ' then
        LetnicaPTT_prm := 'YY'
      else
        LetnicaPTT_prm := 'YYYY';

      if LetnicaPTT_prm = 'YY' then begin
        Klical := StrToInt(System.Copy(Vrstica,1,4));
        if Pripona<>0 then
          Klical := Pripona + Klical;

        Klicna := Trim(System.Copy(Vrstica,6,16));
        Impulzi := StrToInt(System.Copy(Vrstica,44,6));
        if ZnesekPTT_prm then
          Znesek := StrToFloat(Trim(System.Copy(Vrstica,51,7)));

        D := StrToInt(System.Copy(Vrstica,23,2));
        M := StrToInt(System.Copy(Vrstica,25,2));
        Y := StrToInt(System.Copy(Vrstica,27,2));

        H := StrToInt(System.Copy(Vrstica,30,2));
        N := StrToInt(System.Copy(Vrstica,32,2));
        S := StrToInt(System.Copy(Vrstica,34,2));

        if Y>90 then
          Y := 1900+Y
        else
          Y := 2000+Y;
        DatumKlic := EncodeDate(Y,M,D)+EncodeTime(H,N,0,0);

        T := StrToInt(System.Copy(Vrstica,37,6));

        S := T mod 60;
        N := T div 60;
        H := N div 60;
        N := N mod 60;
        Trajanje  := EncodeTime(H,N,S,0);
      end
      else begin
        Klical := StrToInt(Trim(System.Copy(Vrstica,1,4)));
        if Pripona<>0 then
          Klical := Pripona + Klical;

        Klicna := Trim(System.Copy(Vrstica,6,16));
        Impulzi := StrToInt(Trim(System.Copy(Vrstica,46,6)));
        if ZnesekPTT_prm then
          Znesek := StrToFloat(Trim(System.Copy(Vrstica,53,7)));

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
      end;

      if (Impulzi<>0) OR (Znesek<>0) OR (H<>0) OR (N<>0) OR (S<>0) then
        dmPTT.VpisiPTTImpulze(Klical,Impulzi,Znesek,Klicna,DatumKlic,DatumKlic+Trajanje,Now,Trajanje);
    end;

  except
  end;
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
  try
   if not dmBazeRos.dbRecepcija.Connected then    //check ce je baza connectana
    dmBazeRos.dbRecepcija.Connected:=True;
  Uvozi;
  except
  end;
end;

end.
