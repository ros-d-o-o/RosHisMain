unit DataNivo123LookUp;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Provider, BdeProv, Db, DBClient, wwclient, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmNivo123LookUp = class(TDataModule)
    sqlNivo3: TFDQuery;
    ProviderNivo3: TProvider;
    ProviderNivo2: TProvider;
    ProviderNivo1: TProvider;
    sqlNivo2: TFDQuery;
    sqlNivo1: TFDQuery;
    tblNivo2: TwwClientDataSet;
    tblNivo3: TwwClientDataSet;
    tblNivo1: TwwClientDataSet;
    procedure dmNivo123LookUpCreate(Sender: TObject);
    procedure ProviderNivo3GetData(DataSet: TClientDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmNivo123LookUp: TdmNivo123LookUp;

implementation

{$R *.DFM}

procedure TdmNivo123LookUp.dmNivo123LookUpCreate(Sender: TObject);
begin
  if not tblNivo3.Active then tblNivo3.Active:=True;
  if not tblNivo2.Active then tblNivo2.Active:=True;
  if not tblNivo1.Active then tblNivo1.Active:=True;
end;

procedure TdmNivo123LookUp.ProviderNivo3GetData(DataSet: TClientDataSet);
begin
 if not sqlNivo3.Active then sqlNivo3.Open;
end;

end.
