unit FORMOSNOVAGRID2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Buttons, ExtCtrls, ComCtrls, Grids, DBGrids, StdCtrls, DBCtrls, DB, 
  DialogOsnova, DataOsnova, Wwdbigrd, Wwdbgrid, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmOsnova = class;

  TElSezGridov = class { element seznama gridov }
  private
    FOldDataChange : TDataChangeEvent;
  public
    FGrid       : TDBGrid;
    FDataModule : TdmOsnova;
    FTabela     : TFDTable;
    FDialog     : TdlgOsnova;

    constructor Create(Forma:TFrmOsnova;Grid:TDBGrid);
    procedure PoveziZDMinDlg(DM:TdmOsnova;Dlg:TdlgOsnova);
  end;

  TSeznamGridov = class(TList)
  private
    FForma : TfrmOsnova;
    function GetGrid(Indeks:Integer):TElSezGridov;
  public
    constructor Create(Forma:TFrmOsnova);
    destructor Destroy;override;
    procedure Clear;
    procedure Dodaj(Grid:TDBGrid);
    function NajdiGrid(Grid:TDBGrid):Integer;

    property Gridi[Indeks:Integer]:TElSezGridov read GetGrid; default;
  end;

  TfrmOsnovagrid2 = class(TForm)
    StatusBar: TStatusBar;
    pnlEdit: TPanel;
    pnlSort: TPanel;
    btnNew: TSpeedButton;
    btnPrint: TSpeedButton;
    btnHelp: TSpeedButton;
    btnEdit: TSpeedButton;
    btnDelete: TSpeedButton;
    edSearch: TEdit;
    lblImeSorta: TLabel;
    dbn: TDBNavigator;
    btnIzbiraKljuca: TSpeedButton;
    pnlIzbira: TPanel;
    btnCancel: TBitBtn;
    btnOk: TBitBtn;
    grd: TwwDBGrid;
    Panel3: TPanel;
    btnNew2: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    btnEdit2: TSpeedButton;
    btnDelete2: TSpeedButton;
    dbn2: TDBNavigator;
    grd2: TwwDBGrid;
    procedure FormCreate(Sender: TObject);
    procedure btnNewClick(Sender: TObject);virtual;
    procedure btnEditClick(Sender: TObject);virtual;
    procedure btnDeleteClick(Sender: TObject);virtual;
    procedure edSearchChange(Sender: TObject);
    procedure lblImeSortaClick(Sender: TObject);
    procedure grdDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdKeyPress(Sender: TObject; var Key: Char);
    procedure btnPrintClick(Sender: TObject);virtual;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormResize(Sender: TObject);
    procedure grd2DblClick(Sender: TObject);
    procedure grd2KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    { spremenljivke za manipulacijo dimenzij okna }
    FMinWidth  : Integer;  { minimalna sirina in visina okna }
    FMinHeight : Integer;
    FMaxWidth  : Integer;  { maksimalna sirina in visina okna }
    FMaxHeight : Integer;
    FTekWidth  : Integer;  { tekoca sirina okna - pred Resize }

    FBaznoIme : string;  { bazno ime objekta }
    FNacinUnicenja : Integer; { na kasen nacin se unici, ce je kreiran dinamicno }
    FOldOnDataChange : TDataChangeEvent;
    FDMKreiranDinamicno  : Boolean; { podatkovni modul je bil kreiran dinamicno }
    FKreator  : Pointer;
    { seznam gridov }
    FSeznamGridov : TSeznamGridov;

    { tekoci grid }
    FTekociGrid : Integer;
    { ali zivajamo izbiro }
    FIzvajamoIzbiro : Boolean;
    FPrikaziModalno : Boolean;

    procedure DataSourceDataChange(Sender: TObject; Field: TField);virtual;
    procedure WMGetMinMaxInfo(var Msg: Tmessage); message WM_GetMinMaxInfo;
  protected
    FMultiGrid : Boolean; { ali upostevamo vec gridov. Glej spodaj !!! }

    { dodatni gumb za izhod }
    FGumbZaIzhod : TBitBtn;

    { TE SPREMENLJIVKE SO V PROTECTED SAMO ZARADI KOMPATIBILNOSTI }
    FDataModule : TdmOsnova;
    FTabela     : TFDTable;
    FDialog     : TdlgOsnova;

    { -- metode, ki vplivajo na obliko prikaza na zaslonu }

    procedure PripraviZaslon(ZaIzb:Boolean);virtual;
    { osnovna metoda, klice spodnji dve. ZaIzb = True, ce gre za izbiro (Pick)
      in ne normalen vnos podatkov. }
    procedure PoazurirajGumbe;virtual;
    { ob spremembi poazurira statuse gumbov na formi }
    procedure PoazurirajSortnoPanelo;virtual;
    { poazurira vsebimo sortne panele ob spremebi sorta ali prikaza }
    procedure PoazurirajPolozajGumbaDesno(Gumb:TControl);
    { poazurira polozaj gumba glede na spremembe dimenzije okna (desni rob) }
    procedure PoazurirajPolozajGumbaCentrirano(Gumb:TControl);
    { poazurira polozaj gumba glede na spremembe dimenzije okna (centrirano) }

    { -- metode za povezavo z dm in dlg
         Prva se lahko uporabi, ko imamo samo en grid,
         druga je za vec gridov - obvezno jo je potrebno dedovati }

    procedure PoveziZDMinDlg;virtual;
    procedure PoveziZDMinDlgMulti(Grid:TDBGrid;var DM:TdmOsnova;var Dlg:TdlgOsnova);virtual;abstract;
    procedure PreveriPovezavoZDM;
    { Preveri ce je DM definiran. Ce ni, ga skusa definirati. }
    procedure PreveriPovezavoZDlg;
    { Preveri ce je Dlg definiran. Ce ni, ga skusa definirati. }

    { metode, ki se klicejo ob vstopu oz ob izstopu iz grida }
    procedure OnGridEnter(Sender: TObject);virtual;
    procedure OnGridExit(Sender: TObject);virtual;

    { metodi za aktivacijo oz deaktivacijo dolocenega grida }
    procedure PostaviAktivniGrid(Indeks:Integer);
    procedure DeaktivirajAktivniGrid;
  public
    { Public declarations }
    procedure Prikaz;
    { vnos podatkov s formo in dialogom }
    function Izbira:Boolean;
    { izbira podatka - vrne True, ce je izbran OK }

    function IzvediOperacijoDialoga(VrstaOperacije:Integer):Boolean;
    { Izvede operacijo nad Dialogom, ki je povezan s formo. Preveri, ce
      dialog obstaja. Ce ne obstaja, ga kreira in po operaciji unici. }

    property BaznoIme : string read FBaznoIme; { bazno ime objekta }
    property NacinUnicenja : Integer read FNacinUnicenja;
        { na kasen nacin se unici, ce je kreiran dinamicno }
    property Kreator  : Pointer read FKreator write FKreator;

    property DataModule : TdmOsnova read FDataModule write FDataModule;
    property Tabela : TFDTable read FTabela write FTabela;
    property Dialog : TdlgOsnova read FDialog write FDialog;
    property IzvajamoIzbiro : Boolean read FIzvajamoIzbiro;
    { ali upostevamo vec gridov }
    property MultiGrid : Boolean read FMultiGrid;
    property PrikaziModalno : Boolean read FPrikaziModalno write FPrikaziModalno;

    { minimalna in maksimalna sirina in visina okna }
    property MinWidth  : Integer read FMinWidth write FMinWidth;
    property MinHeight : Integer read FMinHeight write FMinHeight;
    property MaxWidth  : Integer read FMaxWidth write FMaxWidth;
    property MaxHeight : Integer read FMaxHeight write FMaxHeight;
  end;

(************************************************************************
  DELO Z MULTI GRIDI:

  Ob inicializaciji se FMultiGrid avtomatsko postavi na False.
  Ce hocemo uporabiti multi gride moramo povoziti FormCreate v naslednji
  obliki:

    procedure TfrmXXXX.FormCreate(...);
    begin
      FMultiGrid := True;
      inherited;
    end;
************************************************************************)

function PoveziFrm(var FForma:TfrmOsnova;const BaznoIme:string;Own:TComponent):Boolean;
{ Poveze in po potrebi kreira Frm. Vrne True, ce je bil kreiran dinamicno. }

var
  { Dodatne globalne spremenljivke, ki dolocajo obliko okna }
  DodajGumbZaIzhod : Boolean = False;

implementation

uses
  AppGlob, FormIzpisSifrantov;

{$R *.DFM}

function PoveziFrm(var FForma:TfrmOsnova;const BaznoIme:string;Own:TComponent):Boolean;
{ Poveze in po potrebi kreira Dlg. Vrne True, ce je bil kreiran dinamicno. }
var
  Razred   : TComponentClass;
begin
  Result := False; { ni bil dinamicno skreiran }
  { najprej preverimo ali je bil modul kreiran kje drugje }
  FForma := PoisciFormo('frm'+BaznoIme) as TfrmOsnova;
  if not Assigned(FForma) then { modula nismo nasli - poskusamo ga kreirati }
    begin
      Razred := TComponentClass(GetClass('Tfrm'+BaznoIme));
      if Razred=nil then
        raise Exception.Create('Za '+Own.Name+' ne najdem razreda za Frm'+
                               BaznoIme+' !')
      else
        begin
          TObject(FForma) := Razred.NewInstance;
          try
            FForma.Create(nil);
            case FForma.NacinUnicenja of
              nuNeUnici : Application.InsertComponent(FForma);
              nuUniciZFormo : Own.InsertComponent(FForma);
              nuUniciTakoj : FForma.Kreator := @FForma;
            end;
          except
            FForma.Free;
            FForma:= nil;
            raise Exception.Create('Za '+Own.Name+
                     ' ne morem kreirati povezave na Frm !')
          end;
        end;
      Result := True;
    end
end;

{ element seznama gridov }

constructor TElSezGridov.Create(Forma:TFrmOsnova;Grid:TDBGrid);
begin
  FGrid := Grid;
  FGrid.OnEnter := Forma.OnGridEnter;
  FGrid.OnExit  := Forma.OnGridExit;
end;

procedure TElSezGridov.PoveziZDMinDlg(DM:TdmOsnova;Dlg:TdlgOsnova);
begin
  FDataModule := DM;
  if DM<>nil then
    FTabela := DM.Tabela
  else
    FTabela := nil;
  FDialog     := Dlg;
  FGrid.DataSource := FDataModule.DataSource;
  FOldDataChange := FDataModule.DataSource.OnDataChange;
end;

{ TSeznamGridov }

constructor TSeznamGridov.Create(Forma:TFrmOsnova);
begin
  FForma := Forma;
  inherited Create;
end;

destructor TSeznamGridov.Destroy;
begin
  Clear;
  inherited Destroy;
end;

procedure TSeznamGridov.Clear;
var
  I : Integer;
begin
  for I:=0 to Count-1 do
    Gridi[I].Free;
  inherited Clear;
end;

function TSeznamGridov.GetGrid(Indeks:Integer):TElSezGridov;
begin
  if (Indeks>=0) and (Indeks<=Count-1) then
    Result := TElSezGridov(Items[Indeks])
  else
    Result := nil;
end;

procedure TSeznamGridov.Dodaj(Grid:TDBGrid);
begin
  Add(Pointer(TElSezGridov.Create(FForma,Grid)));
end;

function TSeznamGridov.NajdiGrid(Grid:TDBGrid):Integer;
var
  I : Integer;
begin
  Result := -1;
  for I:=0 to Count-1 do
    if Gridi[I].FGrid=Grid then
      begin
        Result := I;
        Exit;
      end;
end;

{ TfrmOsnova }

procedure TfrmOsnovagrid2.PoveziZDMinDlg;
begin
  FDataModule := PoisciPodatkovniModul('dm'+BaznoIme) as TdmOsnova;
  if FDataModule<>nil then
    FTabela := FDataModule.Tabela
  else
    FTabela := nil;
  FDialog     := PoisciFormo('dlg'+BaznoIme) as TdlgOsnova;
end;

procedure TfrmOsnovagrid2.PripraviZaslon(ZaIzb:Boolean);
begin
  FIzvajamoIzbiro := ZaIzb;
  pnlIzbira.Visible := ZaIzb;
  btnNew.Visible := not ZaIzb;
  btnEdit.Visible := not ZaIzb;
  btnDelete.Visible := not ZaIzb;
  PoazurirajGumbe;
  PoazurirajSortnoPanelo;
  ActiveControl := grd;
end;

procedure TfrmOsnovagrid2.PoazurirajSortnoPanelo;
begin
  edSearch.Text := '';
  if FDataModule.SteviloSortov>0 then
    begin
      btnIzbiraKljuca.Enabled := FDataModule.SteviloSortov>1;
      lblImeSorta.Caption := FDataModule.ImeTekocegaSorta;
    end
  else
    begin
      btnIzbiraKljuca.Enabled := False;
      lblImeSorta.Caption := '';
    end
end;

procedure TfrmOsnovagrid2.PoazurirajGumbe;
var
  Prazna : Boolean;
begin
  Prazna := FDataModule.Tabela.EOF and FDataModule.Tabela.BOF;
  btnEdit.Enabled   := not Prazna and FDataModule.LahkoEditiramoTekociZapis(False);
  btnDelete.Enabled := not Prazna and FDataModule.LahkoBrisemoTekociZapis(False);
end;

procedure TfrmOsnovagrid2.DataSourceDataChange(Sender: TObject; Field: TField);
begin
  if Assigned(FOldOnDataChange) then
    FOldOnDataChange(Sender,Field);
  PoazurirajGumbe;
end;

procedure TfrmOsnovagrid2.PreveriPovezavoZDM;
{ Preveri ce je DM definiran. Ce ni, ga skusa definirati. }
begin
  if not Assigned(FDataModule) then
    FDMKreiranDinamicno := DataOsnova.PoveziDM(FDataModule,BaznoIme,Self);
end;

procedure TfrmOsnovagrid2.PreveriPovezavoZDLG;
{ Preveri ce je Dlg definiran. Ce ni, ga skusa definirati. }
begin
  if not Assigned(FDialog) then
    PoveziDlg(FDialog,BaznoIme,Self);
end;

procedure TfrmOsnovagrid2.FormCreate(Sender: TObject);
var
  I   : Integer;
  DM  : TdmOsnova;
  Dlg : TdlgOsnova;

begin
  FMinWidth  := Width;  { minimalna sirina in visina okna je enaka zacetni }
  FMinHeight := Height;
  FMaxWidth  := 0;       { maksimalna sirina in visina okna ni dolocena }
  FMaxHeight := 0;
  FTekWidth  := Width;

  FBaznoIme := DolociBaznoIme(Name,'frm','');
  FSeznamGridov := TSeznamGridov.Create(Self);
  FDMKreiranDinamicno := False;
  FNacinUnicenja := PrivzetiNacinUnicenja;
  FTekociGrid := -1;

  if FMultiGrid then
    begin
      for I := 0 to ControlCount -1 do
        if (Controls[I] is TDBGrid) and (Pos(Controls[I].Name,'grd')>0) then
          FSeznamGridov.Dodaj(TDBGrid(Controls[I]));

      if FSeznamGridov.Count=0 then
        raise Exception.Create('Forma '+Name+' nima grida !')
      else
        begin
          for I:=0 to FSeznamGridov.Count-1 do
            begin
              PoveziZDMinDlgMulti(FSeznamGridov[I].FGrid,DM,Dlg);
              FSeznamGridov[I].PoveziZDMinDlg(DM,Dlg);
            end;
        end;
      PostaviAktivniGrid(0);
    end
  else { en grid }
    begin
      PoveziZDMinDlg;
      PreveriPovezavoZDM;
      FOldOnDataChange := FDataModule.DataSource.OnDataChange;
      FDataModule.DataSource.OnDataChange := DataSourceDataChange;
      dbn.DataSource := FDataModule.DataSource;
      grd.DataSource := FDataModule.DataSource;
    end;
  { Dodatne zahteve }
  if DodajGumbZaIzhod then { dodatni gumb za izhod }
    begin
      FGumbZaIzhod := TBitBtn.Create(Self);
      with FGumbZaIzhod do
        begin
          Parent  := pnlSort;
          Kind    := bkClose;
          Caption := 'Izhod';
          Top     := 4;
          TabStop := False;
        end;
      FGumbZaIzhod.Left := pnlSort.Width-80;
    end;
end;

procedure TfrmOsnovagrid2.PostaviAktivniGrid(Indeks:Integer);
begin
  if Indeks<>FTekociGrid then
    begin
      DeaktivirajAktivniGrid;
      if Indeks>=0 then
        with FSeznamGridov[Indeks] do
          begin
            FOldOnDataChange := FDataModule.DataSource.OnDataChange;
            FDataModule.DataSource.OnDataChange := DataSourceDataChange;
            dbn.DataSource := FDataModule.DataSource;
            Self.FDataModule := FDataModule;
            Self.FTabela     := FTabela;
            Self.FDialog     := FDialog;
            if not FGrid.Focused and Visible then
              FGrid.SetFocus;
          end;
      PoazurirajSortnoPanelo;
      FTekociGrid := Indeks;
    end;
end;

procedure TfrmOsnovagrid2.DeaktivirajAktivniGrid;
begin
  if FTekociGrid>=0 then
    begin
      with FSeznamGridov[FTekociGrid] do
        begin
          FDataModule.DataSource.OnDataChange := FOldDataChange;
          dbn.DataSource   := nil;
          Self.FDataModule := nil;
          Self.FTabela     := nil;
          Self.FDialog     := nil;
          FTekociGrid      := -1;
          PoazurirajSortnoPanelo;
        end;
    end;
end;

procedure TfrmOsnovagrid2.btnNewClick(Sender: TObject);
begin
  if btnNew.Enabled then
    if FDataModule.LahkoDodajamoNovZapis(True) then
      IzvediOperacijoDialoga(voDodajanje);
end;

procedure TfrmOsnovagrid2.btnEditClick(Sender: TObject);
begin
  if btnEdit.Enabled then
    if FDataModule.LahkoEditiramoTekociZapis(True) then
      IzvediOperacijoDialoga(voSpreminjanje);
end;

procedure TfrmOsnovagrid2.btnDeleteClick(Sender: TObject);
begin
  if btnDelete.Enabled then
    if FDataModule.LahkoBrisemoTekociZapis(True) then
      SplosnoBrisanje(FDataModule.Tabela,'Brisem tekoci zapis ?');
end;

procedure TfrmOsnovagrid2.edSearchChange(Sender: TObject);
begin
  if not FMultiGrid or (FTekociGrid>=0) then
    if FDataModule<>nil then
      if not FDataModule.Search(Trim(edSearch.Text)) then
        edSearch.Text := '';
end;

procedure TfrmOsnovagrid2.lblImeSortaClick(Sender: TObject);
begin
  FDataModule.SpremembaSorta;
  PoazurirajSortnoPanelo;
end;

procedure TfrmOsnovagrid2.grdDblClick(Sender: TObject);
begin
  if FdataModule.Tabela.EOF and FdataModule.Tabela.BOF then
    if FIzvajamoIzbiro then
      ModalResult := mrCancel
    else
      btnNewClick(Sender)
  else
    if FIzvajamoIzbiro then
      ModalResult := mrOk
    else
      btnEditClick(Sender);
end;

procedure TfrmOsnovagrid2.Prikaz;
begin
  PreveriPovezavoZDM;
  PripraviZaslon(False);
  if FPrikaziModalno then
    ShowModal
  else
    Show;
end;

function TfrmOsnovagrid2.Izbira:Boolean;
begin
  PreveriPovezavoZDM;
  PripraviZaslon(True);
  Result := ShowModal=mrOk;
end;

procedure TfrmOsnovagrid2.OnGridEnter(Sender: TObject);
begin
  PostaviAktivniGrid(FSeznamGridov.NajdiGrid(Sender as TDBGrid));
end;

procedure TfrmOsnovagrid2.OnGridExit(Sender: TObject);
begin
  DeaktivirajAktivniGrid;
end;

procedure TfrmOsnovagrid2.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if MultiGrid and (FTekociGrid<0) then Exit;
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
      btnNewClick(Sender);
    end
  else if Key=VK_DELETE then
    begin
      Key := 0;
      btnDeleteClick(Sender);
    end
  else if Key=VK_RETURN then
    begin
      Key := 0;
      if FDataModule.Tabela.EOF and FDataModule.Tabela.BOF then
        if FIzvajamoIzbiro then
          ModalResult := mrCancel
        else
          btnNewClick(Sender)
      else
        if FIzvajamoIzbiro then
          ModalResult := mrOk
        else
          btnEditClick(Sender);
    end;
end;

procedure TfrmOsnovagrid2.grdKeyPress(Sender: TObject; var Key: Char);
begin
  if pnlSort.Visible then
    begin
      if Key = #8 then { BS }
        begin
          if edSearch.Text<>'' then
            edSearch.Text := Copy(edSearch.Text,1,Length(edSearch.Text)-1);
          Key := #0;
        end
      else if FDataModule.IsValidSearchKey(Key) then
        begin
          edSearch.Text := edSearch.Text+Key;
          Key := #0;
        end;
    end;
end;

procedure TfrmOsnovagrid2.btnPrintClick(Sender: TObject);
var
  Izpis : TFrmIzpisSifrantov;
begin
  Izpis := TFrmIzpisSifrantov.Create(Self);
  try
    Izpis.PripravaIzGrida(grd,Caption);
    Visible := False;
    Izpis.Preview;
    Visible := True;
  finally
    Izpis.Release;
  end;
end;

function TfrmOsnovagrid2.IzvediOperacijoDialoga(VrstaOperacije:Integer):Boolean;
{ Izvede operacijo nad Dialogom, ki je povezan s formo. Preveri, ce
  dialog obstaja. Ce ne obstaja, ga kreira in po operaciji unici. }
begin
  PreveriPovezavoZDlg;
  Result  := FDialog.IzvediOperacijo(VrstaOperacije);
end;

procedure TfrmOsnovagrid2.FormClose(Sender: TObject; var Action: TCloseAction);
type
  PPointer = ^Pointer;
begin
  if FDMKreiranDinamicno then
    begin
      FDMKreiranDinamicno := False;
      if FDataModule.Owner = nil then { DM se mora uniciti takoj }
        begin
          FDataModule.Free;
          FDataModule := nil;
        end;
    end;
  if FKreator<>nil then { forma je bila kreirana dinamicno }
    begin
      Action := caFree;
      PPointer(FKreator)^ := nil;
    end;
{ else pustimo default nastavljeno vrednost }
end;

procedure TfrmOsnovagrid2.FormResize(Sender: TObject);
begin
  PoazurirajPolozajGumbaDesno(btnPrint);
  PoazurirajPolozajGumbaDesno(btnHelp);
  if FGumbZaIzhod<>nil then
    PoazurirajPolozajGumbaDesno(FGumbZaIzhod);
  PoazurirajPolozajGumbaCentrirano(btnOk);
  PoazurirajPolozajGumbaCentrirano(btnCancel);
  FTekWidth := Width;
end;

procedure TfrmOsnovagrid2.PoazurirajPolozajGumbaDesno(Gumb:TControl);
{ Poravnava levega roba ob redimenzioniranju zaslona glede na desni rob }
begin
  Gumb.Left := Gumb.Left + (Width-FTekWidth);  { popravimo levi rob }
end;

procedure TfrmOsnovagrid2.PoazurirajPolozajGumbaCentrirano(Gumb:TControl);
{ Poravnava levega roba ob redimenzioniranju zaslona centrirano }
begin
  Gumb.Left := Gumb.Left + (Width-FTekWidth) div 2;  { popravimo levi rob }
end;

procedure TfrmOsnovagrid2.WMGetMinMaxInfo(var Msg: Tmessage);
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

procedure TfrmOsnovagrid2.grd2DblClick(Sender: TObject);
begin
  if FdataModule.Tabela.EOF and FdataModule.Tabela.BOF then
    if FIzvajamoIzbiro then
      ModalResult := mrCancel
    else
      btnNewClick(Sender)
  else
    if FIzvajamoIzbiro then
      ModalResult := mrOk
    else
      btnEditClick(Sender);

end;

procedure TfrmOsnovagrid2.grd2KeyPress(Sender: TObject; var Key: Char);
begin
  if pnlSort.Visible then
    begin
      if Key = #8 then { BS }
        begin
          if edSearch.Text<>'' then
            edSearch.Text := Copy(edSearch.Text,1,Length(edSearch.Text)-1);
          Key := #0;
        end
      else if FDataModule.IsValidSearchKey(Key) then
        begin
          edSearch.Text := edSearch.Text+Key;
          Key := #0;
        end;
    end;

end;

end.
