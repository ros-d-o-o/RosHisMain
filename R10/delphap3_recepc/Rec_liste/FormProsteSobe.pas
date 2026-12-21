unit FormProsteSobe;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, ComCtrls, Db, Mask, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmProsteSobe = class(TForm)
    StatusBar1: TStatusBar;
    grdSobe: TDBGrid;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    pnlGlava: TPanel;
    Label2: TLabel;
    EditObrat: TEdit;
    Label7: TLabel;
    rgOblika: TRadioGroup;
    Label3: TLabel;
    rgSeznam: TRadioGroup;
    tblProstor_osn: TFDQuery;
    btnTiskajPregled: TBitBtn;
    tblProstorMSSQL_osn: TFDQuery;
    Label4: TLabel;
    EditDatumOd: TMaskEdit;
    pnlSkupaj: TPanel;
    Label5: TLabel;
    Label6: TLabel;
    Label15: TLabel;
    S_VseSobe: TEdit;
    S_ZasSobe: TEdit;
    S_ProstSobe: TEdit;
    Label8: TLabel;
    StSingle: TEdit;
    Label9: TLabel;
    rgPrikazK_N: TRadioGroup;
    tblProstor_osn_KN: TFDQuery;
    btnTiskajSeznam: TBitBtn;
    pnlNaslov: TPanel;
    procedure PostaviPregled(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure btnTiskajPregledClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure EditDatumOdExit(Sender: TObject);
    procedure btnTiskajSeznamClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure ObdelajListoProstihSob;
  end;

var
  frmProsteSobe: TfrmProsteSobe;

implementation

uses
  DataListe, OdjavaGlob, FormQR_ProsteSobe, UnitKonvertSQL, Global_params, 
  FormQR_SeznamProstih, AppGlob, FormQR_SeznamSob, FormStylesRcp;

{$R *.DFM}

procedure TfrmProsteSobe.ObdelajListoProstihSob;
begin
  with dmListe do begin
    EditObrat.Text := NazivObrata(TekociObrat);

    if Recepcija_prm = 'OLIMJE' then begin
      StSingle.Visible := true;
      Label8.Visible := true;
    end
    else begin
      StSingle.Visible := false;
      Label8.Visible := false;
    end;

    if (Recepcija_prm = 'PALACE') OR (Recepcija_prm = 'ADRIA') OR (Recepcija_prm = 'BLED_GHT') then begin
      rgSeznam.ItemIndex := 1;
      rgOblika.ItemIndex := 0;
    end
    else if Recepcija_prm = 'DELFIN' then begin
      rgSeznam.ItemIndex := 0;
      rgOblika.ItemIndex := 0;
    end
    else if Recepcija_prm = 'KRKA_ZDR' then begin
      rgSeznam.ItemIndex := 1;
      rgOblika.ItemIndex := 1;
    end
    else begin
      rgSeznam.ItemIndex := 0;
      rgOblika.ItemIndex := 1;
    end;

    rgPrikazK_N.ItemIndex := 0;
    if Recepcija_prm = 'OLIMJE' then begin
//      pnlGlava.Height := 191;
      pnlGlava.Height := 174;
      Label6.Visible := true;
      rgPrikazK_N.Visible := true;
    end
    else begin
      //pnlGlava.Height := 167;
      pnlGlava.Height := 145;
      Label6.Visible := false;
      rgPrikazK_N.Visible := false;
    end;


    DatumOd := Date;
    EditDatumOd.Text := DateToStr(DatumOd);

    sqlPremVnaprej.Close;
    sqlPremVnaprej.paramByName('Obrat').AsInteger := TekociObrat;
    sqlPremVnaprej.paramByName('Datum').AsDateTime := Date;
    sqlPremVnaprej.Open;

    sqlFizSobe.Close;
    sqlFizSobe.paramByName('Obrat').AsInteger := TekociObrat;
    sqlFizSobe.paramByName('Datum').AsDateTime := Date;
    sqlFizSobe.Open;

    sqlBlokSobe.Close;
    sqlBlokSobe.paramByName('Obrat').AsInteger := TekociObrat;
    sqlBlokSobe.paramByName('Datum').AsDateTime := Date;
    sqlBlokSobe.Open;


    {PostaviPregled(Self);}

//   if not btnCancel.Enabled then
//     Show
//   else
     ShowModal;

    {tblProstor_L.CancelRange;}
  end;
end;

procedure TfrmProsteSobe.PostaviPregled(Sender: TObject);

  procedure PostaviSkupaj;
  var
    Kap, Zas, Single : Integer;
  begin
    PodajKapacitete(dmListe.TekociObrat,dmListe.DatumOd, Kap,Zas);
    S_VseSobe.Text := IntToStr(Kap);
    S_ZasSobe.Text := IntToStr(Zas);
    S_ProstSobe.Text := IntToStr(Kap - Zas);

    if Recepcija_prm = 'OLIMJE' then begin
      Single := PodajSingleUse(dmListe.TekociObrat,dmListe.DatumOd);

      StSingle.Text := IntToStr(Single);
    end;
  end;

begin
  with dmListe do begin
    {if Recepcija_prm='DOBRNA' then}
    {tblProstor_L.IndexFieldNames := 'OBRAT_ID;VRSTA_PROSTORA;PROSTOR_ID';}
    {tblProstor_L.IndexFieldNames := 'OBRAT_ID;VRSTA_PROSTORA;TIP_PROSTOR_ID;PROSTOR_ID';
    tblProstor_L.SetRange([TekociObrat,0],[TekociObrat,0]);}


    if rgPrikazK_N.ItemIndex >= 1 then
      tblProstor_L.sql.Text := tblProstor_osn_KN.sql.Text
    else
      tblProstor_L.sql.Text := tblProstor_osn.sql.Text;

   { if rgSeznam.ItemIndex = 1 then begin
      if MsSQL then
        tblProstor_L.sql.Text := tblProstor_L.sql.Text + ' and CAST(CASE ISNULL(PREMESTITEV.DAT_KON,99.9) WHEN 99.9 THEN 0.0 ELSE 1.0 END AS FLOAT) = 0.0 '
      else
        tblProstor_L.sql.Text := tblProstor_L.sql.Text + ' and decode(PREMESTITEV.DAT_KON,null,0,1) = 0 ';
    end;

    case rgOblika.ItemIndex of
      0 :  tblProstor_L.sql.Text := tblProstor_L.sql.Text +
                                         'ORDER BY PROSTOR.PROSTOR_ID';
      1 :  tblProstor_L.sql.Text := tblProstor_L.sql.Text +
                                         'ORDER BY PROSTOR.TIP_PROSTOR_ID,PROSTOR.PROSTOR_ID';
      2 :  tblProstor_L.sql.Text := tblProstor_L.sql.Text +
                                         'ORDER BY PROSTOR.RAJON,PROSTOR.PROSTOR_ID';
      else tblProstor_L.sql.Text := tblProstor_L.sql.Text +
                                         'ORDER BY PROSTOR.TIP_PROSTOR_ID,PROSTOR.PROSTOR_ID';
    end;  }
    if rgSeznam.ItemIndex = 1 then begin
      tblProstor_L.sql.Text := tblProstor_L.sql.Text + ' where ZASEDENA=0 and (STATUS_PROSTOR<>3 OR (STATUS_PROSTOR=3 and DAT_NEUPORAB_DO<=:Datum)) ';
      if rgPrikazK_N.ItemIndex = 1 then
        tblProstor_L.sql.Text := tblProstor_L.sql.Text + ' and K_N=0 '
      else if rgPrikazK_N.ItemIndex = 2 then
        tblProstor_L.sql.Text := tblProstor_L.sql.Text + ' and K_N=1 ';
    end
    else if rgSeznam.ItemIndex = 2 then begin
      tblProstor_L.sql.Text := tblProstor_L.sql.Text + ' where ZASEDENA=0 and REZERVIRANA=0 and (STATUS_PROSTOR<>3 OR (STATUS_PROSTOR=3 and DAT_NEUPORAB_DO<=:Datum)) ';
      if rgPrikazK_N.ItemIndex = 1 then
        tblProstor_L.sql.Text := tblProstor_L.sql.Text + ' and K_N=0 '
      else if rgPrikazK_N.ItemIndex = 2 then
        tblProstor_L.sql.Text := tblProstor_L.sql.Text + ' and K_N=1 ';
    end
    else begin
      if rgPrikazK_N.ItemIndex = 1 then
        tblProstor_L.sql.Text := tblProstor_L.sql.Text + ' where K_N=0 '
      else if rgPrikazK_N.ItemIndex = 2 then
        tblProstor_L.sql.Text := tblProstor_L.sql.Text + ' where K_N=1 ';
    end;


    case rgOblika.ItemIndex of
      0 :  tblProstor_L.sql.Text := tblProstor_L.sql.Text +
                                         ' ORDER BY PROSTOR_ID';
      1 :  tblProstor_L.sql.Text := tblProstor_L.sql.Text +
                                         ' ORDER BY TIP_PROSTOR_ID,PROSTOR_ID';
      2 :  tblProstor_L.sql.Text := tblProstor_L.sql.Text +
                                         ' ORDER BY RAJON,PROSTOR_ID';
      else tblProstor_L.sql.Text := tblProstor_L.sql.Text +
                                         ' ORDER BY TIP_PROSTOR_ID,PROSTOR_ID';
    end;

   { if (rgSeznam.ItemIndex = 1) then
      tblProstor_L.Filtered := true
    else
      tblProstor_L.Filtered := false; }

    {tblProstor_L.sql.Text := KonvertSQL.Prevedi_SQL(tblProstor_L.sql.Text);}
    tblProstor_L.Close;
    tblProstor_L.paramByName('Obrat').AsInteger:= TekociObrat;
    tblProstor_L.paramByName('Datum').AsDateTime:= DatumOd;

    tblProstor_L.Prepare;
    tblProstor_L.Open;


    PostaviSkupaj;
  end;
end;

procedure TfrmProsteSobe.btnTiskajClick(Sender: TObject);
begin
  {if SporociloPotrdi('Izpis poroèila na tiskalnik?') then }
    try
      if QRListProsteSobe = nil then begin
        QRListProsteSobe:=TQRListProsteSobe.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRListProsteSobe');
        Prevedi_formo(16, QRListProsteSobe);
      end;

      TiskajListoProstihSob;
    finally
      QRListProsteSobe.Free;
      QRListProsteSobe:=Nil;
    end;
end;

procedure TfrmProsteSobe.btnTiskajPregledClick(Sender: TObject);
begin
    try
      if QRSeznamProstih = nil then begin
        QRSeznamProstih:=TQRSeznamProstih.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRSeznamProstih');
        Prevedi_formo(16, QRSeznamProstih);
      end;

      TiskajSeznamProstihSob;
    finally
      QRSeznamProstih.Free;
      QRSeznamProstih:=Nil;
    end;
end;


procedure TfrmProsteSobe.btnTiskajSeznamClick(Sender: TObject);
begin
  try
    if QR_SeznamSob = nil then begin
      QR_SeznamSob:=TQR_SeznamSob.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_SeznamSob');
      Prevedi_formo(16, QR_SeznamSob);
    end;

    TiskajSeznamSob;
  finally
    QR_SeznamSob.Free;
    QR_SeznamSob:=Nil;
  end;
end;


procedure TfrmProsteSobe.FormCreate(Sender: TObject);
begin
  {if MsSQL then
    tblProstor_osn.SQL.Text := tblProstorMSSQL_osn.SQL.Text;}

  if Prevedi_prm then begin
    {rgSeznam.Items.Strings[0] := 'Sve sobe';
    rgSeznam.Items.Strings[1] := 'Slobodne';}
    rgSeznam.Items.Text := 'Sve sobe'+#13+'Slobodne';
  end;
end;

procedure TfrmProsteSobe.FormShow(Sender: TObject);
begin
  WindowState:=wsNormal;
  WindowState:=wsMaximized;
  grdSobe.SetFocus;

end;

{
select * from
(
select OBRAT_ID, PROSTOR_ID, TIP_PROSTOR_ID, RAJON, STATUS_PROSTOR,
       Max(ZASEDENA) as Zasedena
from (
select OBRAT_ID, PROSTOR_ID, TIP_PROSTOR_ID, RAJON, STATUS_PROSTOR,
	   Decode(Min(ALI_ZASEDA_LEZ),'N',1, 
	          Decode(Sign(ST_LEZISC-count(PRIJAVA_ID)),1,0,1)) as Zasedena
--       Min(ALI_ZASEDA_LEZ) as ZASEDA_LEZ, ST_LEZISC,
--	   count(PRIJAVA_ID) as Gostov
from (
select PREMESTITEV.OBRAT_ID,PREMESTITEV.PROSTOR_ID,PREMESTITEV.TIP_PROSTOR_ID,
       PREMESTITEV.PRIJAVA_ID,PRIJAVA.ALI_ZASEDA_LEZ,TIP_PROSTOR.ST_LEZISC,
	   PROSTOR.RAJON,PROSTOR.STATUS_PROSTOR
from PREMESTITEV,PRIJAVA,TIP_PROSTOR,PROSTOR
where PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA
  and PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID 
  and PREMESTITEV.OBRAT_ID = PROSTOR.OBRAT_ID
  and PREMESTITEV.VRSTA_PROSTORA = PROSTOR.VRSTA_PROSTORA
  and PREMESTITEV.PROSTOR_ID = PROSTOR.PROSTOR_ID
  and PRIJAVA.OBRAT_ID = PREMESTITEV.OBRAT_ID
  and PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID
  and PREMESTITEV.VRSTA_STORITVE = 3
  and PREMESTITEV.STATUS = 'A'
  and PREMESTITEV.DAT_KON > Trunc(SysDate)
  and PREMESTITEV.OBRAT_ID = 1102011 
) A
group by OBRAT_ID,PROSTOR_ID,TIP_PROSTOR_ID,RAJON,STATUS_PROSTOR,ST_LEZISC
--order by PROSTOR_ID
UNION all
select PROSTOR.OBRAT_ID,PROSTOR.PROSTOR_ID,PROSTOR.TIP_PROSTOR_ID,PROSTOR.RAJON,
       PROSTOR.STATUS_PROSTOR, 0 as Zasedena
from PROSTOR
where PROSTOR.OBRAT_ID = 1102011
--order by PROSTOR.PROSTOR_ID
) B
group by OBRAT_ID,PROSTOR_ID,TIP_PROSTOR_ID,RAJON,STATUS_PROSTOR
) C
where ZASEDENA=0
order by PROSTOR_ID
	  

}

procedure TfrmProsteSobe.EditDatumOdExit(Sender: TObject);
begin
  with dmListe do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
  end;
end;

end.
