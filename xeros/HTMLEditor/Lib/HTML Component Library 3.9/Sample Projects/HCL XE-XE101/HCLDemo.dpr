 program HCLDemo;

{$I htmlinc.inc}

{.$DEFINE VIRTUALTREEVIEW}

uses
  Forms,
  UnitMain in 'UnitMain.pas' {Form1},
  fPaintOnCanvas in 'fPaintOnCanvas.pas' {PaintFrame: TFrame},
  fLabelFrame in 'fLabelFrame.pas' {LabelFrame: TFrame},
  fListBox in 'fListBox.pas' {ListBoxFrame: TFrame},
  htcanvas,
  htcanvasgdip,
  htcanvasgdi,
  htcanvasdx,
  fComboFrame in 'fComboFrame.pas' {ComboFrame: TFrame},
  fPanelFrame in 'fPanelFrame.pas' {PanelFrame: TFrame},
  {$IFDEF VIRTUALTREEVIEW}
  fTreeView in 'fTreeView.pas' {TreeviewFrame: TFrame},
  {$IFDEF HRL}
  fXMLTree in 'fXMLTree.pas',
  {$ENDIF }
  {$ENDIF }
  fCharmap in 'fCharmap.pas' {CharMapFrame: TFrame},
  fSVGFrame in 'fSVGFrame.pas' {SVGFrame: TFrame},
  fMetroFrame in 'fMetroFrame.pas' {MetroFrame: TFrame},
  fScriptsFrame in 'fScriptsFrame.pas' {ScriptsFrame: TFrame},
  fDockFrame in 'fDockFrame.pas' {DockFrame: TFrame},
  fFontAwesome in 'fFontAwesome.pas' {FontAwesomeFrame: TFrame};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
