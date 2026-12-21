unit FormListaRezerv;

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
    Label6: TLabel;
    rgPrikaz: TRadioGroup;
    pnlSkupaj: TPanel;
    Label7: TLabel;
    Label10: TLabel;
    Label15: TLabel;
    SkupRezerv: TEdit;
    SkupOsebe: TEdit;
    SkupSobe: TEdit;
    Label8: TLabel;
    SkupNocitev: TEdit;
    btnTiskajOP: TBitBtn;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure rgOblikaExit(Sender: TObject);
    procedure btnTiskajBCClick(Sender: TObject);
    procedure btnTiskajOPClick(Sender: TObject);
  private
    { Private declarations }
    procedure KontrolaNonShow;
  public
    { Public declarations }
    procedure ObdelajListoRezervacij;
  end;

var
  frmListaRezerv: TfrmListaRezerv;

implementation

uses DataZased, OdjavaGlob, FormQR_ListaRezerv, Global_params, UnitKonvertSQL;

{$R *.DFM}

procedure TfrmListaRezerv.ObdelajListoRezervacij;
begin
  with dmZased do begin
    EditObrat.Text := NazivObrata(TekociObrat);
    DatumOd := Date;
    DatumDo := Date;
    EditDatumOd.Text := DateToStr(DatumOd);
    EditDatumDo.Text := DateToStr(DatumDo);
    ActiveControl := EditDatumOd;
    if TekociObrat=2 then
      rgOblika.ItemIndex := 3
    else
      rgOblika.ItemIndex := 0;
    rgPrikaz.ItemIndex := 0;
    Aktiv_vsi := rgPrikaz.ItemIndex;
                  
    PostaviPregled(Self);
    {tblRezerv_doloc.Refresh;}

    ShowModal;

    {tblRezerv_doloc.CancelRange;}
  end;
end;

procedure TfrmListaRezerv.PostaviPregled(Sender: TObject);
var
  Stavek : string;
  I,S,O,K : integer;

  procedure DolociSkupaj;
  var
    SkupajRezerv,SkupajSobe,SkupajOsebe,SkupajNocitev : LongInt;
    SkupajPromet : Double;
  begin
    with dmZased do begin
      sqlRezerv_doloc.DisableControls;

      SkupajRezerv := 0;
      SkupajSobe := 0;
      SkupajOsebe := 0;
      SkupajNocitev := 0;
      SkupajPromet := 0;

      sqlRezerv_doloc.First;
      while not sqlRezerv_doloc.Eof do begin

        if (sqlRezerv_dolocSTATUS.value <> 'S') {AND (sqlRezerv_dolocSTATUS.value <> 'V')} then begin
          Inc(SkupajRezerv);

          if rgPrikaz.ItemIndex = 0 then begin
            SkupajSobe := SkupajSobe + sqlRezerv_doloc['Aktivnih_sob'];
            SkupajOsebe := SkupajOsebe + sqlRezerv_doloc['Aktivnih_oseb'];
            SkupajNocitev := SkupajNocitev +
                             ( (Trunc(sqlRezerv_doloc['DATUM_KON'])-Trunc(sqlRezerv_doloc['DATUM_ZAC']))
                               * sqlRezerv_doloc['Aktivnih_oseb'])
          end
          else begin
            SkupajSobe := SkupajSobe + sqlRezerv_doloc['KOLIKO_SOB'];
            SkupajOsebe := SkupajOsebe + sqlRezerv_doloc['KOLIKO_OSEB'];
            SkupajNocitev := SkupajNocitev +
                             ( (Trunc(sqlRezerv_doloc['DATUM_KON'])-Trunc(sqlRezerv_doloc['DATUM_ZAC']))
                               * sqlRezerv_doloc['KOLIKO_OSEB']);  {!!!!}
          end;
          SkupajPromet := SkupajPromet + sqlRezerv_dolocPromet.AsFloat;
        end;

        sqlRezerv_doloc.Next;
      end;

      SkupRezerv.Text := IntToStr(SkupajRezerv);
      SkupSobe.Text := IntToStr(SkupajSobe);
      SkupOsebe.Text := IntToStr(SkupajOsebe);
      SkupNocitev.Text := IntToStr(SkupajNocitev);
//      SkupPromet.Text := Trim(FormatFloat('###,###,##0.00',SkupajPromet));

      sqlRezerv_doloc.First;
      sqlRezerv_doloc.EnableControls;
    end;
  end;

begin
  with dmZased do begin
     KontrolaNonShow;

    {tblRezerv_doloc.IndexFieldNames := 'OBRAT_ID;DATUM_ZAC;NAZIV_OSEBA';
    tblRezerv_doloc.SetRange([TekociObrat,DatumOd],[TekociObrat,DatumDo]);}


    sqlRezerv_doloc.Close;
    {sqlRezerv_doloc.paramByName('Obrat').AsInteger := TekociObrat;
    sqlRezerv_doloc.paramByName('OdDatuma').AsDateTime := DatumOd;
    sqlRezerv_doloc.paramByName('DoDatuma').AsDateTime := DatumDo;
    sqlRezerv_doloc.Prepare;}
    sqlRezerv_doloc.SQL.Clear;

    if rgOblika.ItemIndex = 0 then
      Stavek := 'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID,REZERVACIJA.POGODBA_ID, ' +
                       'REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON, ' +
                       'REZERV_DOLOCILA.PARTNER_ID,REZERV_DOLOCILA.TIP_PROSTORA, ' +
                       'REZERV_DOLOCILA.TIP_GOST_ID, REZERV_DOLOCILA.TIP_PROGRAM_ID, ' +
                       'PARTNER.NAZIV as ImeSkupine,TIP_PROSTOR.NAZIV as NazivTipProstor, ' +
                       'REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB, ' +
                       'REZERV_DOLOCILA.TIP_OBROK_P,REZERV_DOLOCILA.TIP_OBROK_O,REZERV_DOLOCILA.STATUS, ' +
                       'REZERV_DOLOCILA.OPOMBA ' +
                'from REZERV_DOLOCILA,REZERVACIJA,PARTNER,TIP_PROSTOR ' +
                'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND '+
                      'REZERV_DOLOCILA.PARTNER_ID = PARTNER.PARTNER_ID(+) AND ' +
                      'TIP_PROSTOR.VRSTA_PROSTORA = 0 AND ' +
                      'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID(+) AND ' +
                      'REZERV_DOLOCILA.DATUM_ZAC >= To_Date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+') AND ' +
                      'REZERV_DOLOCILA.DATUM_ZAC <= To_Date('+#39 +DateToStr(DatumDo)+ #39+','+#39+'DD.MM.YYYY'+#39+') AND ' +
                      'REZERV_DOLOCILA.OBRAT_ID = ' +IntToStr(TekociObrat)+ ' '

    else if rgOblika.ItemIndex = 1 then
      Stavek := 'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID,REZERVACIJA.POGODBA_ID, ' +
                       'REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON, ' +
                       'REZERV_DOLOCILA.PARTNER_ID,REZERV_DOLOCILA.TIP_PROSTORA, ' +
                       'REZERV_DOLOCILA.TIP_GOST_ID, REZERV_DOLOCILA.TIP_PROGRAM_ID, ' +
                       'PARTNER.NAZIV as ImeSkupine,TIP_PROSTOR.NAZIV as NazivTipProstor, ' +
                       'REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB, ' +
                       'REZERV_DOLOCILA.TIP_OBROK_P,REZERV_DOLOCILA.TIP_OBROK_O,REZERV_DOLOCILA.STATUS, ' +
                       'REZERV_DOLOCILA.OPOMBA ' +
                'from REZERV_DOLOCILA,REZERVACIJA,PARTNER,TIP_PROSTOR ' +
                'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND '+
                      'REZERV_DOLOCILA.PARTNER_ID = PARTNER.PARTNER_ID(+) AND ' +
                      'TIP_PROSTOR.VRSTA_PROSTORA = 0 AND ' +
                      'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID(+) AND ' +
                      'REZERV_DOLOCILA.DATUM_ZAC >= To_Date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+') AND ' +
                      'REZERV_DOLOCILA.DATUM_ZAC <= To_Date('+#39 +DateToStr(DatumDo)+ #39+','+#39+'DD.MM.YYYY'+#39+') AND ' +
                      'REZERV_DOLOCILA.OBRAT_ID = ' +IntToStr(TekociObrat)+ ' '

    else if rgOblika.ItemIndex = 2 then
      Stavek := 'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID,REZERVACIJA.POGODBA_ID, ' +
                       'REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON, ' +
                       'REZERV_DOLOCILA.PARTNER_ID,REZERV_DOLOCILA.TIP_PROSTORA, ' +
                       'REZERV_DOLOCILA.TIP_GOST_ID, REZERV_DOLOCILA.TIP_PROGRAM_ID, ' +
                       'PARTNER.NAZIV as ImeSkupine,TIP_PROSTOR.NAZIV as NazivTipProstor, ' +
                       'REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB, ' +
                       'REZERV_DOLOCILA.TIP_OBROK_P,REZERV_DOLOCILA.TIP_OBROK_O,REZERV_DOLOCILA.STATUS, ' +
                       'REZERV_DOLOCILA.OPOMBA ' +
                'from REZERV_DOLOCILA,REZERVACIJA,PARTNER,TIP_PROSTOR ' +
                'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND '+
                      'REZERV_DOLOCILA.PARTNER_ID = PARTNER.PARTNER_ID(+) AND ' +
                      'TIP_PROSTOR.VRSTA_PROSTORA = 0 AND ' +
                      'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID(+) AND ' +
                      'REZERV_DOLOCILA.DATUM_ZAC >= To_Date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+') AND ' +
                      'REZERV_DOLOCILA.DATUM_ZAC <= To_Date('+#39 +DateToStr(DatumDo)+ #39+','+#39+'DD.MM.YYYY'+#39+') AND ' +
                      'REZERV_DOLOCILA.OBRAT_ID = ' +IntToStr(TekociObrat)+ ' '

    else
      Stavek := 'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID,REZERVACIJA.POGODBA_ID, ' +
                       'REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON, ' +
                       'REZERV_DOLOCILA.PARTNER_ID,REZERV_DOLOCILA.TIP_PROSTORA, ' +
                       'REZERV_DOLOCILA.TIP_GOST_ID, REZERV_DOLOCILA.TIP_PROGRAM_ID, ' +
                       'PARTNER.NAZIV as ImeSkupine,TIP_PROSTOR.NAZIV as NazivTipProstor, ' +
                       'REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB, ' +
                       'REZERV_DOLOCILA.TIP_OBROK_P,REZERV_DOLOCILA.TIP_OBROK_O,REZERV_DOLOCILA.STATUS, ' +
                       'REZERV_DOLOCILA.OPOMBA ' +
                'from REZERV_DOLOCILA,REZERVACIJA,PARTNER,TIP_PROSTOR ' +
                'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND '+
                      'REZERV_DOLOCILA.PARTNER_ID = PARTNER.PARTNER_ID(+) AND ' +
                      'TIP_PROSTOR.VRSTA_PROSTORA = 0 AND ' +
                      'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID(+) AND ' +
                      'REZERV_DOLOCILA.DATUM_ZAC >= To_Date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+') AND ' +
                      'REZERV_DOLOCILA.DATUM_ZAC <= To_Date('+#39 +DateToStr(DatumDo)+ #39+','+#39+'DD.MM.YYYY'+#39+') AND ' +
                      'REZERV_DOLOCILA.OBRAT_ID = ' +IntToStr(TekociObrat)+ ' ';

    if rgPrikaz.ItemIndex = 0 then begin
      Stavek := Stavek + ' AND NVL(REZERV_DOLOCILA.STATUS,'+#39+' '+#39+') <> '+#39+'S'+#39+
                         ' AND REZERV_DOLOCILA.KOLIKO_OSEB > REZERV_DOLOCILA.KORISTI_OSEB ';

      {if Recepcija_prm='OLIMJE' then
        Stavek := Stavek + ' AND NVL(REZERV_DOLOCILA.STATUS,'+#39+' '+#39+') <> '+#39+'V'+#39;}
    end;

    if rgOblika.ItemIndex = 0 then
      Stavek := Stavek + ' order by REZERV_DOLOCILA.NAZIV_OSEBA'
    else if rgOblika.ItemIndex = 1 then
      Stavek := Stavek + ' order by PARTNER.NAZIV,REZERV_DOLOCILA.NAZIV_OSEBA'
    else if rgOblika.ItemIndex = 2 then
      Stavek := Stavek + ' order by REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.NAZIV_OSEBA'
    else if rgOblika.ItemIndex = 3 then
      Stavek := Stavek + ' order by REZERV_DOLOCILA.TIP_PROSTORA,REZERV_DOLOCILA.NAZIV_OSEBA'
    else
      Stavek := Stavek + ' order by REZERV_DOLOCILA.TIP_GOST_ID,REZERV_DOLOCILA.TIP_PROGRAM_ID,'+
                                   'REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.NAZIV_OSEBA';


    sqlRezerv_doloc.SQL.Add(KonvertSQL.Prevedi_SQL(Stavek));
    sqlRezerv_doloc.Open;

    DolociSkupaj;


    S:=9;  O:=10;  K:=11;
    for I:=0 to grdRezervac.Columns.Count-1 do begin
      if grdRezervac.Columns.Items[I].Title.Caption = 'Št. sob' then
        S := I;
      if grdRezervac.Columns.Items[I].Title.Caption = 'Št. oseb' then
        O := I;
      if grdRezervac.Columns.Items[I].FieldName = 'KORISTI_OSEB' then
        K := I;
    end;

    if rgPrikaz.ItemIndex = 0 then begin
      grdRezervac.Columns.Items[S].FieldName := 'Aktivnih_sob';
      grdRezervac.Columns.Items[O].FieldName := 'Aktivnih_oseb';
      grdRezervac.Columns.Items[K].Width := 0;
    end
    else begin
      grdRezervac.Columns.Items[S].FieldName := 'KOLIKO_SOB';
      grdRezervac.Columns.Items[O].FieldName := 'KOLIKO_OSEB';
      grdRezervac.Columns.Items[K].Width := 50;
    end;
  end;
end;

procedure TfrmListaRezerv.KontrolaNonShow;
begin
  with dmZased do begin
    if (DatumOd < Date) AND (DatumDo < Date) AND (rgPrikaz.ItemIndex = 0) then
      Label1.Caption := 'NON SHOW'
    else begin
      if Prevedi_prm then
        Label1.Caption := 'LISTA DOLAZAKA - rezervacije'
      else
        Label1.Caption := 'LISTA PRIHODOV - rezervacije';
    end;
  end;
end;

procedure TfrmListaRezerv.EditDatumOdExit(Sender: TObject);
begin
  with dmZased do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));

    if (DatumOd >= Date) AND (DatumDo >= Date) then
      rgPrikaz.ItemIndex := 0
    else
      rgPrikaz.ItemIndex := 1;
    Aktiv_vsi := rgPrikaz.ItemIndex;

    PostaviPregled(Self);
  end;
end;

procedure TfrmListaRezerv.EditDatumDoExit(Sender: TObject);
begin
  with dmZased do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));

    if (DatumOd >= Date) AND (DatumDo >= Date) then
      rgPrikaz.ItemIndex := 0
    else
      rgPrikaz.ItemIndex := 1;
    Aktiv_vsi := rgPrikaz.ItemIndex;

    PostaviPregled(Self);
  end;
end;

procedure TfrmListaRezerv.btnTiskajClick(Sender: TObject);
begin
  try
    if QRListRezerv = nil then begin
      QRListRezerv:=TQRListRezerv.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRListRezerv');
      Prevedi_formo(16, QRListRezerv);
    end;

    TiskajListoRezervacij(1);
  finally
    QRListRezerv.Free;
    QRListRezerv:=Nil;
  end;
end;

procedure TfrmListaRezerv.rgOblikaExit(Sender: TObject);
begin
  dmZased.Aktiv_vsi := rgPrikaz.ItemIndex;
  PostaviPregled(Self);
end;

procedure TfrmListaRezerv.btnTiskajBCClick(Sender: TObject);
begin
  try
    if QRListRezerv = nil then begin
      QRListRezerv:=TQRListRezerv.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRListRezerv');
      Prevedi_formo(16, QRListRezerv);
    end;

    TiskajListoRezervacij(2);
  finally
    QRListRezerv.Free;
    QRListRezerv:=Nil;
  end;
end;

procedure TfrmListaRezerv.btnTiskajOPClick(Sender: TObject);
begin
  try
    if QRListRezerv = nil then begin
      QRListRezerv:=TQRListRezerv.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRListRezerv');
      Prevedi_formo(16, QRListRezerv);
    end;

    TiskajListoRezervacij(3);
  finally
    QRListRezerv.Free;
    QRListRezerv:=Nil;
  end;
end;

end.
