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

    procedure Query(const SQLStavek:String);
    procedure Exec(const SQLStavek:string);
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
begin
  Result := 0;
  I := 1;
  Ok:=false;

  if Oracle then begin

    repeat
      try
        Inc(I);
//        tblAI.SQL.Text := 'SELECT RACUN_ID FROM AUTOINC_RAC FOR UPDATE NOWAIT';  { zapre in uprepare }
        tblAI.SQL.Text := 'SELECT RACUN_ID FROM AUTOINC_RAC';  { zapre in uprepare }
        tblAI.Open;
        Result := tblAI.Fields[0].AsInteger+1;
        tblAI.SQL.Text := 'UPDATE AUTOINC_RAC SET RACUN_ID=RACUN_ID+1';
        tblAI.ExecSQL;
        tblAI.SQL.Text := 'COMMIT';
        tblAI.ExecSQL;
        Ok := true;
      except
      end;
    until Ok OR (I>10000);

  end
  else begin

    try
      Query('SELECT '+Ime+' FROM AUTOINC_RAC');
      Result := tblAI.Fields[0].AsInteger+1;
      repeat { spin lock }
        Ok := False;
        try
          if (result-1)<>0 then
            Exec('UPDATE AUTOINC_RAC SET '+Ime+'='+IntToStr(Result)+
                     ' WHERE '+Ime+'='+IntToStr(Result-1))
          else
            Exec('UPDATE AUTOINC_RAC SET '+Ime+'='+IntToStr(Result));

          if tblAI.RowsAffected > 0 then
            Ok := True
          else begin{ negdo nam je prevzel kljuc - poskusimo znova }
            Query('SELECT '+Ime+' FROM AUTOINC_RAC');
            Result := tblAI.Fields[0].AsInteger+1;
          end;
        except { negdo nam je prevzel kljuc - poskusimo znova }
          Query('SELECT '+Ime+' FROM AUTOINC_RAC');
          Result := tblAI.Fields[0].AsInteger+1;
        end;
      until Ok;
    except
      { napaka - verjetno tabela se ne obstaja }
      {KreirajAITabelo(Ime,1);}
      Result := 0;
    end;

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
begin
  if Oracle then begin

    repeat
      try
        Inc(I);
        tblAI.SQL.Text := 'SELECT RACUN_ID FROM AUTOINC_RAC';  { zapre in uprepare }
        tblAI.Open;
        tblAI.SQL.Text := 'UPDATE AUTOINC_RAC SET RACUN_ID='+IntToStr(Vrednost-1)+
                                ' WHERE RACUN_ID='+IntToStr(Vrednost);
        tblAI.ExecSQL;
        tblAI.SQL.Text := 'COMMIT';
        tblAI.ExecSQL;
        Ok := true;
      except
      end;
    until Ok OR (I>10000);

  end
  else begin

    try
      Exec('UPDATE AUTOINC_RAC SET '+Ime+'='+IntToStr(Vrednost-1)+
                 ' WHERE '+Ime+'='+IntToStr(Vrednost));
    except
      { ne ukrepamo }
    end;

  end;

(*  tblAI_Rac.Refresh;
  Polje := tblAI_Rac.FieldByName(Ime);
  if (Polje = nil) or not Pripravi then
    SplosnaNapaka('Napaka pri vraèanju šifre ('+Ime+') !')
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
// preverimo èe tabela za šifre obstaja, èe ne kreiramo tabelo in jo napolnimo z max
//
Begin
  Result := 0;

  if Dokument_id_leto_prm AND (vrsta<>2) then begin
    try
      DecodeDate(Date, Leto, M, D);

      Query('SELECT * FROM '+Ime+' WHERE OBRAT_ID='+IntToStr(Obrat)+' AND VRSTA='+IntToStr(Vrsta)+' AND LETO='+IntToStr(Leto));
      Result := tblAI.FieldByName('AI').AsInteger+1;
      IF Result=1 then
        Exec('INSERT INTO '+Ime+' VALUES (1,'+IntToStr(obrat)+','+IntToStr(vrsta)+','+IntToStr(Leto)+')')
      else Begin
      repeat { spin lock }
        Ok := False;
        try
          Exec('UPDATE '+Ime+' SET AI='+IntToStr(Result)+
               ' WHERE AI='+IntToStr(Result-1)+' AND OBRAT_ID='+IntToStr(Obrat)+' AND VRSTA='+IntToStr(Vrsta)+' AND LETO='+IntToStr(Leto));
          if tblAI.RowsAffected > 0 then
            Ok := True
          else begin{ negdo nam je prevzel kljuc - poskusimo znova }
            Query('SELECT * FROM '+Ime+' WHERE OBRAT_ID='+IntToStr(Obrat)+' AND VRSTA='+IntToStr(Vrsta)+' AND LETO='+IntToStr(Leto));
            Result := tblAI.FieldByName('AI').AsInteger+1;
          end;
        except { negdo nam je prevzel kljuc - poskusimo znova }
          Query('SELECT * FROM '+Ime+' WHERE OBRAT_ID='+IntToStr(Obrat)+' AND VRSTA='+IntToStr(Vrsta)+' AND LETO='+IntToStr(Leto));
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
      KreirajAITabelo(Ime,vrednost);
      Result := Vrednost;
    end;
  end

  else begin
    try
      Query('SELECT * FROM '+Ime+' WHERE OBRAT_ID='+IntToStr(Obrat)+' AND VRSTA='+IntToStr(Vrsta));
      Result := tblAI.FieldByName('AI').AsInteger+1;
      IF Result=1 then
        Exec('INSERT INTO '+Ime+' VALUES (1,'+IntToStr(obrat)+','+IntToStr(vrsta)+','+IntToStr(0)+')')
      else Begin
      repeat { spin lock }
        Ok := False;
        try
          Exec('UPDATE '+Ime+' SET AI='+IntToStr(Result)+
               ' WHERE AI='+IntToStr(Result-1)+' AND OBRAT_ID='+IntToStr(Obrat)+' AND VRSTA='+IntToStr(Vrsta));
          if tblAI.RowsAffected > 0 then
            Ok := True
          else begin{ negdo nam je prevzel kljuc - poskusimo znova }
            Query('SELECT * FROM '+Ime+' WHERE OBRAT_ID='+IntToStr(Obrat)+' AND VRSTA='+IntToStr(Vrsta));
            Result := tblAI.FieldByName('AI').AsInteger+1;
          end;
        except { negdo nam je prevzel kljuc - poskusimo znova }
          Query('SELECT * FROM '+Ime+' WHERE OBRAT_ID='+IntToStr(Obrat)+' AND VRSTA='+IntToStr(Vrsta));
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
      KreirajAITabelo(Ime,vrednost);
      Result := Vrednost;
    end;
  end;
end;

function TdmAI_Rac.PopraviNovaSifra_Obrat(obrat : Integer;const Ime:string): Integer;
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

procedure TdmAI_Rac.Exec(const SQLStavek:string);
{ Query brez rezultata }
begin
  tblAI.SQL.Text := SQLStavek;  { zapre in uprepare }
  tblAI.UpdateOptions.RequestLive := False;
  tblAI.ExecSQL;
end;

procedure TdmAI_Rac.Query(const SQLStavek:string);
{ Query z rezultatom }
begin
  tblAI.SQL.Text := SQLStavek;  { zapre in uprepare }
  tblAI.UpdateOptions.RequestLive := False;
  tblAI.Open;
end;

procedure TdmAI_Rac.KreirajAITabelo(const Ime:string;Vrednost:Integer);
var  dmSQL1:TdmSql;
  pom:integer;
  Leto, M, D: Word;
begin
  try
    If Oracle then
      Exec('CREATE TABLE '+UPPERCASE(Ime)+'(AI NUMBER, OBRAT_ID NUMBER, VRSTA varchar2(1), LETO NUMBER)');
    if MsSql then
      Exec('CREATE TABLE '+UPPERCASE(Ime)+' (AI FLOAT, OBRAT_ID FLOAT, VRSTA varchar(1), LETO FLOAT)');
    if DB2 then
      Exec('CREATE TABLE '+UPPERCASE(Ime)+' (AI DOUBLE, OBRAT_ID DOUBLE, VRSTA varchar2(1), LETO DOUBLE)');
    TRY
      Exec('DROP INDEX IN00_'+UPPERCASE(Ime));
    EXCEPT
    END;
    TRY
      Exec('CREATE UNIQUE INDEX IN00_'+UPPERCASE(Ime)+' ON '+Ime+' (AI,OBRAT_ID,VRSTA,LETO)');
    EXCEPT
    END;

    if Dokument_id_leto_prm then
      DecodeDate(Date, Leto, M, D)
    else
      Leto := 0;

    dmSql.Query('SELECT DISTINCT OBRAT_ID FROM RACUNI','DBRECEPC');
    dmSQL1:=TdmSql.Create(self);
    While not dmSql.SQL.eof do Begin
       dmSQL1.Query('SELECT MAX(RACUN_ID) as STRAC FROM RACUNI WHERE OBRAT_ID='+IntToStr(dmSql.Sql.FieldByName('OBRAT_ID').AsInteger),'DBRECEPC');
       pom:=dmSQL1.SQL.FieldByName('STRAC').AsInteger;
       dmSQL1.Exec('INSERT INTO '+UPPERCASE(Ime)+
                   ' VALUES ('+IntToStr(POM)+','+IntToStr(dmSql.Sql.FieldByName('OBRAT_ID').AsInteger)+','+IntToStr(0)+','+IntToStr(Leto)+')','DBRECEPC');
       dmSql.SQL.next;
    end;
    except
      ShowMessage('Napaka pri kreiranju tabele za AI '''+Ime+''''#13+
                  'Nadaljevanje programa ni možno !');
      Halt(1);
  end;
end;



end.
