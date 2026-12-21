unit FormKnjigaGostov;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB, 
  DBGrids, Grids, MipsComp, StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, 
  DBCtrls, FileCtrl, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmKnjigaGostov = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    EditObrat: TEdit;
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
    sqlKnjigaDAT_PRI: TDateTimeField;
    sqlKnjigaDAT_ODH: TDateTimeField;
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
    sqlTTTIP_GOST: TStringField;
    sqlTTSTORITEV_ID: TFloatField;
    sqlTTNAZIV: TStringField;
    sqlTTGOSTOV: TFloatField;
    sqlTTNOCITEV: TFloatField;
    sqlTTKOL: TFloatField;
    sqlTTCENA: TFloatField;
    sqlTTTARIFA: TStringField;
    sqlTTVrsta: TStringField;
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
  private
    { Private declarations }
    S_Gostov,S_Noci,S_Otrok_0,S_Otrok_2 : LongInt;
    OtrokStar_0,OtrokStar_2 : Integer;
    OdKreditor,DoKreditor : LongInt;
    procedure PostaviPregled;
  public
    { Public declarations }
    procedure ObdelajKnjigoGostov;
    procedure Pripravi_BPSMUP;
    procedure Pripravi_PTTZ;
  end;

var
  frmKnjigaGostov: TfrmKnjigaGostov;

implementation

uses
  DataListe, FormQR_KnjigaGostov, OdjavaGlob, AppGlob, Global_params, 
  UnitKonvertSQL, DataSQL, DialogGosti, FormQR_KnjigaGostovH, AsciiStandard, 
  Globals, StrFunc, UnitListeREC, UnitPrevod, FormQR_ObracTT, 
  FormQR_KnjigaGostov_obrTT;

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

    EditObrat.Text := NazivObrata(TekociObrat);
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
      sqlKnjigaDAT_PRI.DisplayLabel := 'Dolazak';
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
      sqlKnjigaDAT_ODH.DisplayLabel := 'Odlazak';
    end;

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
    else
      D_T := 'D';


    if (Recepcija_prm='HIT') AND Prevedi_prm then begin
      Stavek := 'select PRIJAVA.OBRAT_ID, PRIJAVA.PRIJAVA_ID, PRIJAVA.ZAPORED_DT_ID, PRIJAVA.DAT_PRI, PRIJAVA.DAT_ODH, '+
                       'PRIJAVA.PRIJAVLJEN, PREMESTITEV.PROSTOR_ID, STORITEV.NAZIV AS STORITEV, ' +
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
                 'from PRIJAVA, PREMESTITEV, STORITEV, GOST, DRZAVA, POSTA, REGIJA, V_ROS_KNJIGA_GOSTOV KG ' +
                'where GOST.GOST_ID = KG.ID_GOSTA(+) and ' +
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
                      'PRIJAVA.OBRAT_ID = '+IntToStr(TekociObrat);
    end
    else begin
      Stavek := 'select prijava.obrat_id,prijava.prijava_id,prijava.zapored_dt_id,prijava.dat_pri,prijava.dat_odh, '+
                       'prijava.prijavljen, premestitev.prostor_id, storitev.naziv as storitev, ' +
                       'gost.naziv,gost.tip_gost,gost.nas_ulica,gost.nas_kraj,gost.spol,gost.dat_rojstva,gost.kraj_rojstva, ' +
                       'gost.tip_os_dok,gost.id_os_dok,gost.podjetje,gost.poklic_id,gost.izd_os_dok,gost.dat_izd_os_dok,gost.dat_velj_os_dok, '+
                       'regija.naziv regija, ';

      if Recepcija_prm='PALACE' then
        Stavek := Stavek + 'substr(drzava.NARODNOST,1,5) as oznaka '
      else
        Stavek := Stavek + 'drzava.oznaka ';

      Stavek := Stavek +
                 'from prijava,premestitev,storitev,gost,drzava, posta, regija ' +
                'where prijava.gost_id=gost.gost_id(+) and ' +
                      'gost.drzava_id=drzava.drzava_id(+) and ' +
                      'posta.regija_id = regija.regija_id(+) and ' +
                      'gost.nas_posta = posta.posta_id(+) and ' +
                      'prijava.prijava_id=premestitev.prijava_id and ' +
                      'premestitev.storitev_id = storitev.storitev_id(+) and '+
                      'premestitev.vrsta_storitve = storitev.vrsta_storitve(+) and '+
                      'premestitev.vrsta_prostora=0 and ' +
                      'premestitev.vrsta_storitve=3 and ' +
                      'premestitev.status='+#39+'A'+#39 + ' and ' +
                      'prijava.obrat_id='+IntToStr(TekociObrat);
    end;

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
      sqlTT.paramByName('Obrat').AsInteger := TekociObrat;
      sqlTT.paramByName('VodilnaValuta').AsInteger := VodilnaValuta_prm;
      sqlTT.paramByName('Tec_prm').AsInteger := 3;
      sqlTT.paramByName('Danes').AsDateTime := Date;
      sqlTT.paramByName('D_Od').AsDateTime := DatumOd;
      sqlTT.paramByName('D_Do').AsDateTime := DatumDo+1;
      sqlTT.Open;
    end;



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


{ sql TT

select   GOST.TIP_GOST,
		 PREMESTITEV.STORITEV_ID, STORITEV.NAZIV, PREMESTITEV.CENA_SIT,
         count(distinct PRIJAVA.PRIJAVA_ID) GOSTOV,
         sum(least(:D_Do+1,PRIJAVA.DAT_ODH)-
          greatest(:D_Od,trunc(PRIJAVA.DAT_PRI))) as Nocitev,
         sum(least(:D_Do+1,PREMESTITEV.DAT_KON)-
          greatest(:D_Od,trunc(PREMESTITEV.DAT_ZAC))) as Kol
    from PRIJAVA, PREMESTITEV, STORITEV, GOST
   where PRIJAVA.GOST_ID = GOST.GOST_ID(+)
     and PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE
     and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID
     and PREMESTITEV.VRSTA_STORITVE = 4
	 and PRIJAVA.PRIJAVLJEN <> 'S'
     and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID
     and PRIJAVA.OBRAT_ID = 111001
     and PREMESTITEV.DAT_KON > :D_Od
     and PREMESTITEV.DAT_ZAC < :D_Do+1
group by GOST.TIP_GOST,
		 PREMESTITEV.STORITEV_ID, STORITEV.NAZIV, PREMESTITEV.CENA_SIT

----

select   GOST.TIP_GOST,
		 PREMESTITEV.STORITEV_ID, STORITEV.NAZIV, PREMESTITEV.CENA_SIT,
         count(distinct PRIJAVA.PRIJAVA_ID) GOSTOV,
         sum(least(:D_Do+1,PRIJAVA.DAT_ODH)-
          greatest(:D_Od,trunc(PRIJAVA.DAT_PRI))) as Nocitev,
         sum(least(:D_Do+1,PREMESTITEV.DAT_KON)-
          greatest(:D_Od,trunc(PREMESTITEV.DAT_ZAC))) as Kol,
		 decode(PREMESTITEV.VALUTA_ID,978,PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT) / nvl(T.TECAJ,1) cena
    from PRIJAVA, PREMESTITEV, STORITEV, GOST,
     (SELECT TECAJ.VALUTA_ID,
             decode(:Tec_prm,1,TECAJ.NAK_TEC_EFE,
     	            2,TECAJ.NAK_TEC_CEK,
     		    3,TECAJ.SRE_TEC,
     		    4,TECAJ.PRO_TEC_EFE,
     		    TECAJ.PRO_TEC_CEK) / TECAJ.EM as Tecaj
      FROM TECAJ, TECAJNICA
      WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND
            TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FROM TECAJNICA
                                    WHERE DAT_VELJ_OD <= :Danes)
     ) T
   where PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+)
     and PRIJAVA.GOST_ID = GOST.GOST_ID(+)
     and PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE
     and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID
     and PREMESTITEV.VRSTA_STORITVE = 4
	 and PRIJAVA.PRIJAVLJEN <> 'S'
     and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID
     and PRIJAVA.OBRAT_ID = 111001
     and PREMESTITEV.DAT_KON > :D_Od
     and PREMESTITEV.DAT_ZAC < :D_Do+1
group by GOST.TIP_GOST,
		 PREMESTITEV.STORITEV_ID, STORITEV.NAZIV, PREMESTITEV.CENA_SIT,
		 decode(PREMESTITEV.VALUTA_ID,978,PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT),T.TECAJ

}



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
  if Key in [' '..#126,'Š','š','Ž','ž','È','è','Æ','æ','Ð','ð','ä','Ä','ö','Ö','ü','Ü'] then begin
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
begin
  with dmListe do
    DatumOd := StrToDate(EditDatumOd.Text);
end;

procedure TfrmKnjigaGostov.EditDatumDoExit(Sender: TObject);
begin
  with dmListe do
    DatumDo := StrToDate(EditDatumDo.Text);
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


  if rbOblika.ItemIndex=0 then
    sqlKnjigaNocitev.AsInteger := Trunc(sqlKnjigaDAT_ODH.AsDateTime) - Trunc(sqlKnjigaDAT_PRI.AsDateTime)
  else begin
    if Trunc(sqlKnjigaDAT_PRI.AsDateTime) > dmListe.DatumOd then
      OdD := Trunc(sqlKnjigaDAT_PRI.AsDateTime)
    else
      OdD := dmListe.DatumOd;

    if Trunc(sqlKnjigaDAT_ODH.AsDateTime) < dmListe.DatumDo+1 then
      DoD := Trunc(sqlKnjigaDAT_ODH.AsDateTime)
    else
      DoD := dmListe.DatumDo+1;

    sqlKnjigaNocitev.AsInteger := Trunc(DoD) - Trunc(OdD);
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
                     'gost.naziv,gost.ime,gost.priimek,gost.tip_gost,gost.nas_ulica,gost.nas_kraj, '+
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
                     'prijava.obrat_id='+IntToStr(TekociObrat)+' and ' +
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
                     'prijava.dat_pri<'+FormatSQLDate(DatumDo+1) +
              ' union all '+
              'select 0 P_O, prijava.obrat_id,prijava.prijava_id,prijava.zapored_dt_id,prijava.dat_pri,prijava.dat_odh, '+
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
                     'prijava.prijavljen='+#39+'N'+#39 + ' and ' +
//                     'gost.tip_gost='+#39+'T'+#39 + ' and ' +
                     'prijava.obrat_id='+IntToStr(TekociObrat)+' and ' +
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
                           rpad('Hotel "FDRIATIC"',30)+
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
                           rpad('Hotel "FDRIATIC"',30)+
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
  if sqlTTTIP_GOST.AsString = 'T' then
    sqlTTVrsta.AsString := PrevedenTekst('Tuji gosti')
  else
    sqlTTVrsta.AsString := PrevedenTekst('Domaèi gosti');

  sqlTTZnesek.AsFloat := sqlTTKOL.AsInteger * sqlTTCENA.AsFloat;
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

End.
