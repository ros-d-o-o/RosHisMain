unit Main;

interface

uses
  Windows, Classes, Graphics, Forms, Controls, Menus, Dialogs, StdCtrls, 
  Buttons, ExtCtrls, ComCtrls;

type
  TMainForm = class(TForm)
    LogoAppMenu: TMainMenu;
    Help1: TMenuItem;
    AboutItem: TMenuItem;
    SpeedPanel: TPanel;
    StatusBar: TStatusBar;
    Zasedi1: TMenuItem;
    Storitve1: TMenuItem;
    StoritveV201: TMenuItem;
    PlacilaV101: TMenuItem;
    PopustiV101: TMenuItem;
    Storitve2: TMenuItem;
    Ostalo1: TMenuItem;
    PogostihV101: TMenuItem;
    PosobahV101: TMenuItem;
    Recepcijskeliste1: TMenuItem;
    RecepcijskaPlahta_t: TMenuItem;
    RecepcijskaPlahtapotipih1: TMenuItem;
    Prodaja1: TMenuItem;
    Zasedenostpotipih1: TMenuItem;
    ZasedenostpotipihLetninivo1: TMenuItem;
    miZasedenostTip: TMenuItem;
    miZakupi: TMenuItem;
    Uporabljenostrezervacij1: TMenuItem;
    Grafi1: TMenuItem;
    Plahtadirektno1: TMenuItem;
    Plahtapotipihdirektno1: TMenuItem;
    N3: TMenuItem;
    IzpisPlahte_t: TMenuItem;
    RecepcijskaPlahta_s: TMenuItem;
    IzpisPlahte_s: TMenuItem;
    N1: TMenuItem;
    Plankreditorjev1: TMenuItem;
    Letnaprimerjava3: TMenuItem;
    Primerjavaniitevinprometa1: TMenuItem;
    Primerjavanoitevpotipihgostov1: TMenuItem;
    Prostekapacitete1: TMenuItem;
    Zasedenostkategorijeinnoitve1: TMenuItem;
    N2: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    Primerjavazasedenostinoitve1: TMenuItem;
    Primerjavazasedenostisobe1: TMenuItem;
    Statistikapoklubih1: TMenuItem;
    Grafzasedenostikategorije1: TMenuItem;
    Prikazplanakreditorjev1: TMenuItem;
    N6: TMenuItem;
    Pripravapodatkov1: TMenuItem;
    Gibanjezasedenosti1: TMenuItem;
    cbObrat: TComboBox;
    Prostekapacitetekategorije1: TMenuItem;
    Prostekapacitete2: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure About(Sender: TObject);
    procedure ShowHint(Sender: TObject);
(*    procedure ZasednostV101Click(Sender: TObject);
    procedure ZasedenostV201Click(Sender: TObject);
    procedure ZasedenostV301Click(Sender: TObject);
    procedure ZasedenostV401Click(Sender: TObject); *)
    procedure Zasedi1Click(Sender: TObject);
    procedure Storitve1Click(Sender: TObject);
    procedure StoritveV201Click(Sender: TObject);
    procedure PlacilaV101Click(Sender: TObject);
    procedure PopustiV101Click(Sender: TObject);
    procedure PogostihV101Click(Sender: TObject);
    procedure PosobahV101Click(Sender: TObject);
    procedure RecepcijskaPlahta_tClick(Sender: TObject);
    procedure RecepcijskaPlahtapotipih1Click(Sender: TObject);
    procedure Zasedenostpotipih1Click(Sender: TObject);
    procedure ZasedenostpotipihLetninivo1Click(Sender: TObject);
    procedure miZasedenostTipClick(Sender: TObject);
    procedure miZakupiClick(Sender: TObject);
    procedure Uporabljenostrezervacij1Click(Sender: TObject);
    procedure Grafi1Click(Sender: TObject);
    procedure Plahtadirektno1Click(Sender: TObject);
    procedure Plahtapotipihdirektno1Click(Sender: TObject);
    procedure IzpisPlahte_tClick(Sender: TObject);
    procedure RecepcijskaPlahta_sClick(Sender: TObject);
    procedure IzpisPlahte_sClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Primerjavaniitevinprometa1Click(Sender: TObject);
    procedure Primerjavanoitevpotipihgostov1Click(Sender: TObject);
    procedure Prostekapacitete1Click(Sender: TObject);
    procedure Zasedenostkategorijeinnoitve1Click(Sender: TObject);
    procedure Primerjavazasedenostinoitve1Click(Sender: TObject);
    procedure Primerjavazasedenostisobe1Click(Sender: TObject);
    procedure Statistikapoklubih1Click(Sender: TObject);
    procedure Grafzasedenostikategorije1Click(Sender: TObject);
    procedure Prikazplanakreditorjev1Click(Sender: TObject);
    procedure Pripravapodatkov1Click(Sender: TObject);
    procedure Gibanjezasedenosti1Click(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure Prostekapacitetekategorije1Click(Sender: TObject);
    procedure Prostekapacitete2Click(Sender: TObject);
  private
  public
    { Public declarations }
  end;

var
  MainForm: TMainForm;

implementation

uses
  SysUtils, Mapi, About, LogoStrs, FormDQ, FormDQ2, FormDQ3graph, FormZasedi, 
  FormDQ4Graph, FormDQStoritve, FormDQStoritve1, FormDQPlacila, FormDQPopusti, 
  FormDQgosti, FormDQsobe, FormPlahtaTipi, FormZpoTipih, FormZpoTipihLeto, 
  FormPogoji, DataDQInverti, FormPogojiTip, FormZpoTipu, FormPregeldPoTipu, 
  FormPrikazZakupov, FormPrikazUporabe, FormGrafZasedenosti, FormPrintPlahta, 
  DataGrafZasedenosti, FormPlahtaKreditor, UnitKonvertSQL, FormLetoIndeksi, 
  FormLetoPrimerjava, FormProsteKapacitete, FormDQnocitve, FormLetoZased_noci, 
  FormLetoZased_sobe, FormStatistRacuni, OdjavaGlob, Global_params, 
  FormGibanjeZased, DataListe, AppGlob, FormProsteKapacKategorije, 
  UnitPrivilegiji, FormCitanjeOsebeAd, FormCitanjeOsebe, FormZasedenost, 
  FireDAC.Comp.Client;

{$R *.DFM}

procedure TMainForm.FormCreate(Sender: TObject);

  function GetEnvVarValue(const VarName: string): string;
  var
    BufSize: Integer;  // buffer size required for value
  begin
    // Get required buffer size (inc. terminal #0)
    BufSize := GetEnvironmentVariable(PChar(VarName), nil, 0);
    if BufSize > 0 then
    begin
      // Read env var value into result string
      SetLength(Result, BufSize - 1);
      GetEnvironmentVariable(PChar(VarName),
        PChar(Result), BufSize);
    end
    else
      // No such environment variable
      Result := '';
  end;


begin
  InicializirajGlobalneParametre;
  Application.OnHint := ShowHint;

  if PdoxUsrs_prm <> '' then begin
    if Pos('TEMP',PdoxUsrs_prm) <> 0  then begin
      FDManager.NetFileDir := GetEnvVarValue('TEMP');
//      ShowMessage(FDManager.NetFileDir);
    end
    else
      FDManager.NetFileDir := PdoxUsrs_prm;
;
  end;
end;

procedure TMainForm.About(Sender: TObject);
begin
  with TAboutBox.Create(Self) do
    begin
      ShowModal;
      Free;
    end;
end;

procedure TMainForm.ShowHint(Sender: TObject);
begin
  StatusBar.SimpleText := Application.Hint;
end;
(*
procedure TMainForm.ZasednostV101Click(Sender: TObject);
begin
  frmHotel.ShowModal;
end;

procedure TMainForm.ZasedenostV201Click(Sender: TObject);
begin
  frmHotel2.ShowModal;
end;

procedure TMainForm.ZasedenostV301Click(Sender: TObject);
begin
  frmHotel3.ShowModal;
end;

procedure TMainForm.ZasedenostV401Click(Sender: TObject);
begin
 frmHotel4.show;
end;
*)

procedure TMainForm.Zasedi1Click(Sender: TObject);
begin
{ frmZasedi.Show; }
end;

procedure TMainForm.Storitve1Click(Sender: TObject);
begin
  try
    if frmDQStoritve = nil then begin
      frmDQStoritve:=TfrmDQStoritve.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmstoritve');
      Prevedi_formo(15, frmDQStoritve);
    end;

    frmDQStoritve.showmodal;
  finally
    frmDQStoritve.Free;
    frmDQStoritve:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TMainForm.StoritveV201Click(Sender: TObject);
begin
  try
    if frmstoritve1 = nil then begin
      frmstoritve1:=Tfrmstoritve1.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmstoritve1');
      Prevedi_formo(15, frmstoritve1);
    end;

    frmstoritve1.showmodal;
  finally
    frmstoritve1.Free;
    frmstoritve1:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TMainForm.PlacilaV101Click(Sender: TObject);
begin
  try
    if frmDQPlacila = nil then begin
      frmDQPlacila:=TfrmDQPlacila.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmDQPlacila');
      Prevedi_formo(15, frmDQPlacila);
    end;

    frmDQPlacila.showmodal;
  finally
    frmDQPlacila.Free;
    frmDQPlacila:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TMainForm.PopustiV101Click(Sender: TObject);
begin
  try
    if frmPopusti = nil then begin
      frmPopusti:=TfrmPopusti.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmPopusti');
      Prevedi_formo(15, frmPopusti);
    end;

    frmPopusti.showmodal;
  finally
    frmPopusti.Free;
    frmPopusti:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TMainForm.PogostihV101Click(Sender: TObject);
begin
  try
    if frmGosti = nil then begin
      frmGosti:=TfrmGosti.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmGosti');
      Prevedi_formo(15, frmGosti);
    end;

    frmGosti.showmodal;
  finally
    frmGosti.Free;
    frmGosti:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TMainForm.PosobahV101Click(Sender: TObject);
begin
  try
    if frmsobe = nil then begin
      frmsobe:=Tfrmsobe.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmsobe');
      Prevedi_formo(15, frmsobe);
    end;

    frmsobe.showmodal;
  finally
    frmsobe.Free;
    frmsobe:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TMainForm.Zasedenostkategorijeinnoitve1Click(Sender: TObject);
begin
  try
    if frmNocitve = nil then begin
      frmNocitve:=TfrmNocitve.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmNocitve');
      Prevedi_formo(15, frmNocitve);
    end;

    frmNocitve.showmodal;
  finally
    frmNocitve.Free;
    frmNocitve:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TMainForm.RecepcijskaPlahta_tClick(Sender: TObject);
begin
{  try
    if frmPlahta = nil then begin
      frmPlahta:=TfrmPlahta.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmPlahta');
      Prevedi_formo(15, frmPlahta);
    end;

    with frmPogoji,dmObdelavaPlahte do begin
      DatumOd := Date;
      DatumDo := Date+14;
      if Izbira then
        if dmPlahtaOsnova.OdpriTabelo then begin
          ObdelajPodatkeZaPlahto(1,Obrat,DatumOd,DatumDo,0);
          frmPlahta.show;
          dmPlahtaOsnova.ZapriTabelo;
        end;
    end;
  finally
    frmPlahta.Free;
    frmPlahta:=Nil;
  end;

  Screen.Cursor := crArrow;}
end;

procedure TMainForm.RecepcijskaPlahta_sClick(Sender: TObject);
begin
{  try
    if frmPlahta = nil then begin
      frmPlahta:=TfrmPlahta.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmPlahta');
      Prevedi_formo(15, frmPlahta);
    end;

    with frmPogoji,dmObdelavaPlahte do begin
      DatumOd := Date;
      DatumDo := Date+14;
      if Izbira then
        if dmPlahtaOsnova.OdpriTabelo then begin
          ObdelajPodatkeZaPlahto(2,Obrat,DatumOd,DatumDo,0);
          frmPlahta.show;
          dmPlahtaOsnova.ZapriTabelo;
        end;
    end;
  finally
    frmPlahta.Free;
    frmPlahta:=Nil;
  end;

  Screen.Cursor := crArrow;    }
end;

procedure TMainForm.RecepcijskaPlahtapotipih1Click(Sender: TObject);
begin
{  with frmPogoji,dmObdelavaPlahte do
    if Izbira then
      if dmPlahtaOsnova.OdpriTabelo then begin
        ObdelajPodatkeZaPlahto(1,Obrat,DatumOd,DatumDo,0);
        frmPlahtaTipi.show;
        dmPlahtaOsnova.ZapriTabelo;
      end;}
end;

procedure TMainForm.Zasedenostpotipih1Click(Sender: TObject);
begin
  try
    if frmZpoTipih = nil then begin
      frmZpoTipih:=TfrmZpoTipih.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmZpoTipih');
      Prevedi_formo(15, frmZpoTipih);
    end;

    with frmPogoji do
      if Izbira then
        begin
          frmZpoTipih.showModal; { (Obrat,DatumOd,DatumDo) }
        end;
  finally
    frmZpoTipih.Free;
    frmZpoTipih:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TMainForm.ZasedenostpotipihLetninivo1Click(Sender: TObject);
begin
(*  with frmPogoji do
    if Izbira then
      begin
        dmDQInverti.dqInvertiLezisca.Params[0].AsDateTime := DatumOd;
        dmDQInverti.dqInvertiLezisca.Params[1].AsInteger := Obrat;
        frmZpoTipihLeto.show; { (Obrat,DatumOd,DatumDo) }
      end;*)
end;

procedure TMainForm.miZasedenostTipClick(Sender: TObject);
begin
  try
    if frmPregledPoTipu = nil then begin
      frmPregledPoTipu:=TfrmPregledPoTipu.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmPregledPoTipu');
      Prevedi_formo(15, frmPregledPoTipu);
    end;

  with frmPogojiTip do
    if Izbira then
      begin
        dmDQInverti.sqlInvertiTip.Params[0].AsDateTime := DatumOd;
        dmDQInverti.sqlInvertiTip.Params[1].AsDateTime := DatumDo;
        dmDQInverti.sqlInvertiTip.Params[2].AsInteger := Obrat;
        dmDQInverti.sqlInvertiTip.Params[3].AsInteger := TipProstora;
        frmPregledPoTipu.showModal; { (Obrat,DatumOd,DatumDo) }
      end;
  finally
    frmPregledPoTipu.Free;
    frmPregledPoTipu:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TMainForm.miZakupiClick(Sender: TObject);
begin
  frmPrikazZakupov.Show;
end;

procedure TMainForm.Uporabljenostrezervacij1Click(Sender: TObject);
begin
  frmPrikazUporabe.Show;
end;

procedure TMainForm.Grafi1Click(Sender: TObject);
var
  TipProstora : Integer;
begin
  try
    if frmGrafZasedenosti = nil then begin
      frmGrafZasedenosti:=TfrmGrafZasedenosti.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmGrafZasedenosti');
      Prevedi_formo(15, frmGrafZasedenosti);
    end;

    with frmPogoji do
      if Izbira then
        begin
          if ZakupChecked_prm then begin
            TipProstora := FrmZpoTipih.PostaviTipProstora;
            dmGrafZasedenosti.sqlZasedenost.SQL.Text := dmGrafZasedenosti.sqlZas_Obr_Zakup.SQL.Text + ' ORDER BY INV.DATUM';
            dmGrafZasedenosti.sqlZasedenost.ParamByName('Tip').AsInteger := TipProstora;
          end
          else
            dmGrafZasedenosti.sqlZasedenost.SQL.Text := dmGrafZasedenosti.sqlZas_Obrat.SQL.Text + ' ORDER BY DATUM';

          dmGrafZasedenosti.sqlZasedenost.ParamByName('Obr').AsInteger := Obrat;
          dmGrafZasedenosti.sqlZasedenost.ParamByName('Kat').AsInteger := 1;
          dmGrafZasedenosti.sqlZasedenost.ParamByName('D_Od').AsDateTime := DatumOd;
          dmGrafZasedenosti.sqlZasedenost.ParamByName('D_Do').AsDateTime := DatumDo;
          frmPogoji.Kategorija := 0;
          frmGrafZasedenosti.showModal; { (Obrat,DatumOd,DatumDo) }
        end;
  finally
    frmGrafZasedenosti.Free;
    frmGrafZasedenosti:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TMainForm.Grafzasedenostikategorije1Click(Sender: TObject);
begin
  try
    if frmGrafZasedenosti = nil then begin
      frmGrafZasedenosti:=TfrmGrafZasedenosti.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmGrafZasedenosti');
      Prevedi_formo(15, frmGrafZasedenosti);
    end;

    with frmPogoji do
      if IzbiraStrm_Kateg then
        begin
          dmGrafZasedenosti.sqlZasedenost.SQL.Text := dmGrafZasedenosti.sqlZas_Kategorija.SQL.Text;

          dmGrafZasedenosti.sqlZasedenost.ParamByName('Obr').AsInteger := Obrat;
          dmGrafZasedenosti.sqlZasedenost.ParamByName('Kat').AsInteger := Kategorija;
          dmGrafZasedenosti.sqlZasedenost.ParamByName('D_Od').AsDateTime := DatumOd;
          dmGrafZasedenosti.sqlZasedenost.ParamByName('D_Do').AsDateTime := DatumDo;
          frmGrafZasedenosti.showModal; { (Obrat,DatumOd,DatumDo) }
        end;
  finally
    frmGrafZasedenosti.Free;
    frmGrafZasedenosti:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TMainForm.Plahtadirektno1Click(Sender: TObject);
begin
{  with dmObdelavaPlahte do
      begin
        frmPlahta.show;
      end;
 }
end;

procedure TMainForm.Plahtapotipihdirektno1Click(Sender: TObject);
begin
{  with dmObdelavaPlahte do
      begin
        frmPlahtaTipi.show;
      end;}
end;

procedure TMainForm.IzpisPlahte_tClick(Sender: TObject);

  procedure OmejiObdobje;
  begin
    with frmPogoji do begin
      if (DatumDo - DatumOd) > 30 then
        DatumDo := DatumOd + 30;
    end;
  end;

begin
{  try
    if FrmPrintPlahta = nil then begin
      FrmPrintPlahta:=TFrmPrintPlahta.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('FrmPrintPlahta');
      Prevedi_formo(15, FrmPrintPlahta);
    end;

    with frmPogoji,dmObdelavaPlahte do begin
      DatumOd := Date;
      DatumDo := Date+14;
      if Izbira then
        if dmPlahtaOsnova.OdpriTabelo then begin
          OmejiObdobje;
          ObdelajPodatkeZaPlahto(1,Obrat,DatumOd,DatumDo,0);
          FrmPrintPlahta.IzpisiPlahto;
          dmPlahtaOsnova.ZapriTabelo;
        end;
    end;
  finally
    FrmPrintPlahta.Free;
    FrmPrintPlahta:=Nil;
  end;

  Screen.Cursor := crArrow;}
end;

procedure TMainForm.IzpisPlahte_sClick(Sender: TObject);

  procedure OmejiObdobje;
  begin
    with frmPogoji do begin
      if (DatumDo - DatumOd) > 30 then
        DatumDo := DatumOd + 30;
    end;
  end;

begin
{  try
    if FrmPrintPlahta = nil then begin
      FrmPrintPlahta:=TFrmPrintPlahta.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('FrmPrintPlahta');
      Prevedi_formo(15, FrmPrintPlahta);
    end;

    with frmPogoji,dmObdelavaPlahte do begin
      DatumOd := Date;
      DatumDo := Date+14;
      if Izbira then
        if dmPlahtaOsnova.OdpriTabelo then begin
          OmejiObdobje;
          ObdelajPodatkeZaPlahto(2,Obrat,DatumOd,DatumDo,0);
          FrmPrintPlahta.IzpisiPlahto;
          dmPlahtaOsnova.ZapriTabelo;
        end;
    end;
  finally
    FrmPrintPlahta.Free;
    FrmPrintPlahta:=Nil;
  end;

  Screen.Cursor := crArrow;     }
end;

procedure TMainForm.FormShow(Sender: TObject);
begin
  if AppTitle_prm<>'' then
    Application.Title := Application.Title + ' ' + AppTitle_prm;

  if (AppIcon_prm<>'') AND (FileExists(ExeFilePath + AppIcon_prm)) then
    Application.Icon.LoadFromFile(ExeFilePath + AppIcon_prm);

  cbObrat.Items.Assign(frmPogoji.SeznamObratov);
  cbObrat.ItemIndex := frmPogoji.PozicijaObrata(frmPogoji.Obrat);
  dmListe.TekociObrat := frmPogoji.SifraObrataIzPozicije(cbObrat.ItemIndex);

  if FDprijava then Begin
    if not frmcitanjeosebeAD.PrecitajOsebo(appglob.Uporabnik) then begin
      Application.Terminate;
      Exit;
    end;
  end
  else begin
    if not frmCitanjeOsebe.PrecitajOsebo(appglob.Uporabnik,Preverigeslo_prm) then begin
      Application.Terminate;
      Exit;
    end;
  end;

  KonvertSQL.debug := false;
  KonvertSQL.Zapisi_SQL_Stavke_v_objekte('');

  if frmPogoji.Tip_Recepcija_prm='GOLF' then begin
    Statistikapoklubih1.Visible := true;
  end
  else begin
    Statistikapoklubih1.Visible := false;
  end;

  if frmPogoji.VecKategorij then
    Grafzasedenostikategorije1.Visible := true
  else
    Grafzasedenostikategorije1.Visible := false;

//  Prostekapacitetekategorije1.Visible := frmPogoji.VecKategorij OR (frmPogoji.Tip_Recepcija_prm='PALACE');

  if PrioriteteDaNe then
    privilegiji.Nastavi_Menije(true,LogoAppMenu,AppGlob.Uporabnik,68);

  Prevedi_vse_forme(15);
end;

procedure TMainForm.Primerjavaniitevinprometa1Click(Sender: TObject);
begin
  try
    if frmLetoIndeksi = nil then begin
      frmLetoIndeksi:=TfrmLetoIndeksi.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmLetoIndeksi');
      Prevedi_formo(15, frmLetoIndeksi);
    end;

    frmLetoIndeksi.ObdelajLetnoPrimerjavoNocitev;
  finally
    frmLetoIndeksi.Free;
    frmLetoIndeksi:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TMainForm.Primerjavanoitevpotipihgostov1Click(Sender: TObject);
begin
  try
    if frmLetoPrimerjava = nil then begin
      frmLetoPrimerjava:=TfrmLetoPrimerjava.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmLetoPrimerjava');
      Prevedi_formo(15, frmLetoPrimerjava);
    end;

    frmLetoPrimerjava.showmodal;
  finally
    frmLetoPrimerjava.Free;
    frmLetoPrimerjava:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TMainForm.Prostekapacitete1Click(Sender: TObject);
begin
  try
    if frmProsteKapacitete = nil then begin
      frmProsteKapacitete:=TfrmProsteKapacitete.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmProsteKapacitete');
      Prevedi_formo(15, frmProsteKapacitete);
    end;

    frmProsteKapacitete.showModal;
  finally
    frmProsteKapacitete.Free;
    frmProsteKapacitete:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TMainForm.Prostekapacitete2Click(Sender: TObject);
begin
  try
    if frmZasedenost = nil then begin
      frmZasedenost:=TfrmZasedenost.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmZasedenost');
      Prevedi_formo(15, frmZasedenost);
    end;

    frmZasedenost.ObdelajZasedenost;
  finally
    frmZasedenost.Free;
    frmZasedenost:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TMainForm.Primerjavazasedenostinoitve1Click(Sender: TObject);
begin
  try
    if frmLetoZased_noci = nil then begin
      frmLetoZased_noci:=TfrmLetoZased_noci.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmLetoZased_noci');
      Prevedi_formo(15, frmLetoZased_noci);
    end;

    frmLetoZased_noci.showmodal;
  finally
    frmLetoZased_noci.Free;
    frmLetoZased_noci:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TMainForm.Primerjavazasedenostisobe1Click(Sender: TObject);
begin
  try
    if frmLetoZased_sobe = nil then begin
      frmLetoZased_sobe:=TfrmLetoZased_sobe.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmLetoZased_sobe');
      Prevedi_formo(15, frmLetoZased_sobe);
    end;

    frmLetoZased_sobe.showmodal;
  finally
    frmLetoZased_sobe.Free;
    frmLetoZased_sobe:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TMainForm.Statistikapoklubih1Click(Sender: TObject);
begin
  try
    if frmStatistRacuni = nil then begin
      frmStatistRacuni:=TfrmStatistRacuni.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmStatistRacuni');
      Prevedi_formo(15, frmStatistRacuni);
    end;

    frmStatistRacuni.showmodal;
  finally
    frmStatistRacuni.Free;
    frmStatistRacuni:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TMainForm.Prikazplanakreditorjev1Click(Sender: TObject);
begin
{  with frmPogoji do
    if Izbira then }
      frmPlahtaKreditor.show;
end;

procedure TMainForm.Pripravapodatkov1Click(Sender: TObject);
var
  I,TekociObrat : integer;
begin
  if SporociloPotrdi('Napolni podatke za plan kreditirjev') then begin

    for I:=0 to frmPogoji.SeznamObratov.Count-1 do begin
      TekociObrat := Integer(frmPogoji.SeznamObratov.Objects[I]);
//      NapolniInverteKreditorjev(TekociObrat);
    end;

    SplosnoSporocilo('Postopek je zakljuèen');
  end;
end;

procedure TMainForm.Gibanjezasedenosti1Click(Sender: TObject);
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

procedure TMainForm.cbObratChange(Sender: TObject);
begin
  frmPogoji.SetObrat(frmPogoji.SifraObrataIzPozicije(cbObrat.ItemIndex));
  dmListe.TekociObrat := frmPogoji.SifraObrataIzPozicije(cbObrat.ItemIndex);

end;

procedure TMainForm.Prostekapacitetekategorije1Click(Sender: TObject);
begin
  try
    if frmProsteKapacKategor = nil then begin
      frmProsteKapacKategor:=TfrmProsteKapacKategor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmProsteKapacKategor');
      Prevedi_formo(15, frmProsteKapacKategor);
    end;

    frmProsteKapacKategor.showModal;
  finally
    frmProsteKapacKategor.Free;
    frmProsteKapacKategor:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

end.

