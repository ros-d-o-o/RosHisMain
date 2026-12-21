unit DataVPLookUp;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DBClient, wwclient, Provider, BdeProv, Db, wwidlg, Wwdatsrc, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmVPLookUp = class(TDataModule)
    IsciVP: TwwLookupDialog;
    sqlVrstePrometa: TFDQuery;
    ProviderVrstePrometa: TProvider;
    tblVrstePrometa: TwwClientDataSet;
    dsVP: TwwDataSource;
    tblVrstePrometaSKUPINA_PROMETA_ID: TFloatField;
    tblVrstePrometaVRSTA_PROMETA_ID: TFloatField;
    tblVrstePrometaNAZIV: TStringField;
    tblVrstePrometaOPOMBA: TStringField;
    tblVrstePrometaKONTO: TStringField;
    procedure dmVPLookUpCreate(Sender: TObject);
    procedure ProviderVrstePrometaGetData(DataSet: TClientDataSet);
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
  dmVPLookUp: TdmVPLookUp;

implementation

{$R *.DFM}

procedure TdmVPLookUp.dmVPLookUpCreate(Sender: TObject);
begin
  sqlVrstePrometa.Open;
  tblVrstePrometa.Active:=True;
  sqlVrstePrometa.Close;
end;

procedure TdmVPLookUp.ProviderVrstePrometaGetData(DataSet: TClientDataSet);
begin
// if  not sqlVrstePrometa.Active then sqlVrstePrometa.Open;
end;

function TdmVPLookUp.KontoIzVrste(Vrsta:Integer):string;
{ uposteva, da je tabela postavljena na dolocen Range }
begin
  with dmVPLookUp do
    if tblVrstePrometa.Locate('VRSTA_PROMETA_ID',Vrsta,[]) then
      Result := tblVrstePrometa.FieldByName('KONTO').AsString
    else
      Result := '';
end;

function TdmVPLookUp.BrutoObracunDavkaIzVrste(Vrsta:Integer):Boolean;
begin
  with dmVPLookUp do
    if tblVrstePrometa.Locate('VRSTA_PROMETA_ID',Vrsta,[]) then
      Result := Pos('BRUTO',tblVrstePrometa.FieldByName('OPOMBA').AsString)>0
    else
      Result := False;
end;

function TdmVPLookUp.NazivIzVrste(Vrsta:Integer):String;
Begin
  with dmVPLookUp do
      if tblVrstePrometa.Locate('SKUPINA_PROMETA_ID;VRSTA_PROMETA_ID',VarArrayOf([3,Vrsta]),[]) then
         result:=tblVrstePrometa.FieldByName('Naziv').AsString
      else
         result:='';
end;

function TdmVPLookUp.NacinProdajeIzVrste(Vrsta:Integer):Integer;
var
  Stev : string;
  I : Integer;
begin
  with dmVPLookUp do
    if tblVrstePrometa.Locate('VRSTA_PROMETA_ID',Vrsta,[]) then
      begin
        Stev := Trim(tblVrstePrometa.FieldByName('OPOMBA').AsString);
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
