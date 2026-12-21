unit FormListaRezAvans;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  DBClient, Grids, DBGrids, StdCtrls, Buttons, ExtCtrls, Provider, BdeProv, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmListaRezAvans = class(TForm)
    Panel2: TPanel;
    BitBtn2: TBitBtn;
    BitBtn1: TBitBtn;
    DBGrid1: TDBGrid;
    cdsListaRez: TClientDataSet;
    dsListaRez: TDataSource;
    Query1: TFDQuery;
    Query1REZERVACIJA_ID: TFloatField;
    Query1OSEBA: TStringField;
    Query1PARTNER_ID: TFloatField;
    Query1PARTNER: TStringField;
    cdsListaRezREZERVACIJA_ID: TFloatField;
    cdsListaRezOSEBA: TStringField;
    cdsListaRezPARTNER_ID: TFloatField;
    cdsListaRezPARTNER: TStringField;
    Query1VREDNOST: TFloatField;
    Query1NETO_VREDNOST: TFloatField;
    cdsListaRezVREDNOST: TFloatField;
    cdsListaRezNETO_VREDNOST: TFloatField;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmListaRezAvans: TfrmListaRezAvans;

implementation

{$R *.DFM}

procedure TfrmListaRezAvans.FormShow(Sender: TObject);
begin
  cdsListaRez.Open;
end;

end.
