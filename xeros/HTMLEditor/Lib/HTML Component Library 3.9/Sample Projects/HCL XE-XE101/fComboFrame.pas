unit fComboFrame;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes,
  Graphics, Controls, Forms, Dialogs, StdCtrls, htmlcomp,
  ExtCtrls, Vcl.ImgList, Vcl.Buttons, Vcl.Menus;

type
  TComboFrame = class(TFrame)
    StartPanel: THtPanel;
    ImageList1: TImageList;
    HtPopupMenu1: THtPopupMenu;
    Normalitem1: TMenuItem;
    Itemwithbboldbiitalicitext1: TMenuItem;
    Itemwithimgsrc1image1: TMenuItem;
    spanstylefontsize14ptItemwithlargetextspan1: TMenuItem;
    Panel1: TPanel;
    HtColorCombo1: THtColorCombo;
    HtColorCombo2: THtColorCombo;
    Label1: TLabel;
    HtSpeedButton1: THtSpeedButton;
    HtSpeedButton2: THtSpeedButton;
    HtSpeedButton3: THtSpeedButton;
    Label2: TLabel;
    HtComboList2: THtComboList;
    Label3: TLabel;
    HtCheckBox1: THtCheckBox;
    HtRadioButton2: THtRadioButton;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

{$R *.dfm}

uses UnitMain;

initialization

  RegisterDemoFrame(TComboFrame, 'Combo', 3);


end.
