unit IzvozPodatkov;

interface
uses
  Classes, DB,Variants;

type
  TIzvoz = class
  private
    FActive : Boolean;
    FSlave  : TIzvoz;  { za vecnivojko povezavo }
    procedure PripraviSeznamFormatov(Formati:string);
    procedure Formatiraj(Param:Variant;const Format:string;
                         var Rezultat:string;var JeKonstanta:Boolean);
  protected
    FSeznamFormatov : TStringList;
    FDataSet : TDataSet;
    FDat : Text;

    function Pripravi(Nacin : byte; const Ime:string):Boolean;virtual;
    function Zacetek:Boolean;virtual;
    function PripraviZaIzvoz(var Vrstica:string):Boolean;virtual;
    function NaslednjiZapis:Boolean;virtual;
    procedure Pospravi;virtual;

    function PripraviPodatke(var Podatki:Variant):Boolean;virtual;
  public
    constructor Create(const Formati:string; DS:TDataSet);
    destructor Destroy;override;

    function Izvozi(Nacin : byte; const Ime:string):boolean;virtual;
    procedure Connect(Slave : TIzvoz);virtual;
  end;

implementation

uses
  AppGlob,SysUtils;

constructor TIzvoz.Create(const Formati:string; DS:TDataSet);
begin
  FSeznamFormatov := TStringList.Create;
  PripraviSeznamFormatov(Formati);
  FDataSet := DS;
end;

destructor TIzvoz.Destroy;
begin
  FSeznamFormatov.Free;
  inherited Destroy;
end;

function TIzvoz.Pripravi(Nacin : byte; const Ime:string):Boolean;
begin
  try
    Assign(FDat,Ime);
    if Nacin = 0 then
      Rewrite(FDat)
    else
      Append(FDat);
    FActive := True;
    Result := true;
  except
    Result := false;
  end;
end;

procedure TIzvoz.Connect(Slave : TIzvoz);
begin
  FSlave := Slave;
end;

function TIzvoz.Izvozi(Nacin : byte; const Ime:string):boolean;
var
  Vrstica : string;
begin
  Result := false;
  if not Pripravi(Nacin, Ime) then begin
    Exit;
  end;

  if not Zacetek then begin
    Pospravi;
    Exit;
  end;

  try
    repeat
      if PripraviZaIzvoz(Vrstica) then
        begin
          Writeln(FDat,Vrstica);
          { notranja zanka }
          if FSlave<>nil then
            begin
              if FSlave.Zacetek then
                repeat
                  if FSlave.PripraviZaIzvoz(Vrstica) then
                    Writeln(FDat,Vrstica);
                until not FSlave.NaslednjiZapis;
            end;
        end;
    until not NaslednjiZapis;
  finally
    Pospravi;
  end;
  Result := true;
end;

function TIzvoz.PripraviPodatke(var Podatki:Variant):Boolean;
begin
  Result := False;
end;

procedure TIzvoz.Pospravi;
begin
  if FActive then
    Close(FDat);
  FActive := False;
end;

function TIzvoz.Zacetek:Boolean;
begin
  Result := False;
  if FDataSet<>nil then
    begin
      FDataSet.First;
      Result := not FDataSet.EOF;
    end;
end;

function TIzvoz.NaslednjiZapis:Boolean;
begin
  Result := False;
  if FDataSet<>nil then
    begin
      FDataSet.Next;
      Result := not FDataSet.EOF;
    end;
end;

procedure TIzvoz.Formatiraj(Param:Variant;const Format:string;
                            var Rezultat:string;var JeKonstanta:Boolean);
var
  Glava : Char;
  Rep : string;
  JeStevilo : Boolean;
  Stevilo : Integer;

function ExtendStr(const Niz:string;Dolzina:Integer):string;
var
  L : Integer;
begin
  Result := Niz;
  L := Length(Result);
  if L>Dolzina then
    SetLength(Result,Dolzina)
  else if L<Dolzina then
    Result := Result+StringOfChar(' ',Dolzina-L);
end;

function WinCode2Slo(const Niz:string;Dolzina:Integer):string;
var
  L,I : Integer;
begin
  Result := Niz;
  L := Length(Result);
  if L>Dolzina then begin
    SetLength(Result,Dolzina);
    L := Dolzina;
  end;

  for I:=1 to L do
    case Niz[I] of
      'È' : Result[I] :=  Chr(94);     {'^';     {C}
      'è' : Result[I] :=  Chr(126);    {'~';     {c}
      'Š' : Result[I] :=  Chr(91);     {'[';     {S}
      'š' : Result[I] :=  Chr(123);    {'{';     {s}
      'Ž' : Result[I] :=  Chr(64);     {'@';     {Z}
      'ž' : Result[I] :=  Chr(96);     {'`';     {z}
      'Æ' : Result[I] :=  Chr(93);     {']';     {C,}
      'æ' : Result[I] :=  Chr(125);    {'}{';     {c,}
      'Ð' : Result[I] :=  Chr(92);     {'\';     {D-}
      'ð' : Result[I] :=  Chr(124);    {'|';     {d-}
      {#33..#46 : Result[I] := ' ';}
      {#58..#63 : Result[I] := ' ';}
    end;

  if L<Dolzina then
    Result := Result+StringOfChar(' ',Dolzina-L);
end;

function IzvozKonstante:string;
var
  I : Integer;
begin
  I := Pos('"',Rep);
  if I>0 then
    Result := System.Copy(Rep,1,I-1)
  else
    Result := Rep;
end;

function IzvozPoljaTabele:string;
var
  I : Integer;
  P : Variant;
  F : string;
begin
  I := Pos(']',Rep);
  P := Null;
  F := 'X0';
  if I>0 then
    begin
      if FDataSet<>nil then
        P := FDataSet[Trim(System.Copy(Rep,1,I-1))];
      F := System.Copy(Rep,I+1,999);
    end;
  Formatiraj(P,F,Result,JeKonstanta);
end;

begin
  JeKonstanta := False;
  Rezultat := '';
  if Format='' then Exit;
  Glava := UpCase(Format[1]);
  Rep := System.Copy(Format,2,999);
  JeStevilo := IsNumber(Trim(Rep));
  if JeStevilo then
    Stevilo := StrToInt(Trim(Rep))
  else
    Stevilo := 0;

  if VarIsNull(Param) then begin
    if (Glava = 'X') OR (Glava = 'S') then
      Param := ''
    else
      Param := 0;
  end;

  try
    case Glava of
    'X' : Rezultat := WinCode2Slo(Param,Stevilo);   { splosno }
    'S' : Rezultat := ExtendStr(W1250To852(Param),Stevilo);   { splosno }
    'D' : Rezultat := FormatDateTime(Rep,Param);  { datum, ura }
    'F' : Rezultat := FormatFloat(Rep,Param);     { realno stevilo }
    'I' : Rezultat := ExtendStr(IntToStr(Param),Stevilo); { celos stevilo }
    'Z' : Rezultat := IntToZeroStr(Param,Stevilo); { celo stevilo z nulami }
    '"' : begin Rezultat := IzvozKonstante; JeKonstanta := True; end; { konstantni niz }
    '[' : begin Rezultat := IzvozPoljaTabele; JeKonstanta := True; end; { polje tabele }
    end;
  except
    SplosnaNapaka('Napaka  pri izvozu !');
  end;
end;

function TIzvoz.PripraviZaIzvoz(var Vrstica:string):Boolean;
var
  Parametri,Param : Variant;
  Format,Rezultat : string;
  JeKonstanta : Boolean;
  I,J : Integer;
begin
  Result := PripraviPodatke(Parametri);
  if not Result then Exit;
  Vrstica := '';
  J := 0;
  for I:=0 to FSeznamFormatov.Count-1 do
    begin
      if J<=VarArrayHighBound(Parametri,1) then
        Param := Parametri[J]
      else
        Param := Null;
      Format := FSeznamFormatov[I];
      Formatiraj(Param,Format,Rezultat,JeKonstanta);
      Vrstica := Vrstica+Rezultat;
      if not JeKonstanta then { segment ni bil konstanta }
        Inc(J); { naslednji vhodni parameter }
    end;
end;

procedure TIzvoz.PripraviSeznamFormatov(Formati:string);
var
  I : Integer;
begin
  I := Pos(';',Formati);
  while I>0 do
    begin
      FSeznamFormatov.Add(System.Copy(Formati,1,I-1));
      Formati := System.Copy(Formati,I+1,999);
      I := Pos(';',Formati);
    end;
  FSeznamFormatov.Add(Formati);
end;

end.
