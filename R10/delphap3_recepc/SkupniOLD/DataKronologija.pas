unit DataKronologija;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DataAIOsnovaSeq, Db, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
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
  BazeROS, AppGlob, Global_params;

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
  with dmKronologija do begin
    try
      SQL_Kronologija.Close;

      if MSSQL then
        SQL_Kronologija.ParamByName('KRONOLOG_AI').AsInteger := NovaSifra('AIKRONOLOG')
      else
        SQL_Kronologija.ParamByName('KRONOLOG_AI').AsInteger := NovaSifra('KRONOLOG_AI');

      SQL_Kronologija.ParamByName('OBRAT_ID').AsInteger := Obrat;
      SQL_Kronologija.ParamByName('DATUM_URA').AsDateTime := Datum;
      SQL_Kronologija.ParamByName('OSEBA_ID').AsInteger := Oseba;
      SQL_Kronologija.ParamByName('OPIS_OPERACIJE').AsString:= Copy(Opis,1,200);
      SQL_Kronologija.ParamByName('PROJEKT_ID').AsInteger := KronProjektID_prm;

      SQL_Kronologija.execSQL;
    except
      ShowMessage('Napaka pri vpisovanju kronologije!');
      dmKronologija. PostaviSifroKronologije;
    end;
  end;
end;

procedure TdmKronologija.PostaviSifroKronologije;
begin
  with dmKronologija do begin
    if MSSQL then
      PopraviSifro('AIKRONOLOG', ZadnjaSifraKronologije)
    else
      PopraviSifro('KRONOLOG_AI', ZadnjaSifraKronologije);
  end;
end;

procedure TdmKronologija.dmAICreate(Sender: TObject);
begin
  inherited;
  dmKronologija.PostaviSifroKronologije;
end;

end.
