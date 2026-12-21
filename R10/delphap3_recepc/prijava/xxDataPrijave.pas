unit DataPrijave;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataPrijaveOsnova, Db, Wwdatsrc, Wwtable, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmPrijave = class(TdmPrijaveOsnova)
    dsPrijave: TwwDataSource;
    sqlDokument: TFDQuery;
    sqlDokumentTIP_PLACILO_ID: TFloatField;
    sqlDokumentTIP_PLACILO: TStringField;
    dsDokument: TDataSource;
    procedure dmOsnovaCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmPrijave: TdmPrijave;

implementation

uses
  Global_params;

{$R *.DFM}

procedure TdmPrijave.dmOsnovaCreate(Sender: TObject);
begin
  inherited;
  if Prij_Dokument_prm then
    sqlDokument.Open;
end;

end.
