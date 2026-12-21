unit FormDQ4Graph;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, mxgrid, mxpivsrc, Buttons, ExtCtrls, TeEngine, Series, TeeProcs,
  Chart, mxgraph;

type
  TfrmHotel4 = class(TForm)
    Panel1: TPanel;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    DPivot: TDecisionPivot;
    grd: TDecisionGrid;
    DG1: TDecisionGraph;
    Series1: TBarSeries;
    Series2: TBarSeries;
    Series3: TBarSeries;
    btnROS: TSpeedButton;
    Series5: TBarSeries;
    Series6: TBarSeries;
    Series7: TBarSeries;
    Series8: TBarSeries;
    Series9: TBarSeries;
    Series10: TBarSeries;
    Series11: TBarSeries;
    Series12: TBarSeries;
    Series13: TBarSeries;
    Series14: TBarSeries;
    Series15: TBarSeries;
    Series16: TBarSeries;
    Series17: TBarSeries;
    Series18: TBarSeries;
    Series19: TBarSeries;
    Series20: TBarSeries;
    Series21: TBarSeries;
    Series22: TBarSeries;
    Series23: TBarSeries;
    Series24: TBarSeries;
    Series25: TBarSeries;
    Series26: TBarSeries;
    Series27: TBarSeries;
    Series28: TBarSeries;
    Series29: TBarSeries;
    Series30: TBarSeries;
    Series31: TBarSeries;
    Series32: TBarSeries;
    Series33: TBarSeries;
    Series34: TBarSeries;
    Series35: TBarSeries;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmHotel4: TfrmHotel4;

implementation

uses DataDQ;

{$R *.DFM}


procedure TfrmHotel4.FormShow(Sender: TObject);
begin
DMDQ.DQ3.close;
DMDQ.DQ3.open;
Dpivot.decisionsource:=dmdq.ds3;
grd.decisionsource:=dmDQ.ds3;
end;

end.
