unit FormBelezke;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, ExtCtrls, Menus, Vcl.Imaging.pngimage,
  Vcl.CategoryButtons, Vcl.WinXCtrls, System.ImageList, Vcl.ImgList,
  System.Actions, Vcl.ActnList;

type
  TfrmBelezke = class(TForm)
    StatusBar1: TStatusBar;
    MainMenu1: TMainMenu;
    pnlToolbar: TPanel;
    imgMenu: TImage;
    lblTitle: TLabel;
    cbObrat: TComboBox;
    ActionList1: TActionList;
    actBujenje: TAction;
    actPozabljeni: TAction;
    actSporocila: TAction;
    actDepo: TAction;
    actNapakeSob: TAction;
    ActSporocilaPyTV: TAction;
    imlIcons: TImageList;
    SV: TSplitView;
    catMenuItems: TCategoryButtons;
    pnlMain: TPanel;
    btnClose: TButton;
    actClose: TAction;
    procedure actBujenjeExecute(Sender: TObject);
    procedure actCloseExecute(Sender: TObject);
    procedure actDepoExecute(Sender: TObject);
    procedure actNapakeSobExecute(Sender: TObject);
    procedure actPozabljeniExecute(Sender: TObject);
    procedure actSporocilaExecute(Sender: TObject);
    procedure ActSporocilaPyTVExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure imgMenuClick(Sender: TObject);
  private
    { Private declarations }
    Procedure PripraviBMformo(pforma : Tform);
    procedure FormoVpanelo(Sender:Tform);
    procedure FormoIzpanele(Sender:Tform);
    procedure PostaviBurgerMenu(const pvidno,NEupostevajprivilegije:boolean);
  public
    { Public declarations }
  end;

var
  frmBelezke: TfrmBelezke;

implementation

uses FormBujenje, DataBelezke, DataSQL, FormPozabljeni,
  FormSporocila, FormDepo, FormDodajBujenje, FormDodajPozabljeni,
  FormDodajSporocila, FormDodajDepo, Global_params, FormSporocilaPyTV,
  FormNapakeSob, FormDodajNapakeSob, AppGlob, UnitPrivilegiji,FormCitanjeOsebe,
  FormCitanjeOsebeAD, DataKronologija;

{$R *.DFM}

Procedure TfrmBelezke.PripraviBMformo(pforma : Tform);
Begin
//pforma.WindowState:=wsMaximized;
pforma.BorderIcons:=pforma.BorderIcons- [biMinimize];
  pforma.Top:=frmBelezke.Top+pnlToolbar.Height+31; // 10 za border height
  pforma.left:=frmBelezke.Left+sv.width;
pforma.Position:=poDesigned;
pforma.WindowState:=wsNormal;
End;

procedure TfrmBelezke.actBujenjeExecute(Sender: TObject);
begin
  try
    if frmBujenje = nil then
       frmBujenje:=TfrmBujenje.create(self);
    if frmDodajBujenje = nil then
       frmDodajBujenje:=TfrmDodajBujenje.create(self);
    Prevedi_formo(18, frmBujenje);
    Prevedi_formo(18, frmDodajBujenje);
//    frmBujenje.btnCancel.enabled:=False;
//    frmBelezke.FormoVpanelo(frmBujenje);
    PripraviBMformo(frmBujenje);
    frmBujenje.ObdelajBujenje(0);
  finally
//    frmBujenje.Free;
//    frmBujenje:=Nil;
//    frmDodajBujenje.Free;
//    frmDodajBujenje:=Nil;
  end;
end;

procedure TfrmBelezke.actCloseExecute(Sender: TObject);
begin
self.close;
end;

procedure TfrmBelezke.actDepoExecute(Sender: TObject);
begin
  try
    if frmDepo = nil then
       frmDepo:=TfrmDepo.create(self);
    if frmDodajDepo = nil then
       frmDodajDepo:=TfrmDodajDepo.create(self);
    Prevedi_formo(18, frmDepo);
    Prevedi_formo(18, frmDodajDepo);
//    frmDepo.btnCancel.enabled:=False;
//    frmBelezke.FormoVpanelo(frmDepo);
    PripraviBMformo(frmDepo);
    frmDepo.ObdelajDepo;
  finally
//    frmDepo.Free;
//    frmDepo:=Nil;
//    frmDodajDepo.Free;
//    frmDodajDepo:=Nil;
  end;
end;

procedure TfrmBelezke.actNapakeSobExecute(Sender: TObject);
begin
  try
    if frmNapakeSob = nil then
       frmNapakeSob:=TfrmNapakeSob.create(self);
    if frmDodajNapakeSob = nil then
       frmDodajNapakeSob:=TfrmDodajNapakeSob.create(self);
    Prevedi_formo(18, frmNapakeSob);
    Prevedi_formo(18, frmDodajNapakeSob);
//    frmNapakeSob.btnCancel.enabled:=False;
//    frmBelezke.FormoVpanelo(frmNapakeSob);
    PripraviBMformo(frmNapakeSob);
    frmNapakeSob.ObdelajNapakeSob;
  finally
//    frmNapakeSob.Free;
//    frmNapakeSob:=Nil;
//    frmDodajNapakeSob.Free;
//    frmDodajNapakeSob:=Nil;
  end;
end;

procedure TfrmBelezke.actPozabljeniExecute(Sender: TObject);
begin
  try
    if frmPozabljeni = nil then
       frmPozabljeni:=TfrmPozabljeni.create(self);
    if frmDodajPozabljeni = nil then
       frmDodajPozabljeni:=TfrmDodajPozabljeni.create(self);
    Prevedi_formo(18, frmPozabljeni);
    Prevedi_formo(18, frmDodajPozabljeni);
//    frmPozabljeni.btnCancel.enabled:=False;
//    frmBelezke.FormoVpanelo(frmPozabljeni);
    PripraviBMformo(frmPozabljeni);
    frmPozabljeni.ObdelajPozabljenePredmete;
  finally
//    frmPozabljeni.Free;
//    frmPozabljeni:=Nil;
//    frmDodajPozabljeni.Free;
//    frmDodajPozabljeni:=Nil;
  end;
end;

procedure TfrmBelezke.actSporocilaExecute(Sender: TObject);
begin
  try
    if frmSporocila = nil then
       frmSporocila:=TfrmSporocila.create(self);
    if frmDodajSporocila = nil then
       frmDodajSporocila:=TfrmDodajSporocila.create(self);
    Prevedi_formo(18, frmSporocila);
    Prevedi_formo(18, frmDodajSporocila);
//    frmSporocila.btnCancel.enabled:=False;
//    frmBelezke.FormoVpanelo(frmSporocila);
    PripraviBMformo(frmSporocila);
    frmSporocila.ObdelajSporocila;
  finally
//    frmSporocila.Free;
//    frmSporocila:=Nil;
//    frmDodajSporocila.Free;
//    frmDodajSporocila:=Nil;
  end;
end;

procedure TfrmBelezke.ActSporocilaPyTVExecute(Sender: TObject);
begin
  try
    if frmSporocilaPyTV = nil then
       frmSporocilaPyTV:=TfrmSporocilaPyTV.create(self);
    Prevedi_formo(18, frmSporocilaPyTV);
//    frmSporocilaPyTV.btnCancel.enabled:=False;
//    frmBelezke.FormoVpanelo(frmSporocilaPyTV);
    PripraviBMformo(frmSporocilaPyTV);
    frmSporocilaPyTV.ObdelajSporocilaPyTV;
  finally
//    frmSporocilaPyTV.Free;
//    frmSporocilaPyTV:=Nil;
  end;
end;

procedure TfrmBelezke.FormCreate(Sender: TObject);
begin
  if WinMinimize_prm then begin
    Self.BorderIcons := [biSystemMenu,biMaximize];
  end;

  with cbObrat,dmBelezke do
    begin
      Items.Assign(SeznamObratov);
      cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
    end;

  if CheckPYTV_prm <> 1 then begin
//    frmBelezke.Height := frmBelezke.Height - 45;
    actNapakeSob.Visible := false;
    actNapakeSob.Enabled := false;
  end;

//  if not ((CheckPYTV_prm=1) AND NeBrisiPYTV_msg_prm) then begin
  if (CheckPYTV_prm<>1) then begin
//    frmBelezke.Height := frmBelezke.Height - 45;
    actSporocilaPyTV.Visible := false;
    actSporocilaPyTV.Enabled := false;
  end;
  SV.CloseStyle := TSplitViewCloseStyle(1);
end;

procedure TfrmBelezke.FormShow(Sender: TObject);

  procedure NastaviGumbe;
  var
    i : integer;
  begin
    for i := 0 to frmBelezke.ComponentCount - 1 do begin

      if (frmBelezke.Components[i] is TButton) AND
         (frmBelezke.Components[i] as TButton).Visible then
        (frmBelezke.Components[i] as TButton).Enabled := privilegiji.dovoljeno(false,(frmBelezke.Components[i] as TButton).Caption);

    end;
  end;

begin
  if (UpperCase(Application.Title) = 'BELEZKE') then begin

    if FDprijava then Begin
      if not frmcitanjeosebeAD.PrecitajOsebo(appglob.Uporabnik) then
        Application.Terminate
      else begin
        dmKronologija.VpisiKronologijo(dmBelezke.TekociObrat,  AppGlob.Uporabnik,now,'PRIJAVA V APLIKACIJO '+UpperCase(Application.Title)+' ŠIFRA OSEBE: '+ AppGlob.Uporabnik.ToString + ' ' + AppGlob.UporabnikovNaziv);
        Glob_Napaka_insert := false;
        Glob_Napaka_delete := false;
        try
          if PrioriteteDaNe then
            privilegiji.Nastavi_Menije(true,frmBelezke.MainMenu1,AppGlob.Uporabnik,71)
          else
            privilegiji.Nastavi_Menije(true,frmBelezke.MainMenu1,AppGlob.Uporabnik,60);
          Glob_Napaka_insert   := privilegiji.dovoljeno(False,'Napaka_sobe_nova');
          Glob_Napaka_delete   := privilegiji.dovoljeno(False,'Napaka_sobe_bisi');
        except
        end;
        Glob_servis := true;
      end;
    end
    else begin
      if not frmCitanjeOsebe.PrecitajOsebo(appglob.Uporabnik,Preverigeslo_prm) then
         Application.Terminate
      else begin
        dmKronologija.VpisiKronologijo(dmBelezke.TekociObrat,  AppGlob.Uporabnik,now,'PRIJAVA V APLIKACIJO '+UpperCase(Application.Title)+' ŠIFRA OSEBE: '+ AppGlob.Uporabnik.ToString + ' ' + AppGlob.UporabnikovNaziv);
        Glob_Napaka_insert := false;
        Glob_Napaka_delete := false;
        try
          if PrioriteteDaNe then
            privilegiji.Nastavi_Menije(true,frmBelezke.MainMenu1,AppGlob.Uporabnik,71)
          else
            privilegiji.Nastavi_Menije(true,frmBelezke.MainMenu1,AppGlob.Uporabnik,60);
          Glob_Napaka_insert   := privilegiji.dovoljeno(False,'Napaka_sobe_nova');
          Glob_Napaka_delete   := privilegiji.dovoljeno(False,'Napaka_sobe_bisi');
        except
        end;
        Glob_servis := true;
      end;
    end;
  end;

  if Glob_servis then begin
    actBujenje.Visible := false;
    actPozabljeni.Visible := false;
    actSporocila.Visible := false;
    actDepo.Visible := false;
    actSporocilaPyTV.Visible := false;
    actNapakeSob.Visible := true;

    actBujenje.Enabled := false;
    actPozabljeni.Enabled := false;
    actSporocila.Enabled := false;
    actDepo.Enabled := false;
    actSporocilaPyTV.Enabled := false;
    actNapakeSob.Enabled := true;
    frmBelezke.Caption := 'Vzdrževanje';


(*
    btnBujenje.Visible := false;
    btnPozabljeni.Visible := false;
    btnSporocila.Visible := false;
    btnDepo.Visible := false;
    btnSporocilaPyTV.Visible := false;
    btnNapakeSob.Visible := true;
    btnNapakeSob.Top := btnBujenje.Top;
    frmBelezke.Height := 200;
    frmBelezke.Caption := 'Vzdrževanje';

*)

  end;

  with cbObrat,dmBelezke do
    cbObrat.ItemIndex := PozicijaObrata(dmBelezke.TekociObrat);

  if (UpperCase(Application.Title) = 'BELEZKE') AND PrioriteteDaNe then begin
    try
//      privilegiji.Nastavi_Menije(true,MainMenu1,AppGlob.Uporabnik,71);
      frmBelezke.PostaviBurgerMenu(true,false)
//      NastaviGumbe;
    except
    end;
  end
  else
     frmBelezke.PostaviBurgerMenu(true,true);
end;

procedure TfrmBelezke.cbObratChange(Sender: TObject);
begin
  try
    with dmBelezke do
      TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  except
  end;
end;

procedure TfrmBelezke.FormClose(Sender: TObject; var Action: TCloseAction);
begin
// unièi formo
    if frmBujenje <> nil then Begin
      frmBujenje.Close;
      frmBujenje.Free;
      frmBujenje:=Nil;
    End;
    if frmDodajBujenje <> nil then Begin
      frmDodajBujenje.Close;
      frmDodajBujenje.Free;
      frmDodajBujenje:=Nil;
    End;

    if frmPozabljeni <> nil then Begin
      frmPozabljeni.Close;
      frmPozabljeni.Free;
      frmPozabljeni:=Nil;
    End;
    if frmDodajPozabljeni <> nil then Begin
      frmDodajPozabljeni.Close;
      frmDodajPozabljeni.Free;
      frmDodajPozabljeni:=Nil;
    End;

    if frmDepo <> nil then Begin
      frmDepo.Close;
      frmDepo.Free;
      frmDepo:=Nil;
    End;
    if frmDodajDepo <> nil then Begin
      frmDodajDepo.Close;
      frmDodajDepo.Free;
      frmDodajDepo:=Nil;
    End;

    if frmSporocila <> nil then Begin
      frmSporocila.Close;
      frmSporocila.Free;
      frmSporocila:=Nil;
    End;
    if frmDodajSporocila <> nil then Begin
      frmDodajSporocila.Close;
      frmDodajSporocila.Free;
      frmDodajSporocila:=Nil;
    End;

    if frmNapakeSob <> nil then Begin
      frmNapakeSob.Close;
      frmNapakeSob.Free;
      frmNapakeSob:=Nil;
    End;
    if frmDodajNapakeSob <> nil then Begin
      frmDodajNapakeSob.Close;
      frmDodajNapakeSob.Free;
      frmDodajNapakeSob:=Nil;
    End;

    if frmSporocilaPyTV <> nil then Begin
      frmSporocilaPyTV.Close;
      frmSporocilaPyTV.Free;
      frmSporocilaPyTV:=Nil;
    End;

end;

procedure TfrmBelezke.FormKeyDown(Sender: TObject; var Key: Word; Shift:
    TShiftState);
begin
  if key=vk_escape then begin
    Close;
    Key := 0;
  end;
end;

procedure TfrmBelezke.imgMenuClick(Sender: TObject);
begin
  if SV.Opened then
    SV.Close
  else
    SV.Open;
end;

procedure TfrmBelezke.FormoVpanelo(Sender:Tform);
begin
  Sender.parent:=pnlMain;
  Sender.Align := alclient;
  Sender.BorderIcons := [];
  Sender.BorderStyle := bsNone;
end;

procedure TfrmBelezke.FormoIzPanele(Sender:Tform);
begin
  Sender.parent:=nil;
  Sender.Align := alclient;
  Sender.BorderIcons := [];
  Sender.BorderStyle := bsSizeable;
  Sender.close;
end;

procedure TfrmBelezke.PostaviBurgerMenu(const pvidno,NEupostevajprivilegije:boolean);
var i : Integer;
begin
 i:=0;
 catMenuItems.Categories[0].items.Clear;
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actClose;
//
if privilegiji.dovoljeno(false,actBujenje.Caption) or NEupostevajprivilegije then Begin
  inc(i);
  catMenuItems.Categories[0].Items.Add;
  catMenuItems.Categories[0].Items[i].Action:=actBujenje;
End;
if privilegiji.dovoljeno(false,actDepo.Caption) or NEupostevajprivilegije then Begin
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actDepo;
End;
if privilegiji.dovoljeno(false,actPozabljeni.Caption) or NEupostevajprivilegije then Begin
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actPozabljeni;
End;
if privilegiji.dovoljeno(false,actSporocila.Caption) or NEupostevajprivilegije then Begin
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actSporocila;
End;
if privilegiji.dovoljeno(false,actNapakeSob.Caption) or NEupostevajprivilegije then Begin
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actNapakeSob;
End;
if privilegiji.dovoljeno(false,ActSporocilaPyTV.Caption) or NEupostevajprivilegije then Begin
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=ActSporocilaPyTV;
End;

end;


end.
