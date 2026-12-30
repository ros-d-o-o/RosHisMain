unit fTreeView;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes,
  Graphics, Controls, Forms, Dialogs, ExtCtrls, htmlcomp,
  ImgList, StdCtrls, VirtualTrees, htmlvtree, htxml;

type
  TTreeFrame = class(TFrame)
    StartPanel: THtPanel;
    Tree: THtVirtualTree;
    TreeList: TListBox;
    cinema: TImageList;
    procedure TreeGetHint(Sender: TBaseVirtualTree; Node: PVirtualNode;
      Column: TColumnIndex; var LineBreakStyle: TVTTooltipLineBreakStyle;
      var HintText: string);
    procedure TreeGetText(Sender: TBaseVirtualTree; Node: PVirtualNode;
      Column: TColumnIndex; TextType: TVSTTextType; var CellText: string);
  private
    TreeData: THtXMLNode;
  protected
    procedure Loaded; override;
  public
    destructor Destroy; override;
  end;

implementation

{$R *.dfm}

uses UnitMain;

destructor TTreeFrame.Destroy;
begin
  TreeData.Free;
  inherited;
end;

procedure TTreeFrame.Loaded;
var
  i: Integer;
begin
  inherited;
  TreeData := THtXMLNode.Create(TreeList.Items.Text);
  Tree.Clear;
  Tree.BeginUpdate;
  try
    for i := 0 to TreeData.Count - 1 do
      Tree.AddChild(Tree.RootNode, TreeData.Nodes[i]);
  finally
    Tree.EndUpdate
  end;
  Tree.UpdateVerticalRange;
end;

procedure TTreeFrame.TreeGetHint(Sender: TBaseVirtualTree; Node: PVirtualNode;
  Column: TColumnIndex; var LineBreakStyle: TVTTooltipLineBreakStyle;
  var HintText: string);
var
  XN: THtXMLNode;
begin
  if (Node = nil) or (Column <> 0) then
    exit;
  XN := THtXMLNode(Tree.GetNodeData(Node)^);
  if XN = nil then exit;
  HintText := XN['hint'];
  if HintText <> '' then
      HintText := '<img style="margin: 10 10 10 10" src="/films/' +
      HintText + '"/>' + '<br><br><span style="font-size: 10px; color: navy">' +
      XN['hint2'] + '</span>';
end;

procedure TTreeFrame.TreeGetText(Sender: TBaseVirtualTree; Node: PVirtualNode;
  Column: TColumnIndex; TextType: TVSTTextType; var CellText: string);
var
  XN: THtXMLNode;
begin
  if TextType <> ttStatic then begin
    XN := THtXMLNode(Tree.GetNodeData(Node)^);
    if Assigned(XN) then
    case Column of
      0: CellText := XN['f1'];
      1: CellText := XN['f2'];
      2: CellText := XN['f3'];
    end;
  end;
end;

initialization

  RegisterDemoFrame(TTreeFrame, 'Tree', 5);


end.
