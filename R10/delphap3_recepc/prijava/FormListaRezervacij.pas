unit FormListaRezervacij;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Mask, ExtCtrls, Grids, DBGrids, ComCtrls;

type
  TfrmListaRezerv = class(TForm)
    StatusBar1: TStatusBar;
    grdRezervac: TDBGrid;
    pnlGlava: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    EditObrat: TEdit;
    EditDatumOd: TMaskEdit;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    Label4: TLabel;
    EditDatumDo: TMaskEdit;
    Label5: TLabel;
    rgOblika: TRadioGroup;
    btnTiskajBC: TBitBtn;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure rgOblikaExit(Sender: TObject);
    procedure btnTiskajBCClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure ObdelajListoRezervacij;
  end;

var
  frmListaRezerv: TfrmListaRezerv;

implementation

uses DataListe, OdjavaGlob, FormQR_ListaRezerv, UnitKonvertSQL;

{$R *.DFM}

procedure TfrmListaRezerv.ObdelajListoRezervacij;
begin
  with dmListe do begin
    EditObrat.Text := NazivObrata(TekociObrat);
    DatumOd := Date;
    DatumDo := Date;
    EditDatumOd.Text := DateToStr(DatumOd);
    EditDatumDo.Text := DateToStr(DatumDo);
    ActiveControl := EditDatumOd;
    if TekociObrat=1 then
      rgOblika.ItemIndex := 0
    else
      rgOblika.ItemIndex := 1;

    PostaviPregled(Self);
    {tblRezerv_doloc.Refresh;}

    ShowModal;

    {tblRezerv_doloc.CancelRange;}
  end;
end;

procedure TfrmListaRezerv.PostaviPregled(Sender: TObject);
begin
  with dmListe do begin
    {tblRezerv_doloc.IndexFieldNames := 'OBRAT_ID;DATUM_ZAC;NAZIV_OSEBA';
    tblRezerv_doloc.SetRange([TekociObrat,DatumOd],[TekociObrat,DatumDo]);}


    sqlRezerv_doloc.Close;
    {sqlRezerv_doloc.paramByName('Obrat').AsInteger := TekociObrat;
    sqlRezerv_doloc.paramByName('OdDatuma').AsDateTime := DatumOd;
    sqlRezerv_doloc.paramByName('DoDatuma').AsDateTime := DatumDo;
    sqlRezerv_doloc.Prepare;}
    sqlRezerv_doloc.SQL.Clear;
    if rgOblika.ItemIndex = 0 then
      sqlRezerv_doloc.SQL.Add(KonvertSQL.Prevedi_SQL(
                              'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID, ' +
                                     'REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON, ' +
                                     'REZERV_DOLOCILA.PARTNER_ID,REZERV_DOLOCILA.TIP_PROSTORA,REZERV_DOLOCILA.TIP_GOST_ID, ' +
                                     'PARTNER.NAZIV as ImeSkupine,TIP_PROSTOR.NAZIV as NazivTipProstor, ' +
                                     'REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB, ' +
                                     'REZERV_DOLOCILA.TIP_OBROK_P,REZERV_DOLOCILA.TIP_OBROK_O,REZERV_DOLOCILA.STATUS, ' +
                                     'REZERV_DOLOCILA.OPOMBA ' +
                              'from REZERV_DOLOCILA,PARTNER,TIP_PROSTOR ' +
                              'where REZERV_DOLOCILA.PARTNER_ID = PARTNER.PARTNER_ID(+) AND ' +
                                    'TIP_PROSTOR.VRSTA_PROSTORA = 0 AND ' +
                                    'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID(+) AND ' +
                                    'REZERV_DOLOCILA.DATUM_ZAC >= To_Date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+') AND ' +
                                    'REZERV_DOLOCILA.DATUM_ZAC <= To_Date('+#39 +DateToStr(DatumDo)+ #39+','+#39+'DD.MM.YYYY'+#39+') AND ' +
                                    'REZERV_DOLOCILA.OBRAT_ID = ' +IntToStr(TekociObrat)+ ' ' +
                              'order by REZERV_DOLOCILA.NAZIV_OSEBA'))
    else if rgOblika.ItemIndex = 1 then
      sqlRezerv_doloc.SQL.Add(KonvertSQL.Prevedi_SQL(
                              'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID, ' +
                                     'REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON, ' +
                                     'REZERV_DOLOCILA.PARTNER_ID,REZERV_DOLOCILA.TIP_PROSTORA,REZERV_DOLOCILA.TIP_GOST_ID, ' +
                                     'PARTNER.NAZIV as ImeSkupine,TIP_PROSTOR.NAZIV as NazivTipProstor, ' +
                                     'REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB, ' +
                                     'REZERV_DOLOCILA.TIP_OBROK_P,REZERV_DOLOCILA.TIP_OBROK_O,REZERV_DOLOCILA.STATUS, ' +
                                     'REZERV_DOLOCILA.OPOMBA ' +
                              'from REZERV_DOLOCILA,PARTNER,TIP_PROSTOR ' +
                              'where REZERV_DOLOCILA.PARTNER_ID = PARTNER.PARTNER_ID(+) AND ' +
                                    'TIP_PROSTOR.VRSTA_PROSTORA = 0 AND ' +
                                    'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID(+) AND ' +
                                    'REZERV_DOLOCILA.DATUM_ZAC >= To_Date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+') AND ' +
                                    'REZERV_DOLOCILA.DATUM_ZAC <= To_Date('+#39 +DateToStr(DatumDo)+ #39+','+#39+'DD.MM.YYYY'+#39+') AND ' +
                                    'REZERV_DOLOCILA.OBRAT_ID = ' +IntToStr(TekociObrat)+ ' ' +
                              'order by REZERV_DOLOCILA.TIP_PROSTORA,REZERV_DOLOCILA.NAZIV_OSEBA'))
    else
      sqlRezerv_doloc.SQL.Add(KonvertSQL.Prevedi_SQL(
                              'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID, ' +
                                     'REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON, ' +
                                     'REZERV_DOLOCILA.PARTNER_ID,REZERV_DOLOCILA.TIP_PROSTORA,REZERV_DOLOCILA.TIP_GOST_ID, ' +
                                     'PARTNER.NAZIV as ImeSkupine,TIP_PROSTOR.NAZIV as NazivTipProstor, ' +
                                     'REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB, ' +
                                     'REZERV_DOLOCILA.TIP_OBROK_P,REZERV_DOLOCILA.TIP_OBROK_O,REZERV_DOLOCILA.STATUS, ' +
                                     'REZERV_DOLOCILA.OPOMBA ' +
                              'from REZERV_DOLOCILA,PARTNER,TIP_PROSTOR ' +
                              'where REZERV_DOLOCILA.PARTNER_ID = PARTNER.PARTNER_ID(+) AND ' +
                                    'TIP_PROSTOR.VRSTA_PROSTORA = 0 AND ' +
                                    'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID(+) AND ' +
                                    'REZERV_DOLOCILA.DATUM_ZAC >= To_Date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+') AND ' +
                                    'REZERV_DOLOCILA.DATUM_ZAC <= To_Date('+#39 +DateToStr(DatumDo)+ #39+','+#39+'DD.MM.YYYY'+#39+') AND ' +
                                    'REZERV_DOLOCILA.OBRAT_ID = ' +IntToStr(TekociObrat)+ ' ' +
                              'order by REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.NAZIV_OSEBA'));

    sqlRezerv_doloc.Open;

  end;
end;

procedure TfrmListaRezerv.EditDatumOdExit(Sender: TObject);
begin
  with dmListe do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    PostaviPregled(Self);
  end;
end;

procedure TfrmListaRezerv.EditDatumDoExit(Sender: TObject);
begin
  with dmListe do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));
    PostaviPregled(Self);
  end;
end;

procedure TfrmListaRezerv.btnTiskajClick(Sender: TObject);
begin
  if SporociloPotrdi('Izpis poroèila na tiskalnik?') then begin
    try
      if QRListRezerv = nil then begin
        QRListRezerv:=TQRListRezerv.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRListRezerv');
      end;

      TiskajListoRezervacij(1);
    finally
      QRListRezerv.Free;
      QRListRezerv:=Nil;
    end;
  end;
end;

procedure TfrmListaRezerv.rgOblikaExit(Sender: TObject);
begin
  PostaviPregled(Self);
end;

procedure TfrmListaRezerv.btnTiskajBCClick(Sender: TObject);
begin
  if SporociloPotrdi('Izpis poroèila na tiskalnik?') then begin
    try
      if QRListRezerv = nil then begin
        QRListRezerv:=TQRListRezerv.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRListRezerv');
      end;

      TiskajListoRezervacij(2);
    finally
      QRListRezerv.Free;
      QRListRezerv:=Nil;
    end;
  end;
end;

end.
