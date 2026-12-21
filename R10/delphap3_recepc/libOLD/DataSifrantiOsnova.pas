unit DataSifrantiOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DataOsnova, DB;

type
  TdmSifrantiOsnova = class(TdmOsnova)
    procedure dmOsnovaCreate(Sender: TObject);
  private
    { Private declarations }
    FImePoljaSifre : string;
    FImePoljaOpisa : string;
    FOldOnNewRecord : TDataSetNotifyEvent;
    procedure tblNewRecord(DataSet: TDataSet);
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
    function  NovaSifra:Integer;virtual;
    function  NazivSifre(Sifra:Integer):string;virtual;

    property  ImePoljaSifre : string read FImePoljaSifre write FImePoljaSifre;
    property  ImePoljaOpisa : string read FImePoljaOpisa write FImePoljaOpisa;
  end;

implementation

{$R *.DFM}

procedure TdmSifrantiOsnova.tblNewRecord(DataSet: TDataSet);
begin
  inherited;
  FTabela[FImePoljaSifre] := NovaSifra;
  if Assigned(FOldOnNewRecord) then
    FOldOnNewRecord(DataSet);
end;

procedure TdmSifrantiOsnova.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
begin
  Seznam.Add('Šifra='+ImePoljaSifre);
  Seznam.Add('Naziv='+ImePoljaOpisa);
end;

function TdmSifrantiOsnova.NovaSifra:Integer;
begin
  Result := DolociNovoSifro(FImePoljaSifre,1);
end;

procedure TdmSifrantiOsnova.dmOsnovaCreate(Sender: TObject);
begin
  inherited;
  FOldOnNewRecord := FTabela.OnNewRecord;
  FTabela.OnNewRecord := tblNewRecord;
  FImePoljaSifre := FTabela.Fields[0].FieldName;
  FImePoljaOpisa := FTabela.Fields[1].FieldName;
end;

function TdmSifrantiOsnova.NazivSifre(Sifra:Integer):string;
begin
  Result := LocateString(ImePoljaSifre,ImePoljaOpisa,Sifra,'???');
end;

end.
