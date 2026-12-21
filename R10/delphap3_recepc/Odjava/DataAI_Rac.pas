unit DataAI_Rac;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmAI_Rac = class(TDataModule)
    tblAI: TFDQuery;
    procedure dmAICreate(Sender: TObject);
  private
    { Private declarations }
    function Pripravi:Boolean;

    //procedure Query(const SQLStavek:String);
    //procedure Exec(const SQLStavek:string);
    procedure KreirajAITabelo(const Ime:string;Vrednost:Integer);
  public
    { Public declarations }
    function NovaSifra(const Ime:string):Integer;
    procedure VrniSifro(const Ime:string;Vrednost:Integer);
    procedure PostaviSifro(const Ime:string;Vrednost:Integer);

    function  NovaSifra_Obrat(obrat,vrsta : Integer;const Ime:string): Integer;
    function  PopraviNovaSifra_Obrat(obrat : Integer;const Ime:string): Integer;
  end;

var
  dmAI_Rac: TdmAI_Rac;

  function NovaSifra(const Ime:string):Integer;
  procedure VrniSifro(const Ime:string;Vrednost:Integer);
  procedure PostaviSifro(const Ime:string;Vrednost:Integer);

implementation

uses
  OdjavaGlob, DataSQL, AppGlob, Global_params;

{$R *.DFM}

function NovaSifra(const Ime:string):Integer;
begin
  Result := dmAI_Rac.NovaSifra(Ime);
end;

procedure VrniSifro(const Ime:string;Vrednost:Integer);
begin
  dmAI_Rac.VrniSifro(Ime,Vrednost);
end;

procedure PostaviSifro(const Ime:string;Vrednost:Integer);
begin
  dmAI_Rac.PostaviSifro(Ime,Vrednost);
end;

function TdmAI_Rac.Pripravi:Boolean;
var
  i : Integer;
begin

end;

procedure TdmAI_Rac.dmAICreate(Sender: TObject);
begin
{  tblAI_Rac.Active := True;
  Pripravi;  }
end;

function TdmAI_Rac.NovaSifra(const Ime:string):Integer;
var
  Polje : TField;
  Ok : Boolean;
  I : integer;
  sqlAI : TFDQuery;
begin
  Result := 0;
  I := 1;
  Ok:=false;

  if Oracle then begin
    sqlAI := TFDQuery.Create(nil);
    sqlAI.ConnectionName := 'DBRECEPC';

    repeat
      try
        Inc(I);
//        tblAI.SQL.Text := 'SELECT RACUN_ID FROM AUTOINC_RAC FOR UPDATE NOWAIT';  { zapre in uprepare }
        sqlAI.SQL.Text := 'SELECT RACUN_ID FROM AUTOINC_RAC';  { zapre in uprepare }
        sqlAI.Open;
        Result := sqlAI.Fields[0].AsInteger+1;
        sqlAI.Close;
        sqlAI.SQL.Text := 'UPDATE AUTOINC_RAC SET RACUN_ID=RACUN_ID+1';
        sqlAI.ExecSQL;
        sqlAI.SQL.Text := 'COMMIT';
        sqlAI.ExecSQL;
        Ok := true;
      except
      end;
    until Ok OR (I>10000);

    sqlAI.Free;
  end
  else begin

    try
      sqlAI := TFDQuery.Create(nil);
      sqlAI.ConnectionName := 'DBRECEPC';
      sqlAI.SQL.Text := 'SELECT '+Ime+' FROM AUTOINC_RAC';
      sqlAI.Open;
      Result := sqlAI.Fields[0].AsInteger+1;
      sqlAI.Close;
      repeat { spin lock }
        Ok := False;
        try
          if (result-1)<>0 then
          begin
            sqlAI.SQL.Text := 'UPDATE AUTOINC_RAC SET '+Ime+'='+IntToStr(Result) + ' WHERE '+Ime+'='+IntToStr(Result-1);
            sqlAI.ExecSQL;
          end
          else
          begin
            sqlAI.SQL.Text := 'UPDATE AUTOINC_RAC SET '+Ime+'='+IntToStr(Result);
            sqlAI.ExecSQL;
          end;

          if sqlAI.RowsAffected > 0 then
            Ok := True
          else begin{ negdo nam je prevzel kljuc - poskusimo znova }
            sqlAI.SQL.Text := 'SELECT '+Ime+' FROM AUTOINC_RAC';
            sqlAI.Open;
            Result := sqlAI.Fields[0].AsInteger+1;
            sqlAI.Close;
          end;
        except { negdo nam je prevzel kljuc - poskusimo znova }
          sqlAI.SQL.Text := 'SELECT '+Ime+' FROM AUTOINC_RAC';
          sqlAI.Open;
          Result := sqlAI.Fields[0].AsInteger+1;
          sqlAI.Close;
        end;
      until Ok;
    except
      { napaka - verjetno tabela se ne obstaja }
      {KreirajAITabelo(Ime,1);}
      Result := 0;
    end;

    sqlAI.Free;
  end;


(*  Result := 0;
  tblAI_Rac.Refresh;
  Polje := tblAI_Rac.FieldByName(Ime);
  if (Polje = nil) {or not Pripravi} then
    SplosnaNapaka('Napaka pri kreiranju šifre ('+Ime+') !')
  else
    begin
      Ok := False;
      while not Ok do
        try
          tblAI_Rac.Edit;
          Result := Polje.AsInteger+1;
          Polje.AsInteger := Result;
          tblAI_Rac.Post;
          while tblAI_Rac.State<>dsBrowse do
            tblAI_Rac.Post;
          Ok := True;
        except
          { Ok pustimo na false }
          Ok := False;
        end;
    end;  *)
end;

procedure TdmAI_Rac.VrniSifro(const Ime:string;Vrednost:Integer);
var
  Polje : TField;
  Ok : Boolean;
  I : integer;
  Query : TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  Query.ConnectionName := 'DBRECEPC';

  if Oracle then begin

    repeat
      try
        Inc(I);
        Query.SQL.Text := 'UPDATE AUTOINC_RAC SET RACUN_ID='+IntToStr(Vrednost-1)+
                                ' WHERE RACUN_ID='+IntToStr(Vrednost);
        Query.ExecSQL;
        Ok := true;
      except
      end;
    until Ok OR (I>10000);

  end
  else begin

    try
      Query.SQL.Text := 'UPDATE AUTOINC_RAC SET '+Ime+'='+IntToStr(Vrednost-1)+
                 ' WHERE '+Ime+'='+IntToStr(Vrednost);
      Query.ExecSQL;
    except
      { ne ukrepamo }
    end;

  end;
  Query.Free;
(*  tblAI_Rac.Refresh;
  Polje := tblAI_Rac.FieldByName(Ime);
  if (Polje = nil) or not Pripravi then
    SplosnaNapaka('Napaka pri vračanju šifre ('+Ime+') !')
  else
    begin
      tblAI_Rac.Edit;
      if Polje.AsInteger = Vrednost then
        begin
          Polje.AsInteger := Vrednost-1;
          tblAI_Rac.Post;
        end
      else
        begin
          { lukna }
          tblAI_Rac.Cancel;
        end;
    end;
  if tblAI_Rac.State<>dsBrowse then
    tblAI_Rac.Post; *)
end;

procedure TdmAI_Rac.PostaviSifro(const Ime:string;Vrednost:Integer);
var
  Polje : TField;
begin
end;

{------------------------------------------------------------------------}

function TdmAI_Rac.NovaSifra_Obrat(obrat,vrsta : Integer;const Ime:string): Integer;
var
  Polje : TField;
  Ok : Boolean;
  vrednost: Integer;
  Leto, M, D: Word;
  query : TFDQuery;
// preverimo če tabela za šifre obstaja, če ne kreiramo tabelo in jo napolnimo z max
//
Begin
  Result := 0;

  if Dokument_id_leto_prm AND (vrsta<>2) then begin
    try
      DecodeDate(Date, Leto, M, D);

      query := TFDQuery.Create(nil);
      query.ConnectionName := 'DBRECEPC';
      query.sql.Text := 'SELECT * FROM '+Ime+' WHERE OBRAT_ID='+IntToStr(Obrat)+' AND VRSTA='+IntToStr(Vrsta)+' AND LETO='+IntToStr(Leto);

      query.Open;
      Result := query.FieldByName('AI').AsInteger+1;
      query.Close;
      IF Result=1 then
      begin
        query.SQL.Text := 'INSERT INTO '+Ime+' VALUES (1,'+IntToStr(obrat)+','+IntToStr(vrsta)+','+IntToStr(Leto)+')';
        query.ExecSQL;
      end
      else Begin
      repeat
        Ok := False;
        try
          query.SQL.Text := 'UPDATE '+Ime+' SET AI='+IntToStr(Result)+
               ' WHERE AI='+IntToStr(Result-1)+' AND OBRAT_ID='+IntToStr(Obrat)+' AND VRSTA='+IntToStr(Vrsta)+' AND LETO='+IntToStr(Leto);
          query.ExecSQL;
          if query.RowsAffected > 0 then
            Ok := True
          else begin
            Query.SQL.Text := 'SELECT * FROM '+Ime+' WHERE OBRAT_ID='+IntToStr(Obrat)+' AND VRSTA='+IntToStr(Vrsta)+' AND LETO='+IntToStr(Leto);
            Query.Open;
            Result := query.FieldByName('AI').AsInteger+1;
            Query.Close;
          end;
        except
          Query.SQL.Text := 'SELECT * FROM '+Ime+' WHERE OBRAT_ID='+IntToStr(Obrat)+' AND VRSTA='+IntToStr(Vrsta)+' AND LETO='+IntToStr(Leto);
          Query.Open;
          Result := tblAI.FieldByName('AI').AsInteger+1;
          Query.Close;
        end;
      until Ok;
      end;
    except
      Query.SQL.Text := 'SELECT MAX(RACUN_ID) as STRAC FROM RACUNI WHERE OBRAT_ID='+IntToStr(Obrat);
      Query.Open;
      if Query.RecordCount > 0 then
        vrednost:=Query.FieldByName('STRAC').AsInteger+1
      else
        vrednost:=1;
      KreirajAITabelo(Ime,vrednost);
      Result := Vrednost;
    end;
  end
  else begin
    try
      query := TFDQuery.Create(nil);
      query.ConnectionName := 'DBRECEPC';
      Query.SQL.Text := 'SELECT * FROM '+Ime+' WHERE OBRAT_ID='+IntToStr(Obrat)+' AND VRSTA='+IntToStr(Vrsta);
      Query.Open;
      Result := Query.FieldByName('AI').AsInteger+1;
      Query.Close;
      IF Result=1 then
      begin
        Query.SQL.Text := 'INSERT INTO '+Ime+' VALUES (1,'+IntToStr(obrat)+','+IntToStr(vrsta)+','+IntToStr(0)+')';
        Query.ExecSQL;
      end
      else Begin
      repeat
        Ok := False;
        try
          Query.SQL.Text := 'UPDATE '+Ime+' SET AI='+IntToStr(Result)+
               ' WHERE AI='+IntToStr(Result-1)+' AND OBRAT_ID='+IntToStr(Obrat)+' AND VRSTA='+IntToStr(Vrsta);
          Query.ExecSQL;

          if Query.RowsAffected > 0 then
            Ok := True
          else begin
            Query.SQL.Text := 'SELECT * FROM '+Ime+' WHERE OBRAT_ID='+IntToStr(Obrat)+' AND VRSTA='+IntToStr(Vrsta);
            Query.Open;
            Result := Query.FieldByName('AI').AsInteger+1;
            Query.Close;
          end;
        except
          Query.SQL.Text := 'SELECT * FROM '+Ime+' WHERE OBRAT_ID='+IntToStr(Obrat)+' AND VRSTA='+IntToStr(Vrsta);
          Query.Open;
          Result := Query.FieldByName('AI').AsInteger+1;
          Query.Close;
        end;
      until Ok;
      end;
    except
      Query.SQL.Text := 'SELECT MAX(RACUN_ID) as STRAC FROM RACUNI WHERE OBRAT_ID='+IntToStr(Obrat);
      Query.Open;
      if Query.RecordCount > 0 then
        vrednost:=Query.FieldByName('STRAC').AsInteger+1
      else
        vrednost:=1;
      KreirajAITabelo(Ime,vrednost);
      Result := Vrednost;
    end;
  end;

  Query.Free;
end;


function TdmAI_Rac.PopraviNovaSifra_Obrat(obrat : Integer;const Ime:string): Integer;
var
  Polje : TField;
  Ok : Boolean;
  vrednost: Integer;
  max:integer;
  Query : TFDQuery;
Begin
  Query := TFDQuery.Create(nil);
  Query.ConnectionName := 'DBRECEPC';
  Result := 0;
  try
     Query.SQL.Text := 'SELECT MAX(RACUN_ID) as STRAC FROM RACUNI WHERE OBRAT_ID='+IntToStr(Obrat);
     Query.Open;
     MAX := Query.FieldByName('STRAC').AsInteger;
     Query.Close;

     Result := MAX;
     Begin
     repeat { spin lock }
       Ok := False;
       try
          Query.SQL.Text := 'UPDATE '+Ime+' SET AI='+IntToStr(Result)+
                        ' WHERE OBRAT_ID='+IntToStr(Obrat);
          Query.ExecSQL;
          Ok := True;
       except { negdo nam je prevzel kljuc - poskusimo znova }
       end;
     until Ok;
     end;
  except
  end;
  Query.Free;
end;

{
procedure TdmAI_Rac.Exec(const SQLStavek:string);
begin
  tblAI.SQL.Text := SQLStavek;
  tblAI.UpdateOptions.RequestLive := False;
  tblAI.ExecSQL;
end;

procedure TdmAI_Rac.Query(const SQLStavek:string);
begin
  tblAI.SQL.Text := SQLStavek;
  tblAI.UpdateOptions.RequestLive := False;
  tblAI.Open;
end;
}

procedure TdmAI_Rac.KreirajAITabelo(const Ime:string;Vrednost:Integer);
var  dmSQL1:TdmSql;
  pom:integer;
  Leto, M, D: Word;
  Query,Query2,Query3 : TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  Query2 := TFDQuery.Create(nil);
  Query3 := TFDQuery.Create(nil);

  Query.ConnectionName := 'DBRECEPC';
  Query2.ConnectionName := 'DBRECEPC';
  Query3.ConnectionName := 'DBRECEPC';

  try
    If Oracle then
      Query.SQL.Text := 'CREATE TABLE '+UPPERCASE(Ime)+'(AI NUMBER, OBRAT_ID NUMBER, VRSTA varchar2(1), LETO NUMBER)';
      Query.ExecSQL;
    if MsSql then
      Query.SQL.Text := 'CREATE TABLE '+UPPERCASE(Ime)+' (AI FLOAT, OBRAT_ID FLOAT, VRSTA varchar(1), LETO FLOAT)';
      Query.ExecSQL;
    if DB2 then
      Query.SQL.Text := 'CREATE TABLE '+UPPERCASE(Ime)+' (AI DOUBLE, OBRAT_ID DOUBLE, VRSTA varchar2(1), LETO DOUBLE)';
      Query.ExecSQL;
    TRY
      Query.SQL.Text := 'DROP INDEX IN00_'+UPPERCASE(Ime);
      Query.ExecSQL;
    EXCEPT
    END;
    TRY
      Query.SQL.Text := 'CREATE UNIQUE INDEX IN00_'+UPPERCASE(Ime)+' ON '+Ime+' (AI,OBRAT_ID,VRSTA,LETO)';
      Query.ExecSQL;
    EXCEPT
    END;

    if Dokument_id_leto_prm then
      DecodeDate(Date, Leto, M, D)
    else
      Leto := 0;

    Query.SQL.Text := 'SELECT DISTINCT OBRAT_ID FROM RACUNI';
    Query.Open;
    While not Query.eof do Begin
       Query2.SQL.Text := 'SELECT MAX(RACUN_ID) as STRAC FROM RACUNI WHERE OBRAT_ID='+IntToStr(Query.FieldByName('OBRAT_ID').AsInteger);
       pom:=Query2.FieldByName('STRAC').AsInteger;
       Query3.SQL.Text := 'INSERT INTO '+UPPERCASE(Ime)+
                   ' VALUES ('+IntToStr(POM)+','+IntToStr(dmSql.Sql.FieldByName('OBRAT_ID').AsInteger)+','+IntToStr(0)+','+IntToStr(Leto)+')';
       Query3.ExecSQL;
       Query2.next;
    end;
  except
      ShowMessage('Napaka pri kreiranju tabele za AI '''+Ime+''''#13+
                  'Nadaljevanje programa ni možno !');
//      Halt(1);
  end;

  Query.Free;
  Query2.Free;
  Query3.Free;
end;



end.
