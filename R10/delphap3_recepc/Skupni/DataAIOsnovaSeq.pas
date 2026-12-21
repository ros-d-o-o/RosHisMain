unit DataAIOsnovaSeq;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmAIOsnovaSeq = class(TDataModule)
    tblAi: TFDQuery;
    procedure dmAICreate(Sender: TObject);
  private
    { Private declarations }
    FUporabiSekvence : Boolean;
    FSeqDatabaseName : string;
    FSekvenceVTabeli : Boolean;
    function Lookup(const SQLStavek:string):Variant;
    procedure Query(const SQLStavek:String);
    procedure Exec(const SQLStavek:string);
    function Pripravi(const ime:String):Boolean;
    procedure KreirajSekvenco(const Ime:string;Vrednost:Integer);
    procedure KreirajAITabelo(const Ime:string;Vrednost:Integer);
  public
    { Public declarations }
    function Sifra(const Ime:string):Integer;
   { Pred uporabo mora biti klicana NovaSifra ali PreveriSifro !!! }
    function NovaSifra(const Ime:string):Integer;
    procedure VrniSifro(const Ime:string;Vrednost:Integer);
    procedure PopraviSifro(const Ime:string;Vrednost:Integer);

    property SekvenceVTabeli : Boolean read FSekvenceVTabeli write FSekvenceVTabeli;
    property UporabiSekvence : Boolean read FUporabiSekvence write FUporabiSekvence;
    property SeqDatabaseName : string read FSeqDatabaseName write FSeqDatabaseName;
  end;

var
  dmAIOsnovaSeq: TdmAIOsnovaSeq;
  SekvenceAktivne : Boolean = True;

implementation

//uses AppGlob, Globals, DataOsnova, DataSQL;
uses
  AppGlob;

{$R *.DFM}

procedure TdmAIOsnovaSeq.KreirajAITabelo(const Ime:string;Vrednost:Integer);
begin
  try
    If Oracle then
       Exec('CREATE TABLE '+UPPERCASE(Ime)+'(AI NUMBER)')
    else
      if MsSql then
         Exec('CREATE TABLE '+UPPERCASE(Ime)+'(AI FLOAT)');

    Exec('CREATE UNIQUE INDEX IN00_'+UPPERCASE(Ime)+' ON '+Ime+' (AI)');
    Exec('INSERT INTO '+UPPERCASE(Ime)+' VALUES ('+IntToStr(Vrednost)+')');
  except
    ShowMessage('Napaka pri kreiranju tabele za AI '''+Ime+''''#13+
                'Nadaljevanje programa ni možno !');
//    Halt(1);
  end;
end;

procedure TdmAIOsnovaSeq.KreirajSekvenco(const Ime:string;Vrednost:Integer);
begin
  try
    if vrednost < 1 then Vrednost:=1;
    Exec('CREATE SEQUENCE '+Ime+' START WITH '+IntToStr(Vrednost)+' ORDER NOCACHE');
    Query('SELECT '+Ime+'.nextval FROM dual');
  except
    ShowMessage('Napaka pri kreiranju sekvence '''+Ime+''''#13+
                'Nadaljevanje programa ni možno !');
//    Halt(1);
  end;
end;

function TdmAIOsnovaSeq.Pripravi(const ime:String):Boolean;
var
  i : Integer;
  nasel:Boolean;
begin
  Result := True;
  if FSekvenceVTabeli then Begin
  try
    for i:=0 to tblAI.Connection.DataSetCount - 1 do
       if (tblAI.Connection.DataSets[i] as TFDRDBMSDataSet).name = ime then
           Nasel:=True;
    if not Nasel then
        KreirajAITabelo(Ime,1);
    tblAI.sql.Text:='SELECT * FROM '+Ime;
    if not tblAI.prepared then
       tblAI.prepare;
    tblAi.Active:=True;
    if tblAI.Bof and tblAI.Eof then Begin
       tblAI.SQL.Clear;
       tblAI.SQL.Add('INSERT INTO '+UPPERCASE(Ime)+' VALUES 1');
       tblAI.ExecSQL;
    end;
    tblAi.Active:=False;
  except
    KreirajAITabelo(Ime,1);
    Result := False;
  end;
  end;
end;

procedure TdmAIOsnovaSeq.dmAICreate(Sender: TObject);
begin
  if SekvenceAktivne {and tblAI.Database.IsSQLBased} then
    begin
      FUporabiSekvence := True;
      FSeqDatabaseName := tblAI.ConnectionName;
//      if Oracle then
//         FSekvenceVTabeli:=TabelaZaSekvence;
      if MSSQL then
         FSekvenceVTabeli:=True;
    end;
end;

function TdmAIOsnovaSeq.NovaSifra(const Ime:string):Integer;
var
  Polje : TField;
  Ok : Boolean;
  I_poskus : integer;
begin
try
  Result := 0;
  I_poskus := 0;
  if FUporabiSekvence then
    begin
      if FSekvenceVTabeli then
        try
          Query('SELECT * FROM '+Ime);
          Result := tblAI.Fields[0].AsInteger+1;
          repeat { spin lock }
            Ok := False;
            try
              if (result-1)<>0 then
                Exec('UPDATE '+Ime+' SET AI='+IntToStr(Result)+
                         ' WHERE AI='+IntToStr(Result-1))
              else Begin // marjan 11.12.2024
//                Exec('UPDATE '+Ime+' SET AI='+IntToStr(Result));
                  Exec('INSERT INTO ' + (Ime) + ' ( AI)  VALUES (0)');  // marjan 11.12.202     to noter update ven
              End;

              Ok := tblAI.RowsAffected > 0; //True;

              if not Ok then begin  { negdo nam je prevzel kljuc - poskusimo znova }
                Query('SELECT * FROM '+Ime);
                Result := tblAI.Fields[0].AsInteger+1;
                Inc(I_poskus);
              end;

            except { napaka - negdo nam je prevzel kljuc - poskusimo znova }
              Query('SELECT * FROM '+Ime);
              Result := tblAI.Fields[0].AsInteger+1;
              Inc(I_poskus);
            end;
          until Ok OR (I_poskus>10);
        except
          { napaka - verjetno tabela se ne obstaja }
          KreirajAITabelo(Ime,1);
          Result := 1;
        end
      else
        try
          Query('SELECT '+Ime+'.nextval FROM dual');
          Result := tblAI.Fields[0].AsInteger;
        except
          { napaka - verjetno sekvenca se ne obstaja }
          KreirajSekvenco(Ime,1);
          Query('SELECT '+Ime+'.nextval FROM dual');
          Result := tblAI.Fields[0].AsInteger;
        end;
    end
except
end;    
end;

function TdmAIOsnovaSeq.Sifra(const Ime:string):Integer;
{ Pred uporabo mora biti klicana NovaSifra ali PreveriSifro }
var
  Polje : TField;
  Ok : Boolean;
begin
try
  Result := 0;
  if FUporabiSekvence then
    begin
      if fSekvenceVTabeli then
        try
          Query('SELECT * FROM '+Ime);
          Result := tblAI.Fields[0].AsInteger
        except
          Query('SELECT * FROM '+Ime);
          Result := tblAI.Fields[0].AsInteger;
        end
      else
(*      try
        Result := Lookup('SELECT '+Ime+'.currval FROM dual');
//        Result := Lookup('SELECT '+Ime+'.nextval FROM dual');
      except
        { napaka - verjetno sekvenca se ne obstaja }
        KreirajSekvenco(Ime,1);
        Result := Lookup('SELECT '+Ime+'.currval FROM dual');
      end;
*)
    end;
except
end;    
end;

procedure TdmAIOsnovaSeq.VrniSifro(const Ime:string;Vrednost:Integer);
var
  Polje : TField;
begin
try
  if FUporabiSekvence then
    begin
      if not fSekvenceVTabeli then Exit; { pri sekvenci ni vracanja }
      try
        Exec('UPDATE '+Ime+' SET AI='+IntToStr(Vrednost-1)+
                   ' WHERE AI='+IntToStr(Vrednost));
      except
        { ne ukrepamo }
      end;
    end;
except
end;
end;

procedure TdmAIOsnovaSeq.PopraviSifro(const Ime:string;Vrednost:Integer);
var
  Polje : TField;
begin
try
  if FUporabiSekvence then
    begin
      if FSekvenceVTabeli then
        try
          Exec('UPDATE '+Ime+' SET AI='+IntToStr(Vrednost));
        except
          KreirajAITabelo(Ime,Vrednost);
        end
      else
        try
          if Lookup('SELECT '+Ime+'.nextval FROM dual')<Vrednost then
            begin
              Exec('DROP SEQUENCE '+Ime);
              KreirajSekvenco(Ime,Vrednost);
            end;
        except
          KreirajSekvenco(Ime,Vrednost);
        end;
    end;
except
end;    
end;

procedure TdmAIOsnovaSeq.Exec(const SQLStavek:string);
{ Query brez rezultata }
begin
  tblAI.SQL.Text := SQLStavek;  { zapre in uprepare }
  tblAI.UpdateOptions.RequestLive := False;
  tblAI.ExecSQL;
end;

procedure TdmAIOsnovaSeq.Query(const SQLStavek:string);
{ Query z rezultatom }
begin
  tblAI.SQL.Text := SQLStavek;  { zapre in uprepare }
  tblAI.UpdateOptions.RequestLive := False;
  tblAI.Open;
end;

function TdmAIOsnovaSeq.Lookup(const SQLStavek:string):Variant;
{ Vrne vrednosti polj iz prve vrstice SQL stavka }
var
  I,C : Integer;

function GetValue(Indeks:Integer):Variant;
begin
  with tblAI.Fields[Indeks] do
    begin
      Result := Value;
      if VarIsNull(Result) then
        if DataType = ftString then
          Result := ''
        else
          Result := 0;
    end;
end;
begin
  Query(SQLStavek);
  C := tblAI.FieldCount;
  if C=1 then
    Result := GetValue(0)
  else
    begin
      Result := VarArrayCreate([0, C-1], varVariant);
      for I:=0 to C-1 do
        Result[I] := GetValue(I);
    end;
end;

end.


