unit fmx.uAddImage;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.StdCtrls,
  FMX.ListBox, FMX.Edit, FMX.Controls.Presentation, FMX.EditBox, FMX.SpinBox;

type
  TAddImageForm = class(TForm)
    Label1: TLabel;
    FileNameEdit: TEdit;
    SelectFileBtn: TSpeedButton;
    Label2: TLabel;
    UrlEdit: TEdit;
    GroupBox1: TGroupBox;
    AlignInline: TRadioButton;
    AlignLeft: TRadioButton;
    AlignRight: TRadioButton;
    AlignBackground: TRadioButton;
    ElementCombo: TComboBox;
    EmbedBox: TCheckBox;
    Label3: TLabel;
    Label4: TLabel;
    WidthEdit: TSpinBox;
    HeightEdit: TSpinBox;
    Button1: TButton;
    Button2: TButton;
    OpenDialog1: TOpenDialog;
    procedure AlignInlineClick(Sender: TObject);
    procedure SelectFileBtnClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  AddImageForm: TAddImageForm;

implementation

{$R *.fmx}

procedure TAddImageForm.AlignInlineClick(Sender: TObject);
begin
  ElementCombo.Visible := AlignBackground.IsChecked;
end;

procedure TAddImageForm.SelectFileBtnClick(Sender: TObject);
begin
  OpenDialog1.FileName:=FileNameEdit.Text;
  if OpenDialog1.Execute then FileNameEdit.Text:=OpenDialog1.FileName;
end;

end.
