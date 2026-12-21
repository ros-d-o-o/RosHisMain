unit DataProvizijeLookUp;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Provider, BdeProv, Db, DBClient, wwclient, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

const
  PROSTA_PROVIZIJA = 77;

type
  TdmProvizijeLookUp = class(TDataModule)
    tblProvizije: TwwClientDataSet;
    ProviderProvizije: TProvider;
    sqlProvizije: TFDQuery;
    procedure dmProvizijeLookUpCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function VrniPodatkeProvizije(Popust:Integer;var Odstotek,Znesek:Double):Boolean;
    function ProcentProvizijeIzSifre(Popust:Integer):Double;
  end;

var
  dmProvizijeLookUp: TdmProvizijeLookUp;

implementation

{$R *.DFM}

procedure TdmProvizijeLookUp.dmProvizijeLookUpCreate(Sender: TObject);
begin
  sqlProvizije.Open;
  tblProvizije.Active:=True;
  sqlProvizije.Close;
end;

function TdmProvizijeLookUp.VrniPodatkeProvizije(Popust:Integer;var Odstotek,Znesek:Double):Boolean;
begin
  with dmProvizijeLookUp do
    begin
      Result := tblProvizije.Locate('PROVIZIJA_ID',Popust,[]);
      if Result then
        begin
          Odstotek := tblProvizije.FieldByName('ODSTOTEK').AsFloat;
          Znesek := tblProvizije.FieldByName('ZNESEK').AsFloat;
        end
      else
        begin
          Odstotek := 0;
          Znesek := 0;
        end;
    end;
end;

function TdmProvizijeLookUp.ProcentProvizijeIzSifre(Popust:Integer):Double;
begin
  with dmProvizijeLookUp do
    if tblProvizije.Locate('PROVIZIJA_ID',Popust,[]) then
      Result := tblProvizije.FieldByName('ODSTOTEK').AsFloat
    else
      Result := 0;
end;


end.
