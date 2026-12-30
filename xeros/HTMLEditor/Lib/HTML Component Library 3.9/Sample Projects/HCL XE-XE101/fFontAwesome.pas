unit fFontAwesome;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, htmldraw, Vcl.ExtCtrls,
  htmlcomp, htfontawesome;

type
  TFontAwesomeFrame = class(TFrame)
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

  RegisterDemoFrame(TFontAwesomeFrame, 'Font', 4);

end.
