unit fScriptsFrame;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes,
  Graphics, Controls, Forms, Dialogs, ImgList, ExtCtrls, htmlcomp, htdefscriptadapter;   //htmldraw

type
  TScriptsFrame = class(TFrame)
    StartPanel: THtPanel;
    ScriptPanel: THtPanel;
    macdock: TImageList;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

{$R *.dfm}

uses unitMain;

initialization

  RegisterDemoFrame(TScriptsFrame, 'Scripts', 10);


end.
