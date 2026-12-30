unit uMain;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, htscriptdebug, htremotedebug, htscriptparse, htfontawesome;

type
  TForm42 = class(TForm)
    HostEdit: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    PortEdit: TEdit;
    CheckBox1: TCheckBox;
    Button1: TButton;
    PassEdit: TEdit;
    Label3: TLabel;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form42: TForm42;

implementation

{$R *.dfm}

procedure TForm42.Button1Click(Sender: TObject);
var Debugger: THtRemoteDebugClient;
    DebuggerForm: TForm;
begin
  Debugger := THtRemoteDebugClient.Create(nil);
  try
    Debugger.Connect(HostEdit.Text, StrToInt(PortEdit.Text), PassEdit.Text);
    if CheckBox1.Checked then
      Debugger.CatchAll := true;

    DebuggerForm := CreateScriptDebuggerForm(Debugger);
    try
      DebuggerForm.ShowModal;
    finally
      DebuggerForm.Free;
      Debugger := nil
    end;
  finally
    Debugger.Free
  end;

end;

end.
