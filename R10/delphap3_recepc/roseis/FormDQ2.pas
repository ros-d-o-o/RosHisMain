unit FormDQ2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Buttons, ExtCtrls, mxpivsrc, Grids, mxgrid;

type
  TfrmHotel2 = class(TForm)
    grd: TDecisionGrid;
    DPivot: TDecisionPivot;
    Panel1: TPanel;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmHotel2: TfrmHotel2;

implementation

uses DataDQ;

{$R *.DFM}


procedure TfrmHotel2.FormShow(Sender: TObject);
begin
DMDQ.DQ2.close;
DMDQ.DQ2.open;
Dpivot.decisionsource:=dmdq.ds2;
grd.decisionsource:=dmDQ.ds2;

end;

end.
