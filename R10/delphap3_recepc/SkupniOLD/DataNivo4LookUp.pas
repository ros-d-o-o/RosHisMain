unit DataNivo4LookUp;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  wwidlg, DBClient, Db, Provider, BdeProv, wwclient, Wwdatsrc, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmNivo4LookUp = class(TDataModule)
    ProviderNivo4: TProvider;
    sqlNivo4: TFDQuery;
    IsciNivo4: TwwLookupDialog;
    tblNivo4: TwwClientDataSet;
    tblNivo4NAZIV: TStringField;
    tblNivo4NIVO4_ID: TFloatField;
    tblNivo4PLU_CODE: TFloatField;
    tblNivo4ENOTA_MERE_ID: TFloatField;
    tblNivo4SIFRA_RECEPTURE: TFloatField;
    tblNivo4NAZIV_ZA_RAC: TStringField;
    tblNivo4PRIBITEK: TFloatField;
    tblNivo4TARIFA_ID: TFloatField;
    tblNivo4NIVO1_ID: TFloatField;
    tblNivo4NIVO2_ID: TFloatField;
    tblNivo4NIVO3_ID: TFloatField;
    procedure dmNivo4LookUpCreate(Sender: TObject);
    procedure IsciNivo4UserButton1Click(Sender: TObject;
      LookupTable: TDataSet);
    procedure IsciNivo4UserButton2Click(Sender: TObject;
      LookupTable: TDataSet);
    procedure IsciNivo4InitDialog(Dialog: TwwLookupDlg);
  private
    { Private declarations }
    FNivo4Update : Boolean;
  public
    { Public declarations }
    function SifraRecepture(Sifra:Integer):Integer;
    function Postavi(Sifra:Integer):Boolean;
    Procedure Obnovi;
    Property Nivo4Update: Boolean Read Fnivo4Update write Fnivo4Update;
    Procedure PostaviZaCenik; // za izbor iz cenika nivo1 >1 and < 6
    Procedure PostaviVse; // za vse nivo4
  end;

var
  dmNivo4LookUp: TdmNivo4LookUp;

implementation

uses
  Globals;

{$R *.DFM}

procedure TdmNivo4LookUp.dmNivo4LookUpCreate(Sender: TObject);
begin
  if not tblNivo4.Active then
     tblNivo4.Active:=True;
{  sqlNivo4.SQL.Clear;
  if GastroLista then
     st:='SELECT NAZIV, NIVO4_ID, PLU_CODE, ENOTA_MERE_ID, SIFRA_RECEPTURE, NAZIV_ZA_RAC, PRIBITEK, TARIFA_ID FROM NIVO4 '+
         'WHERE (NIVO1_ID > 1 AND NIVO1_ID<6) '+
         'ORDER BY NAZIV'
  else
     st:='SELECT NAZIV, NIVO4_ID, PLU_CODE, ENOTA_MERE_ID, SIFRA_RECEPTURE, NAZIV_ZA_RAC, PRIBITEK, TARIFA_ID FROM NIVO4 '+
         'ORDER BY NAZIV';
  sqlNivo4.SQL.Add(st);
  sqlNivo4.Open;
  tblNivo4.Active:=True;
  sqlNivo4.Close;
}
end;

Procedure TdmNivo4LookUp.PostaviZaCenik;
Begin
if GastroDaNe then Begin
  if not tblNivo4.Filtered then Begin
     tblNivo4.Filter:='NIVO1_ID>1 AND NIVO1_ID<6';
     tblNivo4.Filtered:=True;
  end;
end;
end;

Procedure TdmNivo4LookUp.PostaviVse;
Begin
if tblNivo4.Filtered then Begin
  tblNivo4.Filtered:=False;
end;
end;

procedure TdmNivo4LookUp.IsciNivo4UserButton1Click(Sender: TObject;
  LookupTable: TDataSet);
begin
  with (Sender as TwwLookupDlg) do Begin
    wwKeyCombo1.PrimaryKeyName:='PLU';
    wwIncrementalSearch1.SearchField:='PLU';
    wwIncrementalSearch1.SetFocus;
  END;
end;

procedure TdmNivo4LookUp.IsciNivo4UserButton2Click(Sender: TObject;
  LookupTable: TDataSet);
begin
  with (Sender as TwwLookupDlg) do Begin
//    wwKeyCombo1.PrimaryKeyName:='NAZIV';
//    wwIncrementalSearch1.SearchField:='NAZIV';
    wwKeyCombo1.PrimaryKeyName:='NIVO4_ID';
    wwIncrementalSearch1.SearchField:='NIVO4_ID';
    wwIncrementalSearch1.SetFocus;
  END;
end;

function TdmNivo4LookUp.SifraRecepture(Sifra:Integer):Integer;
begin
  if tblNivo4.Locate('NIVO4_ID',Sifra,[]) then
    Result := tblNivo4.FieldByName('SIFRA_RECEPTURE').AsInteger
  else
    Result := 0;
end;

Procedure TdmNivo4LookUp.Obnovi;
Begin
//   if Nivo4Update then
      tblNivo4.Refresh;
//   Nivo4Update:=False;
End;

function TdmNivo4LookUp.Postavi(Sifra:Integer):Boolean;
begin
  Result := tblNivo4.Locate('NIVO4_ID',Sifra,[]);
end;

procedure TdmNivo4LookUp.IsciNivo4InitDialog(Dialog: TwwLookupDlg);
begin
  Dialog.wwDBGrid1.Font.Size:=10;
  Dialog.wwDBGrid1.TitleFont.Size:=10;
  Dialog.wwIncrementalSearch1.ShowMatchText:=True;
  Dialog.wwIncrementalSearch1.Font.Size:=10;
  Dialog.SearchCharacterLabel.Font.Size:=10;
  Dialog.SearchCharacterLabel.Caption:='Izbor Nivo 4';
end;

end.
