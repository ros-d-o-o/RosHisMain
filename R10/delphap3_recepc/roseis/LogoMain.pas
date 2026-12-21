unit LogoMain;

interface

uses Windows, Classes, Graphics, Forms, Controls, Menus,
  Dialogs, StdCtrls, Buttons, ExtCtrls, ComCtrls;

type
  TLogoAppForm = class(TForm)
    LogoAppMenu: TMainMenu;
    FileMenu: TMenuItem;
    FileNewItem: TMenuItem;
    FileOpenItem: TMenuItem;
    FileSaveItem: TMenuItem;
    FileSendItem: TMenuItem;
    FileExitItem: TMenuItem;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    Help1: TMenuItem;
    AboutItem: TMenuItem;
    SpeedPanel: TPanel;
    OpenBtn: TSpeedButton;
    SaveBtn: TSpeedButton;
    ExitBtn: TSpeedButton;
    StatusBar: TStatusBar;
    RichEdit1: TRichEdit;
    SendBtn: TSpeedButton;
    Hotel1: TMenuItem;
    ZasednostV101: TMenuItem;
    ZasedenostV201: TMenuItem;
    ZasedenostV301: TMenuItem;
    Zasedi1: TMenuItem;
    ZasedenostV401: TMenuItem;
    Storitve1: TMenuItem;
    StoritveV201: TMenuItem;
    PlacilaV101: TMenuItem;
    PopustiV101: TMenuItem;
    Storitve2: TMenuItem;
    Ostalo1: TMenuItem;
    PogostihV101: TMenuItem;
    PosobahV101: TMenuItem;
    Recepcijskeliste1: TMenuItem;
    RecepcijskaPlahta1: TMenuItem;
    RecepcijskaPlahtapotipih1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure FileExit(Sender: TObject);
    procedure FileNew(Sender: TObject);
    procedure FileOpen(Sender: TObject);
    procedure FileSave(Sender: TObject);
    procedure FileSaveAs(Sender: TObject);
    procedure FileSend(Sender: TObject);
    procedure About(Sender: TObject);
    procedure ShowHint(Sender: TObject);
    procedure ZasednostV101Click(Sender: TObject);
    procedure ZasedenostV201Click(Sender: TObject);
    procedure ZasedenostV301Click(Sender: TObject);
    procedure Zasedi1Click(Sender: TObject);
    procedure ZasedenostV401Click(Sender: TObject);
    procedure Storitve1Click(Sender: TObject);
    procedure StoritveV201Click(Sender: TObject);
    procedure PlacilaV101Click(Sender: TObject);
    procedure PopustiV101Click(Sender: TObject);
    procedure PogostihV101Click(Sender: TObject);
    procedure PosobahV101Click(Sender: TObject);
    procedure RecepcijskaPlahta1Click(Sender: TObject);
    procedure RecepcijskaPlahtapotipih1Click(Sender: TObject);
  private
    FFileName: String;
  public
    { Public declarations }
  end;

var
  LogoAppForm: TLogoAppForm;

implementation

uses SysUtils, Mapi, About, LogoStrs, FormDQ, FormDQ2, FormDQ3graph,
  FormZasedi, FormDQ4Graph, FormDQStoritve, FormDQStoritve1, FormDQPlacila,
  FormDQPopusti, FormDQgosti, FormDQsobe, FormPlahta, FormPlahtaTipi;

{$R *.DFM}

procedure TLogoAppForm.FormCreate(Sender: TObject);
begin
  Application.OnHint := ShowHint;
end;

procedure TLogoAppForm.FileNew(Sender: TObject);
begin
  FFileName := LoadStr(sUntitled);
  RichEdit1.Lines.Clear;
  RichEdit1.Modified := False;
end;

procedure TLogoAppForm.FileOpen(Sender: TObject);
begin
  if OpenDialog.Execute then
  begin
    RichEdit1.Lines.LoadFromFile(OpenDialog.FileName);
    FFileName := OpenDialog.FileName;
    RichEdit1.SetFocus;
    RichEdit1.Modified := False;
    RichEdit1.ReadOnly := ofReadOnly in OpenDialog.Options;
  end;
end;

procedure TLogoAppForm.FileSave(Sender: TObject);
begin
  if FFileName = LoadStr(sUntitled) then
    FileSaveAs(Sender)
  else
  begin
    RichEdit1.Lines.SaveToFile(FFileName);
    RichEdit1.Modified := False;
  end;
end;

procedure TLogoAppForm.FileSaveAs(Sender: TObject);
begin
  if SaveDialog.Execute then
  begin
    if FileExists(SaveDialog.FileName) then
      if MessageDlg(FmtLoadStr(sOverwrite, [SaveDialog.FileName]),
        mtConfirmation, mbYesNoCancel, 0) <> idYes then Exit;
    RichEdit1.Lines.SaveToFile(SaveDialog.FileName);
    FFileName := SaveDialog.FileName;
    RichEdit1.Modified := False;
  end;
end;

procedure TLogoAppForm.FileSend(Sender: TObject);
var
  MapiMessage: TMapiMessage;
  MError: Cardinal;
begin
  with MapiMessage do
  begin
    ulReserved := 0;
    lpszSubject := nil;
    lpszNoteText := PChar(RichEdit1.Lines.Text);
    lpszMessageType := nil; 
    lpszDateReceived := nil; 
    lpszConversationID := nil; 
    flFlags := 0;
    lpOriginator := nil; 
    nRecipCount := 0;
    lpRecips := nil; 
    nFileCount := 0;
    lpFiles := nil; 
  end;
  
  MError := MapiSendMail(0, 0, MapiMessage, 
    MAPI_DIALOG or MAPI_LOGON_UI or MAPI_NEW_SESSION, 0);
  if MError <> 0 then MessageDlg(LoadStr(sSendError), mtError, [mbOK], 0);
end;

procedure TLogoAppForm.FileExit(Sender: TObject);
begin
  Close;
end;

procedure TLogoAppForm.About(Sender: TObject);
begin
  AboutBox.ShowModal;
end;

procedure TLogoAppForm.ShowHint(Sender: TObject);
begin
  StatusBar.SimpleText := Application.Hint;
end;

procedure TLogoAppForm.ZasednostV101Click(Sender: TObject);
begin
  frmHotel.ShowModal;
end;

procedure TLogoAppForm.ZasedenostV201Click(Sender: TObject);
begin
  frmHotel2.ShowModal;
end;

procedure TLogoAppForm.ZasedenostV301Click(Sender: TObject);
begin
  frmHotel3.ShowModal;
end;

procedure TLogoAppForm.Zasedi1Click(Sender: TObject);
begin
 frmZasedi.Show;
end;

procedure TLogoAppForm.ZasedenostV401Click(Sender: TObject);
begin
 frmHotel4.show;
end;

procedure TLogoAppForm.Storitve1Click(Sender: TObject);
begin
  frmStoritve.show;
end;

procedure TLogoAppForm.StoritveV201Click(Sender: TObject);
begin
  frmStoritve1.show;
end;

procedure TLogoAppForm.PlacilaV101Click(Sender: TObject);
begin
     frmPlacila.show;
end;

procedure TLogoAppForm.PopustiV101Click(Sender: TObject);
begin
  frmPopusti.show;
end;

procedure TLogoAppForm.PogostihV101Click(Sender: TObject);
begin
frmGosti.show;
end;

procedure TLogoAppForm.PosobahV101Click(Sender: TObject);
begin
frmSobe.show;
end;

procedure TLogoAppForm.RecepcijskaPlahta1Click(Sender: TObject);
begin
frmPlahta.show;
end;

procedure TLogoAppForm.RecepcijskaPlahtapotipih1Click(Sender: TObject);
begin
frmPlahtaTipi.show;

end;

end.

