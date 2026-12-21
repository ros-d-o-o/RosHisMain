unit DataDQInverti;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Grids, mxDB, mxstore, Db, mxtables, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmDQInverti = class(TDataModule)
    dsDInverti: TDecisionSource;
    tblInverti: TFDTable;
    dqInvertiLezisca: TDecisionQuery;
    dcInvertiLezisca: TDecisionCube;
    dqInvertiLeto: TDecisionQuery;
    dcInvertiLeto: TDecisionCube;
    dsDInvertiLeto: TDecisionSource;
    dqInvertiTip: TDecisionQuery;
    dcInvertiTip: TDecisionCube;
    dsInvertiTip: TDecisionSource;
    sqlInvertiTip: TFDQuery;
    dsInveriTip: TDataSource;
    sqlInvertiTipDATUM: TDateTimeField;
    sqlInvertiTipREZERVIRANO: TFloatField;
    sqlInvertiTipZASEDENO: TFloatField;
    sqlInvertiTipPOTRJENO: TFloatField;
    sqlInvertiTipZASEDPOT: TFloatField;
    sqlInvertiTipZASREZPOT: TFloatField;
    sqlInvertiTipKAPACITETA: TFloatField;
    sqlInvertiTipPROSTO: TFloatField;
    procedure dsDInvertiLayoutChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmDQInverti: TdmDQInverti;

implementation

uses
  Global_params, FormZpoTipih;

{$R *.DFM}





procedure TdmDQInverti.dsDInvertiLayoutChange(Sender: TObject);
begin
  TStringGrid(FrmZpoTipih.grdZpoTipih).ColWidths[0] := 90;
end;

end.
