unit DataAIOsnovaSeq;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmAIOsnovaSeq = class(TDataModule)
    tblAI: TFDTable;
    procedure dmAICreate(Sender: TObject);
    procedure tblAIAfterPost(DataSet: TDataSet);
  private
    { Private declarations }
    FUporabiSekvence : Boolean;
    FSeqDatabaseName : string;

    function Pripravi:Boolean;
    procedure KreirajSekvenco(const Ime:string;Vrednost:Integer);
    procedure KreirajAITabelo(const Ime:string;Vrednost:Integer);
  public
    { Public declarations }
    function Sifra(const Ime:string):Integer;
   { Pred uporabo mora biti klicana NovaSifra ali PreveriSifro !!! }
    function NovaSifra(const Ime:string):Integer;
    procedure VrniSifro(const Ime:string;Vrednost:Integer);
    procedure PopraviSifro(const Ime:string;Vrednost:Integer);

    property UporabiSekvence : Boolean read FUporabiSekvence write FUporabiSekvence;
    property SeqDatabaseName : string read FSeqDatabaseName write FSeqDatabaseName;
  end;

var
  dmAIOsnovaSeq: TdmAIOsnovaSeq;
  SekvenceAktivne : Boolean = True;
  SekvenceVTabeli : Boolean = True;

implementation

//uses AppGlob, Globals, DataOsnova, DataSQL;
uses
  AppGlob, DataSQL;

{$R *.DFM}

procedure TdmAIOsnovaSeq.KreirajAITabelo(const Ime:string;Vrednost:Integer);
begin
  try
    If Oracle then
       dmSQL.Exec('CREATE TABLE '+UPPERCASE(Ime)+' (ZAPOREDNA_STEVILKA NUMBER(4),'#13+
                 '  AI NUMBER(7,0))',FSeqDatabaseName)
    else
      if MsSql then
         dmSQL.Exec('CREATE TABLE '+UPPERCASE(Ime)+' (ZAPOREDNA_STEVILKA FLOAT,'#13+
                    '  AI FLOAT)',FSeqDatabaseName);

    dmSQL.Exec('CREATE UNIQUE INDEX IN00_'+UPPERCASE(Ime)+' ON '+Ime+' (ZAPOREDNA_STEVILKA)',FSeqDatabaseName);
    dmSQL.Exec('INSERT INTO '+UPPERCASE(Ime)+' VALUES (1,'+IntToStr(Vrednost)+')',FSeqDatabaseName);
  except
    ShowMessage('Napaka pri kreiranju tabele za AI '''+Ime+''''#13+
                'Nadaljevanje programa ni možno !');
    Halt(1);
  end;
end;

procedure TdmAIOsnovaSeq.KreirajSekvenco(const Ime:string;Vrednost:Integer);
begin
  try
    dmSQL.Exec('CREATE SEQUENCE '+Ime+' START WITH '+IntToStr(Vrednost)+' ORDER NOCACHE',FSeqDatabaseName);
    dmSQL.Query('SELECT '+Ime+'.nextval FROM dual',FSeqDatabaseName);
  except
    ShowMessage('Napaka pri kreiranju sekvence '''+Ime+''''#13+
                'Nadaljevanje programa ni možno !');
    Halt(1);
  end;
end;

function TdmAIOsnovaSeq.Pripravi:Boolean;
var
  i : Integer;
begin
  Result := True;
  if FUporabiSekvence then Exit; { priprave niso potrebne }
  try
    if not tblAI.Locate('ZAPOREDNA_STEVILKA',1,[]) then
      begin
        tblAI.Insert;
        tblAI['ZAPOREDNA_STEVILKA'] := 1;
        for i:=0 to tblAI.FieldCount-1 do
          with tblAI.Fields[i] do
            if FieldName<>'ZAPOREDNA_STEVILKA' then
              AsInteger := 0;
        tblAI.Post;
      end;
  except
    Result := False;
  end;
end;

procedure TdmAIOsnovaSeq.dmAICreate(Sender: TObject);
begin
  if SekvenceAktivne {and tblAI.Database.IsSQLBased} then
    begin
      FUporabiSekvence := True;
      FSeqDatabaseName := tblAI.ConnectionName;
    end
  else
    tblAI.Active := True;
  Pripravi;
end;

function TdmAIOsnovaSeq.NovaSifra(const Ime:string):Integer;
var
  Polje : TField;
  Ok : Boolean;
begin
  Result := 0;
  if FUporabiSekvence then
    begin
      if SekvenceVTabeli then
        try
          dmSQL.Query('SELECT * FROM '+Ime,FSeqDatabaseName);
          Result := dmSQL.SQL.Fields[1].AsInteger+1;
          repeat { spin lock }
            Ok := False;
            try
              dmSQL.Exec('UPDATE '+Ime+' SET AI='+IntToStr(Result)+
                         ' WHERE AI='+IntToStr(Result-1),FSeqDatabaseName);
              Ok := True;
            except { negdo nam je prevzel kljuc - poskusimo znova }
              dmSQL.Query('SELECT * FROM '+Ime,FSeqDatabaseName);
              Result := dmSQL.SQL.Fields[1].AsInteger+1;
            end;
          until Ok;
        except
          { napaka - verjetno tabela se ne obstaja }
          KreirajAITabelo(Ime,1);
          Result := 1;
        end
      else
        try
          dmSQL.Query('SELECT '+Ime+'.nextval FROM dual',FSeqDatabaseName);
          Result := dmSQL.SQL.Fields[0].AsInteger;
        except
          { napaka - verjetno sekvenca se ne obstaja }
          KreirajSekvenco(Ime,1);
          dmSQL.Query('SELECT '+Ime+'.nextval FROM dual',FSeqDatabaseName);
          Result := dmSQL.SQL.Fields[0].AsInteger;
        end;
    end
  else
    begin
      Polje := tblAI.FieldByName(Ime);
      if (Polje = nil) {or not Pripravi} then
        SplosnaNapaka('Napaka pri kreiranju šifre ('+Ime+') !')
      else
        begin
          Ok := False;
          while not Ok do
            try
              tblAI.Edit;
              Result := Polje.AsInteger+1;
              Polje.AsInteger := Result;
              tblAI.Post;
              while tblAI.State<>dsBrowse do
                tblAI.Post;
              Ok := True;
            except
              { Ok pustimo na false }
              Ok := False;
            end;
        end;
    end;
end;

function TdmAIOsnovaSeq.Sifra(const Ime:string):Integer;
{ Pred uporabo mora biti klicana NovaSifra ali PreveriSifro }
var
  Polje : TField;
  Ok : Boolean;
begin
  Result := 0;
  if FUporabiSekvence then
    begin
      if SekvenceVTabeli then
        try
          dmSQL.Query('SELECT * FROM '+Ime,FSeqDatabaseName);
          Result := dmSQL.SQL.Fields[1].AsInteger
        except
          dmSQL.Query('SELECT * FROM '+Ime,FSeqDatabaseName);
          Result := dmSQL.SQL.Fields[1].AsInteger;
        end
      else
      try
        Result := dmSQL.Lookup('SELECT '+Ime+'.currval FROM dual',FSeqDatabaseName);
      except
        { napaka - verjetno sekvenca se ne obstaja }
        KreirajSekvenco(Ime,1);
        Result := dmSQL.Lookup('SELECT '+Ime+'.currval FROM dual',FSeqDatabaseName);
      end;
    end
  else
    begin
      Polje := tblAI.FieldByName(Ime);
      if (Polje = nil) {or not Pripravi} then
        SplosnaNapaka('Napaka pri branju šifre ('+Ime+') !')
      else
        begin
          Ok := False;
          while not Ok do
            try
              Result := Polje.AsInteger;
              Ok := True;
            except
              { Ok pustimo na false }
              Ok := False;
            end;
        end;
    end;
end;

procedure TdmAIOsnovaSeq.VrniSifro(const Ime:string;Vrednost:Integer);
var
  Polje : TField;
begin
  if FUporabiSekvence then
    begin
      if not SekvenceVTabeli then Exit; { pri sekvenci ni vracanja }
      try
        dmSQL.Exec('UPDATE '+Ime+' SET AI='+IntToStr(Vrednost-1)+
                   ' WHERE AI='+IntToStr(Vrednost),FSeqDatabaseName);
      except
        { ne ukrepamo }
      end;
    end
  else
    begin
      Polje := tblAI.FieldByName(Ime);
      if (Polje = nil) or not Pripravi then
        SplosnaNapaka('Napaka pri vraèanju šifre ('+Ime+') !')
      else
        begin
          { da pridobimo na casu, prvic prekontroliramo se pred Edit }
          if Polje.AsInteger <> Vrednost then Exit; { ni vec enako - lukna }
          tblAI.Edit;
          if Polje.AsInteger = Vrednost then
            begin
              Polje.AsInteger := Vrednost-1;
              tblAI.Post;
            end
          else
            begin
              { lukna }
              tblAI.Cancel;
            end;
        end;
      if tblAI.State<>dsBrowse then
        tblAI.Post;
    end;
end;

procedure TdmAIOsnovaSeq.PopraviSifro(const Ime:string;Vrednost:Integer);
var
  Polje : TField;
begin
  if FUporabiSekvence then
    begin
      if SekvenceVTabeli then
        try
          dmSQL.Exec('UPDATE '+Ime+' SET AI='+IntToStr(Vrednost),FSeqDatabaseName);
        except
          SplosnaNapaka('Napaka pri spremembi šifre ('+Ime+') !');
        end
      else
        try
          if dmSQL.Lookup('SELECT '+Ime+'.nextval FROM dual',FSeqDatabaseName)<Vrednost then
            begin
              dmSQL.Exec('DROP SEQUENCE '+Ime,FSeqDatabaseName);
              KreirajSekvenco(Ime,Vrednost);
            end;
        except
          KreirajSekvenco(Ime,Vrednost);
        end;
    end
  else
    begin
      Polje := tblAI.FieldByName(Ime);
      if (Polje = nil) or not Pripravi then
        SplosnaNapaka('Napaka pri spremembi šifre ('+Ime+') !')
      else
        begin
          tblAI.Edit;
          if Polje.AsInteger <> Vrednost then
            begin
              Polje.AsInteger := Vrednost;
              tblAI.Post;
            end
          else
            begin
              { lukna }
              tblAI.Cancel;
            end;
        end;
      if tblAI.State<>dsBrowse then
        tblAI.Post;
    end;
end;


procedure TdmAIOsnovaSeq.tblAIAfterPost(DataSet: TDataSet);
begin
  with DataSet as TFDTable do
    begin
      if not Database.IsSQLBased then Exit; { ni SQL }
      if Database.InTransaction then
        Database.Commit;
      Database.StartTransaction;
      try
        Database.Commit;
      except
        Database.RollBack
      end;
      Dataset.EnableControls;
    end;
end;

end.
