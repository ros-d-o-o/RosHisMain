unit FormEmpty;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls;

type
  TfrmEmpty = class(TForm)
    StatusBar: TStatusBar;
    pnlButtons: TPanel;
    btnOk: TBitBtn;
    btnCancel: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnOkClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
    procedure WMGetMinMaxInfo(var Msg: Tmessage); message WM_GetMinMaxInfo;
  protected
    { spremenljivke za manipulacijo dimenzij okna }
    FMinWidth  : Integer;  { minimalna sirina in visina okna }
    FMinHeight : Integer;
    FMaxWidth  : Integer;  { maksimalna sirina in visina okna }
    FMaxHeight : Integer;
    FCurrWidth : Integer;  { tekoca sirina okna - pred Resize }

    { avtomatsko sproscanje ob zapiranju }
    FCreator     : Pointer;   { kazalec na spremenljivko, ki nosi formo }
    FFreeOnClose : Boolean;   { ali se naj ob zapiranju forma unici }

    { stanje prikaza }
    FShowingModal : Boolean;  { ali je bil forma poklicana s show modal }

    { za ugotavljanje ali se je kaj spremenilo }
    FModified : Boolean;

    procedure KeyDown(var Key: Word; Shift: TShiftState); override;

    { Inicializacija vecjezicnosti }
    procedure InitMultiLanguage;virtual;

    { shranjevanje konfiguracije forme }
    function  FormModified:Boolean;virtual;
    procedure SaveConfiguration;virtual;
    procedure LoadConfiguration;virtual;
  public
    { Public declarations }
    procedure ReallignControlRight(Control:TControl);
    { poazurira polozaj gumba glede na spremembe dimenzije okna (desni rob) }
    procedure ReallignControlCenter(Control:TControl);
    { poazurira polozaj gumba glede na spremembe dimenzije okna (centrirano) }

    function Show:Integer;virtual;
    function ShowModal:Integer;virtual;

    { avtomatsko sproscanje ob zapiranju }
    { kazalec na spremenljivko, ki nosi formo }
    property Creator : Pointer read FCreator write FCreator;
    { ali se naj ob zapiranju forma unici }
    property FreeOnClose : Boolean read FFreeOnClose write FFreeOnClose;
  end;

var
  frmEmpty: TfrmEmpty;

procedure ProcessFormKeyPress(Sender: TObject;var Key: Char);

implementation
uses
  AppGlob, DBCtrls, DBGrids;

{$R *.DFM}

procedure ProcessFormKeyPress(Sender: TObject;var Key: Char);
begin
  if Key = #10 then
    begin
      Key := #0;
      exit;
    end
  else if Key <> #13 then
    Exit;                           { if isnt's an enter key }
  with Sender as TForm do
    if (ActiveControl is TDBLookupComboBox) and TDBLookupComboBox(ActiveControl).ListVisible then
      { nic }
//    else if (ActiveControl is TComboBox) and TComboBox(ActiveControl).ListVisible then
//      { nic }
    else if (ActiveControl is TDBMemo) then
      { nic }
    else if (ActiveControl is TDBGrid) then      { if it is a TDBGrid }
      begin
        with TDBGrid(ActiveControl) do
          if selectedindex < (fieldcount -1) then  { increment the field }
            selectedindex := selectedindex +1
          else
            selectedindex := 0;
      end
    else { if not on a TDBGrid or TDBMemo }
      begin
        Key := #0;                                 { eat enter key }
        Perform(WM_NEXTDLGCTL, 0, 0);              { move to next control }
      end;
end;

procedure TfrmEmpty.FormCreate(Sender: TObject);
begin
  FMinWidth  := Width;  { minimalna sirina in visina okna je enaka zacetni }
  FMinHeight := Height;
  FMaxWidth  := 0;       { maksimalna sirina in visina okna ni dolocena }
  FMaxHeight := 0;
  FCurrWidth := Width;
  InitMultilanguage;
  LoadConfiguration;
  Application.ProcessMessages;
end;

procedure TfrmEmpty.FormResize(Sender: TObject);
begin
  ReallignControlCenter(btnOk);
  ReallignControlCenter(btnCancel);
  FCurrWidth := Width;
  FModified := True; { ??? }
end;

function TfrmEmpty.Show:Integer;
begin
  FShowingModal := False;
  inherited Show;
  Result := ModalResult;
end;

function TfrmEmpty.ShowModal:Integer;
begin
  FShowingModal := True;
  Result := inherited ShowModal;
end;

procedure TfrmEmpty.ReallignControlRight(Control:TControl);
{ Poravnava levega roba ob redimenzioniranju zaslona glede na desni rob }
begin
  Control.Left := Control.Left + (Width-FCurrWidth);  { popravimo levi rob }
end;

procedure TfrmEmpty.ReallignControlCenter(Control:TControl);
{ Poravnava levega roba ob redimenzioniranju zaslona centrirano }
begin
  Control.Left := Control.Left + (Width-FCurrWidth) div 2;  { popravimo levi rob }
end;

procedure TfrmEmpty.WMGetMinMaxInfo(var Msg: Tmessage);
begin
  inherited;
  with PMinMaxInfo(MSG.lparam)^ do
    begin
      with ptMinTrackSize do
        begin
          if FMinWidth<>0 then
            X := FMinWidth;
          if FMinHeight<>0 then
            Y := FMinHeight;
        end;
      with ptMaxTrackSize do
        begin
          if FMaxWidth<>0 then
            X := FMaxWidth;
          if FMaxHeight<>0 then
            Y := FMaxHeight;
        end;
    end;
end;

procedure TfrmEmpty.FormClose(Sender: TObject; var Action: TCloseAction);
type
  PPointer = ^Pointer;
begin
  if FFreeOnClose then
    begin
      Action := caFree;
      if FCreator<>nil then { obstaja kreator }
        PPointer(FCreator)^ := nil;
    end;
end;

procedure TfrmEmpty.KeyDown(var Key: Word; Shift: TShiftState);
begin
  if pnlButtons.Visible and btnOk.Enabled and (ssCtrl in Shift) and (Key=VK_RETURN) then
    begin
      btnOkClick(Self);
      Key := 0;
    end
  else
    inherited;
end;

procedure TfrmEmpty.btnOkClick(Sender: TObject);
begin
  ModalResult := mrOk;
  if not FShowingModal then
    Close;
end;

procedure TfrmEmpty.btnCancelClick(Sender: TObject);
begin
  ModalResult := mrCancel;
  if not FShowingModal then
    Close;
end;

procedure TfrmEmpty.FormKeyPress(Sender: TObject; var Key: Char);
begin
  ProcessFormKeyPress(Sender,Key);
end;

procedure TfrmEmpty.InitMultiLanguage;
{ Inicializacija vecjezicnosti }
begin
  BindMultiLanguage(Self);
end;

procedure TfrmEmpty.FormDestroy(Sender: TObject);
begin
  UnBindMultiLanguage(Self);
  if FormModified then
    SaveConfiguration;
end;

function TfrmEmpty.FormModified:Boolean;
begin
  Result := False;
end;

procedure TfrmEmpty.SaveConfiguration;
begin
end;

procedure TfrmEmpty.LoadConfiguration;
begin
end;

end.
