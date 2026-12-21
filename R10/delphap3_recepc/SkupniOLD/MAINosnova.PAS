unit MAINosnova;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,
  Forms, Dialogs, StdCtrls, Buttons, ExtCtrls, Menus, ComCtrls;

type
  TMainForm = class(TForm)
    MainMenu: TMainMenu;
    FileNewItem: TMenuItem;
    FileOpenItem: TMenuItem;
    FileSaveItem: TMenuItem;
    FileSaveAsItem: TMenuItem;
    FilePrintItem: TMenuItem;
    FilePrintSetupItem: TMenuItem;
    FileExitItem: TMenuItem;
    EditUndoItem: TMenuItem;
    EditCutItem: TMenuItem;
    EditCopyItem: TMenuItem;
    EditPasteItem: TMenuItem;
    WindowTileItem: TMenuItem;
    WindowCascadeItem: TMenuItem;
    WindowArrangeItem: TMenuItem;
    HelpContentsItem: TMenuItem;
    HelpSearchItem: TMenuItem;
    HelpHowToUseItem: TMenuItem;
    HelpAboutItem: TMenuItem;
    StatusLine: TStatusBar;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    PrintDialog: TPrintDialog;
    PrintSetupDialog: TPrinterSetupDialog;
    SpeedBar: TPanel;
    SpeedButton1: TSpeedButton;  { &New }
    SpeedButton2: TSpeedButton;  { &Open... }
    SpeedButton3: TSpeedButton;  { &Save }
    SpeedButton4: TSpeedButton;  { Save &As... }
    SpeedButton5: TSpeedButton;  { &Print... }
    SpeedButton6: TSpeedButton;  { P&rint Setup... }
    SpeedButton7: TSpeedButton;  { E&xit }
    SpeedButton8: TSpeedButton;  { &Contents }
    SpeedButton9: TSpeedButton;  { &Search for Help On... }
    SpeedButton10: TSpeedButton;  { &How to Use Help }
    SpeedButton11: TSpeedButton;  { &About... }
    SpeedButton12: TSpeedButton;  { &Arrange All }
    SpeedButton13: TSpeedButton;  { &Cascade }
    SpeedButton14: TSpeedButton;
    ifranti1: TMenuItem;
    Osebje1: TMenuItem;
    Strokovnamesta1: TMenuItem;
    Partnerji1: TMenuItem;
    Valute1: TMenuItem;
    EnoteMere1: TMenuItem;
    Popusti1: TMenuItem;
    Provizije1: TMenuItem;
    Pote1: TMenuItem;
    Vrsteprometa1: TMenuItem;
    Tarife1: TMenuItem;
    Teajnica1: TMenuItem;  { &Tile }
    procedure FormCreate(Sender: TObject);
    procedure ShowHint(Sender: TObject);
    procedure FileNew(Sender: TObject);
    procedure FileOpen(Sender: TObject);
    procedure FileSave(Sender: TObject);
    procedure FileSaveAs(Sender: TObject);
    procedure FilePrint(Sender: TObject);
    procedure FilePrintSetup(Sender: TObject);
    procedure FileExit(Sender: TObject);
    procedure EditUndo(Sender: TObject);
    procedure EditCut(Sender: TObject);
    procedure EditCopy(Sender: TObject);
    procedure EditPaste(Sender: TObject);
    procedure WindowTile(Sender: TObject);
    procedure WindowCascade(Sender: TObject);
    procedure WindowArrange(Sender: TObject);
    procedure HelpContents(Sender: TObject);
    procedure HelpSearch(Sender: TObject);
    procedure HelpHowToUse(Sender: TObject);
    procedure HelpAbout(Sender: TObject);
    procedure Partnerji1Click(Sender: TObject);
    procedure Valute1Click(Sender: TObject);
    procedure Osebje1Click(Sender: TObject);
    procedure EnoteMere1Click(Sender: TObject);
    procedure Strokovnamesta1Click(Sender: TObject);
    procedure Popusti1Click(Sender: TObject);
    procedure Provizije1Click(Sender: TObject);
    procedure Vrsteprometa1Click(Sender: TObject);
    procedure Tarife1Click(Sender: TObject);
    procedure Teajnica1Click(Sender: TObject);
    procedure Pote1Click(Sender: TObject);
  end;

var
  MainForm: TMainForm;

implementation

uses FormValute, FormOsebje, FormEmere, FormStrm, FormProvizije,
  FormPartner, FormPopusti, FormVrstePrometa, FormTarife, FormTecaji,
  FormPoste;

{$R *.DFM}

procedure TMainForm.FormCreate(Sender: TObject);
begin
  Application.OnHint := ShowHint;
end;

procedure TMainForm.ShowHint(Sender: TObject);
begin
  StatusLine.SimpleText := Application.Hint;
end;

procedure TMainForm.FileNew(Sender: TObject);
begin
  { Add code to create a new file }
end;

procedure TMainForm.FileOpen(Sender: TObject);
begin
  if OpenDialog.Execute then
  begin
    { Add code to open OpenDialog.FileName }
  end;
end;

procedure TMainForm.FileSave(Sender: TObject);
begin
   { Add code to save current file under current name }
end;

procedure TMainForm.FileSaveAs(Sender: TObject);
begin
  if SaveDialog.Execute then
  begin
    { Add code to save current file under SaveDialog.FileName }
  end;
end;

procedure TMainForm.FilePrint(Sender: TObject);
begin
  if PrintDialog.Execute then
  begin
    { Add code to print current file }
  end;
end;

procedure TMainForm.FilePrintSetup(Sender: TObject);
begin
  PrintSetupDialog.Execute;
end;

procedure TMainForm.FileExit(Sender: TObject);
begin
  Close;
end;

procedure TMainForm.EditUndo(Sender: TObject);
begin
  { Add code to perform Edit Undo }
end;

procedure TMainForm.EditCut(Sender: TObject);
begin
  { Add code to perform Edit Cut }
end;

procedure TMainForm.EditCopy(Sender: TObject);
begin
  { Add code to perform Edit Copy }
end;

procedure TMainForm.EditPaste(Sender: TObject);
begin
  { Add code to perform Edit Paste }
end;

procedure TMainForm.WindowTile(Sender: TObject);
begin
  Tile;
end;

procedure TMainForm.WindowCascade(Sender: TObject);
begin
  Cascade;
end;

procedure TMainForm.WindowArrange(Sender: TObject);
begin
  ArrangeIcons;
end;

procedure TMainForm.HelpContents(Sender: TObject);
begin
  Application.HelpCommand(HELP_CONTENTS, 0);
end;

procedure TMainForm.HelpSearch(Sender: TObject);
const
  EmptyString: PChar = '';
begin
  Application.HelpCommand(HELP_PARTIALKEY, Longint(EmptyString));
end;

procedure TMainForm.HelpHowToUse(Sender: TObject);
begin
  Application.HelpCommand(HELP_HELPONHELP, 0);
end;

procedure TMainForm.HelpAbout(Sender: TObject);
begin
  { Add code to show program's About Box }
end;

procedure TMainForm.Partnerji1Click(Sender: TObject);
begin
  frmPartnerji.Prikaz;
end;

procedure TMainForm.Valute1Click(Sender: TObject);
begin
  frmValute.Prikaz;
end;

procedure TMainForm.Osebje1Click(Sender: TObject);
begin
  frmOsebje.Prikaz;
end;

procedure TMainForm.EnoteMere1Click(Sender: TObject);
begin
  FrmEmere.Prikaz;
end;

procedure TMainForm.Strokovnamesta1Click(Sender: TObject);
begin
  frmSTRM.Prikaz;
end;

procedure TMainForm.Popusti1Click(Sender: TObject);
begin
  frmPopusti.Prikaz;
end;

procedure TMainForm.Provizije1Click(Sender: TObject);
begin
frmProvizije.Prikaz;
end;

procedure TMainForm.Vrsteprometa1Click(Sender: TObject);
begin
  frmVrstePrometa.Prikaz;
end;

procedure TMainForm.Tarife1Click(Sender: TObject);
begin
  frmTarife.Prikaz;
end;

procedure TMainForm.Teajnica1Click(Sender: TObject);
begin
 frmTecaji.Prikaz;
end;

procedure TMainForm.Pote1Click(Sender: TObject);
begin
  frmPoste.Prikaz;
end;

end.
