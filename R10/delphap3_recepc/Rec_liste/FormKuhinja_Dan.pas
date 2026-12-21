unit FormKuhinja_Dan;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Buttons, Mask, ExtCtrls, Grids, DBGrids, ComCtrls, Db, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  cxDataControllerConditionalFormattingRulesManagerDialog, cxDBData,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, dxDateRanges, dxScrollbarAnnotations;

type
  TfrmKuhinjaDan = class(TForm)
    StatusBar1: TStatusBar;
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
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    sqlKuhinja: TFDQuery;
    dsKuhinja: TDataSource;
    sqlKuhinjaOBRAT_ID: TFloatField;
    sqlKuhinjaOBRAT: TStringField;
    sqlKuhinjaPRIJAVA_ID: TFloatField;
    sqlKuhinjaPROSTOR_ID: TFloatField;
    sqlKuhinjaIMEGOSTA: TStringField;
    sqlKuhinjaDATUMPRIH: TDateTimeField;
    sqlKuhinjaDATUMODH: TDateTimeField;
    sqlKuhinjaDAT_ROJSTVA: TDateTimeField;
    sqlKuhinjaDRZAVA: TStringField;
    sqlKuhinjaSTATUS_G: TStringField;
    sqlKuhinjaSKUPINA: TStringField;
    sqlKuhinjaTIP_OBROK_P: TStringField;
    sqlKuhinjaTIP_OBROK_O: TStringField;
    sqlKuhinjaZ: TFloatField;
    sqlKuhinjaK: TFloatField;
    sqlKuhinjaV: TFloatField;
    sqlKuhinjaKUHINJA_ID: TFloatField;
    sqlKuhinjaKUHINJA_ID_K: TFloatField;
    sqlKuhinjaKUHINJA_ID_V: TFloatField;
    sqlKuhinjaOBRAT_Z: TStringField;
    sqlKuhinjaOBRAT_K: TStringField;
    sqlKuhinjaOBRAT_V: TStringField;
    sqlKuhinjaTIP_PROSTOR_ID: TFloatField;
    sqlKuhinjaRojstniDan: TStringField;
    sqlKuhinjaOtrok: TStringField;
    Label1: TLabel;
    cbRestavracija: TComboBox;
    sqlKuhinja_osn: TFDQuery;
    sqlK_osn_old: TFDQuery;
    sqlKuhinjaTIP_OBROKA_Z: TStringField;
    sqlKuhinjaTIP_OBROKA_K: TStringField;
    sqlKuhinjaTIP_OBROKA_V: TStringField;
    sqlKuhinjaURA_Z: TStringField;
    sqlKuhinjaURA_K: TStringField;
    sqlKuhinjaURA_V: TStringField;
    cxGrid1DBTableView1OBRAT_ID: TcxGridDBColumn;
    cxGrid1DBTableView1OBRAT: TcxGridDBColumn;
    cxGrid1DBTableView1PRIJAVA_ID: TcxGridDBColumn;
    cxGrid1DBTableView1PROSTOR_ID: TcxGridDBColumn;
    cxGrid1DBTableView1IMEGOSTA: TcxGridDBColumn;
    cxGrid1DBTableView1STATUS_G: TcxGridDBColumn;
    cxGrid1DBTableView1DRZAVA: TcxGridDBColumn;
    cxGrid1DBTableView1SKUPINA: TcxGridDBColumn;
    cxGrid1DBTableView1DATUMPRIH: TcxGridDBColumn;
    cxGrid1DBTableView1DATUMODH: TcxGridDBColumn;
    cxGrid1DBTableView1DAT_ROJSTVA: TcxGridDBColumn;
    cxGrid1DBTableView1RojstniDan: TcxGridDBColumn;
    cxGrid1DBTableView1Otrok: TcxGridDBColumn;
    cxGrid1DBTableView1TIP_OBROK_P: TcxGridDBColumn;
    cxGrid1DBTableView1TIP_OBROK_O: TcxGridDBColumn;
    cxGrid1DBTableView1Z: TcxGridDBColumn;
    cxGrid1DBTableView1URA_Z: TcxGridDBColumn;
    cxGrid1DBTableView1TIP_OBROKA_Z: TcxGridDBColumn;
    cxGrid1DBTableView1K: TcxGridDBColumn;
    cxGrid1DBTableView1URA_K: TcxGridDBColumn;
    cxGrid1DBTableView1TIP_OBROKA_K: TcxGridDBColumn;
    cxGrid1DBTableView1V: TcxGridDBColumn;
    cxGrid1DBTableView1URA_V: TcxGridDBColumn;
    cxGrid1DBTableView1TIP_OBROKA_V: TcxGridDBColumn;
    cxGrid1DBTableView1KUHINJA_ID: TcxGridDBColumn;
    cxGrid1DBTableView1OBRAT_Z: TcxGridDBColumn;
    cxGrid1DBTableView1KUHINJA_ID_K: TcxGridDBColumn;
    cxGrid1DBTableView1OBRAT_K: TcxGridDBColumn;
    cxGrid1DBTableView1KUHINJA_ID_V: TcxGridDBColumn;
    cxGrid1DBTableView1OBRAT_V: TcxGridDBColumn;
    cxGrid1DBTableView1TIP_PROSTOR_ID: TcxGridDBColumn;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel5: TPanel;
    sqlKuhOpombe: TFDQuery;
    sqlKuhOpombePROSTOR_ID: TFloatField;
    sqlKuhOpombeOPOMBA: TStringField;
    sqlKuhinja_osn_MsSQL: TFDQuery;
    sqlKuhinjaDIETAOPIS: TStringField;
    cxGrid1DBTableView1DIETAOPIS: TcxGridDBColumn;
    sqlKuhinja_osn_MsSQL_old: TFDQuery;
    sqlKuhPosebnosti: TFDQuery;
    sqlKuhPosebnostiID: TFloatField;
    sqlKuhPosebnostiOPIS: TStringField;
    sqlKuhPosebnostiTIP_OBROKA: TStringField;
    sqlKuhPosebnostiGOSTOV: TFloatField;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumExit(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure btnTiskajObrClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure cbKategorijaChange(Sender: TObject);
    procedure cbObratOdChange(Sender: TObject);
    procedure cbObratDoChange(Sender: TObject);
    procedure cbRestavracijaChange(Sender: TObject);
    procedure cxGrid1Enter(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure sqlKuhinjaCalcFields(DataSet: TDataSet);
    procedure cbRestavracijaExit(Sender: TObject);
  private
    { Private declarations }
    procedure Odpri_sqlKuhinja(ID : integer);
  public
    { Public declarations }
    IzbranaRest : integer;
    OdObrata, DoObrata : Integer;
    IzbranaKat : Integer;
    procedure ObdelajPorociloKuhinji;
  end;

var
  frmKuhinjaDan: TfrmKuhinjaDan;

implementation

uses
  DataListe, OdjavaGlob, FormQR_Kuhinja, FormQR_Kuhinja_obr, Global_params,
  UnitKonvertSQL, FormQR_Kuhinja_Dan_ZKV, FormQR_Kuhinja_DanPregled,
  UnitPrevod, FormQR_Kuhinja_Dan, UnitListeREC, Appglob, FormStylesRcp,
  FormQR_Kuhinja_dan_Stolpic;

{$R *.DFM}

procedure TfrmKuhinjaDan.ObdelajPorociloKuhinji;
var
  SM_Od,SM_Do : Integer;
begin
  with dmListe do begin
    KreirajSeznamRestavracij;
    with cbRestavracija do begin
      Items.Assign(SeznamRestavracij);
      if SeznamRestavracij.Count > 1 then
        cbRestavracija.ItemIndex := -1
      else
        cbRestavracija.ItemIndex := 0;
    end;
    IzbranaRest := dmListe.SifraRestavracijeIzPozicije(cbRestavracija.ItemIndex);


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

    if PodajSM_OD_DO(TekociObrat, SM_Od,SM_Do) then begin

      OdObrata := SM_Od;
      cbObratOd.ItemIndex := PozicijaObrata(OdObrata);
      DoObrata := SM_Do;
      cbObratDo.ItemIndex := PozicijaObrata(DoObrata);
    end;


    cbObratOd.Enabled := VecObratov_prm;
    if not cbObratOd.Enabled then
      cbObratOd.Style := csSimple;

    if VecObratov_prm {AND ObdelajOdDoObrat_prm} then
      Label2.Caption := PrevedenTekst('Od obrata');
    cbObratDo.Visible := VecObratov_prm {AND ObdelajOdDoObrat_prm};
    Label20.Visible := VecObratov_prm {AND ObdelajOdDoObrat_prm};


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

    BitBtn4.Visible := (Recepcija_prm = 'KRKA_ZDR') OR (Recepcija_prm = 'DELFIN');


    Label18.Visible := false;
    SkupFF.Visible := false;
    Label19.Visible := false;
    SkupD.Visible := false;

//    Label18.Visible := ObdelajFlambe_prm;
//    SkupFF.Visible := ObdelajFlambe_prm;
//    Label18.Caption := NazivFlambe_prm;
//
//    Label19.Visible := ObdelajDiete_prm;
//    SkupD.Visible := ObdelajDiete_prm;
//    Label19.Caption := NazivDiete_prm;

//    if ObdelajFlambe_prm then
//      grdKuhinja.Columns[12].Title.Caption := NazivFlambe_prm
//    else
//      grdKuhinja.Columns[12].Title.Caption := '';
//
//    if ObdelajDiete_prm then
//      grdKuhinja.Columns[13].Title.Caption := NazivDiete_prm
//    else
//      grdKuhinja.Columns[13].Title.Caption := '';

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

    ActiveControl := cbRestavracija;
//    PostaviPregled(Self);

//   if not btnCancel.Enabled then
//     Show
//   else
     ShowModal;

    tblPrijave_obr.Close;
    sqlKuhinja.Close;
  end;
end;

procedure TfrmKuhinjaDan.Odpri_sqlKuhinja(ID : integer);
var
  StavekKuh, StavekPosebnosti, StavekOpombe, Pogoji : string;
begin
  with dmListe do
    if true then begin //(ID=0) or ((ID<>0) AND (IzbranaRest <> 0)) then begin

      sqlKuhinja.Close;

//      if MsSql then
//        sqlKuhinja.SQL.Text := sqlKuhinja_osn_MsSQL.SQL.Text + ' select * from PROM '
//      else
//        sqlKuhinja.SQL.Text := sqlKuhinja_osn.SQL.Text;
//
//      if IzbranaRest <> 0 then begin
//        case ID of
//          1 :  sqlKuhinja.SQL.Text := sqlKuhinja.SQL.Text + ' where case when Z=0 then 0 else KUHINJA_ID end = '+IntToStr(IzbranaRest);
//          2 :  sqlKuhinja.SQL.Text := sqlKuhinja.SQL.Text + ' where case when K=0 then 0 else KUHINJA_ID_K end = '+IntToStr(IzbranaRest);
//          3 :  sqlKuhinja.SQL.Text := sqlKuhinja.SQL.Text + ' where case when V=0 then 0 else KUHINJA_ID_V end = '+IntToStr(IzbranaRest);
//          else sqlKuhinja.SQL.Text := sqlKuhinja.SQL.Text +
//                   ' where case when Z=0 then 0 else KUHINJA_ID end = '+IntToStr(IzbranaRest) +
//                      ' or case when K=0 then 0 else KUHINJA_ID_K end = '+IntToStr(IzbranaRest) +
//                      ' or case when V=0 then 0 else KUHINJA_ID_V end = '+IntToStr(IzbranaRest);
//
//        end;
//      end
//      else begin
//        case ID of
//          1 :  sqlKuhinja.SQL.Text := sqlKuhinja.SQL.Text + ' where case when Z=0 then 0 else KUHINJA_ID end <> 0 ';
//          2 :  sqlKuhinja.SQL.Text := sqlKuhinja.SQL.Text + ' where case when K=0 then 0 else KUHINJA_ID_K end <> 0 ';
//          3 :  sqlKuhinja.SQL.Text := sqlKuhinja.SQL.Text + ' where case when V=0 then 0 else KUHINJA_ID_V end <> 0 ';
//        end;
//      end;

      if IzbranaRest <> 0 then begin
        case ID of
          1 :  Pogoji := ' where case when Z=0 then 0 else KUHINJA_ID end = '+IntToStr(IzbranaRest);
          2 :  Pogoji := ' where case when K=0 then 0 else KUHINJA_ID_K end = '+IntToStr(IzbranaRest);
          3 :  Pogoji := ' where case when V=0 then 0 else KUHINJA_ID_V end = '+IntToStr(IzbranaRest);
          else Pogoji := ' where case when Z=0 then 0 else KUHINJA_ID end = '+IntToStr(IzbranaRest) +
                            ' or case when K=0 then 0 else KUHINJA_ID_K end = '+IntToStr(IzbranaRest) +
                            ' or case when V=0 then 0 else KUHINJA_ID_V end = '+IntToStr(IzbranaRest);

        end;
      end
      else begin
        case ID of
          1 :  Pogoji := ' where case when Z=0 then 0 else KUHINJA_ID end <> 0 ';
          2 :  Pogoji := ' where case when K=0 then 0 else KUHINJA_ID_K end <> 0 ';
          3 :  Pogoji := ' where case when V=0 then 0 else KUHINJA_ID_V end <> 0 ';
        end;
      end;

      if MsSql then begin
        sqlKuhinja.SQL.Text := sqlKuhinja_osn_MsSQL.SQL.Text + ' select * from PROM ' + Pogoji;

        StavekPosebnosti := sqlKuhinja_osn_MsSQL.SQL.Text +
                    'select 1.0 ID, ''PREGLED ZAJTRKOV'' Opis, '+
                           'coalesce(TIP_OBROKA_Z,''Zajtrki'') Tip_obroka, '+
                           'cast(sum(Z) as float) gostov '+
                    ' from PROM '+
                    Pogoji +
                    ' group by TIP_OBROKA_Z '+
                    'union all '+
                    'select 2.0 ID, ''PREGLED KOSIL'' Opis, '+
                           'coalesce(TIP_OBROKA_K,''Kosila'') Tip_obroka, '+
                           'cast(sum(K) as float) gostov '+
                    ' from PROM '+
                    Pogoji +
                    ' group by TIP_OBROKA_K '+
                    'union all '+
                    'select 3.0 ID, ''PREGLED VEÈERIJ'' Opis, '+
                           'coalesce(TIP_OBROKA_V,''Veèerje'') Tip_obroka, '+
                           'cast(sum(V) as float) gostov '+
                    ' from PROM '+
                    Pogoji +
                    ' group by TIP_OBROKA_V '+
                    'union all '+
                    'select 4.0 ID, ''PREGLED POSEBNOSTI OBROKOV'' Opis, '+
                           'coalesce(DietaOpis,''---'') Tip_obroka, '+
                           'cast(count(1) as float) gostov '+
                    ' from PROM '+
                    Pogoji +
                    ' group by DietaOpis '+
                    'order by ID ';

      end
      else begin
        sqlKuhinja.SQL.Text := sqlKuhinja_osn.SQL.Text + Pogoji;


//      if Recepcija_prm = 'DELFIN' then
//        sqlKuhinja.SQL.Text := sqlKuhinja.SQL.Text +
//                'union all '+
//                'select PROSTOR.OBRAT_ID, HOTEL.NAZIV as OBRAT, '+
//                '       null as PRIJAVA_ID, '+
//                '       PROSTOR.PROSTOR_ID, '+
//                '       null as ImeGosta, '+
//                '       null as DatumPrih, '+
//                '       null as DatumOdh, '+
//                '       null as DAT_ROJSTVA, '+
//                '       null as Drzava, '+
//                '       null as STATUS_G, '+
//                '       null as Skupina, '+
//                '       null as TIP_OBROK_P, null as TIP_OBROK_O, '+
//                '       null as Ura_Z, '+
//                '       null as Ura_K, '+
//                '       null as Ura_V, '+
//                '       null as Z, '+
//                '       null as K, '+
//                '       null as V, '+
//                '       null as  KUHINJA_ID, '+
//                '       null as KUHINJA_ID_K, '+
//                '       null as KUHINJA_ID_V, '+
//                '       null as OBRAT_Z, '+
//                '       null as OBRAT_K, '+
//                '       null as OBRAT_V, '+
//                '       null as TIP_OBROKA_Z, '+
//                '       null as TIP_OBROKA_K, '+
//                '       null as TIP_OBROKA_V, '+
//                '       null DietaOpis, '+
//                '       PROSTOR.TIP_PROSTOR_ID '+
//                'from PROSTOR '+
//                '     left outer join STR_MESTO HOTEL on HOTEL.STR_MESTO_ID = PROSTOR.OBRAT_ID '+
//                'where OBRAT_ID >= :OdObrat and '+
//                '      OBRAT_ID <= :DoObrat and '+
//                '      VRSTA_PROSTORA=0 and '+
//                '      not exists (select null from premestitev pr '+
//                '                    where pr.OBRAT_ID >= :OdObrat '+
//                '                      and pr.OBRAT_ID <= :DoObrat '+
//                '                      and pr.VRSTA_PROSTORA=0 '+
//                '                      and pr.VRSTA_STORITVE=3 '+
//                '                      and pr.PRIJAVLJEN <> ''S''' +
//                '                      and pr.DAT_KON = :Datum '+
//                '                      and pr.obrat_id = PROSTOR.OBRAT_ID '+
//                '                      and pr.PROSTOR_ID = PROSTOR.PROSTOR_ID) ';

        StavekKuh := sqlKuhinja.SQL.Text;
      end;

      case ID of
        1 :  sqlKuhinja.SQL.Text := sqlKuhinja.SQL.Text + ' order by KUHINJA_ID,OBRAT_ID,PROSTOR_ID,PRIJAVA_ID';
        2 :  sqlKuhinja.SQL.Text := sqlKuhinja.SQL.Text + ' order by KUHINJA_ID_K,OBRAT_ID,PROSTOR_ID,PRIJAVA_ID';
        3 :  sqlKuhinja.SQL.Text := sqlKuhinja.SQL.Text + ' order by KUHINJA_ID_V,OBRAT_ID,PROSTOR_ID,PRIJAVA_ID';
        else sqlKuhinja.SQL.Text := sqlKuhinja.SQL.Text +' order by OBRAT_ID,PROSTOR_ID,PRIJAVA_ID';
      end;

      sqlKuhinja.paramByName('OdObrat').AsInteger:=OdObrata;
      sqlKuhinja.paramByName('DoObrat').AsInteger:=DoObrata;
      sqlKuhinja.paramByName('Kat').AsInteger:=IzbranaKat;
      sqlKuhinja.paramByName('Datum').AsDateTime:=DatumDo;
      sqlKuhinja.Open;

      if g_ModulOpombe OR Kuhinja_opombe_prm {(Recepcija_prm='ADRIA')} then begin

        if MsSql then  // !!!!!!!!
          StavekOpombe := 'select 0.0 PROSTOR_ID, cast('' as char) as opomba '+
                          'where 1 = :OdObrat and 1 = :DoObrat and 1 = :Kat and 1 = :Datum '

        else if g_ModulOpombe then
          StavekOpombe :=
          'select distinct '+
                 'pk.PROSTOR_ID, '+
                 'to_char(o.opomba) as opomba '+
          'from ('+StavekKuh+') pk '+
                ' inner join prijava p on p.PRIJAVA_ID = pk.prijava_id '+
                ' inner join his_opombe o on o.V_UPORABI = 1 and '+
                                         ' ((o.IZVOR_ID = 1 AND o.id = p.pogodba_id) OR '+
                                         '  (o.IZVOR_ID = 2 AND o.id = p.pogodba_id) OR '+
                                         '  (o.IZVOR_ID = 3 AND o.id = p.rezervacija_id AND nvl(o.id_d, 0) = 0) OR '+
                                         '  (o.IZVOR_ID = 4 AND o.id = p.rezervacija_id AND o.ID_D = p.postavka_id) OR '+
                                         '  (o.IZVOR_ID = 5 AND o.iD = p.PRIJAVA_ID) OR '+
                                         '  (o.IZVOR_ID = 6 AND o.ID = p.gost_id)) '+
                ' inner join his_opombe_tip_vr v on v.ai = o.ai '+
                                         ' and v.tip_id = 5 '+
          ' order by pk.PROSTOR_ID '
        else
          StavekOpombe :=
          'select distinct '+
                 'pk.PROSTOR_ID, '+
                 'to_char(rd.opomba_z) as opomba '+
          'from ('+StavekKuh+') pk '+
                ' inner join prijava p on p.PRIJAVA_ID = pk.prijava_id '+
                ' inner join rezerv_dolocila rd on rd.REZERVACIJA_ID = p.rezervacija_id '+
                                             ' and rd.DOLOCILO_ID = p.POSTAVKA_ID '+
                                             ' and trim(coalesce(rd.opomba_z,'' ''))<>'' '''+
          ' order by pk.PROSTOR_ID ';


        sqlKuhOpombe.SQL.Text := StavekOpombe;
        sqlKuhOpombe.paramByName('OdObrat').AsInteger:=OdObrata;
        sqlKuhOpombe.paramByName('DoObrat').AsInteger:=DoObrata;
        sqlKuhOpombe.paramByName('Kat').AsInteger:=IzbranaKat;
        sqlKuhOpombe.paramByName('Datum').AsDateTime:=DatumDo;
        sqlKuhOpombe.Open;
      end;

      if (Recepcija_prm='KRKA_ZDR') and (ID=0) then begin
        sqlKuhPosebnosti.SQL.Text := StavekPosebnosti;
        sqlKuhPosebnosti.paramByName('OdObrat').AsInteger:=OdObrata;
        sqlKuhPosebnosti.paramByName('DoObrat').AsInteger:=DoObrata;
        sqlKuhPosebnosti.paramByName('Kat').AsInteger:=IzbranaKat;
        sqlKuhPosebnosti.paramByName('Datum').AsDateTime:=DatumDo;
        sqlKuhPosebnosti.Open;
      end;



    end;
end;


procedure TfrmKuhinjaDan.PostaviPregled(Sender: TObject);

  procedure DolociSkupaj;
  var
    StGostovSkup,
    Z_V_skup,K_V_skup,V_V_skup,
    Z_M_skup,K_M_skup,V_M_skup,
    FF_skup, D_skup : LongInt;
  begin
    with dmListe do begin
      sqlKuhinja.DisableControls;
      StGostovSkup := 0;
      Z_V_skup := 0;  K_V_skup := 0;  V_V_skup := 0;
      Z_M_skup := 0;  K_M_skup := 0;  V_M_skup := 0;
      FF_skup  := 0;  D_skup   := 0;
      sqlKuhinja.First;
      while not sqlKuhinja.Eof do begin

        if sqlKuhinjaPRIJAVA_ID.AsInteger <> 0 then begin
          Inc(StGostovSkup);

          if sqlKuhinjaOtrok.AsString = 'DA' then begin
            Z_M_skup := Z_M_skup + sqlKuhinjaZ.AsInteger;
            K_M_skup := K_M_skup + sqlKuhinjaK.AsInteger;
            V_M_skup := V_M_skup + sqlKuhinjaV.AsInteger;
          end
          else begin
            Z_V_skup := Z_V_skup + sqlKuhinjaZ.AsInteger;
            K_V_skup := K_V_skup + sqlKuhinjaK.AsInteger;
            V_V_skup := V_V_skup + sqlKuhinjaV.AsInteger;
          end;

//          if tblPrijave_obrFLAMBE.AsString = '1' then
//            Inc(FF_skup);
//
//          if tblPrijave_obrDIETA.AsString = '1' then
//            Inc(D_skup);
        end;

        sqlKuhinja.Next;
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

      sqlKuhinja.First;
      sqlKuhinja.EnableControls;
    end;
  end;

begin
  with dmListe do begin

    Odpri_sqlKuhinja(0);

//    tblPrijave_obr.Close;
//    {if Recepcija_prm='DELFIN' then
//      tblPrijave_obr.paramByName('Obrat').AsInteger:=TekociObrat
//    else begin}
//    tblPrijave_obr.paramByName('OdObrat').AsInteger:=OdObrata;
//    tblPrijave_obr.paramByName('DoObrat').AsInteger:=DoObrata;
//    {end;}
//    tblPrijave_obr.paramByName('Kat').AsInteger:=IzbranaKat;
//    tblPrijave_obr.paramByName('Datum').AsDateTime:=DatumDo;
//    tblPrijave_obr.Open;


//   !!!!!!!! 01.12.2021
//    sqlPrijave_obr_Z.Close;
////    sqlPrijave_obr_Z.paramByName('Obrat').AsInteger:=TekociObrat;
//    sqlPrijave_obr_Z.paramByName('OdObrat').AsInteger:=OdObrata;
//    sqlPrijave_obr_Z.paramByName('DoObrat').AsInteger:=DoObrata;
//    sqlPrijave_obr_Z.paramByName('Kat').AsInteger:=IzbranaKat;
//    sqlPrijave_obr_Z.paramByName('Datum').AsDateTime:=DatumDo;
//    sqlPrijave_obr_Z.Open;
//
//    sqlPrijave_obr_K.Close;
//    if KuhinjaDodatniObr_prm then
//      sqlPrijave_obr_K.SQL.Text := sql_obr_K_osn.SQL.Text;
////    sqlPrijave_obr_K.paramByName('Obrat').AsInteger:=TekociObrat;
//    sqlPrijave_obr_K.paramByName('OdObrat').AsInteger:=OdObrata;
//    sqlPrijave_obr_K.paramByName('DoObrat').AsInteger:=DoObrata;
//    sqlPrijave_obr_K.paramByName('Kat').AsInteger:=IzbranaKat;
//    sqlPrijave_obr_K.paramByName('Datum').AsDateTime:=DatumDo;
//    sqlPrijave_obr_K.Open;
//
//    sqlPrijave_obr_V.Close;
//    if KuhinjaDodatniObr_prm then
//      sqlPrijave_obr_V.SQL.Text := sql_obr_V_osn.SQL.Text;
////    sqlPrijave_obr_V.paramByName('Obrat').AsInteger:=TekociObrat;
//    sqlPrijave_obr_V.paramByName('OdObrat').AsInteger:=OdObrata;
//    sqlPrijave_obr_V.paramByName('DoObrat').AsInteger:=DoObrata;
//    sqlPrijave_obr_V.paramByName('Kat').AsInteger:=IzbranaKat;
//    sqlPrijave_obr_V.paramByName('Datum').AsDateTime:=DatumDo;
//    sqlPrijave_obr_V.Open;

    cxGrid1DBTableView1URA_Z.Visible := TerminiObrokov_prm;
    cxGrid1DBTableView1URA_K.Visible := TerminiObrokov_prm;
    cxGrid1DBTableView1URA_V.Visible := TerminiObrokov_prm;

    cxGrid1DBTableView1DIETAOPIS.Visible := ObdelajDiete_prm;
    if ObdelajDiete_prm and (NazivDiete_prm<>'') then
      cxGrid1DBTableView1DIETAOPIS.Caption := NazivDiete_prm;

    DolociSkupaj;
  end;
end;

procedure TfrmKuhinjaDan.EditDatumExit(Sender: TObject);
begin
  with dmListe do begin
    DatumDo := Int(StrToDate(EditDatum.Text));
//    PostaviPregled(Self);
  end;
end;

procedure TfrmKuhinjaDan.btnTiskajClick(Sender: TObject);
begin
  if Recepcija_prm='DELFIN' then begin
    try
      if QRKuhinjaDan_stolpic = nil then begin
        QRKuhinjaDan_stolpic:=TQRKuhinjaDan_stolpic.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRKuhinjaDan_stolpic');
        Prevedi_formo(16, QRKuhinjaDan_stolpic);
      end;

      TiskajPorociloKihinji_stolpic;
    finally
      QRKuhinjaDan_stolpic.Free;
      QRKuhinjaDan_stolpic:=Nil;
    end;
  end
  else begin
    try
      if QRKuhinjaDan = nil then begin
        QRKuhinjaDan:=TQRKuhinjaDan.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRKuhinjaDan');
        Prevedi_formo(16, QRKuhinjaDan);
      end;

      TiskajPorociloKihinji;
    finally
      QRKuhinjaDan.Free;
      QRKuhinjaDan:=Nil;
    end;
  end;
end;

procedure TfrmKuhinjaDan.btnTiskajObrClick(Sender: TObject);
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

procedure TfrmKuhinjaDan.BitBtn1Click(Sender: TObject);
begin
 { if SporociloPotrdi('Izpis poroèila o ZAJTRKIH na tiskalnik?') then}
    Odpri_sqlKuhinja(1);
    try
      if QRKuhinjaDan_ZKV = nil then begin
        QRKuhinjaDan_ZKV:=TQRKuhinjaDan_ZKV.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRKuhinjaDan_ZKV');
        Prevedi_formo(16, QRKuhinjaDan_ZKV);
      end;

      TiskajPorociloKihinji_ZKV(1);
    finally
      QRKuhinjaDan_ZKV.Free;
      QRKuhinjaDan_ZKV:=Nil;
    end;
    Odpri_sqlKuhinja(0);
end;

procedure TfrmKuhinjaDan.BitBtn2Click(Sender: TObject);
begin
 { if SporociloPotrdi('Izpis poroèila o KOSILIH na tiskalnik?') then}
    Odpri_sqlKuhinja(2);
    try
      if QRKuhinjaDan_ZKV = nil then begin
        QRKuhinjaDan_ZKV:=TQRKuhinjaDan_ZKV.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRKuhinjaDan_ZKV');
        Prevedi_formo(16, QRKuhinjaDan_ZKV);
      end;

      TiskajPorociloKihinji_ZKV(2);
    finally
      QRKuhinjaDan_ZKV.Free;
      QRKuhinjaDan_ZKV:=Nil;
    end;
    Odpri_sqlKuhinja(0);
end;

procedure TfrmKuhinjaDan.BitBtn3Click(Sender: TObject);
begin
 { if SporociloPotrdi('Izpis poroèila o VEÈERJAH na tiskalnik?') then}
    Odpri_sqlKuhinja(3);
    try
      if QRKuhinjaDan_ZKV = nil then begin
        QRKuhinjaDan_ZKV:=TQRKuhinjaDan_ZKV.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRKuhinjaDan_ZKV');
        Prevedi_formo(16, QRKuhinjaDan_ZKV);
      end;

      TiskajPorociloKihinji_ZKV(3);
    finally
      QRKuhinjaDan_ZKV.Free;
      QRKuhinjaDan_ZKV:=Nil;
    end;
    Odpri_sqlKuhinja(0);
end;

procedure TfrmKuhinjaDan.BitBtn4Click(Sender: TObject);
begin
  try
    if QRKuhinjaDanPregled = nil then begin
      QRKuhinjaDanPregled:=TQRKuhinjaDanPregled.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRKuhinjaDanPregled');
      Prevedi_formo(16, QRKuhinjaDanPregled);
    end;

    TiskajPregledZaKuhinjo;
  finally
    QRKuhinjaDanPregled.Free;
    QRKuhinjaDanPregled:=Nil;
  end;
end;

procedure TfrmKuhinjaDan.cbKategorijaChange(Sender: TObject);
begin
  with dmListe do
    IzbranaKat := dmListe.SifraKategorijeIzPozicije(cbKategorija.ItemIndex);
end;

procedure TfrmKuhinjaDan.cbObratOdChange(Sender: TObject);
begin
  with dmListe do begin
    OdObrata := dmListe.SifraObrataIzPozicije(cbObratOd.ItemIndex);

    if {(not ObdelajOdDoObrat_prm) OR} (OdObrata > DoObrata) then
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

procedure TfrmKuhinjaDan.cbObratDoChange(Sender: TObject);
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

procedure TfrmKuhinjaDan.cbRestavracijaChange(Sender: TObject);
var
  SM_Od,SM_Do : Integer;
begin
  with dmListe do begin
    if cbRestavracija.ItemIndex=-1 then
      Exit;

    IzbranaRest := dmListe.SifraRestavracijeIzPozicije(cbRestavracija.ItemIndex);

    if IzbranaRest <> 0 then begin
      if PodajSM_OD_DO(IzbranaRest, SM_Od,SM_Do) then begin

        OdObrata := SM_Od;
        cbObratOd.ItemIndex := PozicijaObrata(OdObrata);
        DoObrata := SM_Do;
        cbObratDo.ItemIndex := PozicijaObrata(DoObrata);

      end;

    end;

    PostaviPregled(Self);

  end;
end;

procedure TfrmKuhinjaDan.cbRestavracijaExit(Sender: TObject);
begin
  if cbRestavracija.ItemIndex=-1 then
    cbRestavracija.SetFocus;
end;

procedure TfrmKuhinjaDan.cxGrid1Enter(Sender: TObject);
begin
  PostaviPregled(Self);
end;

procedure TfrmKuhinjaDan.FormShow(Sender: TObject);
begin
  pnlGlava.Height := Panel4.Height + Panel2.Height + {Panel3.Height +} Panel5.Height + 5;

  cbRestavracija.SetFocus;
//   EditDatum.SetFocus;
end;

procedure TfrmKuhinjaDan.sqlKuhinjaCalcFields(DataSet: TDataSet);
var
  JeOtrok : boolean;

  function ImaRojstniDan : boolean;
  var
    Y_g,M_g,D_g,
    Y_d,M_d,D_d : word;
  begin
    DecodeDate(sqlKuhinjaDAT_ROJSTVA.AsDateTime, Y_g,M_g,D_g);
    DecodeDate(dmListe.DatumDo, Y_d,M_d,D_d);

    Result := (M_g = M_d) AND (D_g = D_d);

    JeOtrok := (Int(dmListe.DatumDo) - Int(sqlKuhinjaDAT_ROJSTVA.AsDateTime)) < (Kuhinj_otrok_prm * 365);

  end;

begin
  try

    if sqlKuhinjaPRIJAVA_ID.AsInteger = 0 then Exit;

      if ImaRojstniDan then
        sqlKuhinjaRojstniDan.AsString := 'DA'
      else
        sqlKuhinjaRojstniDan.AsString := '';

      if JeOtrok then
        sqlKuhinjaOtrok.AsString := 'DA'
      else
        sqlKuhinjaOtrok.AsString := '';

  except
  end;

end;

end.
