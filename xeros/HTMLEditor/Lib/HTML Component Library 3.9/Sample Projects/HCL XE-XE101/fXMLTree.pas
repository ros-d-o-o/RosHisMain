unit fXMLTree;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,
  VirtualTrees, htmlvtree, htxml, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.FB,
  FireDAC.Phys.FBDef, FireDAC.VCLUI.Login, FireDAC.VCLUI.Wait,
  FireDAC.Phys.IBDef, FireDAC.Phys.IBBase, FireDAC.Phys.IB, FireDAC.Comp.UI,
  FireDAC.Comp.Client, Data.DB, htsql, htreports, htfiredac, Firedac.DAPt,
  Vcl.ExtCtrls, htmldraw, Vcl.ImgList, Vcl.ComCtrls, hthints, htmlcomp, httables,
  htclasses, htutils;

type
  TXMLTreeFrame = class(TFrame)
    Tree: THtVirtualXMLTree;
    FDConnection1: TFDConnection;
    FDGUIxLoginDialog1: TFDGUIxLoginDialog;
    FDTransaction1: TFDTransaction;
    FDGUIxWaitCursor1: TFDGUIxWaitCursor;
    FDPhysIBDriverLink1: TFDPhysIBDriverLink;
    Panel1: TPanel;
    Edit1: TEdit;
    Button1: TButton;
    ImageList1: TImageList;
    SaveDialog1: TSaveDialog;
    ButtonedEdit1: TButtonedEdit;
    ImageList2: TImageList;
    Timer1: TTimer;
    procedure Button1Click(Sender: TObject);
    procedure TreeUrlClick(Sender: TElement);
    procedure Button4Click(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure ButtonedEdit1Change(Sender: TObject);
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



{ TXMLTreeFrame }

procedure TXMLTreeFrame.Button1Click(Sender: TObject);
begin
  Tree.FilterExpression := Edit1.Text;
  Tree.ApplyFilter;
end;

procedure TXMLTreeFrame.Button4Click(Sender: TObject);
begin
  Tree.Load;
end;

procedure TXMLTreeFrame.ButtonedEdit1Change(Sender: TObject);
begin
  Timer1.Enabled := false;
  Timer1.Enabled := true;
end;

procedure TXMLTreeFrame.Loaded;
begin
  inherited;
  FDConnection1.Params.Database := ExtractFilePath(Paramstr(0))+'TEST.FB';
  FDConnection1.Connected := true;
  HtSQLAdapter := THtFireDacAdapter.Create(FDConnection1);
  Tree.Load;
end;


procedure TXMLTreeFrame.Timer1Timer(Sender: TObject);
begin
  Timer1.Enabled := false;
  Tree.Filter := ButtonedEdit1.Text;
  Tree.ApplyFilter;
end;

procedure TXMLTreeFrame.TreeUrlClick(Sender: TElement);
var P: TPoint; E: TElement; T: TTableElement; Res : string; i: integer; D: THtDocument;
begin
  GetCursorPos(P);
  if Sender['menu']<>'' then
    Tree.ShowHTMLHintAt(P, Sender['menu'], Sender, false);
  if Sender['id']='export' then
  begin
    E := Sender.Document.GetElementbyId('orders');
    Res := '';
    if E = nil then
      exit;
    T := E as TTableElement;
    for i := 0 to T.RowCount -1 do begin
      E := TElement(T.Cells[0, i].NodebyName('input'));
      if Assigned(E) and ( TInputElement(E).Checked) then
        Res := Res + T.Row(i).InnerHTML;
    end;
    if Res = '' then begin
      MessageDlg('No orders selected', mtInformation, [mbOK], 0);
      exit
    end;
    D := THtDocument.Create;
    try
     D.Parse('<table>'+Res+'</table>');
     D.Recalc;
     Res := TTableElement(D.NodebyName('table')).AsCSV;
    finally
      D.Free;
    end;
    if SaveDialog1.Execute then
      StrtoFileA(ansistring(Res), SaveDialog1.FileName);
   end;
end;

initialization

  RegisterDemoFrame(TXMLTreeFrame, 'XMLTree', 5);


end.
