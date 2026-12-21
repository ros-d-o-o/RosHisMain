unit DataOsebjeLookUp;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  wwidlg, Provider, BdeProv, Db, DBClient, wwclient, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmOsebjeLookUp = class(TDataModule)
    tblOsebje: TwwClientDataSet;
    ProviderOsebje: TProvider;
    sqlOsebje: TFDQuery;
    IsciOsebje: TwwLookupDialog;
    procedure dmOsebjeLookUpCreate(Sender: TObject);
    procedure ProviderOsebjeGetData(DataSet: TClientDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmOsebjeLookUp: TdmOsebjeLookUp;

implementation

{$R *.DFM}

procedure TdmOsebjeLookUp.dmOsebjeLookUpCreate(Sender: TObject);
begin
  sqlOsebje.Open;
  tblOsebje.Active:=True;
  sqlOsebje.Close;
end;

procedure TdmOsebjeLookUp.ProviderOsebjeGetData(DataSet: TClientDataSet);
begin
//  if not sqlOsebje.Active then sqlOsebje.Open;
end;

end.
