unit UnitAccount;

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
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  AccountForm: TAccountForm;

implementation

{$R *.dfm}

procedure TAccountForm.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if ModalResult = mrOk then
  begin
    if not HtPanel1.Doc.FormValid then
    begin
      HtNotifyWarning('Please fill all required fields');
      CanClose := false
    end else
      CanClose := true;
  end else
    CanClose := true;
end;

end.
