unit DataEMLookUp;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DBClient, wwclient, Provider, BdeProv, Db, wwidlg, Wwdatsrc, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;


type
  TdmEMLookUp = class(TDataModule)
    IsciEM: TwwLookupDialog;
    sqlEM: TFDQuery;
    ProviderEM: TProvider;
    tblEM: TwwClientDataSet;
    dsEM: TwwDataSource;
    procedure IsciEMUserButton1Click(Sender: TObject;
      LookupTable: TDataSet);
    procedure IsciEMUserButton2Click(Sender: TObject;
      LookupTable: TDataSet);
    procedure ProviderEMGetData(DataSet: TClientDataSet);
    procedure dmEMLookUpCreate(Sender: TObject);
    procedure IsciEMInitDialog(Dialog: TwwLookupDlg);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmEMLookUp: TdmEMLookUp;

implementation

{$R *.DFM}

procedure TdmEMLookUp.IsciEMUserButton1Click(Sender: TObject;
  LookupTable: TDataSet);
begin
  with (Sender as TwwLookupDlg) do Begin
    wwKeyCombo1.PrimaryKeyName:='OZNAKA';
    wwIncrementalSearch1.SearchField:='OZNAKA';
    wwIncrementalSearch1.SetFocus;
  END;

end;

procedure TdmEMLookUp.IsciEMUserButton2Click(Sender: TObject;
  LookupTable: TDataSet);
begin
  with (Sender as TwwLookupDlg) do Begin
    wwKeyCombo1.PrimaryKeyName:='NAZIV';
    wwIncrementalSearch1.SearchField:='NAZIV';
    wwIncrementalSearch1.SetFocus;
  END;


end;

procedure TdmEMLookUp.ProviderEMGetData(DataSet: TClientDataSet);
begin
//  if not sqlEM.Active then sqlEM.Open;
end;

procedure TdmEMLookUp.dmEMLookUpCreate(Sender: TObject);
begin
  if not tblEM.Active then tblEM.Active:=True;
end;

procedure TdmEMLookUp.IsciEMInitDialog(Dialog: TwwLookupDlg);
begin
  Dialog.wwDBGrid1.Font.Size:=10;
  Dialog.wwIncrementalSearch1.ShowMatchText:=True;
end;

end.
