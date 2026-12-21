unit FormPrazna;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Buttons, ExtCtrls, ComCtrls, Grids, DBGrids, StdCtrls, DBCtrls, DB, Wwdbigrd, 
  Wwdbgrid, ToolWin;

type
  TfrmPrazna = class(TForm)
    StatusBar: TStatusBar;
    pnlEdit: TPanel;
    pnlIzbira: TPanel;
    btnOk: TBitBtn;
    btnCancel: TBitBtn;
    grd: TwwDBGrid;
    procedure FormCreate(Sender: TObject);
    procedure grdDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormResize(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    { spremenljivke za manipulacijo dimenzij okna }
    FMinWidth  : Integer;  { minimalna sirina in visina okna }
    FMinHeight : Integer;
    FMaxWidth  : Integer;  { maksimalna sirina in visina okna }
    FMaxHeight : Integer;
    FTekWidth  : Integer;  { tekoca sirina okna - pred Resize }

    { ali zivajamo izbiro }
    FIzvajamoIzbiro : Boolean;
    FPrikaziModalno : Boolean;

    procedure WMGetMinMaxInfo(var Msg: Tmessage); message WM_GetMinMaxInfo;
  protected
    { -- metode, ki vplivajo na obliko prikaza na zaslonu }

    procedure PoazurirajPolozajGumbaDesno(Gumb:TControl);
    { poazurira polozaj gumba glede na spremembe dimenzije okna (desni rob) }
    procedure PoazurirajPolozajGumbaCentrirano(Gumb:TControl);
    { poazurira polozaj gumba glede na spremembe dimenzije okna (centrirano) }

    procedure Dodajanje;virtual;
    procedure Spreminjanje;virtual;
    procedure Brisanje;virtual;
  public
    { Public declarations }
    procedure Prikaz;
    { vnos podatkov s formo in dialogom }
    function Izbira:Boolean;
    { izbira podatka - vrne True, ce je izbran OK }

    function GridJePrazen:Boolean;

    property IzvajamoIzbiro : Boolean read FIzvajamoIzbiro;
    property PrikaziModalno : Boolean read FPrikaziModalno write FPrikaziModalno;
  end;

implementation

uses
  AppGlob, FormIzpisSifrantov, DataCeniki;

{$R *.DFM}

{ TfrmOsnova }

procedure TfrmPrazna.FormCreate(Sender: TObject);

begin
  FMinWidth  := Width;  { minimalna sirina in visina okna je enaka zacetni }
  FMinHeight := Height;
  FMaxWidth  := 0;       { maksimalna sirina in visina okna ni dolocena }
  FMaxHeight := 0;
  FTekWidth  := Width;
end;

function TfrmPrazna.GridJePrazen:Boolean;
begin
  Result := (grd.DataSource=nil) or
            (grd.DataSource.DataSet.EOF and grd.DataSource.DataSet.EOF);
end;

procedure TfrmPrazna.grdDblClick(Sender: TObject);
begin
{  if GridJePrazen then
    if FIzvajamoIzbiro then
      ModalResult := mrCancel
    else
      Dodajanje
  else
    if FIzvajamoIzbiro then
      ModalResult := mrOk
    else
      Spreminjanje;
}      
end;

procedure TfrmPrazna.Prikaz;
begin
  if FPrikaziModalno then
    ShowModal
  else
    Show;
end;

function TfrmPrazna.Izbira:Boolean;
begin
  Result := ShowModal=mrOk;
end;

procedure TfrmPrazna.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Shift<>[] then
    if (ssCtrl in Shift) and (Key<>VK_RETURN) then Exit;
  if Key=VK_ESCAPE then
    begin
      Key := 0;
      if FIzvajamoIzbiro then
        ModalResult := mrCancel
      else
        Close;
    end
  else if Key=VK_INSERT then
    begin
      Key := 0;
      Dodajanje;
    end
  else if Key=VK_DELETE then
    begin
      Key := 0;
      Brisanje;
    end
  else if Key=VK_RETURN then
    begin
      Key := 0;
      if GridJePrazen then
        if FIzvajamoIzbiro then
          ModalResult := mrCancel
        else
          Dodajanje
      else
        if FIzvajamoIzbiro then
          ModalResult := mrOk
        else
          Spreminjanje;
    end;
end;

procedure TfrmPrazna.FormResize(Sender: TObject);
begin
  PoazurirajPolozajGumbaCentrirano(btnOk);
  PoazurirajPolozajGumbaCentrirano(btnCancel);
  FTekWidth := Width;
end;

procedure TfrmPrazna.PoazurirajPolozajGumbaDesno(Gumb:TControl);
{ Poravnava levega roba ob redimenzioniranju zaslona glede na desni rob }
begin
  Gumb.Left := Gumb.Left + (Width-FTekWidth);  { popravimo levi rob }
end;

procedure TfrmPrazna.PoazurirajPolozajGumbaCentrirano(Gumb:TControl);
{ Poravnava levega roba ob redimenzioniranju zaslona centrirano }
begin
  Gumb.Left := Gumb.Left + (Width-FTekWidth) div 2;  { popravimo levi rob }
end;

procedure TfrmPrazna.WMGetMinMaxInfo(var Msg: Tmessage);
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

procedure TfrmPrazna.Dodajanje;
begin
end;

procedure TfrmPrazna.Spreminjanje;
begin
end;

procedure TfrmPrazna.Brisanje;
begin
end;

procedure TfrmPrazna.btnCancelClick(Sender: TObject);
begin
   ModalResult:=mrCancel;
  Close;
end;

procedure TfrmPrazna.btnOkClick(Sender: TObject);
begin
  ModalResult:=mrOk;
  Close;
end;

procedure TfrmPrazna.FormKeyPress(Sender: TObject; var Key: Char);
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
    else if (ActiveControl is TDBGrid) or (ActiveControl is TwwDBGrid)then      { if it is a TDBGrid }
      begin
(*        with TDBGrid(ActiveControl) do
          if selectedindex < (fieldcount -1) then  { increment the field }
            selectedindex := selectedindex +1
          else
            selectedindex := 0;
MARJAN ??*)            
      end
    else { if not on a TDBGrid or TDBMemo }
      begin
        Key := #0;                                 { eat enter key }
        Perform(WM_NEXTDLGCTL, 0, 0);              { move to next control }
      end;

end;

end.
