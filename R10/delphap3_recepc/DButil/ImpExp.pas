unit ImpExp;

interface
uses
  DB;

procedure Izvozi(Tabela:TDataSet;const Ime:string;Format:Integer);
{ Izvozi obstojeco tabelo v tekstovno datoteko v podanem formatu. }
procedure Uvozi(Tabela:TDataSet;const Ime:string;Format:Integer;PredhodnoPobrisi:Boolean);
{ Uvozi v obstojeco tabelo tekstovno datoteko v podanem formatu. Ce je
  PredhodnoPobrisi=True, se obstojeci podatki pobrisejo. }

{ Formati:
  0 - Podatki so podani v dvojnih narekovajih in loceni z vejico.
      V prvi vrstici so na enak nacin podana imena polj.
}

implementation
uses
  Classes,SysUtils;

procedure InsertValues(Table:TDataSet;FieldNames,FieldValues:TStringList);
var
  i : Integer;
begin
  Table.Insert;
  for i:=0 to FieldNames.Count-1 do
    if FieldValues[i]='NULL' then
      Table[FieldNames[i]] := Null
    else
      Table[FieldNames[i]] := FieldValues[i];
  Table.Post;
end;

procedure GetValues(Table:TDataSet;FieldNames,FieldValues:TStringList);
var
  i : Integer;
  Vr : Variant;
begin
  FieldValues.Clear;
  for i:=0 to FieldNames.Count-1 do
    begin
      Vr := Table[FieldNames[i]];
      if Vr=Null then
        FieldValues.Add('NULL')
      else
        FieldValues.Add(Vr);
    end;
end;

function EncodeLine(List:TStringList;Format:Integer):string;
var
  i : Integer;
begin
  Result := '';
  case Format of
    0 : for i:=0 to List.Count-1 do
          begin
            Result := Result+'"'+List[i]+'"';
            if i<(List.Count-1) then
              Result := Result+',';
          end;
  end;
end;

procedure ParseLine(const Line:string;List:TStringList;Format:Integer);
var
  i : integer;
  item : string;

function GetItemQuote(const Line:string; var i:Integer; var Item:string):Boolean;
var
  l : Integer;
begin
  Result := False;
  Item := '';
  l := Length(Line);
  if i>=(l-1) then { mora biti prostora vsaj za dva narekovaja }
    Exit;
  if Line[i]<>'"' then  { vsak item se mora zaceti z narekovajem }
    Exit;
  Inc(i); { preskocimo narekovaj }
  while Line[i]<>'"' do  { izlocimo item }
    begin
      Item := Item+Line[i];
      Inc(i);
    end;
  Inc(i); { prskocimo narekovaj }
  if (i<l) and (Line[i]=',') then { preskocimo vejico }
    Inc(i);
  Result := True;
end;

function GetItem(const Line:string; var i:Integer; var Item:string):Boolean;
begin
  case Format of
    0 : Result := GetItemQuote(Line,I,Item);
  end;
end;

begin
  List.Clear;
  i := 1;
  while GetItem(Line,i,Item) do
    List.Add(Item);
end;


procedure Uvozi(Tabela:TDataSet;const Ime:string;Format:Integer;PredhodnoPobrisi:Boolean);

var
  TextF       : TextFile;
  Line        : String;
  FieldNames  : TStringList;
  FieldValues : TstringList;
begin
  FieldNames  := TStringList.Create;
  FieldValues := TStringList.Create;
  AssignFile(TextF,Ime);
  try
    Reset(TextF);
    if PredhodnoPobrisi then
      begin
        Tabela.First;
        while not Tabela.EOF do
          Tabela.Delete;
      end;
    Readln(TextF,Line);
    ParseLine(Line,FieldNames,Format);
    while not EOF(TextF) do
      begin
        Readln(TextF,Line);
        ParseLine(Line,FieldValues,Format);
        InsertValues(Tabela,FieldNames,FieldValues);
      end;
  finally
    CloseFile(TextF);
    FieldNames.Free;
    FieldValues.Free;
  end;
end;

procedure Izvozi(Tabela:TDataSet;const Ime:string;Format:Integer);
var
  TextF       : TextFile;
  Line        : String;
  FieldNames  : TStringList;
  FieldValues : TStringList;
begin
  FieldNames  := TStringList.Create;
  FieldValues := TStringList.Create;
  AssignFile(TextF,Ime);
  try
    Rewrite(TextF);
    Tabela.GetFieldNames(FieldNames);
    Writeln(TextF,EncodeLine(FieldNames,Format));
    Tabela.First;
    while not Tabela.EOF do
      begin
        GetValues(Tabela,FieldNames,FieldValues);
        Writeln(TextF,EncodeLine(FieldValues,Format));
        Tabela.Next;
      end;
  finally
    CloseFile(TextF);
    FieldNames.Free;
    FieldValues.Free;
  end;
end;


end.
