unit FormRecListe;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Mask, StdCtrls, ComCtrls, ExtCtrls, Menus;



type
  TfrmRecListe = class(TForm)
    btnZasedenost: TButton;
    btnGibZased: TButton;
    btnProsteSobe: TButton;
    btnBlokirane: TButton;
    btnSeznamSob: TButton;
    btnUNZ: TButton;
    btnGostiABC: TButton;
    btnStausiGostov: TButton;
    btnListaStor: TButton;
    btnOdhodi: TButton;
    btnOdhodRez: TButton;
    btnSaldoOdhodi: TButton;
    btnSobarice: TButton;
    btnKuhinja: TButton;
    btnNapoved: TButton;
    Button1: TButton;
    btnRezervac: TButton;
    btnPredcasni: TButton;
    btnKnjiga: TButton;
    btnAktivRez: TButton;
    pnlGlava: TPanel;
    cbObrat: TComboBox;
    StatusBar1: TStatusBar;
    MainMenu: TMainMenu;
    procedure cbObratChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnOdhodiClick(Sender: TObject);
    procedure btnUNZClick(Sender: TObject);
    procedure btnSobariceClick(Sender: TObject);
    procedure btnKuhinjaClick(Sender: TObject);
    procedure btnRezervacClick(Sender: TObject);
    procedure btnGostiABCClick(Sender: TObject);
    procedure btnZasedenostClick(Sender: TObject);
    procedure btnProsteSobeClick(Sender: TObject);
    procedure btnKnjigaClick(Sender: TObject);
    procedure btnSeznamSobClick(Sender: TObject);
    procedure btnSaldoOdhodiClick(Sender: TObject);
    procedure btnAktivRezClick(Sender: TObject);
    procedure btnListaStorClick(Sender: TObject);
    procedure btnOdhodRezClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure btnNapovedClick(Sender: TObject);
    procedure btnGibZasedClick(Sender: TObject);
    procedure btnBlokiraneClick(Sender: TObject);
    procedure btnPredcasniClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnStausiGostovClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRecListe: TfrmRecListe;

implementation

uses DataListe, FormOdhodi, FormUNZ, FormSobarice, FormKuhinja,
  FormListaRezerv, FormGostiABC, FormZasedTipi, FormProsteSobe,
  DataRec_init, FormKnjigaGostov, FormQR_SeznamSob, FormOdhodiSaldo,
  FormAktivneRezervacije, DataSQL, FormListaStoritve, Global_params,
  FormOdhodiRezervacije, FormListaPrispeli, UnitKonvertSQL,
  FormNapovedKuhinji, FormGibanjeZased, FormBlokiraneSobe, FormPredcasniOdh,
  FormStatusiGostov, AppGlob, UnitPrivilegiji;

{$R *.DFM}

procedure TfrmRecListe.FormCreate(Sender: TObject);
begin
  InicializirajGlobalneParametre;

  with cbObrat,dmListe do
    begin
      Items.Assign(SeznamObratov);
      cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
    end;
end;

procedure TfrmRecListe.cbObratChange(Sender: TObject);
begin
  try
    with dmListe do
      TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  except
  end;
end;

procedure TfrmRecListe.btnOdhodiClick(Sender: TObject);
begin
  try
    if frmOdhodi = nil then begin
      frmOdhodi:=TfrmOdhodi.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmOdhodi');
      Prevedi_formo(16, frmOdhodi);
    end;

    frmOdhodi.ObdelajListoOdhodov;
  finally
    frmOdhodi.Free;
    frmOdhodi:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.btnUNZClick(Sender: TObject);
begin
  try
    if frmUNZ = nil then begin
      frmUNZ:=TfrmUNZ.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmUNZ');
      Prevedi_formo(16, frmUNZ);
    end;

    frmUNZ.ObdelajListoZaUNZ;
  finally
    frmUNZ.Free;
    frmUNZ:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.btnSobariceClick(Sender: TObject);
begin
  try
    if frmSobarice = nil then begin
      frmSobarice:=TfrmSobarice.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmSobarice');
      Prevedi_formo(16, frmSobarice);
    end;

    frmSobarice.ObdelajListoZaSobarice;
  finally
    frmSobarice.Free;
    frmSobarice:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.btnKuhinjaClick(Sender: TObject);
begin
  try
    if frmKuhinja = nil then begin
      frmKuhinja:=TfrmKuhinja.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmKuhinja');
      Prevedi_formo(16, frmKuhinja);
    end;

    frmKuhinja.ObdelajPorociloKuhinji;
  finally
    frmKuhinja.Free;
    frmKuhinja:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.btnNapovedClick(Sender: TObject);
begin
  try
    if frmNapovedKuhinji = nil then begin
      frmNapovedKuhinji:=TfrmNapovedKuhinji.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmNapovedKuhinji');
      Prevedi_formo(16, frmNapovedKuhinji);
    end;

    frmNapovedKuhinji.ObdelajNapovedKuhinji;
  finally
    frmNapovedKuhinji.Free;
    frmNapovedKuhinji:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.btnRezervacClick(Sender: TObject);
begin
  try
    if frmListaRezerv = nil then begin
      frmListaRezerv:=TfrmListaRezerv.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmListaRezerv');
      Prevedi_formo(16, frmListaRezerv);
    end;

    frmListaRezerv.ObdelajListoRezervacij;
  finally
    frmListaRezerv.Free;
    frmListaRezerv:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.btnGostiABCClick(Sender: TObject);
begin
  try
    if frmGostiABC = nil then begin
      frmGostiABC:=TfrmGostiABC.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmGostiABC');
      Prevedi_formo(16, frmGostiABC);
    end;

    frmGostiABC.ObdelajListoGostovABC;
  finally
    frmGostiABC.Free;
    frmGostiABC:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.btnZasedenostClick(Sender: TObject);
begin
  try
    if frmZasedTipi = nil then begin
      frmZasedTipi:=TfrmZasedTipi.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmZasedTipi');
      Prevedi_formo(16, frmZasedTipi);
    end;

    frmZasedTipi.ObdelajZasedenostTipov(Date);
  finally
    frmZasedTipi.Free;
    frmZasedTipi:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.btnProsteSobeClick(Sender: TObject);
begin
  try
    if frmProsteSobe = nil then begin
      frmProsteSobe:=TfrmProsteSobe.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmProsteSobe');
      Prevedi_formo(16, frmProsteSobe);
    end;

    frmProsteSobe.ObdelajListoProstihSob;
  finally
    frmProsteSobe.Free;
    frmProsteSobe:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.btnKnjigaClick(Sender: TObject);
begin
  try
    if frmKnjigaGostov = nil then begin
      frmKnjigaGostov:=TfrmKnjigaGostov.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmKnjigaGostov');
      Prevedi_formo(16, frmKnjigaGostov);
    end;

    frmKnjigaGostov.ObdelajKnjigoGostov;
  finally
    frmKnjigaGostov.Free;
    frmKnjigaGostov:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.btnSeznamSobClick(Sender: TObject);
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

procedure TfrmRecListe.btnSaldoOdhodiClick(Sender: TObject);
begin
  try
    if frmOdhodiSaldo = nil then begin
      frmOdhodiSaldo:=TfrmOdhodiSaldo.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmOdhodiSaldo');
      Prevedi_formo(16, frmOdhodiSaldo);
    end;

    frmOdhodiSaldo.ObdelajOdhodeInSaldo;
  finally
    frmOdhodiSaldo.Free;
    frmOdhodiSaldo:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.btnAktivRezClick(Sender: TObject);
begin
  try
    if frmAktivneRezervacije = nil then begin
      frmAktivneRezervacije:=TfrmAktivneRezervacije.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmAktivneRezervacije');
      Prevedi_formo(16, frmAktivneRezervacije);
    end;

    frmAktivneRezervacije.ObdelajAktivneRezervacije;
  finally
    frmAktivneRezervacije.Free;
    frmAktivneRezervacije:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.btnListaStorClick(Sender: TObject);
begin
  try
    if frmListaStoritve = nil then begin
      frmListaStoritve:=TfrmListaStoritve.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmListaStoritve');
      Prevedi_formo(16, frmListaStoritve);
    end;

    frmListaStoritve.ObdelajListoStoritve;
  finally
    frmListaStoritve.Free;
    frmListaStoritve:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.btnOdhodRezClick(Sender: TObject);
begin
  try
    if frmOdhodiRezervacije = nil then begin
      frmOdhodiRezervacije:=TfrmOdhodiRezervacije.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmOdhodiRezervacije');
      Prevedi_formo(16, frmOdhodiRezervacije);
    end;

    frmOdhodiRezervacije.ObdelajListoOdhodovPrekoRezervacij;
  finally
    frmOdhodiRezervacije.Free;
    frmOdhodiRezervacije:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.Button1Click(Sender: TObject);
begin
  try
    if frmListaPrispeli = nil then begin
      frmListaPrispeli:=TfrmListaPrispeli.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmListaPrispeli');
      Prevedi_formo(16, frmListaPrispeli);
    end;

    frmListaPrispeli.ObdelajListoPrispelih;
  finally
    frmListaPrispeli.Free;
    frmListaPrispeli:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.btnGibZasedClick(Sender: TObject);
begin
  try
    if frmGibanjeZased = nil then begin
      frmGibanjeZased:=TfrmGibanjeZased.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmGibanjeZased');
      Prevedi_formo(16, frmGibanjeZased);
    end;

    frmGibanjeZased.ObdelajGibanjeZasedenosti;
  finally
    frmGibanjeZased.Free;
    frmGibanjeZased:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.btnBlokiraneClick(Sender: TObject);
begin
  try
    if frmBlokiraneSobe = nil then begin
      frmBlokiraneSobe:=TfrmBlokiraneSobe.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmBlokiraneSobe');
      Prevedi_formo(16, frmBlokiraneSobe);
    end;

    frmBlokiraneSobe.ObdelajBlokiraneSobe;
  finally
    frmBlokiraneSobe.Free;
    frmBlokiraneSobe:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.btnPredcasniClick(Sender: TObject);
begin
  try
    if frmPredcasniOdh = nil then begin
      frmPredcasniOdh:=TfrmPredcasniOdh.create(self);
      {KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmPredcasniOdh');}
      Prevedi_formo(16, frmPredcasniOdh);
    end;

    frmPredcasniOdh.ObdelajPredcasneOdhode;
  finally
    frmPredcasniOdh.Free;
    frmPredcasniOdh:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmRecListe.FormShow(Sender: TObject);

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

  btnKnjiga.Enabled := Glob_KnjigaGostov;

  if (Application.Title = 'Rec_liste') then begin

    if (AppTitle_prm<>'') then
      Application.Title := Application.Title + ' ' + AppTitle_prm;

    if (AppIcon_prm<>'') AND (FileExists(ExeFilePath + AppIcon_prm)) then
      Application.Icon.LoadFromFile(ExeFilePath + AppIcon_prm);

    if PrioriteteDaNe AND RecListeLogIn_prm then begin
      try
        privilegiji.Nastavi_Menije(true,MainMenu,AppGlob.Uporabnik,66);

        NastaviGumbe;
      except
      end;
    end;

  end;
end;

procedure TfrmRecListe.btnStausiGostovClick(Sender: TObject);
begin
  try
    if frmStatusiGostov = nil then begin
      frmStatusiGostov:=TfrmStatusiGostov.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmStatusiGostov');
      Prevedi_formo(16, frmStatusiGostov);
    end;

    frmStatusiGostov.ObdelajStatuseGostov;
  finally
    frmStatusiGostov.Free;
    frmStatusiGostov:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

end.
