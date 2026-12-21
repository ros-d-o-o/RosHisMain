unit FormKnjigaGostov;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, DBGrids, Grids, MipsComp, StdCtrls, Buttons, ExtCtrls, ComCtrls, 
  Mask, DBCtrls, FileCtrl, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TfrmKnjigaGostov = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    Label2: TLabel;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    grdKnjiga: TDBGrid;
    dsSqlKnjiga: TDataSource;
    sqlKnjiga: TFDQuery;
    rgTip_gostov: TRadioGroup;
    Label3: TLabel;
    Panel1: TPanel;
    Label14: TLabel;
    edtSearch: TEdit;
    Label7: TLabel;
    Label4: TLabel;
    EditDatumOd: TMaskEdit;
    EditDatumDo: TMaskEdit;
    Label6: TLabel;
    Label5: TLabel;
    SkupGostov: TEdit;
    SkupOtrok_0: TEdit;
    SkupOtrok_2: TEdit;
    Label8: TLabel;
    Label9: TLabel;
    sqlKnjigaOBRAT_ID: TFloatField;
    sqlKnjigaPRIJAVA_ID: TFloatField;
    sqlKnjigaPRIJAVLJEN: TStringField;
    sqlKnjigaPROSTOR_ID: TFloatField;
    sqlKnjigaNAZIV: TStringField;
    sqlKnjigaTIP_GOST: TStringField;
    sqlKnjigaNAS_ULICA: TStringField;
    sqlKnjigaNAS_KRAJ: TStringField;
    sqlKnjigaSPOL: TStringField;
    sqlKnjigaDAT_ROJSTVA: TDateTimeField;
    sqlKnjigaTIP_OS_DOK: TStringField;
    sqlKnjigaID_OS_DOK: TStringField;
    sqlKnjigaIZD_OS_DOK: TStringField;
    sqlKnjigaDAT_IZD_OS_DOK: TDateTimeField;
    sqlKnjigaDAT_VELJ_OS_DOK: TDateTimeField;
    sqlKnjigaOZNAKA: TStringField;
    sqlKnjigaTip_dokumenta: TStringField;
    sqlKnjigaPODJETJE: TStringField;
    sqlKnjigaPOKLIC_ID: TStringField;
    sqlKnjigaTip_vize: TStringField;
    sqlKnjigaZAPORED_DT_ID: TFloatField;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    sqlKnjigaKRAJ_ROJSTVA: TStringField;
    sqlKnjigaStatus: TStringField;
    SDTuhelj: TSaveDialog;
    sqlTuhelj: TFDQuery;
    RETuhelj: TDBRichEdit;
    Label10: TLabel;
    edOdKred: TEdit;
    NazivOdKred: TEdit;
    Label11: TLabel;
    edDoKred: TEdit;
    NazivDoKred: TEdit;
    Label12: TLabel;
    BitBtn3: TBitBtn;
    sqlKnjigaREGIJA: TStringField;
    rbOblika: TRadioGroup;
    sqlKnjigaNocitev: TIntegerField;
    pnlTT: TPanel;
    DBGrid1: TDBGrid;
    sqlTT: TFDQuery;
    dsTT: TDataSource;
    sqlTTSTORITEV_ID: TFloatField;
    sqlTTNAZIV: TStringField;
    sqlTTGOSTOV: TFloatField;
    sqlTTNOCITEV: TFloatField;
    sqlTTKOL: TFloatField;
    sqlTTCENA: TFloatField;
    sqlTTTARIFA: TStringField;
    sqlTTZnesek: TFloatField;
    Label13: TLabel;
    SkupNoci: TEdit;
    Panel2: TPanel;
    Label15: TLabel;
    Panel3: TPanel;
    Label16: TLabel;
    SkupTT_K: TEdit;
    Label17: TLabel;
    SkupTT_Z: TEdit;
    BitBtn4: TBitBtn;
    sqlKnjigaSTORITEV: TStringField;
    sqlTT_osn: TFDQuery;
    sqlKnjigaNAZIV_TT: TStringField;
    sqlKnjigaCENA_TT: TFloatField;
    sqlKnjigaVrednost_TT: TFloatField;
    sql_eTurCheckIn: TFDQuery;
    sql_eTurCheckInFacility: TStringField;
    sql_eTurCheckInStayFrom: TStringField;
    sql_eTurCheckInTimeStayFrom: TStringField;
    sql_eTurCheckInForeseenStayUntil: TStringField;
    sql_eTurCheckInTimeEstimatedStayUntil: TStringField;
    sql_eTurCheckInDocumentType: TStringField;
    sql_eTurCheckInDocumentNumber: TStringField;
    sql_eTurCheckInTouristName: TStringField;
    sql_eTurCheckInTouristSurname: TStringField;
    sql_eTurCheckInGender: TStringField;
    sql_eTurCheckInCountryOfBirth: TStringField;
    sql_eTurCheckInCityOfBirth: TStringField;
    sql_eTurCheckInDateOfBirth: TStringField;
    sql_eTurCheckInCitizenship: TStringField;
    sql_eTurCheckInVisaValidityDate: TStringField;
    sql_eTurCheckInVisaNumber: TStringField;
    sql_eTurCheckInCountryOfResidence: TStringField;
    sql_eTurCheckInCityOfResidence: TStringField;
    sql_eTurCheckInResidenceAddress: TStringField;
    sql_eTurCheckInBorderCrossing: TStringField;
    sql_eTurCheckInTTPaymentCategory: TStringField;
    sql_eTurCheckInArrivalOrganisation: TStringField;
    sql_eTurCheckInOfferedServiceType: TStringField;
    BitBtn5: TBitBtn;
    sql_eTurCheckOut: TFDQuery;
    sql_eTurCheckOutFacility: TStringField;
    sql_eTurCheckOutCheckOutDate: TStringField;
    sql_eTurCheckOutCheckOutTime: TStringField;
    sql_eTurCheckOutDocumentType: TStringField;
    sql_eTurCheckOutDocumentNumber: TStringField;
    sqlTT_osn_MS: TFDQuery;
    sqlKnjigaPRIHOD: TDateTimeField;
    sqlKnjigaODHOD: TDateTimeField;
    sqlKnjigaVPIS: TDateTimeField;
    sqlKnjigaODJAVA: TDateTimeField;
    sqlKnjigaKolicina: TIntegerField;
    Panel4: TPanel;
    Label20: TLabel;
    cbObratDo: TComboBox;
    cbObratOd: TComboBox;
    sqlTTZnesekTT: TFloatField;
    sqlTTZnesekPT: TFloatField;
    sqlTTCenaTT: TFloatField;
    sqlTTCenaPT: TFloatField;
    sqlTT_osn_kat: TFDQuery;
    Label1: TLabel;
    cbKategorija: TComboBox;
    sqlTT_osn_IDNO: TFDQuery;
    sqlTTIDNO: TStringField;
    sqlKnjigaZST: TFloatField;
    procedure grdKnjigaKeyPress(Sender: TObject; var Key: Char);
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure grdKnjigaEnter(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure sqlKnjigaCalcFields(DataSet: TDataSet);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure edOdKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edDoKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn3Click(Sender: TObject);
    procedure rbOblikaClick(Sender: TObject);
    procedure sqlTTCalcFields(DataSet: TDataSet);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure cbKategorijaChange(Sender: TObject);
    procedure cbObratDoChange(Sender: TObject);
    procedure cbObratOdChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    S_Gostov,S_Noci,S_Otrok_0,S_Otrok_2 : LongInt;
    OtrokStar_0,OtrokStar_2 : Integer;
    IzbranaKat : Integer;
    OdKreditor,DoKreditor : LongInt;
    procedure PostaviPregled;
  public
    { Public declarations }
    OdObrata, DoObrata : Integer;
    procedure ObdelajKnjigoGostov;
    procedure Pripravi_BPSMUP;
    procedure Pripravi_PTTZ;
    procedure Pripravi_eTurist;
  end;

var
  frmKnjigaGostov: TfrmKnjigaGostov;

implementation

uses
  DataListe, FormQR_KnjigaGostov, OdjavaGlob, AppGlob, Global_params,
  UnitKonvertSQL, DataSQL, DialogGosti, FormQR_KnjigaGostovH, AsciiStandard,
  Globals, StrFunc, UnitListeREC, UnitPrevod, FormQR_ObracTT,
  FormQR_KnjigaGostov_obrTT,BazeROS, FormStylesRcp;

{$R *.DFM}

procedure TfrmKnjigaGostov.ObdelajKnjigoGostov;

  procedure PostaviMejeLet;
  begin
    dmSQL.Query('select MINIMALNACENA as LETO_DO '+
                'from STORITEV '+
                'where VRSTA_STORITVE = 4 '+
                 ' and MINIMALNACENA < 99 '+
                 ' and MINIMALNACENA > 0 '+
                ' order by MINIMALNACENA', 'dbRecepc');

    if not dmSQL.SQL.EOF then begin
      OtrokStar_0 := dmSQL.SQL.FieldByName('LETO_DO').AsInteger;

      dmSQL.SQL.Next;
      if not dmSQL.SQL.EOF then
        OtrokStar_2 := dmSQL.SQL.FieldByName('LETO_DO').AsInteger;
    end;
  end;

begin
  with dmListe do begin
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

    cbObratOd.Enabled := VecObratov_prm;
    if not cbObratOd.Enabled then
      cbObratOd.Style := csSimple;

    if VecObratov_prm AND ObdelajOdDoObrat_prm then
      Label2.Caption := PrevedenTekst('Od obrata');
    cbObratDo.Visible := VecObratov_prm AND ObdelajOdDoObrat_prm;
    Label20.Visible := VecObratov_prm AND ObdelajOdDoObrat_prm;

    cbKategorija.Visible := VecKategorij_prm;
    Label1.Visible := VecKategorij_prm;
    IzbranaKat := 0;

    if VecKategorij_prm then begin
      KreirajSeznamKategorij(0, OdObrata,DoObrata);
      with cbKategorija do begin
        Items.Assign(SeznamKategorij);
        cbKategorija.ItemIndex := 0;
      end;
    end;


    rgTip_gostov.ItemIndex := 0;

    pnlTT.Visible := ObracunTT_KnjG_prm;
    BitBtn4.Visible := ObracunTT_KnjG_prm;
    if ObracunTT_KnjG_prm then begin
      rbOblika.ItemIndex := 1;
      Label4.Caption := PrevedenTekst('Bivanje med');
    end
    else begin
      rbOblika.ItemIndex := 0;
      Label4.Caption := PrevedenTekst('Prijava med');
    end;


    edtSearch.Text := '';
    DatumOd := Date;
    DatumDo := Date;
    EditDatumOd.Text := DateToStr(DatumOd);
    EditDatumDo.Text := DateToStr(DatumDo);

    sqlKnjiga.Close;

    SkupGostov.Text := '';
    SkupNoci.Text := '';
    SkupOtrok_0.Text := '';
    SkupOtrok_2.Text := '';

    SkupTT_K.Text := '';
    SkupTT_Z.Text := '';

    EditDatumOd.Visible := true;
    EditDatumDo.Visible := true;
    Label4.Visible := true;
    Label6.Visible := true;

    OdKreditor := 0;
    DoKreditor := 0;
    edOdKred.Text := '';
    edDoKred.Text := '';
    NazivOdKred.Text := '';
    NazivDoKred.Text := '';

    OtrokStar_0 := 3;
    OtrokStar_2 := 12;
    PostaviMejeLet;

    BitBtn3.Visible := Prevedi_prm AND (SIT_str='KN') AND (Recepcija_prm='PALACE');
    BitBtn5.Visible := Prevedi_prm AND (SIT_str='KN') AND (Recepcija_prm='PALACE');


    if Prevedi_prm then begin
      Label5.Caption := 'Br. gostiju';
      Label8.Caption := 'Djeca - '+IntToStr(OtrokStar_0)+'.g.';
      Label9.Caption := 'Djeca - '+IntToStr(OtrokStar_2)+'.g.';
    end
    else begin
      Label5.Caption := PrevedenTekst('Št. gostov');
      Label8.Caption := PrevedenTekst('Otroci - ')+IntToStr(OtrokStar_0)+PrevedenTekst('.l.');
      Label9.Caption := PrevedenTekst('Otroci - ')+IntToStr(OtrokStar_2)+PrevedenTekst('.l.');
    end;

    {ActiveControl := rgTip_gostov;}

    if Prevedi_prm then begin
      sqlKnjigaZAPORED_DT_ID.DisplayLabel := 'Redni br.';
      sqlKnjigaPRIHOD.DisplayLabel := 'Dolazak';
      sqlKnjigaPROSTOR_ID.DisplayLabel := 'Soba';
      sqlKnjigaNAZIV.DisplayLabel := 'Ime gosta';
      sqlKnjigaOZNAKA.DisplayLabel := 'Država';
      sqlKnjigaDAT_ROJSTVA.DisplayLabel := 'Datum roðenja';
      sqlKnjigaKRAJ_ROJSTVA.DisplayLabel := 'Kraj roðenja';
      sqlKnjigaNAS_ULICA.DisplayLabel := 'FDresa';
      sqlKnjigaNAS_KRAJ.DisplayLabel := 'Grad';
      sqlKnjigaTip_dokumenta.DisplayLabel := 'Tip dokumenata';
      sqlKnjigaID_OS_DOK.DisplayLabel := 'Bt. dokumenata';
      sqlKnjigaIZD_OS_DOK.DisplayLabel := 'Izdavatel';
      sqlKnjigaTip_vize.DisplayLabel := 'Tip vize';
      sqlKnjigaPODJETJE.DisplayLabel := 'Br. vize';
      sqlKnjigaDAT_VELJ_OS_DOK.DisplayLabel := 'Valjavnost vize';
      sqlKnjigaODHOD.DisplayLabel := 'Odlazak';
    end;

//  if not btnCancel.Enabled then
//     Show
//   else
     ShowModal;

  end;

end;

procedure TfrmKnjigaGostov.PostaviPregled;
var
  OdK,DoK : LongInt;
  Stavek,D_T : string;

  procedure DolociSkupneVrednosti;
  var
    DatRojen : TDateTime;
    Year : Integer;
  begin
    S_Gostov := 0;
    S_Noci := 0;
    S_Otrok_0 := 0;
    S_Otrok_2 := 0;

    with dmListe do begin
      sqlKnjiga.DisableControls;
      sqlKnjiga.First;
      while not sqlKnjiga.Eof do begin

        if sqlKnjigaPRIJAVLJEN.AsString <> 'S' then begin
          Inc(S_Gostov);
          S_Noci := S_Noci + sqlKnjigaNocitev.AsInteger;

          DatRojen := sqlKnjiga.FieldByName('DAT_ROJSTVA').AsDateTime;
          Year := Trunc((Date-DatRojen)/365);

          if Year < OtrokStar_0 then
            Inc(S_Otrok_0)
          else if Year < OtrokStar_2 then
            Inc(S_Otrok_2);
        end;

        sqlKnjiga.Next;
      end;
      sqlKnjiga.First;
      sqlKnjiga.EnableControls;

      SkupGostov.Text := IntToStr(S_Gostov);
      SkupNoci.Text := IntToStr(S_Noci);
      SkupOtrok_0.Text := IntToStr(S_Otrok_0);
      SkupOtrok_2.Text := IntToStr(S_Otrok_2);
    end;
  end;

  procedure DolociSkupneVrednostiTT;
  var
    S_TT_K : LongInt;
    S_TT_Z : Double;
  begin
    S_TT_K := 0;
    S_TT_Z := 0;

    with dmListe do begin
      sqlTT.DisableControls;
      sqlTT.First;
      while not sqlTT.Eof do begin

        S_TT_K := S_TT_K + sqlTTKOL.AsInteger;
        S_TT_Z := S_TT_Z + sqlTTZnesek.AsFloat;

        sqlTT.Next;
      end;
      sqlTT.First;
      sqlTT.EnableControls;

      SkupTT_K.Text := IntToStr(S_TT_K);
      SkupTT_Z.Text := FormatFloat('###,###,##0.00',S_TT_Z);
    end;
  end;


begin
  with dmListe do begin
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

    if rgTip_gostov.ItemIndex = 2 then
      D_T := 'T'
    else if rgTip_gostov.ItemIndex = 1 then
      D_T := 'D'
    else
      D_T := 'X';


    if (Recepcija_prm='HIT') AND Prevedi_prm then begin             //  DAT_PRI, DAT_ODH, DATUM_PRIHODA, DATUM_ODHODA
      Stavek := 'select PRIJAVA.OBRAT_ID, PRIJAVA.PRIJAVA_ID, PRIJAVA.ZAPORED_DT_ID, '+
                       'PRIJAVA.DAT_PRI as PRIHOD,PRIJAVA.DAT_ODH as ODHOD, '+
                       'PRIJAVA.DATUM_PRIHODA as VPIS, PRIJAVA.DATUM_ODHODA as ODJAVA, '+
                       'PRIJAVA.PRIJAVLJEN, PREMESTITEV.PROSTOR_ID, STORITEV.NAZIV AS STORITEV, TT.NAZIV NAZIV_TT, TT.CENA_SIT CENA_TT, ' +
                       'GOST.NAZIV, GOST.TIP_GOST, '+ //GOST.NAS_ULICA, GOST.NAS_KRAJ, '+
                       'GOST.SPOL, GOST.DAT_ROJSTVA, GOST.KRAJ_ROJSTVA, ' +
                       'GOST.TIP_OS_DOK, ' +
                       'GOST.ID_OS_DOK, GOST.PODJETJE, GOST.POKLIC_ID, GOST.IZD_OS_DOK, GOST.DAT_IZD_OS_DOK, '+
                      // 'GOST.DAT_VELJ_OS_DOK, '+
                       'REGIJA.NAZIV REGIJA, DRZAVA.OZNAKA, ' +
		       'substr(nvl(KG.NAS_ULICA, GOST.NAS_ULICA),1,30) as NAS_ULICA, ' +
		       'substr(nvl(KG.NAS_KRAJ, GOST.NAS_KRAJ),1,30) as NAS_KRAJ, ' +
		       //'substr(nvl(KG.TIP_OS_DOK, GOST.TIP_OS_DOK),1,2) as TIP_OS_DOK, ' +
		       'nvl(KG.DAT_VELJ_OS_DOK, GOST.DAT_VELJ_OS_DOK) as DAT_VELJ_OS_DOK ' +
           ',cast(null as number) ZST '+
                 'from PRIJAVA, PREMESTITEV, STORITEV, GOST, DRZAVA, POSTA, REGIJA, V_ROS_KNJIGA_GOSTOV KG, ' +
                      '(select PREMESTITEV.PRIJAVA_ID, STORITEV.NAZIV, PREMESTITEV.CENA_SIT '+
                        ' from PREMESTITEV, STORITEV '+
                       ' where PREMESTITEV.status=''A'''+
                         ' and (PREMESTITEV.vrsta_storitve=4 and (STORITEV.KRITERIJ_ID_1 in ('+Kriterij_TT_prm+') or 0 in ('+Kriterij_TT_prm+'))) '+
                         ' and PREMESTITEV.vrsta_storitve=STORITEV.VRSTA_STORITVE '+
                         ' and PREMESTITEV.storitev_id=STORITEV.STORITEV_ID) TT '+
                'where prijava.prijava_id=TT.prijava_id(+) and '+
                      'GOST.GOST_ID = KG.ID_GOSTA(+) and ' +
                      'PRIJAVA.GOST_ID = GOST.GOST_ID(+) and ' +
                      'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and ' +
                      'POSTA.REGIJA_ID = REGIJA.REGIJA_ID(+) and ' +
                      'GOST.NAS_POSTA = POSTA.POSTA_ID(+) and ' +
                      'PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID and ' +
                      'PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID(+) AND '+
                      'PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) AND '+
                      'PREMESTITEV.VRSTA_PROSTORA = 0 and ' +
                      'PREMESTITEV.VRSTA_STORITVE = 3 and ' +
                      'PREMESTITEV.STATUS = '+#39+'A'+#39 + ' and ' +
                      'PRIJAVA.OBRAT_ID >= '+IntToStr(OdObrata) + ' and ' +
                      'PRIJAVA.OBRAT_ID <= '+IntToStr(DoObrata);
//                      'PRIJAVA.OBRAT_ID = '+IntToStr(TekociObrat);

    end
    else if (Recepcija_prm='HIT') AND eTurizem_prm then begin      // AJPES: IR.V_ROS_KNJIGA_GOSTOV. TIP_DOKUMENTA_AJPES, STEVILKA_OS_DOK       //  DAT_PRI, DAT_ODH, DATUM_PRIHODA, DATUM_ODHODA
      Stavek := 'select PRIJAVA.OBRAT_ID,PRIJAVA.PRIJAVA_ID,PRIJAVA.ZAPORED_DT_ID, '+
                       'PRIJAVA.DAT_PRI AS PRIHOD,PRIJAVA.DAT_ODH AS ODHOD, '+
                       'PRIJAVA.DATUM_PRIHODA AS VPIS, PRIJAVA.DATUM_ODHODA AS ODJAVA, '+
                       'PRIJAVA.PRIJAVLJEN, PREMESTITEV.PROSTOR_ID, '+
                       'STORITEV.NAZIV AS STORITEV, S_TT.NAZIV NAZIV_TT, TT.CENA_SIT CENA_TT, ' +
                       'GOST.NAZIV,GOST.TIP_GOST,'+
                       'GOST.SPOL,GOST.DAT_ROJSTVA,GOST.KRAJ_ROJSTVA, ' +
  		                 'substr(nvl(KG.TIP_DOKUMENTA_AJPES, GOST.TIP_OS_DOK),1,2) as TIP_OS_DOK, ' +
  		                 'nvl(KG.STEVILKA_OS_DOK, GOST.ID_OS_DOK) as ID_OS_DOK, ' +
                       'GOST.PODJETJE,GOST.POKLIC_ID, GOST.IZD_OS_DOK,GOST.DAT_IZD_OS_DOK, '+
                       'REGIJA.NAZIV REGIJA, DRZAVA.OZNAKA, ' +
	  	                 'substr(nvl(KG.NAS_ULICA, GOST.NAS_ULICA),1,30) as NAS_ULICA, ' +
		                   'substr(nvl(KG.NAS_KRAJ, GOST.NAS_KRAJ),1,30) as NAS_KRAJ, ' +
		                   'nvl(KG.DAT_VELJ_OS_DOK, GOST.DAT_VELJ_OS_DOK) as DAT_VELJ_OS_DOK ' +
                       ',cast(null as number) ZST '+
                 'FROM PRIJAVA LEFT OUTER JOIN GOST ON PRIJAVA.GOST_ID=GOST.GOST_ID ' +
                             ' LEFT OUTER JOIN IR.V_ROS_KNJIGA_GOSTOV KG on GOST.GOST_ID = KG.ID_GOSTA '+
                             ' LEFT OUTER JOIN DRZAVA ON GOST.DRZAVA_ID=DRZAVA.DRZAVA_ID ' +
                             ' LEFT OUTER JOIN POSTA ON GOST.NAS_POSTA = POSTA.POSTA_ID ' +
                             ' LEFT OUTER JOIN REGIJA ON POSTA.REGIJA_ID = REGIJA.REGIJA_ID ' +
                             ' INNER JOIN PREMESTITEV TT ON PRIJAVA.PRIJAVA_ID = TT.PRIJAVA_ID ' +
                             '                          AND TT.STATUS = ''A'''+
                             '                          AND TT.VRSTA_STORITVE = 4 ' +
                             ' LEFT OUTER JOIN STORITEV S_TT ON TT.VRSTA_STORITVE = S_TT.VRSTA_STORITVE ' +
                             '                              AND TT.STORITEV_ID = S_TT.STORITEV_ID ' +
                             '                              AND (S_TT.KRITERIJ_ID_1 in ('+Kriterij_TT_prm+') or 0 in ('+Kriterij_TT_prm+')) '+
                             ' INNER JOIN PREMESTITEV on PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID ' +
                             '                       and PREMESTITEV.VRSTA_STORITVE = 3 ' +
                             '                       and PREMESTITEV.STATUS = ''A'''+
                             ' LEFT OUTER JOIN STORITEV ON PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID ' +
                             '                         AND PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE ' +
                             ' INNER JOIN TIP_PROSTOR on PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID ' +
                                                   ' and PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA ' +
                'where PRIJAVA.OBRAT_ID >= '+IntToStr(OdObrata) + ' and ' +
                      'PRIJAVA.OBRAT_ID <= '+IntToStr(DoObrata);
//                      'PRIJAVA.OBRAT_ID = '+IntToStr(TekociObrat);


//      Stavek := 'select PRIJAVA.OBRAT_ID, PRIJAVA.PRIJAVA_ID, PRIJAVA.ZAPORED_DT_ID, '+
//                       'PRIJAVA.DAT_PRI as PRIHOD,PRIJAVA.DAT_ODH as ODHOD, '+
//                       'PRIJAVA.DATUM_PRIHODA as VPIS, PRIJAVA.DATUM_ODHODA as ODJAVA, '+
//                       'PRIJAVA.PRIJAVLJEN, PREMESTITEV.PROSTOR_ID, STORITEV.NAZIV AS STORITEV, TT.NAZIV NAZIV_TT, TT.CENA_SIT CENA_TT, ' +
//                       'GOST.NAZIV, GOST.TIP_GOST, '+ //GOST.NAS_ULICA, GOST.NAS_KRAJ, '+
//                       'GOST.SPOL, GOST.DAT_ROJSTVA, GOST.KRAJ_ROJSTVA, ' +
//  		                 'substr(nvl(KG.TIP_DOKUMENTA_AJPES, GOST.TIP_OS_DOK),1,2) as TIP_OS_DOK, ' +
//  		                 'nvl(KG.STEVILKA_OS_DOK, GOST.ID_OS_DOK) as ID_OS_DOK, ' +
//                       'GOST.PODJETJE, GOST.POKLIC_ID, GOST.IZD_OS_DOK, GOST.DAT_IZD_OS_DOK, '+
//                      // 'GOST.DAT_VELJ_OS_DOK, '+
//                       'REGIJA.NAZIV REGIJA, DRZAVA.OZNAKA, ' +
//	  	                 'substr(nvl(KG.NAS_ULICA, GOST.NAS_ULICA),1,30) as NAS_ULICA, ' +
//		                   'substr(nvl(KG.NAS_KRAJ, GOST.NAS_KRAJ),1,30) as NAS_KRAJ, ' +
//		                   'nvl(KG.DAT_VELJ_OS_DOK, GOST.DAT_VELJ_OS_DOK) as DAT_VELJ_OS_DOK ' +
//                 'from PRIJAVA, PREMESTITEV, STORITEV, GOST, DRZAVA, POSTA, REGIJA, IR.V_ROS_KNJIGA_GOSTOV KG, ' +
//                      '(select PREMESTITEV.PRIJAVA_ID, STORITEV.NAZIV, PREMESTITEV.CENA_SIT '+
//                        ' from PREMESTITEV, STORITEV '+
//                       ' where PREMESTITEV.status=''A'''+
//                         ' and (PREMESTITEV.vrsta_storitve=4 and (STORITEV.KRITERIJ_ID_1 in ('+Kriterij_TT_prm+') or 0 in ('+Kriterij_TT_prm+'))) '+
//                         ' and PREMESTITEV.vrsta_storitve=STORITEV.VRSTA_STORITVE '+
//                         ' and PREMESTITEV.storitev_id=STORITEV.STORITEV_ID) TT '+
//                'where prijava.prijava_id=TT.prijava_id(+) and '+
//                      'GOST.GOST_ID = KG.ID_GOSTA(+) and ' +
//                      'PRIJAVA.GOST_ID = GOST.GOST_ID(+) and ' +
//                      'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and ' +
//                      'POSTA.REGIJA_ID = REGIJA.REGIJA_ID(+) and ' +
//                      'GOST.NAS_POSTA = POSTA.POSTA_ID(+) and ' +
//                      'PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID and ' +
//                      'PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID(+) AND '+
//                      'PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) AND '+
//                      'PREMESTITEV.VRSTA_PROSTORA = 0 and ' +
//                      'PREMESTITEV.VRSTA_STORITVE = 3 and ' +
//                      'PREMESTITEV.STATUS = '+#39+'A'+#39 + ' and ' +
//                      'PRIJAVA.OBRAT_ID >= '+IntToStr(OdObrata) + ' and ' +
//                      'PRIJAVA.OBRAT_ID <= '+IntToStr(DoObrata);
////                      'PRIJAVA.OBRAT_ID = '+IntToStr(TekociObrat);
    end
//    else if (Recepcija_prm='HIT') then begin        //  DAT_PRI, DAT_ODH, DATUM_PRIHODA, DATUM_ODHODA
//      Stavek := 'select PRIJAVA.OBRAT_ID, PRIJAVA.PRIJAVA_ID, PRIJAVA.ZAPORED_DT_ID, '+
//                       'PRIJAVA.DAT_PRI as PRIHOD,PRIJAVA.DAT_ODH as ODHOD, '+
//                       'PRIJAVA.DATUM_PRIHODA as VPIS, PRIJAVA.DATUM_ODHODA as ODJAVA, '+
//                       'PRIJAVA.PRIJAVLJEN, PREMESTITEV.PROSTOR_ID, STORITEV.NAZIV AS STORITEV, TT.NAZIV NAZIV_TT, TT.CENA_SIT CENA_TT, ' +
//                       'GOST.NAZIV, GOST.TIP_GOST, '+ //GOST.NAS_ULICA, GOST.NAS_KRAJ, '+
//                       'GOST.SPOL, GOST.DAT_ROJSTVA, GOST.KRAJ_ROJSTVA, ' +
//		                 'substr(nvl(KG.TIP_OS_DOK, GOST.TIP_OS_DOK),1,2) as TIP_OS_DOK, ' +
//		                 'nvl(KG.STEVILKA_OS_DOK, GOST.ID_OS_DOK) as ID_OS_DOK, ' +
//                       'GOST.PODJETJE, GOST.POKLIC_ID, GOST.IZD_OS_DOK, GOST.DAT_IZD_OS_DOK, '+
//                      // 'GOST.DAT_VELJ_OS_DOK, '+
//                       'REGIJA.NAZIV REGIJA, DRZAVA.OZNAKA, ' +
//		                 'substr(nvl(KG.NAS_ULICA, GOST.NAS_ULICA),1,30) as NAS_ULICA, ' +
//		                 'substr(nvl(KG.NAS_KRAJ, GOST.NAS_KRAJ),1,30) as NAS_KRAJ, ' +
//		                 'nvl(KG.DAT_VELJ_OS_DOK, GOST.DAT_VELJ_OS_DOK) as DAT_VELJ_OS_DOK ' +
//                 'from PRIJAVA, PREMESTITEV, STORITEV, GOST, DRZAVA, POSTA, REGIJA, IR.V_ROS_KNJIGA_GOSTOV KG, ' +
//                      '(select PREMESTITEV.PRIJAVA_ID, STORITEV.NAZIV, PREMESTITEV.CENA_SIT '+
//                        ' from PREMESTITEV, STORITEV '+
//                       ' where PREMESTITEV.status=''A'''+
//                         ' and (PREMESTITEV.vrsta_storitve=4 and (STORITEV.KRITERIJ_ID_1 in ('+Kriterij_TT_prm+') or 0 in ('+Kriterij_TT_prm+'))) '+
//                         ' and PREMESTITEV.vrsta_storitve=STORITEV.VRSTA_STORITVE '+
//                         ' and PREMESTITEV.storitev_id=STORITEV.STORITEV_ID) TT '+
//                'where prijava.prijava_id=TT.prijava_id(+) and '+
//                      'GOST.GOST_ID = KG.ID_GOSTA(+) and ' +
//                      'PRIJAVA.GOST_ID = GOST.GOST_ID(+) and ' +
//                      'GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and ' +
//                      'POSTA.REGIJA_ID = REGIJA.REGIJA_ID(+) and ' +
//                      'GOST.NAS_POSTA = POSTA.POSTA_ID(+) and ' +
//                      'PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID and ' +
//                      'PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID(+) AND '+
//                      'PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) AND '+
//                      'PREMESTITEV.VRSTA_PROSTORA = 0 and ' +
//                      'PREMESTITEV.VRSTA_STORITVE = 3 and ' +
//                      'PREMESTITEV.STATUS = '+#39+'A'+#39 + ' and ' +
//                      'PRIJAVA.OBRAT_ID >= '+IntToStr(OdObrata) + ' and ' +
//                      'PRIJAVA.OBRAT_ID <= '+IntToStr(DoObrata);
////                      'PRIJAVA.OBRAT_ID = '+IntToStr(TekociObrat);
//    end
    else begin
      Stavek := 'select PRIJAVA.OBRAT_ID,PRIJAVA.PRIJAVA_ID,PRIJAVA.ZAPORED_DT_ID, '+
                       'PRIJAVA.DAT_PRI AS PRIHOD,PRIJAVA.DAT_ODH AS ODHOD, '+
                       'PRIJAVA.DATUM_PRIHODA AS VPIS, PRIJAVA.DATUM_ODHODA AS ODJAVA, '+
                       'PRIJAVA.PRIJAVLJEN, PREMESTITEV.PROSTOR_ID, '+
                       'STORITEV.NAZIV AS STORITEV, S_TT.NAZIV NAZIV_TT, TT.CENA_SIT CENA_TT, ' +
                       'GOST.NAZIV,GOST.TIP_GOST,GOST.NAS_ULICA, '+
                       'SUBSTR((GOST.NAS_POSTA || '' '' || GOST.NAS_KRAJ),1,40) NAS_KRAJ,'+
                       'GOST.SPOL,GOST.DAT_ROJSTVA,GOST.KRAJ_ROJSTVA, ' +
                       'GOST.TIP_OS_DOK,GOST.ID_OS_DOK,GOST.PODJETJE,GOST.POKLIC_ID,'+
                       'GOST.IZD_OS_DOK,GOST.DAT_IZD_OS_DOK,GOST.DAT_VELJ_OS_DOK, '+
                       'REGIJA.NAZIV REGIJA, ';

      if Recepcija_prm='PALACE' then
        Stavek := Stavek + 'substr(drzava.NARODNOST,1,5) as oznaka '
      else
        Stavek := Stavek + 'drzava.oznaka ';

      Stavek := Stavek +  ', K_G.ZST '+
                 'FROM PRIJAVA LEFT OUTER JOIN GOST ON PRIJAVA.GOST_ID=GOST.GOST_ID ' +
                             ' left outer JOIN (select PRIJAVA_ID, OBRAT_ID, max(ZST) ZST from KNJIGA_GOSTOV '+
                                              ' group by PRIJAVA_ID, OBRAT_ID) K_G ON PRIJAVA.PRIJAVA_ID = K_G.PRIJAVA_ID '+
                                                                                ' and PRIJAVA.OBRAT_ID = K_G.OBRAT_ID '+
                             ' LEFT OUTER JOIN DRZAVA ON GOST.DRZAVA_ID=DRZAVA.DRZAVA_ID ' +
                             ' LEFT OUTER JOIN POSTA ON GOST.NAS_POSTA = POSTA.POSTA_ID ' +
                             ' LEFT OUTER JOIN REGIJA ON POSTA.REGIJA_ID = REGIJA.REGIJA_ID ' +
                             ' LEFT OUTER JOIN PREMESTITEV TT ON PRIJAVA.PRIJAVA_ID = TT.PRIJAVA_ID ' +
                             '                          AND TT.STATUS = ''A'''+
                             '                          AND TT.VRSTA_STORITVE = 4 ' +
                             ' LEFT OUTER JOIN STORITEV S_TT ON TT.VRSTA_STORITVE = S_TT.VRSTA_STORITVE ' +
                             '                              AND TT.STORITEV_ID = S_TT.STORITEV_ID ' +
                             '                              AND (S_TT.KRITERIJ_ID_1 in ('+Kriterij_TT_prm+') or 0 in ('+Kriterij_TT_prm+')) '+
                             ' INNER JOIN PREMESTITEV on PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID ' +
                             '                       and PREMESTITEV.VRSTA_STORITVE = 3 ' +
                             '                       and PREMESTITEV.STATUS = ''A'''+
                             '                       and PREMESTITEV.VRSTA_PROSTORA = 0 '+
                             ' LEFT OUTER JOIN STORITEV ON PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID ' +
                             '                         AND PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE ' +
                             ' INNER JOIN TIP_PROSTOR on PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID ' +
                                                   ' and PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA ' +
                'where PRIJAVA.OBRAT_ID >= '+IntToStr(OdObrata) + ' and ' +
                      'PRIJAVA.OBRAT_ID <= '+IntToStr(DoObrata);
//                      'PRIJAVA.OBRAT_ID = '+IntToStr(TekociObrat);

    end;

    if VecKategorij_prm AND (not MsSQL) AND (IzbranaKat <> 0) then
      Stavek := Stavek + ' and (0='+IntToStr(IzbranaKat)+' OR TIP_PROSTOR.KATEGORIJA_ID='+IntToStr(IzbranaKat)+') ';

    if rbOblika.ItemIndex=0 then
      Stavek := Stavek + ' and prijava.dat_pri>='+FormatSQLDate(DatumOd)+
                         ' and prijava.dat_pri<'+FormatSQLDate(DatumDo+1)
    else
      Stavek := Stavek + ' and prijava.dat_odh>'+FormatSQLDate(DatumOd)+
                         ' and prijava.dat_pri<'+FormatSQLDate(DatumDo+1);



    if rgTip_gostov.ItemIndex > 0 then
      Stavek := Stavek + ' and gost.tip_gost='+#39+D_T+#39;

    if (OdKreditor<>0) OR (DoKreditor<>0) then
      Stavek := Stavek + ' and prijava.skupina_id>='+IntToStr(OdK)+
                         ' and prijava.skupina_id<='+IntToStr(DoK);

    Stavek := Stavek + ' order by prijava.prijava_id';

    Stavek := KonvertSQL.Prevedi_SQL(Stavek);

    sqlKnjiga.Close;
    sqlKnjiga.SQL.Clear;
    sqlKnjiga.SQL.Add(Stavek);
    sqlKnjiga.Open;


    sqlTT.Close;
    if ObracunTT_KnjG_prm AND (rbOblika.ItemIndex=1) then begin

      if MsSQL then
        Stavek := sqlTT_osn_MS.SQL.Text
      else
        Stavek := sqlTT_osn_IDNO.SQL.Text;
//      else if VecKategorij_prm AND (IzbranaKat <> 0) then
//        Stavek := sqlTT_osn_IDNO.SQL.Text  //sqlTT_osn_kat.SQL.Text
//      else
//        Stavek := sqlTT_osn.SQL.Text;

      Stavek := Replace(Stavek, ':KRITERIJ_replace', Kriterij_TT_prm, False);
      sqlTT.SQL.Text := Stavek;

//      sqlTT.paramByName('Obrat').AsInteger := TekociObrat;
      sqlTT.paramByName('OdObrata').AsInteger := OdObrata;
      sqlTT.paramByName('DoObrata').AsInteger := DoObrata;
//      if VecKategorij_prm AND (not MsSQL) AND (IzbranaKat <> 0) then
      if (not MsSQL) then
        sqlTT.paramByName('Kat').AsInteger := IzbranaKat;
      sqlTT.paramByName('VodilnaValuta').AsInteger := VodilnaValuta_prm;
      sqlTT.paramByName('Tec_prm').AsInteger := 3;
      sqlTT.paramByName('Dom_tuj').AsString := D_T;
      sqlTT.paramByName('Danes').AsDateTime := Date;
      sqlTT.paramByName('D_Od').AsDateTime := DatumOd;
      sqlTT.paramByName('D_Do').AsDateTime := DatumDo;
      sqlTT.Open;
    end;

    sqlTTIDNO.Visible := not MsSQL;


  {  sqlKnjiga.Close;
    sqlKnjiga.paramByName('obrat').AsInteger:=TekociObrat;
    sqlKnjiga.paramByName('dom_tuj').AsString:=D_T;
    if cbObdobje.Checked then begin
      sqlKnjiga.paramByName('dat_od').AsDateTime := DatumOd;
      sqlKnjiga.paramByName('dat_do').AsDateTime := DatumDo+1;
    end
    else begin
      sqlKnjiga.paramByName('dat_od').AsDateTime := 0;
      sqlKnjiga.paramByName('dat_do').AsDateTime := Date+1;
    end;

    sqlKnjiga.Open;  }


  end;

  DolociSkupneVrednosti;


  SkupTT_K.Text := '';
  SkupTT_Z.Text := '';
  if ObracunTT_KnjG_prm AND (rbOblika.ItemIndex=1) then
    DolociSkupneVrednostiTT
end;

procedure TfrmKnjigaGostov.grdKnjigaKeyPress(Sender: TObject;
  var Key: Char);

  function SearchSQL(Niz:string):Boolean;
  begin
    Result := True;
    if Niz='' then Exit;

    Result := sqlKnjiga.Locate('NAZIV',Niz,[loPartialKey]);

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

procedure TfrmKnjigaGostov.EditDatumOdExit(Sender: TObject);
var
  D,M,Year,Letos : word;
begin
  with dmListe do
    DatumOd := StrToDate(EditDatumOd.Text);

  DecodeDate(dmListe.DatumOd, Year,M,D);
  DecodeDate(Date, Letos,M,D);
  if Year < Letos-1 then begin
    dmListe.DatumOd := EncodeDate(Letos-1,1,1);
    EditDatumOd.Text := DateToStr(dmListe.DatumOd);
  end;
end;

procedure TfrmKnjigaGostov.EditDatumDoExit(Sender: TObject);
var
  D,M,Year,Letos : word;
begin
  with dmListe do
    DatumDo := StrToDate(EditDatumDo.Text);

  DecodeDate(dmListe.DatumDo, Year,M,D);
  DecodeDate(Date, Letos,M,D);
  if Year < Letos-1 then begin
    dmListe.DatumDo := EncodeDate(Letos-1,1,1);
    EditDatumDo.Text := DateToStr(dmListe.DatumDo);
  end;
end;

procedure TfrmKnjigaGostov.grdKnjigaEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmKnjigaGostov.btnTiskajClick(Sender: TObject);
begin
  if ObracunTT_KnjG_prm then
    try
      if QRKnjigaGostov_obrTT = nil then begin
        QRKnjigaGostov_obrTT:=TQRKnjigaGostov_obrTT.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRKnjigaGostov_obrTT');
        Prevedi_formo(16, QRKnjigaGostov_obrTT);
      end;

      TiskajKnjigoGostov_obrTT;
    finally
      QRKnjigaGostov_obrTT.Free;
      QRKnjigaGostov_obrTT:=Nil;
    end
  else
    try
      if QRKnjigaGostov = nil then begin
        QRKnjigaGostov:=TQRKnjigaGostov.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRKnjigaGostov');
        Prevedi_formo(16, QRKnjigaGostov);
      end;

      TiskajKnjigoGostov;
    finally
      QRKnjigaGostov.Free;
      QRKnjigaGostov:=Nil;
    end;
end;

procedure TfrmKnjigaGostov.sqlKnjigaCalcFields(DataSet: TDataSet);
var
  OdD,DoD : TDateTime;
begin
  sqlKnjigaTip_dokumenta.AsString := dlgGosti.TIP_OS_DOK.GetComboDisplay(sqlKnjigaTIP_OS_DOK.AsString);

  if sqlKnjigaPRIJAVLJEN.AsString = 'S' then
    sqlKnjigaStatus.AsString := PrevedenTekst('Storno');

  if Prevedi_prm then
    sqlKnjigaTip_vize.AsString := dlgGosti.VrstaVize.GetComboDisplay(sqlKnjigaPOKLIC_ID.AsString);


  if sqlKnjigaPRIJAVLJEN.AsString <> 'S' then begin
    if rbOblika.ItemIndex=0 then begin
      sqlKnjigaNocitev.AsInteger := Trunc(sqlKnjigaODHOD.AsDateTime) - Trunc(sqlKnjigaPRIHOD.AsDateTime);
      sqlKnjigaKolicina.AsInteger := Trunc(sqlKnjigaODJAVA.AsDateTime) - Trunc(sqlKnjigaPRIHOD.AsDateTime);
    end
    else begin
      if Trunc(sqlKnjigaPRIHOD.AsDateTime) > dmListe.DatumOd then
        OdD := Trunc(sqlKnjigaPRIHOD.AsDateTime)
      else
        OdD := dmListe.DatumOd;

      if Trunc(sqlKnjigaODHOD.AsDateTime) < dmListe.DatumDo+1 then
        DoD := Trunc(sqlKnjigaODHOD.AsDateTime)
      else
        DoD := dmListe.DatumDo+1;

      sqlKnjigaNocitev.AsInteger := Trunc(DoD) - Trunc(OdD);

      if Trunc(sqlKnjigaODJAVA.AsDateTime) < dmListe.DatumDo+1 then
        DoD := Trunc(sqlKnjigaODJAVA.AsDateTime)
      else
        DoD := dmListe.DatumDo+1;

      sqlKnjigaKolicina.AsInteger := Trunc(DoD) - Trunc(OdD);

      sqlKnjigaVrednost_TT.AsFloat := sqlKnjigaCENA_TT.AsFloat * sqlKnjigaKolicina.AsInteger;
    end;
  end;
end;

procedure TfrmKnjigaGostov.BitBtn1Click(Sender: TObject);
begin
    try
      if QRKnjigaGostovH = nil then begin
        QRKnjigaGostovH:=TQRKnjigaGostovH.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRKnjigaGostovH');
        Prevedi_formo(16, QRKnjigaGostovH);
      end;

      TiskajKnjigoGostovH;
    finally
      QRKnjigaGostovH.Free;
      QRKnjigaGostovH:=Nil;
    end;
end;

procedure TfrmKnjigaGostov.BitBtn2Click(Sender: TObject);
var
  ImeDat : string;
  OK : boolean;
begin
  if Prevedi_prm AND (SIT_str='KN') then begin
    Pripravi_BPSMUP;
    if Prevedi_prm then
      SplosnoSporocilo('Radnja je završena')
    else
      SplosnoSporocilo('Postopek je zakljuèen');
  end

  else begin
    sqlKnjiga.DisableControls;
    {dmListe.tblPrijaveSOBAGOSTA.Visible := false;
    dmListe.tblPrijaveDAT_ODH.Visible := false;}
    try
      OK := true;
      if rgTip_gostov.ItemIndex = 1 then begin
        if IzbiraPoti_prm then
          OK := dmListe.PodajImeExcel(PotKnjGosti_prm, 'PRIJAVA_D', ImeDat)
        else
          ImeDat := PotKnjGosti_prm+'PRIJAVA_D.CSV';
      end
      else if rgTip_gostov.ItemIndex = 2 then begin
        if IzbiraPoti_prm then
          OK := dmListe.PodajImeExcel(PotKnjGosti_prm, 'PRIJAVA_T', ImeDat)
        else
          ImeDat := PotKnjGosti_prm+'PRIJAVA_T.CSV';
      end
      else begin
        if IzbiraPoti_prm then
          OK := dmListe.PodajImeExcel(PotKnjGosti_prm, 'PRIJAVA', ImeDat)
        else
          ImeDat := PotKnjGosti_prm+'PRIJAVA.CSV';
      end;

      if OK then begin
        if rgTip_gostov.ItemIndex = 1 then begin
          sqlKnjigaTip_vize.Visible := false;
          sqlKnjigaPODJETJE.Visible := false;
          sqlKnjigaDAT_VELJ_OS_DOK.Visible := false;

          SaveToAscii(sqlKnjiga,ImeDat,true,true);

          sqlKnjigaTip_vize.Visible := true;
          sqlKnjigaPODJETJE.Visible := true;
          sqlKnjigaDAT_VELJ_OS_DOK.Visible := true;
        end
        else
          SaveToAscii(sqlKnjiga,ImeDat,true,true);



{      if rgTip_gostov.ItemIndex = 1 then begin
        sqlKnjigaTip_vize.Visible := false;
        sqlKnjigaPODJETJE.Visible := false;
        sqlKnjigaDAT_VELJ_OS_DOK.Visible := false;

        SaveToAscii(sqlKnjiga,PotKnjGosti_prm+'PRIJAVA_D.CSV',true,true);

        sqlKnjigaTip_vize.Visible := true;
        sqlKnjigaPODJETJE.Visible := true;
        sqlKnjigaDAT_VELJ_OS_DOK.Visible := true;
      end

      else if rgTip_gostov.ItemIndex = 2 then
        SaveToAscii(sqlKnjiga,PotKnjGosti_prm+'PRIJAVA_T.CSV',true,true)
      else
        SaveToAscii(sqlKnjiga,PotKnjGosti_prm+'PRIJAVA.CSV',true,true);   }

        if Prevedi_prm then
          SplosnoSporocilo('Radnja je završena')
        else
          SplosnoSporocilo('Postopek je zakljuèen');
      end;
    except
    end;
    {dmListe.tblPrijaveSOBAGOSTA.Visible := true;
    dmListe.tblPrijaveDAT_ODH.Visible := true;}
    sqlKnjiga.EnableControls;
  end;
end;

procedure TfrmKnjigaGostov.Pripravi_BPSMUP;
var   Stavek, KodaH : String;
      StatusG : String;
      Year : Integer;
      DatRojen : TDateTime;

begin
  with dmListe do Begin

//    RETuhelj := TRichEdit.Create(self);

(*    Stavek := 'select prijava.obrat_id,prijava.prijava_id,prijava.zapored_dt_id,prijava.dat_pri,prijava.dat_odh, '+
                     'prijava.prijavljen, premestitev.prostor_id, ' +
                     'gost.naziv,gost.ime,gost.priimek,gost.tip_gost,gost.nas_ulica,gost.nas_kraj, '+
                     'gost.spol,gost.dat_rojstva,gost.kraj_rojstva, ' +
                     'gost.tip_os_dok,gost.id_os_dok,gost.podjetje,gost.poklic_id,gost.izd_os_dok,gost.dat_izd_os_dok,gost.dat_velj_os_dok, ' +
                     'gost.drzava_id,gost.drzavljan_id,gost.dejavnost_id,drzava.oznaka ' +
              'from prijava,premestitev,gost,drzava ' +
              'where prijava.gost_id=gost.gost_id(+) and ' +
                     'gost.drzava_id=drzava.drzava_id(+) and ' +
                     'prijava.prijava_id=premestitev.prijava_id and ' +
                     'premestitev.vrsta_storitve=3 and ' +
                     'premestitev.status='+#39+'A'+#39 + ' and ' +
                     'prijava.prijavljen<>'+#39+'S'+#39 + ' and ' +
                     'gost.tip_gost='+#39+'T'+#39 + ' and ' +
                     'prijava.obrat_id='+IntToStr(TekociObrat)+' and ' +
                     'prijava.dat_pri>='+FormatSQLDate(DatumOd)+' and ' +
                     'prijava.dat_pri<'+FormatSQLDate(DatumDo+1); *)


    Stavek := 'select prijava.obrat_id,prijava.prijava_id,prijava.zapored_dt_id,prijava.dat_pri,prijava.dat_odh, '+
                     'prijava.prijavljen, premestitev.prostor_id, ' +
                     'gost.naziv,gost.ime,gost.priimek,gost.tip_gost,gost.nas_ulica,substr((gost.nas_posta || '' '' || gost.nas_kraj),1,40) nas_kraj, '+
                     'gost.spol,gost.dat_rojstva,gost.kraj_rojstva, ' +
                     'gost.tip_os_dok,gost.id_os_dok,gost.podjetje,gost.poklic_id,gost.izd_os_dok,gost.dat_izd_os_dok,gost.dat_velj_os_dok, ';

    if Recepcija_prm='PALACE' then
      Stavek := Stavek + 'gost.drzava_id,gost.drzavljan_id,gost.dejavnost_id,substr(da.NARODNOST,1,5) drzav, substr(db.NARODNOST,1,5) drzavljan '
    else
      Stavek := Stavek + 'gost.drzava_id,gost.drzavljan_id,gost.dejavnost_id,da.oznaka drzav, db.oznaka drzavljan ';

    Stavek := Stavek +
              'from prijava,premestitev,gost,drzava da,drzava db ' +
              'where prijava.gost_id=gost.gost_id(+) and ' +
                     'gost.drzava_id=da.drzava_id(+) and ' +
                     'gost.drzavljan_id=db.drzava_id(+) and ' +
                     'prijava.prijava_id=premestitev.prijava_id and ' +
                     'premestitev.vrsta_prostora=0 and ' +
                     'premestitev.vrsta_storitve=3 and ' +
                     'premestitev.status='+#39+'A'+#39 + ' and ' +
                     'prijava.prijavljen<>'+#39+'S'+#39 + ' and ' +
                     '(gost.tip_gost='+#39+'T'+#39 + ' or gost.DRZAVA_ID<>1) and ' +
                     'prijava.obrat_id='+IntToStr(OdObrata)+' and ' +
                     'prijava.dat_pri>='+FormatSQLDate(DatumOd)+' and ' +
                     'prijava.dat_pri<'+FormatSQLDate(DatumDo+1);


    Stavek := Stavek + ' order by prijava.prijava_id';
    Stavek := KonvertSQL.Prevedi_SQL(Stavek);

    sqlTuhelj.Close;
    sqlTuhelj.SQL.Clear;
    sqlTuhelj.SQL.Add(Stavek);
    sqlTuhelj.Open;

    RETuhelj.Clear;

    while not sqlTuhelj.Eof do begin

    DatRojen := sqlTuhelj.FieldByName('DAT_ROJSTVA').AsDateTime;
    Year := Trunc((Date-DatRojen)/365);

    if Year < OtrokStar_2 then
       StatusG := 'A'
    else
       StatusG := 'E';

    if Recepcija_prm='PALACE' then
      KodaH := '335800060'
    else
      KodaH := '333500004';


      RETuhelj.Lines.Add({lpad('333500004',9)+}
                         lpad(KodaH,9)+
                         rpad(sqlTuhelj.fieldbyname('priimek').AsString,20)+
                         rpad(sqlTuhelj.fieldbyname('ime').AsString,15)+
                         rpad(FormatDateTime('YYYYMMDD',sqlTuhelj.fieldbyname('dat_rojstva').Value),8)+
                         rpad(sqlTuhelj.fieldbyname('kraj_rojstva').AsString,25)+
                         rpad(sqlTuhelj.fieldbyname('drzavljan').AsString,3)+
                         rpad(sqlTuhelj.fieldbyname('drzav').AsString,3)+
                         lpads(sqlTuhelj.fieldbyname('tip_os_dok').AsString,3,'0')+
                         rpad(sqlTuhelj.fieldbyname('id_os_dok').AsString,15)+
                         lpads(sqlTuhelj.fieldbyname('dejavnost_id').AsString,3,'0')+
                         lpad(FormatDateTime('YYYYMMDD',sqlTuhelj.fieldbyname('dat_pri').Value),8)+
                         lpad(FormatDateTime('YYYYMMDD',sqlTuhelj.fieldbyname('dat_pri').Value),8)+
                         rpad(sqlTuhelj.fieldbyname('prostor_id').AsString,25)+
                         lpads(sqlTuhelj.fieldbyname('zapored_dt_id').AsString,7,'0')+
                         rpad('I',1)+
                         rpad(StatusG,1)+
                         lpad('11',2)+
                         lpad(FormatDateTime('YYYYMMDD',sqlTuhelj.fieldbyname('dat_odh').Value),8)+
                         rpad('',14));
      sqlTuhelj.Next;
    end;

    if (sqlTuhelj.BOF and sqlTuhelj.eof) then MessageDlg(PrevedenTekst('Prazno'),mtInformation, [mbOK],0);

    sqlTuhelj.Close;
    {sqlTuhelj.Free;}

    SDTuhelj.InitialDir := PotGostiMUP_prm;
    SDTuhelj.FileName := 'PBSMUP.TXT';
    RETuhelj.Lines.SaveToFile(PotGostiMUP_prm + 'PBSMUP.TXT');

   { if SDTuhelj.Execute then
    begin
      RETuhelj.Lines.SaveToFile(SDTuhelj.filename);
    end; }

  end; //with dmListe do

end;

procedure TfrmKnjigaGostov.edOdKredKeyDown(Sender: TObject; var Key: Word;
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

procedure TfrmKnjigaGostov.FormShow(Sender: TObject);
begin
  dmBazeROS.PreveriPripravljenostConnectaZaZahtevneSQL;
end;

procedure TfrmKnjigaGostov.edDoKredKeyDown(Sender: TObject; var Key: Word;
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

procedure TfrmKnjigaGostov.BitBtn3Click(Sender: TObject);
begin
    Pripravi_PTTZ;
    if Prevedi_prm then
      SplosnoSporocilo('Radnja je završena')
    else
      SplosnoSporocilo('Postopek je zakljuèen');
end;

procedure TfrmKnjigaGostov.Pripravi_eTurist;
(*const
  CheckIn = '<TouristCheckIn Facility="{Facility}" StayFrom="{StayFrom}" TimeStayFrom="{TimeStayFrom}" ForeseenStayUntil="{}ForeseenStayUntil" TimeEstimatedStayUntil="{TimeEstimatedStayUntil}" DocumentType="{DocumentType}" '+
               'DocumentNumber="{DocumentNumber}" TouristName="{TouristName}" TouristMiddleName="" TouristSurname="{TouristSurname}" Gender="{Gender}" CountryOfBirth="{CountryOfBirth}" CityOfBirth="{CityOfBirth}" Citizenship="{Citizenship}" '+
               'VisaValidityDate="{VisaValidityDate}" VisaType="{VisaType}" VisaNumber="{VisaNumber}" CountryOfResidence="{CountryOfResidence}" CityOfResidence="{CityOfResidence}" ResidenceAddress="{ResidenceAddress}" '+
               'PassageDate="{PassageDate}" BorderCrossing="{BorderCrossing}" TTPaymentCategory="{TTPaymentCategory}" ArrivalOrganisation="{ArrivalOrganisation}" OfferedServiceType="{OfferedServiceType}" DateOfBirth="{DateOfBirth}" />';
  CheckOut = '<TouristCheckOut CheckOutTime="{CheckOutTime}" CheckOutDate="{CheckOutDate}" DocumentNumber="{DocumentNumber}" DocumentType="{DocumentType}" Facility="{Facility}"/>';  *)


var
    F : TextFile;
    LxmlData          : WideString;
    LImeDatoteke      : String;
    LxmlData_UTF8 : UTF8String;


  procedure CheckIn;
  var
    i:Integer;
  begin
    with dmListe do Begin

      sql_eTurCheckIn.Close;
      sql_eTurCheckIn.paramByName('Obrat').AsInteger := OdObrata;
      sql_eTurCheckIn.paramByName('DatumOd').AsDateTime := DatumOd;
      sql_eTurCheckIn.paramByName('DatumDo').AsDateTime := DatumDo + 1;
      sql_eTurCheckIn.Open;

      LxmlData := //'<?xml version="1.0"?>'+
                  '<ArrayOfTouristCheckIn xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema">';

      while not sql_eTurCheckIn.Eof do begin

        Lxmldata := Lxmldata + '<TouristCheckIn';

        for I:=0 to sql_eTurCheckIn.FieldCount -1 do
          Lxmldata := Lxmldata + ' ' + sql_eTurCheckIn.Fields[i].FieldName + '="' + sql_eTurCheckIn.Fields[i].AsString +'"';

        Lxmldata := Lxmldata + '/>'+#13#10;

        sql_eTurCheckIn.Next;
      end;

      Lxmldata := Lxmldata + '</ArrayOfTouristCheckIn>';


      Insert('<?xml version="1.0" encoding="UTF-8"?>',Lxmldata,0);
      LxmlData_UTF8 :=  AnsiToUtf8(LxmlData);
      {LImeDatoteke := potZaWord+'porocila\'+Lsql1.fieldbyname('VRS_DOK').asstring+
                      Lsql1.fieldbyname('SIF_IZV').asstring+
                      Lsql1.fieldbyname('MESEC').asString+
                      Lsql1.fieldbyname('LETO_ZAJ').asstring+'.xml';}

       LImeDatoteke := PotGostiETURIST_prm + 'TouristCheckIn.xml';

       AssignFile(F,LImeDatoteke);
       Rewrite(F);
       WriteLn(F,LxmlData_UTF8);
       CloseFile(F);

    End;
  end;

  procedure CheckOut;
  var
    i:Integer;
  begin
    with dmListe do Begin

      sql_eTurCheckOut.Close;
      sql_eTurCheckOut.paramByName('Obrat').AsInteger := OdObrata;
      sql_eTurCheckOut.paramByName('DatumOd').AsDateTime := DatumOd;
      sql_eTurCheckOut.paramByName('DatumDo').AsDateTime := DatumDo + 1;
      sql_eTurCheckOut.Open;

      LxmlData := //'<?xml version="1.0"?>'+
                  '<ArrayOfTouristCheckOut xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema">';

      while not sql_eTurCheckOut.Eof do begin

        Lxmldata := Lxmldata + '<TouristCheckOut';

        for I:=0 to sql_eTurCheckOut.FieldCount -1 do
          Lxmldata := Lxmldata + ' ' + sql_eTurCheckOut.Fields[i].FieldName + '="' + sql_eTurCheckOut.Fields[i].AsString +'"';

        Lxmldata := Lxmldata + '/>'+#13#10;

        sql_eTurCheckOut.Next;
      end;

      Lxmldata := Lxmldata + '</ArrayOfTouristCheckOut>';


      Insert('<?xml version="1.0" encoding="UTF-8"?>',Lxmldata,0);
      LxmlData_UTF8 :=  AnsiToUtf8(LxmlData);
      {LImeDatoteke := potZaWord+'porocila\'+Lsql1.fieldbyname('VRS_DOK').asstring+
                      Lsql1.fieldbyname('SIF_IZV').asstring+
                      Lsql1.fieldbyname('MESEC').asString+
                      Lsql1.fieldbyname('LETO_ZAJ').asstring+'.xml';}

       LImeDatoteke := PotGostiETURIST_prm + 'TouristCheckOut.xml';

       AssignFile(F,LImeDatoteke);
       Rewrite(F);
       WriteLn(F,LxmlData_UTF8);
       CloseFile(F);

    End;
  end;

begin
  CheckIn;
  CheckOut;
end;

procedure TfrmKnjigaGostov.BitBtn5Click(Sender: TObject);
begin
    Pripravi_eTurist;
    if Prevedi_prm then
      SplosnoSporocilo('Radnja je završena')
    else
      SplosnoSporocilo('Postopek je zakljuèen');
end;


procedure TfrmKnjigaGostov.Pripravi_PTTZ;
var   Stavek : String;
      StatusG, TipG, ImeDat : String;
      Year : Integer;
      Letnica, Mesec, Dan : Word;
      DatRojen : TDateTime;
      myDate : TDateTime;
      DanLeto : String;


  function BrisiDirektorij(ImeDir : string) : boolean;
  var
    x:TFileListBox;
    i:Integer;
    lbBrisanjeUspesno:Boolean;
    lsFile:String;
  begin
    if not DirectoryExists(ImeDir) then exit;

    x:=TFileListBox.Create(self);
    x.Visible:=false;
    x.Parent:=self;
    x.Directory:=ImeDir;
    x.Refresh;

    lbBrisanjeUspesno:=true;
    for i:=0 to x.Items.Count-1 do
    begin
      lsFile:=x.Directory+'\'+x.Items[i];
      FileSetAttr(lsFile,32); //file s takimi atributi lahko zbriše
      lbBrisanjeUspesno:=(DeleteFile(PChar(lsFile)) and lbBrisanjeUspesno);
    end;
    Result := lbBrisanjeUspesno;
    x.Free;
    x:=NIL;
  end;

begin
  with dmListe do Begin

//    RETuhelj := TRichEdit.Create(self);

(*    Stavek := 'select prijava.obrat_id,prijava.prijava_id,prijava.zapored_dt_id,prijava.dat_pri,prijava.dat_odh, '+
                     'prijava.prijavljen, premestitev.prostor_id, ' +
                     'gost.naziv,gost.ime,gost.priimek,gost.tip_gost,gost.nas_ulica,gost.nas_kraj, '+
                     'gost.spol,gost.dat_rojstva,gost.kraj_rojstva, ' +
                     'gost.tip_os_dok,gost.id_os_dok,gost.podjetje,gost.poklic_id,gost.izd_os_dok,gost.dat_izd_os_dok,gost.dat_velj_os_dok, ' +
                     'gost.drzava_id,gost.drzavljan_id,gost.dejavnost_id,drzava.oznaka ' +
              'from prijava,premestitev,gost,drzava ' +
              'where prijava.gost_id=gost.gost_id(+) and ' +
                     'gost.drzava_id=drzava.drzava_id(+) and ' +
                     'prijava.prijava_id=premestitev.prijava_id and ' +
                     'premestitev.vrsta_storitve=3 and ' +
                     'premestitev.status='+#39+'A'+#39 + ' and ' +
                     'prijava.prijavljen<>'+#39+'S'+#39 + ' and ' +
                     'gost.tip_gost='+#39+'T'+#39 + ' and ' +
                     'prijava.obrat_id='+IntToStr(TekociObrat)+' and ' +
                     'prijava.dat_pri>='+FormatSQLDate(DatumOd)+' and ' +
                     'prijava.dat_pri<'+FormatSQLDate(DatumDo+1); *)


(*    Stavek := 'select prijava.obrat_id,prijava.prijava_id,prijava.zapored_dt_id,prijava.dat_pri,prijava.dat_odh, '+
                     'prijava.prijavljen, prijava.tip_gost_id, premestitev.prostor_id, ' +
                     'gost.naziv,gost.ime,gost.priimek,gost.tip_gost,gost.nas_ulica,gost.nas_kraj, '+
                     'gost.spol,gost.dat_rojstva,gost.kraj_rojstva, ' +
                     'gost.tip_os_dok,gost.id_os_dok,gost.podjetje,gost.poklic_id,gost.izd_os_dok,gost.dat_izd_os_dok,gost.dat_velj_os_dok, ' +
                     'gost.drzava_id,gost.drzavljan_id,gost.dejavnost_id,substr(da.NARODNOST,1,5) drzav, substr(db.NARODNOST,1,3) drzavljan ' +
              'from prijava,premestitev,gost,drzava da,drzava db ' +
              'where prijava.gost_id=gost.gost_id(+) and ' +
                     'gost.drzava_id=da.drzava_id(+) and ' +
                     'gost.drzavljan_id=db.drzava_id(+) and ' +
                     'prijava.prijava_id=premestitev.prijava_id and ' +
                     'premestitev.vrsta_prostora=0 and ' +
                     'premestitev.vrsta_storitve=3 and ' +
                     'premestitev.status='+#39+'A'+#39 + ' and ' +
                     'prijava.prijavljen<>'+#39+'S'+#39 + ' and ' +
//                     'gost.tip_gost='+#39+'T'+#39 + ' and ' +
                     'prijava.obrat_id='+IntToStr(TekociObrat)+' and ' +
                     'prijava.dat_pri>='+FormatSQLDate(DatumOd)+' and ' +
                     'prijava.dat_pri<'+FormatSQLDate(DatumDo+1); *)

    Stavek := 'select 1 P_O, prijava.obrat_id,prijava.prijava_id,prijava.zapored_dt_id,prijava.dat_pri,prijava.dat_odh, '+
                     'prijava.prijavljen, prijava.tip_gost_id, premestitev.prostor_id, ' +
                     'gost.naziv,gost.ime,gost.priimek,gost.tip_gost,gost.nas_ulica,substr((gost.nas_posta || '' '' || gost.nas_kraj),1,40) nas_kraj, '+
                     'gost.spol,gost.dat_rojstva,gost.kraj_rojstva, ' +
                     'gost.tip_os_dok,gost.id_os_dok,gost.podjetje,gost.poklic_id,gost.izd_os_dok,gost.dat_izd_os_dok,gost.dat_velj_os_dok, ' +
                     'gost.drzava_id,gost.drzavljan_id,gost.dejavnost_id,substr(da.NARODNOST,1,5) drzav, substr(db.NARODNOST,1,3) drzavljan ' +
              'from prijava,premestitev,gost,drzava da,drzava db ' +
              'where prijava.gost_id=gost.gost_id(+) and ' +
                     'gost.drzava_id=da.drzava_id(+) and ' +
                     'gost.drzavljan_id=db.drzava_id(+) and ' +
                     'prijava.prijava_id=premestitev.prijava_id and ' +
                     'premestitev.vrsta_prostora=0 and ' +
                     'premestitev.vrsta_storitve=3 and ' +
                     'premestitev.status='+#39+'A'+#39 + ' and ' +
                     'prijava.prijavljen<>'+#39+'S'+#39 + ' and ' +
//                     'gost.tip_gost='+#39+'T'+#39 + ' and ' +
                     'prijava.obrat_id='+IntToStr(OdObrata)+' and ' +
                     'prijava.dat_pri>='+FormatSQLDate(DatumOd)+' and ' +
                     'prijava.dat_pri<'+FormatSQLDate(DatumDo+1) +
              ' union all '+
              'select 0 P_O, prijava.obrat_id,prijava.prijava_id,prijava.zapored_dt_id,prijava.dat_pri,prijava.dat_odh, '+
                     'prijava.prijavljen, prijava.tip_gost_id, premestitev.prostor_id, ' +
                     'gost.naziv,gost.ime,gost.priimek,gost.tip_gost,gost.nas_ulica,substr((gost.nas_posta || '' '' || gost.nas_kraj),1,40) nas_kraj, '+
                     'gost.spol,gost.dat_rojstva,gost.kraj_rojstva, ' +
                     'gost.tip_os_dok,gost.id_os_dok,gost.podjetje,gost.poklic_id,gost.izd_os_dok,gost.dat_izd_os_dok,gost.dat_velj_os_dok, ' +
                     'gost.drzava_id,gost.drzavljan_id,gost.dejavnost_id,substr(da.NARODNOST,1,5) drzav, substr(db.NARODNOST,1,3) drzavljan ' +
              'from prijava,premestitev,gost,drzava da,drzava db ' +
              'where prijava.gost_id=gost.gost_id(+) and ' +
                     'gost.drzava_id=da.drzava_id(+) and ' +
                     'gost.drzavljan_id=db.drzava_id(+) and ' +
                     'prijava.prijava_id=premestitev.prijava_id and ' +
                     'premestitev.vrsta_prostora=0 and ' +
                     'premestitev.vrsta_storitve=3 and ' +
                     'premestitev.status='+#39+'A'+#39 + ' and ' +
                     'prijava.prijavljen='+#39+'N'+#39 + ' and ' +
//                     'gost.tip_gost='+#39+'T'+#39 + ' and ' +
                     'prijava.obrat_id='+IntToStr(OdObrata)+' and ' +
                     'prijava.dat_odh>='+FormatSQLDate(DatumOd)+' and ' +
                     'prijava.dat_odh<'+FormatSQLDate(DatumDo+1);




    Stavek := Stavek + ' order by P_O desc, ZAPORED_DT_ID'; //prijava_id';
    Stavek := KonvertSQL.Prevedi_SQL(Stavek);

    sqlTuhelj.Close;
    sqlTuhelj.SQL.Clear;
    sqlTuhelj.SQL.Add(Stavek);
    sqlTuhelj.Open;

    RETuhelj.Clear;

    while not sqlTuhelj.Eof do begin

      DatRojen := sqlTuhelj.FieldByName('DAT_ROJSTVA').AsDateTime;
      Year := Trunc((Date-DatRojen)/365);

      if Year < 12 then
         StatusG := 'A'
      else if Year < 18 Then
         StatusG := 'J'
      else
        StatusG := 'N';

      if sqlTuhelj.FieldByName('TIP_GOST_ID').AsInteger = 20 Then
         TipG := 'I'
      else
         TipG := 'A';

      DecodeDate(Date,Letnica,Mesec,Dan);

      Dan := Trunc(DatumOd - EncodeDate(Letnica-1, 12, 31));


      if false {preklop na D - 06.01.2010 } then  { varianta A }
        RETuhelj.Lines.Add(//rpad('1',1)+
                           rpad(sqlTuhelj.fieldbyname('P_O').AsString,1)+
                           rpad('0060',4)+
                           rpad(IntToStr(Letnica),4)+
                           lpads(sqlTuhelj.fieldbyname('zapored_dt_id').AsString,7,'0')+ // redni broj gosta
                           rpad(sqlTuhelj.fieldbyname('priimek').AsString,20)+
                           rpad(sqlTuhelj.fieldbyname('ime').AsString,15)+
                           rpad(FormatDateTime('YYYYMMDD',sqlTuhelj.fieldbyname('dat_rojstva').Value),8)+
                           rpad(sqlTuhelj.fieldbyname('drzavljan').AsString,3)+
                           lpads(sqlTuhelj.fieldbyname('tip_os_dok').AsString,3,'0')+
                           rpad(sqlTuhelj.fieldbyname('id_os_dok').AsString,15)+
                           lpad(FormatDateTime('YYYYMMDD',sqlTuhelj.fieldbyname('dat_pri').Value),8)+
                           lpad(FormatDateTime('YYYYMMDD',sqlTuhelj.fieldbyname('dat_odh').Value),8)+
                           rpad('Hotel "ADRIATIC"',30)+
                           rpad(' ',30)+  // napomena
                           rpad(TipG,1)+   // vrsta gosta
                           rpad(StatusG,1)+  // status gosta
                           rpad('11',2)+  // tip objekta
                           lpad(' ',3))  // sifra mjesta
//                         #13+#10);
      else  { varianta D }
                  RETuhelj.Lines.Add(//rpad('1',1)+
                           rpad(sqlTuhelj.fieldbyname('P_O').AsString,1)+
                           rpad('0060',4)+
                           rpad(IntToStr(Letnica),4)+
                           lpads(sqlTuhelj.fieldbyname('zapored_dt_id').AsString,7,'0')+ // redni broj gosta
                           rpad(sqlTuhelj.fieldbyname('priimek').AsString,20)+
                           rpad(sqlTuhelj.fieldbyname('ime').AsString,15)+
                           rpad(FormatDateTime('YYYYMMDD',sqlTuhelj.fieldbyname('dat_rojstva').Value),8)+
                             rpad(sqlTuhelj.fieldbyname('kraj_rojstva').AsString,30)+
                             rpad(sqlTuhelj.fieldbyname('drzavljan').AsString,3)+
                           rpad(sqlTuhelj.fieldbyname('drzavljan').AsString,3)+
                           lpads(sqlTuhelj.fieldbyname('tip_os_dok').AsString,3,'0')+
                           rpad(sqlTuhelj.fieldbyname('id_os_dok').AsString,15)+
                           lpad(FormatDateTime('YYYYMMDD',sqlTuhelj.fieldbyname('dat_pri').Value),8)+
                           lpad(FormatDateTime('YYYYMMDD',sqlTuhelj.fieldbyname('dat_odh').Value),8)+
                           rpad('Hotel "ADRIATIC"',30)+
                             rpad(' ',5)+  // šifra smj, objekta
                             rpad(' ',13)+  // šifr iznajmljivaèa
                           rpad(' ',30)+  // napomena
                           rpad(TipG,1)+   // vrsta gosta
                           rpad(StatusG,1)+  // status gosta
                           rpad('11',2)+  // tip objekta
                           lpad(' ',3));  // sifra mjesta
//                         #13+#10);


      sqlTuhelj.Next;
    end;

    if (sqlTuhelj.BOF and sqlTuhelj.eof) then MessageDlg(PrevedenTekst('Prazno'),mtInformation, [mbOK],0);


    BrisiDirektorij(PotGostiTZ_prm);

    sqlTuhelj.Close;
    {sqlTuhelj.Free;}

    SDTuhelj.InitialDir := PotGostiTZ_prm;

    ImeDat := 't0060' + LPadS(IntToStr(Dan),3,'0') + '.dmp';

    SDTuhelj.FileName := ImeDat;
    RETuhelj.Lines.SaveToFile(PotGostiTZ_prm + ImeDat);

    //    RETuhelj.Lines.SaveToFile(PotGosti_prm + 'txxxxyyy.TXT');

   { if SDTuhelj.Execute then
    begin
      RETuhelj.Lines.SaveToFile(SDTuhelj.filename);
    end; }

  end; //with dmListe do

end;

procedure TfrmKnjigaGostov.rbOblikaClick(Sender: TObject);
begin
  if rbOblika.ItemIndex = 0 then
    Label4.Caption := PrevedenTekst('Prijava med')
  else
    Label4.Caption := PrevedenTekst('Bivanje med');
end;

procedure TfrmKnjigaGostov.sqlTTCalcFields(DataSet: TDataSet);
begin
//  if sqlTTTIP_GOST.AsString = 'T' then
//    sqlTTVrsta.AsString := PrevedenTekst('Tuji gosti')
//  else
//    sqlTTVrsta.AsString := PrevedenTekst('Domaèi gosti');

  sqlTTZnesek.AsFloat := sqlTTKOL.AsInteger * sqlTTCENA.AsFloat;

  if dmListe.DatumOd >= EncodeDate(2019,01,01) then begin
    sqlTTCenaTT.AsFloat := sqlTTCENA.AsFloat * 0.8;
    sqlTTCenaPT.AsFloat := sqlTTCENA.AsFloat * 0.2;
    sqlTTZnesekTT.AsFloat := sqlTTKOL.AsInteger * sqlTTCENA.AsFloat * 0.8;
    sqlTTZnesekPT.AsFloat := sqlTTKOL.AsInteger * sqlTTCENA.AsFloat * 0.2;
  end
  else begin
    sqlTTCenaTT.AsFloat := sqlTTCENA.AsFloat;
    sqlTTCenaPT.AsFloat := 0;
    sqlTTZnesekTT.AsFloat := sqlTTKOL.AsInteger * sqlTTCENA.AsFloat;
    sqlTTZnesekPT.AsFloat := 0;
  end;
end;

procedure TfrmKnjigaGostov.BitBtn4Click(Sender: TObject);
begin
  if ObracunTT_KnjG_prm AND (rbOblika.ItemIndex=1) then
    try
      if QR_ObracunTT = nil then begin
        QR_ObracunTT:=TQR_ObracunTT.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_ObracunTT');
        Prevedi_formo(16, QR_ObracunTT);
      end;

      TiskajObracunTT;
    finally
      QR_ObracunTT.Free;
      QR_ObracunTT:=Nil;
    end;
end;

procedure TfrmKnjigaGostov.cbKategorijaChange(Sender: TObject);
begin
  with dmListe do
    IzbranaKat := dmListe.SifraKategorijeIzPozicije(cbKategorija.ItemIndex);
end;

procedure TfrmKnjigaGostov.cbObratOdChange(Sender: TObject);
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

procedure TfrmKnjigaGostov.cbObratDoChange(Sender: TObject);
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

End.
