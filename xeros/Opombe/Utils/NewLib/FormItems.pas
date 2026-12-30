unit FormItems;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FormOsnova, Grids, DBGrids, StdCtrls, DBCtrls, Buttons, ExtCtrls,
  ComCtrls;

type
  TfrmItems = class(TfrmOsnova)
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmItems: TfrmItems;

implementation

{$R *.DFM}

procedure TfrmItems.SpeedButton1Click(Sender: TObject);
begin
  inherited;
  DataModule.TekociPrikaz := 1005;
end;

procedure TfrmItems.SpeedButton2Click(Sender: TObject);
begin
  inherited;
  DataModule.TekociPrikaz := Null;
end;

end.
