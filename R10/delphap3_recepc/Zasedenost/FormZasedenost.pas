unit FormZasedenost;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Mask, StdCtrls, ComCtrls, ExtCtrls, wwdbedit, Wwdotdot, Wwdbcomb;

type
  TfrmZasedenost = class(TForm)
    pnlGlava: TPanel;
    cbObrat: TComboBox;
    StatusBar1: TStatusBar;
    btnRezervac: TButton;
    btnZasedenost: TButton;
    btnGibZased: TButton;
    btnZaseden_s: TButton;
    btnZaseden_n: TButton;
    btnConnect: TButton;
    btnPorocilo_surad: TButton;
    btnStat_tipg_tipp: TButton;
    btnZased_prostor: TButton;
    btnPosamezna_prireditev: TButton;
    Label1: TLabel;
    btnAnalizaKred: TButton;
    btnRealizacKred: TButton;
    btnSIPlacano: TButton;
    btnSIKorisceno: TButton;
    Button1: TButton;
    wwComboSif: TwwDBComboBox;
    Label2: TLabel;
    btnPromet_tipg_tipp: TButton;
    btnPeriodniO: TButton;
    btnTP_Stor: TButton;
    btnPrikaz_cenik: TButton;
    procedure cbObratChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnZasedenostClick(Sender: TObject);
    procedure btnRezervacClick(Sender: TObject);
    procedure btnGibZasedClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnZaseden_sClick(Sender: TObject);
    procedure btnZaseden_nClick(Sender: TObject);
    procedure FormClick(Sender: TObject);
    procedure btnConnectClick(Sender: TObject);
    procedure btnPorocilo_suradClick(Sender: TObject);
    procedure btnStat_tipg_tippClick(Sender: TObject);
    procedure btnZased_prostorClick(Sender: TObject);
    procedure btnPosamezna_prireditevClick(Sender: TObject);
    procedure btnAnalizaKredClick(Sender: TObject);
    procedure btnRealizacKredClick(Sender: TObject);
    procedure btnSIPlacanoClick(Sender: TObject);
    procedure btnSIKoriscenoClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure btnTipiGostovClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure wwComboSifChange(Sender: TObject);
    procedure wwComboSifDropDown(Sender: TObject);
    procedure btnPromet_tipg_tippClick(Sender: TObject);
    procedure btnPeriodniOClick(Sender: TObject);
    procedure btnTP_StorClick(Sender: TObject);
    procedure btnPrikaz_cenikClick(Sender: TObject);
  private
    { Private declarations }
    pomg,pomp:String;
  public
    { Public declarations }
  end;

var
  frmZasedenost: TfrmZasedenost;

implementation

uses DataZased,
  FormListaRezerv, FormZasedTipi, DataRec_init, DataSQL, Global_params,
  UnitKonvertSQL, FormGibanjeZased, FormZasedenost_sobe,
  FormZasedenost_noci, BazeROS, IniFiles, FormQR_Statist_SURS,FormIzbiraOdDoDatuma,
  FormStat_tipi_gostov, FormPogojiProstor, ReportEventProstor,
  FormPogojiPrireditev, ReportPPrireditev, FormAnaliza_kreditor,
  FormRealizacija_kreditor, FormSestavljenIzpis, FormStat_TG_TP, FormQR_TG, FormQR_TP, FormQR_ProdKanal,
  FormQR_Popust, FormQR_GOstPopust, FormQR_StatGosta, FormPromet_TG_TP,
  FormQR_PeriodObrac, FormTP_Stor, FormIzbiraCenika, Ceniki, RecpGlob,
  FormQR_TipProstor, FormQR_Prostor, AppGlob;

var   IniFile:TIniFile;

{$R *.DFM}

procedure TfrmZasedenost.FormCreate(Sender: TObject);
var SearchRec: TSearchRec;
begin
  InicializirajGlobalneParametre;

  with cbObrat,dmZased do
    begin
      Items.Assign(SeznamObratov);
      cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
    end;

  try
    if FindFirst('ZASEDENOST.EXE', faAnyFile, SearchRec)=0 then
      frmZasedenost.Caption:='Zasedenost '+'ver.('+DateToStr(FileDateToDateTime(SearchRec.Time))+')';
  except
    Label1.Caption:='Zasedenost';
  end;

end;

procedure TfrmZasedenost.cbObratChange(Sender: TObject);
begin
  with dmZased do
    TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
end;


procedure TfrmZasedenost.btnRezervacClick(Sender: TObject);
begin
  try
    if frmListaRezerv = nil then begin
      frmListaRezerv:=TfrmListaRezerv.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmListaRezerv');
      Prevedi_formo(16, frmListaRezerv);
    end;

    frmListaRezerv.ObdelajListoRezervacij;
  except
    btnconnect.click;
  end;
//  finally
    frmListaRezerv.Free;
    frmListaRezerv:=Nil;

  Screen.Cursor := crArrow;
end;


procedure TfrmZasedenost.btnGibZasedClick(Sender: TObject);
begin
  try
    if frmGibanjeZased = nil then begin
      frmGibanjeZased:=TfrmGibanjeZased.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmGibanjeZased');
      Prevedi_formo(16, frmGibanjeZased);
    end;

    frmGibanjeZased.ObdelajGibanjeZasedenosti;
  except
    btnconnect.click;
  end;
//  finally
    frmGibanjeZased.Free;
    frmGibanjeZased:=Nil;

  Screen.Cursor := crArrow;
end;

procedure TfrmZasedenost.btnZasedenostClick(Sender: TObject);
begin
  try
//    btnconnect.click;
//    if not dmbazeros.dbRecepcija.connected then exit;
    if frmZasedTipi = nil then begin
      frmZasedTipi:=TfrmZasedTipi.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmZasedTipi');
      Prevedi_formo(16, frmZasedTipi);
    end;

    frmZasedTipi.ObdelajZasedenostTipov(Date);
  except
    btnconnect.click;
//  finally
  end;
    frmZasedTipi.Free;
    frmZasedTipi:=Nil;

  Screen.Cursor := crArrow;
end;


procedure TfrmZasedenost.FormShow(Sender: TObject);
begin
  dmZased.TekocaOseba := AppGlob.Uporabnik;
end;

procedure TfrmZasedenost.btnZaseden_sClick(Sender: TObject);
begin
  try
    if frmZasedenost_S = nil then begin
      frmZasedenost_S:=TfrmZasedenost_S.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmZasedenost_S');
      Prevedi_formo(19, frmZasedenost_S);
    end;

    frmZasedenost_S.ObdelajZasedenost_sobe;
  except
    btnconnect.click;
  end;
//  finally
    frmZasedenost_S.Free;
    frmZasedenost_S:=Nil;

  Screen.Cursor := crArrow;
end;

procedure TfrmZasedenost.btnZaseden_nClick(Sender: TObject);
begin
  try
    if frmZasedenost_N = nil then begin
      frmZasedenost_N:=TfrmZasedenost_N.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmZasedenost_N');
      Prevedi_formo(19, frmZasedenost_N);
    end;

    frmZasedenost_N.ObdelajZasedenost_nocitve;
  except
    btnconnect.click;
  end;
//  finally
    frmZasedenost_N.Free;
    frmZasedenost_N:=Nil;

  Screen.Cursor := crArrow;
end;

procedure TfrmZasedenost.FormClick(Sender: TObject);
begin
  with dmBazeROS do
  if not dbrecepcija.connected then
    MessageDlg('Ni konekcije', mtInformation,  [mbOk], 0)
  else
    MessageDlg('Je konekcija', mtInformation,  [mbOk], 0);
end;


procedure TfrmZasedenost.btnConnectClick(Sender: TObject);
begin
  try
   with dmBazeROS do
   begin
    dmSQL.Query('select NAZIV from VRSTA_PROSTORA where VRSTA_PROSTORA=0','dbRecepc');
    if not dmSQL.Prazno then 
    if not dbrecepcija.connected then
        dbrecepcija.connected := True;
   end;
  Except;
    with dmBazeROS do
    dbrecepcija.connected := False;
    ShowMessage('Povezava na lokaciji ni uspela - poizkusite znova');
  end;
end;

procedure TfrmZasedenost.btnPorocilo_suradClick(Sender: TObject);
begin
  try
    if frmQRStat_SURS = nil then begin
      frmQRStat_SURS:=TfrmQRStat_SURS.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmQRStat_SURS');
      Prevedi_formo(19, frmQRStat_SURS);
    end;

    if IzbranDatumOdDoOK(2,0) then
      TiskajStatistika_SURS(1);
  except
    btnconnect.click;
  end;
//  finally
    frmQRStat_SURS.Free;
    frmQRStat_SURS:=Nil;

  Screen.Cursor := crArrow;
end;

procedure TfrmZasedenost.btnStat_tipg_tippClick(Sender: TObject);
begin
  try
    if frmStat_tipi_gostov = nil then begin
      frmStat_tipi_gostov:=TfrmStat_tipi_gostov.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmStat_tipi_gostov');
      Prevedi_formo(19, frmStat_tipi_gostov);
    end;

    frmStat_tipi_gostov.ObdelajStat_tipi_gostov(1);
  except
    btnconnect.click;
  end;
//  finally
    frmStat_tipi_gostov.Free;
    frmStat_tipi_gostov:=Nil;

  Screen.Cursor := crArrow;
end;

procedure TfrmZasedenost.btnZased_prostorClick(Sender: TObject);
begin
try
  if  not frmPogojiProstor.izbira then exit;
  try
  if not (QREventProstor=nil) then Begin
       QREventProstor.free;
       QREventProstor:=Nil;
     End;
  QREventProstor:=TQREventProstor.Create(self);
  QREventProstor.dataset:=QREventProstor.sqlProstor;
  QREventProstor.QRNaslov.Text:='Pregled zasedenosti prostorov';
  QREventProstor.qrdodtext.Caption:='Od : '+DateToStr(frmPogojiProstor.DatumOd)+' do : '+DateToStr(frmPogojiProstor.DatumDo);
  if not frmPogojiProstor.cbura.checked then Begin
    QREventProstor.sqlProstor.ParamByName('DatOd').asdatetime:=frmPogojiProstor.DatumOd;
    QREventProstor.sqlProstor.ParamByName('DatDo').asdatetime:=frmPogojiProstor.DatumDo+1;
  end
  else Begin
    QREventProstor.sqlProstor.ParamByName('DatOd').asdatetime:=trunc(frmPogojiProstor.DatumOd)+frac(frmPogojiProstor.dtzac.DateTime);
    QREventProstor.sqlProstor.ParamByName('DatDo').asdatetime:=trunc(frmPogojiProstor.DatumDo)+frac(frmPogojiProstor.dtkon.DateTime);
  end;
  if frmPogojiProstor.cbEvent.checked then begin
    QREventProstor.QRGroup1.Expression:='EVENT_ID';
    QREventProstor.QRLabel1.Caption:='Naziv prireditve';
    QREventProstor.QRLabel9.Caption:='Prostor';
  end
  else begin
    QREventProstor.QRGroup1.Expression:='PROSTOR_ID';
    QREventProstor.QRLabel1.Caption:='Prostor';
    QREventProstor.QRLabel9.Caption:='Naziv prireditve';
  end;
  QREventProstor.sqlProstor.open;
  QREventProstor.preview;
  except
  end;
finally
  QREventProstor.free;
  QREventProstor:=Nil;
end;

end;

procedure TfrmZasedenost.btnPosamezna_prireditevClick(Sender: TObject);
begin
    try
      if  not frmPogojiPrireditev.izbira then exit;
      try
      if (QrPrireditev=nil) then
        QrPrireditev:=TQrPrireditev.Create(self);
      if not frmPogojiPrireditev.cbOpombe.checked then
         QrPrireditev.qrmemo1.Enabled:=False;
      if not frmPogojiPrireditev.cbNaprave.checked then
         QrPrireditev.qrmemo2.Enabled:=False;
      if not frmPogojiPrireditev.cbStoritve.checked then
         QrPrireditev.qrmemo3.Enabled:=False;
      QRprireditev.sifra:=StrToInt(frmPogojiPrireditev.edEvent.Text);
      QRprireditev.dataset:=QRprireditev.sqlprireditev;
      QRprireditev.QRNaslov.Text:='Pregled podatkov za prireditev št. '+IntToStr(QRprireditev.sifra);
      QRprireditev.sqlPrireditev.ParamByName('Event').asInteger:=QRprireditev.sifra;
      QRprireditev.sqlPrireditev.open;

      QRprireditev.preview;
      except
      end;
    finally
      QRprireditev.free;
      QRprireditev:=Nil;
    end;

end;

procedure TfrmZasedenost.btnAnalizaKredClick(Sender: TObject);
begin
  try
//    btnconnect.click;
//    if not dmbazeros.dbRecepcija.connected then exit;
    if frmAnaliza_kreditor = nil then begin
      frmAnaliza_kreditor:=TfrmAnaliza_kreditor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmAnaliza_kreditor');
      Prevedi_formo(16, frmAnaliza_kreditor);
    end;

    frmAnaliza_kreditor.ObdelajAnalizoKreditorja;
  except
    btnconnect.click;
//  finally
  end;
    frmAnaliza_kreditor.Free;
    frmAnaliza_kreditor:=Nil;

  Screen.Cursor := crArrow;
end;

procedure TfrmZasedenost.btnRealizacKredClick(Sender: TObject);
begin
  try
//    btnconnect.click;
//    if not dmbazeros.dbRecepcija.connected then exit;
    if frmRealizacija_kreditor = nil then begin
      frmRealizacija_kreditor:=TfrmRealizacija_kreditor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmRealizacija_kreditor');
      Prevedi_formo(16, frmRealizacija_kreditor);
    end;

    frmRealizacija_kreditor.ObdelajRealizacijoKreditorjev;
  except
    btnconnect.click;
//  finally
  end;
    frmRealizacija_kreditor.Free;
    frmRealizacija_kreditor:=Nil;

  Screen.Cursor := crArrow;
end;

procedure TfrmZasedenost.btnSIPlacanoClick(Sender: TObject);
begin
  try
//    btnconnect.click;
//    if not dmbazeros.dbRecepcija.connected then exit;
    if frmSestavljenIzpis = nil then begin
      frmSestavljenIzpis:=TfrmSestavljenIzpis.create(self);
//      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmSestavljenIzpis');
      Prevedi_formo(16, frmSestavljenIzpis);
    end;

    frmSestavljenIzpis.Obdelaj(2);
  except
    btnconnect.click;
//  finally
  end;
    frmSestavljenIzpis.Free;
    frmSestavljenIzpis:=Nil;

  Screen.Cursor := crArrow;
end;

procedure TfrmZasedenost.btnSIKoriscenoClick(Sender: TObject);
begin
  try
//    btnconnect.click;
//    if not dmbazeros.dbRecepcija.connected then exit;
    if frmSestavljenIzpis = nil then begin
      frmSestavljenIzpis:=TfrmSestavljenIzpis.create(self);
//      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmSestavljenIzpis');
      Prevedi_formo(16, frmSestavljenIzpis);
    end;

    frmSestavljenIzpis.Obdelaj(1);
  except
    btnconnect.click;
//  finally
  end;
    frmSestavljenIzpis.Free;
    frmSestavljenIzpis:=Nil;

  Screen.Cursor := crArrow;
end;

procedure TfrmZasedenost.Button1Click(Sender: TObject);
begin
  try
    if frmStat_TG_TP = nil then begin
      frmStat_TG_TP := TfrmStat_TG_TP.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmStat_TG_TP');
      Prevedi_formo(19, frmStat_TG_TP);
    end;

    frmStat_TG_TP.ObdelajStat_TG_TP;
  except
    btnconnect.click;
  end;
//  finally
    frmStat_TG_TP.Free;
    frmStat_TG_TP:=Nil;

  Screen.Cursor := crArrow;
end;

procedure TfrmZasedenost.btnTipiGostovClick(Sender: TObject);
begin
  try
    if QR_TipiGostov = nil then begin
      QR_TipiGostov:=TQR_TipiGostov.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_TipiGostov');
      Prevedi_formo(16, QR_TipiGostov);
    end;

    TiskajTipiGostov;
  finally
    QR_TipiGostov.Free;
    QR_TipiGostov := Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmZasedenost.Button2Click(Sender: TObject);
begin
  try
    if QR_TipiProgramov = nil then begin
      QR_TipiProgramov := TQR_TipiProgramov.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_TipiProgramov');
      Prevedi_formo(16, QR_TipiProgramov);
    end;

    TiskajTipiProgramov;
  finally
    QR_TipiProgramov.Free;
    QR_TipiProgramov := Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmZasedenost.Button3Click(Sender: TObject);
begin
  try
    if QR_ProdKanal = nil then begin
      QR_ProdKanal := TQR_ProdKanal.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_ProdKanal');
      Prevedi_formo(16, QR_ProdKanal);
    end;

    TiskajProdKanal;
  finally
    QR_ProdKanal.Free;
    QR_ProdKanal := Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmZasedenost.Button4Click(Sender: TObject);
begin
  try
    if QR_Popust = nil then begin
      QR_Popust := TQR_popust.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Popust');
      Prevedi_formo(16, QR_Popust);
    end;

    TiskajPopust;
  finally
    QR_Popust.Free;
    QR_Popust := Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmZasedenost.Button5Click(Sender: TObject);
begin
  try
    if QR_GostPopust = nil then begin
      QR_GostPopust := TQR_GostPopust.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_GostPopust');
      Prevedi_formo(16, QR_GostPopust);
    end;

    TiskajGostPopust;
  finally
    QR_GostPopust.Free;
    QR_GostPopust := Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmZasedenost.Button6Click(Sender: TObject);
begin
  try
    if QR_StatGosta = nil then begin
      QR_StatGosta := TQR_StatGosta.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_StatGosta');
      Prevedi_formo(16, QR_StatGosta);
    end;

    TiskajStatGosta;
  finally
    QR_StatGosta.Free;
    QR_StatGosta := Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmZasedenost.Button7Click(Sender: TObject);
begin
  try
    if QR_TipProstor = nil then begin
      QR_TipProstor := TQR_TipProstor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_TipProstor');
      Prevedi_formo(16, QR_TipProstor);
    end;

    TiskajTipProstor;
  finally
    QR_TipProstor.Free;
    QR_TipProstor := Nil;
  end;

  Screen.Cursor := crArrow;
end;



procedure TfrmZasedenost.wwComboSifChange(Sender: TObject);
begin
  If wwComboSif.ItemIndex = 0 then begin
  try
    if QR_TipiGostov = nil then begin
      QR_TipiGostov:=TQR_TipiGostov.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_TipiGostov');
      Prevedi_formo(16, QR_TipiGostov);
    end;

    TiskajTipiGostov;
  finally
    QR_TipiGostov.Free;
    QR_TipiGostov := Nil;
  end;

  Screen.Cursor := crArrow;
  end;

  If wwComboSif.ItemIndex = 1 then begin
  try
    if QR_TipiProgramov = nil then begin
      QR_TipiProgramov := TQR_TipiProgramov.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_TipiProgramov');
      Prevedi_formo(16, QR_TipiProgramov);
    end;

    TiskajTipiProgramov;
  finally
    QR_TipiProgramov.Free;
    QR_TipiProgramov := Nil;
  end;

  Screen.Cursor := crArrow;
  end;

  If wwComboSif.ItemIndex = 2 then begin
  try
    if QR_ProdKanal = nil then begin
      QR_ProdKanal := TQR_ProdKanal.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_ProdKanal');
      Prevedi_formo(16, QR_ProdKanal);
    end;

    TiskajProdKanal;
  finally
    QR_ProdKanal.Free;
    QR_ProdKanal := Nil;
  end;

  Screen.Cursor := crArrow;
  end;

  If wwComboSif.ItemIndex = 3 then begin
  try
    if QR_Popust = nil then begin
      QR_Popust := TQR_popust.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Popust');
      Prevedi_formo(16, QR_Popust);
    end;

    TiskajPopust;
  finally
    QR_Popust.Free;
    QR_Popust := Nil;
  end;

  Screen.Cursor := crArrow;
  end;

  If wwComboSif.ItemIndex = 4 then begin
  try
    if QR_GostPopust = nil then begin
      QR_GostPopust := TQR_GostPopust.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_GostPopust');
      Prevedi_formo(16, QR_GostPopust);
    end;

    TiskajGostPopust;
  finally
    QR_GostPopust.Free;
    QR_GostPopust := Nil;
  end;

  Screen.Cursor := crArrow;
  end;

  If wwComboSif.ItemIndex = 5 then begin
  try
    if QR_StatGosta = nil then begin
      QR_StatGosta := TQR_StatGosta.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_StatGosta');
      Prevedi_formo(16, QR_StatGosta);
    end;

    TiskajStatGosta;
  finally
    QR_StatGosta.Free;
    QR_StatGosta := Nil;
  end;

  Screen.Cursor := crArrow;
  end;

  If wwComboSif.ItemIndex = 6 then begin
  try
    if QR_TipProstor = nil then begin
      QR_TipProstor := TQR_TipProstor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_TipProstor');
      Prevedi_formo(16, QR_TipProstor);
    end;

    TiskajTipProstor;
  finally
    QR_TipProstor.Free;
    QR_TipProstor := Nil;
  end;

  Screen.Cursor := crArrow;
  end;

  If wwComboSif.ItemIndex = 7 then begin
  try
    if QR_Prostor = nil then begin
      QR_Prostor := TQR_Prostor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Prostor');
      Prevedi_formo(16, QR_Prostor);
    end;

    TiskajProstor;
  finally
    QR_Prostor.Free;
    QR_Prostor := Nil;
  end;

  Screen.Cursor := crArrow;
  end;
end;

procedure TfrmZasedenost.wwComboSifDropDown(Sender: TObject);
begin
  wwComboSif.ItemIndex := -1;
end;

procedure TfrmZasedenost.btnPromet_tipg_tippClick(Sender: TObject);
begin
  try
    if frmPromet_TG_TP = nil then begin
      frmPromet_TG_TP:=TfrmPromet_TG_TP.create(self);
//      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmPromet_TG_TP');
      Prevedi_formo(19, frmPromet_TG_TP);
    end;

    frmPromet_TG_TP.ObdelajPromet_TG_TP;
  finally
    frmPromet_TG_TP.Free;
    frmPromet_TG_TP:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmZasedenost.btnPeriodniOClick(Sender: TObject);
begin
  try
    if QRPeriodObrac = nil then begin
      QRPeriodObrac:=TQRPeriodObrac.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRPeriodObrac');
      Prevedi_formo(19, QRPeriodObrac);
    end;

    if IzbranDatumOdDoOK(2,0) then
      TiskajPeriodniObracun(false);
  finally
    QRPeriodObrac.Free;
    QRPeriodObrac:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmZasedenost.btnTP_StorClick(Sender: TObject);
begin
  frmTP_Stor.Prikaz;
end;

procedure TfrmZasedenost.btnPrikaz_cenikClick(Sender: TObject);
begin
  frmIzbiraCenika.VnosCenika(IND_CENIK,{1}RecpGlob.TekociObrat,True);
end;

end.

