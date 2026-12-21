unit DataVrstePrometa;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataVrstePrometaOsnova, DB, Wwtable, Wwdatsrc;

type
  TdmVrstePrometa = class(TdmVrstePrometaOsnova)
    dsVrstePrometa: TwwDataSource;
    procedure tblVrstePrometaNewRecord(DataSet: TDataSet);
    procedure dmOsnovaCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
  end;

var
  dmVrstePrometa: TdmVrstePrometa;

implementation

uses
  AppGlob;

{$R *.DFM}

procedure TdmVrstePrometa.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov (npr. 'Sifra','Naziv') }
begin
  Seznam.Add('Šifra=VRSTA_PROMETA_ID');
  Seznam.Add('Naziv=NAZIV');
end;

procedure TdmVrstePrometa.tblVrstePrometaNewRecord(DataSet: TDataSet);
begin
  inherited;
//  tblVrstePrometaSKUPINA_PROMETA_ID.AsInteger := SkupinaPrometa; {iz globals}
end;

procedure TdmVrstePrometa.dmOsnovaCreate(Sender: TObject);
begin
  inherited;
//  TekociPrikaz := 4;
//  OsnovnaTabela.IndexFieldNames:='SKUPINA_PROMETA_ID;VRSTA_PROMETA_ID';
//  OsnovnaTabela.SetRange([TekociPrikaz],[TekociPrikaz]);
end;

initialization
  RegisterClass(TdmVrstePrometa);
end.
