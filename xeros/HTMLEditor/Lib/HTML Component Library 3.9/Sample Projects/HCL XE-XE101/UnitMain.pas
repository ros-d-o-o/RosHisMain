unit UnitMain;

{ To enable PrintPreview remove . before $DEFINE HRL in htmlinc.inc.
  To enable PDF export uncomment $DEFINE SYNPDF in htmlinc.inc (not work in trial and requires SynPDF library)
  To enable VirtualTreeView page remove . before $DEFINE VIRTUALTREEVIEW in project source (VirtualTreeView and htmlvtree package should be installed)
}

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Math,
  Controls, Forms, Dialogs, ExtCtrls, htmlcomp, htmldraw, htmlcss, htxml,
  ImgList, ShellAPi, htsvg, htdefscriptadapter, htutils, hthints, htmlpars, httables;


type
  TForm1 = class(TForm)
    SideBarPanel: THtPanel;
    ImageList1: TImageList;
    Panel1: TPanel;
    StartPanel: THtPanel;
    procedure SideBarPanelUrlClick(Sender: TElement);
    procedure FormCreate(Sender: TObject);
    procedure StartPanelUrlClick(Sender: TElement);
  private
  public
    CurrentFrame: TFrame;
    LastElement: TElement;
  end;

    TFrameClass = class of TFrame;

var
  Form1: TForm1;

procedure RegisterDemoFrame(const AFrameClass: TFrameClass; const ACaption: string; ImageIndex: integer);

implementation

{$R *.dfm}

var
  SideBarHTML: string;
  fFrames: array of record
    FrameClass: TFrameClass;
    Frame: TFrame;
  end;

procedure RegisterDemoFrame(const AFrameClass: TFrameClass; const ACaption: string;
  ImageIndex: integer);
begin
  SetLength(fFrames, length(fFrames) + 1);
  fFrames[High(fFrames)].FrameClass := AFrameClass;
  fFrames[High(fFrames)].Frame := nil;
  SideBarHTML := SideBarHTML + Format('<a class="item" id="%d"><img src="%d"/><br>%s</a>',
     [High(fFrames), ImageIndex, ACaption]);
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  SideBarPanel.HTML.Text := SideBarHTML;
end;

procedure TForm1.SideBarPanelUrlClick(Sender: TElement);
begin
  if Assigned(LastElement) then
    LastElement.Style.ApplyPseudoClass(pcChecked, false);
  StartPanel.Visible := false;
  LastElement := Sender;
  LastElement.Style.ApplyPseudoClass(pcChecked);
  if Assigned(CurrentFrame) then
    CurrentFrame.Visible := false;
  CurrentFrame := fFrames[StrtoInt(LastElement.Id)].Frame;
  if CurrentFrame = nil then
  begin
    CurrentFrame := fFrames[StrtoInt(LastElement.Id)].FrameClass.Create(nil);
    fFrames[StrtoInt(LastElement.Id)].Frame := CurrentFrame;
  end;
  CurrentFrame.Parent := Panel1;
  CurrentFrame.Align := alClient;
  CurrentFrame.Visible := true;
  SideBarPanel.Repaint;
end;

procedure TForm1.StartPanelUrlClick(Sender: TElement);
begin
  ShellExecute(0, 'open', pchar(Sender['href']), nil,
    nil, SW_SHOWNORMAL);
end;

end.
