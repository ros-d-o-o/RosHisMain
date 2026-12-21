unit FormDQ3graph;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, mxgrid, mxpivsrc, Buttons, ExtCtrls, TeeProcs, TeEngine, Chart,
  mxgraph, Series;

type
  TfrmHotel3 = class(TForm)
    Panel1: TPanel;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    DPivot: TDecisionPivot;
    grd: TDecisionGrid;
    DecisionGraph1: TDecisionGraph;
    Series6: TBarSeries;
    Series7: TBarSeries;
    Series1: TBarSeries;
    Series3: TBarSeries;
    Series4: TBarSeries;
    Series5: TBarSeries;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmHotel3: TfrmHotel3;

implementation

uses DataDQ;

{$R *.DFM}


procedure TfrmHotel3.FormShow(Sender: TObject);
begin
DMDQ.DQ2.close;
DMDQ.DQ2.open;
Dpivot.decisionsource:=dmdq.ds2;
grd.decisionsource:=dmDQ.ds2;

end;

end.
