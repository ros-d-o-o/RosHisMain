unit fSVGFrame;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes,
  Graphics, Controls, Forms, Dialogs, ExtCtrls, htmlcomp, htsvg;

type
  TSVGFrame = class(TFrame)
    StartPanel: THtPanel;
    HtPanel1: THtPanel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

{$R *.dfm}

uses unitMain;

initialization

  RegisterDemoFrame(TSVGFrame, 'SVG Map', 6);


end.
