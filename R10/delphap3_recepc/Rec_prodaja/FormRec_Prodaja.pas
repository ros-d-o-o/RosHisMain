unit FormRec_Prodaja;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, ComCtrls, StdCtrls, Buttons;

type
  TfrmRec_Prodaja = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    SpeedButton1: TSpeedButton;
    btnGrfZased_sobe: TButton;
    SpeedButton2: TSpeedButton;
    btnGrafZased_osebe: TButton;
    SpeedButton3: TSpeedButton;
    btnPlahta: TButton;
    SpeedButton4: TSpeedButton;
    btnIzpisPlahta: TButton;
    Label1: TLabel;
    SpeedButton5: TSpeedButton;
    btnZasedTipi_S: TButton;
    SpeedButton6: TSpeedButton;
    btnZasedTipi_O: TButton;
    procedure btGrfZased_sobeClick(Sender: TObject);
    procedure btnGrafZased_osebeClick(Sender: TObject);
    procedure btnPlahtaClick(Sender: TObject);
    procedure btnIzpisPlahtaClick(Sender: TObject);
    procedure btnZasedTipi_SClick(Sender: TObject);
    procedure btnZasedTipi_OClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRec_Prodaja: TfrmRec_Prodaja;

implementation

uses FormPogoji, DataGrafZasedenosti, FormGrafZasedenosti, DataRecProdaja,
  FormPlahta, FormPrintPlahta, FormDelam, DataDQInverti, FormZpoTipih;

{$R *.DFM}

procedure TfrmRec_Prodaja.btGrfZased_sobeClick(Sender: TObject);
begin
  with frmPogoji do
    if Izbira then
      begin
        frmDelam.Prikaz('Priprava podatkov ');

        dmRecProdaja.PripraviPodatkeZaGraf(1,Obrat, DatumOd, DatumDo);

        dmGrafZasedenosti.sqlZasedenost.ParamByName('Obr').AsInteger := Obrat;
        dmGrafZasedenosti.sqlZasedenost.ParamByName('D_Od').AsDateTime := DatumOd;
        dmGrafZasedenosti.sqlZasedenost.ParamByName('D_Do').AsDateTime := DatumDo;

        frmDelam.Close;

        frmGrafZasedenosti.show; { (Obrat,DatumOd,DatumDo) }
      end;
end;

procedure TfrmRec_Prodaja.btnGrafZased_osebeClick(Sender: TObject);
begin
  with frmPogoji do
    if Izbira then
      begin
        frmDelam.Prikaz('Priprava podatkov ');

        dmRecProdaja.PripraviPodatkeZaGraf(2,Obrat, DatumOd, DatumDo);

        dmGrafZasedenosti.sqlZasedenost.ParamByName('Obr').AsInteger := Obrat;
        dmGrafZasedenosti.sqlZasedenost.ParamByName('D_Od').AsDateTime := DatumOd;
        dmGrafZasedenosti.sqlZasedenost.ParamByName('D_Do').AsDateTime := DatumDo;

        frmDelam.Close;

        frmGrafZasedenosti.show; { (Obrat,DatumOd,DatumDo) }
      end;
end;

procedure TfrmRec_Prodaja.btnPlahtaClick(Sender: TObject);
begin
  with frmPogoji do
    if Izbira then begin
      frmDelam.Prikaz('Priprava podatkov ');
      dmRecProdaja.ObdelajPodatkeZaPlahto(Obrat,DatumOd,DatumDo);
      frmDelam.Close;

      frmPlahta.show;
    end;
end;

procedure TfrmRec_Prodaja.btnIzpisPlahtaClick(Sender: TObject);

  procedure OmejiObdobje;
  begin
    with frmPogoji do begin
      if (DatumDo - DatumOd) > 30 then
        DatumDo := DatumOd + 30;
    end;
  end;

begin
  with frmPogoji do
    if Izbira then begin
      frmDelam.Prikaz('Priprava podatkov ');
      OmejiObdobje;
      dmRecProdaja.ObdelajPodatkeZaPlahto(Obrat,DatumOd,DatumDo);
      frmDelam.Close;

      FrmPrintPlahta.IzpisiPlahto;
    end;
end;

procedure TfrmRec_Prodaja.btnZasedTipi_SClick(Sender: TObject);
begin
  with frmPogoji do
    if Izbira then
      begin
        frmDelam.Prikaz('Priprava podatkov ');

        dmRecProdaja.PripraviPodatkeZaGraf(1,Obrat, DatumOd, DatumDo);

        dmDQInverti.dqInvertiLezisca.Params[0].AsDateTime := DatumOd;
        dmDQInverti.dqInvertiLezisca.Params[1].AsDateTime := DatumDo;
        dmDQInverti.dqInvertiLezisca.Params[2].AsInteger := Obrat;

        frmDelam.Close;

        frmZpoTipih.show; { (Obrat,DatumOd,DatumDo) }
      end;
end;

procedure TfrmRec_Prodaja.btnZasedTipi_OClick(Sender: TObject);
begin
  with frmPogoji do
    if Izbira then
      begin
        frmDelam.Prikaz('Priprava podatkov ');

        dmRecProdaja.PripraviPodatkeZaGraf(2,Obrat, DatumOd, DatumDo);

        dmDQInverti.dqInvertiLezisca.Params[0].AsDateTime := DatumOd;
        dmDQInverti.dqInvertiLezisca.Params[1].AsDateTime := DatumDo;
        dmDQInverti.dqInvertiLezisca.Params[2].AsInteger := Obrat;

        frmDelam.Close;

        frmZpoTipih.show; { (Obrat,DatumOd,DatumDo) }
      end;
end;

end.
