unit UnitAccountpas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, htmlcomp, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TAccountForm = class(TForm)
    Panel1: TPanel;
    Button1: TButton;
    Button2: TButton;
    HtPanel1: THtPanel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  AccountForm: TAccountForm;

implementation

{$R *.dfm}

end.
