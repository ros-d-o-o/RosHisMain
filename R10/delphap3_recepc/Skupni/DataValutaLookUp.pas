unit DataValutaLookUp;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DBClient, Db, Provider, BdeProv, wwidlg, wwclient, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmValuteLookUp = class(TDataModule)
    sqlValute: TFDQuery;
    ProviderValute: TProvider;
    IsciValuta: TwwLookupDialog;
    tblValute: TwwClientDataSet;
    procedure dmValuteLookUpCreate(Sender: TObject);
    procedure IsciValutaUserButton1Click(Sender: TObject;
      LookupTable: TDataSet);
    procedure ProviderValuteGetData(DataSet: TClientDataSet);
    procedure IsciValutaUserButton2Click(Sender: TObject;
      LookupTable: TDataSet);
    procedure IsciValutaInitDialog(Dialog: TwwLookupDlg);
  private
    { Private declarations }
  public
    { Public declarations }
    function ImeValute(Valuta:Integer):string;
    function ValutaObstaja(Valuta:Integer):Boolean;
    function NazivValute(Valuta:Integer):string;

  end;

var
  dmValuteLookUp: TdmValuteLookUp;

implementation

{$R *.DFM}

procedure TdmValuteLookUp.dmValuteLookUpCreate(Sender: TObject);
begin
  if not tblValute.Active then tblValute.Active:=True; 
end;

procedure TdmValuteLookUp.IsciValutaUserButton1Click(Sender: TObject;
  LookupTable: TDataSet);
begin
  with (Sender as TwwLookupDlg) do Begin
    wwKeyCombo1.PrimaryKeyName:='OZNAKA';
    wwIncrementalSearch1.SearchField:='OZNAKA';
    wwIncrementalSearch1.SetFocus;
  END;

end;

procedure TdmValuteLookUp.ProviderValuteGetData(DataSet: TClientDataSet);
begin
//  if not sqlValute.Active then sqlValute.Open;
end;

procedure TdmValuteLookUp.IsciValutaUserButton2Click(Sender: TObject;
  LookupTable: TDataSet);
begin
  with (Sender as TwwLookupDlg) do Begin
    wwKeyCombo1.PrimaryKeyName:='NAZIV';
    wwIncrementalSearch1.SearchField:='NAZIV';
    wwIncrementalSearch1.SetFocus;
  END;

end;

function TdmValuteLookUp.ImeValute(Valuta:Integer):string;
begin
  if dmValuteLookUp.tblValute.Locate('VALUTA_ID',Valuta,[]) then
    begin
      if dmValuteLookUp.tblValute['OZNAKA']<>Null then
        Result := dmValuteLookUp.tblValute['OZNAKA']
      else
        Result := '';
    end
  else
    Result := '?';
end;

function TdmValuteLookUp.ValutaObstaja(Valuta:Integer):Boolean;
begin
  with dmValuteLookUp do
    Result := tblValute.Locate('Valuta_id',Valuta,[]);
end;

function TdmValuteLookUp.NazivValute(Valuta:Integer):string;
begin
  if (Valuta>0) and ValutaObstaja(Valuta) then
    Result := dmValuteLookUp.tblValute.FieldByName('NAZIV').AsString
  else
    Result := '';
end;


procedure TdmValuteLookUp.IsciValutaInitDialog(Dialog: TwwLookupDlg);
begin
  Dialog.wwDBGrid1.Font.Size:=10;
  Dialog.wwIncrementalSearch1.ShowMatchText:=True;
  Dialog.wwIncrementalSearch1.Font.Size:=10;
  Dialog.SearchCharacterLabel.Font.Size:=10;
  Dialog.wwDBGrid1.TitleFont.Size:=10;
end;

end.
