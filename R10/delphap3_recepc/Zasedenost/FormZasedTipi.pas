unit FormZasedTipi;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Grids, MipsComp, StdCtrls, Buttons, Mask, ExtCtrls, ComCtrls, DB, DBGrids, 
  Wwdatsrc, Wwquery, wwdblook, Wwdbigrd, Wwdbgrid, DBClient, wwclient, 
  wwdbdatetimepicker, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TfrmZasedTipi = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    EditObrat: TEdit;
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
    cdsMinProsto: TwwClientDataSet;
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
    procedure btnTiskajClick(Sender: TObject);
    procedure cmbTip_prostor_odChange(Sender: TObject);
    procedure cbKapaciteteClick(Sender: TObject);
    procedure edStSobChange(Sender: TObject);
    procedure rgTip_ProstorClick(Sender: TObject);
    procedure grdZasedenostEnter(Sender: TObject);
    procedure grdZasedenostCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure grdZasedenostRowChanged(Sender: TObject);
    procedure rgPrikazClick(Sender: TObject);
    procedure cmbTip_prostor_doChange(Sender: TObject);
    procedure cdsMinProstoCalcFields(DataSet: TDataSet);
    procedure btnMinProstoClick(Sender: TObject);
    procedure rgOblikaClick(Sender: TObject);
    procedure edDatumOdExit(Sender: TObject);
    procedure edDatumDoExit(Sender: TObject);
    procedure cbZakupClick(Sender: TObject);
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
  public
    { Public declarations }
    procedure ObdelajZasedenostTipov(ZacDan : TDateTime);
  end;

var
  frmZasedTipi: TfrmZasedTipi;

implementation

uses
  DataZased, FormQR_ZasedTipi, UnitKonvertSQL, Global_params, DataSQL, AppGlob;

{$R *.DFM}

procedure TfrmZasedTipi.ObdelajZasedenostTipov(ZacDan : TDateTime);
var
  D : TDateTime;

  function ImaObratObracunSob : boolean;
  begin
    { kontrola ali je v obratu obraèun sob -- tekrat ni po MZ }
    with dmZased do begin
      Result := false;

      dmSQL.Query('select count(1) as OBR '+
                  'from PROSTOR '+
                  'where OBRAT_ID='+IntToStr(TekociObrat) +
                   ' and PROSTOR.OBRACUN_SOBE = 1', 'dbRecepc');

      if not dmSQL.Prazno then
        Result := dmSQL.SQL.FieldByName('OBR').AsInteger <> 0;
    end;
  end;

begin
  with dmZased do begin
    InitFrm := true;

    EditObrat.Text := NazivObrata(TekociObrat);

    PrikazTP_MZ_OK := PrikazTP_MZ_prm;

    if PrikazTP_MZ_OK AND ImaObratObracunSob then
      PrikazTP_MZ_OK := false;


    Racunaj := false;

    D := ZacDan;
    DatumOd := Int(D);
    DatumDo := Int(D);
    edDatumOd.date := DatumOd;
    edDatumDo.date := DatumDo;

    TipProstora := 1;
    try
      dmSQL.Query('select Min(TIP_PROSTOR_ID) as Tip from inverti '+
                  'where inverti.prostor_id=0 '+
                   ' and inverti.OBRAT_ID = '+IntToStr(TekociObrat)+
                   ' and inverti.datum >= '+FormatSQLDate(DatumOd)+
                   ' and inverti.datum <= '+FormatSQLDate(DatumDo), 'dbRecepc');
      if not dmSQL.Prazno then
        TipProstora := dmSQL.SQL.FieldByName('TIP').AsInteger;
    except
    end;


    ActiveControl := edDatumOd;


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
      cbZakup.Checked := Recepcija_prm = 'OLIMJE';
    end
    else begin
      cbZakup.Visible := false;
      cbZakup.Checked := false;
    end;

    PostaviVidnostPoljZakupa;

    sqlInvertiZAKUP.Visible := cbZakup.Checked;

    sqlTip_prostor.paramByName('obrat').AsInteger:=dmZased.TekociObrat;
    sqlTip_prostor.paramByName('datum').AsDateTime:=dmZased.DatumOd;
    sqlTip_prostor.Open;

    InitFrm := false;
    PostaviPregled;

    ShowModal;

    sqlTip_prostor.Close;
    sqlInverti.Close;

  end;
end;

procedure TfrmZasedTipi.PostaviVidnostPoljZakupa;
begin
  if cbZakup.Checked then begin
    edtZak.Visible := true;
    edtZak.Left := 668;
    edtZakT.Left := 668;
    edtPro.Left := 740;
    edtProT.Left := 740;
  end
  else begin
    edtZak.Visible := false;
    edtZak.Left := 740;
    edtZakT.Left := 740;
    edtPro.Left := 668;
    edtProT.Left := 668;
  end;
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
    with dmZased do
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
  with dmZased do begin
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
  with dmZased do begin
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
     'select INVR.Obrat_id, INVR.datum, TIP_PROSTOR.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV AS NAZIVTIPA,'#13+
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
     ') INVR,TIP_PROSTOR '#13+
     'where TIP_PROSTOR.TIP_PROSTOR_ID=INVR.TIP_PROSTOR_ID AND '#13+
     '      TIP_PROSTOR.VRSTA_PROSTORA=0 '#13+
     'group by INVR.Obrat_id, INVR.datum, TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV';

  Stavek_MZ_tip =
     'select INVR.Obrat_id, INVR.datum, TIP_PROSTOR.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV AS NAZIVTIPA, '#13+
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
     ') INVR,TIP_PROSTOR '#13+
     'where TIP_PROSTOR.TIP_PROSTOR_ID=INVR.TIP_PROSTOR_ID AND '#13+
     '      TIP_PROSTOR.VRSTA_PROSTORA=0 '#13+
     'group by INVR.Obrat_id, INVR.datum, TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV';

  function StavekZaZakup : string;
  begin
    Result := '';
    try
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
        '      nvl(ZAKUP.PROSTOR_ID,0) = 0 and '#13+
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
        '      REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID) and '#13+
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
        '  and INV.DATUM = ZAK.DATUM(+) ';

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
        '      ZAKUP.DATUM_DO >= :DAT_OD AND '#13+
        '      ZAKUP.DATUM_OD <= :DAT_DO AND '#13+
        '      nvl(ZAKUP.PROSTOR_ID,0) = 0 and '#13+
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
        '      REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID) and '#13+
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '#13+
        '      REZERV_DOLOCILA.DATUM_KON >= :DAT_OD AND '#13+
        '      REZERV_DOLOCILA.DATUM_ZAC <= :DAT_DO AND '#13+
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
        '      ZAKUP.DATUM_DO >= :DAT_OD AND '#13+
        '      ZAKUP.DATUM_OD <= :DAT_OD AND '#13+
        '      nvl(ZAKUP.PROSTOR_ID,0) = 0 and '#13+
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
        '      REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID) and '#13+
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and '#13+
        '      REZERV_DOLOCILA.DATUM_KON >= :DAT_OD AND '#13+
        '      REZERV_DOLOCILA.DATUM_ZAC <= :DAT_OD AND '#13+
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

  procedure KontrolirajKapacitete;
  var
    OK,CurrOK : boolean;
    CurrTip : LongInt;
  begin
    with dmZased do begin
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
        lblKapacitete.Caption := Prosto_kap_str; {  'PROSTO';}
        lblKapacitete.Font.Color := clWindowText;
      end
      else begin
        lblKapacitete.Caption := 'NI '+Prosto_kap_str;
        lblKapacitete.Font.Color := clRed;
      end;

      sqlInverti.First;
      sqlInverti.EnableControls;
    end;
  end;

begin
  Racunaj := false;

  with dmZased do begin
    if Prevedi_prm then begin
      if rgPrikaz.ItemIndex = 0 then begin
        if btnMinProsto.Down then
          Label1.Caption := 'MINIMALAN BROJ SLOBODNIH SOBA V RAZDOBLJU'
        else
          Label1.Caption := 'ZAUZETOST PREMA TIPU PROSTORA - SOBE';
        Label7.Caption := 'Broj soba';
      end
      else begin
        if btnMinProsto.Down then
          Label1.Caption := 'MINIMALAN BROJ SLOBODNIH SOBA V RAZDOBLJU'
        else
          Label1.Caption := 'ZAUZETOST PREMA TIPU PROSTORA - LEŽIŠTA';
        Label7.Caption := 'Broj ležišta';
      end;
    end
    else begin
      if rgPrikaz.ItemIndex = 0 then begin
        if btnMinProsto.Down then
          Label1.Caption := 'MINIMALNO ŠTEVILO PROSTIH SOB V OBDOBJU'
        else
          Label1.Caption := 'ZASEDENOST PO TIPIH PROSTOROV - SOBE';
        Label7.Caption := 'Število sob';
      end
      else begin
        if btnMinProsto.Down then
          Label1.Caption := 'MINIMALNO ŠTEVILO PROSTIH LEŽIŠÈ V OBDOBJU'
        else
          Label1.Caption := 'ZASEDENOST PO TIPIH PROSTOROV - LEŽIŠÈA';
        Label7.Caption := 'Število ležišè';
      end;
    end;

    CurrDatum := 0;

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
      end
      else
        sqlInverti.sql.Text := sqlInverti_sob.sql.Text;

      sqlInverti_sum.sql.Text := sqlInv_sum_sob.sql.Text;    {INVERTI.KAPACITETA_L ==> (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)}

    end
    else begin                                 { ležišèa }
      sqlInverti.sql.Text := sqlInverti_lez.sql.Text;
      sqlInverti_sum.sql.Text := sqlInv_sum_lez.sql.Text;
    end;

    if cbZakup.Checked then begin
      sqlInverti.sql.Text := 'select INV.*,nvl(ZAK.KOLIKO,0) as Z from ( '+
                              sqlInverti.sql.Text +
                             ') INV, ( '+
                             StavekZaZakup;
    end
    else begin
      sqlInverti.sql.Text := 'select INV.*, 0.0 as Z from ( '+
                              sqlInverti.sql.Text +
                             ') INV ';
    end;


    case rgOblika.ItemIndex of
      0 :  sqlInverti.sql.Text := sqlInverti.sql.Text +
                                         'ORDER BY INV.DATUM,INV.TIP_PROSTOR_ID';
      1 :  sqlInverti.sql.Text := sqlInverti.sql.Text +
                                         'ORDER BY INV.TIP_PROSTOR_ID,INV.DATUM';
    end;

    sqlInverti.paramByName('obrat').AsInteger:=dmZased.TekociObrat;
    sqlInverti.paramByName('dat_od').AsDateTime:=dmZased.DatumOd;
    sqlInverti.paramByName('dat_do').AsDateTime:=dmZased.DatumDo;

    if not ((dmZased.Sob_lez=0) AND (PrikazTP_MZ_OK) AND (rgTip_Prostor.ItemIndex = 0) AND (not cbZakup.Checked)) then begin
      sqlInverti.paramByName('tip_od').AsInteger:=OdTipa;
      sqlInverti.paramByName('tip_do').AsInteger:=DoTipa;
    end;

    sqlInverti.Open;


    if ObdelajZakup_prm AND (not MSSql) then begin
      sqlZakup.Close;
      sqlZakup.paramByName('obrat').AsInteger:=dmZased.TekociObrat;
      sqlZakup.paramByName('tipP').AsInteger:=TipProstora;
      sqlZakup.paramByName('dat_od').AsDateTime:=dmZased.DatumOd;
      sqlZakup.paramByName('dat_do').AsDateTime:=dmZased.DatumDo;
      sqlZakup.Open;
    end;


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
  with dmZased do begin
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
  with dmZased do begin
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

    dmZased.sqlInverti.DisableControls;
    TiskajZasedenostTipi;
    dmZased.sqlInverti.EnableControls;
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
    ActiveControl := cmbTip_prostor_od;
  end;

end;

procedure TfrmZasedTipi.cbKapaciteteClick(Sender: TObject);
begin
  if cbKapacitete.Checked then begin
    Label7.Visible := true;
    edStSob.Visible := true;
    lblKapacitete.Visible := true;
    lblKapacitete.Caption := '';
    ActiveControl := edStSob;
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
    ActiveControl := edStSob;
  end;
end;

procedure TfrmZasedTipi.grdZasedenostEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmZasedTipi.grdZasedenostCalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin
  with dmZased do
    if cbKapacitete.Checked then begin
      {if (sqlInvertiSTPROSTO.AsInteger < StevSob) then}
      if (sqlInvertiF_S.AsInteger < StevSob) then
        AFont.Color := clRed;
    end;
end;

procedure TfrmZasedTipi.grdZasedenostRowChanged(Sender: TObject);
var
  Zakup : integer;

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

        if (dmZased.Sob_lez=1) OR (not dmZased.PrikazTP_MZ_OK) then begin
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

    if (dmZased.Sob_lez=1) OR (not dmZased.PrikazTP_MZ_OK) then begin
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
  if Racunaj AND (CurrDatum <> dmZased.sqlInvertiDATUM.AsDateTime) then begin
    CurrDatum := dmZased.sqlInvertiDATUM.AsDateTime;

    Label11.Caption := 'SKUPAJ OBRAT --- ' + DateToStr(dmZased.sqlInvertiDATUM.AsDateTime);

    Zakup := 0;
    if cbZakup.Checked then begin
      if sqlZakup.Locate('DATUM',dmZased.sqlInvertiDATUM.AsDateTime,[]) then begin
        if rgPrikaz.ItemIndex = 1 then
          Zakup := sqlZakupKOLIKO_L.AsInteger
        else
          Zakup := sqlZakupKOLIKO.AsInteger;
      end;
    end;

    if (dmZased.Sob_lez=1) OR (not dmZased.PrikazTP_MZ_OK) then begin
      sqlInverti_sum.Close;
      sqlInverti_sum.paramByName('obrat').AsInteger:=dmZased.TekociObrat;
      sqlInverti_sum.paramByName('dat_od').AsDateTime:=dmZased.sqlInvertiDATUM.AsDateTime;
      sqlInverti_sum.Open;

      edtKap.Text := IntToStr(sqlInverti_sumKAPACITETA.AsInteger);
      edtZas.Text := IntToStr(sqlInverti_sumSTZASEDENO.AsInteger);
      edtPot.Text := IntToStr(sqlInverti_sumSTPOTRJENO.AsInteger);
      edtZ_P.Text := IntToStr(sqlInverti_sumSTZAS_REZ.AsInteger);
      edtRez.Text := IntToStr(sqlInverti_sumSTREZERVIRANO.AsInteger);
      edtPro.Text := IntToStr(sqlInverti_sumSTPROSTO.AsInteger - Zakup);
      edtZak.Text := IntToStr(Zakup);
    end
    else begin
      sqlInv_sum_MZ.Close;
      sqlInv_sum_MZ.paramByName('obrat').AsInteger:=dmZased.TekociObrat;
      sqlInv_sum_MZ.paramByName('dat_od').AsDateTime:=dmZased.sqlInvertiDATUM.AsDateTime;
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
      edtPro.Text := IntToStr(sqlInv_sum_MZF_S.AsInteger - Zakup)+' '+
                                               PrikaziMZ(sqlInv_sum_MZF_M.AsInteger,'m')+
                                               PrikaziMZ(sqlInv_sum_MZF_Z.AsInteger,'z');
      edtZak.Text := IntToStr(Zakup);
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

    if btnMinProsto.Down then begin
      Label14.Caption := 'MINIMALNO ŠTEVILO PROSTIH KAPACITET';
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
      Label14.Caption := 'SKUPAJ TIPI     --- ' + DateToStr(dmZased.sqlInvertiDATUM.AsDateTime);
      Label14.Visible := rgTip_Prostor.ItemIndex = 1;
      edtKapT.Visible := rgTip_Prostor.ItemIndex = 1;
      edtZasT.Visible := rgTip_Prostor.ItemIndex = 1;
      edtPotT.Visible := rgTip_Prostor.ItemIndex = 1;
      edtZ_PT.Visible := rgTip_Prostor.ItemIndex = 1;
      edtRezT.Visible := rgTip_Prostor.ItemIndex = 1;
      edtProT.Visible := rgTip_Prostor.ItemIndex = 1;
      edtZakT.Visible := (rgTip_Prostor.ItemIndex = 1) AND (cbZakup.Checked);
    end;
  end;
end;

procedure TfrmZasedTipi.rgPrikazClick(Sender: TObject);
begin
  if rgPrikaz.ItemIndex = 0 then
    dmZased.Sob_lez := 0
  else
    dmZased.Sob_lez := 1;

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
  with dmZased do begin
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
    dmZased.sqlInvertiZAKUP.Visible := cbZakup.Checked;
    cdsMinProstoZAKUP.Visible := cbZakup.Checked;
    PostaviVidnostPoljZakupa;
    PostaviPregled;
  end;
end;

end.
