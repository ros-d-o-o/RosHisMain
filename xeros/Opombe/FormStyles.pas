unit FormStyles;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.ImageList, Vcl.ImgList,
  dxGDIPlusClasses, Vcl.ExtCtrls;

type
  TfrmStyles = class(TForm)
    imgOffice16: TImageList;
    ImageList1: TImageList;
    imgSplitter: TImage;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmStyles: TfrmStyles;

implementation

{$R *.dfm}

end.
