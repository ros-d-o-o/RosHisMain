unit DataReceptLookUp;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DBClient, wwclient, Provider, BdeProv, Db, wwidlg, Wwtable, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmReceptLookUp = class(TDataModule)
    sqlRecepture: TFDQuery;
    ProviderRecepture: TProvider;
    tblRecepture: TwwClientDataSet;
    procedure dmReceptLookUpCreate(Sender: TObject);
    procedure ProviderReceptureGetData(DataSet: TClientDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmReceptLookUp: TdmReceptLookUp;

implementation

{$R *.DFM}

procedure TdmReceptLookUp.dmReceptLookUpCreate(Sender: TObject);
begin
   sqlRecepture.Open;
//   tblRecepture.IndexFieldName:='RECEPTURA_ID';
   tblRecepture.Active:=True;
   sqlRecepture.Close;

end;

procedure TdmReceptLookUp.ProviderReceptureGetData(
  DataSet: TClientDataSet);
begin
if not sqlRecepture.Active then sqlRecepture.Open;
end;

end.
