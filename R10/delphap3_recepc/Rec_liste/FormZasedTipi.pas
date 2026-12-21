unit FormZasedTipi;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Grids, MipsComp, StdCtrls, Buttons, Mask, ExtCtrls, ComCtrls, DB, 
  DBGrids, Wwdatsrc, wwdblook, Wwdbigrd, Wwdbgrid, DBClient, wwclient,
  wwdbdatetimepicker, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TfrmZasedTipi = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    grdZasedenost: TwwDBGrid;
    Label5: TLabel;
    rgTip_Prostor: TRadioGroup;
    Label6: TLabel;
    cmbTip_prostor_od: TwwDBLookupCombo;
    sqlTip_prostor: TFDQuery;
    sqlTip_prostorNAZIV: TStringField;
    Label7: TLabel;
    cbKapacitete: TCheckBox;
    Label8: TLabel;
    edStSob: TEdit;
    lblKapacitete: TLabel;
    Panel1: TPanel;
    btnNovaRez: TSpeedButton;
    Label9: TLabel;
    Label10: TLabel;
    rgOblika: TRadioGroup;
    sqlInverti_sob: TFDQuery;
    Panel2: TPanel;
    Label11: TLabel;
    edtKap: TEdit;
    edtZas: TEdit;
    edtPot: TEdit;
    edtZ_P: TEdit;
    edtRez: TEdit;
    edtPro: TEdit;
    sqlInverti_sum: TFDQuery;
    sqlInverti_sumKAPACITETA: TFloatField;
    sqlInverti_sumSTZASEDENO: TFloatField;
    sqlInverti_sumSTREZERVIRANO: TFloatField;
    sqlInverti_sumSTPOTRJENO: TFloatField;
    sqlInverti_sumSTZAS_REZ: TFloatField;
    sqlInverti_sumSTPROSTO: TFloatField;
    sqlInverti_lez: TFDQuery;
    sqlInv_sum_sob: TFDQuery;
    sqlInv_sum_lez: TFDQuery;
    Label12: TLabel;
    rgPrikaz: TRadioGroup;
    sqlInverti_MZ: TFDQuery;
    cmbTip_prostor_do: TwwDBLookupCombo;
    sqlTip_prostorTIP_PROSTOR_ID: TFloatField;
    Label13: TLabel;
    sqlInv_sum_MZ: TFDQuery;
    sqlInv_sum_MZKAPACITETA: TFloatField;
    sqlInv_sum_MZZ_S: TFloatField;
    sqlInv_sum_MZZ_M: TFloatField;
    sqlInv_sum_MZZ_Z: TFloatField;
    sqlInv_sum_MZP_S: TFloatField;
    sqlInv_sum_MZP_M: TFloatField;
    sqlInv_sum_MZP_Z: TFloatField;
    sqlInv_sum_MZR_S: TFloatField;
    sqlInv_sum_MZR_M: TFloatField;
    sqlInv_sum_MZR_Z: TFloatField;
    sqlInv_sum_MZF_S: TFloatField;
    sqlInv_sum_MZF_M: TFloatField;
    sqlInv_sum_MZF_Z: TFloatField;
    cdsMinProsto: TClientDataSet;
    btnMinProsto: TSpeedButton;
    Label14: TLabel;
    edtKapT: TEdit;
    edtZasT: TEdit;
    edtPotT: TEdit;
    edtZ_PT: TEdit;
    edtRezT: TEdit;
    edtProT: TEdit;
    edDatumOd: TwwDBDateTimePicker;
    edDatumDo: TwwDBDateTimePicker;
    cbZakup: TCheckBox;
    cdsMinProstoTIP_PROSTOR_ID: TFloatField;
    cdsMinProstoNAZIVTIPA: TStringField;
    cdsMinProstoDATUM: TDateTimeField;
    cdsMinProstoKAPACITETA: TFloatField;
    cdsMinProstoStZasedeno: TStringField;
    cdsMinProstoStPotrjeno: TStringField;
    cdsMinProstoStZas_rez: TStringField;
    cdsMinProstoStRezervirano: TStringField;
    cdsMinProstoZAKUP: TIntegerField;
    cdsMinProstoStProsto: TStringField;
    cdsMinProstoOBRAT_ID: TFloatField;
    cdsMinProstoZ_S: TFloatField;
    cdsMinProstoZ_M: TFloatField;
    cdsMinProstoZ_Z: TFloatField;
    cdsMinProstoP_S: TFloatField;
    cdsMinProstoP_M: TFloatField;
    cdsMinProstoP_Z: TFloatField;
    cdsMinProstoR_S: TFloatField;
    cdsMinProstoR_M: TFloatField;
    cdsMinProstoR_Z: TFloatField;
    cdsMinProstoF_S: TFloatField;
    cdsMinProstoF_M: TFloatField;
    cdsMinProstoF_Z: TFloatField;
    cdsMinProstoKAPACITETA_L: TFloatField;
    cdsMinProstoZ: TFloatField;
    sqlZakup: TFDQuery;
    sqlZakupDATUM: TDateTimeField;
    sqlZakupKOLIKO: TFloatField;
    sqlZakupKOLIKO_L: TFloatField;
    edtZakT: TEdit;
    edtZak: TEdit;
    cbObrat: TComboBox;
    sqlOpomnik: TFDQuery;
    sqlOpomnikDATUM: TDateTimeField;
    sqlOpomnikOPIS: TStringField;
    sqlZakup_allTP: TFDQuery;
    sqlInverti_sob_blok: TFDQuery;
    sqlInv_sum_sob_blok: TFDQuery;
    Panel3: TPanel;
    Label15: TLabel;
    btnGibanje: TSpeedButton;
    pnlNaslov: TPanel;
    cbPonudbe: TCheckBox;
    edtPonudbe: TEdit;
    sqlPonudbe: TFDQuery;
    sqlPonudbeDATUM: TDateTimeField;
    sqlPonudbeKOLIKO: TFloatField;
    sqlPonudbeKOLIKO_L: TFloatField;
    cdsMinProstoPONUDBE: TIntegerField;
    cdsMinProstoSORT_ID: TFloatField;
    cdsMinProstoPON: TFloatField;
    cbBlokirane: TCheckBox;
    edtBlokirane: TEdit;
    sqlBlokirane: TFDQuery;
    sqlBlokiraneDATUM: TDateTimeField;
    sqlBlokiraneKOLIKO: TFloatField;
    sqlBlokiraneKOLIKO_L: TFloatField;
    sqlBlok_MsSql: TFDQuery;
    cdsMinProstoBLOKIRANE: TIntegerField;
    cdsMinProstoB: TFloatField;
    procedure btnTiskajClick(Sender: TObject);
    procedure cmbTip_prostor_odChange(Sender: TObject);
    procedure cbKapaciteteClick(Sender: TObject);
    procedure edStSobChange(Sender: TObject);
    procedure rgTip_ProstorClick(Sender: TObject);
    procedure grdZasedenostEnter(Sender: TObject);
    procedure grdZasedenostCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure btnNovaRezClick(Sender: TObject);
    procedure grdZasedenostRowChanged(Sender: TObject);
    procedure rgPrikazClick(Sender: TObject);
    procedure cmbTip_prostor_doChange(Sender: TObject);
    procedure cdsMinProstoCalcFields(DataSet: TDataSet);
    procedure btnMinProstoClick(Sender: TObject);
    procedure rgOblikaClick(Sender: TObject);
    procedure edDatumOdExit(Sender: TObject);
    procedure edDatumDoExit(Sender: TObject);
    procedure cbZakupClick(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnGibanjeClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure cbPonudbeClick(Sender: TObject);
    procedure cbBlokiraneClick(Sender: TObject);
  private
    { Private declarations }
    InitFrm : boolean;
    TipProstora : LongInt;
    Tip_prostor_od,Tip_prostor_do,StevSob : LongInt;
    OdTipa,DoTipa : Integer;
    CurrDatum : TDateTime;
    Racunaj : boolean;
    procedure PostaviPregled;
    procedure PostaviMinProsto;
    procedure PostaviCDS;
    procedure PostaviVidnostPoljZakupa;
    function ImaObratObracunSob : boolean;
    function PostaviTipProstora : integer;
  public
    { Public declarations }
    IzbraniObrat : Integer;
    procedure ObdelajZasedenostTipov(ZacDan : TDateTime);
  end;

var
  frmZasedTipi: TfrmZasedTipi;

implementation

uses
  DataListe, FormQR_ZasedTipi, UnitKonvertSQL, Rezervacije, Global_params, 
  DataSQL, AppGlob, UnitPrevod, UnitListeREC, RecpGlob, FormGibanjeZased, FormStylesRcp;

{$R *.DFM}

function TfrmZasedTipi.ImaObratObracunSob : boolean;
begin
  { kontrola ali je v obratu obraèun sob -- tekrat ni po MZ }
  with dmListe do begin
    Result := false;

    dmSQL.Query('select count(1) as OBR '+
                'from PROSTOR '+
                'where OBRAT_ID='+IntToStr(IzbraniObrat) +
                 ' and PROSTOR.OBRACUN_SOBE = 1', 'dbRecepc');

    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('OBR').AsInteger <> 0;
  end;
end;

function TfrmZasedTipi.PostaviTipProstora : integer;
begin
  Result := 1;
  try
    dmSQL.Query('select Min(TIP_PROSTOR_ID) as Tip from inverti '+
                'where inverti.prostor_id=0 '+
                 ' and inverti.OBRAT_ID = '+IntToStr(IzbraniObrat)+
                 ' and inverti.datum >= '+FormatSQLDate(dmListe.DatumOd)+
                 ' and inverti.datum <= '+FormatSQLDate(dmListe.DatumDo), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('TIP').AsInteger;
  except
  end;
end;

procedure TfrmZasedTipi.ObdelajZasedenostTipov(ZacDan : TDateTime);
var
  D : TDateTime;
begin
  with dmListe do begin
    InitFrm := true;

    with cbObrat do begin
      Items.Assign(SeznamObratov);
      cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
      IzbraniObrat := TekociObrat;
    end;

    cbObrat.Enabled := VecObratov_prm;
    if not cbObrat.Enabled then
      cbObrat.Style := csSimple;

    PrikazTP_MZ_OK := PrikazTP_MZ_prm;

    if PrikazTP_MZ_OK AND ImaObratObracunSob then
      PrikazTP_MZ_OK := false;


    Racunaj := false;

    D := ZacDan;
    DatumOd := Int(D);
    DatumDo := Int(D);
    edDatumOd.date := DatumOd;
    edDatumDo.date := DatumDo;

    TipProstora := PostaviTipProstora;

    //ActiveControl := edDatumOd;


    Tip_prostor_od := 0;
    Tip_prostor_do := 0;
    StevSob := 0;

    rgPrikaz.ItemIndex := 0;
    Sob_lez := 0;
    rgTip_Prostor.ItemIndex := 0;
    cmbTip_prostor_od.Visible := false;
    cmbTip_prostor_do.Visible := false;
    Label6.Visible := false;
    Label13.Visible := false;

    Label14.Visible := false;
    edtKapT.Visible := false;
    edtZasT.Visible := false;
    edtPotT.Visible := false;
    edtZ_PT.Visible := false;
    edtRezT.Visible := false;
    edtProT.Visible := false;
    edtZakT.Visible := false;

    edtZak.Visible := false;
    edtPonudbe.Visible := false;


    if (Recepcija_prm = 'PALACE') OR (Recepcija_prm = 'KRKA_ZDR') OR (Recepcija_prm = 'HIT') OR (Recepcija_prm='LARIX') OR (Recepcija_prm = 'OLIMJE') then
      rgOblika.ItemIndex := 0
    else
      rgOblika.ItemIndex := 1;

    cbKapacitete.Checked := false;
    Label7.Visible := false;
    edStSob.Visible := false;
    lblKapacitete.Visible := false;
    lblKapacitete.Caption := '';

    btnMinProsto.Enabled := false;
    btnMinProsto.Visible := true;
    {if Recepcija_prm = 'OLIMJE' then
      btnMinProsto.Visible := true
    else
      btnMinProsto.Visible := false;}

    if ObdelajZakup_prm AND (not MSSql) then begin
      cbZakup.Visible := true;
      cbZakup.Checked := (Recepcija_prm = 'OLIMJE') OR (Recepcija_prm = 'CATEZ') OR (Recepcija_prm = 'HIT');
    end
    else begin
      cbZakup.Visible := false;
      cbZakup.Checked := false;
    end;

    cbBlokirane.Visible := true;
    cbBlokirane.Checked := true;

    cbPonudbe.Visible := true;
    cbPonudbe.Checked := false;

    PostaviVidnostPoljZakupa;

    sqlInvertiZAKUP.Visible := cbZakup.Checked;

    sqlInvertiPONUDBE.Visible := cbPonudbe.Checked;

    sqlInvertiBLOKIRANE.Visible := cbBlokirane.Checked;

    sqlTip_prostor.paramByName('obrat').AsInteger:=IzbraniObrat;
    sqlTip_prostor.paramByName('datum').AsDateTime:=dmListe.DatumOd;
    sqlTip_prostor.Open;

    InitFrm := false;
    PostaviPregled;

//   if not btnCancel.Enabled then
//     Show
//   else
     ShowModal;



  end;
end;

procedure TfrmZasedTipi.PostaviVidnostPoljZakupa;
begin
  if cbZakup.Checked then begin
    edtZak.Visible := true;
//    edtZak.Left := 668;
//    edtZakT.Left := 668;
//    edtPro.Left := 740;
//    edtProT.Left := 740;
  end
  else begin
    edtZak.Visible := false;
//    edtZak.Left := 740;
//    edtZakT.Left := 740;
//    edtPro.Left := 668;
//    edtProT.Left := 668;
  end;

  edtBlokirane.Visible := cbBlokirane.Checked;
  edtPonudbe.Visible := cbPonudbe.Checked;
end;


procedure TfrmZasedTipi.PostaviMinProsto;
var
  MinFraj : integer;
  IskaniTip : integer;
  IskaniDan : TDateTime;
  CurTip : integer;
  CurDan : TDateTime;
  OK : boolean;

  procedure PrepisiIskaniZapis;
  var
    i : integer;
  begin
    with dmListe do
      if sqlInverti.Locate('TIP_PROSTOR_ID;DATUM',vararrayof([IskaniTip,IskaniDan]),[]) then begin
        try

          cdsMinProsto.insert;
          for i:=0 to cdsMinProsto.fieldcount-1 do
            cdsMinProsto.fields[i] := sqlInverti.fields[i];

          cdsMinProsto.post;

        except
        end;
      end;
  end;


begin
  with dmListe do begin
    cdsMinProsto.Close;
    {cdsMinProsto.FieldDefs:=sqlInverti.FieldDefs;}
    cdsMinProsto.CreateDataSet;

    sqlInverti.First;
    CurTip := sqlInvertiTIP_PROSTOR_ID.AsInteger;
    CurDan := sqlInvertiDATUM.AsDateTime;
    MinFraj := 99999;

    OK := false;

    repeat

      if sqlInverti.Locate('TIP_PROSTOR_ID;DATUM',vararrayof([CurTip,CurDan]),[]) then begin

        IskaniTip := sqlInvertiTIP_PROSTOR_ID.AsInteger;

        while (not sqlInverti.EOF) AND (sqlInvertiTIP_PROSTOR_ID.AsInteger = CurTip) do begin

          if MinFraj > sqlInvertiF_S.AsInteger-sqlInvertiZAKUP.AsInteger then begin
            MinFraj := sqlInvertiF_S.AsInteger-sqlInvertiZAKUP.AsInteger;
            IskaniDan := sqlInvertiDATUM.AsDateTime;
          end;

          sqlInverti.Next;
        end;

        if (not sqlInverti.EOF) AND (sqlInvertiTIP_PROSTOR_ID.AsInteger <> CurTip) then begin
          CurTip := sqlInvertiTIP_PROSTOR_ID.AsInteger;
          CurDan := sqlInvertiDATUM.AsDateTime;
          MinFraj := 99999;
        end
        else
          OK := true;

        PrepisiIskaniZapis;
      end
      else
        OK := true;

    until OK;

  end;
end;

procedure TfrmZasedTipi.PostaviCDS;
var
  i : integer;
begin
  with dmListe do begin
    cdsMinProsto.Close;
    cdsMinProsto.CreateDataSet;

    sqlInverti.First;

    while not sqlInverti.Eof do begin
      try
        cdsMinProsto.insert;
        for i:=0 to cdsMinProsto.fieldcount-1 do
          cdsMinProsto.fields[i] := sqlInverti.fields[i];

        cdsMinProsto.post;
      except
      end;

      sqlInverti.Next;
    end;
  end;
end;

procedure TfrmZasedTipi.PostaviPregled;
const
  Stavek_MZ_All =
     'select INVR.Obrat_id, INVR.datum, TIP_PROSTOR.TIP_PROSTOR_ID, coalesce(TIP_PROSTOR_SORT.SORT_ID,TIP_PROSTOR.SORT_ID) as SORT_ID, TIP_PROSTOR.NAZIV AS NAZIVTIPA,'#13+
     '       sum(INVR.KAPACITETA) as KAPACITETA, sum(INVR.KAPACITETA_L) as KAPACITETA_L,'#13+
     '       sum(ZASEDENO_S) as Z_S, sum(ZASEDENO_M) as Z_M, sum(ZASEDENO_Z) as Z_Z,'#13+
     '       sum(POTRJENO_S) as P_S, sum(POTRJENO_M) as P_M, sum(POTRJENO_Z) as P_Z,'#13+
     '       sum(REZERVIRANO_S) as R_S, sum(REZERVIRANO_M) as R_M, sum(REZERVIRANO_Z) as R_Z,'#13+
     '       sum(KAPACITETA) - sum(ZASEDENO_S) - sum(POTRJENO_S) - sum(REZERVIRANO_S) - '#13+
     '                         sum(ZASEDENO_SM) - sum(ZASEDENO_SZ) - '#13+
     '                         Ceil((sum(POTRJENO_M)+sum(REZERVIRANO_M)) / sum(KAPACITETA_L)) - '#13+
     '                         Ceil((sum(POTRJENO_Z)+sum(REZERVIRANO_Z)) / sum(KAPACITETA_L)) as F_S, '#13+
     '       ((sum(ZASEDENO_SM)*sum(KAPACITETA_L)) - sum(ZASEDENO_M)) + '#13+
     '       Mod(sum(POTRJENO_M)+sum(REZERVIRANO_M), sum(KAPACITETA_L)) as F_M, '#13+
     '       ((sum(ZASEDENO_SZ)*sum(KAPACITETA_L)) - sum(ZASEDENO_Z)) + '#13+
     '       Mod(sum(POTRJENO_Z)+sum(REZERVIRANO_Z), sum(KAPACITETA_L)) as F_Z '#13+
     'from (                                                                                    '#13+
     'SELECT  INVERTI.OBRAT_ID, INVERTI.DATUM, INVERTI.TIP_PROSTOR_ID, 0 as KAPACITETA, 0 as KAPACITETA_L, '#13+
     '        Sum(Decode(INVERTI.ZASEDENO_M,999,1, Decode(Sign(INVERTI.ZASEDENO-INVERTI.KAPACITETA),-1,0,1))) as ZASEDENO_S, '#13+
     '        Sum(Decode(INVERTI.ZASEDENO_M,999,0, Decode(Sign(INVERTI.ZASEDENO-INVERTI.KAPACITETA),-1,INVERTI.ZASEDENO_M,0))) as ZASEDENO_M, '#13+
     '        Sum(Decode(INVERTI.ZASEDENO_M,999,0, Decode(Sign(INVERTI.ZASEDENO-INVERTI.KAPACITETA),-1,INVERTI.ZASEDENO_Z,0))) as ZASEDENO_Z, '#13+
     '        Sum(Decode(INVERTI.ZASEDENO_M,999,0, Decode(INVERTI.ZASEDENO_M,0,0, Decode(INVERTI.ZASEDENO_Z,0,Decode(Sign(INVERTI.ZASEDENO-INVERTI.KAPACITETA),-1,1,0),0)))) as ZASEDENO_SM, '#13+
     '        Sum(Decode(INVERTI.ZASEDENO_Z,999,0, Decode(INVERTI.ZASEDENO_Z,0,0, Decode(INVERTI.ZASEDENO_M,0,Decode(Sign(INVERTI.ZASEDENO-INVERTI.KAPACITETA),-1,1,0),0)))) as ZASEDENO_SZ, '#13+
     '        0.0 as POTRJENO_S,0.0 as POTRJENO_M,0.0 as POTRJENO_Z, '#13+
     '        0.0 as REZERVIRANO_S,0.0 as REZERVIRANO_M,0.0 as REZERVIRANO_Z '#13+
     'FROM INVERTI '#13+
     'WHERE INVERTI.OBRAT_ID=:OBRAT AND '#13+
     '      INVERTI.PROSTOR_ID<>0 AND '#13+
     '      INVERTI.DATUM>=:DAT_OD AND '#13+
     '      INVERTI.DATUM<=:DAT_DO '#13+
     'group by INVERTI.OBRAT_ID, INVERTI.DATUM, INVERTI.TIP_PROSTOR_ID '#13+
     'union all '#13+
     'SELECT  INVERTI.OBRAT_ID, INVERTI.DATUM, INVERTI.TIP_PROSTOR_ID, INVERTI.KAPACITETA, INVERTI.KAPACITETA_L, '#13+
     '        0.0 as ZASEDENO_S,0.0 as ZASEDENO_M,0.0 as ZASEDENO_Z,0.0 as ZASEDENO_SM,0.0 as ZASEDENO_SZ, '#13+
     '        (INVERTI.POTRJENO + '#13+
     '         Trunc(INVERTI.POTRJENO_M / INVERTI.KAPACITETA_L) + '#13+
     '         Trunc(INVERTI.POTRJENO_Z / INVERTI.KAPACITETA_L) ) AS POTRJENO_S, '#13+
     '        Mod(INVERTI.POTRJENO_M , INVERTI.KAPACITETA_L) AS POTRJENO_M, '#13+
     '        Mod(INVERTI.POTRJENO_Z , INVERTI.KAPACITETA_L) AS POTRJENO_Z, '#13+
     '        (INVERTI.REZERVIRANO + '#13+
     '         Trunc(INVERTI.REZERVIRANO_M / INVERTI.KAPACITETA_L) + '#13+
     '         Trunc(INVERTI.REZERVIRANO_Z / INVERTI.KAPACITETA_L) ) AS REZERVIRANO_S, '#13+
     '        Mod(INVERTI.REZERVIRANO_M , INVERTI.KAPACITETA_L) AS REZERVIRANO_M, '#13+
     '        Mod(INVERTI.REZERVIRANO_Z , INVERTI.KAPACITETA_L) AS REZERVIRANO_Z  '#13+
     'FROM INVERTI '#13+
     'WHERE INVERTI.OBRAT_ID=:OBRAT AND '#13+
     '      INVERTI.PROSTOR_ID=0 AND '#13+
     '      INVERTI.DATUM>=:DAT_OD AND '#13+
     '      INVERTI.DATUM<=:DAT_DO     '#13+
     ') INVR '#13+
       'inner join TIP_PROSTOR on TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
                          '  and TIP_PROSTOR.TIP_PROSTOR_ID = INVR.TIP_PROSTOR_ID '+
                       //   '  and (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) '+
       'left outer join TIP_PROSTOR_SORT on TIP_PROSTOR_SORT.OBRAT_ID = INVR.OBRAT_ID '+
                                      ' and TIP_PROSTOR_SORT.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
     'group by INVR.Obrat_id, INVR.datum, TIP_PROSTOR.TIP_PROSTOR_ID,coalesce(TIP_PROSTOR_SORT.SORT_ID,TIP_PROSTOR.SORT_ID),TIP_PROSTOR.NAZIV';

  Stavek_MZ_tip =
     'select INVR.Obrat_id, INVR.datum, TIP_PROSTOR.TIP_PROSTOR_ID, coalesce(TIP_PROSTOR_SORT.SORT_ID,TIP_PROSTOR.SORT_ID) as SORT_ID, TIP_PROSTOR.NAZIV AS NAZIVTIPA, '#13+
     '       sum(INVR.KAPACITETA) as KAPACITETA, sum(INVR.KAPACITETA_L) as KAPACITETA_L, '#13+
     '       sum(ZASEDENO_S) as Z_S, sum(ZASEDENO_M) as Z_M, sum(ZASEDENO_Z) as Z_Z, '#13+
     '       sum(POTRJENO_S) as P_S, sum(POTRJENO_M) as P_M, sum(POTRJENO_Z) as P_Z, '#13+
     '       sum(REZERVIRANO_S) as R_S, sum(REZERVIRANO_M) as R_M, sum(REZERVIRANO_Z) as R_Z, '#13+
     '       sum(KAPACITETA) - sum(ZASEDENO_S) - sum(POTRJENO_S) - sum(REZERVIRANO_S) - '#13+
     '                         sum(ZASEDENO_SM) - sum(ZASEDENO_SZ) - '#13+
     '                         Ceil((sum(POTRJENO_M)+sum(REZERVIRANO_M)) / sum(KAPACITETA_L)) - '#13+
     '                         Ceil((sum(POTRJENO_Z)+sum(REZERVIRANO_Z)) / sum(KAPACITETA_L)) as F_S, '#13+
     '       ((sum(ZASEDENO_SM)*sum(KAPACITETA_L)) - sum(ZASEDENO_M)) + '#13+
     '       Mod(sum(POTRJENO_M)+sum(REZERVIRANO_M), sum(KAPACITETA_L)) as F_M, '#13+
     '       ((sum(ZASEDENO_SZ)*sum(KAPACITETA_L)) - sum(ZASEDENO_Z)) + '#13+
     '       Mod(sum(POTRJENO_Z)+sum(REZERVIRANO_Z), sum(KAPACITETA_L)) as F_Z '#13+
     'from ( '#13+
     'SELECT  INVERTI.OBRAT_ID, INVERTI.DATUM, INVERTI.TIP_PROSTOR_ID, 0 as KAPACITETA, 0 as KAPACITETA_L, '#13+
     '        Sum(Decode(INVERTI.ZASEDENO_M,999,1, Decode(Sign(INVERTI.ZASEDENO-INVERTI.KAPACITETA),-1,0,1))) as ZASEDENO_S, '#13+
     '        Sum(Decode(INVERTI.ZASEDENO_M,999,0, Decode(Sign(INVERTI.ZASEDENO-INVERTI.KAPACITETA),-1,INVERTI.ZASEDENO_M,0))) as ZASEDENO_M, '#13+
     '        Sum(Decode(INVERTI.ZASEDENO_M,999,0, Decode(Sign(INVERTI.ZASEDENO-INVERTI.KAPACITETA),-1,INVERTI.ZASEDENO_Z,0))) as ZASEDENO_Z, '#13+
     '        Sum(Decode(INVERTI.ZASEDENO_M,999,0, Decode(INVERTI.ZASEDENO_M,0,0, Decode(INVERTI.ZASEDENO_Z,0,Decode(Sign(INVERTI.ZASEDENO-INVERTI.KAPACITETA),-1,1,0),0)))) as ZASEDENO_SM, '#13+
     '        Sum(Decode(INVERTI.ZASEDENO_Z,999,0, Decode(INVERTI.ZASEDENO_Z,0,0, Decode(INVERTI.ZASEDENO_M,0,Decode(Sign(INVERTI.ZASEDENO-INVERTI.KAPACITETA),-1,1,0),0)))) as ZASEDENO_SZ, '#13+
     '        0.0 as POTRJENO_S,0.0 as POTRJENO_M,0.0 as POTRJENO_Z, '#13+
     '        0.0 as REZERVIRANO_S,0.0 as REZERVIRANO_M,0.0 as REZERVIRANO_Z '#13+
     'FROM INVERTI '#13+
     'WHERE INVERTI.OBRAT_ID=:OBRAT AND '#13+
     '      INVERTI.PROSTOR_ID<>0 AND   '#13+
     '      INVERTI.TIP_PROSTOR_ID>=:TIP_OD AND '#13+
     '      INVERTI.TIP_PROSTOR_ID<=:TIP_DO AND '#13+
     '      INVERTI.DATUM>=:DAT_OD AND '#13+
     '      INVERTI.DATUM<=:DAT_DO     '#13+
     'group by INVERTI.OBRAT_ID, INVERTI.DATUM, INVERTI.TIP_PROSTOR_ID '#13+
     'union all '#13+
     'SELECT  INVERTI.OBRAT_ID, INVERTI.DATUM, INVERTI.TIP_PROSTOR_ID, INVERTI.KAPACITETA, INVERTI.KAPACITETA_L, '#13+
     '        0.0 as ZASEDENO_S,0.0 as ZASEDENO_M,0.0 as ZASEDENO_Z,0.0 as ZASEDENO_SM,0.0 as ZASEDENO_SZ,  '#13+
     '        (INVERTI.POTRJENO + '#13+
     '         Trunc(INVERTI.POTRJENO_M / INVERTI.KAPACITETA_L) + '#13+
     '         Trunc(INVERTI.POTRJENO_Z / INVERTI.KAPACITETA_L) ) AS POTRJENO_S, '#13+
     '        Mod(INVERTI.POTRJENO_M , INVERTI.KAPACITETA_L) AS POTRJENO_M, '#13+
     '        Mod(INVERTI.POTRJENO_Z , INVERTI.KAPACITETA_L) AS POTRJENO_Z, '#13+
     '        (INVERTI.REZERVIRANO + '#13+
     '         Trunc(INVERTI.REZERVIRANO_M / INVERTI.KAPACITETA_L) + '#13+
     '         Trunc(INVERTI.REZERVIRANO_Z / INVERTI.KAPACITETA_L) ) AS REZERVIRANO_S, '#13+
     '        Mod(INVERTI.REZERVIRANO_M , INVERTI.KAPACITETA_L) AS REZERVIRANO_M, '#13+
     '        Mod(INVERTI.REZERVIRANO_Z , INVERTI.KAPACITETA_L) AS REZERVIRANO_Z '#13+
     'FROM INVERTI '#13+
     'WHERE INVERTI.OBRAT_ID=:OBRAT AND '#13+
     '      INVERTI.PROSTOR_ID=0 AND '#13+
     '      INVERTI.TIP_PROSTOR_ID>=:TIP_OD AND '#13+
     '      INVERTI.TIP_PROSTOR_ID<=:TIP_DO AND '#13+
     '      INVERTI.DATUM>=:DAT_OD AND '#13+
     '      INVERTI.DATUM<=:DAT_DO     '#13+
     ') INVR '#13+
       'inner join TIP_PROSTOR on TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
                          '  and TIP_PROSTOR.TIP_PROSTOR_ID = INVR.TIP_PROSTOR_ID '+
                       //   '  and (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) '+
       'left outer join TIP_PROSTOR_SORT on TIP_PROSTOR_SORT.OBRAT_ID = INVR.OBRAT_ID '+
                                      ' and TIP_PROSTOR_SORT.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
     'group by INVR.Obrat_id, INVR.datum, TIP_PROSTOR.TIP_PROSTOR_ID,coalesce(TIP_PROSTOR_SORT.SORT_ID,TIP_PROSTOR.SORT_ID),TIP_PROSTOR.NAZIV';

  function StavekZaZakup : string;
  begin
    Result := '';
    try
      if ObdelajZakupBrezChechTP_prm then
        Result := ' left outer join ('+
          'select DATUM, '+IntToStr(TipProstora)+' as TIP_PROSTOR_ID, '+
                 'Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S),0) KOLIKO from ( '#13+
              'select * from ( '#13+
              'select DATUM, PARTNER_ID, '+//TIP_PROSTOR_ID, KATEGORIJA_ID, '+
                     'sum(KOLIKO_S) KOLIKO_S from ( '#13+
              'select * from ( '#13+
              'select DATUM.DATUM, ZAKUP.POGODBA_ID,ZAKUP.PARTNER_ID, ZAKUP.TIP_PROSTOR_ID, TIP_PROSTOR.KATEGORIJA_ID, '#13+
              '       sum(Decode(Sign(DATUM.DATUM - Trunc(SysDate) - ZAKUP.OPCIJA + 1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S '#13+
              'from ZAKUP,TIP_PROSTOR,DATUM '#13+
              'where DATUM.DATUM >= :DAT_OD AND '+
              '      DATUM.DATUM <= :DAT_DO AND '+
              '      DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 AND '#13+
              '      (TIP_PROSTOR.KATEGORIJA_ID = 0 OR 0 = 0) AND '#13+
              '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND '#13+
              '      ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '#13+
              '      ZAKUP.DATUM_DO > :DAT_OD AND '#13+
              '      ZAKUP.DATUM_OD <= :DAT_DO AND '#13+
              '      ZAKUP.OBRAT_ID = :Obrat '#13+
              'group by ZAKUP.POGODBA_ID,ZAKUP.PARTNER_ID,ZAKUP.TIP_PROSTOR_ID,TIP_PROSTOR.KATEGORIJA_ID,DATUM.DATUM '#13+
              ') where KOLIKO_S>0 '#13+
              'union all '#13+
              'SELECT I.DATUM,R.POGODBA_ID,R.PARTNER_ID,R.TIP_PROSTORA,R.KATEGORIJA_ID,SUM(R.KOLIKO_S) KOLIKO_S '#13+
              'FROM ( '#13+
              'select POGODBA_ID,PARTNER_ID, TIP_PROSTORA, KATEGORIJA_ID, '#13+
              '       DATUM_ZAC,DATUM_KON, '#13+
              '       -sum(KOLIKO_S) as KOLIKO_S '#13+
              'from ( '#13+
              'select REZERVACIJA.POGODBA_ID,REZERV_DOLOCILA.PARTNER_ID, REZERV_DOLOCILA.TIP_PROSTORA, TIP_PROSTOR.KATEGORIJA_ID, '#13+
              '       REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON, '#13+
              '       trunc( (REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB) * '#13+
              '              REZERV_DOLOCILA.KOLIKO_SOB / REZERV_DOLOCILA.KOLIKO_OSEB '#13+
              '             ) as KOLIKO_S '#13+
              'from TIP_PROSTOR,REZERVACIJA,REZERV_DOLOCILA '#13+
              'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '#13+
              '      REZERVACIJA.POGODBA_ID<>0 and '#13+
              '      (TIP_PROSTOR.KATEGORIJA_ID = 0 OR 0 = 0) AND '#13+
              '      nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '#13+
              '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '#13+
              '      REZERV_DOLOCILA.DATUM_KON > :DAT_OD AND '#13+
              '      REZERV_DOLOCILA.DATUM_ZAC <= :DAT_DO AND '#13+
              '      REZERV_DOLOCILA.DATUM_ZAC >= Trunc(SysDate) AND '#13+
              '      REZERV_DOLOCILA.OBRAT_ID = :Obrat AND '#13+
              '      nvl(REZERV_DOLOCILA.STATUS,'' '') <> ''S'' '#13+
              ') '#13+
              'where KOLIKO_S>0 '#13+
              'group by POGODBA_ID,PARTNER_ID,TIP_PROSTORA,KATEGORIJA_ID,DATUM_ZAC,DATUM_KON '#13+
              ' union all '#13+
              'select REZERVACIJA.POGODBA_ID,PRIJAVA.SKUPINA_ID PARTNER_ID, PREMESTITEV.TIP_PROSTOR_ID TIP_PROSTORA, TIP_PROSTOR.KATEGORIJA_ID, '#13+
              '       trunc(PREMESTITEV.DAT_ZAC) DATUM_ZAC,PREMESTITEV.DAT_KON DATUM_KON, '#13+
              '       -count(distinct PREMESTITEV.PROSTOR_ID) as KOLIKO_S '#13+
              'from TIP_PROSTOR,PRIJAVA,PREMESTITEV,REZERVACIJA '#13+
              'where REZERVACIJA.POGODBA_ID<>0 and '#13+
              '      PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '#13+
              '      PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID and '#13+
              '      (TIP_PROSTOR.KATEGORIJA_ID = 0 OR 0 = 0) AND '#13+
              '      PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '#13+
              '      PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '#13+
              '      PREMESTITEV.DAT_KON > :DAT_OD AND '#13+
              '      trunc(PREMESTITEV.DAT_ZAC) <= :DAT_DO AND '#13+
              '      PREMESTITEV.VRSTA_STORITVE=3 AND '#13+
              '      PREMESTITEV.STATUS=''A'' AND '#13+
              '      PREMESTITEV.OBRAT_ID = :Obrat AND '#13+
              '      PREMESTITEV.PRIJAVLJEN=''D'' '#13+
              'group by REZERVACIJA.POGODBA_ID,PRIJAVA.SKUPINA_ID, PREMESTITEV.TIP_PROSTOR_ID, TIP_PROSTOR.KATEGORIJA_ID, '#13+
              '       trunc(PREMESTITEV.DAT_ZAC),PREMESTITEV.DAT_KON '#13+
              ') R, ( '#13+
              'SELECT DATUM '#13+
              'FROM DATUM '#13+
              'where DATUM >= :DAT_OD AND '#13+
              '      DATUM <= :DAT_DO '#13+
              ') I '#13+
              'WHERE I.DATUM BETWEEN R.DATUM_ZAC AND R.DATUM_KON-1 '#13+
              'GROUP BY I.DATUM,R.POGODBA_ID,R.PARTNER_ID,R.TIP_PROSTORA,R.KATEGORIJA_ID '#13+
              ') '#13+
              'group by DATUM, POGODBA_ID,PARTNER_ID '+//, TIP_PROSTOR_ID, KATEGORIJA_ID '#13+
              ') '#13+
              'where KOLIKO_S>0 '#13+
//              '  and TIP_PROSTOR_ID >= :TIP_OD '#13+
//              '  and TIP_PROSTOR_ID <= :TIP_DO '#13+
              ' ) '#13+
          'group by DATUM '+//, TIP_PROSTOR_ID '#13+
          ') ZAK  on INV.TIP_PROSTOR_ID=ZAK.TIP_PROSTOR_ID '#13+
               ' and INV.DATUM = ZAK.DATUM '
      else
        Result := ' left outer join ('+
          'select DATUM, TIP_PROSTOR_ID, Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S),0) KOLIKO from ( '#13+
              'select * from ( '#13+
              'select DATUM, PARTNER_ID, TIP_PROSTOR_ID, KATEGORIJA_ID, sum(KOLIKO_S) KOLIKO_S from ( '#13+
              'select * from ( '#13+
              'select DATUM.DATUM, ZAKUP.POGODBA_ID,ZAKUP.PARTNER_ID, ZAKUP.TIP_PROSTOR_ID, TIP_PROSTOR.KATEGORIJA_ID, '#13+
              '       sum(Decode(Sign(DATUM.DATUM - Trunc(SysDate) - ZAKUP.OPCIJA + 1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S '#13+
              'from ZAKUP,TIP_PROSTOR,DATUM '#13+
              'where DATUM.DATUM >= :DAT_OD AND '+
              '      DATUM.DATUM <= :DAT_DO AND '+
              '      DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 AND '#13+
              '      (TIP_PROSTOR.KATEGORIJA_ID = 0 OR 0 = 0) AND '#13+
              '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND '#13+
              '      ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '#13+
              '      ZAKUP.DATUM_DO > :DAT_OD AND '#13+
              '      ZAKUP.DATUM_OD <= :DAT_DO AND '#13+
              '      ZAKUP.OBRAT_ID = :Obrat '#13+
              'group by ZAKUP.POGODBA_ID,ZAKUP.PARTNER_ID,ZAKUP.TIP_PROSTOR_ID,TIP_PROSTOR.KATEGORIJA_ID,DATUM.DATUM '#13+
              ') where KOLIKO_S>0 '#13+
              'union all '#13+
              'SELECT I.DATUM,R.POGODBA_ID,R.PARTNER_ID,R.TIP_PROSTORA,R.KATEGORIJA_ID,SUM(R.KOLIKO_S) KOLIKO_S '#13+
              'FROM ( '#13+
              'select POGODBA_ID,PARTNER_ID, TIP_PROSTORA, KATEGORIJA_ID, '#13+
              '       DATUM_ZAC,DATUM_KON, '#13+
              '       -sum(KOLIKO_S) as KOLIKO_S '#13+
              'from ( '#13+
              'select REZERVACIJA.POGODBA_ID,REZERV_DOLOCILA.PARTNER_ID, REZERV_DOLOCILA.TIP_PROSTORA, TIP_PROSTOR.KATEGORIJA_ID, '#13+
              '       REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON, '#13+
              '       trunc( (REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB) * '#13+
              '              REZERV_DOLOCILA.KOLIKO_SOB / REZERV_DOLOCILA.KOLIKO_OSEB '#13+
              '             ) as KOLIKO_S '#13+
              'from TIP_PROSTOR,REZERVACIJA,REZERV_DOLOCILA '#13+
              'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '#13+
              '      REZERVACIJA.POGODBA_ID<>0 and '#13+
              '      (TIP_PROSTOR.KATEGORIJA_ID = 0 OR 0 = 0) AND '#13+
              '      nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '#13+
              '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '#13+
              '      REZERV_DOLOCILA.DATUM_KON > :DAT_OD AND '#13+
              '      REZERV_DOLOCILA.DATUM_ZAC <= :DAT_DO AND '#13+
              '      REZERV_DOLOCILA.DATUM_ZAC >= Trunc(SysDate) AND '#13+
              '      REZERV_DOLOCILA.OBRAT_ID = :Obrat AND '#13+
              '      nvl(REZERV_DOLOCILA.STATUS,'' '') <> ''S'' '#13+
              ') '#13+
              'where KOLIKO_S>0 '#13+
              'group by POGODBA_ID,PARTNER_ID,TIP_PROSTORA,KATEGORIJA_ID,DATUM_ZAC,DATUM_KON '#13+
              ' union all '#13+
              'select REZERVACIJA.POGODBA_ID,PRIJAVA.SKUPINA_ID PARTNER_ID, REZERV_DOLOCILA.TIP_PROSTORA, TIP_PROSTOR.KATEGORIJA_ID, '#13+
              '       trunc(PREMESTITEV.DAT_ZAC) DATUM_ZAC,PREMESTITEV.DAT_KON DATUM_KON, '#13+
              '       -count(distinct PREMESTITEV.PROSTOR_ID) as KOLIKO_S '#13+
              'from TIP_PROSTOR,PRIJAVA,PREMESTITEV,REZERVACIJA,REZERV_DOLOCILA '#13+
              'where REZERVACIJA.POGODBA_ID<>0 and '#13+
              '      PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '#13+
              '      PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID and '#13+
              '      (TIP_PROSTOR.KATEGORIJA_ID = 0 OR 0 = 0) AND '#13+
//              '      PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AND '#13+
//              '      PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND '#13+
              '      nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA AND '#13+
              '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID AND '#13+
              '      PRIJAVA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID and '#13+
              '      PRIJAVA.POSTAVKA_ID = REZERV_DOLOCILA.DOLOCILO_ID and '#13+
              '      PREMESTITEV.DAT_KON > :DAT_OD AND '#13+
              '      trunc(PREMESTITEV.DAT_ZAC) <= :DAT_DO AND '#13+
              '      PREMESTITEV.VRSTA_STORITVE=3 AND '#13+
              '      PREMESTITEV.STATUS=''A'' AND '#13+
              '      PREMESTITEV.OBRAT_ID = :Obrat AND '#13+
              '      PREMESTITEV.PRIJAVLJEN=''D'' '#13+
              'group by REZERVACIJA.POGODBA_ID,PRIJAVA.SKUPINA_ID, REZERV_DOLOCILA.TIP_PROSTORA, TIP_PROSTOR.KATEGORIJA_ID, '#13+
              '       trunc(PREMESTITEV.DAT_ZAC),PREMESTITEV.DAT_KON '#13+
              ') R, ( '#13+
              'SELECT DATUM '#13+
              'FROM DATUM '#13+
              'where DATUM >= :DAT_OD AND '#13+
              '      DATUM <= :DAT_DO '#13+
              ') I '#13+
              'WHERE I.DATUM BETWEEN R.DATUM_ZAC AND R.DATUM_KON-1 '#13+
              'GROUP BY I.DATUM,R.POGODBA_ID,R.PARTNER_ID,R.TIP_PROSTORA,R.KATEGORIJA_ID '#13+
              ') '#13+
              'group by DATUM, POGODBA_ID,PARTNER_ID, TIP_PROSTOR_ID, KATEGORIJA_ID '#13+
              ') '#13+
              'where KOLIKO_S>0 '#13+
              '  and TIP_PROSTOR_ID >= :TIP_OD '#13+
              '  and TIP_PROSTOR_ID <= :TIP_DO '#13+
              ' ) '#13+
          'group by DATUM, TIP_PROSTOR_ID '#13+
          ') ZAK  on INV.TIP_PROSTOR_ID=ZAK.TIP_PROSTOR_ID '#13+
               ' and INV.DATUM = ZAK.DATUM ';
(* OLD
      Result :=
        'select DATUM, TIP_PROSTOR_ID, Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S),0) KOLIKO from ( '#13+
        'select * from ( '#13+
        'select INVERTI.DATUM, ZAKUP.TIP_PROSTOR_ID, '#13+
        '       sum(Decode(Sign(INVERTI.DATUM-Trunc(SysDate)-ZAKUP.OPCIJA+1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S '#13+
        'from ZAKUP,INVERTI '#13+
        'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID='+IntToStr(TipProstora)+' and inverti.OBRAT_ID = :OBRAT AND '#13+
        '      inverti.datum >= :DAT_OD AND '#13+
        '      inverti.datum <= :DAT_DO AND '#13+
        '      ZAKUP.DATUM_DO >= :DAT_OD AND '#13+
        '      ZAKUP.DATUM_OD <= :DAT_DO AND '#13+
//        '      nvl(ZAKUP.PROSTOR_ID,0) = 0 and '#13+
        '      ZAKUP.OBRAT_ID = :OBRAT AND '#13+
        '      ZAKUP.TIP_PROSTOR_ID >= :TIP_OD AND '#13+
        '      ZAKUP.TIP_PROSTOR_ID <= :TIP_DO AND '#13+
        '      INVERTI.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 '#13+
        'group by ZAKUP.TIP_PROSTOR_ID,INVERTI.DATUM '#13+
        ') where KOLIKO_S>0 '#13+
        'union all '#13+
        'select INVERTI.DATUM, REZERV_DOLOCILA.TIP_PROSTORA, '#13+
        '       -sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S '#13+
        'from REZERV_DOLOCILA,REZERVACIJA,INVERTI '#13+
        'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID='+IntToStr(TipProstora)+' and inverti.OBRAT_ID = :OBRAT AND '#13+
        '      inverti.datum >= :DAT_OD AND '#13+
        '      inverti.datum <= :DAT_DO AND '#13+
        '      REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID AND inverti.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) and '#13+
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '#13+
        '      REZERV_DOLOCILA.DATUM_KON >= :DAT_OD AND '#13+
        '      REZERV_DOLOCILA.DATUM_ZAC <= :DAT_DO AND '#13+
        '      REZERV_DOLOCILA.OBRAT_ID = :OBRAT AND '#13+
        '      REZERV_DOLOCILA.TIP_PROSTORA >= :TIP_OD AND '#13+
        '      REZERV_DOLOCILA.TIP_PROSTORA <= :TIP_DO AND '#13+
        '      nvl(REZERV_DOLOCILA.STATUS,'' '') <> ''S'' AND '#13+
        '      INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 '#13+
        'group by REZERV_DOLOCILA.TIP_PROSTORA,INVERTI.DATUM '#13+
        ') '#13+
        'group by DATUM, TIP_PROSTOR_ID '#13+
        ') ZAK  '#13+
        'where INV.TIP_PROSTOR_ID=ZAK.TIP_PROSTOR_ID(+) '#13+
        '  and INV.DATUM = ZAK.DATUM(+) ';  *)

    except
    end;
  end;

  function StavekZaZakupSum_S : string;
  begin
    Result := '';
    try
      Result :=
        'select DATUM, sum(KOLIKO_S) KOLIKO from ( '#13+
        'select * from ( '#13+
        'select INVERTI.DATUM, ZAKUP.TIP_PROSTOR_ID, '#13+
        '       sum(Decode(Sign(INVERTI.DATUM-Trunc(SysDate)-ZAKUP.OPCIJA+1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S '#13+
        'from ZAKUP,INVERTI '#13+
        'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID='+IntToStr(TipProstora)+' and inverti.OBRAT_ID = :OBRAT AND '#13+
        '      inverti.datum >= :DAT_OD AND '#13+
        '      inverti.datum <= :DAT_DO AND '#13+
        '      ZAKUP.DATUM_DO > :DAT_OD AND '#13+
        '      ZAKUP.DATUM_OD <= :DAT_DO AND '#13+
//        '      nvl(ZAKUP.PROSTOR_ID,0) = 0 and '#13+
        '      ZAKUP.OBRAT_ID = :OBRAT AND '#13+
        '      ZAKUP.TIP_PROSTOR_ID >= :TIP_OD AND '#13+
        '      ZAKUP.TIP_PROSTOR_ID <= :TIP_DO AND '#13+
        '      INVERTI.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 '#13+
        'group by ZAKUP.TIP_PROSTOR_ID,INVERTI.DATUM '#13+
        ') where KOLIKO_S>0 '#13+
        'union all '#13+
        'select INVERTI.DATUM, REZERV_DOLOCILA.TIP_PROSTORA, '#13+
        '       -sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S '#13+
        'from REZERV_DOLOCILA,REZERVACIJA,INVERTI '#13+
        'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID='+IntToStr(TipProstora)+' and inverti.OBRAT_ID = :OBRAT AND '#13+
        '      inverti.datum >= :DAT_OD AND '#13+
        '      inverti.datum <= :DAT_DO AND '#13+
        '      REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID AND inverti.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) and '#13+
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '#13+
        '      REZERV_DOLOCILA.DATUM_KON > :DAT_OD AND '#13+
        '      REZERV_DOLOCILA.DATUM_ZAC <= :DAT_DO AND '#13+
//        '      REZERV_DOLOCILA.DATUM_ZAC >= Trunc(SysDate) AND '#13+
        '      REZERV_DOLOCILA.OBRAT_ID = :OBRAT AND '#13+
        '      REZERV_DOLOCILA.TIP_PROSTORA >= :TIP_OD AND '#13+
        '      REZERV_DOLOCILA.TIP_PROSTORA = :TIP_DO AND '#13+
        '      nvl(REZERV_DOLOCILA.STATUS,'' '') <> ''S'' AND '#13+
        '      INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 '#13+
        'group by REZERV_DOLOCILA.TIP_PROSTORA,INVERTI.DATUM '#13+
        ') '#13+
        'group by DATUM '#13+
        ') ZAK  '#13+
        'where INV.DATUM = ZAK.DATUM(+) ';

    except
    end;
  end;

  function StavekZaZakupSum_L : string;
  begin
    Result := '';
    try
      Result :=
        'select sum(KOLIKO_S*TIP.ST_LEZISC) KOLIKO from ( '#13+
        'select * from ( '#13+
        'select ZAKUP.TIP_PROSTOR_ID, '#13+
        '       sum(Decode(Sign(INVERTI.DATUM-Trunc(SysDate)-ZAKUP.OPCIJA+1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S '#13+
        'from ZAKUP,INVERTI '#13+
        'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID='+IntToStr(TipProstora)+' and inverti.OBRAT_ID = :OBRAT AND '#13+
        '      inverti.datum >= :DAT_OD AND '#13+
        '      inverti.datum <= :DAT_OD AND '#13+
        '      ZAKUP.DATUM_DO > :DAT_OD AND '#13+
        '      ZAKUP.DATUM_OD <= :DAT_OD AND '#13+
//        '      nvl(ZAKUP.PROSTOR_ID,0) = 0 and '#13+
        '      ZAKUP.OBRAT_ID = :OBRAT AND '#13+
        '      INVERTI.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 '#13+
        'group by ZAKUP.TIP_PROSTOR_ID '#13+
        ') where KOLIKO_S>0 '#13+
        'union all '#13+
        'select REZERV_DOLOCILA.TIP_PROSTORA, '#13+
        '       -sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S '#13+
        'from REZERV_DOLOCILA,REZERVACIJA,INVERTI '#13+
        'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID='+IntToStr(TipProstora)+' and inverti.OBRAT_ID = :OBRAT AND '#13+
        '      inverti.datum >= :DAT_OD AND '#13+
        '      inverti.datum <= :DAT_OD AND '#13+
        '      REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID AND inverti.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) and '#13+
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '#13+
        '      REZERV_DOLOCILA.DATUM_KON > :DAT_OD AND '#13+
        '      REZERV_DOLOCILA.DATUM_ZAC <= :DAT_OD AND '#13+
//        '      REZERV_DOLOCILA.DATUM_ZAC >= Trunc(SysDate) AND '#13+
        '      REZERV_DOLOCILA.OBRAT_ID = :OBRAT AND '#13+
        '      nvl(REZERV_DOLOCILA.STATUS,'' '') <> ''S'' AND '#13+
        '      INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1 '#13+
        'group by REZERV_DOLOCILA.TIP_PROSTORA,INVERTI.DATUM '#13+
        ') ZK, '#13+
        '(select TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.ST_LEZISC from TIP_PROSTOR) TIP '#13+
        ' where  ZK.TIP_PROSTOR_ID=TIP.TIP_PROSTOR_ID '#13+
        ') ZAK  ';

    except
    end;
  end;

  function StavekZaPonudbe : string;
  begin
    Result := '';
    try
        Result := ' left outer join ('+
          'select DATUM, TIP_PROSTOR_ID, Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S),0) KOLIKO from ( '#13+
                    'select RD.OBRAT_ID, '+
                    '       DATUM.DATUM, '+
                    '       RD.TIP_PROSTORA as TIP_PROSTOR_ID, '+
                    '       sum(RD.KOLIKO_SOB '+
                    '           - round (case when RD.KORISTI_OSEB > RD.KOLIKO_OSEB then RD.KOLIKO_OSEB else RD.KORISTI_OSEB end '+
                    '                    / (RD.KOLIKO_OSEB / RD.KOLIKO_SOB) '+
                    '                   ) '+
                    '           ) KOLIKO_S '+
                    'from DATUM, '+
                    '     REZERV_DOLOCILA RD '+
                    '     inner join REZERVACIJA R on R.REZERVACIJA_ID = RD.REZERVACIJA_ID '+
                    '                             and R.STATUS in (''U'') '+
                    'where coalesce(RD.STATUS,'' '') <> ''S'' '+
                    '  and RD.VRSTA_PROSTORA = 0 '+
                    '  and RD.OBRAT_ID = :OBRAT '+
                    '  and RD.DATUM_KON >= :DAT_OD '+
                    '  and RD.DATUM_ZAC <= :DAT_DO '+
                    '  and RD.DATUM_ZAC >= TRUNC(SYSDATE) '+
                    '  and DATUM.DATUM between RD.DATUM_ZAC AND RD.DATUM_KON-1 '+
                    '  and DATUM.DATUM between :DAT_OD and :DAT_DO '+
                    'group by RD.OBRAT_ID, DATUM.DATUM, RD.TIP_PROSTORA '+
              ' ) '#13+
          'group by DATUM, TIP_PROSTOR_ID '#13+
          ') PON  on INV.TIP_PROSTOR_ID = PON.TIP_PROSTOR_ID '#13+
               ' and INV.DATUM = PON.DATUM ';

    except
    end;
  end;

  function StavekZaBlokirane: string;
  begin
    Result := '';
    try
      if MsSql then
        Result := ' left outer join ('+
                      'select DATUM, TIP_PROSTOR_ID, '+
                      '       cast(COUNT(BS.PROSTOR_ID) as float) KOLIKO '+
                      'from DATUM, BLOKIRANE_SOBE BS '+
                      'where BS.OBRAT_ID = :OBRAT '+
                      '  and BS.VRSTA_PROSTORA = 0 '+
                      '  and ( (BS.OBLIKA=0 AND BS.DATUM_ZAC >= CONVERT(date, GetDate()) ) OR (BS.OBLIKA=1) ) '+
                      '  and DATUM.DATUM between BS.DATUM_ZAC AND BS.DATUM_KON-1 '+
                      '  and DATUM.DATUM between :DAT_OD and :DAT_DO '+
                      'group by DATUM, TIP_PROSTOR_ID '+
                    ') BLOK  on INV.TIP_PROSTOR_ID = BLOK.TIP_PROSTOR_ID '+
                          ' and INV.DATUM = BLOK.DATUM '
      else
        Result := ' left outer join ('+
                      'select DATUM, TIP_PROSTOR_ID, '+
                      '       COUNT(BS.PROSTOR_ID) KOLIKO '+
                      'from DATUM, BLOKIRANE_SOBE BS '+
                      'where BS.OBRAT_ID = :OBRAT '+
                      '  and BS.VRSTA_PROSTORA = 0 '+
                      '  and ( (BS.OBLIKA=0 AND BS.DATUM_ZAC >= TRUNC(SYSDATE) ) OR (BS.OBLIKA=1) ) '+
                      '  and DATUM.DATUM between BS.DATUM_ZAC AND BS.DATUM_KON-1 '+
                      '  and DATUM.DATUM between :DAT_OD and :DAT_DO '+
                      'group by DATUM, TIP_PROSTOR_ID '+
                    ') BLOK  on INV.TIP_PROSTOR_ID = BLOK.TIP_PROSTOR_ID '+
                          ' and INV.DATUM = BLOK.DATUM ';

    except
    end;
  end;

  procedure KontrolirajKapacitete;
  var
    OK,CurrOK : boolean;
    CurrTip : LongInt;
  begin
    with dmListe do begin
      OK := false;

      sqlInverti.DisableControls;
      sqlInverti.First;

      while (not sqlInverti.Eof) AND (not OK) do begin

        CurrTip := sqlInvertiTIP_PROSTOR_ID.AsInteger;
        CurrOK := true;

        while (not sqlInverti.Eof) AND
              (CurrTip=sqlInvertiTIP_PROSTOR_ID.AsInteger) do begin

          if CurrOK AND (sqlInvertiF_S.AsInteger < StevSob) {(sqlInvertiSTPROSTO.AsInteger < StevSob)} then
            CurrOK := false;

          sqlInverti.Next;
        end;

        if not OK then
          OK := CurrOK;
      end;


      if OK then begin
        lblKapacitete.Caption := PrevedenTekst(Prosto_kap_str); {  'PROSTO';}
        lblKapacitete.Font.Color := clWindowText;
      end
      else begin
        lblKapacitete.Caption := PrevedenTekst('NI '+Prosto_kap_str);
        lblKapacitete.Font.Color := clRed;
      end;

      sqlInverti.First;
      sqlInverti.EnableControls;
    end;
  end;


var
  Stavek : string;
begin
  Racunaj := false;

  with dmListe do begin
    if Prevedi_prm then begin
      if rgPrikaz.ItemIndex = 0 then begin
        if btnMinProsto.Down then
          pnlNaslov.Caption := PrevedenTekst('MINIMALAN BROJ SLOBODNIH SOBA V RAZDOBLJU')
        else
          pnlNaslov.Caption := PrevedenTekst('ZAUZETOST PREMA TIPU PROSTORA - SOBE');
        Label7.Caption := PrevedenTekst('Broj soba');
      end
      else begin
        if btnMinProsto.Down then
          pnlNaslov.Caption := PrevedenTekst('MINIMALAN BROJ SLOBODNIH SOBA V RAZDOBLJU')
        else
          pnlNaslov.Caption := PrevedenTekst('ZAUZETOST PREMA TIPU PROSTORA - LEŽIŠTA');
        Label7.Caption := PrevedenTekst('Broj ležišta');
      end;
    end
    else begin
      if rgPrikaz.ItemIndex = 0 then begin
        if btnMinProsto.Down then
          pnlNaslov.Caption := PrevedenTekst('MINIMALNO ŠTEVILO PROSTIH SOB V OBDOBJU')
        else
          pnlNaslov.Caption := PrevedenTekst('ZASEDENOST PO TIPIH PROSTOROV - SOBE');
        Label7.Caption := PrevedenTekst('Število sob');
      end
      else begin
        if btnMinProsto.Down then
          pnlNaslov.Caption := PrevedenTekst('MINIMALNO ŠTEVILO PROSTIH LEŽIŠÈ V OBDOBJU')
        else
          pnlNaslov.Caption := PrevedenTekst('ZASEDENOST PO TIPIH PROSTOROV - LEŽIŠÈA');
        Label7.Caption := PrevedenTekst('Število ležišè');
      end;
    end;

    CurrDatum := 0;

    if not cbKapacitete.Checked then begin
      sqlOpomnik.Close;
      sqlOpomnik.paramByName('Datum').AsDateTime := dmListe.DatumOd;
      sqlOpomnik.paramByName('DatumDo').AsDateTime := dmListe.DatumDo;
      sqlOpomnik.paramByName('Obrat').asInteger := IzbraniObrat;
      sqlOpomnik.Open;
    end;

    sqlInverti.Close;

    OdTipa := 1;
    DoTipa := 99999;

    if rgTip_Prostor.ItemIndex <> 0 then begin
      if (Tip_prostor_od<>0) OR (Tip_prostor_do<>0) then begin
        if (Tip_prostor_od<>0) then
          OdTipa := Tip_prostor_od
        else
          OdTipa := Tip_prostor_do;
        if (Tip_prostor_do<>0) then
          DoTipa := Tip_prostor_do
        else
          DoTipa := Tip_prostor_od;
      end
      else begin
        OdTipa := 1;
        DoTipa := 99999;
      end;
    end;

    if rgPrikaz.ItemIndex = 0 then begin       { sobe }

      if PrikazTP_MZ_OK then begin
        {sqlInverti.sql.Text := sqlInverti_MZ.sql.Text;}
        if rgTip_Prostor.ItemIndex = 0 then
          sqlInverti.sql.Text := Stavek_MZ_all
        else
          sqlInverti.sql.Text := Stavek_MZ_tip;


       if ZasedTP_Blok_prm then
         sqlInverti.sql.Text :=
            'select I.OBRAT_ID, I.DATUM, I.TIP_PROSTOR_ID,I.SORT_ID, '+
            '       I.NAZIVTIPA, I.KAPACITETA, I.KAPACITETA_L, '+
            '       I.Z_S, '+
            '       I.Z_M, I.Z_Z, '+
            '       I.P_S, '+
            '       I.P_M, I.P_Z, '+
            '       I.R_S + COUNT(BS.PROSTOR_ID) AS R_S, '+
            '       I.R_M, I.R_Z, '+
            '       I.F_S - COUNT(BS.PROSTOR_ID) AS F_S, '+
            '       I.F_M, I.F_Z '+
            'from ( '+
           sqlInverti.sql.Text +
            ') I  LEFT OUTER JOIN BLOKIRANE_SOBE BS '+
            '                ON BS.OBRAT_ID = I.OBRAT_ID '+
            '                  AND BS.TIP_PROSTOR_ID =  I.TIP_PROSTOR_ID '+
            '                  AND BS.VRSTA_PROSTORA = 0 '+
            '                  AND I.DATUM BETWEEN BS.DATUM_ZAC AND BS.DATUM_KON-1 '+
            '                  AND ( (BS.OBLIKA=0 AND BS.DATUM_ZAC >= TRUNC(SYSDATE)) OR (BS.OBLIKA=1) ) '+
            'GROUP BY I.OBRAT_ID, I.DATUM, I.TIP_PROSTOR_ID,I.SORT_ID, '+
            '        I.NAZIVTIPA, I.KAPACITETA, I.KAPACITETA_L, '+
            '        I.Z_S, '+
            '        I.Z_M, I.Z_Z, '+
            '        I.P_S, '+
            '        I.P_M, I.P_Z, '+
            '        I.R_S, '+
            '        I.R_M, I.R_Z, '+
            '        I.F_S, '+
            '        I.F_M, I.F_Z';

      end
// Igor 21.10.2013 >>
      else if ZasedTP_Blok_prm then
        sqlInverti.sql.Text := sqlInverti_sob_blok.sql.Text
      else
        sqlInverti.sql.Text := sqlInverti_sob.sql.Text;

      if ZasedTP_Blok_prm then
        sqlInverti_sum.sql.Text := sqlInv_sum_sob_blok.sql.Text
      else
        sqlInverti_sum.sql.Text := sqlInv_sum_sob.sql.Text;    {INVERTI.KAPACITETA_L ==> (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)}
// Igor 21.10.2013 <<

    end
    else begin                                 { ležišèa }
      sqlInverti.sql.Text := sqlInverti_lez.sql.Text;
      sqlInverti_sum.sql.Text := sqlInv_sum_lez.sql.Text;
    end;

//    if cbZakup.Checked then begin
//      sqlInverti.sql.Text := 'select INV.*,nvl(ZAK.KOLIKO,0) as Z from ( '+
//                              sqlInverti.sql.Text +
//                             ') INV, ( '+
//                             StavekZaZakup;
//    end
//    else begin
//      sqlInverti.sql.Text := 'select INV.*, 0.0 as Z from ( '+
//                              sqlInverti.sql.Text +
//                             ') INV ';
//    end;

    Stavek := 'select INV.*,';

    if cbZakup.Checked then
      Stavek := Stavek + 'coalesce(ZAK.KOLIKO,0) as Z, '
    else
      Stavek := Stavek + '0.0 as Z, ';

    if cbBlokirane.Checked then
      Stavek := Stavek + 'coalesce(BLOK.KOLIKO,0) as B, '
    else
      Stavek := Stavek + '0.0 as B, ';

    if cbPonudbe.Checked then
      Stavek := Stavek + 'coalesce(PON.KOLIKO,0) as PON '
    else
      Stavek := Stavek + '0.0 as PON ';

    Stavek := Stavek + ' from ('+sqlInverti.sql.Text+') INV ';

    if cbZakup.Checked then
      Stavek := Stavek + StavekZaZakup;

    if cbBlokirane.Checked then
      Stavek := Stavek + StavekZaBlokirane;

    if cbPonudbe.Checked then
      Stavek := Stavek + StavekZaPonudbe;

    sqlInverti.sql.Text := Stavek;

    case rgOblika.ItemIndex of
      0 : if Tip_prostor_sort_prm then
            sqlInverti.sql.Text := sqlInverti.sql.Text + 'ORDER BY INV.DATUM,INV.SORT_ID'
          else
            sqlInverti.sql.Text := sqlInverti.sql.Text + 'ORDER BY INV.DATUM,INV.TIP_PROSTOR_ID';
      1 : if Tip_prostor_sort_prm then
            sqlInverti.sql.Text := sqlInverti.sql.Text + 'ORDER BY INV.SORT_ID,INV.DATUM'
          else
            sqlInverti.sql.Text := sqlInverti.sql.Text + 'ORDER BY INV.TIP_PROSTOR_ID,INV.DATUM';
    end;

    sqlInverti.paramByName('obrat').AsInteger:=IzbraniObrat;
    sqlInverti.paramByName('dat_od').AsDateTime:=dmListe.DatumOd;
    sqlInverti.paramByName('dat_do').AsDateTime:=dmListe.DatumDo;

    if not ((dmListe.Sob_lez=0) AND (PrikazTP_MZ_OK) AND (rgTip_Prostor.ItemIndex = 0) AND (not cbZakup.Checked)) then begin
      sqlInverti.paramByName('tip_od').AsInteger:=OdTipa;
      sqlInverti.paramByName('tip_do').AsInteger:=DoTipa;
    end;

    sqlInverti.Open;


    if ObdelajZakup_prm AND (not MSSql) then begin
      sqlZakup.Close;
      sqlZakup.paramByName('Obrat').AsInteger := IzbraniObrat;
      sqlZakup.ParamByName('Kat').asinteger:=0;
//      sqlZakup.ParamByName('TipP').AsInteger := TipProstora;
      sqlZakup.paramByName('Datum').AsDateTime := dmListe.DatumOd;
      sqlZakup.paramByName('DatumDo').AsDateTime := dmListe.DatumDo;

      {  OLD
      sqlZakup.paramByName('obrat').AsInteger:=IzbraniObrat;
      sqlZakup.paramByName('tipP').AsInteger:=TipProstora;
      sqlZakup.paramByName('dat_od').AsDateTime:=dmListe.DatumOd;
      sqlZakup.paramByName('dat_do').AsDateTime:=dmListe.DatumDo;}
      sqlZakup.Open;
    end;

    if (not MSSql) then begin
      sqlPonudbe.Close;
      sqlPonudbe.paramByName('Obrat').AsInteger := IzbraniObrat;
      sqlPonudbe.paramByName('Datum').AsDateTime := dmListe.DatumOd;
      sqlPonudbe.paramByName('DatumDo').AsDateTime := dmListe.DatumDo;
      sqlPonudbe.Open;
    end;

    sqlBlokirane.Close;
    sqlBlokirane.paramByName('Obrat').AsInteger := IzbraniObrat;
    sqlBlokirane.paramByName('Datum').AsDateTime := dmListe.DatumOd;
    sqlBlokirane.paramByName('DatumDo').AsDateTime := dmListe.DatumDo;
    sqlBlokirane.Open;



    if cbKapacitete.Checked then
      KontrolirajKapacitete;


    sqlInverti.DisableControls;
    if btnMinProsto.Down then begin
      dsSqlInverti.DataSet := cdsMinProsto;
      PostaviMinProsto;
    end
    else begin
      dsSqlInverti.DataSet := sqlInverti;
      PostaviCDS;
    end;

    sqlInverti.First;
    sqlInverti.EnableControls;
  end;

  Racunaj := true;
  grdZasedenostRowChanged(Self);
end;

procedure TfrmZasedTipi.edDatumOdExit(Sender: TObject);
begin
  with dmListe do begin
    DatumOd := edDatumOd.Date;

    if DatumDo < DatumOd then begin
      DatumDo := DatumOd;
      edDatumDo.date := DatumDo;
    end;

    if DatumDo - DatumOd > 0 then
      btnMinProsto.Enabled := true
    else begin
      btnMinProsto.Enabled := false;
      btnMinProsto.Down := false;
    end;
  end;
end;

procedure TfrmZasedTipi.edDatumDoExit(Sender: TObject);
begin
  with dmListe do begin
    DatumDo := edDatumDo.Date;

    if DatumDo - DatumOd > 0 then
      btnMinProsto.Enabled := true
    else begin
      btnMinProsto.Enabled := false;
      btnMinProsto.Down := false;
    end;
  end;
end;

procedure TfrmZasedTipi.btnTiskajClick(Sender: TObject);
begin
  try
    if QRZasedTipi = nil then begin
      QRZasedTipi:=TQRZasedTipi.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRZasedTipi');
      Prevedi_formo(16, QRZasedTipi);
    end;

    dmListe.sqlInverti.DisableControls;
    TiskajZasedenostTipi;
    dmListe.sqlInverti.EnableControls;
  finally
    QRZasedTipi.Free;
    QRZasedTipi:=Nil;
  end;
end;

procedure TfrmZasedTipi.cmbTip_prostor_odChange(Sender: TObject);
begin
  Tip_prostor_od := sqlTip_prostorTIP_PROSTOR_ID.AsInteger;
end;

procedure TfrmZasedTipi.cmbTip_prostor_doChange(Sender: TObject);
begin
  Tip_prostor_do := sqlTip_prostorTIP_PROSTOR_ID.AsInteger;
end;

procedure TfrmZasedTipi.rgTip_ProstorClick(Sender: TObject);
begin
  if rgTip_Prostor.ItemIndex = 0 then begin
    cmbTip_prostor_od.Visible := false;
    cmbTip_prostor_do.Visible := false;
    Label6.Visible := false;
    Label13.Visible := false;

    Label14.Visible := false;
    edtKapT.Visible := false;
    edtZasT.Visible := false;
    edtPotT.Visible := false;
    edtZ_PT.Visible := false;
    edtRezT.Visible := false;
    edtProT.Visible := false;
    edtZakT.Visible := false;
  end
  else begin
    cmbTip_prostor_od.Visible := true;
    cmbTip_prostor_do.Visible := true;
    Label6.Visible := true;
    Label13.Visible := true;
    //ActiveControl := cmbTip_prostor_od;
  end;

end;

procedure TfrmZasedTipi.cbKapaciteteClick(Sender: TObject);
begin
  if cbKapacitete.Checked then begin
    Label7.Visible := true;
    edStSob.Visible := true;
    lblKapacitete.Visible := true;
    lblKapacitete.Caption := '';
    //ActiveControl := edStSob;
    btnMinProsto.Down := false;
  end
  else begin
    Label7.Visible := false;
    edStSob.Visible := false;
    lblKapacitete.Visible := false;
    lblKapacitete.Caption := '';
  end;
end;

procedure TfrmZasedTipi.edStSobChange(Sender: TObject);
begin
  try
    StevSob := StrToInt(edStSob.Text);
  except
    //ActiveControl := edStSob;
  end;
end;

procedure TfrmZasedTipi.grdZasedenostEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmZasedTipi.grdZasedenostCalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);

  function JeOpomnik(Dat : TDateTime) : boolean;
  begin
    Result := false;

    if sqlOpomnik.Active then
      Result := sqlOpomnik.Locate('DATUM',Dat,[]);
  end;

begin
  with dmListe do
    if cbKapacitete.Checked then begin
      {if (sqlInvertiSTPROSTO.AsInteger < StevSob) then}
      if (sqlInvertiF_S.AsInteger < StevSob) then
        AFont.Color := clRed;
    end
    else begin
      if (not Highlight) AND (DayOfWeek(sqlInvertiDATUM.AsDateTime) in [1,7]) then
        ABrush.Color := $00D7FFFF
      else if (not Highlight) AND JeOpomnik(sqlInvertiDATUM.AsDateTime) then
        ABrush.Color := $00D7FFFF;    //clInfoBk; //clBtnFace;

    end;
end;

procedure TfrmZasedTipi.btnNovaRezClick(Sender: TObject);
var
  Tip : integer;
  Dan1,Dan2 : TDateTime;
begin
  with dmListe do begin

    if btnMinProsto.Down then begin
      Tip := cdsMinProstoTIP_PROSTOR_ID.AsInteger;
      Dan1 := cdsMinProstoDATUM.AsDateTime;
    end
    else begin
      Tip := sqlInvertiTIP_PROSTOR_ID.AsInteger;
      Dan1 := sqlInvertiDATUM.AsDateTime;
    end;

    if dmListe.DatumOd >= dmListe.DatumDo then begin
      Dan1 := dmListe.DatumOd;
      Dan2 := Dan1 + 1;
    end
    else begin
      Dan1 := dmListe.DatumOd;
      Dan2 := dmListe.DatumDo +1;
    end;

    JeIzPlahte := true;
    Rezervacije.DirektnaRezervacija(IzbraniObrat, Tip, Dan1,Dan2);
//    Rezervacije.DirektnaRezervacija(IzbraniObrat, Tip, Dan1,Dan1 + 1);
  end;

//ActiveControl := grdZasedenost;
  frmZasedTipi.PostaviPregled;
end;

procedure TfrmZasedTipi.grdZasedenostRowChanged(Sender: TObject);
var
  Zakup,Ponudbe,Blokirane : integer;

  function PrikaziMZ(N : Integer; MZ : string) : string;
  begin
    Result := '';
    if N<>0 then begin
      Result := ' ' + IntToStr(N) + MZ;
    end;
  end;

  procedure PostaviSkupaj;
  var
    Kap,
    Z_S,Z_M,Z_Z,
    P_S,P_M,P_Z,
    R_S,R_M,R_Z,
    F_S,F_M,F_Z, Zak : integer;

    function DatumOK : boolean;
    begin
      Result := btnMinProsto.Down OR
                (CurrDatum = cdsMinProstoDATUM.AsDateTime);
    end;

    function TipOK : boolean;
    begin
      Result := (cdsMinProstoTIP_PROSTOR_ID.AsInteger >= OdTipa) AND
                (cdsMinProstoTIP_PROSTOR_ID.AsInteger <= DoTipa);
    end;

  begin
    Kap := 0;
    Z_S := 0; Z_M := 0; Z_Z := 0;
    P_S := 0; P_M := 0; P_Z := 0;
    R_S := 0; R_M := 0; R_Z := 0;
    F_S := 0; F_M := 0; F_Z := 0;
    Zak := 0;

    cdsMinProsto.DisableControls;
    cdsMinProsto.First;

    while not cdsMinProsto.Eof do begin

      if DatumOK AND TipOK then begin

        if (dmListe.Sob_lez=1) OR (not dmListe.PrikazTP_MZ_OK) then begin
          Kap := Kap + cdsMinProstoKAPACITETA.AsInteger;
          Z_S := Z_S + cdsMinProstoSTZASEDENO.AsInteger;
          P_S := P_S + cdsMinProstoSTPOTRJENO.AsInteger;
          R_S := R_S + cdsMinProstoSTREZERVIRANO.AsInteger;
          F_S := F_S + cdsMinProstoSTPROSTO.AsInteger;
          Zak := Zak + cdsMinProstoZAKUP.AsInteger;
        end
        else begin
          Kap := Kap + cdsMinProstoKAPACITETA.AsInteger;
          Z_S := Z_S + cdsMinProstoZ_S.AsInteger;
          Z_M := Z_M + cdsMinProstoZ_M.AsInteger;
          Z_Z := Z_Z + cdsMinProstoZ_Z.AsInteger;
          P_S := P_S + cdsMinProstoP_S.AsInteger;
          P_M := P_M + cdsMinProstoP_M.AsInteger;
          P_Z := P_Z + cdsMinProstoP_Z.AsInteger;
          R_S := R_S + cdsMinProstoR_S.AsInteger;
          R_M := R_M + cdsMinProstoR_M.AsInteger;
          R_Z := R_Z + cdsMinProstoR_Z.AsInteger;
          F_S := F_S + cdsMinProstoF_S.AsInteger-cdsMinProstoZAKUP.AsInteger;
          F_M := F_M + cdsMinProstoF_M.AsInteger;
          F_Z := F_Z + cdsMinProstoF_Z.AsInteger;
          Zak := Zak + cdsMinProstoZAKUP.AsInteger;
        end;


      end;

      cdsMinProsto.Next;
    end;

    cdsMinProsto.First;
    cdsMinProsto.EnableControls;

    if (dmListe.Sob_lez=1) OR (not dmListe.PrikazTP_MZ_OK) then begin
      edtKapT.Text := IntToStr(Kap);
      edtZasT.Text := IntToStr(Z_S);
      edtPotT.Text := IntToStr(P_S);
      edtZ_PT.Text := IntToStr(Z_S+P_S);
      edtRezT.Text := IntToStr(R_S);
      edtProT.Text := IntToStr(F_S);
      edtZakT.Text := IntToStr(Zak);
    end
    else begin
      edtKapT.Text := IntToStr(Kap);
      edtZasT.Text := IntToStr(Z_S)+' '+PrikaziMZ(Z_M,'m')+PrikaziMZ(Z_Z,'z');
      edtPotT.Text := IntToStr(P_S)+' '+PrikaziMZ(P_M,'m')+PrikaziMZ(P_Z,'z');
      edtZ_PT.Text := IntToStr(Z_S+P_S)+' '+PrikaziMZ(Z_M+P_M,'m')+PrikaziMZ(Z_Z+P_Z,'z');
      edtRezT.Text := IntToStr(R_S)+' '+PrikaziMZ(R_M,'m')+PrikaziMZ(R_Z,'z');
      edtProT.Text := IntToStr(F_S)+' '+PrikaziMZ(F_M,'m')+PrikaziMZ(F_Z,'z');
      edtZakT.Text := IntToStr(Zak);
    end;

  end;

begin
  if Racunaj AND (CurrDatum <> dmListe.sqlInvertiDATUM.AsDateTime) then begin
    CurrDatum := dmListe.sqlInvertiDATUM.AsDateTime;

    Label11.Caption := PrevedenTekst('SKUPAJ OBRAT --- ') + DateToStr(dmListe.sqlInvertiDATUM.AsDateTime);

    Zakup := 0;
    if cbZakup.Checked then begin
      if sqlZakup.Locate('DATUM',dmListe.sqlInvertiDATUM.AsDateTime,[]) then begin
        if rgPrikaz.ItemIndex = 1 then
          Zakup := sqlZakupKOLIKO_L.AsInteger
        else
          Zakup := sqlZakupKOLIKO.AsInteger;
      end;
    end;

    Blokirane := 0;
    if cbBlokirane.Checked then begin
      if sqlBlokirane.Locate('DATUM',dmListe.sqlInvertiDATUM.AsDateTime,[]) then begin
        if rgPrikaz.ItemIndex = 1 then
          Blokirane := sqlBlokiraneKOLIKO_L.AsInteger
        else
          Blokirane := sqlBlokiraneKOLIKO.AsInteger;
      end;
    end;

    Ponudbe := 0;
    if cbPonudbe.Checked AND (not MSSql) then begin
      if sqlPonudbe.Locate('DATUM',dmListe.sqlInvertiDATUM.AsDateTime,[]) then begin
        if rgPrikaz.ItemIndex = 1 then
          Ponudbe := sqlPonudbeKOLIKO_L.AsInteger
        else
          Ponudbe := sqlPonudbeKOLIKO.AsInteger;
      end;
    end;


    if (dmListe.Sob_lez=1) OR (not dmListe.PrikazTP_MZ_OK) then begin
      sqlInverti_sum.Close;
      sqlInverti_sum.paramByName('obrat').AsInteger:=IzbraniObrat;
      sqlInverti_sum.paramByName('dat_od').AsDateTime:=dmListe.sqlInvertiDATUM.AsDateTime;
      sqlInverti_sum.Open;

      edtKap.Text := IntToStr(sqlInverti_sumKAPACITETA.AsInteger);
      edtZas.Text := IntToStr(sqlInverti_sumSTZASEDENO.AsInteger);
      edtPot.Text := IntToStr(sqlInverti_sumSTPOTRJENO.AsInteger);
      edtZ_P.Text := IntToStr(sqlInverti_sumSTZAS_REZ.AsInteger);
      edtRez.Text := IntToStr(sqlInverti_sumSTREZERVIRANO.AsInteger);
      edtPro.Text := IntToStr(sqlInverti_sumSTPROSTO.AsInteger - Zakup - Ponudbe - Blokirane);
      edtZak.Text := IntToStr(Zakup);
      edtPonudbe.Text := IntToStr(Ponudbe);
      edtBlokirane.Text := IntToStr(Blokirane);
    end
    else begin
      sqlInv_sum_MZ.Close;
      sqlInv_sum_MZ.paramByName('obrat').AsInteger:=IzbraniObrat;
      sqlInv_sum_MZ.paramByName('dat_od').AsDateTime:=dmListe.sqlInvertiDATUM.AsDateTime;
      sqlInv_sum_MZ.Open;

      edtKap.Text := IntToStr(sqlInv_sum_MZKAPACITETA.AsInteger);
      edtZas.Text := IntToStr(sqlInv_sum_MZZ_S.AsInteger)+' '+PrikaziMZ(sqlInv_sum_MZZ_M.AsInteger,'m')+
                                                              PrikaziMZ(sqlInv_sum_MZZ_Z.AsInteger,'z');
      edtPot.Text := IntToStr(sqlInv_sum_MZP_S.AsInteger)+' '+PrikaziMZ(sqlInv_sum_MZP_M.AsInteger,'m')+
                                                              PrikaziMZ(sqlInv_sum_MZP_Z.AsInteger,'z');
      edtZ_P.Text := IntToStr(sqlInv_sum_MZZ_S.AsInteger+sqlInv_sum_MZP_S.AsInteger)+' '+
                                               PrikaziMZ(sqlInv_sum_MZZ_M.AsInteger+sqlInv_sum_MZP_M.AsInteger,'m')+
                                               PrikaziMZ(sqlInv_sum_MZZ_Z.AsInteger+sqlInv_sum_MZP_Z.AsInteger,'z');
      edtRez.Text := IntToStr(sqlInv_sum_MZR_S.AsInteger)+' '+PrikaziMZ(sqlInv_sum_MZR_M.AsInteger,'m')+
                                                              PrikaziMZ(sqlInv_sum_MZR_Z.AsInteger,'z');
      edtPro.Text := IntToStr(sqlInv_sum_MZF_S.AsInteger - Zakup - Ponudbe - Blokirane)+' '+
                                               PrikaziMZ(sqlInv_sum_MZF_M.AsInteger,'m')+
                                               PrikaziMZ(sqlInv_sum_MZF_Z.AsInteger,'z');
      edtZak.Text := IntToStr(Zakup);
      edtPonudbe.Text := IntToStr(Ponudbe);
      edtBlokirane.Text := IntToStr(Blokirane);
    end;

    if (rgTip_Prostor.ItemIndex = 1) OR (btnMinProsto.Down) then begin
      PostaviSkupaj;
    end;

    Label11.Visible := not btnMinProsto.Down;
    edtKap.Visible := not btnMinProsto.Down;
    edtZas.Visible := not btnMinProsto.Down;
    edtPot.Visible := not btnMinProsto.Down;
    edtZ_P.Visible := not btnMinProsto.Down;
    edtRez.Visible := not btnMinProsto.Down;
    edtPro.Visible := not btnMinProsto.Down;
    edtZak.Visible := (not btnMinProsto.Down) AND (cbZakup.Checked);
    edtPonudbe.Visible := (not btnMinProsto.Down) AND (cbPonudbe.Checked);
    edtBlokirane.Visible := (not btnMinProsto.Down) AND (cbBlokirane.Checked);

    if btnMinProsto.Down then begin
      Label14.Caption := PrevedenTekst('MINIMALNO ŠTEVILO PROSTIH KAPACITET');
      Label14.Visible := true;
      edtKapT.Visible := false;
      edtZasT.Visible := false;
      edtPotT.Visible := false;
      edtZ_PT.Visible := false;
      edtRezT.Visible := false;
      edtProT.Visible := true;
      edtZakT.Visible := false;
    end
    else begin
      Label14.Caption := PrevedenTekst('SKUPAJ TIPI     --- ') + DateToStr(dmListe.sqlInvertiDATUM.AsDateTime);
      Label14.Visible := rgTip_Prostor.ItemIndex = 1;
      edtKapT.Visible := rgTip_Prostor.ItemIndex = 1;
      edtZasT.Visible := rgTip_Prostor.ItemIndex = 1;
      edtPotT.Visible := rgTip_Prostor.ItemIndex = 1;
      edtZ_PT.Visible := rgTip_Prostor.ItemIndex = 1;
      edtRezT.Visible := rgTip_Prostor.ItemIndex = 1;
      edtProT.Visible := rgTip_Prostor.ItemIndex = 1;
//      edtZakT.Visible := (rgTip_Prostor.ItemIndex = 1) AND (cbZakup.Checked);
    end;
  end;
end;

procedure TfrmZasedTipi.rgPrikazClick(Sender: TObject);
begin
  if rgPrikaz.ItemIndex = 0 then
    dmListe.Sob_lez := 0
  else
    dmListe.Sob_lez := 1;

  PostaviPregled;
end;

procedure TfrmZasedTipi.cdsMinProstoCalcFields(DataSet: TDataSet);
var
  S,M,Z,K : integer;

  function PrikaziMZ(N : Integer; MZ : string) : string;
  begin
    Result := '';
    if N<>0 then begin
      Result := ' ' + IntToStr(N) + MZ;
    end;
  end;

begin
  with dmListe do begin
    if (Sob_lez=1) then
      cdsMinProstoZAKUP.AsInteger := cdsMinProstoZ.AsInteger * cdsMinProstoKAPACITETA_L.AsInteger
    else
      cdsMinProstoZAKUP.AsInteger := cdsMinProstoZ.AsInteger;


    if (Sob_lez=1) OR (not PrikazTP_MZ_OK) then begin
      cdsMinProsto['StZasedeno'] := IntToStr(cdsMinProstoZ_S.AsInteger);
      cdsMinProsto['StPotrjeno'] := IntToStr(cdsMinProstoP_S.AsInteger);
      cdsMinProsto['StZas_rez'] := IntToStr(cdsMinProstoZ_S.AsInteger + cdsMinProstoP_S.AsInteger);
      cdsMinProsto['StRezervirano'] := IntToStr(cdsMinProstoR_S.AsInteger);
      cdsMinProsto['StProsto'] := IntToStr(cdsMinProstoF_S.AsInteger-cdsMinProstoZAKUP.AsInteger);
    end
    else begin
      cdsMinProsto['StZasedeno'] := IntToStr(cdsMinProstoZ_S.AsInteger)+' '+PrikaziMZ(cdsMinProstoZ_M.AsInteger,'m')+
                                                                        PrikaziMZ(cdsMinProstoZ_Z.AsInteger,'z');

      cdsMinProsto['StPotrjeno'] := IntToStr(cdsMinProstoP_S.AsInteger)+' '+PrikaziMZ(cdsMinProstoP_M.AsInteger,'m')+
                                                                        PrikaziMZ(cdsMinProstoP_Z.AsInteger,'z');

      cdsMinProsto['StZas_rez'] := IntToStr(cdsMinProstoZ_S.AsInteger + cdsMinProstoP_S.AsInteger)+' '+
                                                    PrikaziMZ(cdsMinProstoZ_M.AsInteger+cdsMinProstoP_M.AsInteger,'m')+
                                                    PrikaziMZ(cdsMinProstoZ_Z.AsInteger+cdsMinProstoP_Z.AsInteger,'z');

      cdsMinProsto['StRezervirano'] := IntToStr(cdsMinProstoR_S.AsInteger)+' '+PrikaziMZ(cdsMinProstoR_M.AsInteger,'m')+
                                                                           PrikaziMZ(cdsMinProstoR_Z.AsInteger,'z');

      cdsMinProsto['StProsto'] := IntToStr(cdsMinProstoF_S.AsInteger-cdsMinProstoZAKUP.AsInteger)+' '+
                                                    PrikaziMZ(cdsMinProstoF_M.AsInteger,'m')+
                                                    PrikaziMZ(cdsMinProstoF_Z.AsInteger,'z');
    end;
  end;
end;

procedure TfrmZasedTipi.btnGibanjeClick(Sender: TObject);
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

end;

procedure TfrmZasedTipi.btnMinProstoClick(Sender: TObject);
begin
  if btnMinProsto.Down then begin
    rgOblika.ItemIndex := 1;
    cbKapacitete.Checked := false;
  end
  else begin
    if (Recepcija_prm = 'PALACE') OR (Recepcija_prm = 'KRKA_ZDR') OR (Recepcija_prm = 'HIT') OR (Recepcija_prm='LARIX') OR (Recepcija_prm = 'OLIMJE') then
      rgOblika.ItemIndex := 0
    else
      rgOblika.ItemIndex := 1;
  end;


  PostaviPregled;
end;

procedure TfrmZasedTipi.rgOblikaClick(Sender: TObject);
begin
  if rgOblika.ItemIndex = 0 then
    btnMinProsto.Down := false;
end;

procedure TfrmZasedTipi.cbZakupClick(Sender: TObject);
begin
  if not InitFrm then begin
    dmListe.sqlInvertiZAKUP.Visible := cbZakup.Checked;
    cdsMinProstoZAKUP.Visible := cbZakup.Checked;
    PostaviVidnostPoljZakupa;
    PostaviPregled;
  end;
end;

procedure TfrmZasedTipi.cbObratChange(Sender: TObject);
begin
  try
    with dmListe do begin
      IzbraniObrat := dmListe.SifraObrataIzPozicije(cbObrat.ItemIndex);

      PrikazTP_MZ_OK := PrikazTP_MZ_prm;

      if PrikazTP_MZ_OK AND ImaObratObracunSob then
        PrikazTP_MZ_OK := false;

      TipProstora := PostaviTipProstora;

      sqlTip_prostor.Close;
      sqlTip_prostor.paramByName('obrat').AsInteger:=IzbraniObrat;
      sqlTip_prostor.paramByName('datum').AsDateTime:=dmListe.DatumOd;
      sqlTip_prostor.Open;

      if ActiveControl <> grdZasedenost then
        PostaviPregled;

    end;
  except
  end;
end;

procedure TfrmZasedTipi.cbBlokiraneClick(Sender: TObject);
begin
  if not InitFrm then begin
    dmListe.sqlInvertiBLOKIRANE.Visible := cbBlokirane.Checked;
    PostaviVidnostPoljZakupa;
    PostaviPregled;
  end;
end;

procedure TfrmZasedTipi.cbPonudbeClick(Sender: TObject);
begin
  if not InitFrm then begin
    dmListe.sqlInvertiPONUDBE.Visible := cbPonudbe.Checked;
//    cdsMinProstoZAKUP.Visible := cbPonudbe.Checked;
    PostaviVidnostPoljZakupa;
    PostaviPregled;
  end;
end;

procedure TfrmZasedTipi.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
    sqlOpomnik.Close;
    sqlTip_prostor.Close;
    dmListe.sqlInverti.Close;
end;


//  sqlZakup  -- OLD
(*
select DATUM, sum(KOLIKO) KOLIKO, sum(KOLIKO_L) KOLIKO_L from (
select DATUM, Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S),0) KOLIKO,
              Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S*TIP.ST_LEZISC),0) KOLIKO_L from (
select * from (
select INVERTI.DATUM, ZAKUP.TIP_PROSTOR_ID,
       sum(Decode(Sign(INVERTI.DATUM-Trunc(SysDate)-ZAKUP.OPCIJA+1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S
from ZAKUP,INVERTI
where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = :OBRAT AND
      inverti.datum >= :DAT_OD AND
      inverti.datum <= :DAT_DO AND
      ZAKUP.DATUM_DO >= :DAT_OD AND
      ZAKUP.DATUM_OD <= :DAT_DO AND
      nvl(ZAKUP.PROSTOR_ID,0) = 0 and
      ZAKUP.OBRAT_ID = :OBRAT AND
      INVERTI.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1
group by ZAKUP.TIP_PROSTOR_ID,INVERTI.DATUM
) where KOLIKO_S>0
union all
select INVERTI.DATUM, REZERV_DOLOCILA.TIP_PROSTORA,
       -sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S
from REZERV_DOLOCILA,REZERVACIJA,INVERTI
where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and inverti.OBRAT_ID = :OBRAT AND
      inverti.datum >= :DAT_OD AND
      inverti.datum <= :DAT_DO AND
      REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID) and
      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and
      REZERV_DOLOCILA.DATUM_KON >= :DAT_OD AND
      REZERV_DOLOCILA.DATUM_ZAC <= :DAT_DO AND
      REZERV_DOLOCILA.OBRAT_ID = :OBRAT AND
      nvl(REZERV_DOLOCILA.STATUS,' ') <> 'S' AND
      INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON-1
group by REZERV_DOLOCILA.TIP_PROSTORA,INVERTI.DATUM
) ZAK,
(select TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.ST_LEZISC from TIP_PROSTOR) TIP
where  ZAK.TIP_PROSTOR_ID=TIP.TIP_PROSTOR_ID
group by ZAK.DATUM,ZAK.TIP_PROSTOR_ID) RZ
group by DATUM
order by DATUM

*)

procedure TfrmZasedTipi.FormCreate(Sender: TObject);
begin
  if ObdelajZakupBrezChechTP_prm then
    sqlZakup.SQL.Text := sqlZakup_allTP.SQL.Text;

  if MsSql then
    sqlBlokirane.SQL.Text := sqlBlok_MsSql.SQL.Text;
end;

procedure TfrmZasedTipi.FormShow(Sender: TObject);
begin
  WindowState:=wsMaximized;
end;

end.
