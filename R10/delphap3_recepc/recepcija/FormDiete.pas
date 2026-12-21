unit FormDiete;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, Buttons, Db, Grids, DBGrids, ComCtrls, ExtCtrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmDiete = class(TForm)
    pllGlava: TPanel;
    pnlGumbi: TPanel;
    StatusBar1: TStatusBar;
    DBGrid1: TDBGrid;
    sqlDiete: TFDQuery;
    dsDiete: TDataSource;
    sqlDieteDIETA_ID: TFloatField;
    sqlDieteNAZIV: TStringField;
    BitBtn1: TBitBtn;
    procedure sqlDieteAfterPost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure Prikaz;
  end;

var
  frmDiete: TfrmDiete;

implementation

{$R *.DFM}

procedure TfrmDiete.Prikaz;
begin
  sqlDiete.Close;
  sqlDiete.Open;

  ShowModal;

end;

procedure TfrmDiete.sqlDieteAfterPost(DataSet: TDataSet);
var
  ID : integer;
begin
  ID := sqlDieteDIETA_ID.AsInteger;
  sqlDiete.Close;
  sqlDiete.Open;
  sqlDiete.Locate('DIETA_ID',ID,[]);
end;

end.
