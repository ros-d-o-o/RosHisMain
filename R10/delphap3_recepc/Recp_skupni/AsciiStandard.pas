unit AsciiStandard;

interface

uses DBClient,classes,forms,DB;
var
  TextQualifier:string='"';
  Delimiter:string=';';
  {Delimiter:string=',';}


procedure SaveToAscii(cds:TDataSet;AsciiName:string;NewFile,Glava:Boolean);
procedure LoadFromAscii(var cds:TClientDataSet;AsciiName:string);
procedure CreateFromAscii(cds:TClientDataSet;AsciiName:string);
procedure dbg(msg:variant);
function ParseString(s:string):TStringList;

implementation
var
  LPolja,LVrednosti,LOboje:TStringList;


Function YuTo1250(Niz:string):String;
var
  I : Integer;
begin
  for I := 1 to Length(Niz) do
    case Niz[I] of
{yuascii}
    '@': Niz[I] :=  'Ž'; { Z }
    '`': Niz[I] :=  'ž';  { z }
    '^': Niz[I] :=  'È';  { C }
    '~': Niz[I] :=  'è';  { c }
    ']': Niz[I] :=  'Æ';  { C }
    '}': Niz[I] :=  'æ';  { c }
    '[': Niz[I] :=  'Š';  { S }
    '|': Niz[I] :=  'ð';  { d }
    '\': Niz[I] :=  'Ð';  { D }
    '{': Niz[I] :=  'š';  { s }
{852}
    '¦': Niz[I] :=  'Ž'; { Z }
    '§': Niz[I] :=  'ž';  { z }
    '¬': Niz[I] :=  'È';  { C }
    'Ÿ': Niz[I] :=  'è';  { c }
    '': Niz[I] :=  'Æ';  { C }
    '†': Niz[I] :=  'æ';  { c }
    'æ': Niz[I] :=  'Š';  { S }
    'Ð': Niz[I] :=  'ð';  { d }
    'Ñ': Niz[I] :=  'Ð';  { D }
    'ç': Niz[I] :=  'š';  { s }
    end;
    Result:=niz;
end;

procedure SaveToAscii(cds:TDataSet;AsciiName:string;NewFile,Glava:Boolean);
var s:string;
    i:integer;
    AsciiFile:TextFile;
begin
  AssignFile(AsciiFile,AsciiName);
  If NewFile then Rewrite(AsciiFile);
  system.Reset(AsciiFile);
  system.Append(AsciiFile);
//imena polj v prvo vrstico
  s:='';
  If NewFile AND Glava then begin
    for i:=0 to cds.FieldCount-1 do begin
      if cds.Fields[i].Visible then
        s:=s+TextQualifier+cds.Fields[i].DisplayLabel+TextQualifier+Delimiter;
        {s:=s+TextQualifier+cds.Fields[i].FieldName+TextQualifier+Delimiter;}
    end;
    s:=copy(s,1,length(s)-1)+#13+#10; //odreži zadnji Delimiter in dodaj CR LF
    Write(AsciiFile,s);
  end;
//vrstice
  cds.First;
  while not cds.Eof do begin
    s:='';
    for i:=0 to cds.FieldCount-1 do begin
      if cds.Fields[i].Visible then begin
        if cds.Fields[i].DisplayLabel = 'Telefon' then
          s:=s+TextQualifier+'tel:'+cds.Fields[i].AsString+TextQualifier+Delimiter
        else
          s:=s+TextQualifier+cds.Fields[i].AsString+TextQualifier+Delimiter;
      end;
    end;
    s:=copy(s,1,length(s)-1)+#13+#10; //odreži zadnji Delimiter in dodaj CR LF
    cds.Next;
    Write(AsciiFile,s);
  end;
  Flush(AsciiFile);
  CloseFile(AsciiFile);
end;

function ParseString(s:string):TStringList;
var i:integer;
    delen:integer;
    QDQ:string;
begin
  Result := TStringList.Create;
  delete(s,1,length(TextQualifier));  //odreži vodilni TextQualifier
  QDQ:=TextQualifier + Delimiter + TextQualifier;
  delen:=length(QDQ);
  i := Pos(QDQ,s);
  while i>0 do
    begin
      Result.Add(system.copy(s,1,i-1)); //vrednost
      s := system.copy(s,i+delen,9999); //odreži vrednost+QDQ
      i := Pos(QDQ,s);
    end;
  Result.Add(copy(s,i,Length(s)-i-Length(TextQualifier)));
end;

function QDQ(s:string):integer;
var ts:string;
begin
  ts:=TextQualifier+Delimiter+TextQualifier;
  result:=0;
  while Pos(ts,s)>0 do begin
    inc(Result);
    system.delete(s,1,Pos(ts,s)+1); //+1 je dovolj da unièiš QDQ
  end;
end;

procedure LoadFromAscii(var cds:TClientDataSet;AsciiName:string);
var s,ts:string;
    i, QDQnum:integer;
    AsciiFile:TextFile;
begin
  AssignFile(AsciiFile,AsciiName);
  system.Reset(AsciiFile);
  LVrednosti:=TstringList.Create;
  LPolja:=TStringList.Create;
  LOboje:=TStringList.Create;
  ReadLn(AsciiFile,s);                //prva vrstica - imena polj
  LPolja:=ParseString(s);
  QDQnum:=LPolja.Count-1;             //število polj
  while not EOF(AsciiFile) do begin   //obdelaj celi ascii
    ReadLn(AsciiFile,s);              //vrstica za obdelavo
    while QDQ(s)<>QDQnum do begin     //èe nima dovolj polj
      ReadLn(AsciiFile,ts);           // vzemi še nasledno
      s:=s+ts;
    end;
    s:=YuTo1250(s);
    LVrednosti:=ParseString(s);
    LOboje.Clear;
    for i := 0 to LPolja.Count-1 do begin      // LOboje vsebuje kombinacije
      LOboje.Add(LPolja[i]+'='+LVrednosti[i]); //    FieldName=Value
    end;
    cds.Insert;
//pretoèi v cds, referenca po imenu
    for i := 0 to LOboje.Count-1 do begin
      try
        cds.FieldByName(LOboje.Names[i]).AsString := LOboje.Values[LOboje.Names[i]];
      except
        cds.FieldByName(LOboje.Names[i]).AsString := '';
      end;
    end;
    cds.post;
  end;//while not EOF
  LOboje.Free;
  LVrednosti.Free;
  LPolja.Free;
  Close(AsciiFile);
end;

procedure CreateFromAscii(cds:TClientDataSet;AsciiName:string);
var s,ts:string;
    i, QDQnum:integer;
    AsciiFile:TextFile;
begin
  AssignFile(AsciiFile,AsciiName);
  system.Reset(AsciiFile);
  LPolja:=TStringList.Create;
  ReadLn(AsciiFile,s);                //prva vrstica - imena polj
  LPolja:=ParseString(s);
  cds.Close;
  cds.FieldDefs.Clear;
  for i:=0 to LPolja.Count-1 do
    cds.FieldDefs.Add(LPolja[i],ftString,80,false);
  cds.CreateDataSet;
  LPolja.Free;
  Close(AsciiFile);
end;

procedure dbg(msg:variant);
begin
  application.title:=msg;
end;
end.
