unit FormOsnova;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Buttons, ExtCtrls, ComCtrls, Grids, DBGrids, StdCtrls, DBCtrls, DB, 
  DialogOsnova, DataOsnova, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TfrmOsnova = class(TForm)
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
    grd: TDBGrid;
    dbn: TDBNavigator;
    btnIzbiraKljuca: TSpeedButton;
    pnlIzbira: TPanel;
    btnOk: TBitBtn;
    btnCancel: TBitBtn;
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
    procedure FormDestroy(Sender: TObject);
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

    { ali zivajamo izbiro }
    FIzvajamoIzbiro : Boolean;
    FPrikaziModalno : Boolean;

    procedure WMGetMinMaxInfo(var Msg: Tmessage); message WM_GetMinMaxInfo;
  protected
    { dodatni gumb za izhod }
    FGumbZaIzhod : TBitBtn;

    { TE SPREMENLJIVKE SO V PROTECTED SAMO ZARADI KOMPATIBILNOSTI }
    FDataModule : TdmOsnova;
    FTabela     : TFDTable;
    FDialog     : TdlgOsnova;

    { -- metode, ki vplivajo na obliko prikaza na zaslonu }

    procedure PripraviZaslon(TipPrikaza:Integer);virtual;
    { Osnovna metoda, klice spodnji dve. TipPrikaza: 0 - normalni vnos,
      1 - izbira brez moznosti spreminjanja, 2 - izbira s spreminjanjem }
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

    procedure PreveriPovezavoZDM;
    { Preveri ce je DM definiran. Ce ni, ga skusa definirati. }
    procedure PostaviPovezavoZDM;virtual;
    { Postavi povezavo med vsebino Forme in DM }
    procedure PrekiniPovezavoZDM;
    { Prekine povezavo z DM. }
    procedure PreveriPovezavoZDlg;
    { Preveri ce je Dlg definiran. Ce ni, ga skusa definirati. }
    procedure InitMultiLanguage;virtual;
    { Inicializacija vecjezicnosti }
    procedure DataSourceDataChange(Sender: TObject; Field: TField);virtual;
  public
    { Public declarations }
    procedure Prikaz;
    { vnos podatkov s formo in dialogom }
    function Izbira:Boolean;
    { izbira podatka - vrne True, ce je izbran OK }
    function IzbiraSSpreminjanjem:Boolean;
    { izbira podatka - vrne True, ce je izbran OK. Omogoca spreminjanje podatkov. }

    function IzvediOperacijoDialoga(VrstaOperacije:Integer):Boolean;
    { Izvede operacijo nad Dialogom, ki je povezan s formo. Preveri, ce
      dialog obstaja. Ce ne obstaja, ga kreira in po operaciji unici. }

    property BaznoIme : string read FBaznoIme; { bazno ime objekta }
    property NacinUnicenja : Integer read FNacinUnicenja write FNacinUnicenja;
        { na kasen nacin se unici, ce je kreiran dinamicno }
    property Kreator  : Pointer read FKreator write FKreator;

    property DataModule : TdmOsnova read FDataModule write FDataModule;
    property Tabela : TFDTable read FTabela write FTabela;
    property Dialog : TdlgOsnova read FDialog write FDialog;
    property IzvajamoIzbiro : Boolean read FIzvajamoIzbiro;
    { ali upostevamo vec gridov }
    property PrikaziModalno : Boolean read FPrikaziModalno write FPrikaziModalno;

    { minimalna in maksimalna sirina in visina okna }
    property MinWidth  : Integer read FMinWidth write FMinWidth;
    property MinHeight : Integer read FMinHeight write FMinHeight;
    property MaxWidth  : Integer read FMaxWidth write FMaxWidth;
    property MaxHeight : Integer read FMaxHeight write FMaxHeight;
  end;

function PoveziFrm(var FForma:TfrmOsnova;const BaznoIme:string;Own:TComponent):Boolean;
{ Poveze in po potrebi kreira Frm. Vrne True, ce je bil kreiran dinamicno. }
procedure PrikaziFrm(var DM:TdmOsnova;const BaznoIme:string;Own:TComponent;Modalno:Boolean);
{ Poveze in po potrebi kreira Frm ter klice prikaz. }

function PoveziFrmEx(var FForma:TfrmOsnova;const BaznoIme:string;Own:TComponent;Nacin: Integer):Boolean;
{ Poveze in po potrebi kreira Frm. Vrne True, ce je bil kreiran dinamicno. }
procedure PrikaziFrmEx(var DM:TdmOsnova;var Forma:TfrmOsnova;const BaznoIme:string;Own:TComponent;Modalno:Boolean);
{ Poveze in po potrebi kreira Frm ter klice prikaz. }

var
  { Dodatne globalne spremenljivke, ki dolocajo obliko okna }
  DodajGumbZaIzhod : Boolean = False;

implementation

uses
  AppGlob, FormIzpisSifrantov, UnitPrevod;

{$R *.DFM}

function PoveziFrm(var FForma:TfrmOsnova;const BaznoIme:string;Own:TComponent):Boolean;
{ Poveze in po potrebi kreira Frm. Vrne True, ce je bil kreiran dinamicno. }

var
  Razred   : TComponentClass;
begin
  Result := False; { ni bil dinamicno skreiran }
  if FForma<>nil then Exit;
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
    end;
end;

procedure PrikaziFrm(var DM:TdmOsnova;const BaznoIme:string;Own:TComponent;Modalno:Boolean);
{ Poveze in po potrebi kreira Frm ter klice prikaz. }
var
  FForma : TfrmOsnova;
  Dinamicno : Boolean;
begin
  Screen.Cursor := crHourglass;                 { Show hourglass cursor }
  try
    Dinamicno := False;
    if DM=nil then
      Dinamicno := PoveziDM(DM,BaznoIme,Own);
    FForma := nil;
    PoveziFrm(FForma,BaznoIme,Own);
    if FForma<>nil then
      begin
        if Dinamicno then
          begin
            FForma.FDMKreiranDinamicno := True;
            FForma.Kreator := @DM;
          end;
        FForma.PrikaziModalno := Modalno;
        FForma.Prikaz;
      end;
  finally
    Screen.Cursor := crDefault;                  { Always restore to normal }
  end;
end;


function PoveziFrmEx(var FForma:TfrmOsnova;const BaznoIme:string;Own:TComponent;Nacin: Integer):Boolean;
{ Poveze in po potrebi kreira Frm. Vrne True, ce je bil kreiran dinamicno. }

var
  Razred   : TComponentClass;
begin
  Result := False; { ni bil dinamicno skreiran }
  if FForma<>nil then Exit;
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
            FForma.NacinUnicenja := Nacin;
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
    end;
end;


procedure PrikaziFrmEx(var DM:TdmOsnova;var Forma:TfrmOsnova;const BaznoIme:string;Own:TComponent;Modalno:Boolean);
{ Poveze in po potrebi kreira Frm ter klice prikaz. }
var
  Dinamicno : Boolean;
begin
  Screen.Cursor := crHourglass;                 { Show hourglass cursor }
  try
    Dinamicno := False;
    if DM=nil then
      Dinamicno := PoveziDM(DM,BaznoIme,Own);
    PoveziFrm(Forma,BaznoIme,Own);
    if Forma<>nil then
      begin
        if Dinamicno then
          begin
            Forma.FDMKreiranDinamicno := True;
            Forma.Kreator := @DM;
          end;
        if Forma.NacinUnicenja = nuUniciTakoj then
          Modalno := True;
        Forma.PrikaziModalno := Modalno;
        Forma.Prikaz;
        Forma := Nil;
      end;
  finally
    Screen.Cursor := crDefault;                  { Always restore to normal }
  end;
end;

{ TfrmOsnova }

procedure TfrmOsnova.PoveziZDMinDlg;
begin
  FDataModule := PoisciPodatkovniModul('dm'+BaznoIme) as TdmOsnova;
  if FDataModule<>nil then
    FTabela := FDataModule.Tabela
  else
    FTabela := nil;
  FDialog := PoisciFormo('dlg'+BaznoIme) as TdlgOsnova;
end;

procedure TfrmOsnova.PripraviZaslon(TipPrikaza:Integer);
{ Osnovna metoda, klice spodnji dve. TipPrikaza: 0 - normalni vnos,
  1 - izbira brez moznosti spreminjanja, 2 - izbira s spreminjanjem }
begin
  FIzvajamoIzbiro := TipPrikaza>0;
  pnlIzbira.Visible := FIzvajamoIzbiro;
  btnNew.Visible := TipPrikaza<>1;
  btnEdit.Visible := TipPrikaza<>1;
  btnDelete.Visible := TipPrikaza<>1;
  PoazurirajGumbe;
  PoazurirajSortnoPanelo;
  ActiveControl := grd;
end;

procedure TfrmOsnova.PoazurirajSortnoPanelo;
begin
  edSearch.Clear;
  if FDataModule.SteviloSortov>0 then
    begin
      pnlSort.Visible := True;
      btnIzbiraKljuca.Enabled := FDataModule.SteviloSortov>1;
      lblImeSorta.Caption := FDataModule.ImeTekocegaSorta;
    end
  else
    begin
      pnlSort.Visible := False;
      btnIzbiraKljuca.Enabled := False;
      lblImeSorta.Caption := '';
    end
end;

procedure TfrmOsnova.PoazurirajGumbe;
var
  Prazna : Boolean;
begin
  Prazna := FDataModule.Tabela.EOF and FDataModule.Tabela.BOF;
  btnEdit.Enabled   := not Prazna and FDataModule.LahkoEditiramoTekociZapis(False);
  btnDelete.Enabled := not Prazna and FDataModule.LahkoBrisemoTekociZapis(False);
//  pnlEdit.Repaint;
end;

procedure TfrmOsnova.DataSourceDataChange(Sender: TObject; Field: TField);
begin
  if Assigned(FOldOnDataChange) then
    FOldOnDataChange(Sender,Field);
  if Field=nil then
    PoazurirajGumbe;
end;

procedure TfrmOsnova.PreveriPovezavoZDM;
{ Preveri ce je DM definiran. Ce ni, ga skusa definirati. }
begin
  if not Assigned(FDataModule) then
    begin
      FDMKreiranDinamicno := DataOsnova.PoveziDM(FDataModule,BaznoIme,Self);
      PostaviPovezavoZDM;
    end;
end;

procedure TfrmOsnova.PostaviPovezavoZDM;
begin
  if FDataModule=nil then Exit;
  FOldOnDataChange := FDataModule.DataSource.OnDataChange;
  FDataModule.DataSource.OnDataChange := DataSourceDataChange;
  dbn.DataSource := FDataModule.DataSource;
  grd.DataSource := FDataModule.DataSource;
  if FDataModule<>nil then
    FTabela := FDataModule.Tabela;
end;

procedure TfrmOsnova.PrekiniPovezavoZDM;
begin
  if FDataModule=nil then Exit; { je ze prekinjena }
  FDataModule.DataSource.OnDataChange := FOldOnDataChange;
  FDataModule := nil;
  dbn.DataSource := nil;
  grd.DataSource := nil;
end;

procedure TfrmOsnova.PreveriPovezavoZDLG;
{ Preveri ce je Dlg definiran. Ce ni, ga skusa definirati. }
begin
  if not Assigned(FDialog) then
    PoveziDlg(FDialog,BaznoIme,Self);
end;

procedure TfrmOsnova.FormCreate(Sender: TObject);

begin
  FMinWidth  := Width;  { minimalna sirina in visina okna je enaka zacetni }
  FMinHeight := Height;
  FMaxWidth  := 0;       { maksimalna sirina in visina okna ni dolocena }
  FMaxHeight := 0;
  FTekWidth  := Width;

  FBaznoIme := DolociBaznoIme(Name,'frm','');
  FDMKreiranDinamicno := False;
  FNacinUnicenja := PrivzetiNacinUnicenja;

  PoveziZDMinDlg;

  if FDataModule<>nil then
    PostaviPovezavoZDM;
(******************************************************************************

  STARA KODA - NACELOMA OB KREIRANJU SE NI POTREBNO VZPOSTAVITI POVEZAVE Z DM
  POVEZAVA SE VZPOSTAVI SAMO CE JE DM DOLOCEN
  
  PreveriPovezavoZDM;
  FOldOnDataChange := FDataModule.DataSource.OnDataChange;
  FDataModule.DataSource.OnDataChange := DataSourceDataChange;
  dbn.DataSource := FDataModule.DataSource;
  grd.DataSource := FDataModule.DataSource;
  if FDataModule<>nil then
    FTabela := FDataModule.Tabela;

******************************************************************************)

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
  InitMultiLanguage;
end;

procedure TfrmOsnova.InitMultiLanguage;
begin
  BindMultiLanguage(Self);
end;

procedure TfrmOsnova.btnNewClick(Sender: TObject);
begin
  if btnNew.Enabled then
    if FDataModule.LahkoDodajamoNovZapis(True) then
      IzvediOperacijoDialoga(voDodajanje);
end;

procedure TfrmOsnova.btnEditClick(Sender: TObject);
begin
  if btnEdit.Enabled then
    if FDataModule.LahkoEditiramoTekociZapis(True) then
      IzvediOperacijoDialoga(voSpreminjanje);
end;

procedure TfrmOsnova.btnDeleteClick(Sender: TObject);
begin
  if btnDelete.Enabled and btnDelete.Visible then
    if DataModule.LahkoBrisemoTekociZapis(True) then
      if MessageDlg(PrevedenTekst('Brišem tekoèi zapis ?'), mtConfirmation,
                    [mbYes, mbNo], 0) = mrYes then
        DataModule.Tabela.Delete;
 { if btnDelete.Enabled then
    if FDataModule.LahkoBrisemoTekociZapis(True) then
      SplosnoBrisanje(FDataModule.Tabela,'Brisem tekoci zapis ?');}
end;

procedure TfrmOsnova.edSearchChange(Sender: TObject);
begin
  if FDataModule<>nil then
    if not FDataModule.Search(UpperCase(Trim(edSearch.Text))) then
      edSearch.Text := '';
end;

procedure TfrmOsnova.lblImeSortaClick(Sender: TObject);
begin
  FDataModule.SpremembaSorta;
  PoazurirajSortnoPanelo;
end;

procedure TfrmOsnova.grdDblClick(Sender: TObject);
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

procedure TfrmOsnova.Prikaz;
begin
  PreveriPovezavoZDM;
  PripraviZaslon(0);
  if FPrikaziModalno then
    ShowModal
  else
    Show;
end;

function TfrmOsnova.Izbira:Boolean;
begin
  PreveriPovezavoZDM;
  PripraviZaslon(1);
  Result := ShowModal=mrOk;
end;

function TfrmOsnova.IzbiraSSpreminjanjem:Boolean;
begin
  PreveriPovezavoZDM;
  PripraviZaslon(2);
  Result := ShowModal=mrOk;
end;

procedure TfrmOsnova.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TfrmOsnova.grdKeyPress(Sender: TObject; var Key: Char);
begin
  if pnlSort.Visible then
    begin
      if Key = #8 then { BS }
        begin
          edSearch.Clear;
          Key := #0;
        end
      else if (FDataModule<>nil) and FDataModule.IsValidSearchKey(Key) then
        begin
          edSearch.Text := edSearch.Text+Key;
          edSearch.Text := UpperCase(edSearch.Text);
          Key := #0;
        end;
    end;
end;

procedure TfrmOsnova.btnPrintClick(Sender: TObject);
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

function TfrmOsnova.IzvediOperacijoDialoga(VrstaOperacije:Integer):Boolean;
{ Izvede operacijo nad Dialogom, ki je povezan s formo. Preveri, ce
  dialog obstaja. Ce ne obstaja, ga kreira in po operaciji unici. }
var
  NacinUnicenjaDialoga : Integer;
begin
  PreveriPovezavoZDlg;
  NacinUnicenjaDialoga := FDialog.NacinUnicenja;
  Result  := FDialog.IzvediOperacijo(VrstaOperacije);
  if NacinUnicenjaDialoga=nuUniciTakoj then { dialog se je zbrisal }
    FDialog := nil;
end;

procedure TfrmOsnova.FormClose(Sender: TObject; var Action: TCloseAction);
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
      if FDataModule<>nil then
        PrekiniPovezavoZDM;
      Action := caFree;
      PPointer(FKreator)^ := nil;
    end;
{ else pustimo default nastavljeno vrednost }
end;

procedure TfrmOsnova.FormResize(Sender: TObject);
begin
  PoazurirajPolozajGumbaDesno(btnPrint);
  PoazurirajPolozajGumbaDesno(btnHelp);
  if FGumbZaIzhod<>nil then
    PoazurirajPolozajGumbaDesno(FGumbZaIzhod);
  PoazurirajPolozajGumbaCentrirano(btnOk);
  PoazurirajPolozajGumbaCentrirano(btnCancel);
  FTekWidth := Width;
end;

procedure TfrmOsnova.PoazurirajPolozajGumbaDesno(Gumb:TControl);
{ Poravnava levega roba ob redimenzioniranju zaslona glede na desni rob }
begin
  Gumb.Left := Gumb.Left + (Width-FTekWidth);  { popravimo levi rob }
end;

procedure TfrmOsnova.PoazurirajPolozajGumbaCentrirano(Gumb:TControl);
{ Poravnava levega roba ob redimenzioniranju zaslona centrirano }
begin
  Gumb.Left := Gumb.Left + (Width-FTekWidth) div 2;  { popravimo levi rob }
end;

procedure TfrmOsnova.WMGetMinMaxInfo(var Msg: Tmessage);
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

procedure TfrmOsnova.FormDestroy(Sender: TObject);
begin
  if FDataModule<>nil then
    FDataModule.DataSource.OnDataChange := FOldOnDataChange;
  UnBindMultiLanguage(Self);
end;

end.
