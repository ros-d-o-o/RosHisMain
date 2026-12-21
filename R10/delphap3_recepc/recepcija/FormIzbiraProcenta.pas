unit FormIzbiraProcenta;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Buttons, ExtCtrls;

type
  TfrmIzbiraProcenta = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    edSprememba: TEdit;
    Label1: TLabel;
    udProcent: TUpDown;
  private
    { Private declarations }
  public
    { Public declarations }
    function IzbiraProcenta(var Procent:Integer):Boolean;
  end;

var
  frmIzbiraProcenta: TfrmIzbiraProcenta;

implementation

{$R *.DFM}

function TfrmIzbiraProcenta.IzbiraProcenta(var Procent:Integer):Boolean;
begin
  udProcent.Position := 0;
  Result := ShowModal=mrOK;
  Procent := udProcent.Position;
end;

end.
