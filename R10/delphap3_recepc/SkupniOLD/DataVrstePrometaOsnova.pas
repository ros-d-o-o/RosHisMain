unit DataVrstePrometaOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, Wwtable;

type
  TdmVrstePrometaOsnova = class(TdmOsnova)
    tblVrstePrometa: TwwTable;
    tblVrstePrometaSKUPINA_PROMETA_ID: TFloatField;
    tblVrstePrometaVRSTA_PROMETA_ID: TFloatField;
    tblVrstePrometaNAZIV: TStringField;
    tblVrstePrometaOPOMBA: TStringField;
    tblVrstePrometaKONTO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
    function KontoIzVrste(Vrsta:Integer):string;
    function BrutoObracunDavkaIzVrste(Vrsta:Integer):Boolean;
    function NacinProdajeIzVrste(Vrsta:Integer):Integer;
    function NazivIzVrste(Vrsta:Integer):String;
  end;

var
  dmVrstePrometaOsnova: TdmVrstePrometaOsnova;

implementation

{$R *.DFM}

function TdmVrstePrometaOsnova.KontoIzVrste(Vrsta:Integer):string;
{ uposteva, da je tabela postavljena na dolocen Range }
begin
  with dmVrstePrometaOsnova do
    if tblVrstePrometa.Locate('VRSTA_PROMETA_ID',Vrsta,[]) then
      Result := tblVrstePrometaKONTO.AsString
    else
      Result := '';
end;

function TdmVrstePrometaOsnova.BrutoObracunDavkaIzVrste(Vrsta:Integer):Boolean;
begin
  with dmVrstePrometaOsnova do
    if tblVrstePrometa.Locate('VRSTA_PROMETA_ID',Vrsta,[]) then
      Result := Pos('BRUTO',tblVrstePrometaOPOMBA.AsString)>0
    else
      Result := False;
end;

function TdmVrstePrometaOsnova.NazivIzVrste(Vrsta:Integer):String;
Begin
  with dmVrstePrometaOsnova do
      if tblVrstePrometa.Locate('SKUPINA_PROMETA_ID;VRSTA_PROMETA_ID',VarArrayOf([3,Vrsta]),[]) then
         result:=tblVrstePrometaNaziv.AsString
      else
         result:='';
end;

function TdmVrstePrometaOsnova.NacinProdajeIzVrste(Vrsta:Integer):Integer;
var
  Stev : string;
  I : Integer;
begin
  with dmVrstePrometaOsnova do
    if tblVrstePrometa.Locate('VRSTA_PROMETA_ID',Vrsta,[]) then
      begin
        Stev := Trim(tblVrstePrometaOPOMBA.AsString);
        for I:=1 to Length(Stev) do
          if not (Stev[I] in ['0'..'9']) then
            begin
              SetLength(Stev,I-1);
              Break;
            end;
        if Stev='' then
          Result := 0
        else
          Result := StrToInt(Stev);
      end
    else
      Result := 0;
end;

end.
