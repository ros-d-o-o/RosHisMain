unit DialogOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FormEmpty, StdCtrls, Buttons, ExtCtrls, ComCtrls, TMDataM;

type
  TdlgOsnova = class(TfrmEmpty)
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    FDMKreiranDinamicno : Boolean;
  protected
    FDataModule : TMDataModule;
    FVrstaOperacije : Integer;
    FBaznoIme   : string;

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

    { Preveri ce je DM definiran. Ce ni, ga skusa definirati. }
    function GetDataModule:TMDataModule;
    procedure SetDataModule(Value:TMDataModule);

    procedure PoveziZDM;virtual;
    procedure PoveziPolja;
  public
    { Public declarations }

    { Univerzalna funkcija. Vrnejo True, ce je bil zakljucen z OK. }
    { VSE VRSTE OPERACIJ NAJ SE IZVAJAJO PREKO TE PROCEDURE !!! }
    function IzvediOperacijo(VrstaOperacije:Integer):Boolean;virtual;
    { Standardne operacije. Vrnejo True, ce je bil zakljucen z OK. }
    function Dodajanje:Boolean;virtual;
    function Spreminjanje:Boolean;virtual;
    function Vpogled:Boolean;virtual;

    property DataModule : TMDataModule read GetDataModule write SetDataModule;
  end;

var
  dlgOsnova: TdlgOsnova;

implementation
uses
  DB,AppGlob,DataOsnova,DBCtrls;

{$R *.DFM}

function TdlgOsnova.IzvediOperacijo(VrstaOperacije:Integer):Boolean;
begin
  FVrstaOperacije := VrstaOperacije;
  Caption := Glava(FVrstaOperacije);
  DataModule.PripraviZapis(FVrstaOperacije);
  PripraviZaslon(FVrstaOperacije);
  { Kontrola zapiranja je v FormCloseQuery !!! }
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
  inherited;
  { bazno ime objekta brez predpone in pripone }
  FBaznoIme := DolociBaznoIme(Name,'dlg','');
  FVrstaOperacije := -1;
end;

function TdlgOsnova.Glava(VrstaOperacije:Integer):string;
begin
  case VrstaOperacije of
  voDodajanje    : Result := Translate('Dodajanje');
  voSpreminjanje : Result := Translate('Spreminjanje');
  voBrisanje     : Result := Translate('Brisanje');
  voVpogled      : Result := Translate('Vpogled');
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
  else
    ActiveControl := btnOk;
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

function TdlgOsnova.GetDataModule:TMDataModule;
begin
  if FDataModule=nil then
    PoveziZDM;
  Result := FDataModule;
end;

procedure TdlgOsnova.PoveziZDM;
begin
  DataModule := PoisciPodatkovniModul('dm'+FBaznoIme) as TdmOsnova;
  if FDataModule=nil then
    DataModule := PoisciPodatkovniModul('dm'+FBaznoIme+'Osnova') as TdmOsnova;
end;

procedure TdlgOsnova.SetDataModule(Value:TMDataModule);
begin
  if Value<>FDataModule then
    begin
      FDataModule := Value;
      PoveziPolja;
    end;
end;

procedure TdlgOsnova.PoveziPolja;
var
  I : Integer;
  Temp : TComponent;
  DS : TDataSource;
begin
  DS := DataModule.DataSource;
  for I:=0 to ComponentCount-1 do
    begin
      Temp := Components[I];
      if Temp is TDBEdit then
        (Temp as TDBedit).DataSource := DS;
    end;
end;

end.
