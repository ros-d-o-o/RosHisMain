unit FormHtmlEditorHtmlEdit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TfrmHtmlEdit = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    memHTML: TMemo;
    btCancel: TButton;
    btOK: TButton;
    procedure FormShow(Sender: TObject);
    procedure btOKClick(Sender: TObject);
    procedure memHTMLChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    htmlText: WideString;
  end;

var
  frmHtmlEdit: TfrmHtmlEdit;

implementation

{$R *.dfm}

uses FormHtmlEditor;

procedure TfrmHtmlEdit.btOKClick(Sender: TObject);
begin
  htmlText := memHTML.Text; // Lines;
end;

procedure TfrmHtmlEdit.FormShow(Sender: TObject);
begin
  memHTML.Text := htmlText;
  btOK.Enabled := False;
end;

procedure TfrmHtmlEdit.memHTMLChange(Sender: TObject);
begin
  btOK.Enabled := True;
end;

end.
