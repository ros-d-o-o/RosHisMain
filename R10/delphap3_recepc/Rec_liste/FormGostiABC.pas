unit FormGostiABC;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, ComCtrls, DB, Mask,
  MipsComp, wwdblook, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, System.Character, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxBlobEdit, cxGridExportLink;

type
  TfrmGostiABC = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    pnlGlava: TPanel;
    Label2: TLabel;
    EditObrat: TEdit;
    pnlSkupaj: TPanel;
    Label7: TLabel;
    SkupniZnesek: TEdit;
    Panel1: TPanel;
    Label14: TLabel;
    edtSearch: TEdit;
    Label5: TLabel;
    rgTip_Gost: TRadioGroup;
    Label6: TLabel;
    cmbTip_gost: TwwDBLookupCombo;
    sqlTip_gost: TFDQuery;
    sqlTip_gostTIP_GOST_ID: TFloatField;
    sqlTip_gostNAZIV: TStringField;
    sqlTip_gostNAC_OBR_STORITEV: TFloatField;
    sqlTip_gostVRSTA_CENIK: TFloatField;
    sqlTip_gostPREOBLACENJE: TFloatField;
    Label4: TLabel;
    rgRojstniDan: TRadioGroup;
    Label10: TLabel;
    EditDatumOd: TMaskEdit;
    Label3: TLabel;
    EditDatumDo: TMaskEdit;
    sqlABC_prij: TFDQuery;
    sqlABC_prij_odj: TFDQuery;
    cbOdjavljeni: TCheckBox;
    Label9: TLabel;
    edOdKred: TEdit;
    NazivOdKred: TEdit;
    Label11: TLabel;
    edDoKred: TEdit;
    NazivDoKred: TEdit;
    Label12: TLabel;
    btnTiskajStor: TBitBtn;
    Label13: TLabel;
    cbVsiObrati: TCheckBox;
    sqlDrzava: TFDQuery;
    cmbDrzava: TwwDBLookupCombo;
    sqlDrzavaDRZAVA_ID: TFloatField;
    sqlDrzavaOZNAKA: TStringField;
    sqlDrzavaNAZIV: TStringField;
    sqlDrzavaPRIVZET_JEZIK_SK: TFloatField;
    sqlDrzavaVALUTA_ID: TFloatField;
    sqlDrzavaDRZAVA_ID_SURS: TFloatField;
    sqlDrzavaNAZIV_SURS: TStringField;
    sqlDrzavaTITULA_M: TStringField;
    sqlDrzavaTITULA_Z: TStringField;
    sqlDrzavaNAGOVOR_M: TStringField;
    sqlDrzavaNAGOVOR_Z: TStringField;
    sqlDrzavaNARODNOST: TStringField;
    Label15: TLabel;
    rgDrzava: TRadioGroup;
    Label16: TLabel;
    Label17: TLabel;
    rgOtroci: TRadioGroup;
    cbCene: TCheckBox;
    cbKriticni: TCheckBox;
    pnlNaslov: TPanel;
    Label1: TLabel;
    rgTip_Prog: TRadioGroup;
    Label18: TLabel;
    cmbTip_prog: TwwDBLookupCombo;
    sqlTip_prog: TFDQuery;
    sqlTip_progTIP_PROGRAM_ID: TFloatField;
    sqlTip_progNAZIV: TStringField;
    sqlTip_progSTORITEV_ID_ZDR: TFloatField;
    sqlTip_progOPROSCEN: TStringField;
    Label19: TLabel;
    rgStatus: TRadioGroup;
    Label20: TLabel;
    cmbStatusGosta: TwwDBLookupCombo;
    sqlStatus_gosta: TFDQuery;
    sqlStatus_gostaNAZIV: TStringField;
    sqlStatus_gostaSTATUS_GOSTA_ID: TStringField;
    BitBtn2: TBitBtn;
    cbSearch: TComboBox;
    Label21: TLabel;
    sqlABC_prij_KK: TFDQuery;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1IMEGOSTA: TcxGridDBColumn;
    cxGrid1DBTableView1OZNAKA: TcxGridDBColumn;
    cxGrid1DBTableView1PROSTOR_ID: TcxGridDBColumn;
    cxGrid1DBTableView1OBRAT: TcxGridDBColumn;
    cxGrid1DBTableView1DAT_PRI: TcxGridDBColumn;
    cxGrid1DBTableView1DAT_ODH: TcxGridDBColumn;
    cxGrid1DBTableView1STORITEV: TcxGridDBColumn;
    cxGrid1DBTableView1Cenik: TcxGridDBColumn;
    cxGrid1DBTableView1CENASTOR: TcxGridDBColumn;
    cxGrid1DBTableView1VALUTA: TcxGridDBColumn;
    cxGrid1DBTableView1REZERVACIJA: TcxGridDBColumn;
    cxGrid1DBTableView1SKUPINA: TcxGridDBColumn;
    cxGrid1DBTableView1DAT_ROJSTVA: TcxGridDBColumn;
    cxGrid1DBTableView1STATUS: TcxGridDBColumn;
    cxGrid1DBTableView1STATUS_CRM: TcxGridDBColumn;
    cxGrid1DBTableView1KK: TcxGridDBColumn;
    cxGrid1DBTableView1TIPGOSTA: TcxGridDBColumn;
    cxGrid1DBTableView1TIPPROGRAMA: TcxGridDBColumn;
    cxGrid1DBTableView1SPOL: TcxGridDBColumn;
    cxGrid1DBTableView1PRIJAVLJEN: TcxGridDBColumn;
    cxGrid1DBTableView1OPOMBA: TcxGridDBColumn;
    cxGrid1DBTableView1POGODBA: TcxGridDBColumn;
    cxGrid1DBTableView1OPIS_POG: TcxGridDBColumn;
    cxGrid1DBTableView1NOSILEC: TcxGridDBColumn;
    cxGrid1DBTableView1Telefon: TcxGridDBColumn;
    cxGrid1DBTableView1OBRAT_ID: TcxGridDBColumn;
    cxGrid1DBTableView1PRIJAVA_ID: TcxGridDBColumn;
    cxGrid1DBTableView1JE_OTROK: TcxGridDBColumn;
    cxGrid1DBTableView1POGODBA_ID: TcxGridDBColumn;
    cxGrid1DBTableView1PRIPADNOST: TcxGridDBColumn;
    cxGrid1DBTableView1CRM: TcxGridDBColumn;
    cxGrid1DBTableView1NIVO_CLANSTVA: TcxGridDBColumn;
    Label22: TLabel;
    SkupajNoci: TEdit;
    BitBtn1: TBitBtn;
    cxGrid1DBTableView1POMEMBNOST: TcxGridDBColumn;
    cxGrid1DBTableView1REGTABLICA: TcxGridDBColumn;
    procedure PostaviPregled(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure grdGostiABCKeyPress(Sender: TObject; var Key: Char);
    procedure rgTip_GostClick(Sender: TObject);
    procedure cmbTip_gostChange(Sender: TObject);
    procedure rgRojstniDanClick(Sender: TObject);
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure edOdKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edDoKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnTiskajStorClick(Sender: TObject);
    procedure grdGostiABCTitleClick(Column: TColumn);
    procedure cbVsiObratiClick(Sender: TObject);
    procedure rgDrzavaClick(Sender: TObject);
    procedure cmbDrzavaChange(Sender: TObject);
    procedure cbCeneClick(Sender: TObject);
    procedure rgTip_ProgClick(Sender: TObject);
    procedure cmbTip_progChange(Sender: TObject);
    procedure rgStatusClick(Sender: TObject);
    procedure cmbStatusGostaChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure cbSearchChange(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure grdGostiABCKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure cxGrid1DBTableView1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    InitFrm : boolean;
    StatusGosta : String;
    Tip_gost,Tip_prog,Drzava,Sort : Integer;
    OdKreditor,DoKreditor : LongInt;
    D,M,Leto : word;
    StavekSerch, Niz_like : string;
  public
    { Public declarations }
    procedure ObdelajListoGostovABC;
  end;

var
  frmGostiABC: TfrmGostiABC;

implementation

uses
  DataListe, OdjavaGlob, DataStor_Cenik, FormQR_GostiABC, UnitKonvertSQL,
  Global_params, UnitListeREC, AppGlob, UnitPrevod, DataSQL, StrFunc, FormStylesRcp;

{$R *.DFM}

procedure TfrmGostiABC.ObdelajListoGostovABC;

 (* procedure InitOdDoKreditor;
  begin
    OdKreditor := 0;
    DoKreditor := 0;
    edOdKred.Text := '';
    edDoKred.Text := '';
    NazivOdKred.Text := '';
    NazivDoKred.Text := '';
  end; *)

begin
  with dmListe do begin
(*    if VecObratov_prm then begin
      if (Recepcija_prm = 'PALACE') OR (Recepcija_prm = 'HIT') OR (Recepcija_prm='LARIX') OR (Recepcija_prm='CATEZ') OR
         (Recepcija_prm='DELFIN') OR (Recepcija_prm='FDRIA') OR (Recepcija_prm='BLED_GHT') then
        cbVsiObrati.Checked := false
      else
        cbVsiObrati.Checked := true;
      cbVsiObrati.Visible := true;
      Label13.Visible := true;
    end
    else begin
      cbVsiObrati.Checked := false;
      cbVsiObrati.Visible := false;
      Label13.Visible := false;
    end;

    if cbVsiObrati.Checked then
      EditObrat.Text := NazivObrata(OceObrat)
    else
      EditObrat.Text := NazivObrata(TekociObrat);

    StatusGosta := '0';
    Tip_gost := 0;
    Tip_prog := 0;
    Drzava := 0;
    Sort := 0;
    if (Recepcija_prm = 'PALACE') OR (Recepcija_prm = 'HIT') OR (Recepcija_prm='LARIX') OR (Recepcija_prm='CATEZ') then begin
      Sort := 1;
      grdGostiABC.Columns.Items[0].Title.Color := clBtnFace;
      if Recepcija_prm = 'HIT' then
        grdGostiABC.Columns.Items[3].Title.Color := clHighlightText
      else
        grdGostiABC.Columns.Items[2].Title.Color := clHighlightText;
    end;

    filterRD := false;
    filterKR := false;
    filterMZO  := 0;

    rgStatus.ItemIndex := 0;
    cmbStatusGosta.Visible := false;
    Label20.Visible := false;
    sqlStatus_gosta.Open;

    rgTip_Gost.ItemIndex := 0;
    cmbTip_gost.Visible := false;
    Label6.Visible := false;
    sqlTip_gost.Open;

    rgTip_Prog.ItemIndex := 0;
    cmbTip_prog.Visible := false;
    Label18.Visible := false;
    sqlTip_prog.Open;

    rgDrzava.ItemIndex := 0;
    cmbDrzava.Visible := false;
    Label16.Visible := false;
    sqlDrzava.Open;

    rgRojstniDan.ItemIndex := 0;
    EditDatumOd.Visible := false;
    EditDatumDo.Visible := false;
    Label10.Visible := false;
    Label6.Visible := false;

    InitOdDoKreditor;

    cbOdjavljeni.Checked := false;
    {if Recepcija_prm = 'KAMP' then
      cbOdjavljeni.Checked := true;}

    DecodeDate(Date, Leto,M,D);
    DatumOd := EncodeDate(Leto,1,1);
    DatumDo := EncodeDate(Leto,12,31);
    DatumOd := Date;
    DatumDo := Date;
    EditDatumOd.Text := DateToStr(DatumOd);
    EditDatumDo.Text := DateToStr(DatumDo);

    cbSearch.ItemIndex := 0;
    Niz_like := '';

    tblSQL_PrijaveABC.Close;
    SkupniZnesek.Text := FormatFloat('########0',0);

    cbCene.Checked := false;
    cbKriticni.Checked := false;
    cbKriticni.Visible := false;

    {PostaviPregled(Self);}
  *)
//   if not btnCancel.Enabled then
//     Show
//   else
     ShowModal;

  end;
end;

procedure TfrmGostiABC.FormShow(Sender: TObject);

  procedure InitOdDoKreditor;
  begin
    OdKreditor := 0;
    DoKreditor := 0;
    edOdKred.Text := '';
    edDoKred.Text := '';
    NazivOdKred.Text := '';
    NazivDoKred.Text := '';
  end;

begin
  WindowState:=wsMaximized;
  InitFrm := true;

  with dmListe do begin
    if VecObratov_prm then begin
      if (Recepcija_prm = 'PALACE') OR (Recepcija_prm = 'HIT') OR (Recepcija_prm='LARIX') OR (Recepcija_prm='CATEZ') OR
         (Recepcija_prm='DELFIN') OR (Recepcija_prm='ADRIA') OR (Recepcija_prm='BLED_GHT') OR (Recepcija_prm='KRKA_ZDR') then
        cbVsiObrati.Checked := false
      else
        cbVsiObrati.Checked := true;
      cbVsiObrati.Visible := true;
      Label13.Visible := true;
    end
    else begin
      cbVsiObrati.Checked := false;
      cbVsiObrati.Visible := false;
      Label13.Visible := false;
    end;

    if cbVsiObrati.Checked then
      EditObrat.Text := NazivObrata(OceObrat)
    else
      EditObrat.Text := NazivObrata(TekociObrat);

    StatusGosta := '0';
    Tip_gost := 0;
    Tip_prog := 0;
    Drzava := 0;
    Sort := 0;
    if (Recepcija_prm = 'PALACE') OR (Recepcija_prm = 'HIT') OR (Recepcija_prm='LARIX') OR (Recepcija_prm='CATEZ') then begin
      Sort := 1;
//      grdGostiABC.Columns.Items[0].Title.Color := clBtnFace;
//      if Recepcija_prm = 'HIT' then
//        grdGostiABC.Columns.Items[3].Title.Color := clHighlightText
//      else
//        grdGostiABC.Columns.Items[2].Title.Color := clHighlightText;
    end;

    filterRD := false;
    filterKR := false;
    filterMZO  := 0;

    rgStatus.ItemIndex := 0;
    cmbStatusGosta.Visible := false;
    Label20.Visible := false;
    sqlStatus_gosta.Open;

    rgTip_Gost.ItemIndex := 0;
    cmbTip_gost.Visible := false;
    Label6.Visible := false;
    sqlTip_gost.Open;

    rgTip_Prog.ItemIndex := 0;
    cmbTip_prog.Visible := false;
    Label18.Visible := false;
    sqlTip_prog.Open;

    rgDrzava.ItemIndex := 0;
    cmbDrzava.Visible := false;
    Label16.Visible := false;
    sqlDrzava.Open;

    rgRojstniDan.ItemIndex := 0;
    EditDatumOd.Visible := false;
    EditDatumDo.Visible := false;
    Label10.Visible := false;
    Label6.Visible := false;

    InitOdDoKreditor;

    cbOdjavljeni.Checked := false;
    {if Recepcija_prm = 'KAMP' then
      cbOdjavljeni.Checked := true;}

    DecodeDate(Date, Leto,M,D);
    DatumOd := EncodeDate(Leto,1,1);
    DatumDo := EncodeDate(Leto,12,31);
    DatumOd := Date;
    DatumDo := Date;
    EditDatumOd.Text := DateToStr(DatumOd);
    EditDatumDo.Text := DateToStr(DatumDo);

    cbSearch.ItemIndex := 0;
    Niz_like := '';

    SkupniZnesek.Text := FormatFloat('########0',0);
    SkupajNoci.Text := FormatFloat('########0',0);

    cbCene.Checked := false;
    cbKriticni.Checked := false;
    cbKriticni.Visible := false;

    InitFrm := false;

//    grdGostiABC.SetFocus;
    cxGrid1.SetFocus;
    {PostaviPregled(Self);}

  end;

end;


procedure TfrmGostiABC.PostaviPregled(Sender: TObject);
var
  GostiSkup, NociSkup : LongInt;
  OdK,DoK : LongInt;
  OdObr,DoObr : LongInt;
  Stavek, sortString : string;
  i: Integer;

  procedure DolociGosteSkupaj;
  begin
    with dmListe do begin
      tblSQL_PrijaveABC.DisableControls;
      GostiSkup := 0;
      NociSkup := 0;
      tblSQL_PrijaveABC.First;
      while not tblSQL_PrijaveABC.Eof do begin

        Inc(GostiSkup);
        NociSkup := NociSkup + Trunc(tblSQL_PrijaveABCDAT_ODH.AsDateTime) - Trunc(tblSQL_PrijaveABCDAT_PRI.AsDateTime);

        tblSQL_PrijaveABC.Next;
      end;
      SkupniZnesek.Text := FormatFloat('########0',GostiSkup);
      SkupajNoci.Text := FormatFloat('########0',NociSkup);
      tblSQL_PrijaveABC.First;
      tblSQL_PrijaveABC.EnableControls;
    end;
  end;

{----- prikaže tudi goste, ki so bili odjavljeni naprej -------
 BLED-KAMP

      ((PREMESTITEV.PRIJAVLJEN = 'D') OR
       (PREMESTITEV.PRIJAVLJEN = 'N') AND (PRIJAVA.DAT_ODH > sysdate)) AND

---------------------------------------------------------------}

  procedure PostaviVidnostObrata;
  var
    I,K,KK : integer;
  begin
//    K := 3;
//    KK := 14;
//    for I:=0 to grdGostiABC.Columns.Count-1 do
//      if grdGostiABC.Columns.Items[I].FieldName = 'OBRAT' then
//        K := I
//      else if grdGostiABC.Columns.Items[I].FieldName = 'KK' then
//        KK := I;
//
//
//    grdGostiABC.Columns.Items[K].Visible := cbVsiObrati.Checked;
//
//    if Recepcija_prm <> 'HIT' then begin
//      grdGostiABC.Columns.Items[KK].Visible := Rez_KredKard_prm;
//    end;


    cxGrid1DBTableView1OBRAT.Visible := cbVsiObrati.Checked;
    cxGrid1DBTableView1KK.Visible := Rez_KredKard_prm;

    cxGrid1DBTableView1PRIPADNOST.Visible := Recepcija_prm='KRKA_ZDR';
    cxGrid1DBTableView1POMEMBNOST.Visible := Recepcija_prm='KRKA_ZDR';
    cxGrid1DBTableView1Telefon.Visible := Recepcija_prm='KRKA_ZDR';
    cxGrid1DBTableView1REGTABLICA.Visible := PrijavaRegOznaka_prm;

    cxGrid1DBTableView1CENASTOR.Visible := cbCene.Checked;
    cxGrid1DBTableView1VALUTA.Visible := cbCene.Checked;
  end;

  procedure PostaviVidnostCene;
  var
    I,K,V,C : integer;
  begin
//    K := 0;
//    V := 0;
//    C := 0;
//    for I:=0 to grdGostiABC.Columns.Count-1 do begin
//      if grdGostiABC.Columns.Items[I].FieldName = 'CENASTOR' then
//        K := I;
//      if grdGostiABC.Columns.Items[I].FieldName = 'VALUTA' then
//        V := I;
//      if grdGostiABC.Columns.Items[I].FieldName = 'Cenik' then
//        C := I;
//    end;
//
//    if cbCene.Checked then begin
//      grdGostiABC.Columns.Items[K].Visible := true;
//      grdGostiABC.Columns.Items[V].Visible := true;
//      grdGostiABC.Columns.Items[C].Visible := true;
//    end
//    else begin
//      grdGostiABC.Columns.Items[K].Visible := false;
//      grdGostiABC.Columns.Items[V].Visible := false;
//      if Recepcija_prm='HIT' then
//        grdGostiABC.Columns.Items[C].Visible := false;
//    end;
  end;

(*  stari stavek - poèasnost  14.03.2007

WHERE PRIJAVA.GOST_ID = GOST.GOST_ID(+) AND
      GOST.STALNOST = STATUS_GOSTA.STATUS_GOSTA_ID(+) and
      PRIJAVA.SKUPINA_ID = PARTNER.PARTNER_ID(+) AND
      GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) AND
      PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID AND
      PRIJAVA.OBRAT_ID = PREMESTITEV.OBRAT_ID AND
      PRIJAVA.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND
      PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND
      PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND
      PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID(+) AND
      PREMESTITEV.VRSTA_PROSTORA = 0 AND
      PREMESTITEV.VRSTA_STORITVE = 3 AND
      PREMESTITEV.STATUS = 'A' AND
      PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID(+) AND
      STORITEV.VRSTA_STORITVE = 3 AND
      PREMESTITEV.PRIJAVLJEN = 'D'

*)

begin
  with dmListe do begin

    PostaviVidnostObrata;
    PostaviVidnostCene;

    if (OdKreditor<>0) OR (DoKreditor<>0) then begin
      if (OdKreditor<>0) then
        OdK := OdKreditor
      else
        OdK := DoKreditor;
      if (DoKreditor<>0) then
        DoK := DoKreditor
      else
        DoK := OdKreditor;
    end
    else begin
      OdK := 0;
      DoK := 2147483647;
    end;

    if MsSQL then
      tblSQL_PrijaveABC.sql.Text := 'Select case when GETDATE() - ' + IntToStr(Trunc({dmRec_init.tblRec_initOTROK_STAR.value}Kuhinj_otrok_prm * 365)) +
                                                    ' <= GOST.DAT_ROJSTVA then 1.0 else 0.0 end as Je_otrok, '
    else
      tblSQL_PrijaveABC.sql.Text := 'Select decode(Sign('+ FormatSQLDate(Date) +
                                                        ' - GOST.DAT_ROJSTVA '+
                                                        ' - ('+ IntToStr(Trunc({dmRec_init.tblRec_initOTROK_STAR.value}Kuhinj_otrok_prm * 365)) +
                                                        ' )),-1,1,0) as Je_otrok, ';

//    if cbOdjavljeni.Checked then
//      tblSQL_PrijaveABC.sql.Text := tblSQL_PrijaveABC.sql.Text + sqlABC_prij_odj.sql.Text
//    else if Rez_KredKard_prm then
//      tblSQL_PrijaveABC.sql.Text := tblSQL_PrijaveABC.sql.Text + sqlABC_prij_KK.sql.Text
//    else
    tblSQL_PrijaveABC.sql.Text := tblSQL_PrijaveABC.sql.Text + sqlABC_prij.sql.Text;

    Stavek := tblSQL_PrijaveABC.sql.Text;
    if g_ModulOpombe then
      tblSQL_PrijaveABC.sql.Text := Replace(Stavek, ':Opomba_replace', ' SUBSTR(GET_OPOMBE_P_TXT(PRIJAVA.PRIJAVA_ID,2),1,120) as Opomba', False)
    else
      tblSQL_PrijaveABC.sql.Text := Replace(Stavek, ':Opomba_replace', ' PRIJAVA.OPOMBA', False);

    tblSQL_PrijaveABC.sql.Text := KonvertSQL.Prevedi_SQL(tblSQL_PrijaveABC.sql.Text);


    if cbOdjavljeni.Checked then begin
      if MsSQL then
        tblSQL_PrijaveABC.sql.Text := tblSQL_PrijaveABC.sql.Text +
                                      ' WHERE ( (PRIJAVA.PRIJAVLJEN = ''D'') OR '+
                                               '((PRIJAVA.PRIJAVLJEN = ''N'') AND (PRIJAVA.DAT_ODH >= CONVERT(date, GetDate()) )) )'
      else
        tblSQL_PrijaveABC.sql.Text := tblSQL_PrijaveABC.sql.Text +
                                      ' WHERE ( (PRIJAVA.PRIJAVLJEN = ''D'') OR '+
                                               '((PRIJAVA.PRIJAVLJEN = ''N'') AND (PRIJAVA.DAT_ODH >= Trunc(sysdate)) ) )';
    end
    else
      tblSQL_PrijaveABC.sql.Text := tblSQL_PrijaveABC.sql.Text + ' WHERE PRIJAVA.PRIJAVLJEN = ''D''';


    if not (VecObratov_prm AND cbVsiObrati.Checked) then
      tblSQL_PrijaveABC.sql.Text := tblSQL_PrijaveABC.sql.Text +
                                         ' AND PRIJAVA.OBRAT_ID = ' + IntToStr(TekociObrat)
                                         {' AND PREMESTITEV.OBRAT_ID = ' + IntToStr(TekociObrat)}
    else begin
      OdObr := Integer(SeznamObratov.Objects[0]);
      DoObr := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);

      tblSQL_PrijaveABC.sql.Text := tblSQL_PrijaveABC.sql.Text +
                                         ' AND PRIJAVA.OBRAT_ID BETWEEN ' + IntToStr(OdObr) +
                                                                      ' AND ' + IntToStr(DoObr);
    end;

    if rgStatus.ItemIndex = 1 then
      tblSQL_PrijaveABC.sql.Text := tblSQL_PrijaveABC.sql.Text +
                                         ' AND GOST.STALNOST = ' +#39+ StatusGosta +#39;

    if rgTip_Gost.ItemIndex = 1 then
      tblSQL_PrijaveABC.sql.Text := tblSQL_PrijaveABC.sql.Text +
                                         ' AND PRIJAVA.TIP_GOST_ID = ' + IntToStr(Tip_gost);

    if rgTip_Prog.ItemIndex = 1 then
      tblSQL_PrijaveABC.sql.Text := tblSQL_PrijaveABC.sql.Text +
                                         ' AND PRIJAVA.TIP_PROGRAM_ID = ' + IntToStr(Tip_prog);

    if rgDrzava.ItemIndex = 1 then
      tblSQL_PrijaveABC.sql.Text := tblSQL_PrijaveABC.sql.Text +
                                         ' AND GOST.DRZAVA_ID = ' + IntToStr(Drzava);

    if OdK <> 0 then
      tblSQL_PrijaveABC.sql.Text := tblSQL_PrijaveABC.sql.Text +
                                         ' AND PRIJAVA.SKUPINA_ID >= ' + IntToStr(OdK) +
                                         ' AND PRIJAVA.SKUPINA_ID <= ' + IntToStr(DoK);

    StavekSerch := tblSQL_PrijaveABC.sql.Text;
    StavekSerch := KonvertSQL.Prevedi_SQL(Replace(StavekSerch, ':VValuta',IntToStr(VodilnaValuta_prm),false));

    if Niz_like <> '' then
      tblSQL_PrijaveABC.sql.Text := tblSQL_PrijaveABC.sql.Text + ' AND GOST.NAZIV like ''%'+Niz_like+'%''';

//    case Sort of
//      0 :  tblSQL_PrijaveABC.sql.Text := tblSQL_PrijaveABC.sql.Text +
//                                         'ORDER BY GOST.NAZIV';
//      1 :  tblSQL_PrijaveABC.sql.Text := tblSQL_PrijaveABC.sql.Text +
//                                         'ORDER BY PREMESTITEV.PROSTOR_ID,GOST.NAZIV';
//      2 :  tblSQL_PrijaveABC.sql.Text := tblSQL_PrijaveABC.sql.Text +
//                                         'ORDER BY PREMESTITEV.OBRAT_ID,GOST.NAZIV';
//      3 :  tblSQL_PrijaveABC.sql.Text := tblSQL_PrijaveABC.sql.Text +
//                                         'ORDER BY PREMESTITEV.OBRAT_ID,PREMESTITEV.PROSTOR_ID';
//      4 :  tblSQL_PrijaveABC.sql.Text := tblSQL_PrijaveABC.sql.Text +
//                                         'ORDER BY PRIJAVA.PRIPADNOST,PREMESTITEV.PROSTOR_ID';
//      else tblSQL_PrijaveABC.sql.Text := tblSQL_PrijaveABC.sql.Text +
//                                         'ORDER BY PREMESTITEV.OBRAT_ID,PRIJAVA.PRIPADNOST,PREMESTITEV.PROSTOR_ID';
//    end;

    sortString := '';
    for i := 0 to cxGrid1DBTableView1.ColumnCount - 1 do
    begin
      if cxGrid1DBTableView1.Columns[i].SortOrder = TcxDataSortOrder.soAscending then
      begin
        if sortString <> '' then sortString := sortString + ',';
        sortString := cxGrid1DBTableView1.Columns[i].DataBinding.FieldName;
      end;
      if cxGrid1DBTableView1.Columns[i].SortOrder = TcxDataSortOrder.soDescending then
      begin
        if sortString <> '' then sortString := sortString + ',';
        sortString := cxGrid1DBTableView1.Columns[i].DataBinding.FieldName + ' DESC';
      end;
    end;

    if sortString <> '' then
      tblSQL_PrijaveABC.sql.Text := tblSQL_PrijaveABC.sql.Text + ' ORDER BY ' + sortString
    else begin
      case Sort of
        0 :  tblSQL_PrijaveABC.sql.Text := tblSQL_PrijaveABC.sql.Text +
                                           ' ORDER BY GOST.NAZIV';
        1 :  tblSQL_PrijaveABC.sql.Text := tblSQL_PrijaveABC.sql.Text +
                                           ' ORDER BY PREMESTITEV.PROSTOR_ID,GOST.NAZIV';
      end;
    end;

//    tblSQL_PrijaveABC.sql.Text := KonvertSQL.Prevedi_SQL(tblSQL_PrijaveABC.sql.Text);

    tblSQL_PrijaveABC.Filtered := false;
    filterRD := false;
    if (rgRojstniDan.ItemIndex = 1) then begin
      tblSQL_PrijaveABC.Filtered := true;
      filterRD := true;
    end;

    filterMZO  := rgOtroci.ItemIndex;
    if (rgOtroci.ItemIndex = 1) then begin
      tblSQL_PrijaveABC.Filtered := true;
      pnlNaslov.Caption := PrevedenTekst('SEZNAM MOŠKIH');
    end
    else if (rgOtroci.ItemIndex = 2) then begin
      tblSQL_PrijaveABC.Filtered := true;
      pnlNaslov.Caption := PrevedenTekst('SEZNAM ŽENSK');
    end
    else if (rgOtroci.ItemIndex = 3) then begin
      tblSQL_PrijaveABC.Filtered := true;
      pnlNaslov.Caption := PrevedenTekst('SEZNAM OTROK');
    end
    else
      pnlNaslov.Caption := PrevedenTekst('SEZNAM GOSTOV');

    filterKR := false;
    if (cbKriticni.Checked) then begin
      tblSQL_PrijaveABC.Filtered := true;
      filterKR:= true;
    end;


    tblSQL_PrijaveABC.Close;
    {if VecObratov_prm AND cbVsiObrati.Checked then begin
      tblSQL_PrijaveABC.paramByName('OdObrat').AsInteger:= 1;
      tblSQL_PrijaveABC.paramByName('DoObrat').AsInteger:= 999999999;
    end
    else begin
      tblSQL_PrijaveABC.paramByName('OdObrat').AsInteger:= TekociObrat;
      tblSQL_PrijaveABC.paramByName('DoObrat').AsInteger:= TekociObrat;
    end;

    if rgTip_Gost.ItemIndex = 0 then begin
      tblSQL_PrijaveABC.paramByName('OdTip').AsInteger:= 1;
      tblSQL_PrijaveABC.paramByName('DoTip').AsInteger:= 999999999;
    end
    else begin
      tblSQL_PrijaveABC.paramByName('OdTip').AsInteger:= Tip_gost;
      tblSQL_PrijaveABC.paramByName('DoTip').AsInteger:= Tip_gost;
    end;

    if rgTip_Prog.ItemIndex = 0 then begin
      tblSQL_PrijaveABC.paramByName('OdProg').AsInteger:= 0;
      tblSQL_PrijaveABC.paramByName('DoProg').AsInteger:= 999999999;
    end
    else begin
      tblSQL_PrijaveABC.paramByName('OdProg').AsInteger:= Tip_prog;
      tblSQL_PrijaveABC.paramByName('DoProg').AsInteger:= Tip_prog;
    end;

    if rgDrzava.ItemIndex = 0 then begin
      tblSQL_PrijaveABC.paramByName('OdDrz').AsInteger:= 0;
      tblSQL_PrijaveABC.paramByName('DoDrz').AsInteger:= 999999999;
    end
    else begin
      tblSQL_PrijaveABC.paramByName('OdDrz').AsInteger:= Drzava;
      tblSQL_PrijaveABC.paramByName('DoDrz').AsInteger:= Drzava;
    end;

    tblSQL_PrijaveABC.ParamByName('OdKred').AsInteger := OdK;
    tblSQL_PrijaveABC.ParamByName('DoKred').AsInteger := DoK;}

    tblSQL_PrijaveABC.ParamByName('VValuta').AsInteger := VodilnaValuta_prm;
//    tblSQL_PrijaveABC.ParamByName('Brisan').AsString := 'BRISAN PODATEK';
    tblSQL_PrijaveABC.Prepare;
    tblSQL_PrijaveABC.Open;

    DolociGosteSkupaj;
  end;
end;

procedure TfrmGostiABC.btnTiskajClick(Sender: TObject);
//var
//  SaveSort : integer;
begin
  {if SporociloPotrdi('Izpis poroèila na tiskalnik?') then begin}
    try
      if QRGostiABC = nil then begin
        QRGostiABC:=TQRGostiABC.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRGostiABC');
        Prevedi_formo(16, QRGostiABC);
      end;

//      SaveSort := Sort;
//      case Sort of
//        0 : Sort := 2;
//        1 : Sort := 3;
//        4 : Sort := 5;
//      end;
//      if Sort<>SaveSort then
        PostaviPregled(Self);

      TiskajListoGostiABC(0,rgRojstniDan.ItemIndex);

//      if Sort<>SaveSort then
//        Sort := SaveSort;
      cxGrid1.SetFocus;
//      grdGostiABC.SetFocus;

    finally
      QRGostiABC.Free;
      QRGostiABC:=Nil;
    end;
  {end;}
end;

procedure TfrmGostiABC.BitBtn2Click(Sender: TObject);
var
  SaveSort : integer;
begin
    try
      if QRGostiABC = nil then begin
        QRGostiABC:=TQRGostiABC.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRGostiABC');
        Prevedi_formo(16, QRGostiABC);
      end;

//      SaveSort := Sort;
//      case Sort of
//        0 : Sort := 2;
//        1 : Sort := 3;
//        4 : Sort := 5;
//      end;
//      if Sort<>SaveSort then
        PostaviPregled(Self);

      TiskajListoGostiABC(2,rgRojstniDan.ItemIndex);

//      if Sort<>SaveSort then
//        Sort := SaveSort;
      cxGrid1.SetFocus;
//      grdGostiABC.SetFocus;

    finally
      QRGostiABC.Free;
      QRGostiABC:=Nil;
    end;
end;

procedure TfrmGostiABC.btnTiskajStorClick(Sender: TObject);
var
  SaveSort : integer;
begin
  {if SporociloPotrdi('Izpis poroèila na tiskalnik?') then begin}
    try
      if QRGostiABC = nil then begin
        QRGostiABC:=TQRGostiABC.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRGostiABC');
        Prevedi_formo(16, QRGostiABC);
      end;

      SaveSort := Sort;
//      case Sort of
//        0 : Sort := 2;
//        1 : Sort := 3;
//        4 : Sort := 5;
//      end;
//      if Sort<>SaveSort then
        PostaviPregled(Self);

      TiskajListoGostiABC(1,rgRojstniDan.ItemIndex);

//      if Sort<>SaveSort then
//        Sort := SaveSort;
      cxGrid1.SetFocus;
//      grdGostiABC.SetFocus;

    finally
      QRGostiABC.Free;
      QRGostiABC:=Nil;
    end;
  {end;}
end;

procedure TfrmGostiABC.grdGostiABCKeyPress(Sender: TObject; var Key: Char);

  function SearchSQL(Niz:string):Boolean;
  begin
    Result := True;
    if Niz='' then Exit;

    if cbSearch.ItemIndex = 1 then begin
      if Length(Niz) >= 4 then begin
        Niz_like := Niz;
        PostaviPregled(Self);
      end
      else begin
        try
          dmSQL.Query('select IMEGOSTA from ('+StavekSerch+') where IMEGOSTA like ''%'+Niz+'%''', 'dbRecepc');
          if not dmSQL.Prazno then
            Niz := dmSQL.SQL.FieldByName('IMEGOSTA').AsString;
        except
        end;
        Result := dmListe.tblSQL_PrijaveABC.Locate('IMEGOSTA',Niz,[loPartialKey]);
      end;
    end
    else
      //Result := dmListe.tblSQL_PrijaveABC.Locate('IMEGOSTA',Niz,[loPartialKey]);
      if tcharacter.isletter(key) then
        Result := dmListe.tblSQL_PrijaveABC.Locate('IMEGOSTA',Niz,[loPartialKey])
      else if tcharacter.isnumber(key) then
        {Result := }dmListe.tblSQL_PrijaveABC.Locate('PROSTOR_ID',Niz,[loPartialKey]);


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
      if (cbSearch.ItemIndex = 1) AND (Niz_like <> '') then begin
        Niz_like := '';
        PostaviPregled(Self);
      end;
      Niz_like := '';

      Key := #0;
    end;
  end;
end;

procedure TfrmGostiABC.grdGostiABCKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F2     : begin
                  edtSearch.Text := '';
                  if (Niz_like <> '') then begin
                     Niz_like := '';
                     PostaviPregled(Self);
                  end;
                  Niz_like := '';

                  if cbSearch.ItemIndex = 0 then
                    cbSearch.ItemIndex := 1
                  else
                    cbSearch.ItemIndex := 0;
                end;
  end;
end;

procedure TfrmGostiABC.rgStatusClick(Sender: TObject);
begin
  if rgStatus.ItemIndex = 0 then begin
    cmbStatusGosta.Visible := false;
    Label20.Visible := false;
  end
  else begin
    cmbStatusGosta.Visible := true;
    Label20.Visible := true;
  end;
end;

procedure TfrmGostiABC.rgTip_GostClick(Sender: TObject);
begin
  if rgTip_Gost.ItemIndex = 0 then begin
    cmbTip_gost.Visible := false;
    Label6.Visible := false;
  end
  else begin
    cmbTip_gost.Visible := true;
    Label6.Visible := true;
    cmbTip_gost.SetFocus;
  end;
end;

procedure TfrmGostiABC.rgTip_ProgClick(Sender: TObject);
begin
  if rgTip_Prog.ItemIndex = 0 then begin
    cmbTip_Prog.Visible := false;
    Label18.Visible := false;
  end
  else begin
    cmbTip_Prog.Visible := true;
    Label18.Visible := true;
    cmbTip_Prog.SetFocus;
  end;
end;

procedure TfrmGostiABC.rgDrzavaClick(Sender: TObject);
begin
  if rgDrzava.ItemIndex = 0 then begin
    cmbDrzava.Visible := false;
    Label16.Visible := false;
  end
  else begin
    cmbDrzava.Visible := true;
    Label16.Visible := true;
    cmbDrzava.SetFocus;
  end;
end;

procedure TfrmGostiABC.cmbStatusGostaChange(Sender: TObject);
begin
  StatusGosta := sqlStatus_gostaSTATUS_GOSTA_ID.AsString;
end;

procedure TfrmGostiABC.cmbTip_gostChange(Sender: TObject);
begin
  Tip_gost := sqlTip_gostTIP_GOST_ID.AsInteger;
end;

procedure TfrmGostiABC.cmbTip_progChange(Sender: TObject);
begin
  Tip_prog := sqlTip_progTIP_PROGRAM_ID.AsInteger;
end;


procedure TfrmGostiABC.cxGrid1DBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
    if SAVA_Tocka_prm then begin
      if (AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('CRM').Index] <> Null) and
         (AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('CRM').Index] <> 0) then
//         (AViewInfo.GridRecord.Values[TcxGridDBTableView(Sender).GetColumnByFieldName('CRM').Index] <> '') then
      begin
        ACanvas.Font.Style := [fsBold];
        if (AViewInfo.Selected = False) AND (AViewInfo.Focused = False) then
          ACanvas.Font.Color := clGreen;
      end;
    end;
end;

procedure TfrmGostiABC.cmbDrzavaChange(Sender: TObject);
begin
  Drzava := sqlDrzavaDRZAVA_ID.AsInteger;
end;

procedure TfrmGostiABC.rgRojstniDanClick(Sender: TObject);
begin
  if rgRojstniDan.ItemIndex = 0 then begin
    EditDatumOd.Visible := false;
    EditDatumDo.Visible := false;
    Label10.Visible := false;
    Label3.Visible := false;
  end
  else begin
    EditDatumOd.Visible := true;
    EditDatumDo.Visible := true;
    Label10.Visible := true;
    Label3.Visible := true;
    EditDatumOd.SetFocus;
  end
end;

procedure TfrmGostiABC.EditDatumOdExit(Sender: TObject);
begin
  dmListe.DatumOd := Int(StrToDate(EditDatumOd.Text+IntToStr(Leto)));
end;

procedure TfrmGostiABC.EditDatumDoExit(Sender: TObject);
begin
  dmListe.DatumDo := Int(StrToDate(EditDatumDo.Text+IntToStr(Leto)));
end;

procedure TfrmGostiABC.edOdKredKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  SifK : LongInt;
  NazK : string;
begin
  case Key of
    VK_F2     : if ListaPartnerjev(SifK,NazK) then begin
                  OdKreditor := SifK;
                  edOdKred.Text := IntToStr(SifK);
                  NazivOdKred.Text := NazK;
                end;
    VK_BACK   : begin
                  OdKreditor := 0;
                  edOdKred.Text := '';
                  NazivOdKred.Text := '';
                end;
  end;
end;

procedure TfrmGostiABC.edDoKredKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  SifK : LongInt;
  NazK : string;
begin
  case Key of
    VK_F2     : if ListaPartnerjev(SifK,NazK) then begin
                  DoKreditor := SifK;
                  edDoKred.Text := IntToStr(SifK);
                  NazivDoKred.Text := NazK;
                end;
    VK_BACK   : begin
                  DoKreditor := 0;
                  edDoKred.Text := '';
                  NazivDoKred.Text := '';
                end;
  end;
end;

procedure TfrmGostiABC.grdGostiABCTitleClick(Column: TColumn);
//var
//  I : integer;
begin
//  {if Column.Index in [0,2,9] then begin}
//  if Column.FieldName = 'IMEGOSTA' then
//    Sort := 0
//  else if Column.FieldName = 'PROSTOR_ID' then
//    Sort := 1
//  else if Column.FieldName = 'OBRAT' then
//    Sort := 2
//  else if Column.FieldName = 'PRIPADNOST' then
//    Sort := 4
//  else
//    Exit;
//
//  for I:=0 to grdGostiABC.Columns.Count-1 do
//    grdGostiABC.Columns.Items[I].Title.Color := clBtnFace;
//
//  Column.Title.Color := clHighlightText;
//
//  PostaviPregled(Self);
end;

procedure TfrmGostiABC.cbVsiObratiClick(Sender: TObject);
begin
  with dmListe do
    if cbVsiObrati.Checked then begin
      EditObrat.Text := NazivObrata(OceObrat);
    end
    else begin
      EditObrat.Text := NazivObrata(TekociObrat);
    end;

  if not InitFrm then
    cxGrid1.SetFocus;
//      grdGostiABC.SetFocus;
  {PostaviPregled(Self);}
end;

procedure TfrmGostiABC.cbCeneClick(Sender: TObject);
begin
  if cbCene.Checked then
    cbKriticni.Visible := true
  else
    cbKriticni.Visible := false;

end;

procedure TfrmGostiABC.FormCreate(Sender: TObject);
var
  I : integer;
begin
//    WindowState:=wsMaximized;
//  if Recepcija_prm = 'HIT' then begin
//    grdGostiABC.Columns.Items[14].Free;
//
//    grdGostiABC.Columns.Items[0].Width := 140;
//    grdGostiABC.Columns.Items[1].Width := 30;
//    grdGostiABC.Columns.Items[2].Width := 40;
//    grdGostiABC.Columns.Items[7].Width := 80;
//    grdGostiABC.Columns.Items[11].Width := 140;
//    grdGostiABC.Columns.Items[12].Width := 60;
//    grdGostiABC.Columns.Items[13].Width := 50;
//    grdGostiABC.Columns.Items[14].Width := 120;
//    grdGostiABC.Columns.Items[15].Width := 120;
//    grdGostiABC.Columns.Items[17].Width := 30;
//
//    for I := 18 downto 2 do begin
//      grdGostiABC.Columns.Items[I+1].FieldName := grdGostiABC.Columns.Items[I].FieldName;
//      grdGostiABC.Columns.Items[I+1].Title.Caption := grdGostiABC.Columns.Items[I].Title.Caption;
//      grdGostiABC.Columns.Items[I+1].Width := grdGostiABC.Columns.Items[I].Width;
//    end;
//
//    grdGostiABC.Columns.Items[2].FieldName := grdGostiABC.Columns.Items[17].FieldName;            // < SPOL
//    grdGostiABC.Columns.Items[2].Title.Caption := grdGostiABC.Columns.Items[17].Title.Caption;
//    grdGostiABC.Columns.Items[2].Width := grdGostiABC.Columns.Items[17].Width;
//
//    grdGostiABC.Columns.Items[17].FieldName := grdGostiABC.Columns.Items[6].FieldName;            // DAT_PRI >
//    grdGostiABC.Columns.Items[17].Title.Caption := grdGostiABC.Columns.Items[6].Title.Caption;
//    grdGostiABC.Columns.Items[17].Width := grdGostiABC.Columns.Items[6].Width;
//
//    for I := 7 to 12 do begin
//      grdGostiABC.Columns.Items[I-1].FieldName := grdGostiABC.Columns.Items[I].FieldName;
//      grdGostiABC.Columns.Items[I-1].Title.Caption := grdGostiABC.Columns.Items[I].Title.Caption;
//      grdGostiABC.Columns.Items[I-1].Width := grdGostiABC.Columns.Items[I].Width;
//    end;
//
//    grdGostiABC.Columns.Items[12].FieldName := grdGostiABC.Columns.Items[6].FieldName;            // DAT_ODH >
//    grdGostiABC.Columns.Items[12].Title.Caption := grdGostiABC.Columns.Items[6].Title.Caption;
//    grdGostiABC.Columns.Items[12].Width := grdGostiABC.Columns.Items[6].Width;
//
//    for I := 7 to 12 do begin
//      grdGostiABC.Columns.Items[I-1].FieldName := grdGostiABC.Columns.Items[I].FieldName;
//      grdGostiABC.Columns.Items[I-1].Title.Caption := grdGostiABC.Columns.Items[I].Title.Caption;
//      grdGostiABC.Columns.Items[I-1].Width := grdGostiABC.Columns.Items[I].Width;
//    end;
//
//    grdGostiABC.Columns.Items[11].FieldName := grdGostiABC.Columns.Items[17].FieldName;            // < DAT_PRI
//    grdGostiABC.Columns.Items[11].Title.Caption := grdGostiABC.Columns.Items[17].Title.Caption;
//    grdGostiABC.Columns.Items[11].Width := grdGostiABC.Columns.Items[17].Width;
//
//    for I := 16 downto 13 do begin
//      grdGostiABC.Columns.Items[I+1].FieldName := grdGostiABC.Columns.Items[I].FieldName;
//      grdGostiABC.Columns.Items[I+1].Title.Caption := grdGostiABC.Columns.Items[I].Title.Caption;
//      grdGostiABC.Columns.Items[I+1].Width := grdGostiABC.Columns.Items[I].Width;
//    end;
//
//    grdGostiABC.Columns.Items[13].FieldName := grdGostiABC.Columns.Items[19].FieldName;            // < OPOMBA
//    grdGostiABC.Columns.Items[13].Title.Caption := grdGostiABC.Columns.Items[19].Title.Caption;
//    grdGostiABC.Columns.Items[13].Width := grdGostiABC.Columns.Items[19].Width;
//
//    grdGostiABC.Columns.Items[19].Free;
//
//  end
//  else
//    grdGostiABC.Columns.Items[3].Free;

end;

procedure TfrmGostiABC.cbSearchChange(Sender: TObject);
begin
  edtSearch.Text := '';
  if (Niz_like <> '') then begin
     Niz_like := '';
     PostaviPregled(Self);
  end;
  Niz_like := '';
  cxGrid1.SetFocus;
//      grdGostiABC.SetFocus;
end;

procedure TfrmGostiABC.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
    sqlStatus_gosta.Close;
    sqlTip_gost.Close;
    sqlTip_prog.Close;
    sqlDrzava.Close;
    dmliste.tblSQL_PrijaveABC.Close;

end;

procedure TfrmGostiABC.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      if dmListe.PodajImeExcel_xls(PotGosti_prm, 'SEZNAM_GOSTOV', ImeDat) then begin
//        ExportGridToExcel(ImeDat,cxGrid1,TRUE,TRUE,TRUE,'xls');
        ExportGridToXLSX(ImeDat,cxGrid1);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      ExportGridToXLSX('SEZNAM_GOSTOV.xlsx',cxGrid1);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

end.
