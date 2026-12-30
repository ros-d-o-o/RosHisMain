unit udbselect;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, htmlcomp, htmldraw;

type
  TDBSelectForm = class(TForm)
    HtPanel1: THtPanel;
    procedure HtPanel1UrlClick(Sender: TElement);
  private
    { Private declarations }
  public
    DBtype: string;
  end;

var
  DBSelectForm: TDBSelectForm;

implementation

{$R *.dfm}

procedure TDBSelectForm.HtPanel1UrlClick(Sender: TElement);
begin
 DBType:=TElement(Sender).ID;
 Close;
end;

end.
