unit Dialog3Osnova;
{
uporablja se za master/detail , kjer je master panela zgoraj(DataModuleZgoraj)
, detail - panela spodaj(DataModuleSPodaj)
Osnova za izbiro je pnlOsnova z edit polji,
kjer so poljubni kriterij za izbiro master-ja po kljucu, na izstopu se klice
pnlOsnovaExit, ki klièe  User funkcijo PripraviPodatkezgoraj - postavi master
v edit = voSPreminjanje ali Inser = voDodajanje
..
Na zadnjem polju pnlZgoraj(enako tudi spodaj) se na OnExit klièe pnlZgorajExit
ki naredi post in skok v pnlSpodaj in postavi detail v insert

pnlSPodaj = detail, zadnje polje se na OnExit klièe pnlSpodajExit se izvede post
in avtomatsko insert, nato èe je esc pa dataset.cancel
F9 je za izbiro

za sql varianto na pnlSPodajExit izvedi refresh !!1
}
interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, ExtCtrls, ComCtrls, DataOsnova, Wwdbigrd, Wwdbgrid;

type
  Tdlg3Osnova = class(TForm)
    StatusBar: TStatusBar;
    pnlSpodaj: TPanel;
    grd: TwwDBGrid;
    pnlZgoraj: TPanel;
    pnlOsnova: TPanel;
    procedure pnlZgorajExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure pnlSpodajExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure pnlOsnovaExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  protected
    FDelamoZgoraj  : Boolean;
    FIzvajamoTipko : Boolean; { izvajamo obdelavo tipke }
    FIzbiranje     : Boolean;

    FDataModuleZgoraj : TdmOsnova;
    FDataModuleSpodaj : TdmOsnova;

    function PostaviZacetniFokus(Kontrola:TWinControl):Boolean;
    function PanelaImaFokus(Kontrola:TWinControl):Boolean;
    { Vrne true, ce je ActiveControl komponenta iz Kontrole }

    procedure ObdelajZapiranje;virtual;
    procedure ObdelajESC;virtual;
    procedure ObdelajDel;virtual;
    procedure ObdelajF9;virtual;
    procedure ObdelajF8;virtual;
    procedure ObdelajCtrlEnter;
    function  LahkoZapremoOkno:Boolean;virtual;
    procedure IzvediBrisanje;virtual;
    procedure PreveriPraznostDokumenta;virtual;

    procedure PripraviZaslon;virtual;
    procedure ZascitiPanele;virtual;
    procedure PostaviZacetniFokusZgoraj;virtual;
    procedure PostaviZacetniFokusSpodaj;virtual;
    procedure PostaviZacetniFokusVOsnovi;virtual;
    procedure IzbiraIzGrida;virtual;
    { Se klice, ko se izbere komponenta grida }

    procedure PoveziZDM;virtual;
    {  Postavi FDataModuleZgoraj, FDataModuleSpodaj }
    function PripraviPodatkeZgoraj(var VrstaOperacije:Integer):Boolean;virtual;
    { 1. Mkorak : napisi fukcijo ..., ki vrne parametre
    Se klice, ko se konca vnos osnovnih podatkov. Procedura preveri pravilnost
      osnovnih podatkov. Ce ne ustrezajo vrne False (in poskrbi za fokus!).
      Ce osnovni podatki ustrezajo in obstaja zapis na njihovi osnovi, se postavi na
      ta zapis in vrne voSpreminjanje, sicer vrne voDodajanje (novi). }
    function IzbiraZgoraj(var Editiranje : Boolean):Boolean;virtual;
    { Funkcija se klice, ko se zahteva izbira podatkov zgornjega dela iz pick liste.
      Funkcija vrne True, ce je izbira uspela. Ce je uspela, se morajo poazurirati
      osnovni podatki !!! Izbira ne sme biti povezana s podatki v gridu !!! }

  public
    { Public declarations }

    procedure Prikaz;

    property DataModuleZgoraj : TdmOsnova read FDataModuleZgoraj;
    property DataModuleSpodaj : TdmOsnova read FDataModuleSpodaj;
  end;

var
  dlg3Osnova: Tdlg3Osnova;

implementation

uses StdCtrls, AppGlob, db, dbctrls;

{$R *.DFM}

procedure Tdlg3Osnova.PripraviZaslon;
begin
end;

procedure Tdlg3Osnova.PoveziZDM;
begin
end;

procedure Tdlg3Osnova.Prikaz;
begin
  FIzvajamoTipko := False;
  FIzbiranje := False;
  PripraviZaslon;
  FDelamoZgoraj := True;
  ZascitiPanele;
  PostaviZacetniFokusVOsnovi;
  ShowModal;
end;

procedure Tdlg3Osnova.ZascitiPanele;
begin
  pnlZgoraj.Enabled := FDelamoZgoraj and not FIzbiranje;
  pnlSpodaj.Enabled := not FDelamoZgoraj and not FIzbiranje;
  grd.Enabled := FIzbiranje; {###}
end;

function Tdlg3Osnova.PostaviZacetniFokus(Kontrola:TWinControl):Boolean;
var
  I : Integer;
begin
  Result := False;
  with Kontrola do
    for I := 0 to ControlCount -1 do
      if not (Controls[I] is TLabel) and not (Controls[I] is TPanel) and
       (Controls[I] is TWinControl) then
        if Controls[I].Enabled then
          begin
            ActiveControl := TWinControl(Controls[I]);
            Result := True;
            Exit;
          end;
end;

function Tdlg3Osnova.PanelaImaFokus(Kontrola:TWinControl):Boolean;
{ Vrne true, ce je ActiveControl komponenta iz Kontrole }
var
  I : Integer;
begin
  Result := ActiveControl<>nil;
  if Result then
    with Kontrola do
      for I := 0 to ControlCount -1 do
        if not (Controls[I] is TLabel) and (Controls[I] is TWinControl) then
          if Controls[I].Enabled and
            (ActiveControl = TWinControl(Controls[I])) then
            Exit;
  Result := False;
end;

procedure Tdlg3Osnova.PostaviZacetniFokusZgoraj;
begin
  if not PostaviZacetniFokus(pnlZgoraj) then
    SplosnaNapaka('Ne morem postaviti fokusa zgoraj !');
end;

procedure Tdlg3Osnova.PostaviZacetniFokusSpodaj;
begin
  if not PostaviZacetniFokus(pnlSpodaj) then
    SplosnaNapaka('Ne morem postaviti fokusa Spodaj !');
end;

procedure Tdlg3Osnova.PostaviZacetniFokusVOsnovi;
begin
  if not PostaviZacetniFokus(pnlOsnova) then
    SplosnaNapaka('Ne morem postaviti fokusa na osnovni paneli !');
end;

procedure Tdlg3Osnova.pnlZgorajExit(Sender: TObject);
begin
  try
    DataModuleZgoraj.Tabela.Post;
  finally
    if DataModuleZgoraj.Tabela.State=dsBrowse then
      begin
        FDelamoZgoraj := False;
        DataModuleSpodaj.tabela.refresh;
        DataModuleSpodaj.PripraviZapis(voDodajanje);
        ZascitiPanele;
        PostaviZacetniFokusSpodaj;
      end
    else if not PanelaImaFokus(pnlZgoraj) then
      PostaviZacetniFokusZgoraj;
  end;
end;

procedure Tdlg3Osnova.pnlSpodajExit(Sender: TObject);
begin
  if FIzvajamoTipko then Exit;
  try
    DataModuleSpodaj.Tabela.Post;
  finally
    if DataModuleSpodaj.Tabela.State=dsBrowse then
      begin
        DataModuleSpodaj.PripraviZapis(voDodajanje);
        PostaviZacetniFokusSpodaj;
      end
    else if not PanelaImaFokus(pnlSpodaj) then
      PostaviZacetniFokusSpodaj;
  end;
end;

procedure Tdlg3Osnova.ObdelajZapiranje;
begin
  if LahkoZapremoOkno then
    begin
      if not (FDataModuleZgoraj.Tabela.state=dsInsert) then
         PreveriPraznostDokumenta;
      FDataModuleZgoraj.Tabela.Cancel;
      ModalResult := mrCancel;
    end;
end;

procedure Tdlg3Osnova.ObdelajESC;
begin
  FIzvajamoTipko := True;
  if FIzbiranje then
    begin { v izbiranje lahko PFDemo samo od spodaj }
      FIzbiranje := False;
      ZascitiPanele;
      PostaviZacetniFokusSpodaj;
      DataModuleSpodaj.PripraviZapis(voDodajanje);
    end
  else if FDelamoZgoraj then
    ObdelajZapiranje
  else
    begin
      FDataModuleSpodaj.Tabela.Cancel;
      PreveriPraznostDokumenta; 
      FDelamoZgoraj := True;
      ZascitiPanele;
      PostaviZacetniFokusVOsnovi;
    end;
  FIzvajamoTipko := False;
end;

procedure Tdlg3Osnova.PreveriPraznostDokumenta;
begin
try
  with DataModuleSpodaj do
    if Tabela.EOF and Tabela.BOF then { prazen dokument }
      if not (DataModuleZgoraj.Tabela.eof and  DataModuleZgoraj.Tabela.bof) then
         DataModuleZgoraj.Tabela.Delete
      else
         DataModuleZgoraj.Tabela.Cancel;
except
end;         
end;

function Tdlg3Osnova.IzbiraZgoraj(var Editiranje : Boolean):Boolean;
{ Funkcija se klice, ko se zahteva izbira podatkov zgornjega dela iz pick liste.
  Funkcija vrne True, ce je izbira uspela. Ce je uspela, se morajo poazurirati
  osnovni podatki !!! Izbira ne sme biti povezana s podatki v gridu !!! }
begin
  Result := False;
end;

procedure Tdlg3Osnova.ObdelajF9;
var
  Editiranje : Boolean;
begin
  FIzvajamoTipko := True;
  if FIzbiranje then
    { nic }
  else if FDelamoZgoraj then
    begin
      Editiranje := False;
      if IzbiraZgoraj(Editiranje) then
        begin
          if Editiranje then
            begin
              DataModuleZgoraj.PripraviZapis(voSpreminjanje);
              PostaviZacetniFokusZgoraj;
            end
          else { avtomatsko gremo v sposnji del }
            begin
              grd.Enabled := True; {###}
              ActiveControl := grd; { premik na grid bo sprozil konpletno proceduro }
            end;
        end;
    end
  else
    begin
      FDataModuleSpodaj.Tabela.Cancel;
      FIzbiranje := True;
      ZascitiPanele;
      ActiveControl := grd;
    end;
  FIzvajamoTipko := False;
end;

procedure Tdlg3Osnova.ObdelajF8;
begin
  FIzvajamoTipko := True;
  if FDelamoZgoraj or FIzbiranje then
    { nic }
  else
    begin
      if not FIzbiranje then
        FDataModuleSpodaj.Tabela.Cancel;
      FDelamoZgoraj := True;
      ZascitiPanele;
      DataModuleZgoraj.PripraviZapis(voSpreminjanje);
      PostaviZacetniFokusZgoraj;
    end;
  FIzvajamoTipko := False;
end;

procedure Tdlg3Osnova.ObdelajCtrlEnter;
begin
  if FDelamoZgoraj or FIzbiranje then
    { nic }
  else
    begin
      pnlSpodajExit(nil); { simuliramo izhod iz spodnjega dela }
    end;
end;

procedure Tdlg3Osnova.IzbiraIzGrida;
{ Se klice, ko se izbere komponenta grida }
begin
  FIzbiranje := False;
  ZascitiPanele;
  PostaviZacetniFokusSpodaj;
  DataModuleSpodaj.PripraviZapis(voSpreminjanje);
end;

function Tdlg3Osnova.LahkoZapremoOkno:Boolean;
begin
  Result := True;
end;

procedure Tdlg3Osnova.FormCreate(Sender: TObject);
begin
  PoveziZDM;
end;

procedure Tdlg3Osnova.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #10 then
    begin
      Key := #0;
      exit;
    end; {marjan iz dialogosnova za ctrl enter ??}
  if Key = #27 then { ESC }
    begin
      Key := #0;
      ObdelajESC;
    end;
  if Key <> #13 then Exit;                           { if isnt's an enter key }
  if FIzbiranje then
     begin
       IzbiraIzGrida;
       Key := #0;
       Exit;
     end;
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

procedure Tdlg3Osnova.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key=VK_F9 then
     begin
       ObdelajF9;
       Key := 0;
     end;
   if Key=VK_F8 then
     begin
       ObdelajF8;
       Key := 0;
     end;
   if Key=VK_DELETE then
     begin
       ObdelajDel;
       Key := 0;
     end;
   if (Shift=[ssCtrl]) and (Key=VK_RETURN) then
     begin
       ObdelajCtrlEnter;
       Key := 0;
     end;
end;

function Tdlg3Osnova.PripraviPodatkeZgoraj(var VrstaOperacije:Integer):Boolean;
{ Se klice, ko se konca vnos osnovnih podatkov. Procedura preveri pravilnost
  osnovnih podatkov. Ce ne ustrezajo vrne False (in poskrbi za fokus!).
  Ce osnovni podatki ustrezajo in obstaja zapis na njihovi osnovi, se postavi na
  ta zapis in vrne voSpreminjanje, sicer vrne voDodajanje (novi). }
begin
  VrstaOperacije := {voDodajanje;}  voSpreminjanje;
  Result := True;
end;

procedure Tdlg3Osnova.pnlOsnovaExit(Sender: TObject);
var
  VrstaOperacije:Integer;
begin
  if PripraviPodatkeZgoraj(VrstaOperacije) then
    begin
      DataModuleZgoraj.PripraviZapis(VrstaOperacije);
      IF VrstaOperacije=voDodajanje then
        PostaviZacetniFokusZgoraj
      else { pomaknemo se na spodnji del }
        begin
          FDelamoZgoraj := False;
          DataModuleSpodaj.PripraviZapis(voDodajanje);
          ZascitiPanele;
          PostaviZacetniFokusSpodaj;
        end
    end
  else if not PanelaImaFokus(pnlOsnova) then
    PostaviZacetniFokusVOsnovi;
end;

procedure Tdlg3Osnova.IzvediBrisanje;
begin
  with DataModuleSpodaj do
    if Tabela.EOF and Tabela.BOF then { prazna tabela }
      { nic }
    else
      SplosnoBrisanje(Tabela,'');
end;

procedure Tdlg3Osnova.ObdelajDel;
begin
  if FIzbiranje then
    IzvediBrisanje;
end;

procedure Tdlg3Osnova.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  ObdelajESC;
end;

end.
