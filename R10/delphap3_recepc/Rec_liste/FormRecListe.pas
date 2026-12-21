unit FormRecListe;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Mask, StdCtrls, ComCtrls, ExtCtrls, Menus, Vcl.CategoryButtons, Vcl.WinXCtrls,
  System.ImageList, Vcl.ImgList, System.Actions, Vcl.ActnList,
  Vcl.Imaging.pngimage;



type
  TfrmRecListe = class(TForm)
    StatusBar1: TStatusBar;
    MainMenu: TMainMenu;
    pnlToolbar: TPanel;
    imgMenu: TImage;
    lblTitle: TLabel;
    cbObrat: TComboBox;
    ActionList1: TActionList;
    actZasedenost: TAction;
    actGibZased: TAction;
    actProsteSobe: TAction;
    actBlokirane: TAction;
    actSeznamSob: TAction;
    imlIcons: TImageList;
    SV: TSplitView;
    catMenuItems: TCategoryButtons;
    actUNZ: TAction;
    actGostiABC: TAction;
    actStausiGostov: TAction;
    actListaStor: TAction;
    actOdhodi: TAction;
    actOdhodRez: TAction;
    actSaldoOdhodi: TAction;
    actSobarice: TAction;
    actKuhinja: TAction;
    actNapoved: TAction;
    actPrispeliGosti: TAction;
    actRezPrihodi: TAction;
    actPredcasni: TAction;
    actAktivRez: TAction;
    actKnjiga: TAction;
    pnlMain: TPanel;
    btnClose: TButton;
    actClose: TAction;
    actKuhinja_dan: TAction;
    actKuhinja_napoved: TAction;
    actZasedenostHotel: TAction;
    procedure actAktivRezExecute(Sender: TObject);
    procedure actBlokiraneExecute(Sender: TObject);
    procedure actCloseExecute(Sender: TObject);
    procedure actGibZasedExecute(Sender: TObject);
    procedure actGostiABCExecute(Sender: TObject);
    procedure actKnjigaExecute(Sender: TObject);
    procedure actKuhinjaExecute(Sender: TObject);
    procedure actKuhinja_danExecute(Sender: TObject);
    procedure actListaStorExecute(Sender: TObject);
    procedure actNapovedExecute(Sender: TObject);
    procedure actOdhodiExecute(Sender: TObject);
    procedure actOdhodRezExecute(Sender: TObject);
    procedure actPredcasniExecute(Sender: TObject);
    procedure actPrispeliGostiExecute(Sender: TObject);
    procedure actProsteSobeExecute(Sender: TObject);
    procedure actRezPrihodiExecute(Sender: TObject);
    procedure actSaldoOdhodiExecute(Sender: TObject);
    procedure actSeznamSobExecute(Sender: TObject);
    procedure actSobariceExecute(Sender: TObject);
    procedure actStausiGostovExecute(Sender: TObject);
    procedure actUNZExecute(Sender: TObject);
    procedure actZasedenostExecute(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure imgMenuClick(Sender: TObject);
    procedure actKuhinja_napovedExecute(Sender: TObject);
    procedure actZasedenostHotelExecute(Sender: TObject);
  private
    { Private declarations }
    procedure FormoVpanelo(Sender:Tform);
    procedure FormoIzpanele(Sender:Tform);
    Procedure PripraviBMformo(pforma : Tform);
    procedure PostaviBurgerMenu(const pvidno,NEupostevajprivilegije:boolean);
  public
    { Public declarations }
  end;

var
  frmRecListe: TfrmRecListe;

implementation

uses DataListe, FormOdhodi, FormUNZ, FormSobarice, FormKuhinja,
  FormListaRezerv, FormGostiABC, FormZasedTipi, FormProsteSobe,
  FormKnjigaGostov, FormQR_SeznamSob, FormOdhodiSaldo,
  FormAktivneRezervacije, DataSQL, FormListaStoritve, Global_params,
  FormOdhodiRezervacije, FormListaPrispeli, UnitKonvertSQL,
  FormNapovedKuhinji, FormGibanjeZased, FormBlokiraneSobe, FormPredcasniOdh,
  FormStatusiGostov, AppGlob, UnitPrivilegiji, FormKuhinja_Dan,
  FormKuhinja_Napoved, FormZasedenost;

{$R *.DFM}

Procedure TfrmRecListe.PripraviBMformo(pforma : Tform);
Begin
  pforma.BorderIcons:=pforma.BorderIcons- [biMinimize];
  pforma.Top:=frmRecListe.Top+pnlToolbar.Height+31; // 10 za border height
  pforma.left:=frmRecListe.Left+sv.width;
  pforma.Position:=poDesigned;
//  pforma.WindowState:=wsNormal;
  pforma.WindowState:=wsMaximized;
End;


procedure TfrmRecListe.actAktivRezExecute(Sender: TObject);
begin
  try
    if frmAktivneRezervacije = nil then begin
      frmAktivneRezervacije:=TfrmAktivneRezervacije.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmAktivneRezervacije');
      Prevedi_formo(16, frmAktivneRezervacije);
    end;
//    frmAktivneRezervacije.btnCancel.Enabled:=False;
//    frmRecListe.FormoVpanelo(frmAktivneRezervacije);
    frmRecListe.PripraviBMformo(frmAktivneRezervacije);
    frmAktivneRezervacije.ObdelajAktivneRezervacije;
  finally
    frmAktivneRezervacije.Free;
    frmAktivneRezervacije:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.actBlokiraneExecute(Sender: TObject);
begin
  try
    if frmBlokiraneSobe = nil then begin
      frmBlokiraneSobe:=TfrmBlokiraneSobe.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmBlokiraneSobe');
      Prevedi_formo(16, frmBlokiraneSobe);
    end;
//    frmBlokiraneSobe.btnCancel.Enabled:=False;
//    frmRecListe.FormoVpanelo(frmBlokiraneSobe);
    frmRecListe.PripraviBMformo(frmBlokiraneSobe);
    frmBlokiraneSobe.ObdelajBlokiraneSobe;
  finally
    frmBlokiraneSobe.Free;
    frmBlokiraneSobe:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.actCloseExecute(Sender: TObject);
var
  Close: Integer;
begin
 self.Close;
end;

procedure TfrmRecListe.actGibZasedExecute(Sender: TObject);
begin
  try
    if frmGibanjeZased = nil then begin
      frmGibanjeZased:=TfrmGibanjeZased.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmGibanjeZased');
      Prevedi_formo(16, frmGibanjeZased);
    end;
//    frmGibanjeZased.btnCancel.Enabled:=False;
//    frmRecListe.FormoVpanelo(frmGibanjeZased);
    frmRecListe.PripraviBMformo(frmGibanjeZased);
    frmGibanjeZased.ObdelajGibanjeZasedenosti;
  finally
    frmGibanjeZased.Free;
    frmGibanjeZased:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.actGostiABCExecute(Sender: TObject);
begin
  try
    if frmGostiABC = nil then begin
      frmGostiABC:=TfrmGostiABC.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmGostiABC');
      Prevedi_formo(16, frmGostiABC);
    end;
//    frmGostiABC.btnCancel.Enabled:=False;
//    frmRecListe.FormoVpanelo(frmGostiABC);
    frmRecListe.PripraviBMformo(frmGostiABC);
    frmGostiABC.ObdelajListoGostovABC;
  finally
    frmGostiABC.Free;
    frmGostiABC:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.actKnjigaExecute(Sender: TObject);
begin
  try
    if frmKnjigaGostov = nil then begin
      frmKnjigaGostov:=TfrmKnjigaGostov.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmKnjigaGostov');
      Prevedi_formo(16, frmKnjigaGostov);
    end;
//    frmKnjigaGostov.btnCancel.Enabled:=False;
//    frmRecListe.FormoVpanelo(frmKnjigaGostov);
    frmRecListe.PripraviBMformo(frmKnjigaGostov);
    frmKnjigaGostov.ObdelajKnjigoGostov;
  finally
    frmKnjigaGostov.Free;
    frmKnjigaGostov:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.actKuhinjaExecute(Sender: TObject);
begin
  try
    if frmKuhinja = nil then begin
      frmKuhinja:=TfrmKuhinja.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmKuhinja');
      Prevedi_formo(16, frmKuhinja);
    end;
//    frmKuhinja.btnCancel.Enabled:=False;
//    frmRecListe.FormoVpanelo(frmKuhinja);
    frmRecListe.PripraviBMformo(frmKuhinja);
    frmKuhinja.ObdelajPorociloKuhinji;
  finally
    frmKuhinja.Free;
    frmKuhinja:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.actKuhinja_danExecute(Sender: TObject);
begin
  try
    if frmKuhinjaDan = nil then begin
      frmKuhinjaDan:=TfrmKuhinjaDan.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmKuhinjaDan');
      Prevedi_formo(16, frmKuhinjaDan);
    end;
//    frmKuhinja_Dan.btnCancel.Enabled:=False;
//    frmRecListe.FormoVpanelo(frmKuhinja_Dan);
    frmRecListe.PripraviBMformo(frmKuhinjaDan);
    frmKuhinjaDan.ObdelajPorociloKuhinji;
  finally
    frmKuhinjaDan.Free;
    frmKuhinjaDan:=Nil;
  end;

  Screen.Cursor := crArrow;
end;


procedure TfrmRecListe.actKuhinja_napovedExecute(Sender: TObject);
begin
  try
    if frmKuhinja_Napoved = nil then begin
      frmKuhinja_Napoved:=TfrmKuhinja_Napoved.create(self);
//      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmNapovedKuhinji');
      Prevedi_formo(16, frmKuhinja_Napoved);
    end;
//    frmNapovedKuhinji.btnCancel.Enabled:=False;
//    frmRecListe.FormoVpanelo(frmNapovedKuhinji);
    frmRecListe.PripraviBMformo(frmKuhinja_Napoved);
    frmKuhinja_Napoved.ObdelajNapovedKuhinji;
  finally
    frmKuhinja_Napoved.Free;
    frmKuhinja_Napoved:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.actListaStorExecute(Sender: TObject);
begin
  try
    if frmListaStoritve = nil then begin
      frmListaStoritve:=TfrmListaStoritve.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmListaStoritve');
      Prevedi_formo(16, frmListaStoritve);
    end;
//    frmListaStoritve.btnCancel.Enabled:=False;
//    frmRecListe.FormoVpanelo(frmListaStoritve);
    frmRecListe.PripraviBMformo(frmListaStoritve);
    frmListaStoritve.ObdelajListoStoritve;
  finally
    frmListaStoritve.Free;
    frmListaStoritve:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.actNapovedExecute(Sender: TObject);
begin
  try
    if frmNapovedKuhinji = nil then begin
      frmNapovedKuhinji:=TfrmNapovedKuhinji.create(self);
//      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmNapovedKuhinji');
      Prevedi_formo(16, frmNapovedKuhinji);
    end;
//    frmNapovedKuhinji.btnCancel.Enabled:=False;
//    frmRecListe.FormoVpanelo(frmNapovedKuhinji);
    frmRecListe.PripraviBMformo(frmNapovedKuhinji);
    frmNapovedKuhinji.ObdelajNapovedKuhinji;
  finally
    frmNapovedKuhinji.Free;
    frmNapovedKuhinji:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.actOdhodiExecute(Sender: TObject);
begin
  try
    if frmOdhodi = nil then begin
      frmOdhodi:=TfrmOdhodi.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmOdhodi');
      Prevedi_formo(16, frmOdhodi);
    end;
//    frmOdhodi.btnCancel.Enabled:=False;
//    frmRecListe.FormoVpanelo(frmOdhodi);
    frmRecListe.PripraviBMformo(frmOdhodi);
    frmOdhodi.ObdelajListoOdhodov;
  finally
    frmOdhodi.Free;
    frmOdhodi:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.actOdhodRezExecute(Sender: TObject);
begin
  try
    if frmOdhodiRezervacije = nil then begin
      frmOdhodiRezervacije:=TfrmOdhodiRezervacije.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmOdhodiRezervacije');
      Prevedi_formo(16, frmOdhodiRezervacije);
    end;
//    frmOdhodiRezervacije.btnCancel.Enabled:=False;
//    frmRecListe.FormoVpanelo(frmOdhodiRezervacije);
    frmRecListe.PripraviBMformo(frmOdhodiRezervacije);
    frmOdhodiRezervacije.ObdelajListoOdhodovPrekoRezervacij;
  finally
    frmOdhodiRezervacije.Free;
    frmOdhodiRezervacije:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.actPredcasniExecute(Sender: TObject);
begin
  try
    if frmPredcasniOdh = nil then begin
      frmPredcasniOdh:=TfrmPredcasniOdh.create(self);
      {KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmPredcasniOdh');}
      Prevedi_formo(16, frmPredcasniOdh);
    end;
//    frmPredcasniOdh.btnCancel.Enabled:=False;
//    frmRecListe.FormoVpanelo(frmPredcasniOdh);
    frmRecListe.PripraviBMformo(frmPredcasniOdh);
    frmPredcasniOdh.ObdelajPredcasneOdhode;
  finally
    frmPredcasniOdh.Free;
    frmPredcasniOdh:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.actPrispeliGostiExecute(Sender: TObject);
begin
  try
    if frmListaPrispeli = nil then begin
      frmListaPrispeli:=TfrmListaPrispeli.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmListaPrispeli');
      Prevedi_formo(16, frmListaPrispeli);
    end;
//    frmListaPrispeli.btnCancel.Enabled:=False;
//    frmRecListe.FormoVpanelo(frmListaPrispeli);
    frmRecListe.PripraviBMformo(frmListaPrispeli);
    frmListaPrispeli.ObdelajListoPrispelih;
  finally
    frmListaPrispeli.Free;
    frmListaPrispeli:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.actProsteSobeExecute(Sender: TObject);
begin
  try
    if frmProsteSobe = nil then begin
      frmProsteSobe:=TfrmProsteSobe.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmProsteSobe');
      Prevedi_formo(16, frmProsteSobe);
    end;
//    frmProsteSobe.btnCancel.Enabled:=False;
//    frmRecListe.FormoVpanelo(frmProsteSobe);
    frmRecListe.PripraviBMformo(frmProsteSobe);
    frmProsteSobe.ObdelajListoProstihSob;
  finally
    frmProsteSobe.Free;
    frmProsteSobe:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.actRezPrihodiExecute(Sender: TObject);
begin
  try
    if frmListaRezerv = nil then begin
      frmListaRezerv:=TfrmListaRezerv.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmListaRezerv');
      Prevedi_formo(16, frmListaRezerv);
    end;
//    frmListaRezerv.btnCancel.Enabled:=False;
//    frmRecListe.FormoVpanelo(frmListaRezerv);
    frmRecListe.PripraviBMformo(frmListaRezerv);
    frmListaRezerv.ObdelajListoRezervacij;
  finally
    frmListaRezerv.Free;
    frmListaRezerv:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.actSaldoOdhodiExecute(Sender: TObject);
begin
  try
    if frmOdhodiSaldo = nil then begin
      frmOdhodiSaldo:=TfrmOdhodiSaldo.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmOdhodiSaldo');
      Prevedi_formo(16, frmOdhodiSaldo);
    end;
//    frmOdhodiSaldo.btnCancel.Enabled:=False;
//    frmRecListe.FormoVpanelo(frmOdhodiSaldo);
    frmRecListe.PripraviBMformo(frmOdhodiSaldo);
    frmOdhodiSaldo.ObdelajOdhodeInSaldo;
  finally
    frmOdhodiSaldo.Free;
    frmOdhodiSaldo:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.actSeznamSobExecute(Sender: TObject);
begin
  try
    if QR_SeznamSob = nil then begin
      QR_SeznamSob:=TQR_SeznamSob.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_SeznamSob');
      Prevedi_formo(16, QR_SeznamSob);
    end;

    dmListe.DatumOd := Date;
    TiskajSeznamSob;
  finally
    QR_SeznamSob.Free;
    QR_SeznamSob:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.actSobariceExecute(Sender: TObject);
begin
  try
    if frmSobarice = nil then begin
      frmSobarice:=TfrmSobarice.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmSobarice');
      Prevedi_formo(16, frmSobarice);
    end;
//    frmSobarice.btnCancel.Enabled:=False;
//    frmRecListe.FormoVpanelo(frmSobarice);
    frmRecListe.PripraviBMformo(frmSobarice);
    frmSobarice.ObdelajListoZaSobarice;
  finally
    frmSobarice.Free;
    frmSobarice:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.actStausiGostovExecute(Sender: TObject);
begin
  try
    if frmStatusiGostov = nil then begin
      frmStatusiGostov:=TfrmStatusiGostov.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmStatusiGostov');
      Prevedi_formo(16, frmStatusiGostov);
    end;
//    frmStatusiGostov.btnCancel.Enabled:=False;
//    frmRecListe.FormoVpanelo(frmStatusiGostov);
    frmRecListe.PripraviBMformo(frmStatusiGostov);
    frmStatusiGostov.ObdelajStatuseGostov;
  finally
    frmStatusiGostov.Free;
    frmStatusiGostov:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.actUNZExecute(Sender: TObject);
begin
  try
    if frmUNZ = nil then begin
      frmUNZ:=TfrmUNZ.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmUNZ');
      Prevedi_formo(16, frmUNZ);
    end;
//    frmUNZ.btnCancel.Enabled:=False;
//    frmRecListe.FormoVpanelo(frmUNZ);
    frmRecListe.PripraviBMformo(frmUNZ);
    frmUNZ.ObdelajListoZaUNZ;
  finally
    frmUNZ.Free;
    frmUNZ:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.actZasedenostHotelExecute(Sender: TObject);
begin
  try
    if frmZasedenost = nil then begin
      frmZasedenost:=TfrmZasedenost.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmZasedenost');
      Prevedi_formo(16, frmZasedenost);
    end;

    frmZasedenost.ObdelajZasedenost;

  finally
    frmZasedenost.Free;
    frmZasedenost:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.actZasedenostExecute(Sender: TObject);
begin
  try
    if frmZasedTipi = nil then begin
      frmZasedTipi:=TfrmZasedTipi.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmZasedTipi');
      Prevedi_formo(16, frmZasedTipi);
    end;
//    frmZasedTipi.btnCancel.Enabled:=False;
//    frmRecListe.FormoVpanelo(frmZasedTipi);
    frmRecListe.PripraviBMformo(frmZasedTipi);
    frmZasedTipi.ObdelajZasedenostTipov(Date);
  finally
    frmZasedTipi.Free;
    frmZasedTipi:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.FormCreate(Sender: TObject);
begin
  InicializirajGlobalneParametre;

  if WinMinimize_prm then begin
    Self.BorderIcons := [biSystemMenu,biMaximize];
  end;

  with cbObrat,dmListe do
    begin
      Items.Assign(SeznamObratov);
      cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
    end;
  SV.CloseStyle := TSplitViewCloseStyle(1);
end;

procedure TfrmRecListe.cbObratChange(Sender: TObject);
begin
  try
    with dmListe do
      TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  except
  end;
end;

procedure TfrmRecListe.FormShow(Sender: TObject);
var
  I,J : integer;

  procedure NastaviGumbe;
  var
    i : integer;
  begin
    for i := 0 to frmRecListe.ComponentCount - 1 do begin

      if (frmRecListe.Components[i] is TButton) AND
         (frmRecListe.Components[i] as TButton).Visible then
        (frmRecListe.Components[i] as TButton).Enabled := privilegiji.dovoljeno(false,(frmRecListe.Components[i] as TButton).Caption);

    end;
  end;

begin
  dmListe.TekocaOseba := AppGlob.Uporabnik;
  with cbObrat,dmListe do
    cbObrat.ItemIndex := PozicijaObrata(dmListe.TekociObrat);

  actKnjiga.Enabled := Glob_KnjigaGostov;
  actUNZ.Visible := false;

  actKuhinja.Visible := not Kuhinja_NOVO_prm;
  actNapoved.Visible := not Kuhinja_NOVO_prm;

  actKuhinja_dan.Visible := Kuhinja_NOVO_prm;
  actKuhinja_napoved.Visible := Kuhinja_NOVO_prm;


  catMenuItems.Categories[0].items.Clear;
  J := 0;
  for I := 0 to ActionList1.ActionCount-1 do begin
    if ActionList1.Actions[I].Visible then begin
      catMenuItems.Categories[0].Items.Add;
      catMenuItems.Categories[0].Items[J].Action:= ActionList1.Actions[I];
      Inc(J);
    end;
  end;

  if (UpperCase(Application.Title) = 'REC_LISTE') then begin

    if (AppTitle_prm<>'') then
      Application.Title := Application.Title + ' ' + AppTitle_prm;

    if (AppIcon_prm<>'') AND (FileExists(ExeFilePath + AppIcon_prm)) then
      Application.Icon.LoadFromFile(ExeFilePath + AppIcon_prm);

    Glob_KnjigaGostov := true;
    actKnjiga.Enabled := Glob_KnjigaGostov;

    if PrioriteteDaNe AND RecListeLogIn_prm then begin
      try
        privilegiji.Nastavi_Menije(true,MainMenu,AppGlob.Uporabnik,66);
        frmRecListe.PostaviBurgerMenu(True,False);
//        NastaviGumbe;
      except
      end;
    end
    else if (Recepcija_prm='HIT') and (Prevedi_prm) then begin
      try
        privilegiji.Nastavi_Menije(true,MainMenu,AppGlob.Uporabnik,60);
        frmRecListe.PostaviBurgerMenu(True,true);
        Glob_KnjigaGostov := privilegiji.dovoljeno(False,'Knjiga_gostov');
        actKnjiga.Enabled := Glob_KnjigaGostov;

      except
      end;
    end;

  end;
end;

procedure TfrmRecListe.FormoVpanelo(Sender:Tform);
begin
  Sender.parent:=pnlMain;
  Sender.Align := alclient;
  Sender.BorderIcons := [];
  Sender.BorderStyle := bsNone;
end;

procedure TfrmRecListe.FormoIzPanele(Sender:Tform);
begin
  Sender.parent:=nil;
  Sender.Align := alclient;
  Sender.BorderIcons := [];
  Sender.BorderStyle := bsSizeable;
  Sender.close;
end;

procedure TfrmRecListe.imgMenuClick(Sender: TObject);
begin
  if SV.Opened then
    SV.Close
  else
    SV.Open;
end;

procedure TfrmRecListe.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if frmAktivneRezervacije<>nil then Begin
    frmAktivneRezervacije.Close;
    frmAktivneRezervacije.Free;
    frmAktivneRezervacije:=Nil;
  End;

  if frmZasedTipi<>nil then Begin
    frmZasedTipi.Close;
    frmZasedTipi.Free;
    frmZasedTipi:=Nil;
  End;

  if frmGibanjeZased<>nil then Begin
    frmGibanjeZased.Close;
    frmGibanjeZased.Free;
    frmGibanjeZased:=Nil;
  End;

  if frmBlokiraneSobe<>nil then Begin
    frmBlokiraneSobe.Close;
    frmBlokiraneSobe.Free;
    frmBlokiraneSobe:=Nil;
  End;

  if frmGostiABC<>nil then Begin
    frmGostiABC.Close;
    frmGostiABC.Free;
    frmGostiABC:=Nil;
  End;

  if frmKnjigaGostov<>nil then Begin
    frmKnjigaGostov.Close;
    frmKnjigaGostov.Free;
    frmKnjigaGostov:=Nil;
  End;

  if frmKuhinja<>nil then Begin
    frmKuhinja.Close;
    frmKuhinja.Free;
    frmKuhinja:=Nil;
  End;

  if frmListaStoritve<>nil then Begin
    frmListaStoritve.Close;
    frmListaStoritve.Free;
    frmListaStoritve:=Nil;
  End;

  if frmNapovedKuhinji<>nil then Begin
    frmNapovedKuhinji.Close;
    frmNapovedKuhinji.Free;
    frmNapovedKuhinji:=Nil;
  End;

  if frmOdhodi<>nil then Begin
    frmOdhodi.Close;
    frmOdhodi.Free;
    frmOdhodi:=Nil;
  End;

  if frmOdhodiRezervacije<>nil then Begin
    frmOdhodiRezervacije.Close;
    frmOdhodiRezervacije.Free;
    frmOdhodiRezervacije:=Nil;
  End;

  if frmPredcasniOdh<>nil then Begin
    frmPredcasniOdh.Close;
    frmPredcasniOdh.Free;
    frmPredcasniOdh:=Nil;
  End;

  if frmListaPrispeli<>nil then Begin
    frmListaPrispeli.Close;
    frmListaPrispeli.Free;
    frmListaPrispeli:=Nil;
  End;

  if frmProsteSobe<>nil then Begin
    frmProsteSobe.Close;
    frmProsteSobe.Free;
    frmProsteSobe:=Nil;
  End;

  if frmListaRezerv<>nil then Begin
    frmListaRezerv.Close;
    frmListaRezerv.Free;
    frmListaRezerv:=Nil;
  End;

  if frmOdhodiSaldo<>nil then Begin
    frmOdhodiSaldo.Close;
    frmOdhodiSaldo.Free;
    frmOdhodiSaldo:=Nil;
  End;

  if frmSobarice<>nil then Begin
    frmSobarice.Close;
    frmSobarice.Free;
    frmSobarice:=Nil;
  End;

  if frmStatusiGostov<>nil then Begin
    frmStatusiGostov.Close;
    frmStatusiGostov.Free;
    frmStatusiGostov:=Nil;
  End;

  if frmUNZ<>nil then Begin
    frmUNZ.Close;
    frmUNZ.Free;
    frmUNZ:=Nil;
  End;


end;

procedure TfrmRecListe.FormKeyDown(Sender: TObject; var Key: Word; Shift:
    TShiftState);
begin
  if key=vk_escape then begin
    Close;
    Key := 0;
  end;
end;


procedure TfrmRecListe.PostaviBurgerMenu(const pvidno,NEupostevajprivilegije:boolean);
var I,J : Integer;
begin

  catMenuItems.Categories[0].items.Clear;
  J := 0;
  for I := 0 to ActionList1.ActionCount-1 do begin
    if ActionList1.Actions[I].Visible AND
       privilegiji.dovoljeno(false, ActionList1.Actions[I].Caption) or NEupostevajprivilegije then Begin
      catMenuItems.Categories[0].Items.Add;
      catMenuItems.Categories[0].Items[J].Action:= ActionList1.Actions[I];
      Inc(J);
    end;
  end;



//
// i:=0;
// catMenuItems.Categories[0].items.Clear;
// catMenuItems.Categories[0].Items.Add;
// catMenuItems.Categories[0].Items[i].Action:=actClose;
////
//if privilegiji.dovoljeno(false,actZasedenost.Caption) or NEupostevajprivilegije then Begin
//  inc(i);
//  catMenuItems.Categories[0].Items.Add;
//  catMenuItems.Categories[0].Items[i].Action:=actZasedenost;
//End;
//if privilegiji.dovoljeno(false,actGibZased.Caption) or NEupostevajprivilegije then Begin
// inc(i);
// catMenuItems.Categories[0].Items.Add;
// catMenuItems.Categories[0].Items[i].Action:=actGibZased;
//End;
//if privilegiji.dovoljeno(false,actProsteSobe.Caption) or NEupostevajprivilegije then Begin
// inc(i);
// catMenuItems.Categories[0].Items.Add;
// catMenuItems.Categories[0].Items[i].Action:=actProsteSobe;
//End;
//if privilegiji.dovoljeno(false,actBlokirane.Caption) or NEupostevajprivilegije then Begin
// inc(i);
// catMenuItems.Categories[0].Items.Add;
// catMenuItems.Categories[0].Items[i].Action:=actBlokirane;
//End;
//if privilegiji.dovoljeno(false,actSeznamSob.Caption) or NEupostevajprivilegije then Begin
// inc(i);
// catMenuItems.Categories[0].Items.Add;
// catMenuItems.Categories[0].Items[i].Action:=actSeznamSob;
//End;
//if privilegiji.dovoljeno(false,actGostiABC.Caption) or NEupostevajprivilegije then Begin
// inc(i);
// catMenuItems.Categories[0].Items.Add;
// catMenuItems.Categories[0].Items[i].Action:=actGostiABC;
//End;
//if privilegiji.dovoljeno(false,actStausiGostov.Caption) or NEupostevajprivilegije then Begin
//  inc(i);
//  catMenuItems.Categories[0].Items.Add;
//  catMenuItems.Categories[0].Items[i].Action:=actStausiGostov;
//End;
//if privilegiji.dovoljeno(false,actListaStor.Caption) or NEupostevajprivilegije then Begin
// inc(i);
// catMenuItems.Categories[0].Items.Add;
// catMenuItems.Categories[0].Items[i].Action:=actListaStor;
//End;
//if privilegiji.dovoljeno(false,actOdhodi.Caption) or NEupostevajprivilegije then Begin
// inc(i);
// catMenuItems.Categories[0].Items.Add;
// catMenuItems.Categories[0].Items[i].Action:=actOdhodi;
//End;
//if privilegiji.dovoljeno(false,actOdhodRez.Caption) or NEupostevajprivilegije then Begin
// inc(i);
// catMenuItems.Categories[0].Items.Add;
// catMenuItems.Categories[0].Items[i].Action:=actOdhodRez;
//End;
//if privilegiji.dovoljeno(false,actSaldoOdhodi.Caption) or NEupostevajprivilegije then Begin
// inc(i);
// catMenuItems.Categories[0].Items.Add;
// catMenuItems.Categories[0].Items[i].Action:=actSaldoOdhodi;
//End;
//if privilegiji.dovoljeno(false,actSobarice.Caption) or NEupostevajprivilegije then Begin
// inc(i);
// catMenuItems.Categories[0].Items.Add;
// catMenuItems.Categories[0].Items[i].Action:=actSobarice;
//End;
//
//if privilegiji.dovoljeno(false,actKuhinja.Caption) or NEupostevajprivilegije then Begin
// inc(i);
// catMenuItems.Categories[0].Items.Add;
// catMenuItems.Categories[0].Items[i].Action:=actKuhinja;
//End;
//if privilegiji.dovoljeno(false,actNapoved.Caption) or NEupostevajprivilegije then Begin
// inc(i);
// catMenuItems.Categories[0].Items.Add;
// catMenuItems.Categories[0].Items[i].Action:=actNapoved;
//End;
//if privilegiji.dovoljeno(false,actPrispeliGosti.Caption) or NEupostevajprivilegije then Begin
// inc(i);
// catMenuItems.Categories[0].Items.Add;
// catMenuItems.Categories[0].Items[i].Action:=actPrispeliGosti;
//End;
//if privilegiji.dovoljeno(false,actRezPrihodi.Caption) or NEupostevajprivilegije then Begin
// inc(i);
// catMenuItems.Categories[0].Items.Add;
// catMenuItems.Categories[0].Items[i].Action:=actRezPrihodi;
//End;
//if privilegiji.dovoljeno(false,actPredcasni.Caption) or NEupostevajprivilegije then Begin
// inc(i);
// catMenuItems.Categories[0].Items.Add;
// catMenuItems.Categories[0].Items[i].Action:=actPredcasni;
//End;
//if privilegiji.dovoljeno(false,actAktivRez.Caption) or NEupostevajprivilegije then Begin
// inc(i);
// catMenuItems.Categories[0].Items.Add;
// catMenuItems.Categories[0].Items[i].Action:=actAktivRez;
//End;
//if privilegiji.dovoljeno(false,actKnjiga.Caption) or NEupostevajprivilegije then Begin
// inc(i);
// catMenuItems.Categories[0].Items.Add;
// catMenuItems.Categories[0].Items[i].Action:=actKnjiga;
//End;
////if privilegiji.dovoljeno(false,actUNZ.Caption) or NEupostevajprivilegije then Begin
//// inc(i);
//// catMenuItems.Categories[0].Items.Add;
//// catMenuItems.Categories[0].Items[i].Action:=actUNZ;
////End;
//

end;

end.
