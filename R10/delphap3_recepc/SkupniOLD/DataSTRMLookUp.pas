unit DataSTRMLookUp;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Provider, BdeProv, Db, DBClient, wwclient, Wwdatsrc, wwidlg, wwDialog, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmSTRMLookUp = class(TDataModule)
    tblSTRM: TwwClientDataSet;
    ProviderSTRM: TProvider;
    sqlSTRM: TFDQuery;
    dsSTRM: TwwDataSource;
    IsciSTRM: TwwLookupDialog;
    procedure dmSTRMLookUpCreate(Sender: TObject);
    procedure IsciSTRMUserButton1Click(Sender: TObject;
      LookupTable: TDataSet);
    procedure IsciSTRMUserButton2Click(Sender: TObject;
      LookupTable: TDataSet);
    procedure IsciSTRMInitDialog(Dialog: TwwLookupDlg);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmSTRMLookUp: TdmSTRMLookUp;

implementation

{$R *.DFM}

procedure TdmSTRMLookUp.dmSTRMLookUpCreate(Sender: TObject);
begin
  if not tblSTRM.Active then tblSTRM.Active:=True; 
end;

procedure TdmSTRMLookUp.IsciSTRMUserButton1Click(Sender: TObject;
  LookupTable: TDataSet);
begin
  with (Sender as TwwLookupDlg) do Begin
    wwKeyCombo1.PrimaryKeyName:='STR_MESTO_ID';
    wwIncrementalSearch1.SearchField:='STR_MESTO_ID';
    wwIncrementalSearch1.SetFocus;
  END;

end;

procedure TdmSTRMLookUp.IsciSTRMUserButton2Click(Sender: TObject;
  LookupTable: TDataSet);
begin
  with (Sender as TwwLookupDlg) do Begin
    wwKeyCombo1.PrimaryKeyName:='NAZIV';
    wwIncrementalSearch1.SearchField:='NAZIV';
    wwIncrementalSearch1.SetFocus;
  END;

end;

procedure TdmSTRMLookUp.IsciSTRMInitDialog(Dialog: TwwLookupDlg);
begin
  Dialog.wwDBGrid1.Font.Size:=10;
  Dialog.wwDBGrid1.TitleFont.Size:=10;
  Dialog.wwIncrementalSearch1.ShowMatchText:=True;
  Dialog.wwIncrementalSearch1.Font.Size:=10;
  Dialog.SearchCharacterLabel.Font.Size:=10;
  Dialog.SearchCharacterLabel.Caption:='Izbor Stroškovnega mesta';

end;

end.
