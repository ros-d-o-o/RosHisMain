unit FormGlavni;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls;

type
  TfrmGlavni = class(TForm)
    Button1: TButton;
    Button2: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmGlavni: TfrmGlavni;

implementation

uses FormRezervacija, FormInverti;

{$R *.DFM}

procedure TfrmGlavni.Button1Click(Sender: TObject);
begin
  frmRezervacije.ShowModal;
end;

procedure TfrmGlavni.Button2Click(Sender: TObject);
begin
  frmInverti.ShowModal;
end;

end.
