unit DataKronologija;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataAIOsnovaSeq, Db, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmKronologija = class(TdmAIOsnovaSeq)
    SQL_Kronologija: TFDQuery;
    SQL_kron_last: TFDQuery;
    SQL_kron_lastZADNJIAI: TFloatField;
    procedure dmAICreate(Sender: TObject);
  private
    { Private declarations }
    function ZadnjaSifraKronologije : Integer;
  public
    { Public declarations }
    procedure VpisiKronologijo(Obrat,Oseba : LongInt; Datum : TDateTime;
                             Opis : String);
    procedure PostaviSifroKronologije;
  end;

var
  dmKronologija: TdmKronologija;

implementation

uses
  BazeROS;

{$R *.DFM}

function TdmKronologija.ZadnjaSifraKronologije : Integer;
begin
  SQL_kron_last.Close;
  SQL_kron_last.Open;

  Result := SQL_kron_lastZADNJIAI.AsInteger;

  SQL_kron_last.Close;
end;

{--------------------------------------------------------------------}

procedure TdmKronologija.VpisiKronologijo(Obrat,Oseba : LongInt; Datum : TDateTime;
                           Opis : String);
begin
  if dmBazeROS.dbKronologija.InTransaction then
     dmBazeROS.dbKronologija.Commit;
  dmBazeROS.dbKronologija.StartTransaction;

  with dmKronologija do begin
    try
      SQL_Kronologija.Close;
      SQL_Kronologija.ParamByName('KRONOLOG_AI').AsInteger := NovaSifra('AIKRONOLOG');
      SQL_Kronologija.ParamByName('OBRAT_ID').AsInteger := Obrat;
      SQL_Kronologija.ParamByName('DATUM_URA').AsDateTime := Datum;
      SQL_Kronologija.ParamByName('OSEBA_ID').AsInteger := Oseba;
      SQL_Kronologija.ParamByName('OPIS_OPERACIJE').AsString:= Opis;
      SQL_Kronologija.execSQL;
    except
      ShowMessage('Napaka pri vpisovanju kronologije!');
      dmKronologija. PostaviSifroKronologije;
    end;

    {SQL_Kronologija.InsertRecord([Obrat,Datum,Oseba,Opis]);}
  end;

  if dmBazeROS.dbKronologija.InTransaction then
    dmBazeROS.dbKronologija.Commit;
end;

procedure TdmKronologija.PostaviSifroKronologije;
begin
  with dmKronologija do begin
    PopraviSifro('AIKRONOLOG', ZadnjaSifraKronologije);
  end;
end;

procedure TdmKronologija.dmAICreate(Sender: TObject);
begin
  inherited;
//  SekvenceVtabeli:=False;
  dmKronologija.PostaviSifroKronologije;
end;

end.
