unit DataDQInverti;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  mxDB, mxstore, Db, mxtables, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmDQInverti = class(TDataModule)
    dsDInverti: TDecisionSource;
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
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmDQInverti: TdmDQInverti;

implementation

{$R *.DFM}


end.
