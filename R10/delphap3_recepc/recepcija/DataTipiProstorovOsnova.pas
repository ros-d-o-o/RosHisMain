unit DataTipiProstorovOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmTipiProstorovOsnova = class(TDataModule)
    tblTipiProstorov: TFDTable;
    procedure dmTipiProstorovOsnovaCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmTipiProstorovOsnova: TdmTipiProstorovOsnova;

implementation

{$R *.DFM}

procedure TdmTipiProstorovOsnova.dmTipiProstorovOsnovaCreate(
  Sender: TObject);
begin
  tblTipiProstorov.Active := True;
end;

end.
