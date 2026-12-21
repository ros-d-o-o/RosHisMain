unit MainSifranti;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,
  Forms, Dialogs, StdCtrls, Buttons, ExtCtrls, Menus, ComCtrls;

type
  TMainFormSifranti = class(TForm)
    MainMenu: TMainMenu;
    FilePrintItem: TMenuItem;
    FilePrintSetupItem: TMenuItem;
    FileExitItem: TMenuItem;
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
    SpeedButton1: TSpeedButton;  { P&rint Setup... }
    SpeedButton2: TSpeedButton;  { E&xit }
    SpeedButton3: TSpeedButton;  { &Arrange All }
    SpeedButton7: TSpeedButton;  { &Contents }
    SpeedButton8: TSpeedButton;  { &Search for Help On... }
    SpeedButton9: TSpeedButton;  { &How to Use Help }
    SpeedButton10: TSpeedButton;
    ifranti1: TMenuItem;
    Vrsteprometa1: TMenuItem;
    Strokovnamesta1: TMenuItem;
    Osebje1: TMenuItem;
    Inicializacija1: TMenuItem;
    Partnerji1: TMenuItem;
    ifreURS1: TMenuItem;
    Tarife1: TMenuItem;
    Materiali1: TMenuItem;
    Nivo41: TMenuItem;
    Nivo31: TMenuItem;
    Nivo21: TMenuItem;
    Nivo11: TMenuItem;
    Gastro1: TMenuItem;
    Prioritete1: TMenuItem;
    N1: TMenuItem;
    N2: TMenuItem;
    N4: TMenuItem;
    Vrsteplail1: TMenuItem;
    PostaviObrat1: TMenuItem;
    Izpis1: TMenuItem;
    Vnosspreminjanje1: TMenuItem;
    test1: TMenuItem;  { &About... }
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
    procedure FormShow(Sender: TObject);
    procedure Vrsteprometa1Click(Sender: TObject);
    procedure Strokovnamesta1Click(Sender: TObject);
    procedure Osebje1Click(Sender: TObject);
    procedure Tarife1Click(Sender: TObject);
    procedure ifreURS1Click(Sender: TObject);
    procedure Nivo41Click(Sender: TObject);
    procedure Nivo31Click(Sender: TObject);
    procedure Nivo21Click(Sender: TObject);
    procedure Nivo11Click(Sender: TObject);
    procedure Prioritete1Click(Sender: TObject);
    procedure Vrsteplail1Click(Sender: TObject);
    procedure PostaviObrat1Click(Sender: TObject);
    procedure Izpis1Click(Sender: TObject);
    procedure Vnosspreminjanje1Click(Sender: TObject);
    procedure test1Click(Sender: TObject);
  end;

var
  MainFormSifranti: TMainFormSifranti;

implementation

uses DataPrijava, FormVrstePrometa, FormStrm, DataKronologija, FormOsebje,
  Globals, FormPartnerji, FormTarife, FormSifreURS, FormNivo4, FormNivo3,
  FormNivo2, FormNivo1, FormPrioritete, FormVrstePlacil, DataStrm,
  FormCenikGl, ReportPartnerji, DataPartnerji, DataAiTest;

{$R *.DFM}

procedure TMainFormSifranti.FormCreate(Sender: TObject);
begin
  Application.OnHint := ShowHint;
end;

procedure TMainFormSifranti.ShowHint(Sender: TObject);
begin
  StatusLine.SimpleText := Application.Hint;
end;

procedure TMainFormSifranti.FileNew(Sender: TObject);
begin
  { Add code to create a new file }
end;

procedure TMainFormSifranti.FileOpen(Sender: TObject);
begin
  if OpenDialog.Execute then
  begin
    { Add code to open OpenDialog.FileName }
  end;
end;

procedure TMainFormSifranti.FileSave(Sender: TObject);
begin
   { Add code to save current file under current name }
end;

procedure TMainFormSifranti.FileSaveAs(Sender: TObject);
begin
  if SaveDialog.Execute then
  begin
    { Add code to save current file under SaveDialog.FileName }
  end;
end;

procedure TMainFormSifranti.FilePrint(Sender: TObject);
begin
  if PrintDialog.Execute then
  begin
    { Add code to print current file }
  end;
end;

procedure TMainFormSifranti.FilePrintSetup(Sender: TObject);
begin
  PrintSetupDialog.Execute;
end;

procedure TMainFormSifranti.FileExit(Sender: TObject);
begin
  Close;
end;

procedure TMainFormSifranti.EditUndo(Sender: TObject);
begin
  { Add code to perform Edit Undo }
end;

procedure TMainFormSifranti.EditCut(Sender: TObject);
begin
  { Add code to perform Edit Cut }
end;

procedure TMainFormSifranti.EditCopy(Sender: TObject);
begin
  { Add code to perform Edit Copy }
end;

procedure TMainFormSifranti.EditPaste(Sender: TObject);
begin
  { Add code to perform Edit Paste }
end;

procedure TMainFormSifranti.WindowTile(Sender: TObject);
begin
  Tile;
end;

procedure TMainFormSifranti.WindowCascade(Sender: TObject);
begin
  Cascade;
end;

procedure TMainFormSifranti.WindowArrange(Sender: TObject);
begin
  ArrangeIcons;
end;

procedure TMainFormSifranti.HelpContents(Sender: TObject);
begin
  Application.HelpCommand(HELP_CONTENTS, 0);
end;

procedure TMainFormSifranti.HelpSearch(Sender: TObject);
const
  EmptyString: PChar = '';
begin
  Application.HelpCommand(HELP_PARTIALKEY, Longint(EmptyString));
end;

procedure TMainFormSifranti.HelpHowToUse(Sender: TObject);
begin
  Application.HelpCommand(HELP_HELPONHELP, 0);
end;

procedure TMainFormSifranti.HelpAbout(Sender: TObject);
begin
  { Add code to show program's About Box }
end;

procedure TMainFormSifranti.FormShow(Sender: TObject);
begin
  TekocaOseba:=dmPrijava.tblPrijava.FieldByName('OSEBA_ID').AsInteger;
  Blagajnik:=dmPrijava.NazivOsebeIzSifre(TekocaOseba);
//  UpostevajUporabnika;
end;

procedure TMainFormSifranti.Vrsteprometa1Click(Sender: TObject);
begin
 frmVrstePrometa.Prikaz;
end;

procedure TMainFormSifranti.Strokovnamesta1Click(Sender: TObject);
begin
  frmSTRM.prikaz;
end;

procedure TMainFormSifranti.Osebje1Click(Sender: TObject);
begin
  frmOsebje.prikaz;
end;

procedure TMainFormSifranti.Tarife1Click(Sender: TObject);
begin
  frmTarife.prikaz;
end;

procedure TMainFormSifranti.ifreURS1Click(Sender: TObject);
begin
  frmSifreURS.prikaz;
end;

procedure TMainFormSifranti.Nivo41Click(Sender: TObject);
begin
  frmNivo4.prikaz;
end;

procedure TMainFormSifranti.Nivo31Click(Sender: TObject);
begin
  frmNivo3.prikaz;

end;

procedure TMainFormSifranti.Nivo21Click(Sender: TObject);
begin
  frmNivo2.prikaz;

end;

procedure TMainFormSifranti.Nivo11Click(Sender: TObject);
begin
  frmNivo1.prikaz;
end;

procedure TMainFormSifranti.Prioritete1Click(Sender: TObject);
begin
  frmPrioritete.prikaz;
end;

procedure TMainFormSifranti.Vrsteplail1Click(Sender: TObject);
begin
  frmVrstePlacil.Prikaz;
end;

procedure TMainFormSifranti.PostaviObrat1Click(Sender: TObject);
begin
  if dmStrm.Izbira then
     GostCenikStrm:=dmStrm.tblSTRMSTR_MESTO_ID.AsInteger;
  frmCenikGl.Prikaz;
end;

procedure TMainFormSifranti.Izpis1Click(Sender: TObject);
begin
  if not dmPartnerji.tblPartnerji.Active then
     dmPartnerji.tabela.odpri;
  try
    QRpartnerji:=TQRpartnerji.Create(Self);
    ReportPartnerji.QRpartnerji.Preview;
  Finally
    ReportPartnerji.QRpartnerji.Free;
    QRpartnerji:=Nil;
  end;
end;

procedure TMainFormSifranti.Vnosspreminjanje1Click(Sender: TObject);
begin
  frmPartnerji.prikaz;
end;

procedure TMainFormSifranti.test1Click(Sender: TObject);
VAR POM:INTEGER;
begin
//  POM:=dmAItest.NovaSifra('AITEST');
  dmKronologija.VpisiKronologijo(TekociObrat*1000,TekocaOseba,date,'Test kronologija');
end;

end.
