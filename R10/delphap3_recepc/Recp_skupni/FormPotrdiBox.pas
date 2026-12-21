unit FormPotrdiBox;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls;

type
  TfrmPotrdiBox = class(TForm)
    lblSporocilo: TLabel;
    btnNo: TBitBtn;
    Image1: TImage;
    btnYes: TBitBtn;
    CheckBox1: TCheckBox;
    btnOK: TBitBtn;
    CheckBox2: TCheckBox;
  private
    { Private declarations }
  public
    { Public declarations }
    function PotrdiIzbiro(ID : byte; Tekst : string; var Dodatno, Bazen : boolean) : boolean;
    procedure PotrdiOpozorilo(Tekst : string; Povdari : boolean);
  end;

var
  frmPotrdiBox: TfrmPotrdiBox;

implementation

uses Global_params;

{$R *.DFM}

function TfrmPotrdiBox.PotrdiIzbiro(ID : byte; Tekst : string; var Dodatno, Bazen : boolean) : boolean;
begin
  Result := false;
  frmPotrdiBox.Width := 390;
  CheckBox1.Visible := true;
  CheckBox1.Checked := false;
  CheckBox2.Visible := ID = 2;
  CheckBox2.Checked := true;
  btnYes.Visible := true;
  btnNo.Visible := true;
  btnOK.Visible := false;
  lblSporocilo.Font.Color := clWindowText;

  ActiveControl := btnYes;
  lblSporocilo.Caption := Tekst;

  Result := ShowModal = mrYes;

  Dodatno := CheckBox1.Checked;
  Bazen := CheckBox2.Checked;
end;

procedure TfrmPotrdiBox.PotrdiOpozorilo(Tekst : string; Povdari : boolean);
begin
  frmPotrdiBox.Width := 390;
  CheckBox1.Visible := false;
  CheckBox1.Checked := false;
  CheckBox2.Visible := false;
  CheckBox2.Checked := false;
  btnYes.Visible := false;
  btnNo.Visible := false;
  btnOK.Visible := true;
  lblSporocilo.Font.Color := clWindowText;

  ActiveControl := btnOK;
  lblSporocilo.Caption := Tekst;
  if lblSporocilo.Width + 100 > frmPotrdiBox.Width then
    frmPotrdiBox.Width := lblSporocilo.Width + 100;
  if Povdari then
    lblSporocilo.Font.Color := clRed;

  ShowModal;
end;

end.
