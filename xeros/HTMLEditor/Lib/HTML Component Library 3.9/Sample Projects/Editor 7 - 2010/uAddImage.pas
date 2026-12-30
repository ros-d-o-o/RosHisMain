unit uAddImage;

interface

{$WARN SYMBOL_PLATFORM OFF}

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Spin, StdCtrls, ExtCtrls, Buttons;

type
  TAddImageForm = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    FileNameEdit: TEdit;
    SelectFileBtn: TSpeedButton;
    URLEdit: TEdit;
    RadioGroup1: TRadioGroup;
    AlignInline: TRadioButton;
    AlignLeft: TRadioButton;
    AlignRight: TRadioButton;
    OKBtn: TButton;
    CancelBtn: TButton;
    Label3: TLabel;
    WidthEdit: TSpinEdit;
    AlignBackground: TRadioButton;
    HeightEdit: TSpinEdit;
    Label4: TLabel;
    ElementCombo: TComboBox;
    EmbedBox: TCheckBox;
    OpenDialog1: TOpenDialog;
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure SelectFileBtnClick(Sender: TObject);
    procedure AlignBackgroundClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  AddImageForm: TAddImageForm;

implementation

{$R *.dfm}

procedure TAddImageForm.AlignBackgroundClick(Sender: TObject);
begin
  ElementCombo.Visible := AlignBackground.Checked;
end;

procedure TAddImageForm.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if ModalResult = mrOk then
   if (trim(FileNameEdit.Text) = '') and (trim(URLEdit.Text) = '') then
     CanClose := false;
end;

procedure TAddImageForm.SelectFileBtnClick(Sender: TObject);
begin
  OpenDialog1.FileName := FileNameEdit.Text;
  if OpenDialog1.Execute then
    FileNameEdit.Text := OpenDialog1.FileName;
end;

end.
