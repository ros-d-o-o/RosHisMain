unit FormPrevodiMemo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls, ExtCtrls;

type
  TfrmPrevodiMemo = class(TForm)
    StatusBar1: TStatusBar;
    Panel2: TPanel;
    btnOk: TBitBtn;
    btnCancel: TBitBtn;
    Memo1: TMemo;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPrevodiMemo: TfrmPrevodiMemo;

implementation

{$R *.DFM}

end.
