unit FormListaStoritve;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Grids, DBGrids, StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxDateRanges,
  dxScrollbarAnnotations;

type
  TfrmListaStoritve = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    EditObrat: TEdit;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    dsListaStor: TDataSource;
    sqlListaStor: TFDQuery;
    edtSifStorOd: TEdit;
    edtStoritevOd: TEdit;
    Label4: TLabel;
    EditDatumOd: TMaskEdit;
    Label5: TLabel;
    EditDatumDo: TMaskEdit;
    sqlListaStorPRIJAVA_ID: TFloatField;
    sqlListaStorVRSTA_STORITVE: TFloatField;
    sqlListaStorSTORITEV_ID: TFloatField;
    sqlListaStorCENA_SIT: TFloatField;
    sqlListaStorKOLICINA: TFloatField;
    sqlListaStorDAT_ZAC: TDateTimeField;
    sqlListaStorImeGosta: TStringField;
    Label6: TLabel;
    EditKol: TEdit;
    Label7: TLabel;
    EditVred: TEdit;
    sqlListaStorZnesek: TFloatField;
    btnGastro: TSpeedButton;
    Label8: TLabel;
    EditUraOd: TMaskEdit;
    Label9: TLabel;
    EditUraDo: TMaskEdit;
    sqlListaStorNazivStor: TStringField;
    Label10: TLabel;
    rgIzbira: TRadioGroup;
    sqlListaStorRACUN_ID_PLACILO: TFloatField;
    btnTiskaj: TBitBtn;
    sqlListaStorOSEBA_ID: TFloatField;
    sqlListaStorPOGODBA_ID: TFloatField;
    sqlListaStorNazivStrMesto: TStringField;
    sqlListaStorGastRac: TFloatField;
    Label11: TLabel;
    rgOblika: TRadioGroup;
    sqlListaStorSOBAGOSTA: TFloatField;
    Label12: TLabel;
    rgIzpis: TRadioGroup;
    sqlListaStorDAT_KON: TDateTimeField;
    sqlListaStorDatumDo: TStringField;
    sqlListaStorOBLIKA_STORITVE: TFloatField;
    Label13: TLabel;
    rgPrij_Rez: TRadioGroup;
    sqlListaStorPrij_Rez: TStringField;
    sqlListaStorNAZIV_OSEBA: TStringField;
    sqlListaStorKoliko: TFloatField;
    sqlListaStorCena: TFloatField;
    sqlListaStorDatumOd: TStringField;
    sqlListaStorCENA_VLT: TFloatField;
    sqlListaStorVALUTA_ID: TFloatField;
    cbIzbiraDatum: TCheckBox;
    btnZdrastvo: TSpeedButton;
    cbIzloci: TCheckBox;
    sqlListaStorOBRAT: TFloatField;
    sqlListaStorReceptor: TStringField;
    Label14: TLabel;
    rgPrijavljeni: TRadioGroup;
    BitBtn1: TBitBtn;
    Label15: TLabel;
    edtSifStorDo: TEdit;
    edtStoritevDo: TEdit;
    Label16: TLabel;
    cbVsiObrati: TCheckBox;
    sqlListaStorDrzava: TStringField;
    sqlListaStorDATUM_RACUNA: TDateTimeField;
    grdListaStorDBTableView1: TcxGridDBTableView;
    grdListaStorLevel1: TcxGridLevel;
    grdListaStor: TcxGrid;
    grdListaStorDBTableView1ImeGosta: TcxGridDBColumn;
    grdListaStorDBTableView1Drzava: TcxGridDBColumn;
    grdListaStorDBTableView1SOBAGOSTA: TcxGridDBColumn;
    grdListaStorDBTableView1NazivStor: TcxGridDBColumn;
    grdListaStorDBTableView1Koliko: TcxGridDBColumn;
    grdListaStorDBTableView1Cena: TcxGridDBColumn;
    grdListaStorDBTableView1Znesek: TcxGridDBColumn;
    grdListaStorDBTableView1DatumOd: TcxGridDBColumn;
    grdListaStorDBTableView1DatumDo: TcxGridDBColumn;
    grdListaStorDBTableView1Receptor: TcxGridDBColumn;
    grdListaStorDBTableView1NazivStrMesto: TcxGridDBColumn;
    grdListaStorDBTableView1GastRac: TcxGridDBColumn;
    grdListaStorDBTableView1PRIJAVA_ID: TcxGridDBColumn;
    grdListaStorDBTableView1RACUN_ID_PLACILO: TcxGridDBColumn;
    grdListaStorDBTableView1DATUM_RACUNA: TcxGridDBColumn;
    grdListaStorDBTableView1VRSTA_STORITVE: TcxGridDBColumn;
    grdListaStorDBTableView1STORITEV_ID: TcxGridDBColumn;
    grdListaStorDBTableView1CENA_SIT: TcxGridDBColumn;
    grdListaStorDBTableView1KOLICINA: TcxGridDBColumn;
    grdListaStorDBTableView1DAT_ZAC: TcxGridDBColumn;
    grdListaStorDBTableView1DAT_KON: TcxGridDBColumn;
    grdListaStorDBTableView1OSEBA_ID: TcxGridDBColumn;
    grdListaStorDBTableView1POGODBA_ID: TcxGridDBColumn;
    grdListaStorDBTableView1OBLIKA_STORITVE: TcxGridDBColumn;
    grdListaStorDBTableView1Prij_Rez: TcxGridDBColumn;
    grdListaStorDBTableView1NAZIV_OSEBA: TcxGridDBColumn;
    grdListaStorDBTableView1CENA_VLT: TcxGridDBColumn;
    grdListaStorDBTableView1VALUTA_ID: TcxGridDBColumn;
    grdListaStorDBTableView1OBRAT: TcxGridDBColumn;
    cbPopravki: TCheckBox;
    sqlListaStorOPOMBA: TStringField;
    grdListaStorDBTableView1OPOMBA: TcxGridDBColumn;
    Panel4: TPanel;
    procedure PostaviPregled(Sender: TObject);
    procedure edtSifStorOdExit(Sender: TObject);
    procedure EditDatumExit(Sender: TObject);
    procedure sqlListaStorCalcFields(DataSet: TDataSet);
    procedure edtSifStorOdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnGastroClick(Sender: TObject);
    procedure rgIzbiraExit(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure rgIzbiraClick(Sender: TObject);
    procedure btnZdrastvoClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure rgPrijavljeniClick(Sender: TObject);
    procedure cbIzbiraDatumClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure edtSifStorDoExit(Sender: TObject);
    procedure edtSifStorDoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbVsiObratiClick(Sender: TObject);
    procedure grdListaStorDBTableView1OPOMBAGetCellHint(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      ACellViewInfo: TcxGridTableDataCellViewInfo; const AMousePos: TPoint;
      var AHintText: TCaption; var AIsHintMultiLine: Boolean;
      var AHintTextRect: TRect);
    procedure grdListaStorDBTableView1CustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
  private
    { Private declarations }
    VrstaStor,SifraStorOd,SifraStorDo : Integer;
  public
    { Public declarations }
    procedure ObdelajListoStoritve;
  end;

type
    TcxViewInfoAcess = class(TcxGridTableDataCellViewInfo);
    TcxPainterAccess = class(TcxGridTableDataCellPainter);

var
  frmListaStoritve: TfrmListaStoritve;

implementation

uses
  DataListe, DataStor_Cenik, FormQR_ListaStoritve, OdjavaGlob, AppGlob,
  Global_params, UnitKonvertSQL, AsciiStandard, FormStylesRcp;

{$R *.DFM}

procedure TfrmListaStoritve.ObdelajListoStoritve;
var T1 : TDateTime;
begin
  with dmListe do begin
    if VecObratov_prm then begin
      cbVsiObrati.Checked := false;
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

    VrstaStor := 5;
    SifraStorOd := 0;
    SifraStorDo := 0;
    edtSifStorOd.Text := '';
    edtStoritevOd.Text := '';
    edtSifStorDo.Text := '';
    edtStoritevDo.Text := '';

    DatumOd := Date;
    DatumDo := Date+1;
    T1 := EncodeTime(5,0,0,0);

    EditDatumOd.Text := DateToStr(DatumOd);
    EditDatumDo.Text := DateToStr(DatumDo);
    EditUraOd.Text := TimeToStr(T1);
    EditUraDo.Text := TimeToStr(T1);

    DatumOd := DatumOd + Frac(T1);
    DatumDo := DatumDo + Frac(T1);

    EditKol.Text  := '0';
    EditVred.Text := '0';
    sqlListaStor.Close;

    rgIzbira.ItemIndex := 0;
    rgOblika.ItemIndex := 0;
    rgIzpis.ItemIndex := 0;
    rgPrij_Rez.ItemIndex := 0;

    btnZdrastvo.Enabled := false;
    btnGastro.Enabled := false;


    rgPrijavljeni.ItemIndex := 0;
    cbIzbiraDatum.Enabled := rgPrijavljeni.ItemIndex = 1;
    cbIzbiraDatum.Checked := rgPrijavljeni.ItemIndex = 0;

    ActiveControl := rgIzbira;

    ShowModal;

  end;
end;

procedure TfrmListaStoritve.PostaviPregled(Sender: TObject);
var
  Stavek : string;
  SifOd,SifDo : integer;
  OdObr,DoObr : LongInt;

  procedure PostaviVrednosti;
  var
    Sk_kol,Sk_znes : Double;
  begin
    with dmListe do begin
      sqlListaStor.DisableControls;
      Sk_kol  := 0;
      Sk_znes := 0;
      sqlListaStor.First;
      while not sqlListaStor.Eof do begin

        {if sqlListaStorKOLICINA.AsFloat = 0 then begin
          Sk_kol  := Sk_kol  + 1;
          Sk_znes := Sk_znes + sqlListaStorCENA_SIT.AsFloat;
        end
        else begin}
          Sk_kol  := Sk_kol  + sqlListaStorKOLIKO.AsFloat;
          Sk_znes := Sk_znes + sqlListaStorZnesek.AsFloat;
        {end;}

        sqlListaStor.Next;
      end;

      EditKol.Text  := FormatFloat('########0',Sk_kol);
      EditVred.Text := FormatFloat('##,###,##0.00',Sk_znes);
      sqlListaStor.First;
      sqlListaStor.EnableControls;
    end;
  end;

  procedure PostaviVidnostPolj;
  var
    I,K : integer;
  begin
//    K := 0;
//    for I:=0 to grdListaStor.Columns.Count-1 do
//      if grdListaStor.Columns.Items[I].FieldName = 'Prij_Rez' then
//        K := I;
//
//    if (rgPrij_Rez.ItemIndex = 1) AND (not MsSQL) then begin
//      grdListaStor.Columns[K].Visible := true;
//    end
//    else begin
//      grdListaStor.Columns[K].Visible := false;
//    end;
//
//    K := 0;
//    for I:=0 to grdListaStor.Columns.Count-1 do
//      if grdListaStor.Columns.Items[I].FieldName = 'NazivStor' then
//        K := I;
//
//    if (rgIzbira.ItemIndex = 1) AND (SifOd<>0) AND (SifOd=SifDo) AND (not cbIzloci.Checked) then begin
//      grdListaStor.Columns[K].Visible := false;
//    end
//    else begin
//      grdListaStor.Columns[K].Visible := true;
//    end;

    grdListaStorDBTableView1Prij_Rez.Visible := (rgPrij_Rez.ItemIndex = 1) AND (not MsSQL);

  end;

begin
  with dmListe do begin

    if (SifraStorOd<>0) OR (SifraStorDo<>0) then begin
      if SifraStorOd<>0 then
        SifOd := SifraStorOd
      else
        SifOd := SifraStorDo;
      if SifraStorDo<>0 then
        SifDo := SifraStorDo
      else
        SifDo := SifraStorOd;
    end
    else begin
      SifOd := 0;
      SifDo := 0;
    end;

    PostaviVidnostPolj;

    if MsSQL then
      Stavek := 'select PREMESTITEV.PRIJAVA_ID,CAST(''P'' AS VARCHAR(50)) as NAZIV_OSEBA,'+
                       'PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,' +
                       'PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VALUTA_ID,PREMESTITEV.KOLICINA,' +
                       'PREMESTITEV.DAT_ZAC,PREMESTITEV.DAT_KON,' +
                       'PREMESTITEV.RACUN_ID_PLACILO,RACUNI.DATUM_RACUNA, PREMESTITEV.OSEBA_ID as OBRAT,PREMESTITEV.POGODBA_ID,PREMESTITEV.RECEPTOR_ID as OSEBA_ID,' +
                       'PREMESTITEV.OBLIKA_STORITVE,PREMEST.PROSTOR_ID AS SOBAGOSTA, PREMESTITEV.OPOMBA ' +
                 'from PREMESTITEV '+
                     ' LEFT OUTER JOIN PREMESTITEV PREMEST ON PREMESTITEV.PRIJAVA_ID = PREMEST.PRIJAVA_ID ' +
                                                        ' AND	PREMEST.VRSTA_STORITVE = 3 ' +
                                                        ' AND PREMEST.STATUS = '+#39+'A'+#39 +
                     ' LEFT OUTER JOIN RACUNI on PREMESTITEV.RACUN_ID_PLACILO = RACUNI.RACUN_ID '+
                                           ' and PREMESTITEV.RACUN_ZAP_PLACILO = RACUNI.RACUN_ZAP '+
               'where PREMESTITEV.PRIJAVLJEN<>'+#39+'S'+#39
                {' and PREMESTITEV.DAT_ZAC>='+FormatSQLDateTime(DatumOd) +}
                {' and PREMESTITEV.DAT_KON>='+FormatSQLDateTime(DatumOd) +
                ' and PREMESTITEV.DAT_ZAC<='+FormatSQLDateTime(DatumDo)}
    else
      Stavek := 'select /*+ cursor_sharing_exact */ PREMESTITEV.PRIJAVA_ID, CAST(''P'' AS VARCHAR2(50)) as NAZIV_OSEBA,'+
                       'PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,' +
                       'PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VALUTA_ID,PREMESTITEV.KOLICINA,' +
                       'PREMESTITEV.DAT_ZAC,PREMESTITEV.DAT_KON,' +
                       'PREMESTITEV.RACUN_ID_PLACILO,RACUNI.DATUM_RACUNA, PREMESTITEV.OSEBA_ID as OBRAT,PREMESTITEV.POGODBA_ID,PREMESTITEV.RECEPTOR_ID as OSEBA_ID,' +
                       'PREMESTITEV.OBLIKA_STORITVE,PREMEST.PROSTOR_ID as SobaGosta, PREMESTITEV.OPOMBA ' +
                  'from PREMESTITEV ' +
                     ' LEFT OUTER JOIN PREMESTITEV PREMEST ON PREMESTITEV.PRIJAVA_ID = PREMEST.PRIJAVA_ID ' +
                                                        ' AND	PREMEST.VRSTA_STORITVE = 3 ' +
                                                        ' AND PREMEST.STATUS = '+#39+'A'+#39 +
                     ' LEFT OUTER JOIN RACUNI on PREMESTITEV.RACUN_ID_PLACILO = RACUNI.RACUN_ID '+
                                           ' and PREMESTITEV.RACUN_ZAP_PLACILO = RACUNI.RACUN_ZAP '+
                 'where PREMESTITEV.PRIJAVLJEN<>'+#39+'S'+#39 ;
                  {' and PREMESTITEV.DAT_ZAC>='+FormatSQLDateTime(DatumOd) +}
                  {' and PREMESTITEV.DAT_KON>='+FormatSQLDateTime(DatumOd) +
                  ' and PREMESTITEV.DAT_ZAC<='+FormatSQLDateTime(DatumDo) +}


    if not (VecObratov_prm AND cbVsiObrati.Checked) then
      Stavek := Stavek + ' and PREMESTITEV.OBRAT_ID = ' + IntToStr(TekociObrat)
    else begin
      OdObr := Integer(SeznamObratov.Objects[0]);
      DoObr := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);

      Stavek := Stavek + ' and PREMESTITEV.OBRAT_ID BETWEEN ' + IntToStr(OdObr) +
                                                      ' AND ' + IntToStr(DoObr);
    end;

    if not cbPopravki.Checked then
      Stavek := Stavek + ' and PREMESTITEV.PRIJAVA_ID>=0 ';


    if cbIzbiraDatum.Checked then
      Stavek := Stavek + ' and PREMESTITEV.DAT_KON>='+FormatSQLDateTime(DatumOd) +
                         ' and PREMESTITEV.DAT_ZAC<='+FormatSQLDateTime(DatumDo);

    if rgPrijavljeni.ItemIndex = 1 then
      Stavek := Stavek + ' and PREMESTITEV.PRIJAVA_ID in (select PRIJAVA_ID from PRIJAVA where OBRAT_ID='+IntToStr(TekociObrat)+' AND PRIJAVLJEN='+#39+'D'+#39+')';
                         {' and PREMESTITEV.PRIJAVLJEN='+#39+'D'+#39}

    if (rgIzbira.ItemIndex = 1) AND (SifOd<>0) then begin
      if cbIzloci.Checked then
        Stavek := Stavek + ' and PREMESTITEV.VRSTA_STORITVE>='+IntToStr(VrstaStor) +
                           ' and not (PREMESTITEV.VRSTA_STORITVE='+IntToStr(VrstaStor) +
                                ' and PREMESTITEV.STORITEV_ID>='+IntToStr(SifOd) +
                                ' and PREMESTITEV.STORITEV_ID<='+IntToStr(SifDo) +
                                ')'
      else
        Stavek := Stavek + ' and PREMESTITEV.VRSTA_STORITVE='+IntToStr(VrstaStor) +
                           ' and PREMESTITEV.STORITEV_ID>='+IntToStr(SifOd) +
                           ' and PREMESTITEV.STORITEV_ID<='+IntToStr(SifDo);
    end
    else if (rgIzbira.ItemIndex = 1) then
      Stavek := Stavek + ' and PREMESTITEV.VRSTA_STORITVE='+IntToStr(VrstaStor)
    else
      Stavek := Stavek + ' and PREMESTITEV.VRSTA_STORITVE>='+IntToStr(VrstaStor);

    if rgIzpis.ItemIndex = 2 then
      Stavek := Stavek + ' and ((sign(PREMESTITEV.CENA_SIT*PREMESTITEV.KOLICINA)=-1)OR(sign(PREMESTITEV.CENA_VLT*PREMESTITEV.KOLICINA)=-1)) ';


    if (rgPrij_Rez.ItemIndex = 1) AND (not MsSQL) AND (rgPrijavljeni.ItemIndex = 0) then begin
      Stavek := 'select * from (' + Stavek;
      Stavek := Stavek + ' union all '+
                         'select REZERV_DOLOCILA.REZERVACIJA_ID as PRIJAVA_ID,REZERV_DOLOCILA.NAZIV_OSEBA,'+
                                'REZERV_STORITVE.VRSTA_STORITVE,REZERV_STORITVE.STORITEV_ID,'+
                                'REZERV_STORITVE.CENA as CENA_SIT,REZERV_STORITVE.CENA as CENA_VLT,REZERV_STORITVE.VALUTA_ID,' +
                                'REZERV_STORITVE.KOLICINA,REZERV_DOLOCILA.DATUM_ZAC as DAT_ZAC,REZERV_DOLOCILA.DATUM_KON as DAT_KON,'+
	                        '0.0 as RACUN_ID_PLACILO,null as DATUM_RACUNA, REZERV_DOLOCILA.OBRAT_ID as OBRAT, REZERV_STORITVE.POGODBA_ID, REZERV_DOLOCILA.OSEBA_ID, '+
                                'REZERV_STORITVE.OBLIKA_STORITVE, 0 as SobaGosta, CAST(null AS CHAR(255)) OPOMBA '+
                         'from REZERV_STORITVE,REZERV_DOLOCILA '+
                         'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STORITVE.REZERVACIJA_ID '+
                          ' and REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STORITVE.DOLOCILO_ID '+
                          ' and NVL(REZERV_DOLOCILA.STATUS,'+#39+' '+#39+') <> '+#39+'S'+#39+
                          ' and REZERV_DOLOCILA.OBRAT_ID='+IntToStr(TekociObrat) +
                          ' and REZERV_DOLOCILA.DATUM_KON>='+FormatSQLDateTime(DatumOd) +
                          ' and REZERV_DOLOCILA.DATUM_ZAC<='+FormatSQLDateTime(DatumDo) +
                          ' and REZERV_DOLOCILA.DATUM_ZAC>='+FormatSQLDateTime(Date);

      if (rgIzbira.ItemIndex = 1) AND (SifOd<>0) then begin
        if cbIzloci.Checked then
          Stavek := Stavek + ' and REZERV_STORITVE.VRSTA_STORITVE>='+IntToStr(VrstaStor) +
                             ' and not (REZERV_STORITVE.VRSTA_STORITVE='+IntToStr(VrstaStor) +
                                  ' and REZERV_STORITVE.STORITEV_ID>='+IntToStr(SifOd) +
                                  ' and REZERV_STORITVE.STORITEV_ID<='+IntToStr(SifDo) +
                                  ')'
        else
          Stavek := Stavek + ' and REZERV_STORITVE.VRSTA_STORITVE='+IntToStr(VrstaStor) +
                             ' and REZERV_STORITVE.STORITEV_ID>='+IntToStr(SifOd) +
                             ' and REZERV_STORITVE.STORITEV_ID<='+IntToStr(SifDo);
      end
      else if (rgIzbira.ItemIndex = 1) then
        Stavek := Stavek + ' and REZERV_STORITVE.VRSTA_STORITVE='+IntToStr(VrstaStor)
      else
        Stavek := Stavek + ' and REZERV_STORITVE.VRSTA_STORITVE>='+IntToStr(VrstaStor);

      if rgIzpis.ItemIndex = 2 then
        Stavek := Stavek + ' and sign(REZERV_STORITVE.CENA*REZERV_STORITVE.KOLICINA) = -1 ';

      Stavek := Stavek + ' )';

      if rgOblika.ItemIndex = 0 then
        Stavek := Stavek + ' order by SobaGosta,DAT_ZAC,VRSTA_STORITVE,STORITEV_ID'
      else if rgOblika.ItemIndex = 1 then
        Stavek := Stavek + ' order by VRSTA_STORITVE,STORITEV_ID,DAT_ZAC'
      else
        Stavek := Stavek + ' order by OSEBA_ID,VRSTA_STORITVE,STORITEV_ID,DAT_ZAC';

    end
    else begin
      if rgOblika.ItemIndex = 0 then
        Stavek := Stavek + ' order by PREMEST.PROSTOR_ID,PREMESTITEV.DAT_ZAC,PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID'
      else if rgOblika.ItemIndex = 1 then
        Stavek := Stavek + ' order by PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,PREMESTITEV.DAT_ZAC'
      else
        Stavek := Stavek + ' order by PREMESTITEV.RECEPTOR_ID,PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,PREMESTITEV.DAT_ZAC';
    end;


(*//_______________

select PREMESTITEV.PRIJAVA_ID,RPAD('P',50) as NAZIV_OSEBA,
       PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,
       PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VALUTA_ID,PREMESTITEV.KOLICINA,
       PREMESTITEV.DAT_ZAC,PREMESTITEV.DAT_KON,
       PREMESTITEV.RACUN_ID_PLACILO,PREMESTITEV.OSEBA_ID as OBRAT,
	   PREMESTITEV.POGODBA_ID,PREMESTITEV.RECEPTOR_ID as OSEBA_ID,
       PREMESTITEV.OBLIKA_STORITVE,PREMEST.PROSTOR_ID as SobaGosta,
	   nvl(P_G.NAZIV,R.NAZIV) Ime_Gosta, nvl(P_G.OZNAKA,R.Oznaka) Drz_Gosta,
	   decode(P_G.OBISKOV,1,1,null) NOVI_GOST
from PREMESTITEV, PREMESTITEV PREMEST,
    (select PRIJAVA.PRIJAVA_ID,GOST.NAZIV,DRZAVA.OZNAKA,
	  (select count(1) from prijava p2
             where p2.prijavljen<>'S'
			 and p2.GOST_ID = PRIJAVA.GOST_ID
		--	 and p2.OBRAT_ID = PRIJAVA.OBRAT_ID
            ) OBISKOV
      from PRIJAVA,GOST,DRZAVA
     where GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID
       and PRIJAVA.GOST_ID = GOST.GOST_ID
--       and PRIJAVA.OBRAT_ID=:Obrat
     ) P_G,
	(select RACUNI.RACUN_ID, decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZIV) as NAZIV, DRZAVA.OZNAKA
       from RACUNI,GOST,DRZAVA
      where GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID
        and RACUNI.GOST_ID = GOST.GOST_ID
        and RACUNI.OBRAT_ID=:Obrat
     ) R
where decode(PREMESTITEV.PRIJAVA_ID,0,PREMESTITEV.RACUN_ID_PLACILO,0)= R.RACUN_ID(+)
  and ABS(PREMESTITEV.PRIJAVA_ID) = P_G.PRIJAVA_ID(+)
  and ABS(PREMESTITEV.PRIJAVA_ID) = PREMEST.PRIJAVA_ID(+)
  and 3 = PREMEST.VRSTA_STORITVE(+)
  and 'A' = PREMEST.STATUS(+)
  and PREMESTITEV.OBRAT_ID=:Obrat
  and PREMESTITEV.PRIJAVLJEN<>'S'
  and PREMESTITEV.VRSTA_STORITVE>=:Vrsta
  and PREMESTITEV.STORITEV_ID>=:OdStor
  and PREMESTITEV.STORITEV_ID<=:DoStor
  and PREMESTITEV.DAT_ZAC>=:OdDat
  and PREMESTITEV.DAT_ZAC<=:DoDat
order by PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,PREMESTITEV.DAT_ZAC


//---------------*)


    sqlListaStor.Close;
    sqlListaStor.SQL.Clear;
    sqlListaStor.SQL.Add(KonvertSQL.Prevedi_SQL(Stavek));
    sqlListaStor.Open;

   { sqlListaStor.Close;

    sqlListaStor.paramByName('Obrat').AsInteger := TekociObrat;

    if rgIzbira.ItemIndex = 1 then begin
      sqlListaStor.paramByName('Vrsta').AsInteger := VrstaStor;
      sqlListaStor.paramByName('OdStor').AsInteger := SifraStor;
      sqlListaStor.paramByName('DoStor').AsInteger := SifraStor;
    end
    else begin
      sqlListaStor.paramByName('Vrsta').AsInteger := 5;
      sqlListaStor.paramByName('OdStor').AsInteger := 0;
      sqlListaStor.paramByName('DoStor').AsInteger := 9999999;
    end;

    sqlListaStor.paramByName('OdDat').AsDateTime := DatumOd;
    sqlListaStor.paramByName('DoDat').AsDateTime := DatumDo;

    sqlListaStor.Open; }
  end;

  PostaviVrednosti;
end;

procedure TfrmListaStoritve.edtSifStorOdExit(Sender: TObject);
begin
  try
    if edtSifStorOd.Text='' then begin
      SifraStorOd := 0;
      edtStoritevOd.Text := NazivStoritve(VrstaStor,SifraStorOd);
      Exit;
    end;

    SifraStorOd := StrToInt(edtSifStorOd.Text);
    edtStoritevOd.Text := NazivStoritve(VrstaStor,SifraStorOd);
    {PostaviPregled(Self);}
  except
    ActiveControl := edtSifStorOd;
  end;
end;

procedure TfrmListaStoritve.edtSifStorDoExit(Sender: TObject);
begin
  try
    if edtSifStorDo.Text='' then begin
      SifraStorDo := 0;
      edtStoritevDo.Text := NazivStoritve(VrstaStor,SifraStorDo);
      Exit;
    end;

    SifraStorDo := StrToInt(edtSifStorDo.Text);
    edtStoritevDo.Text := NazivStoritve(VrstaStor,SifraStorDo);
    {PostaviPregled(Self);}
  except
    ActiveControl := edtSifStorDo;
  end;
end;

procedure TfrmListaStoritve.edtSifStorOdKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  Vrsta,Stor_ID,Cen_AI,Val_out : LongInt;
  Cena : Double;
begin
  with dmListe,dmStor_Cenik do begin
    case Key of
      VK_F2     : begin
                    Key := 0;
                    if IzberiStoritevCenika(Dodatne,IND_CENIK,TekociObrat,
                                            VodilnaValuta_prm,0,Date,false,
                                            Vrsta,Stor_ID,Val_out,Cen_AI,Cena) then begin
                      VrstaStor := Vrsta;
                      SifraStorOd := Stor_ID;
                      edtSifStorOd.Text := IntToStr(SifraStorOd);
                      edtStoritevOd.Text := NazivStoritve(VrstaStor,SifraStorOd);
                    end;
                end;
    end;
  end;
end;

procedure TfrmListaStoritve.edtSifStorDoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  Vrsta,Stor_ID,Cen_AI,Val_out : LongInt;
  Cena : Double;
begin
  with dmListe,dmStor_Cenik do begin
    case Key of
      VK_F2     : begin
                    Key := 0;
                    if IzberiStoritevCenika(Dodatne,IND_CENIK,TekociObrat,
                                            VodilnaValuta_prm,0,Date,false,
                                            Vrsta,Stor_ID,Val_out,Cen_AI,Cena) then begin
                      VrstaStor := Vrsta;
                      SifraStorDo := Stor_ID;
                      edtSifStorDo.Text := IntToStr(SifraStorDo);
                      edtStoritevDo.Text := NazivStoritve(VrstaStor,SifraStorDo);
                    end;
                end;
    end;
  end;
end;

procedure TfrmListaStoritve.EditDatumExit(Sender: TObject);
begin
  with dmListe do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text)) +
               Frac(StrToTime(EditUraOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text)) +
               Frac(StrToTime(EditUraDo.Text));
  end;
end;

procedure TfrmListaStoritve.sqlListaStorCalcFields(DataSet: TDataSet);
var
  Ime, Drz : string;
  D1,D2 : TDateTime;
  C_ai : LongInt;
  Cena_SIT,Cena_VLT : Double;
begin
  with dmListe do begin
    if Trim(sqlListaStor['NAZIV_OSEBA']) = 'P' then begin
      if sqlListaStorPRIJAVA_ID.AsInteger<>0 then begin
        sqlListaStor['ImeGosta'] := NazivGosta_prijava(ABS(sqlListaStorPRIJAVA_ID.AsInteger), Drz);
        sqlListaStor['Drzava'] := Drz;
        {sqlListaStor['SobaGosta'] := StevilkaSobeGosta(sqlListaStorPRIJAVA_ID.AsInteger);}
      end
      else begin
        if sqlListaStorRACUN_ID_PLACILO.AsInteger<>0 then begin
          Ime := NazivGosta_racun(sqlListaStorRACUN_ID_PLACILO.AsInteger, Drz);
          sqlListaStor['Drzava'] := Drz;
          if Ime<>'' then
            sqlListaStor['ImeGosta'] := Ime
          else
            sqlListaStor['ImeGosta'] := 'Zunanji gost';
        end
        else
          sqlListaStor['ImeGosta'] := 'Zunanji gost';
        {sqlListaStor['SobaGosta'] := 0;}
      end;
    end
    else
      sqlListaStor['ImeGosta'] := sqlListaStorNAZIV_OSEBA.AsString;


    {if sqlListaStorNazivStor.Visible then}
      sqlListaStor['NazivStor'] := NazivStoritve(sqlListaStorVRSTA_STORITVE.AsInteger,
                                                 sqlListaStorSTORITEV_ID.AsInteger);
    {else
      sqlListaStor['NazivStor'] := '';}

    sqlListaStor['NazivStrMesto'] := NazivObrata(sqlListaStorOBRAT.AsInteger);
    if sqlListaStorVRSTA_STORITVE.AsInteger in [7,8,12] then
      sqlListaStor['GastRac'] := sqlListaStorPOGODBA_ID.Value;

    sqlListaStor['Receptor'] := NazivOsebja(sqlListaStorOSEBA_ID.AsInteger);

    if sqlListaStorOBLIKA_STORITVE.AsInteger=1 then begin
      sqlListaStor['DatumOd'] := DateToStr(sqlListaStorDAT_ZAC.AsDateTime);
      sqlListaStor['DatumDo'] := DateToStr(sqlListaStorDAT_KON.AsDateTime);

      if (not cbIzbiraDatum.Checked) OR (Int(sqlListaStorDAT_ZAC.AsDateTime) > Int(DatumOd)) then
        D1 := Int(sqlListaStorDAT_ZAC.AsDateTime)
      else
        D1 := Int(DatumOd);

      if (cbIzbiraDatum.Checked) AND (Int(sqlListaStorDAT_KON.AsDateTime) > Int(DatumDo)) then
        D2 := Int(DatumDo)
      else
        D2 := Int(sqlListaStorDAT_KON.AsDateTime);


      sqlListaStor['Koliko'] := D2 - D1;
    end
    else begin
      sqlListaStor['DatumOd'] := DateTimeToStr(sqlListaStorDAT_ZAC.AsDateTime);
      sqlListaStor['DatumDo'] := '';
      sqlListaStor['Koliko'] := sqlListaStorKOLICINA.AsFloat
    end;

    if (sqlListaStorCENA_SIT.AsFloat = 0) AND (sqlListaStorCENA_VLT.AsFloat = 0) then begin
      if sqlListaStorVALUTA_ID.AsInteger = VodilnaValuta_prm then begin
        Cena_SIT := CenaStoritveNaDan(sqlListaStorPOGODBA_ID.AsInteger,TekociObrat,
                                      sqlListaStorVRSTA_STORITVE.AsInteger,
                                      sqlListaStorSTORITEV_ID.AsInteger,
                                      sqlListaStorVALUTA_ID.AsInteger,
                                      Int(DatumOd), C_ai);
        Cena_VLT := 0;
      end
      else begin
        Cena_SIT := 0;
        Cena_VLT := CenaStoritveNaDan(sqlListaStorPOGODBA_ID.AsInteger,TekociObrat,
                                      sqlListaStorVRSTA_STORITVE.AsInteger,
                                      sqlListaStorSTORITEV_ID.AsInteger,
                                      sqlListaStorVALUTA_ID.AsInteger,
                                      Int(DatumOd), C_ai);
      end;
    end
    else begin
      Cena_SIT := sqlListaStorCENA_SIT.AsFloat;
      Cena_VLT := sqlListaStorCENA_VLT.AsFloat;
    end;



    if (Cena_SIT = 0) AND (Cena_VLT <> 0) then
      sqlListaStor['CENA'] := Tolarska_Cena(Cena_SIT,Cena_VLT,
                                            sqlListaStorVALUTA_ID.AsInteger,
                                            Date)
    else
      sqlListaStor['CENA'] :=  Cena_SIT;

    sqlListaStor['Znesek'] := sqlListaStorKOLIKO.AsFloat *
                              sqlListaStorCENA.AsFloat;

    if Trim(sqlListaStor['NAZIV_OSEBA']) = 'P' then
      sqlListaStor['Prij_Rez'] := 'Prijava'
    else
      sqlListaStor['Prij_Rez'] := 'Rezervacija';
  end;
end;

procedure TfrmListaStoritve.btnGastroClick(Sender: TObject);
begin
  VrstaStor := 8;
  SifraStorOd := 0;
  SifraStorDo := 0;
  edtSifStorOd.Text := '';
  edtStoritevOd.Text := '';
  edtSifStorDo.Text := '';
  edtStoritevDo.Text := '';
  ActiveControl := edtSifStorOd;
end;

procedure TfrmListaStoritve.btnZdrastvoClick(Sender: TObject);
begin
  VrstaStor := 7;
  SifraStorOd := 0;
  SifraStorDo := 0;
  edtSifStorOd.Text := '0';
  edtStoritevOd.Text := '';
  edtSifStorDo.Text := '0';
  edtStoritevDo.Text := '';
  ActiveControl := edtSifStorOd;
end;

procedure TfrmListaStoritve.rgIzbiraExit(Sender: TObject);
begin
  if rgIzbira.ItemIndex = 1 then begin
    edtSifStorOd.Enabled := true;
    edtSifStorDo.Enabled := true;
    {edtStoritev.Enabled := true;}
    btnZdrastvo.Enabled := true;
    btnGastro.Enabled := true;
    cbIzloci.Enabled := true;
    ActiveControl := edtSifStorOd;
  end
  else begin
    edtSifStorOd.Enabled := false;
    edtSifStorDo.Enabled := false;
    {edtStoritev.Enabled := false;}
    btnZdrastvo.Enabled := false;
    btnGastro.Enabled := false;
    cbIzloci.Enabled := false;
    cbIzloci.Checked := false;
    VrstaStor := 5;
  end;
end;

procedure TfrmListaStoritve.rgIzbiraClick(Sender: TObject);
begin
  if rgIzbira.ItemIndex = 1 then begin
    edtSifStorOd.Enabled := true;
    edtSifStorDo.Enabled := true;
    btnZdrastvo.Enabled := true;
    btnGastro.Enabled := true;
    cbIzloci.Enabled := true;
  end
  else begin
    edtSifStorOd.Enabled := false;
    edtSifStorDo.Enabled := false;
    btnZdrastvo.Enabled := false;
    btnGastro.Enabled := false;
    cbIzloci.Enabled := false;
  end;
end;

procedure TfrmListaStoritve.btnTiskajClick(Sender: TObject);
begin
  try
    if QRListaStoritve = nil then begin
      QRListaStoritve:=TQRListaStoritve.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRListaStoritve');
      Prevedi_formo(16, QRListaStoritve);
    end;

    TiskajListoStoritve;
  finally
    QRListaStoritve.Free;
    QRListaStoritve:=Nil;
  end;
end;

procedure TfrmListaStoritve.FormCreate(Sender: TObject);
begin
  if Prevedi_prm then begin
    rgIzbira.Items.Text := 'SVE USLUGE'+#13+'IZABRANA';
    rgOblika.Items.Text := 'Po sobi'+#13+'Po uslugama'+#13+'Po recepcijoneru';
  end;
end;

procedure TfrmListaStoritve.grdListaStorDBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  APainter: TcxPainterAccess;
  iconNr: Integer;
begin
  // Prikaz ikonce Opomba in opombe kot tooltip - opomba se prikazuje v proceduri grdStoritve1_tvOPOMBAGetCellHint - ZL - 31.08.2023
  if (AViewInfo.Item.Index = grdListaStorDBTableView1OPOMBA.Index) then
  begin
    APainter := TcxPainterAccess(TcxViewInfoAcess(AViewInfo).GetPainterClass.Create(ACanvas, AViewInfo));

    if AViewInfo.Text <> ''
      then iconNr := 123
      else iconNr := -1;

    with APainter do
    begin
      try
        // Barva celice
        if AViewInfo.Selected
          then ACanvas.FillRect(AViewInfo.Bounds, clHighlight)
          else ACanvas.FillRect(AViewInfo.Bounds, clWhite);
        // Okvir celice
        DrawBorders;
        // Izris ikonce
        if iconNr > -1 then
        begin
          frmStylesRcp.IkoneRcp.Draw(ACanvas.Canvas,
                                        AViewInfo.ClientBounds.Left + 1,
                                        AViewInfo.ClientBounds.Top + 1,
                                        iconNr);
        end;
      finally
        Free;
      end;
    end;
    ADone := True;
  end;
end;

procedure TfrmListaStoritve.grdListaStorDBTableView1OPOMBAGetCellHint(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  ACellViewInfo: TcxGridTableDataCellViewInfo; const AMousePos: TPoint;
  var AHintText: TCaption; var AIsHintMultiLine: Boolean;
  var AHintTextRect: TRect);
begin
  AHintText := VarToStr(ARecord.Values[Sender.Index]);
end;

procedure TfrmListaStoritve.rgPrijavljeniClick(Sender: TObject);
begin
  cbIzbiraDatum.Enabled := rgPrijavljeni.ItemIndex = 1;
  cbIzbiraDatum.Checked := rgPrijavljeni.ItemIndex = 0;
end;

procedure TfrmListaStoritve.cbIzbiraDatumClick(Sender: TObject);
begin
  EditDatumOd.Enabled := cbIzbiraDatum.Checked;
  EditUraOd.Enabled := cbIzbiraDatum.Checked;
  EditDatumDo.Enabled := cbIzbiraDatum.Checked;
  EditUraDo.Enabled := cbIzbiraDatum.Checked;
end;

procedure TfrmListaStoritve.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      if dmListe.PodajImeExcel(PotGosti_prm, 'SPISEK_STORITEV', ImeDat) then begin
        SaveToAscii(sqlListaStor,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(sqlListaStor,PotGosti_prm+'SPISEK_STORITEV.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

procedure TfrmListaStoritve.cbVsiObratiClick(Sender: TObject);
begin
  with dmListe do
    if cbVsiObrati.Checked then begin
      EditObrat.Text := NazivObrata(OceObrat);
    end
    else begin
      EditObrat.Text := NazivObrata(TekociObrat);
    end;
  ActiveControl := grdListaStor;
end;

end.
