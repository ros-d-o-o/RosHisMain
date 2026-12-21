unit DialogOsnova;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DBCtrls, StdCtrls, Buttons, ComCtrls, ExtCtrls, DB,
  DataOsnova;

type
  TdlgOsnova = class(TForm)
    pnlButtons: TPanel;
    btnOk: TBitBtn;
    btnCancel: TBitBtn;
    StatusBar: TStatusBar;
    procedure FormCreate(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure btnOkClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
    { vrsta operacije doloca nacin obnasanja dialoga - glej AppGlob }
    FVrstaOperacije : Integer;
    FBaznoIme : string; { bazno ime objekta }
    FNacinUnicenja : Integer; { na kasen nacin se unici, ce je kreiran dinamicno }
    FKreator  : Pointer;
    FDMKreiranDinamicno : Boolean; { DM je bil kreiran dinamicno }
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
  protected
    { TO POLJE JE MED PUBLISHED SAMO ZARADI KOMPATIBILNOSTI !!! }
    FDataModule : TdmOsnova;   { povezava na podatkovni modul }

    { -- metode, ki vplivajo na obliko prikaza na zaslonu }

    procedure PripraviZaslon(VrstaOperacije:Integer);virtual;
    { osnovna metoda, klice spodnje }
    procedure PoazurirajGumbe(VrstaOperacije:Integer);virtual;
    { stanje gumbov glede na vrsto operacije }
    procedure ZascitiPanelo(Zasciti:Boolean);virtual;
    { zasciti vnos v vsa polja dialoga }
    procedure PostaviZacetniFokus;virtual;
    { postavi fokus na prvo aktivno kontrolo }
    function  Glava(VrstaOperacije:Integer):string;virtual;
    { caption, odvisen od vrste operacije }

    { -- metoda za povezavo s podatkovnim modulom }

    procedure PoveziZDM;virtual;
    procedure PreveriPovezavoZDM;
    { Preveri ce je DM definiran. Ce ni, ga skusa definirati. }
    procedure InitMultiLanguage;virtual;
    { Inicializacija vecjezicnosti }
  public
    { Public declarations }

    { Univerzalna funkcija. Vrnejo True, ce je bil zakljucen z OK. }
    { VSE VRSTE OPERACIJ NAJ SE IZVAJAJO PREKO TE PROCEDURE !!! }
    function IzvediOperacijo(VrstaOperacije:Integer):Boolean;virtual;

    { Standardne operacije. Vrnejo True, ce je bil zakljucen z OK. }
    function Dodajanje:Boolean;virtual;
    function Spreminjanje:Boolean;virtual;
    function Vpogled:Boolean;virtual;

    property BaznoIme : string read FBaznoIme Write FBaznoIme; { bazno ime objekta }
    property NacinUnicenja : Integer read FNacinUnicenja;
        { na kasen nacin se unici, ce je kreiran dinamicno }
    property Kreator : Pointer read FKreator write FKreator;

    property DataModule : TdmOsnova read FDataModule write FDataModule;
    property VrstaOperacije : Integer read FVrstaOperacije;
  end;

var
  dlgOsnova : TdlgOsnova;  { se ne inicializira !!! }

function PoveziDlg(var FDialog:TdlgOsnova;const BaznoIme:string;Own:TComponent):Boolean;
{ Poveze in po potrebi kreira Dlg. Vrne True, ce je bil kreiran dinamicno. }
function PoveziDlgEx(var FDialog:TdlgOsnova;const BaznoIme:string;Own:TComponent;Nacin: Integer):Boolean;
{ Poveze in po potrebi kreira Dlg. Vrne True, ce je bil kreiran dinamicno. }

implementation

uses AppGlob, DBGrids, UnitPrevod;

{$R *.DFM}

function PoveziDlg(var FDialog:TdlgOsnova;const BaznoIme:string;Own:TComponent):Boolean;
{ Poveze in po potrebi kreira Dlg. Vrne True, ce je bil kreiran dinamicno. }
var
  Razred   : TComponentClass;
begin
  Result := False; { ni bil dinamicno skreiran }
  if FDialog<>nil then Exit;   { je ze kreiran }
  { najprej preverimo ali je bil modul kreiran kje drugje }
  FDialog := PoisciFormo('dlg'+BaznoIme) as TdlgOsnova;
  if not Assigned(FDialog) then { modula nismo nasli - poskusamo ga kreirati }
    begin
      Razred := TComponentClass(GetClass('Tdlg'+BaznoIme));
      if Razred=nil then
        raise Exception.Create('Za '+Own.Name+' ne najdem razreda za Dlg !')
      else
        begin
          TObject(FDialog) := Razred.NewInstance;
          try
            FDialog.Create(nil);
            case FDialog.NacinUnicenja of
              nuNeUnici : Application.InsertComponent(FDialog);
              nuUniciZFormo : Own.InsertComponent(FDialog);
              nuUniciTakoj : FDialog.Kreator := @FDialog;
            end;
          except
            FDialog.Free;
            FDialog:= nil;
            raise Exception.Create('Za '+Own.Name+
                     ' ne morem kreirati povezave na Dlg !')
          end;
        end;
      Result := True;
    end
end;

function PoveziDlgEx(var FDialog:TdlgOsnova;const BaznoIme:string;Own:TComponent;Nacin: Integer):Boolean;
{ Poveze in po potrebi kreira Dlg. Vrne True, ce je bil kreiran dinamicno. }
var
  Razred   : TComponentClass;
begin
  Result := False; { ni bil dinamicno skreiran }
  if FDialog<>nil then Exit;   { je ze kreiran }
  { najprej preverimo ali je bil modul kreiran kje drugje }
  FDialog := PoisciFormo('dlg'+BaznoIme) as TdlgOsnova;
  if not Assigned(FDialog) then { modula nismo nasli - poskusamo ga kreirati }
    begin
      Razred := TComponentClass(GetClass('Tdlg'+BaznoIme));
      if Razred=nil then
        raise Exception.Create('Za '+Own.Name+' ne najdem razreda za Dlg !')
      else
        begin
          TObject(FDialog) := Razred.NewInstance;
          try
            FDialog.Create(nil);
            FDialog.FNacinUnicenja := Nacin;
            case FDialog.NacinUnicenja of
              nuNeUnici : Application.InsertComponent(FDialog);
              nuUniciZFormo : Own.InsertComponent(FDialog);
              nuUniciTakoj : FDialog.Kreator := @FDialog;
            end;
          except
            FDialog.Free;
            FDialog:= nil;
            raise Exception.Create('Za '+Own.Name+
                     ' ne morem kreirati povezave na Dlg !')
          end;
        end;
      Result := True;
    end
end;

procedure TdlgOsnova.PreveriPovezavoZDM;
{ Preveri ce je DM definiran. Ce ni, ga skusa definirati. }
begin
  if FDataModule=nil then
    FDMKreiranDinamicno := PoveziDM(FDataModule,BaznoIme,Self);
end;

function TdlgOsnova.IzvediOperacijo(VrstaOperacije:Integer):Boolean;
begin
  { preverimo ali obstaja podatkovni modul }
  PreveriPovezavoZDM;
  FVrstaOperacije := VrstaOperacije;
  Caption := Glava(FVrstaOperacije);
  FDataModule.PripraviZapis(FVrstaOperacije);
  PripraviZaslon(FVrstaOperacije);
  { Kontrola zapiranja je prenesena v FormCloseQuery !!! }
  Result := ShowModal = mrOk;
end;

procedure TdlgOsnova.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := True;
  if ModalResult=mrOk then
    begin
      if FDataModule.Tabela.State <> dsBrowse then
        try
          FDataModule.Tabela.Post;
        except  { prestrezemo morebitno napako }
          CanClose := False;
          raise;
        end;
    end
  else
    if FDataModule.Tabela.State <> dsBrowse then
      FDataModule.Tabela.Cancel;
end;

function TdlgOsnova.Dodajanje:Boolean;
begin
  Result := IzvediOperacijo(voDodajanje);
end;

function TdlgOsnova.Spreminjanje:Boolean;
begin
  Result := IzvediOperacijo(voSpreminjanje);
end;

function TdlgOsnova.Vpogled:Boolean;
begin
  Result := IzvediOperacijo(voVpogled);
end;

procedure TdlgOsnova.FormCreate(Sender: TObject);
begin
  { bazno ime objekta brez predpone in pripone }
  FBaznoIme := DolociBaznoIme(Name,'dlg','');
  FVrstaOperacije := -1;
  FDMKreiranDinamicno := False;
  PoveziZDM;
  FNacinUnicenja := PrivzetiNacinUnicenja;
  InitMultilanguage;
end;

function TdlgOsnova.Glava(VrstaOperacije:Integer):string;
begin
  case VrstaOperacije of
  voDodajanje    : Result := PrevedenTekst('Dodajanje');
  voSpreminjanje : Result := PrevedenTekst('Spreminjanje');
  voBrisanje     : Result := PrevedenTekst('Brisanje');
  voVpogled      : Result := PrevedenTekst('Vpogled');
  end;
end;

procedure TdlgOsnova.ZascitiPanelo(Zasciti:Boolean);
var
  i : Integer;
begin
  for I := 0 to ControlCount -1 do
    if (Controls[I]<>pnlButtons) then
      if not (Controls[I] is TLabel) then
        Controls[I].Enabled := not Zasciti;
end;

procedure TdlgOsnova.PostaviZacetniFokus;
var
  I : Integer;
  List : TList;
  CurControl : TWinControl;
  Nasli : Boolean;
begin
  List := TList.Create;
  GetTabOrderList(List);
  Nasli := False;
  CurControl := nil;
  for I := 0 to List.Count-1 do
    begin
      CurControl := List[I];
      if CurControl.CanFocus and CurControl.TabStop then
        if (CurControl<>StatusBar) and (CurControl<>pnlButtons) and
           (CurControl<>btnOk) and (CurControl<>btnCancel) then
          begin
            Nasli := True;
            Break;
          end;
    end;
  List.Free;
  if Nasli then
    ActiveControl := CurControl
  else if btnOk.CanFocus then
    ActiveControl := btnOk
  else
    ActiveControl := btnCancel;
end;

procedure TdlgOsnova.PripraviZaslon(VrstaOperacije:Integer);
begin
  ZascitiPanelo(VrstaOperacije=voVpogled);
  PoazurirajGumbe(VrstaOperacije);
  PostaviZacetniFokus;
end;

procedure TdlgOsnova.PoazurirajGumbe(VrstaOperacije:Integer);
begin
end;

procedure TdlgOsnova.FormKeyPress(Sender: TObject; var Key: Char);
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
    else if (ActiveControl is TMemo) then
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

procedure TdlgOsnova.btnOkClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TdlgOsnova.KeyDown(var Key: Word; Shift: TShiftState);
begin
   if (ssCtrl in Shift) and (Key=VK_RETURN) then
     begin
       btnOkClick(Self);
       Key := 0;
     end
   else
     inherited;
end;

procedure TdlgOsnova.PoveziZDM;
begin
  FDataModule := PoisciPodatkovniModul('dm'+BaznoIme) as TdmOsnova;
end;

procedure TdlgOsnova.InitMultiLanguage;
{ Inicializacija vecjezicnosti }
begin
  BindMultiLanguage(Self);
end;

procedure TdlgOsnova.FormClose(Sender: TObject; var Action: TCloseAction);
type
  PPointer = ^Pointer;
begin
  if FDMKreiranDinamicno then
    begin
      FDMKreiranDinamicno := False;
      if FDataModule.Owner=nil then
        begin
          FDataModule.Free;
          FDataModule := nil;
        end;
    end;
  if FKreator<>nil then { dialog je bil kreiran dinamicno }
    begin
      Action := caFree;
      PPointer(FKreator)^ := nil;
    end;
{ else pustimo default nastavljeno vrednost }
end;

procedure TdlgOsnova.FormDestroy(Sender: TObject);
begin
  UnBindMultiLanguage(Self);
end;

end.

