unit FormPraznaDB;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Buttons, ExtCtrls, ComCtrls, Grids, DBGrids, StdCtrls, DBCtrls, DB, Wwdbigrd, 
  Wwdbgrid, ToolWin, wwrcdvw, Wwintl;

type
  TfrmPraznaDB = class(TForm)
    StatusBar: TStatusBar;
    pnlEdit: TPanel;
    pnlIzbira: TPanel;
    btnOk: TBitBtn;
    btnCancel: TBitBtn;
    grd: TwwDBGrid;
    Label1: TLabel;
    edIsci: TEdit;
    btnNew: TSpeedButton;
    btnEdit: TSpeedButton;
    btnDelete: TSpeedButton;
    dbNav: TDBNavigator;
    grdIButton: TwwIButton;
    procedure FormCreate(Sender: TObject);
    procedure grdDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormResize(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure edIsciEnter(Sender: TObject);
    procedure grdIButtonClick(Sender: TObject);
    procedure edIsciExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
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
  AppGlob, FormIzpisSifrantov;

{$R *.DFM}

{ TfrmOsnova }

procedure TfrmPraznaDB.FormCreate(Sender: TObject);

begin
  FMinWidth  := Width;  { minimalna sirina in visina okna je enaka zacetni }
  FMinHeight := Height;
  FMaxWidth  := 0;       { maksimalna sirina in visina okna ni dolocena }
  FMaxHeight := 0;
  FTekWidth  := Width;
  grd.Options:=[dgEditing,dgTitles,dgIndicator,dgColumnResize,dgColLines,dgRowLines,dgTabs,dgRowSelect,dgAlwaysShowSelection,dgConfirmDelete,dgCancelOnExit,dgWordWrap,dgPerfectRowFit];
//  grd.Options:=[dgEditing,dgTitles,dgIndicator,dgColumnResize,dgColLines,dgRowLines,dgTabs,dgRowSelect,dgAlwaysShowSelection,dgConfirmDelete,dgCancelOnExit,dgWordWrap,dgPerfectRowFit,dgMultiSelect];

end;

function TfrmPraznaDB.GridJePrazen:Boolean;
begin
  Result := (grd.DataSource=nil) or
            (grd.DataSource.DataSet.EOF and grd.DataSource.DataSet.EOF);
end;

procedure TfrmPraznaDB.grdDblClick(Sender: TObject);
begin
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

procedure TfrmPraznaDB.Prikaz;
begin
  if FPrikaziModalno then
    ShowModal
  else
    Show;
end;

function TfrmPraznaDB.Izbira:Boolean;
begin
  Result := ShowModal=mrOk;
end;

procedure TfrmPraznaDB.FormKeyDown(Sender: TObject; var Key: Word;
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
  else if Key=VK_F1 then
    begin
      Key := 0;
      ActiveControl:=edisci;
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
      if ActiveControl = edIsci then Begin
         ActiveControl:=grd;
         Exit;
      end;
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

procedure TfrmPraznaDB.FormResize(Sender: TObject);
begin
  PoazurirajPolozajGumbaCentrirano(btnOk);
  PoazurirajPolozajGumbaCentrirano(btnCancel);
  FTekWidth := Width;
end;

procedure TfrmPraznaDB.PoazurirajPolozajGumbaDesno(Gumb:TControl);
{ Poravnava levega roba ob redimenzioniranju zaslona glede na desni rob }
begin
  Gumb.Left := Gumb.Left + (Width-FTekWidth);  { popravimo levi rob }
end;

procedure TfrmPraznaDB.PoazurirajPolozajGumbaCentrirano(Gumb:TControl);
{ Poravnava levega roba ob redimenzioniranju zaslona centrirano }
begin
  Gumb.Left := Gumb.Left + (Width-FTekWidth) div 2;  { popravimo levi rob }
end;

procedure TfrmPraznaDB.WMGetMinMaxInfo(var Msg: Tmessage);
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

procedure TfrmPraznaDB.Dodajanje;
begin
  btnNew.click;
end;

procedure TfrmPraznaDB.Spreminjanje;
begin
  btnEdit.click;
end;

procedure TfrmPraznaDB.Brisanje;
var i: Integer;
begin

if grd.datasource.dataset.CanModify then
    if MessageDlg('Brisanje po izboru !!  Nadaljujem ?',
        mtConfirmation, [mbYes, mbNo], 0) = mrYes then   begin
try

   with grd, grd.datasource.dataset do begin
     DisableControls;	{Disable controls to improve performance}
     for i:= 0 to SelectedList.Count-1 do begin
     	GotoBookmark(SelectedList.items[i]);
     	Freebookmark(SelectedList.items[i]);
        if CanModify then
     	   Delete;		{ Delete Record }
     end;
     SelectedList.clear;	{ Clear selected record list }
						{ since they are all deleted }
     EnableControls;		{ Re-enable controls }
   end;
except
end;
end; //if   
end;

procedure TfrmPraznaDB.btnCancelClick(Sender: TObject);
begin
  ModalResult:=mrCancel;
  Close;
end;

procedure TfrmPraznaDB.btnOkClick(Sender: TObject);
begin
  ModalResult:=mrOk;
  Close;
end;

procedure TfrmPraznaDB.FormKeyPress(Sender: TObject; var Key: Char);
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
    else if (ActiveControl is TDBMemo) then
      { nic }
    else if (ActiveControl is TDBGrid) or (ActiveControl is TwwDBGrid)then      { if it is a TDBGrid }
      begin
      end
    else { if not on a TDBGrid or TDBMemo }
      begin
        Key := #0;                                 { eat enter key }
        try
          Perform(WM_NEXTDLGCTL, 0, 0);              { move to next control }
        except
        end;  
      end;
end;

procedure TfrmPraznaDB.edIsciEnter(Sender: TObject);
begin
  FIzvajamoIzbiro := TRUE;
  edIsci.Clear;
  ActiveControl := edIsci;
end;

procedure TfrmPraznaDB.grdIButtonClick(Sender: TObject);
var    RecDialog: TwwRecordViewDialog;
begin
  if grd.datasource.DataSet.CanModify then Begin
  try
  RecDialog:=wwrcdvw.TwwRecordViewDialog.Create(Self);
  With RecDialog do begin
    DataSource:=grd.datasource;
    Options:=[rvoHideNavigator,rvoUseCustomControls,rvoShortenEditBox,rvoModalForm,rvoEnterToTab,rvoConfirmCancel,rvoCloseIsCancel,rvoMaximizeMemoWidth];
    Caption:='';
    Font.Size:=10;
    execute;
  end;
  finally
    RecDialog.Free;
  end;
  end; //if
end;

procedure TfrmPraznaDB.edIsciExit(Sender: TObject);
begin
  FIzvajamoIzbiro := False;
end;

procedure TfrmPraznaDB.FormShow(Sender: TObject);
begin
  ActiveControl:=grd;
end;

{ RUN TIME ZA SELECTED
The following will clear the grid's selected property and add two fields, each with a display width of 10.

with wwDBGrid1 do
begin
	Selected.Clear;
	Selected.Add('Buyer' + #9 + '10' + #9 + 'Buyer');
	Selected.Add('First Name' + #9 + '10' + #9 + 'First Name');
	ApplySelected;
end;

If useTFields is set to True, modifying the Selected property does not update the grid until the dataset is re-opened. As a result, one should normally use the Visible, Index, DisplayLabel, and DisplayWidth properties of the TField to change the field attributes during program execution.  Below is an example.

with wwDBGrid1, wwDBGrid1.DataSource.DataSet do
begin
	DisableControls;
	FieldByName('Field1').DisplayLabel := 'NewDisplayLabel';
	FieldByName('Field1').DisplayWidth := 6;
	FieldByName('Field2').Visible := False;
	FieldByName('Field3').Index := 0;
	EnableControls;
end;
}
end.
