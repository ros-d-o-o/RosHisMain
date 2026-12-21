unit AIRACUNI;

interface

private
    Function  NovaSifra(obrat : Integer;const Ime:string): Integer;
    Function  PopraviNovaSifra(obrat : Integer;const Ime:string): Integer;
    procedure Query(const SQLStavek:String);
    procedure Exec(const SQLStavek:string);
    procedure KreirajAITabelo(const Ime:string;Vrednost:Integer);

implementation

Function  TdmNivo4.NovaSifra(obrat : Integer;const Ime:string): Integer;
var
  Polje : TField;
  Ok : Boolean;
  vrednost: Integer;
// preverimo èe tabela za šifre obstaja, èe ne kreiramo tabelo in jo napolnimo z max
//
Begin
  Result := 0;
  try
     Query('SELECT * FROM '+Ime+' WHERE OBRAT_ID='+IntToStr(Obrat));
     Result := tblAI.FieldByName('AI').AsInteger+1;
     IF Result=1 then
        Exec('INSERT INTO '+Ime+' VALUES (1,'+IntToStr(obrat)+')')
     else Begin
     repeat { spin lock }
       Ok := False;
       try
          Exec('UPDATE '+Ime+' SET AI='+IntToStr(Result)+
                        ' WHERE AI='+IntToStr(Result-1)+' AND OBRAT_ID='+IntToStr(Obrat));
          Ok := True;
       except { negdo nam je prevzel kljuc - poskusimo znova }
          Query('SELECT * FROM '+Ime+' WHERE OBRAT_ID='+IntToStr(Obrat));
          Result := tblAI.FieldByName('AI').AsInteger+1;
       end;
     until Ok;
     end;
  except
       { napaka - verjetno tabela se ne obstaja }
    dmSQL.Query('SELECT MAX(RACUN_ID) as STRAC FROM RACUNI WHERE OBRAT_ID='+IntToStr(Obrat),'DBRECEPC');
    if not dmSQL.Prazno then
       vrednost:=dmSQL.SQL.FieldByName('STRAC').AsInteger+1
    else
       vrednost:=1;
    KreirajAITabelo(ime,vrednost);
    Result := Vrednost;
  end;
end;

Function  TdmNivo4.PopraviNovaSifra(obrat : Integer;const Ime:string): Integer;
var
  Polje : TField;
  Ok : Boolean;
  vrednost: Integer;
  max:integer;
Begin
  Result := 0;
  try
     DMSQL.Query('SELECT MAX(RACUN_ID) as STRAC FROM RACUNI WHERE OBRAT_ID='+IntToStr(Obrat),'DBRECEPC');
     MAX := DMSQL.SQL.FieldByName('STRAC').AsInteger;
     Result := MAX;
     Begin
     repeat { spin lock }
       Ok := False;
       try
          Exec('UPDATE '+Ime+' SET AI='+IntToStr(Result)+
                        ' WHERE OBRAT_ID='+IntToStr(Obrat));
          Ok := True;
       except { negdo nam je prevzel kljuc - poskusimo znova }
       end;
     until Ok;
     end;
  except
  end;
end;

procedure TdmNivo4.Exec(const SQLStavek:string);
{ Query brez rezultata }
begin
  tblAI.SQL.Text := SQLStavek;  { zapre in uprepare }
  tblAI.UpdateOptions.RequestLive := False;
  tblAI.ExecSQL;
end;

procedure TdmNivo4.Query(const SQLStavek:string);
{ Query z rezultatom }
begin
  tblAI.SQL.Text := SQLStavek;  { zapre in uprepare }
  tblAI.UpdateOptions.RequestLive := False;
  tblAI.Open;
end;

procedure TdmNivo4.KreirajAITabelo(const Ime:string;Vrednost:Integer);
var  dmSQL1:TdmSql;
  pom:integer;
begin
  try
    If Oracle then
      Exec('CREATE TABLE '+UPPERCASE(Ime)+'(AI NUMBER, OBRAT_ID NUMBER)');
    if MsSql then
        Exec('CREATE TABLE '+UPPERCASE(Ime)+' (AI FLOAT, OBRAT_ID FLOAT)');
    if DB2 then
        Exec('CREATE TABLE '+UPPERCASE(Ime)+' (AI DOUBLE, OBRAT_ID DOUBLE)');
    TRY
    Exec('DROP INDEX IN00_'+UPPERCASE(Ime));
    EXCEPT
    END;
    TRY
    Exec('CREATE UNIQUE INDEX IN00_'+UPPERCASE(Ime)+' ON '+Ime+' (AI,OBRAT_ID)');
    EXCEPT
    END;
    dmSql.Query('SELECT DISTINCT OBRAT_ID FROM RACUNI','DBRECEPC');
    dmSQL1:=TdmSql.Create(self);
    While not dmSql.SQL.eof do Begin
       dmSQL1.Query('SELECT MAX(RACUN_ID) as STRAC FROM RACUNI WHERE OBRAT_ID='+IntToStr(dmSql.Sql.FieldByName('OBRAT_ID').AsInteger),'DBRECEPC');
       pom:=dmSQL1.SQL.FieldByName('STRAC').AsInteger;
       dmSQL1.Exec('INSERT INTO '+UPPERCASE(Ime)+' VALUES ('+IntToStr(POM)+','+IntToStr(dmSql.Sql.FieldByName('OBRAT_ID').AsInteger)+')','DBRECEPC');
       dmSql.SQL.next;
    end;
    except
    ShowMessage('Napaka pri kreiranju tabele za AI '''+Ime+''''#13+
                'Nadaljevanje programa ni možno !');
    Halt(1);
  end;
end;


end.
