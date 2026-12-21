unit FormSeznamRez;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Buttons, Mask, ExtCtrls, Grids, DBGrids, ComCtrls, Db, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmSeznamRez = class(TForm)
    StatusBar1: TStatusBar;
    grdRezervac: TDBGrid;
    pnlGlava: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    EditObrat: TEdit;
    EditDatumOd: TMaskEdit;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    Label4: TLabel;
    EditDatumDo: TMaskEdit;
    Label5: TLabel;
    sqlRezerv_doloc: TFDQuery;
    sqlRezerv_dolocREZERVACIJA_ID: TFloatField;
    sqlRezerv_dolocDOLOCILO_ID: TFloatField;
    sqlRezerv_dolocNAZIV_OSEBA: TStringField;
    sqlRezerv_dolocDATUM_ZAC: TDateTimeField;
    sqlRezerv_dolocDATUM_KON: TDateTimeField;
    sqlRezerv_dolocPARTNER_ID: TFloatField;
    sqlRezerv_dolocTIP_PROSTORA: TFloatField;
    sqlRezerv_dolocTIP_GOST_ID: TFloatField;
    sqlRezerv_dolocKOLIKO_SOB: TFloatField;
    sqlRezerv_dolocKOLIKO_OSEB: TFloatField;
    sqlRezerv_dolocKORISTI_OSEB: TFloatField;
    sqlRezerv_dolocTIP_OBROK_P: TStringField;
    sqlRezerv_dolocTIP_OBROK_O: TStringField;
    sqlRezerv_dolocSTATUS: TStringField;
    sqlRezerv_dolocOPOMBA: TStringField;
    sqlRezerv_dolocIMESKUPINE: TStringField;
    sqlRezerv_dolocNAZIVTIPPROSTOR: TStringField;
    sqlRezerv_dolocSif_OsnStoritev: TIntegerField;
    sqlRezerv_dolocOsnovnaStoritev: TStringField;
    sqlRezerv_dolocFizicnaSoba: TStringField;
    dsRezerv_doloc: TDataSource;
    sqlRezerv_stor: TFDQuery;
    sqlRezerv_storVRSTA_STORITVE: TFloatField;
    sqlRezerv_storSTORITEV_ID: TFloatField;
    sqlRezerv_sobe: TFDQuery;
    sqlRezerv_sobePROSTOR_ID: TFloatField;
    Panel1: TPanel;
    btnNovi: TSpeedButton;
    Panel2: TPanel;
    btnRooming: TSpeedButton;
    Panel3: TPanel;
    Label7: TLabel;
    edtSearch: TEdit;
    rgOblika: TRadioGroup;
    Label8: TLabel;
    rgPrikaz: TRadioGroup;
    pnlKljuc: TPanel;
    btnKljuc: TSpeedButton;
    sqlRezerv_dolocKljuci: TIntegerField;
    pnlPrijavnica: TPanel;
    SpeedButton1: TSpeedButton;
    sqlRezerv_dolocSTATUS_GOSTA: TStringField;
    sqlRezerv_dolocOpisStatG: TStringField;
    sqlRezerv_dolocSTATUS_R: TStringField;
    sqlRezerv_dolocStat_Rez2: TStringField;
    sqlRezerv_dolocSteviloOseb: TStringField;
    sqlRezerv_dolocKOLIKO_OTROK: TFloatField;
    sqlRezerv_dolocGOST_ID: TFloatField;
    sqlRezerv_dolocJeCRM: TIntegerField;
    SpeedButton5: TSpeedButton;
    SpeedButton2: TSpeedButton;
    sqlRezerv_dolocOSEBA_ID: TFloatField;
    sqlRezerv_dolocAKONTACIJA: TFloatField;
    Panel4: TPanel;
    btnSpreminjanjeR: TSpeedButton;
    btnSpreminjanjeDolocila: TSpeedButton;
    sql_osn: TFDQuery;
    sqlRezerv_dolocPROSTOR_ID: TFloatField;
    sqlRezerv_dolocNAZIV_STORITEV: TStringField;
    sqlRezerv_dolocCNT: TFloatField;
    sql_osnK: TFDQuery;
    sqlRezerv_dolocSTATUS_PROSTOR: TFloatField;
    sqlRezerv_dolocStatusSoba: TIntegerField;
    Panel5: TPanel;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure rgOblikaExit(Sender: TObject);
    procedure sqlRezerv_dolocCalcFields(DataSet: TDataSet);
    procedure btnNoviClick(Sender: TObject);
    procedure btnRoomingClick(Sender: TObject);
    procedure grdRezervacKeyPress(Sender: TObject; var Key: Char);
    procedure grdRezervacKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdRezervacDblClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnKljucClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton5Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure grdRezervacDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure btnSpreminjanjeRClick(Sender: TObject);
    procedure btnSpreminjanjeDolocilaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    ObracunskiDanes,DatumOd,DatumDo : TDateTime;
    procedure NovaPrijava;
    procedure RoomingLista;
    procedure PrijavaAliRoomingLista;
  public
    { Public declarations }
    procedure ObdelajSeznamRezervacij;
  end;

var
  frmSeznamRez: TfrmSeznamRez;

implementation

uses
  AppGlob, Globals, UnitListeREC, DataSQL, Global_params, UnitKonvertSQL, 
  DialogPrijave, DataPrijava, FormRooming, FormPripravaKartPrij, 
  FormDodajPripravaKartPrij, FormQR_Obrazec_Morje, UnitPrevod, 
  FormQR_Obrazec_Sava, FormOpombeCrmGost, Rezervacije, RecpGlob,
  FormRooming_Key, StrFunc, FormStylesRcp;

{$R *.DFM}

procedure TfrmSeznamRez.ObdelajSeznamRezervacij;
begin
  EditObrat.Text := TekociNazivObrata;

  ObracunskiDanes:=Trunc(DatumZadnjegaObracuna(Tekociobrat));

  DatumOd := ObracunskiDanes;
  DatumDo := Date;
  EditDatumOd.Text := DateToStr(DatumOd);
  EditDatumDo.Text := DateToStr(DatumDo);
  if TekociObrat=2 then
    rgOblika.ItemIndex := 3
  else
    rgOblika.ItemIndex := 0;
  rgPrikaz.ItemIndex := 0;

  if (not PisiMetra_prm) AND (not PisiVCVision_prm) AND (not PisiSALTO_prm) AND (not PisiRFID_prm) AND (not PisiInhova_prm) AND (not PisiDataPan_prm) AND (not PisiProTrade_prm) AND (not PisiKonica_prm) AND (not PisiOrbitaLock_prm) then begin
    grdRezervac.Columns.Items[13].Visible := false;
  end;

  SpeedButton5.Visible := SAVA_Tocka_prm;
  SpeedButton2.Visible := SAVA_Tocka_prm;

  PostaviPregled(Self);

   if not btnCancel.Enabled then
     Show
   else
     ShowModal;
end;

procedure TfrmSeznamRez.PostaviPregled(Sender: TObject);
var
  Stavek : string;
  I,G,O : integer;
begin
  sqlRezerv_doloc.Close;
  sqlRezerv_doloc.SQL.Clear;

{  if rgOblika.ItemIndex = 0 then
    Stavek := 'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID, ' +
                     'REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON, ' +
                     'REZERV_DOLOCILA.PARTNER_ID,REZERV_DOLOCILA.TIP_PROSTORA,REZERV_DOLOCILA.TIP_GOST_ID, ' +
                     'PARTNER.NAZIV as ImeSkupine,TIP_PROSTOR.NAZIV as NazivTipProstor, ' +
                     'REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB, ' +
                     'nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_1,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0) as KOLIKO_OTROK, '+
                     'REZERV_DOLOCILA.TIP_OBROK_P,REZERV_DOLOCILA.TIP_OBROK_O,REZERVACIJA.STATUS as STATUS_R,REZERV_DOLOCILA.STATUS, ' +
                     'REZERV_DOLOCILA.OPOMBA,REZERV_DOLOCILA.STATUS_GOSTA, REZERV_DOLOCILA.GOST_ID, REZERVACIJA.OSEBA_ID, REZERV_DOLOCILA.AKONTACIJA ' +
              'from REZERV_DOLOCILA,REZERVACIJA,PARTNER,TIP_PROSTOR ' +
              'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND '+
                    'REZERVACIJA.STATUS not in (''W'',''X'') AND '+
                    'REZERV_DOLOCILA.PARTNER_ID = PARTNER.PARTNER_ID(+) AND ' +
                    'TIP_PROSTOR.VRSTA_PROSTORA = 0 AND ' +
                    'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID(+) AND ' +
                    'REZERV_DOLOCILA.DATUM_ZAC >= :OdDatuma AND ' +
                    'REZERV_DOLOCILA.DATUM_ZAC <= :DoDatuma AND ' +
                    'REZERV_DOLOCILA.OBRAT_ID = :Obrat '

  else if rgOblika.ItemIndex = 1 then
    Stavek := 'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID, ' +
                     'REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON, ' +
                     'REZERV_DOLOCILA.PARTNER_ID,REZERV_DOLOCILA.TIP_PROSTORA,REZERV_DOLOCILA.TIP_GOST_ID, ' +
                     'PARTNER.NAZIV as ImeSkupine,TIP_PROSTOR.NAZIV as NazivTipProstor, ' +
                     'REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB, ' +
                     'nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_1,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0) as KOLIKO_OTROK, '+
                     'REZERV_DOLOCILA.TIP_OBROK_P,REZERV_DOLOCILA.TIP_OBROK_O,REZERVACIJA.STATUS as STATUS_R,REZERV_DOLOCILA.STATUS, ' +
                     'REZERV_DOLOCILA.OPOMBA,REZERV_DOLOCILA.STATUS_GOSTA, REZERV_DOLOCILA.GOST_ID, REZERVACIJA.OSEBA_ID, REZERV_DOLOCILA.AKONTACIJA ' +
              'from REZERV_DOLOCILA,REZERVACIJA,PARTNER,TIP_PROSTOR ' +
              'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND '+
                    'REZERVACIJA.STATUS not in (''W'',''X'') AND '+
                    'REZERV_DOLOCILA.PARTNER_ID = PARTNER.PARTNER_ID(+) AND ' +
                    'TIP_PROSTOR.VRSTA_PROSTORA = 0 AND ' +
                    'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID(+) AND ' +
                    'REZERV_DOLOCILA.DATUM_ZAC >= :OdDatuma AND ' +
                    'REZERV_DOLOCILA.DATUM_ZAC <= :DoDatuma AND ' +
                    'REZERV_DOLOCILA.OBRAT_ID = :Obrat '

  else if rgOblika.ItemIndex = 2 then
    Stavek := 'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID, ' +
                     'REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON, ' +
                     'REZERV_DOLOCILA.PARTNER_ID,REZERV_DOLOCILA.TIP_PROSTORA,REZERV_DOLOCILA.TIP_GOST_ID, ' +
                     'PARTNER.NAZIV as ImeSkupine,TIP_PROSTOR.NAZIV as NazivTipProstor, ' +
                     'REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB, ' +
                     'nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_1,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0) as KOLIKO_OTROK, '+
                     'REZERV_DOLOCILA.TIP_OBROK_P,REZERV_DOLOCILA.TIP_OBROK_O,REZERVACIJA.STATUS as STATUS_R,REZERV_DOLOCILA.STATUS, ' +
                     'REZERV_DOLOCILA.OPOMBA,REZERV_DOLOCILA.STATUS_GOSTA, REZERV_DOLOCILA.GOST_ID, REZERVACIJA.OSEBA_ID, REZERV_DOLOCILA.AKONTACIJA ' +
              'from REZERV_DOLOCILA,REZERVACIJA,PARTNER,TIP_PROSTOR ' +
              'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND '+
                    'REZERVACIJA.STATUS not in (''W'',''X'') AND '+
                    'REZERV_DOLOCILA.PARTNER_ID = PARTNER.PARTNER_ID(+) AND ' +
                    'TIP_PROSTOR.VRSTA_PROSTORA = 0 AND ' +
                    'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID(+) AND ' +
                    'REZERV_DOLOCILA.DATUM_ZAC >= :OdDatuma AND ' +
                    'REZERV_DOLOCILA.DATUM_ZAC <= :DoDatuma AND ' +
                    'REZERV_DOLOCILA.OBRAT_ID = :Obrat '

  else
    Stavek := 'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID, ' +
                     'REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON, ' +
                     'REZERV_DOLOCILA.PARTNER_ID,REZERV_DOLOCILA.TIP_PROSTORA,REZERV_DOLOCILA.TIP_GOST_ID, ' +
                     'PARTNER.NAZIV as ImeSkupine,TIP_PROSTOR.NAZIV as NazivTipProstor, ' +
                     'REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB, ' +
                     'nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_1,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0) as KOLIKO_OTROK, '+
                     'REZERV_DOLOCILA.TIP_OBROK_P,REZERV_DOLOCILA.TIP_OBROK_O,REZERVACIJA.STATUS as STATUS_R,REZERV_DOLOCILA.STATUS, ' +
                     'REZERV_DOLOCILA.OPOMBA,REZERV_DOLOCILA.STATUS_GOSTA, REZERV_DOLOCILA.GOST_ID, REZERVACIJA.OSEBA_ID, REZERV_DOLOCILA.AKONTACIJA ' +
              'from REZERV_DOLOCILA,REZERVACIJA,PARTNER,TIP_PROSTOR ' +
              'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND '+
                    'REZERVACIJA.STATUS not in (''W'',''X'') AND '+
                    'REZERV_DOLOCILA.PARTNER_ID = PARTNER.PARTNER_ID(+) AND ' +
                    'TIP_PROSTOR.VRSTA_PROSTORA = 0 AND ' +
                    'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID(+) AND ' +
                    'REZERV_DOLOCILA.DATUM_ZAC >= :OdDatuma AND ' +
                    'REZERV_DOLOCILA.DATUM_ZAC <= :DoDatuma AND ' +
                    'REZERV_DOLOCILA.OBRAT_ID = :Obrat ';
 }

  if PisiMetra_prm OR PisiVCVision_prm OR PisiSALTO_prm OR PisiRFID_prm OR PisiInhova_prm OR PisiDataPan_prm OR PisiProTrade_prm OR PisiKonica_prm OR PisiOrbitaLock_prm then
    Stavek := Sql_osnK.SQL.Text
  else
    Stavek := Sql_osn.SQL.Text;

  if g_ModulOpombe then
    Stavek := Replace(Stavek, ':Opomba_replace', ' SUBSTR(GET_OPOMBE_D_TXT(REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID,2),1,120) as Opomba', False)
  else
    Stavek := Replace(Stavek, ':Opomba_replace', ' REZERV_DOLOCILA.OPOMBA', False);


  if rgPrikaz.ItemIndex = 0 then
    Stavek := Stavek + ' AND NVL(REZERV_DOLOCILA.STATUS,'+#39+' '+#39+') <> '+#39+'S'+#39+
                       ' AND REZERV_DOLOCILA.KOLIKO_OSEB > REZERV_DOLOCILA.KORISTI_OSEB ';

  if rgOblika.ItemIndex = 0 then
    Stavek := Stavek + ' order by REZERV_DOLOCILA.NAZIV_OSEBA'
  else if rgOblika.ItemIndex = 1 then
    Stavek := Stavek + ' order by PARTNER.NAZIV,REZERV_DOLOCILA.NAZIV_OSEBA'
  else if rgOblika.ItemIndex = 2 then
    Stavek := Stavek + ' order by REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.NAZIV_OSEBA'
  else
    Stavek := Stavek + ' order by REZERV_DOLOCILA.TIP_PROSTORA,REZERV_DOLOCILA.NAZIV_OSEBA';

  sqlRezerv_doloc.SQL.Add(KonvertSQL.Prevedi_SQL(Stavek));
  sqlRezerv_doloc.paramByName('Obrat').AsInteger := TekociObrat;
  sqlRezerv_doloc.paramByName('OdDatuma').AsDateTime := DatumOd;
  sqlRezerv_doloc.paramByName('DoDatuma').AsDateTime := DatumDo;
  sqlRezerv_doloc.Open;

  G:=5;  O:=12;
  for I:=0 to grdRezervac.Columns.Count-1 do begin
    if grdRezervac.Columns.Items[I].FieldName = 'OpisStatG' then
      G := I;
    if grdRezervac.Columns.Items[I].FieldName = 'SteviloOseb' then
      O := I;
  end;

  if (Recepcija_prm <> 'PALACE') AND (not SAVA_Tocka_prm)  AND (not RezStatusGosta_prm) then
    grdRezervac.Columns.Items[G].Visible := false;


  if (RezOtrok_prm OR RezOtrokPopust_prm) then
    grdRezervac.Columns.Items[O].Title.Caption := PrevedenTekst('Oseb(otrok)')
  else
    grdRezervac.Columns.Items[O].Title.Caption := PrevedenTekst('Št. oseb');

end;

procedure TfrmSeznamRez.EditDatumOdExit(Sender: TObject);
begin
  DatumOd := Int(StrToDate(EditDatumOd.Text));

//  if ((DatumOd = Date) OR (DatumOd = ObracunskiDanes)) AND (DatumDo = Date) then
  if ((DatumOd >= ObracunskiDanes) AND (DatumOd <= Date)) AND
     ((DatumDo >= ObracunskiDanes) AND (DatumDo <= Date)) then
    rgPrikaz.ItemIndex := 0
  else
    rgPrikaz.ItemIndex := 1;

  PostaviPregled(Self);
end;

procedure TfrmSeznamRez.EditDatumDoExit(Sender: TObject);
begin
  DatumDo := Int(StrToDate(EditDatumDo.Text));

//  if ((DatumOd = Date) OR (DatumOd = ObracunskiDanes)) AND (DatumDo = Date) then
  if ((DatumOd >= ObracunskiDanes) AND (DatumOd <= Date)) AND
     ((DatumDo >= ObracunskiDanes) AND (DatumDo <= Date)) then
    rgPrikaz.ItemIndex := 0
  else
    rgPrikaz.ItemIndex := 1;

  PostaviPregled(Self);
end;

procedure TfrmSeznamRez.rgOblikaExit(Sender: TObject);
begin
  PostaviPregled(Self);
end;

procedure TfrmSeznamRez.sqlRezerv_dolocCalcFields(DataSet: TDataSet);
begin
  sqlRezerv_doloc['Stat_Rez'] := dmRecpGlob.OpisStatusRezervacije(1,sqlRezerv_dolocSTATUS_R.AsString);

  if ((Recepcija_prm = 'PALACE') OR SAVA_Tocka_prm OR RezStatusGosta_prm) AND
     (sqlRezerv_dolocSTATUS_GOSTA.AsString<>'') AND (sqlRezerv_dolocSTATUS_GOSTA.AsInteger > 1) then begin
    sqlRezerv_doloc['OpisStatG'] := NazivStatusGosta(sqlRezerv_dolocSTATUS_GOSTA.AsInteger);
  end;

  if (sqlRezerv_dolocGOST_ID.Value <> 0) AND (SAVA_Tocka_prm OR (Recepcija_prm = 'KRKA_ZDR') OR (Recepcija_prm = 'LARIX')) then begin
    dmsql.query('SELECT SPOROCILA, CRM, NIVO_CLANSTVA, WRM, TIP_STALNOSTI_ID FROM GOST WHERE GOST_ID='+FloatToStr(sqlRezerv_dolocGOST_ID.Value),'dbRecepc');
    if (not dmSQL.Prazno) then begin
      if (dmSQL.SQL.FieldByName('CRM').AsInteger=1) then begin
        sqlRezerv_doloc['JeCRM'] := 1;
        sqlRezerv_doloc['OpisStatG'] := {'CRM '+} NazivCRM_razreda(dmSQL.SQL.FieldByName('NIVO_CLANSTVA').AsInteger) + ' ' +
                                              sqlRezerv_dolocOpisStatG.AsString;
      end;

      if (Recepcija_prm = 'KRKA_ZDR') AND (dmSQL.SQL.FieldByName('TIP_STALNOSTI_ID').AsInteger>=1) then begin
        sqlRezerv_doloc['OpisStatG'] := Trim(NazivTipStalnosti(dmSQL.SQL.FieldByName('TIP_STALNOSTI_ID').AsInteger) + ' ' +
                                             sqlRezerv_dolocOpisStatG.AsString);
      end;

      if (Recepcija_prm = 'LARIX') AND (dmSQL.SQL.FieldByName('WRM').AsString='D') then begin
        sqlRezerv_doloc['JeCRM'] := 1;
        sqlRezerv_doloc['OpisStatG'] := 'WRM '+ sqlRezerv_dolocOpisStatG.AsString;
      end;
    end;
  end;


  sqlRezerv_dolocSteviloOseb.AsString := IntToStr(sqlRezerv_dolocKOLIKO_OSEB.AsInteger);
  if (sqlRezerv_dolocKOLIKO_OTROK.AsInteger <> 0) AND (RezOtrok_prm OR RezOtrokPopust_prm) then
    sqlRezerv_dolocSteviloOseb.AsString := sqlRezerv_dolocSteviloOseb.AsString +
                                           ' (' +IntToStr(sqlRezerv_dolocKOLIKO_OTROK.AsInteger)+')';


  { dolocitev osnovne storitve }
  sqlRezerv_doloc['OsnovnaStoritev'] := sqlRezerv_dolocNAZIV_STORITEV.AsString;

 { sqlRezerv_stor.Close;
  sqlRezerv_stor.paramByName('Rezervacija').AsInteger:= sqlRezerv_doloc['REZERVACIJA_ID'];
  sqlRezerv_stor.paramByName('Dolocilo').AsInteger:= sqlRezerv_doloc['DOLOCILO_ID'];
  sqlRezerv_stor.paramByName('VrstaStor').AsInteger:= 3;
  sqlRezerv_stor.Open;

  if not sqlRezerv_stor.EOF then begin
    sqlRezerv_doloc['Sif_OsnStoritev'] := sqlRezerv_stor['STORITEV_ID'];
    sqlRezerv_doloc['OsnovnaStoritev'] := NazivStoritve(sqlRezerv_storVRSTA_STORITVE.AsInteger,
                                                        sqlRezerv_storSTORITEV_ID.AsInteger);
  end
  else begin
    sqlRezerv_doloc['Sif_OsnStoritev'] := 0;
    sqlRezerv_doloc['OsnovnaStoritev'] := '';
  end;
  sqlRezerv_stor.Close; }

  { dolocitev fiziène sobe }
  sqlRezerv_doloc['FizicnaSoba'] := sqlRezerv_dolocPROSTOR_ID.AsString;
  if sqlRezerv_dolocPROSTOR_ID.AsInteger <> 0 then
    sqlRezerv_doloc['StatusSoba'] := sqlRezerv_dolocSTATUS_PROSTOR.AsInteger
  else
    sqlRezerv_doloc['StatusSoba'] := -1;


  {sqlRezerv_sobe.Close;
  sqlRezerv_sobe.paramByName('Rezervacija').AsInteger:= sqlRezerv_doloc['REZERVACIJA_ID'];
  sqlRezerv_sobe.paramByName('Dolocilo').AsInteger:= sqlRezerv_doloc['DOLOCILO_ID'];
  sqlRezerv_sobe.Open;

  if not sqlRezerv_sobe.EOF then
    sqlRezerv_doloc['FizicnaSoba'] := IntToStr(sqlRezerv_sobePROSTOR_ID.AsInteger)
  else
    sqlRezerv_doloc['FizicnaSoba'] := '';
  sqlRezerv_sobe.Close;}

  if PisiMetra_prm OR PisiVCVision_prm OR PisiSALTO_prm OR PisiRFID_prm OR PisiInhova_prm OR PisiDataPan_prm OR PisiProTrade_prm OR PisiKonica_prm OR PisiOrbitaLock_prm then begin
    sqlRezerv_dolocKljuci.AsInteger := sqlRezerv_dolocCNT.AsInteger;
  {  dmsql.query('select count(1) as CNT from KARTPRIJ '+
                'where TIP_KART<>''X''' +
                 ' and REZERVACIJA_ID='+IntToStr(sqlRezerv_dolocREZERVACIJA_ID.AsInteger) +
                 ' and DOLOCILO_ID='+IntToStr(sqlRezerv_dolocDOLOCILO_ID.AsInteger),'DBRECEPC');
    if (not dmsql.Prazno) then
      sqlRezerv_dolocKljuci.AsInteger := dmsql.sql.fieldbyname('CNT').AsInteger;}
  end;
end;

procedure TfrmSeznamRez.NovaPrijava;
begin
  IzbranaSoba:=-10000;
  IzbraniNazivGosta := '';

  IzbranaRez     := sqlRezerv_doloc['REZERVACIJA_ID'];
  IzbranaRez_dol := sqlRezerv_doloc['DOLOCILO_ID'];
  IzbranKart_ai:=0;
  IzbranGost_id:=0;
  if (sqlRezerv_dolocPARTNER_ID.asinteger=0) OR
     ((sqlRezerv_dolocPARTNER_ID.asinteger<>0) AND
      (sqlRezerv_dolocNAZIV_OSEBA.AsString<>sqlRezerv_dolocIMESKUPINE.AsString)) then
    IzbraniNazivGosta := sqlRezerv_dolocNAZIV_OSEBA.AsString;

  dlgPrijave.NovaPrijava:=True;

  if DanasnjiObracunOK(TekociObrat) then
    if DlgPrijave.dodajanje then begin
      sqlRezerv_doloc.Close;
      sqlRezerv_doloc.Open;
      sqlRezerv_doloc.Locate('REZERVACIJA_ID;DOLOCILO_ID',vararrayof([IzbranaRez,IzbranaRez_dol]),[]);
    end;
end;


procedure TfrmSeznamRez.btnNoviClick(Sender: TObject);
begin
  NovaPrijava;
end;

procedure TfrmSeznamRez.RoomingLista;
begin
  try
    if frmRooming = nil then begin
       frmRooming:=TfrmRooming.create(self);
       Prevedi_formo(11, frmRooming);
    end;

    frmRooming.ShowModal;

    IzbranaRez     := sqlRezerv_dolocREZERVACIJA_ID.AsInteger;
    IzbranaRez_dol := sqlRezerv_dolocDOLOCILO_ID.AsInteger;
    sqlRezerv_doloc.Close;
    sqlRezerv_doloc.Open;
    sqlRezerv_doloc.Locate('REZERVACIJA_ID;DOLOCILO_ID',vararrayof([IzbranaRez,IzbranaRez_dol]),[]);

  finally
    frmRooming.Free;
    frmRooming:=Nil;
  end;
end;

procedure TfrmSeznamRez.btnRoomingClick(Sender: TObject);
begin
  if Rezerv_gosti_prm then
    frmRooming_Key.ObdelajRooming_key
  else
    RoomingLista;
end;

procedure TfrmSeznamRez.btnSpreminjanjeDolocilaClick(Sender: TObject);
begin
  JeIzPlahte := false;
  Rezervacije.VsebinaRez_Dolocila(sqlRezerv_dolocREZERVACIJA_ID.AsInteger,sqlRezerv_dolocDOLOCILO_ID.AsInteger);
end;

procedure TfrmSeznamRez.btnSpreminjanjeRClick(Sender: TObject);
begin
  JeIzPlahte := false;
  Rezervacije.VsebinaRezervacije(sqlRezerv_dolocREZERVACIJA_ID.AsInteger);
end;

procedure TfrmSeznamRez.PrijavaAliRoomingLista;
begin
  if not (sqlRezerv_doloc.EOF AND sqlRezerv_doloc.BOF) then
    if (sqlRezerv_dolocFizicnaSoba.AsString = '') OR
       (SteviloRezerviranihSob(sqlRezerv_dolocREZERVACIJA_ID.AsInteger,sqlRezerv_dolocDOLOCILO_ID.AsInteger)=1) then
      NovaPrijava
    else
      RoomingLista;
end;

procedure TfrmSeznamRez.grdRezervacKeyPress(Sender: TObject;
  var Key: Char);

  function SearchSQL(Niz:string):Boolean;
  begin
    Result := True;
    if Niz='' then Exit;

    if IsNumber(Niz) then
      {Result := }sqlRezerv_doloc.Locate('REZERVACIJA_ID',StrToInt(Niz),[])
    else
      Result := sqlRezerv_doloc.Locate('NAZIV_OSEBA',Niz,[loPartialKey]);

  end;

begin
//  if Key in [' '..#126,'Š','š','Ž','ž','È','è','Æ','æ','Ð','ð','ä','Ä','ö','Ö','ü','Ü'] then begin
  if Key <> #8 then begin
    edtSearch.Text := edtSearch.Text+Key;
    edtSearch.SelStart := Length(edtSearch.Text)+1;
    if not SearchSQL(edtSearch.Text) then
      edtSearch.Text := '';
    Key := #0;
  end
  else if Key = #8 then begin { Backspace }
    if edtSearch.Text<>'' then begin
      edtSearch.Text := '';
      Key := #0;
    end;
  end;
end;

procedure TfrmSeznamRez.grdRezervacKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
    PrijavaAliRoomingLista

  else if Shift = [ssAlt] then
    if Key = Ord('P') then begin
      Shift := [];
      Key := 0;
      NovaPrijava;
    end
    else if Key = Ord('R') then begin
      Key := 0;
      RoomingLista;
    end;
end;

procedure TfrmSeznamRez.grdRezervacDblClick(Sender: TObject);
begin
  PrijavaAliRoomingLista;
end;

procedure TfrmSeznamRez.FormCreate(Sender: TObject);
begin
  if PisiMetra_prm OR PisiVCVision_prm OR PisiSALTO_prm OR PisiRFID_prm OR PisiInhova_prm OR PisiDataPan_prm OR PisiProTrade_prm OR PisiOrbitaLock_prm OR
     PisiOnity_prm OR PisiGantner_prm OR PisiKonica_prm then
    pnlKljuc.Visible := true
  else
    pnlKljuc.Visible := false;

  if PrintObrazec_prm then
    pnlPrijavnica.Visible := true
  else
    pnlPrijavnica.Visible := false;

  if Recepcija_prm='HIT' then
    grdRezervac.Columns.Items[4].Width := 272;
end;

procedure TfrmSeznamRez.btnKljucClick(Sender: TObject);
begin
  try
    if frmPripravaKartPrij = nil then begin
       frmPripravaKartPrij:=TfrmPripravaKartPrij.create(self);
       Prevedi_formo(11, frmPripravaKartPrij);
    end;
    if frmDodajPripravo = nil then begin
       frmDodajPripravo:=TfrmDodajPripravo.create(self);
       Prevedi_formo(11, frmDodajPripravo);
    end;

    frmPripravaKartPrij.ObdelajPredpripravoPrijave(sqlRezerv_dolocNAZIV_OSEBA.AsString,
                                                   sqlRezerv_dolocREZERVACIJA_ID.AsInteger,
                                                   sqlRezerv_dolocDOLOCILO_ID.AsInteger,
                                                   sqlRezerv_dolocPARTNER_ID.AsInteger,
                                                   sqlRezerv_dolocTIP_PROSTORA.AsInteger, 0,
                                                   sqlRezerv_dolocDATUM_ZAC.AsDateTime,
                                                   sqlRezerv_dolocDATUM_KON.AsDateTime);

    IzbranaRez     := sqlRezerv_dolocREZERVACIJA_ID.AsInteger;
    IzbranaRez_dol := sqlRezerv_dolocDOLOCILO_ID.AsInteger;
    sqlRezerv_doloc.Close;
    sqlRezerv_doloc.Open;
    sqlRezerv_doloc.Locate('REZERVACIJA_ID;DOLOCILO_ID',vararrayof([IzbranaRez,IzbranaRez_dol]),[]);
  finally
    frmPripravaKartPrij.Free;
    frmPripravaKartPrij:=Nil;
    frmDodajPripravo.Free;
    frmDodajPripravo:=Nil;
  end;
end;

procedure TfrmSeznamRez.FormShow(Sender: TObject);
begin
  grdRezervac.setfocus;

end;

procedure TfrmSeznamRez.SpeedButton1Click(Sender: TObject);
begin
  dmsql.query('select REZERV_DOLOCILA.GOST_ID, REZERVACIJA.NAS_ULICA, REZERVACIJA.POSTA_ID, REZERVACIJA.NAS_POSTA, '+
                     'REZERVACIJA.TEL, REZERVACIJA.EMAIL, REZERVACIJA.SPOL, REZERV_DOLOCILA.DRZAVA_ID, DRZAVA.NAZIV, REZERVACIJA.PARTNER_ID '+
               ' from REZERVACIJA,REZERV_DOLOCILA,DRZAVA '+
              ' where REZERV_DOLOCILA.DRZAVA_ID=DRZAVA.DRZAVA_ID '+
                ' and REZERV_DOLOCILA.REZERVACIJA_ID=REZERVACIJA.REZERVACIJA_ID '+
                ' and REZERV_DOLOCILA.REZERVACIJA_ID='+IntToStr(sqlRezerv_dolocREZERVACIJA_ID.AsInteger) +
                ' and REZERV_DOLOCILA.DOLOCILO_ID='+IntToStr(sqlRezerv_dolocDOLOCILO_ID.AsInteger),'DBRECEPC');
  if (not dmsql.Prazno) then begin

    if Recepcija_prm = 'BLED_GHT' then begin
      try
        if QR_Obrazec_Sava = nil then begin
          QR_Obrazec_Sava:=TQR_Obrazec_Sava.create(self);
          KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Obrazec_Sava');
          Prevedi_formo(18, QR_Obrazec_Sava);
        end;

        if dmsql.sql.fieldbyname('GOST_ID').AsFloat <> 0 then

          TiskajObrazec_Sava(dmsql.sql.fieldbyname('GOST_ID').AsFloat,0,0,0,
                              DateToStr(sqlRezerv_dolocDATUM_ZAC.value),
                              DateToStr(sqlRezerv_dolocDATUM_KON.value),
                              '','','','','','','','','')
        else if dmsql.sql.fieldbyname('PARTNER_ID').AsInteger = 0 then
          TiskajObrazec_Sava(0,
                              dmsql.sql.fieldbyname('DRZAVA_ID').AsInteger, 0,0,
                              DateToStr(sqlRezerv_dolocDATUM_ZAC.value),
                              DateToStr(sqlRezerv_dolocDATUM_KON.value),
                              sqlRezerv_dolocNAZIV_OSEBA.AsString,
                              dmsql.sql.fieldbyname('NAS_ULICA').AsString,
                              dmsql.sql.fieldbyname('POSTA_ID').AsString,
                              dmsql.sql.fieldbyname('NAS_POSTA').AsString,
                              dmsql.sql.fieldbyname('NAZIV').AsString,
                              dmsql.sql.fieldbyname('TEL').AsString,
                              dmsql.sql.fieldbyname('EMAIL').AsString,
                              dmsql.sql.fieldbyname('SPOL').AsString,
                              '')
        else
          TiskajObrazec_Sava(0,
                              dmsql.sql.fieldbyname('DRZAVA_ID').AsInteger, 0,0,
                              DateToStr(sqlRezerv_dolocDATUM_ZAC.value),
                              DateToStr(sqlRezerv_dolocDATUM_KON.value),
                              sqlRezerv_dolocNAZIV_OSEBA.AsString,
                              '',
                              '',
                              '',
                              dmsql.sql.fieldbyname('NAZIV').AsString,
                              '',
                              '',
                              '',
                              '');

      finally
        QR_Obrazec_Sava.Free;
        QR_Obrazec_Sava:=Nil;
      end;
    end
    else begin
      try
        if QR_Obrazec_Morje = nil then begin
          QR_Obrazec_Morje:=TQR_Obrazec_Morje.create(self);
          KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Obrazec_Morje');
          Prevedi_formo(18, QR_Obrazec_Morje);
        end;

        if dmsql.sql.fieldbyname('GOST_ID').AsFloat <> 0 then

          TiskajObrazec_Morje(dmsql.sql.fieldbyname('GOST_ID').AsFloat,
                              dmsql.sql.fieldbyname('DRZAVA_ID').AsInteger,
                              DateToStr(sqlRezerv_dolocDATUM_ZAC.value),
                              DateToStr(sqlRezerv_dolocDATUM_KON.value),
                              '','','','','','','','','')
        else if dmsql.sql.fieldbyname('PARTNER_ID').AsInteger = 0 then
          TiskajObrazec_Morje(0,
                              dmsql.sql.fieldbyname('DRZAVA_ID').AsInteger,
                              DateToStr(sqlRezerv_dolocDATUM_ZAC.value),
                              DateToStr(sqlRezerv_dolocDATUM_KON.value),
                              sqlRezerv_dolocNAZIV_OSEBA.AsString,
                              dmsql.sql.fieldbyname('NAS_ULICA').AsString,
                              dmsql.sql.fieldbyname('POSTA_ID').AsString,
                              dmsql.sql.fieldbyname('NAS_POSTA').AsString,
                              dmsql.sql.fieldbyname('NAZIV').AsString,
                              dmsql.sql.fieldbyname('TEL').AsString,
                              dmsql.sql.fieldbyname('EMAIL').AsString,
                              dmsql.sql.fieldbyname('SPOL').AsString,
                              '')
        else
          TiskajObrazec_Morje(0,
                              dmsql.sql.fieldbyname('DRZAVA_ID').AsInteger,
                              DateToStr(sqlRezerv_dolocDATUM_ZAC.value),
                              DateToStr(sqlRezerv_dolocDATUM_KON.value),
                              sqlRezerv_dolocNAZIV_OSEBA.AsString,
                              '',
                              '',
                              '',
                              dmsql.sql.fieldbyname('NAZIV').AsString,
                              '',
                              '',
                              '',
                              '');

      finally
        QR_Obrazec_Morje.Free;
        QR_Obrazec_Morje:=Nil;
      end;
    end;
  end;
end;

procedure TfrmSeznamRez.SpeedButton5Click(Sender: TObject);
begin
  if SAVA_Tocka_prm AND (sqlRezerv_dolocJeCRM.AsInteger=1) then
    try
      if frmOpombeCRMGost = nil then begin
         frmOpombeCRMGost:=TfrmOpombeCRMGost.create(self);
         Prevedi_formo(11, frmOpombeCRMGost);
      end;

      frmOpombeCRMGost.PrikaziOpombeCRMGosta(sqlRezerv_dolocGOST_ID.AsFloat, 1);
    finally
      frmOpombeCRMGost.Free;
      frmOpombeCRMGost:=Nil;
    end;
end;

procedure TfrmSeznamRez.SpeedButton2Click(Sender: TObject);
begin
  Odpri_PZ_prijavnico(sqlRezerv_dolocGOST_ID.AsFloat);
end;

procedure TfrmSeznamRez.grdRezervacDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if (SAVA_Tocka_prm OR (Recepcija_prm = 'LARIX')) AND (sqlRezerv_dolocJeCRM.AsInteger=1) then
    with Sender as TDBGrid do begin
   //   Canvas.Brush.Color:= clRed;
      if (State <> [gdSelected]) AND (State <> [gdSelected,gdFocused]) then
        Canvas.Font.Color:= clGreen;
  //    Canvas.Font.Color:= clBlue;
      Canvas.Font.Style := [fsBold];
      DefaultDrawColumnCell(Rect,DataCol,Column,State);
    end;

  if Pos('VIP',UpperCase(sqlRezerv_dolocOpisStatG.AsString)) <> 0 then
    with Sender as TDBGrid do begin
   //   Canvas.Brush.Color:= clRed;
      if (State <> [gdSelected]) AND (State <> [gdSelected,gdFocused]) then
        Canvas.Font.Color:= clGreen;
  //    Canvas.Font.Color:= clBlue;
      Canvas.Font.Style := [fsBold,fsItalic];
      DefaultDrawColumnCell(Rect,DataCol,Column,State);
    end;

  if (Recepcija_prm='HIT') and (sqlRezerv_dolocOSEBA_ID.AsInteger = 9998) and
     (sqlRezerv_dolocOPOMBA.AsString<>'') and (sqlRezerv_dolocAKONTACIJA.AsInteger<>1) then
    with Sender as TDBGrid do begin
   //   Canvas.Brush.Color:= clRed;
      if (State <> [gdSelected]) AND (State <> [gdSelected,gdFocused]) then
        Canvas.Font.Color:= clGreen;
  //    Canvas.Font.Color:= clBlue;
      Canvas.Font.Style := [fsBold];
      DefaultDrawColumnCell(Rect,DataCol,Column,State);
    end;

  if (sqlRezerv_doloc['StatusSoba'] <> null) AND (sqlRezerv_dolocStatusSoba.AsInteger > -1) AND
     (Column.FieldName='FizicnaSoba') then begin
    with Sender as TDBGrid do begin
      case sqlRezerv_dolocStatusSoba.AsInteger of
        0 : Canvas.Brush.Color:= clLime;
        1 : Canvas.Brush.Color:= clRed;
        2 : Canvas.Brush.Color:= clYellow;
        3 : Canvas.Brush.Color:= clGray;
      end;
      Canvas.Font.Color:= clBlack;
      DefaultDrawColumnCell(Rect,DataCol,Column,State);
    end;
  end;

end;

end.


