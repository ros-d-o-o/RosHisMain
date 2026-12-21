unit DialogOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DBCtrls, StdCtrls, Buttons, ComCtrls, ExtCtrls, DB,
  DataOsnova,FormEmpty,MTables;

type
  TdlgOsnova = class(TfrmEmpty)
    procedure btnOkClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
    { vrsta operacije doloca nacin obnasanja dialoga - glej AppGlob }
    FVrstaOperacije : Integer;
    FBaznoIme : string; { bazno ime objekta }

    function GetTabela: TMTable;
    procedure SetTabela(const Value: TMTable);

    procedure SetDataModule(const Value: TdmOsnova);
    function GetDataModule: TdmOsnova;
    procedure PoveziPolja;
  protected
    { TO POLJE JE MED PUBLISHED SAMO ZARADI KOMPATIBILNOSTI !!! }
    FDataModule : TdmOsnova;   { povezava na podatkovni modul }

    FTabela  : TMTable;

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

    procedure PoveziZTabelo;virtual;
    procedure PripraviZapis;virtual;

    { Preveri ce je DM definiran. Ce ni, ga skusa definirati. }
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
  public
    { Public declarations }

    { Univerzalna funkcija. Vrnejo True, ce je bil zakljucen z OK. }
    { VSE VRSTE OPERACIJ NAJ SE IZVAJAJO PREKO TE PROCEDURE !!! }
    function IzvediOperacijo(VrstaOperacije:Integer):Boolean;virtual;

    { Standardne operacije. Vrnejo True, ce je bil zakljucen z OK. }
    function Dodajanje:Boolean;virtual;
    function Spreminjanje:Boolean;virtual;
    function Vpogled:Boolean;virtual;

    property BaznoIme : string read FBaznoIme; { bazno ime objekta }

    property Tabela : TMTable read GetTabela write SetTabela;
    property DataModule : TdmOsnova read GetDataModule write SetDataModule;
    property VrstaOperacije : Integer read FVrstaOperacije;
  end;

var
  dlgOsnova : TdlgOsnova;  { se ne inicializira !!! }

function PoveziDlg(var FDialog:TdlgOsnova;const BaznoIme:string;Own:TComponent):Boolean;
{ Poveze in po potrebi kreira Dlg. Vrne True, ce je bil kreiran dinamicno. }
function PoveziDlgEx(var FDialog:TdlgOsnova;const BaznoIme:string;Own:TComponent;Nacin: Integer):Boolean;
{ Poveze in po potrebi kreira Dlg. Vrne True, ce je bil kreiran dinamicno. }
function KreirajDLGO(AOwner:TComponent;DS:TDataSet):TdlgOsnova;

implementation

uses AppGlob, TypInfo, DBGrids, Globals, UnitPrevod, Global_params, FormStylesRcp;

{$R *.DFM}

function KreirajDLGO(AOwner:TComponent;DS:TDataSet):TdlgOsnova;
begin
  Result := TdlgOsnova.Create(AOwner);
  Result.KreirajPoljavDlg(DS);
end;


function PoveziDlg(var FDialog:TdlgOsnova;const BaznoIme:string;Own:TComponent):Boolean;
{ Poveze in po potrebi kreira Dlg. Vrne True, ce je bil kreiran dinamicno. }
var
  Razred   : TComponentClass;
  lForma : TForm;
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
              nuUniciTakoj : FDialog.Creator := @FDialog;
            end;
// dodal Primož 09.11.2007
            lForma := FDialog as TForm;
            if Prevedi_prm then PrevediFormo(lForma);
// to dodal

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
              nuUniciTakoj : FDialog.Creator := @FDialog;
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

procedure TdlgOsnova.btnOkClick(Sender: TObject);
begin
  inherited;
end;

{ TdlgOsnova }

procedure TdlgOsnova.FormCreate(Sender: TObject);
begin
  { bazno ime objekta brez predpone in pripone }
  FBaznoIme := DolociBaznoIme(Name,'dlg','');
   FVrstaOperacije := -1;
  inherited;
end;

function TdlgOsnova.IzvediOperacijo(VrstaOperacije:Integer):Boolean;
begin
  if FTabela=nil then
    PoveziZTabelo;
//  if Datamodule.Tabela=nil then
  FVrstaOperacije := VrstaOperacije;
  Caption := Glava(FVrstaOperacije);
  PripraviZapis;



  PripraviZaslon(FVrstaOperacije);
  { Kontrola zapiranja je prenesena v FormCloseQuery !!! }
  Result := ShowModal = mrOk;
end;

procedure TdlgOsnova.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
var
  lOldDataSetState:TDataSetState;
begin
//marjan 11.05.2016  lOldDataSetState:=FTabela.DataSource.DataSet.State;
  CanClose := True;
  if ModalResult=mrOk then
    begin
      if FTabela<>Nil then Begin
      if FTabela.State <> dsBrowse then
        try
          CanClose:=FTabela.Post;
        except  { prestrezemo morebitno napako }
          CanClose := False;
          raise;
        end;
       End;
    end
  else  Begin
    if FTabela<>Nil then
      if FTabela.State <> dsBrowse then
        FTabela.Cancel;
  End;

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

function TdlgOsnova.Glava(VrstaOperacije:Integer):string;
begin
if Prevedi_prm then begin
  case VrstaOperacije of
  voDodajanje    : Result := PrevedenTekst('Dodajanje');
  voSpreminjanje : Result := PrevedenTekst('Spreminjanje');
  voBrisanje     : Result := PrevedenTekst('Brisanje');
  voVpogled      : Result := PrevedenTekst('Vpogled');
  end;
  end else begin
     case VrstaOperacije of
  voDodajanje    : Result := 'Dodajanje';
  voSpreminjanje : Result := 'Spreminjanje';
  voBrisanje     : Result := 'Brisanje';
  voVpogled      : Result := 'Vpogled';
  end;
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
  List:=NIL;
  if Nasli then
    ActiveControl := CurControl
  else if btnOk.CanFocus then
    ActiveControl := btnOk
// marjan 26.08.2018
//  else
//    ActiveControl := btnCancel;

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
//  else if Key = #27 then Self.Close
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

procedure TdlgOsnova.KeyDown(var Key: Word; Shift: TShiftState);
begin
   if (ssCtrl in Shift) and (Key=VK_RETURN) then
     begin
//21.07.2010 Zakomentirano, ker nihèe ne uporablja       btnOkClick(Self);
       Key := 0;
     end
   else
     inherited;
end;

procedure TdlgOsnova.SetDataModule(const Value: TdmOsnova);
begin
{
  FDataModule := Value;
  if FDataModule<>nil then
    begin
      Self.Tabela := FDataModule.Tabela;
    end
  else
    Self.Tabela := nil;
}
  if Value <> FDataModule then
  begin
    FDataModule := Value;
    PoveziPolja;
  end;
end;

function TdlgOsnova.GetTabela: TMTable;
begin
  if FTabela=nil then
//  if Datamodule.Tabela=nil then
    PoveziZTabelo;
  Result := FTabela;
end;

procedure TdlgOsnova.PoveziZTabelo;
var
  T : TMTable;
begin
try
  { doloèimo osnovno tabelo }
  if t<>nil then
    t:= datamodule.Tabela
  else
    t:=DataModule.DolociTabelo;
//  T := FindMTable(FBaznoIme);
//  if T=nil then
//    T := FindMTable('tbl'+FBaznoIme);
  SetTabela(T);
except

end;
end;

procedure TdlgOsnova.SetTabela(const Value: TMTable);
begin
  if Value<>FTabela then
    begin
      FTabela := Value;
      PoveziPolja;
    end;
end;

procedure TdlgOsnova.PoveziPolja;
var
  I : Integer;
  Temp : TComponent;
  DS : TDataSource;
  x:TDBEdit;
begin
  if FTabela=nil then Exit;
//  if Datamodule.Tabela=nil then Exit;
  DS := FTabela.DataSource;
  for I:=0 to ComponentCount-1 do
    begin
      Temp := Components[I];
      if false then
      if temp is TDataSet then
      begin
        x:=TDBedit(Temp);
        if x.DataSource  <>NIL then
        begin
          x.DataSource.free;
          x.DataSource:=TDatasource.Create(self)
        end;
      end
      else x:=TDBedit(Temp);

      if IsPublishedProp(Temp,'DataSource') then
        if GetObjectProp(Temp,'DataSource')=nil then
          SetObjectProp(Temp,'DataSource',DS);
    end;
end;

function TdlgOsnova.GetDataModule: TdmOsnova;
begin
  if FDataModule=nil then
    FDataModule := PoisciPodatkovniModul('dm'+BaznoIme) as TdmOsnova;
  Result := FDataModule;
end;

procedure TdlgOsnova.PripraviZapis;
begin
  if FTabela<>nil then
    case FVrstaOperacije of
    voDodajanje    : FTabela.Insert;
    4              : FTabela.Insert;
    99 : FTabela.Insert;
    voSpreminjanje : FTabela.Edit;
    end;


end;

initialization
  RegisterClass(TdlgOsnova);
finalization

end.
