unit FormStylesRcp;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.ImageList, Vcl.ImgList, cxImageList, cxGraphics, cxStyles, cxClasses, cxEdit, cxEditRepositoryItems;

type
  TfrmStylesRcp = class(TForm)
    IkoneRcp: TcxImageList;
    stylesRepository: TcxStyleRepository;
    styleCxGridSelection: TcxStyle;
    styleDefault: TcxStyle;
    StyleRed: TcxStyle;
    IkoneLargeRcp: TcxImageList;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmStylesRcp: TfrmStylesRcp;

implementation

{$R *.dfm}

end.
