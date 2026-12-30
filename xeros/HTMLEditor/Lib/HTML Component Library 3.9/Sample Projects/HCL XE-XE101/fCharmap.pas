unit fCharmap;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes,
  Graphics, Controls, Forms, Dialogs, ExtCtrls, htmlcomp;

type
  TCharMapFrame = class(TFrame)
    HtPanel1: THtPanel;
    StartPanel: THtPanel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

{$R *.dfm}

uses unitMain;

initialization

  RegisterDemoFrame(TCharMapFrame, 'Char Map', 4);

end.
