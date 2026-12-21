unit DialogRocnaAvtorizacijaEma;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls;

type
  TDlgRocnaAvtorizacijaEma = class(TForm)
    EdAvtCode: TEdit;
    Label1: TLabel;
    lblTelefon: TLabel;
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DlgRocnaAvtorizacijaEma: TDlgRocnaAvtorizacijaEma;

implementation

{$R *.DFM}

procedure TDlgRocnaAvtorizacijaEma.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 If Key = vk_Return Then
  Begin
   Key := 0;
   If (Trim(EdAvtCode.Text) <> '') And (Length(EdAvtCode.Text) <=6)
      Then ModalResult := MrOk
      Else ModalResult := MrCancel;
  End;
 If Key = vk_Escape Then
  Begin
   Key := 0;
   ModalResult := MrCancel;
  End;

end;

procedure TDlgRocnaAvtorizacijaEma.FormShow(Sender: TObject);
begin
 EdAvtCode.SetFocus;
 EdAvtCode.SelectAll;
end;

end.
