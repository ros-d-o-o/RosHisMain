unit FormKuhinja_Napoved;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Mask, StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, ComCtrls, 
  MipsComp, wwdblook, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, dxScrollbarAnnotations;

type
  TfrmKuhinja_Napoved = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    pnlGlava: TPanel;
    Label4: TLabel;
    Label5: TLabel;
    EditDatumOd: TMaskEdit;
    EditDatumDo: TMaskEdit;
    pnlSkupaj: TPanel;
    Label2: TLabel;
    SkupGostov: TEdit;
    Label9: TLabel;
    SkupZajtrki: TEdit;
    SkupKosila: TEdit;
    SkupVecerje: TEdit;
    SkupZajtrki_O: TEdit;
    SkupKosila_O: TEdit;
    SkupVecerje_O: TEdit;
    Label3: TLabel;
    rgTip_Gost: TRadioGroup;
    Label7: TLabel;
    cmbTip_gost: TwwDBLookupCombo;
    Label8: TLabel;
    rgTip_Prog: TRadioGroup;
    Label18: TLabel;
    cmbTip_prog: TwwDBLookupCombo;
    sqlTip_gost: TFDQuery;
    sqlTip_gostNAZIV: TStringField;
    sqlTip_gostTIP_GOST_ID: TFloatField;
    sqlTip_gostNAC_OBR_STORITEV: TFloatField;
    sqlTip_gostVRSTA_CENIK: TFloatField;
    sqlTip_gostPREOBLACENJE: TFloatField;
    sqlTip_prog: TFDQuery;
    sqlTip_progNAZIV: TStringField;
    sqlTip_progTIP_PROGRAM_ID: TFloatField;
    sqlTip_progSTORITEV_ID_ZDR: TFloatField;
    sqlTip_progOPROSCEN: TStringField;
    Label10: TLabel;
    edOdKred: TEdit;
    NazivOdKred: TEdit;
    Label12: TLabel;
    Label11: TLabel;
    edDoKred: TEdit;
    NazivDoKred: TEdit;
    cbObratOd: TComboBox;
    Label20: TLabel;
    cbObratDo: TComboBox;
    sqlOsnova: TFDQuery;
    cbSkupine: TCheckBox;
    sqlOsnovaMsSql: TFDQuery;
    Label17: TLabel;
    cbKategorija: TComboBox;
    Panel4: TPanel;
    sqlKuh_napoved: TFDQuery;
    sqlKuh_napovedOBRAT_ID: TFloatField;
    sqlKuh_napovedOBRAT: TStringField;
    sqlKuh_napovedDATUM: TDateTimeField;
    sqlKuh_napovedPARTNER_ID: TFloatField;
    sqlKuh_napovedSKUPINA: TStringField;
    sqlKuh_napovedPRIHOD: TDateTimeField;
    sqlKuh_napovedODHOD: TDateTimeField;
    sqlKuh_napovedDRZAVA_ID: TFloatField;
    sqlKuh_napovedOZNAKA: TStringField;
    sqlKuh_napovedNAZIV: TStringField;
    sqlKuh_napovedSTATUS_G: TStringField;
    sqlKuh_napovedOSEB: TFloatField;
    sqlKuh_napovedKOLICINA_Z: TFloatField;
    sqlKuh_napovedKOLICINA_K: TFloatField;
    sqlKuh_napovedKOLICINA_V: TFloatField;
    sqlKuh_napovedKUHINJA_ID: TFloatField;
    sqlKuh_napovedKUHINJA_ID_K: TFloatField;
    sqlKuh_napovedKUHINJA_ID_V: TFloatField;
    sqlKuh_napovedOBRAT_Z: TStringField;
    sqlKuh_napovedOBRAT_K: TStringField;
    sqlKuh_napovedOBRAT_V: TStringField;
    sqlKuh_napovedTIP_OBROKA_Z: TStringField;
    sqlKuh_napovedTIP_OBROKA_K: TStringField;
    sqlKuh_napovedTIP_OBROKA_V: TStringField;
    dsKuh_napoved: TDataSource;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1DBTableView1OBRAT_ID: TcxGridDBColumn;
    cxGrid1DBTableView1OBRAT: TcxGridDBColumn;
    cxGrid1DBTableView1DATUM: TcxGridDBColumn;
    cxGrid1DBTableView1PARTNER_ID: TcxGridDBColumn;
    cxGrid1DBTableView1SKUPINA: TcxGridDBColumn;
    cxGrid1DBTableView1PRIHOD: TcxGridDBColumn;
    cxGrid1DBTableView1ODHOD: TcxGridDBColumn;
    cxGrid1DBTableView1DRZAVA_ID: TcxGridDBColumn;
    cxGrid1DBTableView1OZNAKA: TcxGridDBColumn;
    cxGrid1DBTableView1NAZIV: TcxGridDBColumn;
    cxGrid1DBTableView1STATUS_G: TcxGridDBColumn;
    cxGrid1DBTableView1OSEB: TcxGridDBColumn;
    cxGrid1DBTableView1KOLICINA_Z: TcxGridDBColumn;
    cxGrid1DBTableView1TIP_OBROKA_Z: TcxGridDBColumn;
    cxGrid1DBTableView1KOLICINA_K: TcxGridDBColumn;
    cxGrid1DBTableView1TIP_OBROKA_K: TcxGridDBColumn;
    cxGrid1DBTableView1KOLICINA_V: TcxGridDBColumn;
    cxGrid1DBTableView1TIP_OBROKA_V: TcxGridDBColumn;
    cxGrid1DBTableView1KUHINJA_ID: TcxGridDBColumn;
    cxGrid1DBTableView1KUHINJA_ID_K: TcxGridDBColumn;
    cxGrid1DBTableView1KUHINJA_ID_V: TcxGridDBColumn;
    cxGrid1DBTableView1OBRAT_Z: TcxGridDBColumn;
    cxGrid1DBTableView1OBRAT_K: TcxGridDBColumn;
    cxGrid1DBTableView1OBRAT_V: TcxGridDBColumn;
    cbDrzave: TCheckBox;
    cbStatusGost: TCheckBox;
    Label1: TLabel;
    cbRestavracija: TComboBox;
    sqlKuh_napovedKOLICINA_Z_O: TFloatField;
    sqlKuh_napovedKOLICINA_K_O: TFloatField;
    sqlKuh_napovedKOLICINA_V_O: TFloatField;
    cxGrid1DBTableView1KOLICINA_Z_O: TcxGridDBColumn;
    cxGrid1DBTableView1KOLICINA_K_O: TcxGridDBColumn;
    cxGrid1DBTableView1KOLICINA_V_O: TcxGridDBColumn;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel5: TPanel;
    sqlOsn_old: TFDQuery;
    sqlWithMsSQL: TFDQuery;
    sqlOsn_save: TFDQuery;
    sqlOsnovaVIEW: TFDQuery;
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure rgTip_GostClick(Sender: TObject);
    procedure rgTip_ProgClick(Sender: TObject);
    procedure cmbTip_gostChange(Sender: TObject);
    procedure cmbTip_progChange(Sender: TObject);
    procedure edOdKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edDoKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbObratOdChange(Sender: TObject);
    procedure cbObratDoChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cbKategorijaChange(Sender: TObject);
    procedure cxGrid1Enter(Sender: TObject);
    procedure cbRestavracijaChange(Sender: TObject);
    procedure cbRestavracijaExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    TipProstora,S_Gostov,
    S_Zaj,S_Kos,S_Vec,
    S_Zaj_O,S_Kos_O,S_Vec_O : LongInt;

    Tip_gost,Tip_prog : Integer;
    OdKreditor,DoKreditor : LongInt;

    procedure PostaviPregled;
  public
    { Public declarations }
    IzbranaRest : integer;
    OdObrata, DoObrata : Integer;
    IzbranaKat : Integer;
    procedure ObdelajNapovedKuhinji;
  end;

var
  frmKuhinja_Napoved: TfrmKuhinja_Napoved;

implementation

uses
  DataSQL, UnitListeREC, UnitKonvertSQL, DataListe, AppGlob,
  Global_params, UnitPrevod, FormQR_Kuhinja_Napoved, FormStylesRcp;

{$R *.DFM}

procedure TfrmKuhinja_Napoved.ObdelajNapovedKuhinji;
var
  D : TDateTime;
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

    cbDrzave.Checked := false;
    cbSkupine.Checked := false;

//    SkupZajtrki_O.Visible := false;
//    SkupKosila_O.Visible := false;
//    SkupVecerje_O.Visible := false;

    cbSkupine.Checked := false;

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
      Label9.Caption := PrevedenTekst('Od obrata');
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


    D := Date;
    EditDatumOd.Text := DateToStr(D);
    DatumOd := Int(D);

    EditDatumDo.Text := DateToStr(D+10);
    DatumDo := Int(D+10);

    rgTip_Gost.ItemIndex := 0;
    cmbTip_gost.Visible := false;
    Label7.Visible := false;
    sqlTip_gost.Open;

    rgTip_Prog.ItemIndex := 0;
    cmbTip_prog.Visible := false;
    Label18.Visible := false;
    sqlTip_prog.Open;

    if Kuhinja_VIEW_prm then begin
      rgTip_Gost.Enabled := false;
      rgTip_Prog.Enabled := false;
    end;

    Tip_gost := 0;
    Tip_prog := 0;

    OdKreditor := 0;
    DoKreditor := 0;
    edOdKred.Text := '';
    edDoKred.Text := '';
    NazivOdKred.Text := '';
    NazivDoKred.Text := '';


    SkupGostov.Text := '';

    ActiveControl := cbRestavracija;


//  if not btnCancel.Enabled then
//     Show
//   else
     ShowModal;

    sqlKuh_napoved.Close;
    sqlTip_gost.Close;
    sqlTip_prog.Close;
  end;
end;

procedure TfrmKuhinja_Napoved.PostaviPregled;
var
  TG,TP, OdK,DoK : LongInt;

  procedure DolociSkupneVrednosti;
  begin
    S_Gostov := 0;
    S_Zaj := 0;
    S_Kos := 0;
    S_Vec := 0;
    S_Zaj_O := 0;
    S_Kos_O := 0;
    S_Vec_O := 0;

    with dmListe do begin
      sqlKuh_napoved.DisableControls;
      sqlKuh_napoved.First;
      while not sqlKuh_napoved.Eof do begin

        S_Gostov := S_Gostov + sqlKuh_napovedOSEB.AsInteger;
        S_Zaj := S_Zaj + sqlKuh_napovedKOLICINA_Z.AsInteger;
        S_Kos := S_Kos + sqlKuh_napovedKOLICINA_K.AsInteger;
        S_Vec := S_Vec + sqlKuh_napovedKOLICINA_V.AsInteger;

        S_Zaj_O := S_Zaj_O + sqlKuh_napovedKOLICINA_Z_O.AsInteger;
        S_Kos_O := S_Kos_O + sqlKuh_napovedKOLICINA_K_O.AsInteger;
        S_Vec_O := S_Vec_O + sqlKuh_napovedKOLICINA_V_O.AsInteger;

        sqlKuh_napoved.Next;
      end;
      sqlKuh_napoved.First;
      sqlKuh_napoved.EnableControls;

      SkupGostov.Text := IntToStr(S_Gostov);
      SkupZajtrki.Text := IntToStr(S_Zaj);
      SkupKosila.Text := IntToStr(S_Kos);
      SkupVecerje.Text := IntToStr(S_Vec);
      SkupZajtrki_O.Text := IntToStr(S_Zaj_O);
      SkupKosila_O.Text := IntToStr(S_Kos_O);
      SkupVecerje_O.Text := IntToStr(S_Vec_O);
    end;
  end;

  procedure ZapisiSQL;
  Var myFile : TextFile;
  begin
    AssignFile(myFile, GetCurrentDir +'\test_sql.txt');
    ReWrite(myFile);
    WriteLn(myFile, sqlKuh_napoved.SQL.Text);
    CloseFile(myFile);
  end;

begin
  with dmListe do begin

    TG := 0;
    TP := 0;
    if rgTip_Gost.ItemIndex = 1 then
      TG := Tip_gost;

    if rgTip_Prog.ItemIndex = 1 then
      TP := Tip_prog;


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
      DoK := 0;
    end;

    sqlKuh_napoved.Close;
//    if MsSql then begin
//      if cbSkupine.Checked then
//        sqlKuh_napoved.SQL.Text := 'select DATUM, SKUPINA, PRIHOD, ODHOD, DRZAVA_ID, OZNAKA, NAZIV,'+
//                                  sqlOsnovaMsSql.SQL.Text +
//                                  ' group by DATUM,SKUPINA,PRIHOD,ODHOD,DRZAVA_ID,OZNAKA,NAZIV '+
//                                  ' order by DATUM,SKUPINA,PRIHOD,DRZAVA_ID'
//      else
//        sqlKuh_napoved.SQL.Text := 'select DATUM, '' '' SKUPINA, GETDATE() PRIHOD, GETDATE() ODHOD, DRZAVA_ID, OZNAKA, NAZIV,'+
//                                  sqlOsnovaMsSql.SQL.Text +
//                                  ' group by DATUM,DRZAVA_ID,OZNAKA,NAZIV '+
//                                  ' order by DATUM,DRZAVA_ID';
//    end
//    else begin


      if MsSql then
        sqlKuh_napoved.SQL.Text := sqlWithMsSQL.SQL.Text
      else
        sqlKuh_napoved.SQL.Text := '';

      if IzbranaRest <> 0 then
        sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text + 'select 0.0 OBRAT_ID, cast(null as char(30)) OBRAT, DATUM, '
      else
        sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text + 'select OBRAT_ID, OBRAT, DATUM, ';


      if cbSkupine.Checked then
        sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text + 'PARTNER_ID, SKUPINA, PRIHOD, ODHOD, '
      else begin
        if MsSql then
          sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text + '0.0 PARTNER_ID, cast(null as char(80)) SKUPINA, GetDate() PRIHOD, GetDate() ODHOD, '
        else
          sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text + '0.0 PARTNER_ID, cast(null as char(80)) SKUPINA, SysDate PRIHOD, SysDate ODHOD, ';
      end;

      if cbDrzave.Checked then
        sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text + 'DRZAVA_ID,OZNAKA,NAZIV, '
      else
        sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text + '0.0 DRZAVA_ID, cast(null as char(5)) OZNAKA, cast(null as char(20)) NAZIV, ';

      if cbStatusGost.Checked then
        sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text + 'STATUS_G, '
      else
        sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text + 'cast(null as char(30)) STATUS_G, ';


      if IzbranaRest <> 0 then begin

        sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text +
          'sum(OSEB) OSEB, '+
          'sum(KOLICINA_Z) KOLICINA_Z, '+
          'sum(KOLICINA_K) KOLICINA_K, '+
          'sum(KOLICINA_V) KOLICINA_V, '+
          'sum(KOLICINA_Z_O) KOLICINA_Z_O, '+
          'sum(KOLICINA_K_O) KOLICINA_K_O, '+
          'sum(KOLICINA_V_O) KOLICINA_V_O, '+
          '0.0 KUHINJA_ID, 0.0 KUHINJA_ID_K, 0.0 KUHINJA_ID_V, '+
          'cast(null as char(30)) OBRAT_Z, cast(null as char(30)) OBRAT_K, cast(null as char(30)) OBRAT_V, '+
          'TIP_OBROKA as TIP_OBROKA_Z, '+
          'cast(null as char(30)) TIP_OBROKA_K, cast(null as char(30)) TIP_OBROKA_V '+
        ' from ( ';

        if MsSql then
          sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text + sqlOsnovaMsSql.SQL.Text
        else if Kuhinja_VIEW_prm then
          sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text + sqlOsnovaVIEW.SQL.Text
        else
          sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text + sqlOsnova.SQL.Text;

        sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text +
        ') K ';


//
//        sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text +
//          'sum(OSEB) OSEB, '+
//          'sum(case when KUHINJA_ID  =:SM_Kuh then KOLICINA_Z-KOLICINA_Z_O else 0 end) KOLICINA_Z, '+
//          'sum(case when KUHINJA_ID_K=:SM_Kuh then KOLICINA_K-KOLICINA_K_O else 0 end) KOLICINA_K, '+
//          'sum(case when KUHINJA_ID_V=:SM_Kuh then KOLICINA_V-KOLICINA_V_O else 0 end) KOLICINA_V, '+
//          'sum(case when KUHINJA_ID  =:SM_Kuh then KOLICINA_Z_O else 0 end) KOLICINA_Z_O, '+
//          'sum(case when KUHINJA_ID_K=:SM_Kuh then KOLICINA_K_O else 0 end) KOLICINA_K_O, '+
//          'sum(case when KUHINJA_ID_V=:SM_Kuh then KOLICINA_V_O else 0 end) KOLICINA_V_O, '+
//          '0.0 KUHINJA_ID, 0.0 KUHINJA_ID_K, 0.0 KUHINJA_ID_V, '+
//          'cast(null as char(30)) OBRAT_Z, cast(null as char(30)) OBRAT_K, cast(null as char(30)) OBRAT_V, '+
//          'coalesce(TIP_OBROKA_V,TIP_OBROKA_K,TIP_OBROKA_Z) TIP_OBROKA_Z, '+
//          'cast(null as char(30)) TIP_OBROKA_K, cast(null as char(30)) TIP_OBROKA_V '+
//        ' from ( ';
//
//        if MsSql then
//          sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text + sqlOsnovaMsSql.SQL.Text
//        else
//          sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text + sqlOsnova.SQL.Text;
//
//        sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text +
//        ') K ';
//
//        sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text +
//         ' where case when Kolicina_Z=0 then 0 else KUHINJA_ID end = :SM_Kuh'+
//            ' or case when Kolicina_K=0 then 0 else KUHINJA_ID_K end = :SM_Kuh'+
//            ' or case when Kolicina_V=0 then 0 else KUHINJA_ID_V end = :SM_Kuh';
      end
      else begin

        sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text +
          'sum(OSEB) OSEB, '+
          'sum(KOLICINA_Z-KOLICINA_Z_O) KOLICINA_Z, sum(KOLICINA_K-KOLICINA_K_O) KOLICINA_K, sum(KOLICINA_V-KOLICINA_V_O) KOLICINA_V, '+
          'sum(KOLICINA_Z_O) KOLICINA_Z_O, sum(KOLICINA_K_O) KOLICINA_K_O, sum(KOLICINA_V_O) KOLICINA_V_O, '+
          'KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V, '+
          'OBRAT_Z, OBRAT_K, OBRAT_V, '+
          'TIP_OBROKA_Z, TIP_OBROKA_K, TIP_OBROKA_V '+
        ' from ( ';

        if MsSql then
          sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text + sqlOsnovaMsSql.SQL.Text
        else if Kuhinja_VIEW_prm then
          sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text + sqlOsnovaVIEW.SQL.Text
        else
          sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text + sqlOsnova.SQL.Text;

        sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text +
        ') K ';
      end;

      if IzbranaRest <> 0 then
        sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text + ' group by DATUM, '
      else
        sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text + ' group by OBRAT_ID, OBRAT, DATUM, ';

      if cbSkupine.Checked then
        sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text + 'PARTNER_ID, SKUPINA, PRIHOD, ODHOD, ';

      if cbDrzave.Checked then
        sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text + 'DRZAVA_ID, OZNAKA, NAZIV, ';

      if cbStatusGost.Checked then
        sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text + 'STATUS_G, ';

      if IzbranaRest <> 0 then
        sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text +
          'TIP_OBROKA '
      else
        sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text +
          'KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V, '+
          'OBRAT_Z, OBRAT_K, OBRAT_V, '+
          'TIP_OBROKA_Z, TIP_OBROKA_K, TIP_OBROKA_V ';


      if MsSql then
        sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text +
          ' order by OBRAT_ID, DATUM, SKUPINA, PRIHOD, DRZAVA_ID, TIP_OBROKA_Z, TIP_OBROKA_K, TIP_OBROKA_V'
      else
        sqlKuh_napoved.SQL.Text := sqlKuh_napoved.SQL.Text +
          ' order by OBRAT_ID, DATUM, SKUPINA, PRIHOD, DRZAVA_ID, TIP_OBROKA_Z NULLS FIRST, TIP_OBROKA_K NULLS FIRST, TIP_OBROKA_V NULLS FIRST';


//    ZapisiSQL;

    if IzbranaRest <> 0 then
      sqlKuh_napoved.ParamByName('SM_Kuh').AsInteger := IzbranaRest;

    if Kuhinja_VIEW_prm then begin
      sqlKuh_napoved.ParamByName('OdObrat').AsInteger := OdObrata;
      sqlKuh_napoved.ParamByName('DoObrat').AsInteger := DoObrata;
      sqlKuh_napoved.ParamByName('DatumOd').AsDateTime := DatumOd;
      sqlKuh_napoved.ParamByName('DatumDo').AsDateTime := DatumDo;
      sqlKuh_napoved.ParamByName('Od_K').AsInteger := OdK;
      sqlKuh_napoved.ParamByName('Do_K').AsInteger := DoK;
    end
    else begin
      sqlKuh_napoved.ParamByName('OdObrat').AsInteger := OdObrata;
      sqlKuh_napoved.ParamByName('DoObrat').AsInteger := DoObrata;
      sqlKuh_napoved.paramByName('Kat').AsInteger:=IzbranaKat;
  //    if not MsSql then
      sqlKuh_napoved.ParamByName('OtrokStar').AsInteger := Kuhinj_otrok_prm;
      sqlKuh_napoved.ParamByName('DatumOd').AsDateTime := DatumOd;
      sqlKuh_napoved.ParamByName('DatumDo').AsDateTime := DatumDo;
      sqlKuh_napoved.ParamByName('DatDanes').AsDateTime := Date;
      sqlKuh_napoved.ParamByName('TG').AsInteger := TG;
      sqlKuh_napoved.ParamByName('TP').AsInteger := TP;
      sqlKuh_napoved.ParamByName('Od_K').AsInteger := OdK;
      sqlKuh_napoved.ParamByName('Do_K').AsInteger := DoK;
    end;
    sqlKuh_napoved.Prepare;
    sqlKuh_napoved.Open;
  end;

  cxGrid1DBTableView1OBRAT.Visible := IzbranaRest = 0;

  cxGrid1DBTableView1SKUPINA.Visible := cbSkupine.Checked;
  cxGrid1DBTableView1PRIHOD.Visible := cbSkupine.Checked;
  cxGrid1DBTableView1ODHOD.Visible := cbSkupine.Checked;

  cxGrid1DBTableView1OZNAKA.Visible := cbDrzave.Checked;
  cxGrid1DBTableView1NAZIV.Visible := cbDrzave.Checked;

  cxGrid1DBTableView1STATUS_G.Visible := cbStatusGost.Checked;

  if IzbranaRest = 0 then
    cxGrid1DBTableView1TIP_OBROKA_Z.Caption := 'Tip - zajtrk'
  else
    cxGrid1DBTableView1TIP_OBROKA_Z.Caption := 'Tip obroka';
  cxGrid1DBTableView1TIP_OBROKA_K.Visible := IzbranaRest = 0;
  cxGrid1DBTableView1TIP_OBROKA_V.Visible := IzbranaRest = 0;

  cxGrid1DBTableView1OBRAT_Z.Visible := IzbranaRest = 0;
  cxGrid1DBTableView1OBRAT_K.Visible := IzbranaRest = 0;
  cxGrid1DBTableView1OBRAT_V.Visible := IzbranaRest = 0;

  DolociSkupneVrednosti;


end;

procedure TfrmKuhinja_Napoved.EditDatumOdExit(Sender: TObject);
begin
  with dmListe do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmKuhinja_Napoved.EditDatumDoExit(Sender: TObject);
begin
  with dmListe do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmKuhinja_Napoved.btnTiskajClick(Sender: TObject);
begin
  try
    if QRKuhinja_Napoved = nil then begin
      QRKuhinja_Napoved:=TQRKuhinja_Napoved.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRNapovedKuh');
      Prevedi_formo(16, QRKuhinja_Napoved);
    end;

    TiskajNapovedKuhinji(1);
  finally
    QRKuhinja_Napoved.Free;
    QRKuhinja_Napoved:=Nil;
  end;
end;

procedure TfrmKuhinja_Napoved.rgTip_GostClick(Sender: TObject);
begin
  if rgTip_Gost.ItemIndex = 0 then begin
    cmbTip_gost.Visible := false;
    Label7.Visible := false;
  end
  else begin
    cmbTip_gost.Visible := true;
    Label7.Visible := true;
    //ActiveControl := cmbTip_gost;
  end;
end;

procedure TfrmKuhinja_Napoved.rgTip_ProgClick(Sender: TObject);
begin
  if rgTip_Prog.ItemIndex = 0 then begin
    cmbTip_Prog.Visible := false;
    Label18.Visible := false;
  end
  else begin
    cmbTip_Prog.Visible := true;
    Label18.Visible := true;
    //ActiveControl := cmbTip_Prog;
  end;
end;

procedure TfrmKuhinja_Napoved.cmbTip_gostChange(Sender: TObject);
begin
  Tip_gost := sqlTip_gostTIP_GOST_ID.AsInteger;
end;

procedure TfrmKuhinja_Napoved.cmbTip_progChange(Sender: TObject);
begin
  Tip_prog := sqlTip_progTIP_PROGRAM_ID.AsInteger;
end;

procedure TfrmKuhinja_Napoved.cxGrid1Enter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmKuhinja_Napoved.edOdKredKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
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

procedure TfrmKuhinja_Napoved.FormCreate(Sender: TObject);
begin
  sqlTip_gost.SQL.Text := KonvertSQL.Prevedi_SQL(sqlTip_gost.SQL.Text);
  sqlTip_prog.SQL.Text := KonvertSQL.Prevedi_SQL(sqlTip_prog.SQL.Text);
end;

procedure TfrmKuhinja_Napoved.FormShow(Sender: TObject);
begin
  pnlGlava.Height := Panel4.Height + Panel1.Height + {Panel2.Height +} Panel5.Height + Panel3.Height + 5;

  cbRestavracija.SetFocus;
end;

procedure TfrmKuhinja_Napoved.edDoKredKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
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

procedure TfrmKuhinja_Napoved.cbObratOdChange(Sender: TObject);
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

procedure TfrmKuhinja_Napoved.cbRestavracijaChange(Sender: TObject);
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

//    PostaviPregled;
  end;
end;

procedure TfrmKuhinja_Napoved.cbRestavracijaExit(Sender: TObject);
begin
  if cbRestavracija.ItemIndex=-1 then
    cbRestavracija.SetFocus;
end;

procedure TfrmKuhinja_Napoved.cbKategorijaChange(Sender: TObject);
begin
  with dmListe do
    IzbranaKat := dmListe.SifraKategorijeIzPozicije(cbKategorija.ItemIndex);
end;

procedure TfrmKuhinja_Napoved.cbObratDoChange(Sender: TObject);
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

end.
