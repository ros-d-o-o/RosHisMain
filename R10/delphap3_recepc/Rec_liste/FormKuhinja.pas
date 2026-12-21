unit FormKuhinja;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Buttons, Mask, ExtCtrls, Grids, DBGrids, ComCtrls, Db, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmKuhinja = class(TForm)
    StatusBar1: TStatusBar;
    grdKuhinja: TDBGrid;
    pnlGlava: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    EditDatum: TMaskEdit;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    pnlObroki: TPanel;
    grdZajtrki: TDBGrid;
    Label4: TLabel;
    Label5: TLabel;
    grdKosila: TDBGrid;
    Label6: TLabel;
    grdVecerje: TDBGrid;
    btnTiskajObr: TBitBtn;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    Panel1: TPanel;
    Label7: TLabel;
    SkupajGosti: TEdit;
    SkupajZ_V: TEdit;
    SkupajZ_M: TEdit;
    SkupajK_V: TEdit;
    SkupajK_M: TEdit;
    SkupajV_V: TEdit;
    SkupajV_M: TEdit;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    BitBtn4: TBitBtn;
    Label17: TLabel;
    cbKategorija: TComboBox;
    Label18: TLabel;
    Label19: TLabel;
    SkupFF: TEdit;
    SkupD: TEdit;
    cbObratOd: TComboBox;
    cbObratDo: TComboBox;
    Label20: TLabel;
    sql_obr_V_osn: TFDQuery;
    sql_obr_V_osnSTORITEV_ID_V: TFloatField;
    sql_obr_V_osnNAZIV: TStringField;
    sql_obr_V_osnKOLICINA: TFloatField;
    sql_obr_V_osnCENA: TFloatField;
    sql_obr_K_osn: TFDQuery;
    FloatField1: TFloatField;
    StringField1: TStringField;
    FloatField2: TFloatField;
    FloatField3: TFloatField;
    Panel4: TPanel;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumExit(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure btnTiskajObrClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure cbKategorijaChange(Sender: TObject);
    procedure grdKuhinjaEnter(Sender: TObject);
    procedure cbObratOdChange(Sender: TObject);
    procedure cbObratDoChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    OdObrata, DoObrata : Integer;
    IzbranaKat : Integer;
    procedure ObdelajPorociloKuhinji;
  end;

var
  frmKuhinja: TfrmKuhinja;

implementation

uses
  DataListe, OdjavaGlob, FormQR_Kuhinja, FormQR_Kuhinja_obr, Global_params, 
  UnitKonvertSQL, FormQR_Kuhinja_ZKV, FormQR_KuhinjaPregled, FormQR_Kuh_Stolpic, 
  UnitPrevod, FormStylesRcp;

{$R *.DFM}

procedure TfrmKuhinja.ObdelajPorociloKuhinji;
begin
  with dmListe do begin
    with cbObratOd do begin
      Items.Assign(SeznamObratov);
      cbObratOd.ItemIndex := PozicijaObrata(TekociObrat);
      OdObrata := TekociObrat;
    end;

    with cbObratDo do begin
      Items.Assign(SeznamObratov);
      cbObratDo.ItemIndex := PozicijaObrata(TekociObrat);
      DoObrata := TekociObrat;
    end;

    cbObratOd.Enabled := VecObratov_prm;
    if not cbObratOd.Enabled then
      cbObratOd.Style := csSimple;

    if VecObratov_prm AND ObdelajOdDoObrat_prm then
      Label2.Caption := PrevedenTekst('Od obrata');
    cbObratDo.Visible := VecObratov_prm AND ObdelajOdDoObrat_prm;
    Label20.Visible := VecObratov_prm AND ObdelajOdDoObrat_prm;


    cbKategorija.Visible := VecKategorij_prm;
    Label17.Visible := VecKategorij_prm;
    IzbranaKat := 0;

    if VecKategorij_prm then begin
      KreirajSeznamKategorij(0, OdObrata,DoObrata);
      with cbKategorija do begin
        Items.Assign(SeznamKategorij);
        cbKategorija.ItemIndex := 0;
      end;
    end;

    DatumDo := Date;
    EditDatum.Text := DateToStr(DatumDo);

    Label18.Visible := ObdelajFlambe_prm;
    SkupFF.Visible := ObdelajFlambe_prm;
    Label18.Caption := NazivFlambe_prm;

    Label19.Visible := ObdelajDiete_prm;
    SkupD.Visible := ObdelajDiete_prm;
    Label19.Caption := NazivDiete_prm;

    if ObdelajFlambe_prm then
      grdKuhinja.Columns[12].Title.Caption := NazivFlambe_prm
    else
      grdKuhinja.Columns[12].Title.Caption := '';

    if ObdelajDiete_prm then
      grdKuhinja.Columns[13].Title.Caption := NazivDiete_prm
    else
      grdKuhinja.Columns[13].Title.Caption := '';

    if not KuhinjaDodatniObr_prm then begin
      grdKosila.Width := 254;
      grdKosila.Columns[2].Title.Caption := '';
      grdKosila.Columns[2].Visible := false;
      grdVecerje.Width := 254;
      grdVecerje.Columns[2].Title.Caption := '';
      grdVecerje.Columns[2].Visible := false;
      grdVecerje.Left := 536;
      Label6.Left := 544;
    end;

    PostaviPregled(Self);

//   if not btnCancel.Enabled then
//     Show
//   else
     ShowModal;

    tblPrijave_obr.Close;
  end;
end;

procedure TfrmKuhinja.PostaviPregled(Sender: TObject);

  procedure DolociSkupaj;
  var
    StGostovSkup,
    Z_V_skup,K_V_skup,V_V_skup,
    Z_M_skup,K_M_skup,V_M_skup,
    FF_skup, D_skup : LongInt;
  begin
    with dmListe do begin
      tblPrijave_obr.DisableControls;
      StGostovSkup := 0;
      Z_V_skup := 0;  K_V_skup := 0;  V_V_skup := 0;
      Z_M_skup := 0;  K_M_skup := 0;  V_M_skup := 0;
      FF_skup  := 0;  D_skup   := 0;
      tblPrijave_obr.First;
      while not tblPrijave_obr.Eof do begin

        if tblPrijave_obrPRIJAVA_ID.AsInteger <> 0 then begin
          Inc(StGostovSkup);

          if tblPrijave_obr['JeOtrok'] = 'DA' then begin
            Z_M_skup := Z_M_skup + tblPrijave_obrKOLICINA_Z.AsInteger;
            K_M_skup := K_M_skup + tblPrijave_obrKOLICINA_K.AsInteger;
            V_M_skup := V_M_skup + tblPrijave_obrKOLICINA_V.AsInteger;
          end
          else begin
            Z_V_skup := Z_V_skup + tblPrijave_obrKOLICINA_Z.AsInteger;
            K_V_skup := K_V_skup + tblPrijave_obrKOLICINA_K.AsInteger;
            V_V_skup := V_V_skup + tblPrijave_obrKOLICINA_V.AsInteger;
          end;

          if tblPrijave_obrFLAMBE.AsString = '1' then
            Inc(FF_skup);

          if tblPrijave_obrDIETA.AsString = '1' then
            Inc(D_skup);
        end;

        tblPrijave_obr.Next;
      end;
      SkupajGosti.Text := FormatFloat('########0',StGostovSkup);
      SkupajZ_V.Text := FormatFloat('########0',Z_V_skup);
      SkupajZ_M.Text := FormatFloat('########0',Z_M_skup);
      SkupajK_V.Text := FormatFloat('########0',K_V_skup);
      SkupajK_M.Text := FormatFloat('########0',K_M_skup);
      SkupajV_V.Text := FormatFloat('########0',V_V_skup);
      SkupajV_M.Text := FormatFloat('########0',V_M_skup);

      SkupFF.Text := FormatFloat('########0',FF_skup);
      SkupD.Text  := FormatFloat('########0',D_skup);

      tblPrijave_obr.First;
      tblPrijave_obr.EnableControls;
    end;
  end;

begin
  with dmListe do begin

{
select PRIJAVA_OBROKI.*,
       SZ.NAZIV Naziv_Z,SK.NAZIV Naziv_K,SV.NAZIV Naziv_V
from PRIJAVA_OBROKI, STORITEV SZ,STORITEV SK,STORITEV SV
where PRIJAVA_OBROKI.STORITEV_ID_Z = SZ.STORITEV_ID(+) and
      nvl(SZ.VRSTA_STORITVE,2) = 2 and
      PRIJAVA_OBROKI.STORITEV_ID_K = SK.STORITEV_ID(+) and
      nvl(SK.VRSTA_STORITVE,2) = 2 and
      PRIJAVA_OBROKI.STORITEV_ID_V = SV.STORITEV_ID(+) and
      nvl(SV.VRSTA_STORITVE,2) = 2 and
      PRIJAVA_OBROKI.OBRAT_ID = :Obrat and
      PRIJAVA_OBROKI.DATUM = :Datum
order by PRIJAVA_OBROKI.PROSTOR_ID
-------
SELECT PRIJAVA_OBROKI.STORITEV_ID_Z, STORITEV.NAZIV,
       SUM(PRIJAVA_OBROKI.KOLICINA_Z) as Kolicina
FROM PRIJAVA_OBROKI, STORITEV
WHERE PRIJAVA_OBROKI.STORITEV_ID_Z = STORITEV.STORITEV_ID(+) AND
      STORITEV.VRSTA_STORITVE = 2 AND
      PRIJAVA_OBROKI.KOLICINA_Z <> 0 AND
      PRIJAVA_OBROKI.OBRAT_ID = :Obrat AND
      PRIJAVA_OBROKI.DATUM = :Datum
GROUP BY PRIJAVA_OBROKI.STORITEV_ID_Z, STORITEV.NAZIV
}

    tblPrijave_obr.Close;
    {if Recepcija_prm='DELFIN' then
      tblPrijave_obr.paramByName('Obrat').AsInteger:=TekociObrat
    else begin}
    tblPrijave_obr.paramByName('OdObrat').AsInteger:=OdObrata;
    tblPrijave_obr.paramByName('DoObrat').AsInteger:=DoObrata;
    {end;}
    tblPrijave_obr.paramByName('Kat').AsInteger:=IzbranaKat;
    tblPrijave_obr.paramByName('Datum').AsDateTime:=DatumDo;
    tblPrijave_obr.Open;

    sqlPrijave_obr_Z.Close;
//    sqlPrijave_obr_Z.paramByName('Obrat').AsInteger:=TekociObrat;
    sqlPrijave_obr_Z.paramByName('OdObrat').AsInteger:=OdObrata;
    sqlPrijave_obr_Z.paramByName('DoObrat').AsInteger:=DoObrata;
    sqlPrijave_obr_Z.paramByName('Kat').AsInteger:=IzbranaKat;
    sqlPrijave_obr_Z.paramByName('Datum').AsDateTime:=DatumDo;
    sqlPrijave_obr_Z.Open;

    sqlPrijave_obr_K.Close;
    if KuhinjaDodatniObr_prm then
      sqlPrijave_obr_K.SQL.Text := sql_obr_K_osn.SQL.Text;
//    sqlPrijave_obr_K.paramByName('Obrat').AsInteger:=TekociObrat;
    sqlPrijave_obr_K.paramByName('OdObrat').AsInteger:=OdObrata;
    sqlPrijave_obr_K.paramByName('DoObrat').AsInteger:=DoObrata;
    sqlPrijave_obr_K.paramByName('Kat').AsInteger:=IzbranaKat;
    sqlPrijave_obr_K.paramByName('Datum').AsDateTime:=DatumDo;
    sqlPrijave_obr_K.Open;

    sqlPrijave_obr_V.Close;
    if KuhinjaDodatniObr_prm then
      sqlPrijave_obr_V.SQL.Text := sql_obr_V_osn.SQL.Text;
//    sqlPrijave_obr_V.paramByName('Obrat').AsInteger:=TekociObrat;
    sqlPrijave_obr_V.paramByName('OdObrat').AsInteger:=OdObrata;
    sqlPrijave_obr_V.paramByName('DoObrat').AsInteger:=DoObrata;
    sqlPrijave_obr_V.paramByName('Kat').AsInteger:=IzbranaKat;
    sqlPrijave_obr_V.paramByName('Datum').AsDateTime:=DatumDo;
    sqlPrijave_obr_V.Open;

    DolociSkupaj;
  end;
end;

procedure TfrmKuhinja.EditDatumExit(Sender: TObject);
begin
  with dmListe do begin
    DatumDo := Int(StrToDate(EditDatum.Text));
//    PostaviPregled(Self);
  end;
end;

procedure TfrmKuhinja.btnTiskajClick(Sender: TObject);
begin
  if Recepcija_prm='DELFIN' then begin
    try
      if QRKuh_stolpic = nil then begin
        QRKuh_stolpic:=TQRKuh_stolpic.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRKuh_stolpic');
        Prevedi_formo(16, QRKuh_stolpic);
      end;

      TiskajPorociloKihinji_stolpic;
    finally
      QRKuh_stolpic.Free;
      QRKuh_stolpic:=Nil;
    end;
  end
  else begin
    try
      if QRKuhinja = nil then begin
        QRKuhinja:=TQRKuhinja.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRKuhinja');
        Prevedi_formo(16, QRKuhinja);
      end;

      TiskajPorociloKihinji;
    finally
      QRKuhinja.Free;
      QRKuhinja:=Nil;
    end;
  end;
end;

procedure TfrmKuhinja.btnTiskajObrClick(Sender: TObject);
begin
 { if SporociloPotrdi('Izpis poroèila na tiskalnik?') then}
    try
      if QRKuhinja_obr = nil then begin
        QRKuhinja_obr:=TQRKuhinja_obr.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRKuhinja_obr');
        Prevedi_formo(16, QRKuhinja_obr);
      end;

      TiskajPorociloKuhinji_Obroki;
    finally
      QRKuhinja_obr.Free;
      QRKuhinja_obr:=Nil;
    end;
end;

procedure TfrmKuhinja.BitBtn1Click(Sender: TObject);
begin
 { if SporociloPotrdi('Izpis poroèila o ZAJTRKIH na tiskalnik?') then}
    try
      if QRKuhinja_ZKV = nil then begin
        QRKuhinja_ZKV:=TQRKuhinja_ZKV.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRKuhinja_ZKV');
        Prevedi_formo(16, QRKuhinja_ZKV);
      end;

      TiskajPorociloKihinji_ZKV(1);
    finally
      QRKuhinja_ZKV.Free;
      QRKuhinja_ZKV:=Nil;
    end;
end;

procedure TfrmKuhinja.BitBtn2Click(Sender: TObject);
begin
 { if SporociloPotrdi('Izpis poroèila o KOSILIH na tiskalnik?') then}
    try
      if QRKuhinja_ZKV = nil then begin
        QRKuhinja_ZKV:=TQRKuhinja_ZKV.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRKuhinja_ZKV');
        Prevedi_formo(16, QRKuhinja_ZKV);
      end;

      TiskajPorociloKihinji_ZKV(2);
    finally
      QRKuhinja_ZKV.Free;
      QRKuhinja_ZKV:=Nil;
    end;
end;

procedure TfrmKuhinja.BitBtn3Click(Sender: TObject);
begin
 { if SporociloPotrdi('Izpis poroèila o VEÈERJAH na tiskalnik?') then}
    try
      if QRKuhinja_ZKV = nil then begin
        QRKuhinja_ZKV:=TQRKuhinja_ZKV.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRKuhinja_ZKV');
        Prevedi_formo(16, QRKuhinja_ZKV);
      end;

      TiskajPorociloKihinji_ZKV(3);
    finally
      QRKuhinja_ZKV.Free;
      QRKuhinja_ZKV:=Nil;
    end;
end;

procedure TfrmKuhinja.BitBtn4Click(Sender: TObject);
begin
  try
    if QRKuhinjaPregled = nil then begin
      QRKuhinjaPregled:=TQRKuhinjaPregled.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRKuhinjaPregled');
      Prevedi_formo(16, QRKuhinjaPregled);
    end;

    TiskajPregledZaKuhinjo;
  finally
    QRKuhinjaPregled.Free;
    QRKuhinjaPregled:=Nil;
  end;
end;

procedure TfrmKuhinja.cbKategorijaChange(Sender: TObject);
begin
  with dmListe do
    IzbranaKat := dmListe.SifraKategorijeIzPozicije(cbKategorija.ItemIndex);
end;

procedure TfrmKuhinja.grdKuhinjaEnter(Sender: TObject);
begin
  PostaviPregled(Self);
end;

procedure TfrmKuhinja.cbObratOdChange(Sender: TObject);
begin
  with dmListe do begin
    OdObrata := dmListe.SifraObrataIzPozicije(cbObratOd.ItemIndex);

    if (not ObdelajOdDoObrat_prm) OR (OdObrata > DoObrata) then
      DoObrata := OdObrata;
    cbObratDo.ItemIndex := PozicijaObrata(DoObrata);

    if VecKategorij_prm then begin
      IzbranaKat := 0;
      KreirajSeznamKategorij(0, OdObrata,DoObrata);
      with cbKategorija do begin
        Items.Assign(SeznamKategorij);
        cbKategorija.ItemIndex := 0;
      end;
    end;

  end;
end;

procedure TfrmKuhinja.cbObratDoChange(Sender: TObject);
begin
  with dmListe do begin
    DoObrata := dmListe.SifraObrataIzPozicije(cbObratDo.ItemIndex);

    if OdObrata > DoObrata then
      OdObrata := DoObrata;
    cbObratOd.ItemIndex := PozicijaObrata(OdObrata);

    if VecKategorij_prm then begin
      IzbranaKat := 0;
      KreirajSeznamKategorij(0, OdObrata,DoObrata);
      with cbKategorija do begin
        Items.Assign(SeznamKategorij);
        cbKategorija.ItemIndex := 0;
      end;
    end;

  end;
end;

procedure TfrmKuhinja.FormShow(Sender: TObject);
begin
   EditDatum.SetFocus;

end;

end.
