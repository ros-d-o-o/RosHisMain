unit Main;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,
  Forms, Dialogs, StdCtrls, Buttons, ExtCtrls, Menus, ComCtrls,
  Mapi, MipsStrs, MipsHelp, dfVizitk;

type
  TMainForm = class(TForm)
    StatusLine: TStatusBar;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    PrintDialog: TPrintDialog;
    PrintSetupDialog: TPrinterSetupDialog;
    ovOsnovna: TPanel;
    SpeedButton1: TSpeedButton;  { &New }
    SpeedButton2: TSpeedButton;  { &Tile }
    SpeedButton3: TSpeedButton;  { &Cascade }
    SpeedButton4: TSpeedButton;  { &Arrange All }
    SpeedButton5: TSpeedButton;  { &Contents }
    SpeedButton6: TSpeedButton;  { &Print... }
    SpeedButton7: TSpeedButton;
    GlavniMenu: TMainMenu;
    miDatoteka: TMenuItem;
    miDatotekaZapri: TMenuItem;
    MenuItem1: TMenuItem;
    miDatotekaSpremembagesla: TMenuItem;
    MenuItem2: TMenuItem;
    miDatotekaTiskaj: TMenuItem;
    miDatotekaPoslji: TMenuItem;
    MenuItem3: TMenuItem;
    miDatotekaIzhod: TMenuItem;
    miSeznami: TMenuItem;
    miPotniNalogi: TMenuItem;
    N5: TMenuItem;
    miSeznamiSifranti: TMenuItem;
    miOrodja: TMenuItem;
    miOrodjaPomeri: TMenuItem;
    miOrodjaMoznosti: TMenuItem;
    miPomoc: TMenuItem;
    miPomocVsebina: TMenuItem;
    miPomocPomocO: TMenuItem;
    MenuItem4: TMenuItem;
    miPomocTehnicnaPodpora: TMenuItem;
    miPomocVizitka: TMenuItem;
    popOrodneVrstice: TPopupMenu;
    BtnPomocVsebina: TSpeedButton;
    BtnDatotekaPoslji: TSpeedButton;
    NastavitevTiskalnika: TMenuItem;
    ovSeznami: TPanel;  { E&xit }
    procedure FormCreate(Sender: TObject);
    procedure ShowHint(Sender: TObject);
    procedure WindowTile(Sender: TObject);
    procedure WindowCascade(Sender: TObject);
    procedure WindowArrange(Sender: TObject);
    procedure miDatotekaPosljiClick(Sender: TObject);
    procedure miDatotekaIzhodClick(Sender: TObject);
    procedure miPomocVizitkaClick(Sender: TObject);
    procedure miOrodjaPomeriClick(Sender: TObject);
    procedure miPomocTehnicnaPodporaClick(Sender: TObject);
    procedure miPomocVsebinaClick(Sender: TObject);
    procedure miPomocPomocOClick(Sender: TObject);
    procedure miDatotekaSpremembageslaClick(Sender: TObject);
    procedure NastavitevTiskalnikaClick(Sender: TObject);
    procedure popOrodneVrsticePopup(Sender: TObject);
    procedure miDatotekaZapriClick(Sender: TObject);
  private
    OrodneVrstice : TList;
    HandleAktivnegaOkna : HWND;
    AktivnaForma : TForm;
    procedure WMActivate(var Msg: TWMActivate); message WM_ACTIVATE;
    procedure PostaviAktivnoGF(Sender: TObject);
    procedure miPopOrodneVrsticeClick(Sender: TObject);
  public
    { Public declarations }
  end;

var
  MainForm: TMainForm;

implementation

{$R *.DFM}

procedure TMainForm.FormCreate(Sender: TObject);
begin
  Application.OnHint := ShowHint;
  Screen.OnActiveFormChange := PostaviAktivnoGF;
  HandleAktivnegaOkna := 0;
  AktivnaForma := nil;
  OrodneVrstice := TList.Create;
  OrodneVrstice.Add(ovOsnovna);
  OrodneVrstice.Add(ovSeznami);
end;

procedure TMainForm.ShowHint(Sender: TObject);
begin
  StatusLine.SimpleText := Application.Hint;
(*
  if (Screen.ActiveForm is TfrmFormaSTabelo) and
     TfrmFormaSTabelo(Screen.ActiveForm).StatusnaVrstica.Visible then begin
    TfrmFormaSTabelo(Screen.ActiveForm).StatusnaVrstica.SimpleText := Application.Hint;
  end else
    StatusnaVrstica.SimpleText := Application.Hint;
*)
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

procedure TMainForm.miDatotekaPosljiClick(Sender: TObject);
var
  MapiMessage: TMapiMessage;
  MError: Cardinal;
begin
  with MapiMessage do
  begin
    ulReserved := 0;
    lpszSubject := nil;
    lpszNoteText := PChar('aaa');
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

var
  MapiMessage: TMapiMessage;
  MError: Cardinal;
begin
  with MapiMessage do
  begin
    ulReserved := 0;
    lpszSubject := nil;
    lpszNoteText := PChar('aaa');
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

procedure TMainForm.miDatotekaIzhodClick(Sender: TObject);
begin
  Close;
end;

procedure TMainForm.miOrodjaPomeriClick(Sender: TObject);
begin
  popOrodneVrstice.Popup(Left-Font.Height*6,Top-Font.Height*4);
end;

procedure TMainForm.miPomocVizitkaClick(Sender: TObject);
var
  frmVizitka : TfrmVizitka;
begin
  frmVizitka := TfrmVizitka.Create(self);
  try
    frmVizitka.ShowModal;
  finally
    frmVizitka.Release;
  end;
end;

procedure TMainForm.miPomocTehnicnaPodporaClick(Sender: TObject);
begin
  Application.HelpContext(hcTehnicnaPodpora);
end;

procedure TMainForm.miPomocVsebinaClick(Sender: TObject);
begin
  Application.HelpContext(hcVsebina);
end;

procedure TMainForm.miPopOrodneVrsticeClick(Sender: TObject);
begin
  with Sender as TMenuItem do begin
    Checked := not Checked;
    TPanel(OrodneVrstice.Items[MenuIndex]).Visible := Checked;
  end;
end;

procedure TMainForm.popOrodneVrsticePopup(Sender: TObject);
var
  x : integer;
  TmpMenuItem : TMenuItem;
begin
  {ce popup menu se nima vrstic}
  if popOrodneVrstice.Items.Count = 0 then
    with popOrodneVrstice do begin
      for x := 0 to OrodneVrstice.Count - 1 do begin
        TmpMenuItem := TMenuItem.Create(PopOrodneVrstice);
        TmpMenuItem.Caption := TPanel(OrodneVrstice.Items[x]).Caption;
        TmpMenuItem.Checked := TPanel(OrodneVrstice.Items[x]).Visible;
        TmpMenuItem.OnClick := miPopOrodneVrsticeClick;
        Items.Add(TmpMenuItem);
      end;
    end;
end;

procedure TMainForm.WMActivate(var Msg: TWMActivate);
begin
  with Msg do begin
    if ActiveWindow <> Handle then
      HandleAktivnegaOkna := ActiveWindow;
  end;
end;

procedure TMainForm.miDatotekaZapriClick(Sender: TObject);
begin
  {potrebno je obdelati se primer, ko aktivno
   gf zapremo }
  try
    if Assigned(AktivnaForma) then
      AktivnaForma.Close;
  finally
    AktivnaForma := nil;
    miDatotekaZapri.Enabled := false;
  end;
end;

procedure TMainForm.PostaviAktivnoGF(Sender: TObject);
begin
(*
  if Screen.ActiveForm is TFrmFormaSTabelo then begin
    AktivnaForma := Screen.ActiveForm;
    miDatotekaZapri.Enabled := true;
  end;
*)
end;

procedure TMainForm.miPomocPomocOClick(Sender: TObject);
begin
  { .. }
end;

procedure TMainForm.miDatotekaSpremembageslaClick(Sender: TObject);
begin
 { .. }
end;

procedure TMainForm.NastavitevTiskalnikaClick(Sender: TObject);
begin
  PrintSetupDialog.Execute;
end;

end.
