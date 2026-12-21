unit DataPartnerjiLookUp;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  wwidlg, Provider, BdeProv, Db, DBClient, wwclient, Wwdatsrc, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmPartnerjiLookUp = class(TDataModule)
    tblPartnerji: TwwClientDataSet;
    ProviderPartnerji: TProvider;
    sqlPartnerji: TFDQuery;
    IsciPartner: TwwLookupDialog;
    dsPartnerji: TwwDataSource;
    procedure IsciPartnerUserButton1Click(Sender: TObject;
      LookupTable: TDataSet);
    procedure IsciPartnerUserButton2Click(Sender: TObject;
      LookupTable: TDataSet);
    procedure dmPartnerjiLookUpCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function ProcentProvizijePartnerja(Partner:Integer):Double;
    function PartnerObstaja(Partner:Integer):Boolean;
    function NazivPartnerja(Partner:Integer):string;

  end;

var
  dmPartnerjiLookUp: TdmPartnerjiLookUp;

implementation

{$R *.DFM}

procedure TdmPartnerjiLookUp.IsciPartnerUserButton1Click(Sender: TObject;
  LookupTable: TDataSet);
begin
  with (Sender as TwwLookupDlg) do Begin
//    wwKeyCombo1.PrimaryKeyName:='NAZIV';
//    wwIncrementalSearch1.SearchField:='NAZIV';
    wwKeyCombo1.PrimaryKeyName:='PARTNER_ID';
    wwIncrementalSearch1.SearchField:='PARTNER_ID';
    wwIncrementalSearch1.SetFocus;
  END;

end;

procedure TdmPartnerjiLookUp.IsciPartnerUserButton2Click(Sender: TObject;
  LookupTable: TDataSet);
begin
  with (Sender as TwwLookupDlg) do Begin
    wwKeyCombo1.PrimaryKeyName:='DAVCNASTEVILKA';
    wwIncrementalSearch1.SearchField:='DAVCNASTEVILKA';
    wwIncrementalSearch1.SetFocus;
  END;

end;

procedure TdmPartnerjiLookUp.dmPartnerjiLookUpCreate(Sender: TObject);
begin
  sqlPartnerji.Open;
  tblPartnerji.Active:=True;
  sqlPartnerji.Close;
end;

function TdmPartnerjiLookUp.PartnerObstaja(Partner:Integer):Boolean;
begin
  with dmPartnerjiLookUp do
    Result := tblPartnerji.Locate('PARTNER_ID',Partner,[]);
end;

function TdmPartnerjiLookUp.ProcentProvizijePartnerja(Partner:Integer):Double;
begin
  if PartnerObstaja(Partner) then
    Result := dmPartnerjiLookUp.tblPartnerji.FieldByName('PROVIZIJA').AsFloat
  else
    Result := 0;
end;

function TdmPartnerjiLookUp.NazivPartnerja(Partner:Integer):string;
begin
  if (Partner>0) and PartnerObstaja(Partner) then
    Result := dmPartnerjiLookUp.tblPartnerji.FieldByName('NAZIV').AsString
  else
    Result := '';

end;


end.
