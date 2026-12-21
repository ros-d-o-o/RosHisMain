unit MenuRezvSV;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Imaging.pngimage,
  Vcl.ExtCtrls, Vcl.CategoryButtons, Vcl.WinXCtrls, System.ImageList,
  Vcl.ImgList, System.Actions, Vcl.ActnList, Globals;

type
  TfrmMenuRezvSV = class(TForm)
    pnlToolbar: TPanel;
    imgMenu: TImage;
    lblTitle: TLabel;
    ActionList1: TActionList;
    actHitraRezervacija: TAction;
    actNavadnarezervacija: TAction;
    actRezervacije: TAction;
    actSeznamKongresov: TAction;
    imlIcons: TImageList;
    SV: TSplitView;
    catMenuItems: TCategoryButtons;
    pnlMain: TPanel;
    actNapotnice: TAction;
    actClose: TAction;
    gpToolBar: TGridPanel;
    btnClose: TButton;
    cbObrat: TComboBox;
    procedure actCloseExecute(Sender: TObject);
    procedure actHitraRezervacijaExecute(Sender: TObject);
    procedure actNapotniceExecute(Sender: TObject);
    procedure actNavadnarezervacijaExecute(Sender: TObject);
    procedure actRezervacijeExecute(Sender: TObject);
    procedure actSeznamKongresovExecute(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure imgMenuClick(Sender: TObject);
  private
    { Private declarations }
    Procedure PripraviBMformo(pforma : Tform);
    procedure FormoVpanelo(Sender:Tform);
    procedure FormoIzpanele(Sender:Tform);
    procedure PostaviBurgerMenu(const pvidno,NEupostevajprivilegije:boolean);
  public
    { Public declarations }
    VrstaZagona:Integer; // 1 - rezervacije seznam
  end;

var
  frmMenuRezvSV: TfrmMenuRezvSV;

implementation

{$R *.dfm}
uses Rezervacije, RecpGlob, DataSQL,Global_params, FormRezervacije,
  FormNapotnice, FormPogodbeniCenik, UnitPrivilegiji;


Procedure TfrmMenuRezvSV.PripraviBMformo(pforma : Tform);
Begin
//pforma.WindowState:=wsMaximized;
  pforma.BorderIcons:=pforma.BorderIcons- [biMinimize];
  pforma.Top:=frmMenuRezvSV.Top+pnlToolbar.Height+31; // 10 za border height
  pforma.left:=frmMenuRezvSV.Left+sv.width;
  pforma.width:=pnlMain.Width;
  pforma.height:=pnlMain.height;
  pforma.Position:=poDesigned;
  pforma.WindowState:=wsNormal;
End;

procedure TfrmMenuRezvSV.actCloseExecute(Sender: TObject);
begin
 self.Close;
end;

procedure TfrmMenuRezvSV.FormoVpanelo(Sender:Tform);
begin
  Sender.parent:=pnlMain;
  Sender.Align := alclient;
  Sender.BorderIcons := [];
  Sender.BorderStyle := bsNone;
  Sender.ManualDock(frmMenuRezvSV.pnlMain);
end;

procedure TfrmMenuRezvSV.FormoIzPanele(Sender:Tform);
begin
  Sender.parent:=nil;
  Sender.Align := alNone;
  Sender.BorderIcons := [biSystemMenu,biMaximize];
  Sender.BorderStyle := bsSizeable;
  Sender.close;
end;

procedure TfrmMenuRezvSV.actHitraRezervacijaExecute(Sender: TObject);
begin
  Rezervacije.HitraRezervacija(TekociObratF);
end;

procedure TfrmMenuRezvSV.actNapotniceExecute(Sender: TObject);
begin
//frmNapotnice
//  frmNapotnice.Show;
//  frmMenuRezvSV.FormoVpanelo(frmNapotnice);
//  frmNapotnice.btnCancel.enabled:=False;
  PripraviBMformo(frmNapotnice);
  frmNapotnice.btnZapri.Visible := False;
  Rezervacije.ObdelajNapotnice;
end;

procedure TfrmMenuRezvSV.actNavadnarezervacijaExecute(Sender: TObject);
begin
  Rezervacije.PocasnaRezervacija(TekociObratF);
end;

procedure TfrmMenuRezvSV.actRezervacijeExecute(Sender: TObject);
begin
// frmRezervacije
  frmMenuRezvSV.FormoVpanelo(frmRezervacije);
//  PripraviBMformo(frmRezervacije);
  Rezervacije.SeznamRezervacijSV(TekociObratF);
end;

procedure TfrmMenuRezvSV.actSeznamKongresovExecute(Sender: TObject);
begin
// frmPogodbeniCenik
//  frmPogodbeniCenik.Show;
//  frmMenuRezvSV.FormoVpanelo(frmPogodbeniCenik);
  PripraviBMformo(frmPogodbeniCenik);
//  frmPogodbeniCenik.btnCancel.Visible := True;
//  frmPogodbeniCenik.Button1.Visible := False;
  Rezervacije.SeznamKongresov;
end;

procedure TfrmMenuRezvSV.FormClose(Sender: TObject; var Action: TCloseAction);
begin
 if frmRezervacije.Parent<>nil then
    FormoIzPanele(frmRezervacije);
 if frmPogodbeniCenik.Parent<>nil then
    FormoIzPanele(frmPogodbeniCenik);
 if frmNapotnice.Parent<>nil then
    FormoIzPanele(frmNapotnice);
end;


procedure TfrmMenuRezvSV.cbObratChange(Sender: TObject);
begin
  try
    RecpGlob.TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  except
  end;
end;



procedure TfrmMenuRezvSV.FormCreate(Sender: TObject);
begin
  InicializirajGlobalneParametre;
  if InicializacijaRezHIT_prm then
    Rezervacije.InicializacijaHIT
  else
    Rezervacije.Inicializacija;

  {if (Recepcija_prm <> 'HIT') OR (prevedi_prm) then
    Rezervacije.Inicializacija
  else begin
    Rezervacije.InicializacijaHIT;
  end;}

  with cbObrat do
    begin
      Items.Assign(SeznamObratov);
      cbObrat.ItemIndex := PozicijaObrata(RecpGlob.TekociObrat);
    end;
  SV.CloseStyle := TSplitViewCloseStyle(1);


end;

procedure TfrmMenuRezvSV.FormKeyDown(Sender: TObject; var Key: Word; Shift:
    TShiftState);
begin
  if key=vk_escape then begin
    Close;
    Key := 0;
  end;
end;

procedure TfrmMenuRezvSV.FormShow(Sender: TObject);
begin
frmMenuRezvSV.PostaviBurgerMenu(true,true);
self.WindowState:=wsMaximized;
if VrstaZagona=1 then
  actRezervacije.Execute;
end;

procedure TfrmMenuRezvSV.imgMenuClick(Sender: TObject);
begin
  if SV.Opened then
    SV.Close
  else
    SV.Open;
end;

procedure TfrmMenuRezvSV.PostaviBurgerMenu(const pvidno,NEupostevajprivilegije:boolean);
var i : Integer;
begin
privilegiji.ProjektID:=61;
 i:=0;
 catMenuItems.Categories[0].items.Clear;
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actClose;
//
if privilegiji.dovoljeno(tekocaOseba,false,actRezervacije.Caption) or NEupostevajprivilegije then Begin
//if privilegiji.dovoljeno(false,actRezervacije.Caption) or NEupostevajprivilegije then Begin       // marjan 04.02.2019
  inc(i);
  catMenuItems.Categories[0].Items.Add;
  catMenuItems.Categories[0].Items[i].Action:=actRezervacije;
End;
if privilegiji.dovoljeno(tekocaOseba,false,actHitraRezervacija.Caption) or NEupostevajprivilegije then Begin
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actHitraRezervacija;
End;
if privilegiji.dovoljeno(tekocaOseba,false,actNavadnarezervacija.Caption) or NEupostevajprivilegije then Begin
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actNavadnarezervacija;
End;
if privilegiji.dovoljeno(tekocaOseba,false,actSeznamKongresov.Caption) or NEupostevajprivilegije then Begin
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actSeznamKongresov;
End;
if (privilegiji.dovoljeno(tekocaOseba,false,actNapotnice.Caption) or NEupostevajprivilegije) and NapotniceMain_prm then Begin
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actNapotnice;
End;
end;

end.
