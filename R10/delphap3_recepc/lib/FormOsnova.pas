unit FormOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Buttons, ExtCtrls, ComCtrls, Grids, DBGrids, StdCtrls, DBCtrls, DB,
  DialogOsnova, DataOsnova, MTables, FormEmpty, Globals;

type
  TfrmOsnova = class(TfrmEmpty)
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
    procedure FormResize(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edSearchKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    { spremenljivke za manipulacijo dimenzij okna }
    FMinWidth  : Integer;  { minimalna sirina in visina okna }
    FMinHeight : Integer;
    FMaxWidth  : Integer;  { maksimalna sirina in visina okna }
    FMaxHeight : Integer;
    FTekWidth  : Integer;  { tekoca sirina okna - pred Resize }

    FBaznoIme : string;  { bazno ime objekta }
    FOldOnDataChange : TDataChangeEvent;

    { ali zivajamo izbiro }
    FVrstaOperacije : Integer;       { vrsta operacije forme }
    FIzvajamoIzbiro : Boolean;
    FPrikaziModalno : Boolean;

    procedure WMGetMinMaxInfo(var Msg: Tmessage); message WM_GetMinMaxInfo;
    function GetDataModule: TdmOsnova;
    procedure SetDataModule(const Value: TdmOsnova);
    function GetTabela: TMTable;
  protected
    { dodatni gumb za izhod }
    FGumbZaIzhod : TBitBtn;

    { TE SPREMENLJIVKE SO V PROTECTED SAMO ZARADI KOMPATIBILNOSTI }

    FDataModule : TdmOsnova;
    FTabela     : TMTable;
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

    procedure PreveriPovezavoSTabelo;virtual;
    { Preveri ce je DM definiran. Ce ni, ga skusa definirati. }
    procedure DolociTabelo;virtual;
    procedure PrekiniPovezavoSTabelo;virtual;

    procedure SetTabela(Value:TMTable);virtual;

    procedure PreveriPovezavoZDlg;
    { Preveri ce je Dlg definiran. Ce ni, ga skusa definirati. }
    procedure DataSourceDataChange(Sender: TObject; Field: TField);virtual;
  public
    { Public declarations }
    function  IzvediOperacijo(VrstaOperacije:Integer):Boolean;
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

    property DataModule : TdmOsnova read GetDataModule write SetDataModule;
    property Tabela : TMTable read GetTabela write SetTabela;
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
function KreirajFRMO(AOwner:TComponent;const Glava:string;T:TMTable;
                     NacinUnicenja:Integer=-1):TfrmOsnova;

var
  { Dodatne globalne spremenljivke, ki dolocajo obliko okna }
  DodajGumbZaIzhod : Boolean = False;

implementation


uses
  AppGlob, Global_params, FormIzpisSifrantov, Math, UnitPrevod;

{$R *.DFM}

function KreirajFRMO(AOwner:TComponent;const Glava:string;T:TMTable;
                     NacinUnicenja:Integer=-1):TfrmOsnova;
begin
  Result := TfrmOsnova.Create(nil);
  Result.Caption := Glava;
  Result.Tabela := T;
  if NacinUnicenja<0 then
    NacinUnicenja := PrivzetiNacinUnicenja;
  case NacinUnicenja of
    nuNeUnici : Application.InsertComponent(Result);
    nuUniciZFormo : AOwner.InsertComponent(Result);
    nuUniciTakoj : Result.FreeOnClose := True;
  end;
end;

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
            if FForma=NIL then  FForma.Create(nil);     //andrej
//             FForma.Create(nil); 
            case FForma.NacinUnicenja of
              nuNeUnici : Application.InsertComponent(FForma);
              nuUniciZFormo : Own.InsertComponent(FForma);
              nuUniciTakoj : FForma.Creator := @FForma;
            end;
          except
            FForma.Free;
            FForma:= nil;
            raise Exception.Create('Za '+Own.Name+
                     ' ne morem kreirati povezave na Frm !')
          end;
        end;
      Result := True;
      FForma.FBaznoIme:=BaznoIme;//andrej;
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
            FForma.Creator := @DM;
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
              nuUniciTakoj : FForma.Creator := @FForma;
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
            Forma.Creator := @DM;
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

procedure TfrmOsnova.PreveriPovezavoSTabelo;
{ Preveri ce je DM definiran. Ce ni, ga skusa definirati. }
begin
  if not Assigned(FTabela) then
    DolociTabelo;
end;

procedure TfrmOsnova.DolociTabelo;
var
  T : TMTable;
begin
  if t<>nil then
    t:= datamodule.Tabela
  else
    t:=DataModule.DolociTabelo;
{
  T := FindMTable(FBaznoIme);
  IF t=NIL then
      T := FindMTable('tbl'+FBaznoIme);  //andrej. dodal da najde tabelo
  if T=nil then
    raise Exception.Create('Ne najdem tabele '+FBaznoIme);
  SetTabela(T);
}
end;

procedure TfrmOsnova.SetTabela(Value:TMTable);
begin
  if FTabela<>Value then
    begin
      if FTabela<>nil then { obnovimo OnDataChange }
        begin
//          SaveGridSetup;
          FTabela.DataSource.OnDataChange := FOldOnDataChange;
//          FKoloneDolocene := False;
        end;
      FTabela := Value;
      if Value<>nil then
        begin
          FOldOnDataChange := FTabela.DataSource.OnDataChange;
          FTabela.DataSource.OnDataChange := DataSourceDataChange;
          FTabela.Open;
          dbn.DataSource := FTabela.DataSource;
          grd.DataSource := FTabela.DataSource;
//          LoadGridSetup;
//          if not FKoloneDolocene then
//            PostaviDimenzije;
        end
      else
//        FKoloneDolocene := False;
    end;
end;

procedure TfrmOsnova.PrekiniPovezavoSTabelo;
begin
  if FTabela=nil then Exit; { je ze prekinjena }
  FTabela.DataSource.OnDataChange := FOldOnDataChange;
  dbn.DataSource := nil;
//  SaveGridSetup;
  grd.DataSource := nil;
end;

procedure TfrmOsnova.PripraviZaslon(TipPrikaza:Integer);
{ Osnovna metoda, klice spodnji dve. TipPrikaza: 0 - normalni vnos,
  1 - izbira brez moznosti spreminjanja, 2 - izbira s spreminjanjem }
begin
  FIzvajamoIzbiro := TipPrikaza>0;
  pnlButtons.Visible := FIzvajamoIzbiro;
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
  if FTabela.SteviloSortov>0 then
    begin
      pnlSort.Visible := True;
      edSearch.Enabled :=true;//andrej...dodal ker ni nikjer drugje
      btnIzbiraKljuca.Enabled := FTabela.SteviloSortov>1;
      lblImeSorta.Caption := FTabela.ImeTekocegaSorta;
      if Prevedi_prm then lblImeSorta.Caption:=PrevedenTekst(lblImeSorta.Caption);
    end
  else
    begin
      pnlSort.Visible := False;
      edSearch.Enabled :=false;//andrej...dodal ker ni nikjer drugje      
      btnIzbiraKljuca.Enabled := False;
      lblImeSorta.Caption := '';
    end
end;

procedure TfrmOsnova.PoazurirajGumbe;
var
  Prazna : Boolean;
begin
  Prazna := FTabela.IsEmpty;
// 07.09.2007 dodal vrstico za gumb new Primož
  btnNew.Enabled    :=     FTabela.LahkoDodajamoNovZapis(False);
  btnEdit.Enabled   := not Prazna and FTabela.LahkoEditiramoTekociZapis(False);
  btnDelete.Enabled := not Prazna and FTabela.LahkoBrisemoTekociZapis(False);
end;

procedure TfrmOsnova.DataSourceDataChange(Sender: TObject; Field: TField);
begin
  if Assigned(FOldOnDataChange) then
    FOldOnDataChange(Sender,Field);
  if Field=nil then
    PoazurirajGumbe;
end;

procedure TfrmOsnova.PreveriPovezavoZDLG;
{ Preveri ce je Dlg definiran. Ce ni, ga skusa definirati. }
begin
  if not Assigned(FDialog) then Begin
    PoveziDlg(FDialog,BaznoIme,Self);
  end;

end;

procedure TfrmOsnova.FormCreate(Sender: TObject);

begin
  FMinWidth  := Width;  { minimalna sirina in visina okna je enaka zacetni }
  FMinHeight := Height;
  FMaxWidth  := 0;       { maksimalna sirina in visina okna ni dolocena }
  FMaxHeight := 0;
  FTekWidth  := Width;

  FBaznoIme := DolociBaznoIme(Name,'frm','');
  FPrikaziModalno := True;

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
  inherited;
end;

procedure TfrmOsnova.btnNewClick(Sender: TObject);
begin
  if (btnNew.Enabled)and(btnNew.Visible) then
    if FTabela.LahkoDodajamoNovZapis(True) then
      IzvediOperacijoDialoga(voDodajanje);
end;

procedure TfrmOsnova.btnEditClick(Sender: TObject);
begin
  if (btnEdit.Enabled)and(btnEdit.Visible) then
    if FTabela.LahkoEditiramoTekociZapis(True) then
      IzvediOperacijoDialoga(voSpreminjanje);
end;

procedure TfrmOsnova.btnDeleteClick(Sender: TObject);
begin

  if btnDelete.Enabled then
    if FTabela.LahkoBrisemoTekociZapis(True) then
      if MessageDlg('Delete record ?', mtConfirmation,
        [mbYes, mbNo], 0) = mrYes then
        FTabela.Delete;

end;

procedure TfrmOsnova.edSearchChange(Sender: TObject);
begin
  if FTabela<>nil then
    if not FTabela.Search(UpperCase(Trim(edSearch.Text))) then
      edSearch.Text := '';
end;

procedure TfrmOsnova.lblImeSortaClick(Sender: TObject);
begin
  FTabela.SpremembaSorta;
  PoazurirajSortnoPanelo;
end;

procedure TfrmOsnova.grdDblClick(Sender: TObject);
begin
  if FTabela.IsEmpty then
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
  IzvediOperacijo(0);
end;

function TfrmOsnova.Izbira:Boolean;
begin
  Result := IzvediOperacijo(1);
end;

function TfrmOsnova.IzbiraSSpreminjanjem:Boolean;
begin
  Result := IzvediOperacijo(2);
end;

function TfrmOsnova.IzvediOperacijo(VrstaOperacije: Integer): Boolean;
begin
  FVrstaOperacije := VrstaOperacije;
  FIzvajamoIzbiro := VrstaOperacije>0;
  CheckConnected;
  PreveriPovezavoSTabelo;
  PripraviZaslon(VrstaOperacije);
  if VrstaOperacije=0 then
    begin
      if FPrikaziModalno then
        begin
          ShowModal;
          Disconnect;
        end
      else
        Show;
      Result := True;
    end
  else
    begin
      Result := ShowModal=mrOk;
      Disconnect;
      if Result and FTabela.IsEmpty then
        Result := False;
    end;
end;

procedure TfrmOsnova.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var c:char;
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
      if FTabela.IsEmpty then
        if FIzvajamoIzbiro then
          ModalResult := mrCancel
        else
          btnNewClick(Sender)
      else
        if FIzvajamoIzbiro then
          ModalResult := mrOk
        else
          btnEditClick(Sender);
    end
    else
    If not( ActiveControl=grd) then 
      case key of
        34:grd.DataSource.DataSet.MoveBy(10);//pgdn
        33:grd.DataSource.DataSet.MoveBy(-10);
        40:grd.DataSource.DataSet.Next;//dol
        38:grd.DataSource.DataSet.Prior;//gor
     end;


end;

procedure TfrmOsnova.grdKeyPress(Sender: TObject; var Key: Char);
begin
  if pnlSort.Visible then
  case key of
    #13: ;
    #8:begin
          edSearch.Clear;
          Key := #0;
      end;
    'A'..'Z',
    '0'..'9',
    'è','š','ž','ð','æ',
    'Š','Ð','È','Æ','Ž':
    if (FTabela<>nil) {and FTabela.IsValidSearchKey(Key)} then
        begin
          edSearch.Text := edSearch.Text+Key;
          edSearch.setfocus;
          edSearch.SelStart:=length(edSearch.Text);
          Key := #0;
        end;

  end;//case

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

procedure TfrmOsnova.FormResize(Sender: TObject);
begin
//branko (v delphi >4 se uporabljajo sidrišèa za take stvari!!)
 // PoazurirajPolozajGumbaDesno(btnPrint);
 // PoazurirajPolozajGumbaDesno(btnHelp);
  //if FGumbZaIzhod<>nil then
 //   PoazurirajPolozajGumbaDesno(FGumbZaIzhod);
 // PoazurirajPolozajGumbaCentrirano(btnOk);
 // PoazurirajPolozajGumbaCentrirano(btnCancel);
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
  if FTabela<>nil then
    try
      FTabela.DataSource.OnDataChange := FOldOnDataChange;
    except
        on E: Exception do if ExceptionShow then
           Application.HandleException(Application)
    end;
  inherited;
end;

function TfrmOsnova.GetDataModule: TdmOsnova;
begin
  if FDataModule=nil then
    FDataModule := PoisciPodatkovniModul('dm'+BaznoIme) as TdmOsnova;
  Result := FDataModule;
end;

procedure TfrmOsnova.SetDataModule(const Value: TdmOsnova);
begin
  FDataModule := Value;
  if FDataModule<>nil then
    //Self.Tabela := FDataModule.Tabela;  //IAN
end;

function TfrmOsnova.GetTabela: TMTable;
begin
  if FTabela=nil then
    PreveriPovezavoSTabelo;
  Result := FTabela;
end;

procedure TfrmOsnova.FormShow(Sender: TObject);
begin
  inherited;
  if not (FTabela.Active) then FTabela.active:=true;
  if edSearch.enabled and edSearch.visible then
    edSearch.setfocus;

end;

procedure TfrmOsnova.edSearchKeyPress(Sender: TObject; var Key: Char);
begin
//  inherited;
 CASE KEY of
   'è':key:='È';
   'š':key:='Š';
   'ž':key:='Ž';
   'ð':key:='Ð';
 end;

end;

end.
