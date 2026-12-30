unit fFileTree;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, VirtualTrees, htmlvtree, htxml,
  Vcl.ImgList, Vcl.Buttons, Vcl.ToolWin, Vcl.ComCtrls;

type
  TFileTreeFrame = class(TFrame)
    Tree: THtVirtualXMLTree;
    ImageList1: TImageList;
  private
    { Private declarations }
  protected
    procedure Loaded; override;
  public
    { Public declarations }
  end;

implementation

{$R *.dfm}

uses UnitMain;

{ TFileTreeFrame }

procedure TFileTreeFrame.Loaded;
begin
  inherited;
  Tree.Load;
end;


initialization

  RegisterDemoFrame(TFileTreeFrame, 'File Tree', 5);


end.
