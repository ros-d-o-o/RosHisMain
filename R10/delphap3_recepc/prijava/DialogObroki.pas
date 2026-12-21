unit DialogObroki;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Mask, DBCtrls, ExtCtrls, ComCtrls, Buttons, Grids, 
  Wwdbigrd, Wwdbgrid, Db, Wwdatsrc, wwdbedit, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDlgObroki = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    PRIJAVA_ID: TDBEdit;
    ScrollBox1: TScrollBox;
    Panel2: TPanel;
    Panel3: TPanel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    podatki1: TEdit;
    podatki2: TEdit;
    podatki3: TEdit;
    podatki4: TEdit;
    podatki5: TEdit;
    Panel4: TPanel;
    Label2: TLabel;
    GOST_ID: TDBEdit;
    pnlButtons: TPanel;
    StatusBar: TStatusBar;
    p1z: TEdit;
    p1k: TEdit;
    p1v: TEdit;
    VHotelu: TPanel;
    Label42: TLabel;
    stsobe: TEdit;
    nazivbivanja: TEdit;
    Label14: TLabel;
    Edit1: TEdit;
    Label15: TLabel;
    Edit2: TEdit;
    mreza: TwwDBGrid;
    btnN_G: TBitBtn;
    btnN_S: TBitBtn;
    btnExit: TBitBtn;
    sqlObroki: TFDQuery;
    dsObroki: TwwDataSource;
    sqlObrokiDATUM: TDateTimeField;
    sqlObrokiKOLICINA_Z: TFloatField;
    sqlObrokiKOLICINA_K: TFloatField;
    sqlObrokiKOLICINA_V: TFloatField;
    Label16: TLabel;
    cbObroki: TComboBox;
    sqlObrokiDIETA: TStringField;
    sqlObrokiFLAMBE: TStringField;
    cbDieta: TCheckBox;
    cbFlambe: TCheckBox;
    sqlObrokiSTORITEV_ID_Z: TFloatField;
    sqlObrokiSTORITEV_ID_K: TFloatField;
    sqlObrokiSTORITEV_ID_V: TFloatField;
    sqlPrijave_v_skupini: TFDQuery;
    sqlPrijave_v_skupiniPRIJAVA_ID: TFloatField;
    sqlPrijave_v_skupiniDAT_PRI: TDateTimeField;
    sqlPrijave_v_skupiniDAT_ODH: TDateTimeField;
    sqlStor_obr: TFDQuery;
    dsStor_obr: TwwDataSource;
    wwDBGrid1: TwwDBGrid;
    sqlStor_obrSTORITEV_ID: TFloatField;
    sqlStor_obrNAZIV: TStringField;
    sqlStor_obrDAT_ZAC: TDateTimeField;
    sqlStor_obrKOLICINA: TFloatField;
    sqlStor_obrCENA_SIT: TFloatField;
    sqlStor_obrCENA_VLT: TFloatField;
    sqlStor_obrVALUTA_ID: TFloatField;
    sqlStor_obrOZNAKA: TStringField;
    sqlStor_obrOSEBA_ID: TFloatField;
    sqlStor_obrCena: TFloatField;
    sqlStor_obrZnesek: TFloatField;
    sqlStor_obrOseba: TStringField;
    sqlStor_obrPlacilo: TStringField;
    sqlStor_obrDAT_PLACILO: TDateTimeField;
    sqlStor_obrRACUN_ID_PLACILO: TFloatField;
    sqlStor_obrRACUN_ZAP_PLACILO: TFloatField;
    sqlStor_obrOBRACUN: TStringField;
    sqlStor_obrOBLIKA: TStringField;
    sqlObrokiDIETA_ID: TFloatField;
    sqlStor_obrRECEPTOR_ID: TFloatField;
    sqlStor_obrObrat: TStringField;
    sqlPrijave_v_sobi: TFDQuery;
    sqlPrijave_v_sobiPRIJAVA_ID: TFloatField;
    sqlPrijave_v_sobiDAT_PRI: TDateTimeField;
    sqlPrijave_v_sobiDAT_ODH: TDateTimeField;
    edDieta: TwwDBEdit;
    sqlObrokiNazivDieta: TStringField;
    sqlObrokiOBRAT_ID: TFloatField;
    sqlObrokiPRIJAVA_ID: TFloatField;
    procedure GOST_IDChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExitClick(Sender: TObject);
    procedure btnN_GClick(Sender: TObject);
    procedure btnN_SClick(Sender: TObject);
    procedure sqlObrokiBeforeEdit(DataSet: TDataSet);
    procedure sqlObrokiAfterPost(DataSet: TDataSet);
    procedure cbDietaClick(Sender: TObject);
    procedure cbFlambeClick(Sender: TObject);
    procedure sqlObrokiBeforePost(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure sqlStor_obrCalcFields(DataSet: TDataSet);
    procedure edDietaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure mrezaCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure sqlObrokiAfterEdit(DataSet: TDataSet);
    procedure sqlObrokiCalcFields(DataSet: TDataSet);
    procedure sqlObrokiDIETAChange(Sender: TField);
    procedure mrezaRowChanged(Sender: TObject);
  private
    { Private declarations }
    JezikId:integer;
    ProstorId:integer;
    vrzaj,vrkos,vrvec:integer;
    Z_old,K_old,V_old : integer;
    FF_old,D_old,Did_old : integer;
    DatumObracuna : TDateTime;
    SkupinaID,RezervacID : LongInt;
    Diet_id : Integer;
    procedure OsveziPodatke;
    procedure OsveziStoritveObroki;
    procedure PrikaziPodatke;
    function SifraObrokaOK(Obrok:string; FF : integer; var Sif : integer) : boolean;
    function ObdelajCeloSkupino : boolean;
    function ObdelajCeloSobo : boolean;
    procedure VpisiDieto;
  public
    { Public declarations }
  end;

var
  DlgObroki: TDlgObroki;

implementation

uses
  UnitListeREC, DataStor_Cenik, Globals, DataPremestitve, DataSQL, 
  DataKronologija, AppGlob, Global_params, DataPrijava, UnitKonvertSQL, 
  UnitPrevod;

{$R *.DFM}

function TDlgObroki.ObdelajCeloSkupino : boolean;
var
  Tekst : string;
begin
  Result := false;

  if (SkupinaID <> 0) then begin
    sqlPrijave_v_skupini.Close;
    sqlPrijave_v_skupini.paramByName('Obrat').AsInteger:=TekociObrat;
    sqlPrijave_v_skupini.paramByName('Skup').AsInteger:=SkupinaID;
    sqlPrijave_v_skupini.paramByName('Rez').AsInteger:=RezervacID;
    sqlPrijave_v_skupini.Open;

    if not sqlPrijave_v_skupini.EOF then begin
      sqlPrijave_v_skupini.Next;
      if not sqlPrijave_v_skupini.EOF then begin
        if Prevedi_prm then
          Tekst := 'Gost je èlan grupe! Obrada èitave grupe?'
        else
          Tekst := 'Gost je èlan skupine! Obdelava cele skupine?';

        Result := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes;
        if Result then
          sqlPrijave_v_skupini.First;
      end;
    end;
  end;
end;

function TDlgObroki.ObdelajCeloSobo : boolean;
var
  Tekst : string;
begin
  Result := false;

  sqlPrijave_v_sobi.Close;
  sqlPrijave_v_sobi.paramByName('Obrat').AsInteger:=TekociObrat;
  sqlPrijave_v_sobi.paramByName('Soba').AsInteger:=ProstorId;
  sqlPrijave_v_sobi.Open;

  if not sqlPrijave_v_sobi.EOF then begin
    sqlPrijave_v_sobi.Next;
    if not sqlPrijave_v_sobi.EOF then begin
      if Prevedi_prm then
        Tekst := 'U sobi ime više gostiju! Obrada èitave sobe?'
      else
        Tekst := 'V sobi je veè gostov! Obdelava cele sobe?';

      Result := MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes;
      if Result then
        sqlPrijave_v_sobi.First;
    end;
  end;
end;


procedure TDlgObroki.GOST_IDChange(Sender: TObject);
var Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,spol,Dokum:string;
    drzava:integer;
    {jezikId,valutaId,sobaId,bivanjeId:integer;}
begin
  if (GOST_ID.text<>'') AND
     PodatkiGosta(StrToFloat(GOST_ID.text),Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,drzava,spol,Dokum) then begin
    Podatki1.text:=Naziv;
    Podatki2.text:=Naslov;
    Podatki3.text:=Kraj;
    Podatki4.text:=Rojen;
    Podatki5.text:=Opomba;
  end else begin
    Podatki1.text:='';
    Podatki2.text:='';
    Podatki3.text:='';
    Podatki4.text:='';
    Podatki5.text:='';
  end;
{  if PodatkiPrijave(TekocaPrijava,jezikId,valutaId,sobaId,bivanjeId) then begin
    stsobe.text:=inttostr(sobaId);
    nazivbivanja.text:=nazivstoritve(3,bivanjeId);
    Edit1.Text := dmPrijave.tblPrijaveDAT_PRI.AsString;
    Edit2.Text := dmPrijave.tblPrijaveDAT_ODH.AsString;
  end else begin
    stsobe.text:='';
    nazivbivanja.text:='';
    Edit1.Text := '';
    Edit2.Text := '';
  end; }
end;

procedure TDlgObroki.OsveziStoritveObroki;
var
  Stavek : string;
begin
  Stavek := 'select PREMESTITEV.STORITEV_ID,STORITEV.NAZIV,PREMESTITEV.DAT_ZAC,PREMESTITEV.KOLICINA,'+#13+
                   'PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VALUTA_ID,VALUTA.OZNAKA,'+#13+
                   'decode(PREMESTITEV.NAC_OBR_STORITEV,''0'','''+Hotelski_rac_str+''',''1'','''+Prosti_rac_str+''',''---'') OBRACUN, '+#13+
                   'decode(nvl(PREMESTITEV.OBLIKA_STORITVE,0),0,'''+Stor_kolic_str+''',1,'''+Stor_traja_str+''',''---'') OBLIKA, '+#13+
                   'PREMESTITEV.DAT_PLACILO,PREMESTITEV.RACUN_ID_PLACILO,PREMESTITEV.RACUN_ZAP_PLACILO,'+#13+
                   'PREMESTITEV.OSEBA_ID,PREMESTITEV.RECEPTOR_ID '+#13+
            'from PREMESTITEV, VALUTA, STORITEV '+#13+
            'where PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID'+#13+
             ' and PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+)'+#13+
             ' and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID(+)'+#13+
             ' and PREMESTITEV.PRIJAVA_ID = '+IntToStr(TekocaPrijava)+
             ' and PREMESTITEV.VRSTA_STORITVE = 5 '+
             ' and (PREMESTITEV.STORITEV_ID in (';
  Stavek := Stavek + IntToStr(Storitev_KD_prm)+','+IntToStr(Storitev_KS_prm)+','+
                     IntToStr(Storitev_VD_prm)+','+IntToStr(Storitev_VS_prm)+') ';
  Stavek := Stavek + ' or STORITEV.OBROKI is not null) ';
  Stavek := Stavek + ' order by PREMESTITEV.DAT_ZAC,PREMESTITEV.STORITEV_ID';

  sqlStor_obr.SQL.Clear;
  sqlStor_obr.SQL.add(KonvertSQL.Prevedi_SQL(Stavek));
  sqlStor_obr.open;
end;

procedure TDlgObroki.OsveziPodatke;
begin
  if (Recepcija_prm='LARIX') OR (Recepcija_prm='DELFIN') then begin
    sqlObroki.Close;
    sqlObroki.SQL.Text := 'select DATUM,KOLICINA_Z,KOLICINA_K,KOLICINA_V,'+
                          '       STORITEV_ID_Z,STORITEV_ID_K,STORITEV_ID_V,'+
                          '       DIETA,FLAMBE,DIETA_ID,OBRAT_ID,PRIJAVA_ID '+
                          '  from PRIJAVA_OBROKI '+
                          ' where OBRAT_ID=:Obr and '+
                          '       (REZERVACIJA_ID is null or '+
                          '        REZERVACIJA_ID = 0) and '+
                          '       PRIJAVA_ID=:Prij '+
//                          '       DATUM>=:Datum '+
                          ' order by DATUM ';

    sqlObroki.paramByName('Obr').AsInteger := TekociObrat;
    sqlObroki.paramByName('Prij').AsInteger := TekocaPrijava;
    sqlObroki.Open;
    sqlObroki.Locate('DATUM',Int(DatumObracuna),[]);
  end
  else begin
    sqlObroki.Close;
    sqlObroki.paramByName('Obr').AsInteger := TekociObrat;
    sqlObroki.paramByName('Prij').AsInteger := TekocaPrijava;
    sqlObroki.paramByName('Datum').AsDateTime := Int(DatumObracuna);
    sqlObroki.Open;
  end;

  cbDieta.Checked := sqlObrokiDIETA.AsString ='1';
  cbFlambe.Checked := sqlObrokiFLAMBE.AsString ='1';

  if (Recepcija_prm='PALACE') OR (Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm='DOBRNA') OR (Recepcija_prm='OLIMJE') OR
     ObdelajDiete_prm then begin
    sqlObrokiDIETA.Visible := true;
    if Pos(' ',NazivDiete_prm) <> 0 then
      sqlObrokiDIETA.DisplayLabel := Copy(NazivDiete_prm,1,Pos(' ',NazivDiete_prm))
    else
      sqlObrokiDIETA.DisplayLabel := NazivDiete_prm;
    cbDieta.Caption := NazivDiete_prm;
    cbDieta.Visible := true;
  end
  else begin
    sqlObrokiDIETA.Visible := false;
    cbDieta.Visible := false;
  end;

  if ObdelajFlambe_prm then begin
    sqlObrokiFLAMBE.Visible := true;
    sqlObrokiFLAMBE.DisplayLabel := NazivFlambe_prm;
    cbFlambe.Caption := NazivFlambe_prm;
    cbFlambe.Visible := true;
  end
  else begin
    sqlObrokiFLAMBE.Visible := false;
    cbFlambe.Visible := false;
  end;

  if (Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm='DELFIN') then
    OsveziStoritveObroki;
end;


procedure TDlgObroki.PrikaziPodatke;
var
  sobaId,bivanjeId:integer;

var valutaId,valutaIdTT,tipprostorId,storitevId,Dajatev1Id,Dajatev2Id,
    PopustId,PogodbaId,cenikai,daj1ai,daj2ai:integer;
    cena,cenad1,cenad2,popods,AgP:double;
    Z,K,V : Integer;
    Obroki : string;
begin
  if PodatkiPrijave(TekocaPrijava,jezikId,valutaId,sobaId,bivanjeId) then begin
    stsobe.text:=inttostr(sobaId);
    ProstorId := sobaId;
    nazivbivanja.text:=nazivstoritve(3,bivanjeId);
    Edit1.Text := dmPrijave.tblPrijaveDAT_PRI.AsString;
    Edit2.Text := dmPrijave.tblPrijaveDAT_ODH.AsString;
  end else begin
    stsobe.text:='';
    prostorId := 0;
    nazivbivanja.text:='';
    Edit1.Text := '';
    Edit2.Text := '';
  end;

  p1z.text:='';
  p1k.text:='';
  p1v.text:='';

  if PodatkiBivanjaPrijave(TekocaPrijava,jezikId,valutaId,valutaIdTT,tipprostorId,sobaId,storitevId,Dajatev1Id,Dajatev2Id,PopustId,PogodbaId,cenikai,daj1ai,daj2ai,cena,cenad1,cenad2,popods,AgP,obroki)then begin
    DolociObrokeStoritve(Cenikai, Z,K,V, vrzaj,vrkos,vrvec);
    cbObroki.ItemIndex := dmPremestitve.IndeksOdObrokov(Obroki);
    p1z.text:=copy(Obroki,1,1);
    p1k.text:=copy(Obroki,2,1);
    p1v.text:=copy(Obroki,3,1);
  end;

  SkupinaID := 0;
  RezervacID := 0;
  dmsql.query('select SKUPINA_ID,REZERVACIJA_ID from PRIJAVA where PRIJAVA_ID='+IntToStr(TekocaPrijava),'DBRECEPC');
  if (not dmsql.Prazno) then begin
    SkupinaID := dmsql.sql.fieldbyname('SKUPINA_ID').AsInteger;
    RezervacID := dmsql.sql.fieldbyname('REZERVACIJA_ID').AsInteger;
  end;


  OsveziPodatke;


  activecontrol:=mreza;
end;

procedure TDlgObroki.FormShow(Sender: TObject);
begin
  if (Recepcija_prm='PALACE') OR (Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm='DOBRNA') OR (Recepcija_prm='OLIMJE') OR
     ObdelajFlambe_prm OR ObdelajDiete_prm then
    mreza.Width := 540
  else
    mreza.Width := 403;

  edDieta.Visible := ObdelajDiete_prm AND DieteSifrant_prm;

  if ObdelajDiete_prm AND (not ObdelajFlambe_prm) then begin
    edDieta.Left := edDieta.Left - 114;
    cbDieta.Left := cbDieta.Left - 114;
  end;

  if (Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm='OLIMJE') OR (Recepcija_prm='DELFIN') then begin
    wwDBGrid1.Visible := true;
  end
  else begin
    wwDBGrid1.Visible := false;
    mreza.Height := 272;
  end;

  StatusBar.Panels[0].text:='Obrat: '+TekociNazivObrata;
  StatusBar.Panels[1].text:='Receptor: '+TekociNazivOsebe;

  TekocaValuta:=VodilnaValuta_prm;
  DatumObracuna := DatumZadnjegaObracuna(TekociObrat);

  PrikaziPodatke;

end;

procedure TDlgObroki.btnExitClick(Sender: TObject);
begin
  if sqlObroki.State<>dsBrowse then
    sqlObroki.Post;
  sqlObroki.Close;
  Close;
end;

procedure TDlgObroki.btnN_GClick(Sender: TObject);
var st_gosta : double;
    naziv,naslov,kraj,rojen,opomba:string;
begin
  if sqlObroki.State<>dsBrowse then
    sqlObroki.Post;

  if ListaPrijavljenihGostov(TekociObrat,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin
    dmPrijave.tblPrijave.Close;
    dmPrijave.tblPrijave.Open;

    PrikaziPodatke;
  end;
end;

procedure TDlgObroki.btnN_SClick(Sender: TObject);
var st_gosta : double;
    naziv,naslov,kraj,rojen,opomba:string;
    Soba,Tip:integer;
begin
  if sqlObroki.State<>dsBrowse then
    sqlObroki.Post;

  if ListaZasedenihSob(TekociObrat,0,Soba,Tip) then begin
    if ListaGostovSobe(TekociObrat,Soba,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin
      dmPrijave.tblPrijave.Close;
      dmPrijave.tblPrijave.Open;

      PrikaziPodatke;
    end;
  end;
end;

procedure TDlgObroki.sqlObrokiBeforeEdit(DataSet: TDataSet);
begin
  Z_old := sqlObrokiKOLICINA_Z.AsInteger;
  K_old := sqlObrokiKOLICINA_K.AsInteger;
  V_old := sqlObrokiKOLICINA_V.AsInteger;

  FF_old:= sqlObrokiFLAMBE.AsInteger;
  D_old := sqlObrokiDIETA.AsInteger;
  Did_old := sqlObrokiDIETA_ID.AsInteger;
end;

procedure TDlgObroki.sqlObrokiAfterPost(DataSet: TDataSet);
var
  PrijavaOsn : Integer;
  Z_new,K_new,V_new : integer;
  FF_new,D_new,Did_new : integer;
  koliko:integer;
  JeStorno : boolean;
  cenikai,storitevId:longint;
  CenaZaVnos:Double;
  tekstkronolog:string;
  VpisStoritve,CelaSkupina,CelaSoba : boolean;
  Datum : TDateTime;

  function CenaObrokaIzBivanjaOK(var Cena : Double; var Valuta : Integer) : boolean;
  var
    C_ai,P_id,V_id : LongInt;
    Flambe,FlambeObr : string;
    OK : boolean;
  begin
    Result := false;
    Cena := 0;
    Valuta := 0;

    FlambeObr := sqlObrokiFLAMBE.AsString;

    dmsql.query('select CENIK_AI,POGODBA_ID,VALUTA_ID '+
                'from PREMESTITEV '+
                'where VRSTA_STORITVE = 3 '+
                 ' and STATUS = '+#39+'A'+#39+
                 ' and PRIJAVA_ID = '+IntToStr(TekocaPrijava),'DBRECEPC');

    if (not dmsql.Prazno) then begin
      C_ai := dmsql.sql.fieldbyname('CENIK_AI').AsInteger;
      P_id := dmsql.sql.fieldbyname('POGODBA_ID').AsInteger;
      V_id := dmsql.sql.fieldbyname('VALUTA_ID').AsInteger;


      dmsql.query('select STORITEV.TIP_OBROK,STORITEV.STS_AKT,'+
                         'CENIK_SESTAV_VR.CENA,CENIK_SESTAV_VR.VALUTA_ID '+
                  'from CENIK_SEST,STORITEV,CENIK_SESTAV_VR '+
                  'where CENIK_SEST.CENIK_AI='+IntToStr(C_ai) +
                   ' and CENIK_SEST.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE '+
                   ' and CENIK_SEST.STORITEV_ID=STORITEV.STORITEV_ID '+
                   ' and CENIK_SEST.VRSTA_STORITVE=2 '+
                   ' and CENIK_SEST.SES_CENIK_AI=CENIK_SESTAV_VR.SES_CENIK_AI','DBRECEPC');

      OK := false;

      while (not dmsql.sql.EOF) AND (not OK) do begin

        Flambe := dmsql.sql.FieldByName('STS_AKT').asstring;

        if dmsql.sql.FieldByName('TIP_OBROK').asstring <> 'Z' then begin

          Cena := dmsql.sql.FieldByName('CENA').AsFloat;
          Valuta := dmsql.sql.FieldByName('VALUTA_ID').AsInteger;

          if Valuta = V_id then
            OK := true;
        end;

        dmsql.SQL.next;
      end;

      if Flambe <> FlambeObr then begin
        OK := false;
        Flambe := FlambeObr;
      end;

      if not OK then begin
        dmsql.query('select CENIK_SESTAV_VR.CENA as CENA,CENIK_SESTAV_VR.VALUTA_ID '+
                    'from CENIK_SESTAV_VR,CENIK_SEST '+
                    'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI '+
                     ' and CENIK_SEST.SES_CENIK_AI = (select MAX(CENIK_SEST.SES_CENIK_AI) '+
		                                     'from CENIK_SEST,CENIK,STORITEV '+
		                                     'where CENIK_SEST.VRSTA_STORITVE=2 '+
                                                      ' and CENIK_SEST.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE '+
  						      ' and CENIK_SEST.STORITEV_ID=STORITEV.STORITEV_ID '+
  						      ' and STORITEV.TIP_OBROK<>'+#39+'Z'+#39+
						      ' and STORITEV.STS_AKT='+#39+Flambe+#39+
                                                      ' and CENIK.OBRAT_ID = '+IntToStr(TekociObrat) +
                                                      ' and CENIK.POGODBA_ID = '+IntToStr(P_id) +
                                                      ' and CENIK.DAT_VELJ_OD <= '+FormatSQLDate(Datum)+
                                                      ' and CENIK.CENIK_AI = CENIK_SEST.CENIK_AI)','DBRECEPC');


        OK := false;

        while (not dmsql.sql.EOF) AND (not OK) do begin

          Cena := dmsql.sql.FieldByName('CENA').AsFloat;
          Valuta := dmsql.sql.FieldByName('VALUTA_ID').AsInteger;

          if Valuta = V_id then
            OK := true;

          dmsql.SQL.next;
        end;
      end;

      if not OK then begin
        dmsql.query('select CENIK_SESTAV_VR.CENA as CENA,CENIK_SESTAV_VR.VALUTA_ID '+
                    'from CENIK_SESTAV_VR,CENIK_SEST '+
                    'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI '+
                     ' and CENIK_SEST.SES_CENIK_AI = (select MAX(CENIK_SEST.SES_CENIK_AI) '+
		                                     'from CENIK_SEST,CENIK,STORITEV '+
		                                     'where CENIK_SEST.VRSTA_STORITVE=2 '+
                                                      ' and CENIK_SEST.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE '+
  						      ' and CENIK_SEST.STORITEV_ID=STORITEV.STORITEV_ID '+
  						      ' and STORITEV.TIP_OBROK<>'+#39+'Z'+#39+
						      ' and STORITEV.STS_AKT='+#39+Flambe+#39+
                                                      ' and CENIK.OBRAT_ID = '+IntToStr(TekociObrat) +
                                                      ' and CENIK.POGODBA_ID = '+IntToStr(IND_CENIK) +
                                                      ' and CENIK.DAT_VELJ_OD <= '+FormatSQLDate(Datum)+
                                                      ' and CENIK.CENIK_AI = CENIK_SEST.CENIK_AI)','DBRECEPC');


        OK := false;

        while (not dmsql.sql.EOF) AND (not OK) do begin

          Cena := dmsql.sql.FieldByName('CENA').AsFloat;
          Valuta := dmsql.sql.FieldByName('VALUTA_ID').AsInteger;

          if Valuta = V_id then
            OK := true;

          dmsql.SQL.next;
        end;
      end;

    end;
    Result := OK;
  end;

  procedure PomocZapisa;
  var C : Double;
      V, SM : Integer;
  begin
    if JeStorno then
      Koliko := (-1)*ABS(Koliko);

    if VpisStoritve then begin
      TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);

      CenaZaVnos:=cenastoritvenadan(IND_CENIK,TekociObrat,5,storitevId,TekocaValuta,date,cenikai);

      if CenaZaVnos = 0 then begin
        if CenaObrokaIzBivanjaOK(C,V) then begin
          CenaZaVnos := C;
          TekocaValuta := V;
        end
        else begin
          CenaZaVnos := 0;
          TekocaValuta := VodilnaValuta_prm;
        end;
      end;

     { if JeStorno then
        Koliko := (-1)*Koliko; }
        {CenaZaVnos:=(-1)*CenaZaVnos;}

      PostaviStrMestoStoritve(TekociObrat,5,storitevId, SM);
      if SM=0 then
        SM := TekociObrat;


      DmPremestitve.ZapisiVPremestitve(-1,0,0,0,JezikID,IND_CENIK,5,storitevId,CenikAi,CenaZaVnos,
                                       Koliko,0,'N', {Datum,Datum,}
                                       sqlObrokiDATUM.AsDateTime { Now},Now,0,0,0,0,0,0,TekocaValuta,'','D', 0, SM,0,0,0, 0,0,0);

      dmKronologija.VpisiKronologijo(tekociobrat,tekocaoseba,now,
                        tekstkronolog+' -P:'+IntToStr(TekocaPrijava)+
                        ' -'+Podatki1.Text+' -Kol:'+IntToStr(koliko)+
                        ' -S:'+IntToStr(storitevId));
    end
    else
      dmKronologija.VpisiKronologijo(tekociobrat,tekocaoseba,now,
                        tekstkronolog+' -P:'+IntToStr(TekocaPrijava)+
                        ' -'+Podatki1.Text+' -Kol:'+IntToStr(koliko));
  end;

  procedure OdbelajZapisovanje;
  begin
    if CelaSkupina then begin

      sqlPrijave_v_skupini.First;
      while not sqlPrijave_v_skupini.EOF do begin

        TekocaPrijava := sqlPrijave_v_skupiniPRIJAVA_ID.AsInteger;

        PomocZapisa;

        sqlPrijave_v_skupini.Next;
      end;

      TekocaPrijava := PrijavaOsn;
    end

    else if CelaSoba then begin

      sqlPrijave_v_sobi.First;
      while not sqlPrijave_v_sobi.EOF do begin

        TekocaPrijava := sqlPrijave_v_sobiPRIJAVA_ID.AsInteger;

        PomocZapisa;

        sqlPrijave_v_sobi.Next;
      end;

      TekocaPrijava := PrijavaOsn;
    end

    else
      PomocZapisa;

  end;

  procedure SpremeniObrokeSkupini;
  var
    KolZ,KolK,KolV : Integer;
    Sif_Z,Sif_K,Sif_V : integer;
    Stavek : string;
  begin
    KolZ := Z_new - Z_old;
    KolK := K_new - K_old;
    KolV := V_new - V_old;

    Stavek := 'update PRIJAVA_OBROKI set KOLICINA_Z=KOLICINA_Z+'+IntToStr(KolZ)+
                                      ', KOLICINA_K=KOLICINA_K+'+IntToStr(KolK)+
                                      ', KOLICINA_V=KOLICINA_V+'+IntToStr(KolV);

    if FF_old <> FF_new then begin
      Sif_Z := sqlObrokiSTORITEV_ID_Z.AsInteger;
      Sif_K := sqlObrokiSTORITEV_ID_K.AsInteger;
      Sif_V := sqlObrokiSTORITEV_ID_V.AsInteger;

      Stavek := Stavek + ', FLAMBE='+#39+IntToStr(FF_new)+#39+
                         ', STORITEV_ID_Z='+IntToStr(Sif_Z)+
                         ', STORITEV_ID_K='+IntToStr(Sif_K)+
                         ', STORITEV_ID_V='+IntToStr(Sif_V);
    end;

    if D_old<>D_new then
      Stavek := Stavek + ', DIETA='+#39+IntToStr(D_new)+#39;

    if Did_old<>Did_new then
      Stavek := Stavek + ', DIETA_ID='+IntToStr(Did_new);


    sqlPrijave_v_skupini.First;
    while not sqlPrijave_v_skupini.EOF do begin

      if sqlPrijave_v_skupiniPRIJAVA_ID.AsInteger <> PrijavaOsn then begin

        dmSql.Exec(Stavek + ' WHERE OBRAT_ID='+inttostr(Tekociobrat)+
                            ' AND DATUM='+FormatSQLDate(Int(sqlObrokiDATUM.AsDateTime))+
                            ' AND PRIJAVA_ID='+IntToStr(sqlPrijave_v_skupiniPRIJAVA_ID.AsInteger), 'DBRECEPC')
      end;

      sqlPrijave_v_skupini.Next;
    end;
  end;

  procedure SpremeniObrokeSobi;
  var
    KolZ,KolK,KolV : Integer;
    Sif_Z,Sif_K,Sif_V : integer;
    Stavek : string;
  begin
    KolZ := Z_new - Z_old;
    KolK := K_new - K_old;
    KolV := V_new - V_old;

    Stavek := 'update PRIJAVA_OBROKI set KOLICINA_Z=KOLICINA_Z+'+IntToStr(KolZ)+
                                      ', KOLICINA_K=KOLICINA_K+'+IntToStr(KolK)+
                                      ', KOLICINA_V=KOLICINA_V+'+IntToStr(KolV);

    if FF_old <> FF_new then begin
      Sif_Z := sqlObrokiSTORITEV_ID_Z.AsInteger;
      Sif_K := sqlObrokiSTORITEV_ID_K.AsInteger;
      Sif_V := sqlObrokiSTORITEV_ID_V.AsInteger;

      Stavek := Stavek + ', FLAMBE='+#39+IntToStr(FF_new)+#39+
                         ', STORITEV_ID_Z='+IntToStr(Sif_Z)+
                         ', STORITEV_ID_K='+IntToStr(Sif_K)+
                         ', STORITEV_ID_V='+IntToStr(Sif_V);
    end;

    if D_old<>D_new then
      Stavek := Stavek + ', DIETA='+#39+IntToStr(D_new)+#39;

    if Did_old<>Did_new then
      Stavek := Stavek + ', DIETA_ID='+IntToStr(Did_new);


    sqlPrijave_v_sobi.First;
    while not sqlPrijave_v_sobi.EOF do begin

      if sqlPrijave_v_sobiPRIJAVA_ID.AsInteger <> PrijavaOsn then begin

        dmSql.Exec(Stavek + ' WHERE OBRAT_ID='+inttostr(Tekociobrat)+
                            ' AND DATUM='+FormatSQLDate(Int(sqlObrokiDATUM.AsDateTime))+
                            ' AND PRIJAVA_ID='+IntToStr(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger), 'DBRECEPC')
      end;

      sqlPrijave_v_sobi.Next;
    end;
  end;

var
  Tekst : string;
begin
  Z_new := sqlObrokiKOLICINA_Z.AsInteger;
  K_new := sqlObrokiKOLICINA_K.AsInteger;
  V_new := sqlObrokiKOLICINA_V.AsInteger;

  FF_new:= sqlObrokiFLAMBE.AsInteger;
  D_new := sqlObrokiDIETA.AsInteger;
  Did_new := sqlObrokiDIETA_ID.AsInteger;


  Datum := sqlObrokiDATUM.AsDateTime + Time;
  JeStorno := false;

  if (K_new=K_old) AND (V_new=V_old) AND (Storitev_ZD_prm=0) AND (Storitev_ZS_prm=0) then begin
    if (Z_new<>Z_old) OR (FF_old<>FF_new) OR (D_old<>D_new) OR (Did_old<>Did_new) then begin
      PrijavaOsn := TekocaPrijava;
      if ObdelajCeloSkupino then
        SpremeniObrokeSkupini
      else if ObdelajCeloSobo then
        SpremeniObrokeSobi;
    end;
  end;


  if ( (Storitev_ZD_prm<>0) AND (Storitev_ZS_prm<>0) AND (Z_new<>Z_old) ) OR
     (K_new<>K_old) OR
     (V_new<>V_old) then begin

    if (Recepcija_prm='CATEZ') AND
       ( (K_new+V_new=K_old+V_old) OR
         (K_new<K_old) OR (V_new<V_old) ) then begin
      VpisStoritve :=false;
    end
    else begin
      if Prevedi_prm then
        Tekst := 'DODAM PROMJENU OBROKA DODATNIM USLUGAMA ?'
      else
        Tekst := 'BELEŽIM SPREMEMBO KOLIÈINE OBROKOV K DODATNIM STORITVAM ?';

      if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrNo then begin
        VpisStoritve :=false;
      end
      else
        VpisStoritve :=true;
    end;

    PrijavaOsn := TekocaPrijava;
    CelaSkupina := ObdelajCeloSkupino;
    if not CelaSkupina then
      CelaSoba := ObdelajCeloSobo
    else
      CelaSoba := false;

    if CelaSkupina then
      SpremeniObrokeSkupini
    else if CelaSoba then
      SpremeniObrokeSobi;


    if (Storitev_ZD_prm<>0) AND (Storitev_ZS_prm<>0) AND (Z_old < Z_new) then begin
{       'DOKNJIŽIMO POTREBNE ZAJTRKE'         }
      JeStorno := false;
      storitevId := Storitev_ZD_prm;
      koliko := Z_new - Z_old;
      tekstkronolog:='VPIS DODATNIH ZAJTRKOV ';
      OdbelajZapisovanje;
    end;
    if (Storitev_ZD_prm<>0) AND (Storitev_ZS_prm<>0) AND (Z_old > Z_new) then begin
{       'STORNIRAMO POTREBNE ZAJTRKE'         }
      JeStorno := true;
      storitevId := Storitev_ZS_prm;
      koliko := Z_old - Z_new;
      tekstkronolog:='VPIS STORNO ZAJTRKOV ';
      OdbelajZapisovanje;
    end;
    if K_old < K_new then begin
{       'DOKNJIŽIMO POTREBNA KOSILA'         }
      JeStorno := false;
      storitevId := Storitev_KD_prm;
      koliko := K_new - K_old;
      tekstkronolog:='VPIS DODATNIH KOSIL ';
      OdbelajZapisovanje;
    end;
    if K_old > K_new then begin
{       'STORNIRAMO POTREBNA KOSILA'         }
      JeStorno := true;
      storitevId := Storitev_KS_prm;
      koliko := K_old - K_new;
      tekstkronolog:='VPIS STORNO KOSIL ';
      OdbelajZapisovanje;
    end;
    if V_old < V_new then begin
{       'DOKNJIŽIMO POTREBNE VEÈERJE'         }
      JeStorno := false;
      storitevId := Storitev_VD_prm;
      koliko := V_new - V_old;
      tekstkronolog:='VPIS DODATNIH VEÈERIJ ';
      OdbelajZapisovanje;
    end;
    if V_old > V_new then begin
{       'STORNIRAMO POTREBNE VEÈERJE'         }
      JeStorno := true;
      storitevId := Storitev_VS_prm;
      koliko := V_old - V_new;
      tekstkronolog:='VPIS STORNO VEÈERIJ ';
      OdbelajZapisovanje;
    end;
  end;

  if (Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm='DELFIN') then
    OsveziStoritveObroki;
end;

procedure TDlgObroki.VpisiDieto;
var
  Vred,sifra : Integer;
  Tekst, naziv : string;
begin
  Vred :=  Ord(cbDieta.Checked);
  if not cbDieta.Checked then
    Diet_id := 0;

  if DieteSifrant_prm AND cbDieta.Checked AND (Diet_id = 0) then begin
    if ListaDiet(sifra,naziv) then
      Diet_id := sifra
    else
      Exit;
  end;


  if Prevedi_prm then
    Tekst := 'Potvrdi promjenu za èitav period!'
  else
    Tekst := 'Potrdi spremembo za celo obdobje!';

  if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

    if ObdelajCeloSkupino then begin
      while not sqlPrijave_v_skupini.EOF do begin

        dmSql.Exec('update PRIJAVA_OBROKI set DIETA='+#39+IntToStr(Vred)+#39+
                                           ', DIETA_ID='+IntToStr(Diet_id)+
                   ' WHERE OBRAT_ID='+inttostr(Tekociobrat)+
                     ' AND DATUM>='+FormatSQLDate(Int(DatumObracuna))+
                     ' AND PRIJAVA_ID='+IntToStr(sqlPrijave_v_skupiniPRIJAVA_ID.AsInteger), 'DBRECEPC');

        sqlPrijave_v_skupini.Next;
      end;
    end

    else if ObdelajCeloSobo then begin
      while not sqlPrijave_v_sobi.EOF do begin

        dmSql.Exec('update PRIJAVA_OBROKI set DIETA='+#39+IntToStr(Vred)+#39+
                                           ', DIETA_ID='+IntToStr(Diet_id)+
                   ' WHERE OBRAT_ID='+inttostr(Tekociobrat)+
                     ' AND DATUM>='+FormatSQLDate(Int(DatumObracuna))+
                     ' AND PRIJAVA_ID='+IntToStr(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger), 'DBRECEPC');

        sqlPrijave_v_sobi.Next;
      end;
    end

    else
      dmSql.Exec('update PRIJAVA_OBROKI set DIETA='+#39+IntToStr(Vred)+#39+
                                           ', DIETA_ID='+IntToStr(Diet_id)+
                 ' WHERE OBRAT_ID='+inttostr(Tekociobrat)+
                   ' AND DATUM>='+FormatSQLDate(Int(DatumObracuna))+
                   ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava), 'DBRECEPC');

    OsveziPodatke;
  end
  else begin
    sqlObroki.Edit;
    sqlObrokiDIETA_ID.AsInteger := Diet_id;
    sqlObrokiDIETA.AsInteger := Vred;
    sqlObroki.Post;
  end;
end;

procedure TDlgObroki.cbDietaClick(Sender: TObject);
begin
  if activecontrol<>cbDieta then Exit;

  VpisiDieto;
end;

function TDlgObroki.SifraObrokaOK(Obrok:string; FF : integer; var Sif : integer) : boolean;
begin
  Result := false;

  dmSQL.Query('select STORITEV_ID from STORITEV '+
              ' where VRSTA_STORITVE=2 '+
                ' and TIP_OBROK='+#39+Obrok+#39+
                ' and STS_AKT='+#39+IntToStr(FF)+#39,'dbRecepc');

  if not dmSQL.Prazno then begin
    Sif := dmSQL.SQL.FieldByName('STORITEV_ID').AsInteger;
    Result := true;
  end;
end;

procedure TDlgObroki.cbFlambeClick(Sender: TObject);
var
  Vred : Integer;
  Sif, Sif_Z,Sif_K,Sif_V : integer;
  OK : boolean;
  Tekst : string;
begin
  if activecontrol<>cbFlambe then Exit;

  if Prevedi_prm then
    Tekst := 'Potvrdi promjenu za èitav period!'
  else
    Tekst := 'Potrdi spremembo za celo obdobje!';

  if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
    Vred :=  Ord(cbFlambe.Checked);

    OK := true;
    if OK AND SifraObrokaOK('Z',Vred, Sif) then
      Sif_Z := Sif
    else
      OK := false;

    if OK AND SifraObrokaOK('K',Vred, Sif) then
      Sif_K := Sif
    else
      OK := false;

    if OK AND SifraObrokaOK('V',Vred, Sif) then
      Sif_V := Sif
    else
      OK := false;

    if ObdelajCeloSkupino then begin
      while not sqlPrijave_v_skupini.EOF do begin

        if OK then
          dmSql.Exec('update PRIJAVA_OBROKI set FLAMBE='+#39+IntToStr(Vred)+#39+
                                             ', STORITEV_ID_Z='+IntToStr(Sif_Z)+
                                             ', STORITEV_ID_K='+IntToStr(Sif_K)+
                                             ', STORITEV_ID_V='+IntToStr(Sif_V)+
                     ' WHERE OBRAT_ID='+inttostr(Tekociobrat)+
                       ' AND DATUM>='+FormatSQLDate(Int(DatumObracuna))+
                       ' AND PRIJAVA_ID='+IntToStr(sqlPrijave_v_skupiniPRIJAVA_ID.AsInteger), 'DBRECEPC')
        else
          dmSql.Exec('update PRIJAVA_OBROKI set FLAMBE='+#39+IntToStr(Vred)+#39+
                     ' WHERE OBRAT_ID='+inttostr(Tekociobrat)+
                       ' AND DATUM>='+FormatSQLDate(Int(DatumObracuna))+
                       ' AND PRIJAVA_ID='+IntToStr(sqlPrijave_v_skupiniPRIJAVA_ID.AsInteger), 'DBRECEPC');

        sqlPrijave_v_skupini.Next;
      end;
    end

    else if ObdelajCeloSobo then begin
      while not sqlPrijave_v_sobi.EOF do begin

        if OK then
          dmSql.Exec('update PRIJAVA_OBROKI set FLAMBE='+#39+IntToStr(Vred)+#39+
                                             ', STORITEV_ID_Z='+IntToStr(Sif_Z)+
                                             ', STORITEV_ID_K='+IntToStr(Sif_K)+
                                             ', STORITEV_ID_V='+IntToStr(Sif_V)+
                     ' WHERE OBRAT_ID='+inttostr(Tekociobrat)+
                       ' AND DATUM>='+FormatSQLDate(Int(DatumObracuna))+
                       ' AND PRIJAVA_ID='+IntToStr(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger), 'DBRECEPC')
        else
          dmSql.Exec('update PRIJAVA_OBROKI set FLAMBE='+#39+IntToStr(Vred)+#39+
                     ' WHERE OBRAT_ID='+inttostr(Tekociobrat)+
                       ' AND DATUM>='+FormatSQLDate(Int(DatumObracuna))+
                       ' AND PRIJAVA_ID='+IntToStr(sqlPrijave_v_sobiPRIJAVA_ID.AsInteger), 'DBRECEPC');

        sqlPrijave_v_sobi.Next;
      end;
    end

    else begin
      if OK then
        dmSql.Exec('update PRIJAVA_OBROKI set FLAMBE='+#39+IntToStr(Vred)+#39+
                                           ', STORITEV_ID_Z='+IntToStr(Sif_Z)+
                                           ', STORITEV_ID_K='+IntToStr(Sif_K)+
                                           ', STORITEV_ID_V='+IntToStr(Sif_V)+
                   ' WHERE OBRAT_ID='+inttostr(Tekociobrat)+
                     ' AND DATUM>='+FormatSQLDate(Int(DatumObracuna))+
                     ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava), 'DBRECEPC')
      else
        dmSql.Exec('update PRIJAVA_OBROKI set FLAMBE='+#39+IntToStr(Vred)+#39+
                   ' WHERE OBRAT_ID='+inttostr(Tekociobrat)+
                     ' AND DATUM>='+FormatSQLDate(Int(DatumObracuna))+
                     ' AND PRIJAVA_ID='+IntToStr(TekocaPrijava), 'DBRECEPC');
    end;


    OsveziPodatke;
  end;
end;

procedure TDlgObroki.sqlObrokiBeforePost(DataSet: TDataSet);
var
  Flambe,FlambeObr : integer;
  Sif, Sif_Z,Sif_K,Sif_V : integer;
  OK : boolean;
begin
  if sqlObrokiDIETA.AsInteger=0 then
    sqlObrokiDIETA_ID.AsInteger := 0;

  dmSQL.Query('select STS_AKT from STORITEV where VRSTA_STORITVE=2 '+
                ' and STORITEV_ID='+IntToStr(sqlObrokiSTORITEV_ID_Z.AsInteger),'dbRecepc');

  if not dmSQL.Prazno then begin
    Flambe := dmSQL.SQL.FieldByName('STS_AKT').AsInteger;

    FlambeObr := sqlObrokiFLAMBE.AsInteger;

    if Flambe <> FlambeObr then begin
      OK := true;
      if OK AND SifraObrokaOK('Z',FlambeObr, Sif) then
        Sif_Z := Sif
      else
        OK := false;

      if OK AND SifraObrokaOK('K',FlambeObr, Sif) then
        Sif_K := Sif
      else
        OK := false;

      if OK AND SifraObrokaOK('V',FlambeObr, Sif) then
        Sif_V := Sif
      else
        OK := false;

      if OK then begin
        sqlObrokiSTORITEV_ID_Z.AsInteger := Sif_Z;
        sqlObrokiSTORITEV_ID_K.AsInteger := Sif_K;
        sqlObrokiSTORITEV_ID_V.AsInteger := Sif_V;
      end;
    end;

  end;
end;

procedure TDlgObroki.FormCreate(Sender: TObject);
begin
  if Prevedi_prm then begin
    cbObroki.Items.Strings[2] := 'HB - R';
  end;
end;

function NazivOsebja(Sifra : LongInt) : string;
begin
  Result := '';
  try
    dmSQL.Query('select NAZIV from OSEBJE where OSEBA_ID='+IntToStr(Sifra), 'dbRecepc');
    if not dmSQL.Prazno then
      Result := dmSQL.SQL.FieldByName('NAZIV').AsString;
  except
  end;
end;

procedure TDlgObroki.sqlStor_obrCalcFields(DataSet: TDataSet);
begin
  sqlStor_obr['Oseba'] := NazivOsebja(sqlStor_obrRECEPTOR_ID.AsInteger);
  sqlStor_obr['Obrat'] := NazivSTR_MEST(sqlStor_obrOSEBA_ID.AsInteger);

  if sqlStor_obrRACUN_ID_PLACILO.AsInteger<>0 then begin
    sqlStor_obr['Placilo'] := IntToStr(sqlStor_obrRACUN_ID_PLACILO.AsInteger) + '/' +
                              IntToStr(sqlStor_obrRACUN_ZAP_PLACILO.AsInteger) + '   ' +
                              DateToStr(sqlStor_obrDAT_PLACILO.AsDateTime);
  end;

  if sqlStor_obrVALUTA_ID.AsInteger = VodilnaValuta_prm then
    sqlStor_obr['Cena'] := sqlStor_obrCENA_SIT.AsFloat
  else
    sqlStor_obr['Cena'] := sqlStor_obrCENA_VLT.AsFloat;

  sqlStor_obrZnesek.AsFloat := sqlStor_obrKolicina.AsFloat * sqlStor_obrCena.AsFloat;
end;

procedure TDlgObroki.edDietaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifra:integer;
    naziv:string;
begin
  case key of
    VK_F2 : if DieteSifrant_prm then begin
              Key:=0;
              if ListaDiet(sifra,naziv) then begin
                Diet_id := sifra;
                cbDieta.Checked := true;
                VpisiDieto;
              end;
            end;
  end;
end;

procedure TDlgObroki.mrezaCalcCellColors(Sender: TObject; Field: TField;
  State: TGridDrawState; Highlight: Boolean; AFont: TFont; ABrush: TBrush);
begin
  if sqlObrokiDATUM.AsDateTime < Int(DatumObracuna) then
    AFont.Color := clGrayText;
end;

procedure TDlgObroki.sqlObrokiAfterEdit(DataSet: TDataSet);
begin
  if (sqlObrokiDATUM.AsDateTime < Int(DatumObracuna)) AND (Recepcija_prm<>'DELFIN') then
    sqlObroki.Cancel;
end;

procedure TDlgObroki.sqlObrokiCalcFields(DataSet: TDataSet);
begin
  if DieteSifrant_prm AND (sqlObrokiDIETA.AsString ='1') then
    sqlObrokiNazivDieta.AsString := NazivDiete(sqlObrokiDIETA_ID.AsInteger);
end;

procedure TDlgObroki.sqlObrokiDIETAChange(Sender: TField);
var sifra:integer;
    naziv:string;
begin
  if DieteSifrant_prm AND (sqlObrokiDIETA.AsString ='1') AND (sqlObrokiDIETA_ID.AsInteger=0) then begin
    if ListaDiet(sifra,naziv) then begin
      Diet_id := sifra;
      sqlObrokiDIETA_ID.AsInteger := sifra;
    end;
  end;
end;

procedure TDlgObroki.mrezaRowChanged(Sender: TObject);
begin
  cbDieta.Checked := sqlObrokiDIETA.AsString ='1';
end;

end.
