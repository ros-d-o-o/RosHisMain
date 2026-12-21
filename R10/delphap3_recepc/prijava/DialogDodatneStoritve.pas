unit DialogDodatneStoritve;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Buttons, ComCtrls, Mask, DBCtrls, ExtCtrls, Db, Wwdatsrc, 
  Grids, Wwdbigrd, Wwdbgrid, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TDlgDodatneStoritve = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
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
    StatusBar: TStatusBar;
    pnlButtons: TPanel;
    btnOk: TButton;
    btnCancel: TButton;
    mreza: TwwDBGrid;
    sqlDodStor: TFDQuery;
    dsDodstor: TwwDataSource;
    VHotelu: TPanel;
    Label42: TLabel;
    stsobe: TEdit;
    nazivbivanja: TEdit;
    BitBtn1: TButton;
    Edit1: TEdit;
    Label8: TLabel;
    Label9: TLabel;
    Edit2: TEdit;
    sqlDodStorSTORITEV: TFloatField;
    sqlDodStorNAZIV: TStringField;
    sqlDodStorDATUM: TDateTimeField;
    sqlDodStorVRSTA: TStringField;
    sqlDodStorOBRACUN: TStringField;
    sqlDodStorNAC_OBR: TFloatField;
    sqlDodStorKONEC: TDateTimeField;
    sqlDodStorVR_STOR: TFloatField;
    sqlDodStorPREMESTITEV_ID: TFloatField;
    sqlDodStorNazivStrMesto: TStringField;
    sqlDodStorGastRac: TFloatField;
    sqlDodStorOSEBA_ID: TFloatField;
    sqlDodStorPOGODBA_ID: TFloatField;
    sqlDodStorDAT_PLACILO: TDateTimeField;
    sqlDodStorRACUN_ZAP_PLACILO: TFloatField;
    sqlDodStorPlacilo: TStringField;
    sqlDodStorRACUN_ID_PLACILO: TFloatField;
    BitBtn2: TButton;
    sqlDodStorVRSTA_STORITVE: TFloatField;
    sqlDodStorPRIJAVLJEN: TStringField;
    sqlDodStorCena: TFloatField;
    sqlDodStorZnesek: TFloatField;
    sqlDodStorCENA_SIT: TFloatField;
    sqlDodStorCENA_VLT: TFloatField;
    sqlDodStorVALUTA_ID: TFloatField;
    sqlDodStorOZNAKA: TStringField;
    sqlDodStorKolicina: TFloatField;
    sqlDodStorKOLIKO: TFloatField;
    sqlDodStorOBLIKA: TStringField;
    sqlDodStorSTATUS: TStringField;
    sqlDodStorAktivna: TStringField;
    sqlDodStorOBLIKA_STORITVE: TFloatField;
    sqlDodStorDatumDo: TStringField;
    sqlDodStorOblika_stor: TStringField;
    btnPTT: TButton;
    edGost_id: TEdit;
    edPrijava_id: TEdit;
    sqlDodStorSOBA: TFloatField;
    sqlDodStorOBRAT: TStringField;
    Button1: TButton;
    sqlDodStorIZPIS_DANE: TFloatField;
    sqlDodStorNAZIV_OSEBJE: TStringField;
    sqlDodStorRECEPTOR_ID: TFloatField;
    sqlDodStorCenik: TStringField;
    sqlDodStorCENIK_AI: TFloatField;
    procedure FormActivate(Sender: TObject);
    procedure GOST_IDChange(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure mrezaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure sqlDodStorCalcFields(DataSet: TDataSet);
    procedure mrezaCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure mrezaDblClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure BitBtn2Click(Sender: TObject);
    procedure btnPTTClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
    FIzpisDodatnih:boolean;
    DatumObracuna : TDateTime;
    VrstaDodStor,DodStor_id : Integer;
    Procedure pripraviDodatneStoritve(PrijavaId:integer);
    Procedure pripraviVseStoritve(PrijavaId:integer);
    function StatusObdelaveGostaOK(Prijava : LongInt) : boolean;
    Procedure PrenosStoritve;
  public
    { Public declarations }
    GostID : double;
    DatBiva_od,DatBiva_do : TDateTime;
    property IzpisDodatnih: Boolean Read FIzpisDodatnih Write FIzpisDodatnih;
  end;

var
  DlgDodatneStoritve: TDlgDodatneStoritve;

implementation

uses
  Globals, UnitListeREC, DialogDodajStoritev, DataStor_Cenik, DataKronologija, 
  DataSQL, UnitKonvertSQL, DataPremestitve, FormPrenosNPL, AppGlob, 
  Global_params, FormImpulziDS, FormQR_Obrazec_Morje, UnitPrevod, 
  FormQR_Obrazec_Sava;

{$R *.DFM}

Procedure TDlgDodatneStoritve.pripraviDodatneStoritve(PrijavaId:integer);
begin
  {sqldodstorkonec.visible:=False;}
  sqldodstornac_obr.visible:=False;
  sqldodstorvr_stor.visible:=False;
  sqldodstorpremestitev_id.visible:=False;
  sqldodstorracun_id_placilo.visible:=False;
  sqlDodStorSOBA.visible:=False;
  sqlDodStorOBRAT.visible:=true;

  if sqldodstor.active then sqldodstor.close;
  sqldodstor.SQL.Clear;
  sqldodstor.SQL.add(KonvertSQL.Prevedi_SQL(
                     'select PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID STORITEV, STORITEV.NAZIV NAZIV,'+#13+
                     'PREMESTITEV.PRIJAVLJEN, PREMESTITEV.KOLICINA KOLIKO, '+#13+
                     'PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VALUTA_ID,VALUTA.OZNAKA,'+#13+
	             'PREMESTITEV.DAT_ZAC DATUM, VRSTA_STORITVE.NAZIV VRSTA,'+#13+
	             'cast(decode(PREMESTITEV.NAC_OBR_STORITEV,''0'','''+Hotelski_rac_str+''',''1'','''+Prosti_rac_str+''',''---'') as varchar(14)) OBRACUN, '+#13+
                     'cast(decode(nvl(PREMESTITEV.OBLIKA_STORITVE,0),0,'''+Stor_kolic_str+''',1,'''+Stor_traja_str+''',''---'') as varchar(10)) OBLIKA, '+#13+
                     'PREMESTITEV.NAC_OBR_STORITEV NAC_OBR,PREMESTITEV.OBLIKA_STORITVE,PREMESTITEV.DAT_KON KONEC, '+#13+
                     'PREMESTITEV.VRSTA_STORITVE VR_STOR, PREMESTITEV.PREMESTITEV_ID, '+#13+
                     'PREMESTITEV.OSEBA_ID,PREMESTITEV.RECEPTOR_ID,PREMESTITEV.IZPIS_DANE,PREMESTITEV.POGODBA_ID,PREMESTITEV.STATUS, '+#13+
                     'PREMESTITEV.DAT_PLACILO,PREMESTITEV.RACUN_ID_PLACILO,PREMESTITEV.RACUN_ZAP_PLACILO, '+#13+
                     'decode(PREMESTITEV.VRSTA_STORITVE,3,PREMESTITEV.PROSTOR_ID,null) SOBA, STR_MESTO.NAZIV OBRAT, OSEBJE.NAZIV NAZIV_OSEBJE, PREMESTITEV.CENIK_AI '+#13+
                     'from PREMESTITEV, VALUTA, STR_MESTO, VRSTA_STORITVE, STORITEV, OSEBJE '+#13+
                     'where PREMESTITEV.PRIJAVA_ID='+IntToStr(PrijavaId)+
                     ' and PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID'+#13+
                     ' and PREMESTITEV.OSEBA_ID=STR_MESTO.STR_MESTO_ID(+)'+#13+
//                     ' and PREMESTITEV.OBRAT_ID=STR_MESTO.STR_MESTO_ID'+#13+
	             ' and PREMESTITEV.PRIJAVLJEN=''D'' and PREMESTITEV.VRSTA_STORITVE>4'+#13+
	             ' and PREMESTITEV.VRSTA_STORITVE=VRSTA_STORITVE.VRSTA_STORITVE(+)'+#13+
	             ' and PREMESTITEV.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+)'+#13+
	             ' and PREMESTITEV.STORITEV_ID=STORITEV.STORITEV_ID(+)'+#13+
                     ' and PREMESTITEV.RECEPTOR_ID=OSEBJE.OSEBA_ID(+)'+#13+
                     ' order by PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,PREMESTITEV.PREMESTITEV_ID'));
  sqldodstor.open;
end;

Procedure TDlgDodatneStoritve.pripraviVseStoritve(PrijavaId:integer);
begin
  {sqldodstorkonec.visible:=True;}
  sqldodstornac_obr.visible:=False;
  sqldodstorvr_stor.visible:=False;
  sqldodstorpremestitev_id.visible:=False;
  sqldodstorracun_id_placilo.visible:=False;

  if sqldodstor.active then sqldodstor.close;
  sqldodstor.SQL.Clear;
  sqldodstor.SQL.add(KonvertSQL.Prevedi_SQL(
                     'select PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID STORITEV, STORITEV.NAZIV NAZIV,'+#13+
                     'PREMESTITEV.PRIJAVLJEN, PREMESTITEV.KOLICINA KOLIKO, '+#13+
                     'PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VALUTA_ID,VALUTA.OZNAKA,'+#13+
	             'PREMESTITEV.DAT_ZAC DATUM, VRSTA_STORITVE.NAZIV VRSTA,'+#13+
	             'cast(decode(PREMESTITEV.NAC_OBR_STORITEV,''0'','''+Hotelski_rac_str+''',''1'','''+Prosti_rac_str+''',''---'') as varchar(14)) OBRACUN, '+#13+
                     'cast(decode(nvl(PREMESTITEV.OBLIKA_STORITVE,0),0,'''+Stor_kolic_str+''',1,'''+Stor_traja_str+''',''---'') as varchar(10)) OBLIKA, '+#13+
                     'PREMESTITEV.NAC_OBR_STORITEV NAC_OBR,PREMESTITEV.OBLIKA_STORITVE,PREMESTITEV.DAT_KON KONEC, '+#13+
                     'PREMESTITEV.VRSTA_STORITVE VR_STOR, PREMESTITEV.PREMESTITEV_ID, '+#13+
                     'PREMESTITEV.OSEBA_ID,PREMESTITEV.RECEPTOR_ID,PREMESTITEV.IZPIS_DANE,PREMESTITEV.POGODBA_ID,PREMESTITEV.STATUS, '+#13+
                     'PREMESTITEV.DAT_PLACILO,PREMESTITEV.RACUN_ID_PLACILO,PREMESTITEV.RACUN_ZAP_PLACILO, '+#13+
                     'decode(PREMESTITEV.VRSTA_STORITVE,3,PREMESTITEV.PROSTOR_ID,null) SOBA, STR_MESTO.NAZIV OBRAT, OSEBJE.NAZIV NAZIV_OSEBJE, PREMESTITEV.CENIK_AI '+#13+
                     'from PREMESTITEV, VALUTA, STR_MESTO, VRSTA_STORITVE, STORITEV, OSEBJE '+#13+
                     'where PREMESTITEV.PRIJAVA_ID='+IntToStr(PrijavaId)+
                     ' and PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID'+#13+
                     ' and PREMESTITEV.OSEBA_ID=STR_MESTO.STR_MESTO_ID(+)'+#13+
//                     ' and PREMESTITEV.OBRAT_ID=STR_MESTO.STR_MESTO_ID'+#13+
	             ' and PREMESTITEV.VRSTA_STORITVE=VRSTA_STORITVE.VRSTA_STORITVE(+)'+#13+
	             ' and PREMESTITEV.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+)'+#13+
	             ' and PREMESTITEV.STORITEV_ID=STORITEV.STORITEV_ID(+)'+#13+
                     ' and PREMESTITEV.RECEPTOR_ID=OSEBJE.OSEBA_ID(+)'+#13+
                     ' order by PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,PREMESTITEV.PREMESTITEV_ID'));
  sqldodstor.open;
end;

procedure TDlgDodatneStoritve.FormActivate(Sender: TObject);
begin
 { if IzpisDodatnih then PripraviDodatneStoritve(TekocaPrijava)
                   else PripraviVseStoritve(TekocaPrijava);}
end;

procedure TDlgDodatneStoritve.GOST_IDChange(Sender: TObject);
var Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,spol,Dokum:string;
    drzava:integer;
    jezikId,valutaId,sobaId,bivanjeId:integer;
begin
  if GostID = 0 then Exit;

  if PodatkiGosta(GostID,Naziv,Priimek,Ime,naslov,kraj,rojen,opomba,drzava,spol,Dokum) then begin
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

  if PodatkiPrijave(TekocaPrijava,jezikId,valutaId,sobaId,bivanjeId) then begin
    stsobe.text:=inttostr(sobaId);
    nazivbivanja.text:=nazivstoritve(3,bivanjeId);

    Edit1.Text := DateToStr(DatBiva_od);
    Edit2.Text := DateToStr(DatBiva_do);
  end else begin
    stsobe.text:='';
    nazivbivanja.text:='';
    Edit1.Text := '';
    Edit2.Text := '';
  end;
end;

procedure TDlgDodatneStoritve.btnOkClick(Sender: TObject);
var st_gosta:double;
    naziv,naslov,kraj,rojen,opomba:string;
begin
  if ListaPrijavljenihGostov(TekociObrat,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin
    if PodatkiObdobjeBivanjaPrijave(TekociObrat,TekocaPrijava, GostID,DatBiva_od,DatBiva_do) then begin
      edPrijava_id.Text := IntToStr(TekocaPrijava);
      edGost_id.Text := FloatToStr(GostID);

      if IzpisDodatnih then PripraviDodatneStoritve(TekocaPrijava)
                       else PripraviVseStoritve(TekocaPrijava);

      DatumCenika  := DatumAktualnegaCenika(TekociObrat);
      ActiveControl:=mreza;
    end;
  end;
end;

procedure TDlgDodatneStoritve.BitBtn1Click(Sender: TObject);
var st_gosta:double;
    naziv,naslov,kraj,rojen,opomba:string;
    Soba,Tip:integer;
begin
  if ListaZasedenihSob(TekociObrat,9,Soba,Tip) then begin
    if ListaGostovSobe(TekociObrat,Soba,st_gosta,naziv,naslov,kraj,rojen,opomba,TekocaPrijava) then begin
      if PodatkiObdobjeBivanjaPrijave(TekociObrat,TekocaPrijava, GostID,DatBiva_od,DatBiva_do) then begin
        edPrijava_id.Text := IntToStr(TekocaPrijava);
        edGost_id.Text := FloatToStr(GostID);

        if IzpisDodatnih then PripraviDodatneStoritve(TekocaPrijava)
                         else PripraviVseStoritve(TekocaPrijava);
        DatumCenika  := DatumAktualnegaCenika(TekociObrat);
        ActiveControl:=mreza;
      end;
    end;
  end;
end;

procedure TDlgDodatneStoritve.btnCancelClick(Sender: TObject);
begin
  try
    if frmPrenos.Visible then
      frmPrenos.Close;
  except
  end;

  close;
end;

function TDlgDodatneStoritve.StatusObdelaveGostaOK(Prijava : LongInt) : boolean;
var
  Tekst : string;
begin
  dmSQL.Query('select TIP_KART from KARTPRIJ where PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');
  if not dmSQL.Prazno then
    Result := dmSQL.SQL.FieldByName('TIP_KART').AsString <> 'O'
  else
    Result := true;

  if not Result then begin
    if Prevedi_prm then
      Tekst := 'Podac toga gosta se ovog momenta obraðuju u raèunu!'
    else
      Tekst := 'Podatki tega gosta se trenutno obdelujejo v raèunu!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
  end;
end;

procedure TDlgDodatneStoritve.mrezaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var sifraPogodbe,ceni_ai,VrstaStor,Stor,PremestitevId,Valuta:integer;
    cena:double;
    datum:TdateTime;
    Tekst, novzapis:string;
    OK : boolean;
begin
  if not IzpisDodatnih then begin if key=VK_INSERT then key:=0; exit; end;
  case key of
    VK_INSERT : begin
                  key:=0;
                  if StatusObdelaveGostaOK(TekocaPrijava) then begin
                    sifraPogodbe:=999999;

                    if Recepc_Zdrav_prm = 'Z' then
                      VrstaStor := Zdravstvo
                    else
                      VrstaStor := Dodatne;

                    if IzberiStoritevCenika(VrstaStor,SifraPogodbe,TekociObrat,TekocaValuta,0,DatumCenika,false,
                                            VrstaDodStor,DodStor_id,Valuta,ceni_ai,cena) then begin
                      if TekocaValuta<>Valuta then begin
                        TekocaValuta:=Valuta;
                      end;
                      dlgDodajStoritev.Pogodba:=SifraPogodbe;
                      dlgDodajStoritev.VrstaStoritve:=VrstaDodStor;
                      dlgDodajStoritev.StoritevId:=DodStor_id;
                      dlgDodajStoritev.CenikAi:=ceni_ai;
                      dlgDodajStoritev.cenaZaVnos:=cena;
                      dlgDodajStoritev.nazivgost:=podatki1.text;
                      dlgDodajStoritev.StrMesto := TekociObrat;
                      dlgDodajStoritev.DS_obroki:='';

                      dlgDodajStoritev.Zapisi := true;
                      dlgDodajStoritev.NoviVpis := true;
                      dlgDodajStoritev.Prijavljen := 'D';
                      dlgDodajStoritev.JeFiktivna := false; //VrstaProstora(sqlDodStorOBRAT.AsInteger,sqlDodStorSOBA.AsInteger) <> 0;
                      dlgDodajStoritev.JeAuto := false;
                      dlgDodajStoritev.JeNacObr := false;
                      dlgDodajStoritev.NacObrEnabled := true;

                      dlgDodajStoritev.showmodal;
                      PripraviDodatneStoritve(TekocaPrijava);
                    end;
                  end;
                end;
    VK_RETURN : begin
                  key:=0;
                  if StatusObdelaveGostaOK(TekocaPrijava) then begin
                    {sprememba nacina obracuna}
                    if sqldodstor.fieldbyname('RACUN_ID_PLACILO').asinteger=0 then begin

                      if (sqldodstor.fieldbyname('OBLIKA_STORITVE').asinteger=1) AND
                         (sqldodstor.fieldbyname('DatumDo').AsDateTime>=Date) then begin

                        dlgDodajStoritev.VrstaStoritve:=sqldodstor.fieldbyname('VRSTA_STORITVE').asinteger;
                        dlgDodajStoritev.StoritevId:=sqldodstor.fieldbyname('STORITEV').asinteger;
                        dlgDodajStoritev.cenaZaVnos:=sqldodstor.fieldbyname('CENA').asinteger;
                        TekocaValuta:=sqldodstor.fieldbyname('VALUTA_ID').asinteger;
                        dlgDodajStoritev.kolicina.text:=sqldodstor.fieldbyname('KOLICINA').AsString;
                        dlgDodajStoritev.obracun.ItemIndex:=sqldodstor.fieldbyname('NAC_OBR').asinteger;
                        dlgDodajStoritev.edDatumOd.Text := DateToStr(Int(sqldodstor.fieldbyname('Datum').AsDateTime));
                        dlgDodajStoritev.edDatumDo.Text := sqldodstor.fieldbyname('DatumDo').AsString;
                        dlgDodajStoritev.StrMesto:=sqldodstor.fieldbyname('OSEBA_ID').asinteger;
//                        dlgDodajStoritev.DS_obroki:=cdsStor_prikaz.fieldbyname('OBROKI').asString;

                        PremestitevId:=sqldodstor.fieldbyname('PREMESTITEV_ID').asinteger;
                        TekocaPremestitev := PremestitevId;

                        dlgDodajStoritev.Zapisi := true;
                        dlgDodajStoritev.NoviVpis := false;
                        dlgDodajStoritev.JeAuto := false;
                        dlgDodajStoritev.JeNacObr := false;
                        dlgDodajStoritev.NacObrEnabled := true;
                        dlgDodajStoritev.JeFiktivna := false; //VrstaProstora(ObratId,SobaId) <> 0;
                        dlgDodajStoritev.Prijavljen := 'D';

                        if dlgDodajStoritev.showmodal = mrOK then begin
                          dmKronologija.VpisiKronologijo(Tekociobrat,Tekocaoseba,now,
                               'SPREMEMBA DODATNE STORITVE, -P:'+IntToStr(TekocaPrijava)+
                               ' -'+Podatki1.text+' -Pre:'+IntToStr(PremestitevId));
                          PripraviDodatneStoritve(TekocaPrijava);
                          sqldodstor.Locate('PREMESTITEV_ID',PremestitevId,[]);
                        end;

                      end
                      else begin
                        if Prevedi_prm then
                          Tekst := 'PROMJENITI NAÈIN OBRAÈUNAVANJA USLUGE?'
                        else
                          Tekst := 'SPREMENIM NAÈIN OBRAÈUNA STORITVE?';

                        if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
                          if sqldodstor.fieldbyname('NAC_OBR').asinteger=0 then novzapis:='1'
                                                                           else novzapis:='0';
                          PremestitevId:=sqldodstor.fieldbyname('PREMESTITEV_ID').asinteger;
                          SpremeniNacinObracunaStoritvi(TekocaPrijava,PremestitevId,novzapis);
                          dmKronologija.VpisiKronologijo(Tekociobrat,Tekocaoseba,now,
                               'SPREMEMBA NAC_OBR NA '+novzapis+', -P:'+IntToStr(TekocaPrijava)+
                               ' -'+Podatki1.text+' -Pre:'+IntToStr(PremestitevId));
                          PripraviDodatneStoritve(TekocaPrijava);
                          sqldodstor.Locate('PREMESTITEV_ID',PremestitevId,[]);
                        end;
                      end;
                    end
                    else begin
                      if Prevedi_prm then
                        Tekst := 'Uslugu veè obuhvaèa raèun, promjena nije dozvoljena!'
                      else
                        Tekst := 'Storitev je že zajeta v raèunu, ni je možno spreminjati!';
                      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
                    end;
                  end;
                end;
    VK_DELETE : begin
                  key:=0;
                  if StatusObdelaveGostaOK(TekocaPrijava) then begin
                    if Prevedi_prm then
                      Tekst := 'Potvrdi brisanje usluge'
                    else
                      Tekst := 'Odstranim izbrano storitev?';

                    if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then
                      if (sqldodstor.fieldbyname('DATUM').value>DatumObracuna) AND
                         (BrisiDnevneDS_prm) AND
                         (sqldodstor.fieldbyname('RACUN_ID_PLACILO').asinteger=0) then begin
                        PremestitevId:=sqldodstor.fieldbyname('PREMESTITEV_ID').asinteger;
                        Stor:=sqldodstor.fieldbyname('STORITEV').asinteger;
                        VrstaStor:=sqldodstor.fieldbyname('VR_STOR').asinteger;
                        if ( (sqlDodStorRECEPTOR_ID.AsInteger<>0) OR
                             ((sqlDodStorRECEPTOR_ID.AsInteger=0) AND BrisiAvtoDS_prm)
                            )  AND
                           ( sqlDodStorIZPIS_DANE.AsInteger = 0
                            ) AND
                           ( {( ((VrstaStor=5)or(VrstaStor=6)) and (Recepc_Zdrav_prm<>'Z')
                              ) OR
                             ( (VrstaStor=7) and (Recepc_Zdrav_prm='Z')
                              ) OR}
                             ( VrstaStor in [5,6,7]
                              ) OR
                             ( (VrstaStor=8) and (Ticketing_prm)
                              )
                           ) then begin

                          OK := true;
                          if VrstaStor=5 then
                            OK := DlgDodajStoritev.PobrisiWlan_Stor(TekocaPrijava,PremestitevId,sqldodstor.fieldbyname('CENIK_AI').asinteger);

                          if OK then begin
                            BrisiDolocenoStoritev(TekocaPrijava,PremestitevId);
                            dmKronologija.VpisiKronologijo (Tekociobrat,Tekocaoseba,now,
                                'BRISANJE DODATNE STORITVE  -P:'+IntToStr(TekocaPrijava)+
                                 ' -'+Podatki1.text+' -S:'+IntToStr(Stor));
                            PripraviDodatneStoritve(TekocaPrijava);
                          end;
                        end else begin
                          if Prevedi_prm then
                            Tekst := 'Usluga je automatsko poknjižena! Brisanje nije dozvoljeno!'
                          else
                            Tekst := 'Storitev ni dodatna-enostavna, ni je moè zbrisati!';

                          MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
                        end;
                      end else begin
                        if Prevedi_prm then
                          Tekst := 'Napravljen je veè dnevni obraèun! Brisanje nije dozvoljeno!'
                        else
                          Tekst := 'Storitev je že obraèunana, ni je moè zbrisati!';

                        MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
                      end;
                  end;
                end;
  end;
end;

procedure TDlgDodatneStoritve.FormShow(Sender: TObject);
var jezikId,valutaId,sobaId,bivanjeId:integer;
begin
  btnPTT.Enabled := IzpisDodatnih;
  btnPTT.Visible := IzpisDodatnih;

  Button1.Visible := (not IzpisDodatnih) AND PrintObrazec_prm;

  StatusBar.Panels[0].text:='Obrat: '+TekociNazivObrata;
  StatusBar.Panels[1].text:='Receptor: '+TekociNazivOsebe;

  GostID := 0;
  edGost_id.Text := '0';
  edPrijava_id.Text := '0';

  stsobe.Text:='';
  nazivbivanja.text:='';
  Edit1.Text := '';
  Edit2.Text := '';

  if PodatkiObdobjeBivanjaPrijave(TekociObrat,TekocaPrijava, GostID,DatBiva_od,DatBiva_do) then begin
    edPrijava_id.Text := IntToStr(TekocaPrijava);
    edGost_id.Text := FloatToStr(GostID);
    dmKronologija.gdpr_gost(TekocaOseba, GostID, 1, 'HIS', c_gdrp_gost_vpogled);

    DatumObracuna := DatumZadnjegaObracuna(TekociObrat);

    if IzpisDodatnih then PripraviDodatneStoritve(TekocaPrijava)
                     else PripraviVseStoritve(TekocaPrijava);
  end;
end;

procedure TDlgDodatneStoritve.sqlDodStorCalcFields(DataSet: TDataSet);
var
  Pog : Integer;
  Kol : Double;
begin
  if sqlDodStorVR_STOR.AsInteger in [7,8,10,12] then begin
    {sqlDodStor['NazivStrMesto'] := NazivObrata(sqlDodStorOSEBA_ID.AsInteger);}
    sqlDodStor['GastRac'] := sqlDodStorPOGODBA_ID.Value;
  end;
  {else begin
    sqlDodStor['NazivStrMesto'] := NazivOsebja(sqlDodStorRECEPTOR_ID.AsInteger);
  end;}

  {if sqldodstor.fieldbyname('RACUN_ID_PLACILO').asinteger=0 then begin}
  if sqlDodStorRACUN_ID_PLACILO.AsInteger<>0 then begin
    sqlDodStor['Placilo'] := IntToStr(sqlDodStorRACUN_ID_PLACILO.AsInteger) + '/' +
                             IntToStr(sqlDodStorRACUN_ZAP_PLACILO.AsInteger) + '   ' +
                             DateToStr(sqlDodStorDAT_PLACILO.AsDateTime);
  end;

  if sqlDodStorVALUTA_ID.AsInteger = VodilnaValuta_prm then
    sqlDodStor['Cena'] := sqlDodStorCENA_SIT.AsFloat
  else
    sqlDodStor['Cena'] := sqlDodStorCENA_VLT.AsFloat;

  if (sqlDodStorPOGODBA_ID.Value=0) OR (sqlDodStorPOGODBA_ID.Value>IND_CENIK) OR (sqlDodStorVR_STOR.AsInteger in [7,8,10,12]) then
    Pog := IND_CENIK
  else
    Pog := sqlDodStorPOGODBA_ID.AsInteger;
  sqlDodStor['Cenik'] := NazivCenika(Pog);

  if (sqlDodStorVR_STOR.AsInteger<5) OR (sqlDodStorOBLIKA_STORITVE.AsInteger=1) then begin
    sqlDodStorKolicina.AsFloat := Int(sqlDodStorKONEC.AsDateTime) - Int(sqlDodStorDATUM.AsDateTime);
    sqlDodStor['DatumDo'] := DateToStr(sqlDodStorKONEC.AsDateTime);
    sqlDodStor['Aktivna'] := sqlDodStorSTATUS.AsString;
  end
  else begin
    sqlDodStorKolicina.AsFloat := sqlDodStorKOLIKO.AsFloat;
    sqlDodStor['DatumDo'] := '';
    sqlDodStor['Aktivna'] := '';
  end;

  if (sqlDodStorVR_STOR.AsInteger in [5,6,Paketi]) then
    sqlDodStor['Oblika_stor'] := sqlDodStorOBLIKA.AsString
  else
    sqlDodStor['Oblika_stor'] := '';

  sqlDodStorZnesek.AsFloat := sqlDodStorKolicina.AsFloat * sqlDodStorCena.AsFloat;
end;

procedure TDlgDodatneStoritve.mrezaCalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin
  if IzpisDodatnih then begin
    if sqlDodStorRACUN_ID_PLACILO.AsInteger<>0 then
      AFont.Color := clRed;
    {else if (sqlDodStorDATUM.AsDateTime<=DatumObracuna) then
      AFont.Color := clSilver;}
  end;
end;

procedure TDlgDodatneStoritve.mrezaDblClick(Sender: TObject);
begin
  PrenosStoritve;
end;

procedure TDlgDodatneStoritve.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  try
    if frmPrenos.Visible then
      frmPrenos.Close;
  except
  end;
end;

procedure TDlgDodatneStoritve.PrenosStoritve;
var st_gosta : double;
    naziv,naslov,kraj,rojen,opomba:string;
    Soba,Tip:integer;
    OK : boolean;
    Pozicija,ObracStor : LongInt;
    Tekst : string;

  procedure PrenesiStoritev;
  begin
    with dmPremestitve do begin

      ObracStor := NacObracZaPrijavo(PrijavaPrenos);
      Pozicija := SteviloPremestitev(PrijavaPrenos)+1;

      if sqlDodStorOBLIKA_STORITVE.AsInteger = 1 then begin
        dmSQL.Query('select DAT_PRI, DAT_ODH from PRIJAVA where PRIJAVA_ID='+IntToStr(PrijavaPrenos), 'dbRecepc');
        if (not dmSQL.Prazno) AND
           (dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime >= Date) AND
           (sqlDodStorSTATUS.AsString = 'A') then begin

          dmsql.exec('UPDATE PREMESTITEV SET PRIJAVA_ID='+IntToStr(PrijavaPrenos)+
                                          ', PREMESTITEV_ID='+IntToStr(Pozicija)+
                                          ', NAC_OBR_STORITEV='+IntToStr(ObracStor)+
                                          ', DAT_KON='+FormatSQLDate(dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime)+
                                          ', STATUS='+#39+'A'+#39+
                      ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava)+
                        ' AND PREMESTITEV_ID='+IntToStr(sqldodstor.fieldbyname('PREMESTITEV_ID').asinteger),'DBRECEPC');
        end
        else begin

          dmsql.exec('UPDATE PREMESTITEV SET PRIJAVA_ID='+IntToStr(PrijavaPrenos)+
                                          ', PREMESTITEV_ID='+IntToStr(Pozicija)+
                                          ', NAC_OBR_STORITEV='+IntToStr(ObracStor)+
                                          ', STATUS='+#39+'N'+#39+
                      ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava)+
                        ' AND PREMESTITEV_ID='+IntToStr(sqldodstor.fieldbyname('PREMESTITEV_ID').asinteger),'DBRECEPC');
        end;
      end
      else begin

        dmsql.exec('UPDATE PREMESTITEV SET PRIJAVA_ID='+IntToStr(PrijavaPrenos)+
                                        ', PREMESTITEV_ID='+IntToStr(Pozicija)+
                                        ', NAC_OBR_STORITEV='+IntToStr(ObracStor)+
                    ' WHERE PRIJAVA_ID='+IntToStr(TekocaPrijava)+
                      ' AND PREMESTITEV_ID='+IntToStr(sqldodstor.fieldbyname('PREMESTITEV_ID').asinteger),'DBRECEPC');
      end;

      dmKronologija.VpisiKronologijo(Tekociobrat,Tekocaoseba,now,
           'PRENOS STORITVE MED GOSTI, -P:'+IntToStr(TekocaPrijava)+
           ' v -P:'+IntToStr(PrijavaPrenos)+' -'+Podatki1.text+' -S:'+
           IntToStr(sqldodstor.fieldbyname('STORITEV').asinteger));
    end;
  end;

  procedure PrikaziGostaInPrenos;
  var
    Izbira : Integer;
  begin
    with dmPremestitve do begin

      frmPrenos.PripraviPrikaz_DS;
      frmPrenos.Label2.Caption := sqlDodStorNAZIV.AsString;

      Izbira := frmPrenos.PotrdiPrenos_Izbira;

      if Izbira in [1,2] then begin

        frmPrenos.Top := DlgDodatneStoritve.Top + DlgDodatneStoritve.Height -
                         frmPrenos.Height - 19;
        frmPrenos.Left := DlgDodatneStoritve.Left + DlgDodatneStoritve.Width -
                         frmPrenos.Width;
        frmPrenos.Show;
        frmPrenos.Refresh;

        {if Izbira = 2 then begin
          dlgDodajStoritev.showmodal;
        end;}

        PrenesiStoritev;

        frmPrenos.PripraviPrikaz_DS;
        sqlPrenosDS.Locate('PREMESTITEV_ID',Pozicija,[]);


        frmPrenos.btnOk.Visible := false;
        frmPrenos.btnOk.Enabled := false;
        frmPrenos.btnCancel.Visible := false;
        frmPrenos.btnCancel.Enabled := false;

        frmPrenos.btnNovi_g.Visible := true;
        frmPrenos.btnNovi_s.Visible := true;
        frmPrenos.btnClose.Visible := true;
        frmPrenos.btnNovi_g.Enabled := true;
        frmPrenos.btnNovi_s.Enabled := true;
        frmPrenos.btnClose.Enabled := true;


        frmPrenos.btnAll.Visible := false;
        frmPrenos.btnDeli.Visible := false;
        frmPrenos.btnAll.Enabled := false;
        frmPrenos.btnDeli.Enabled := false;
        frmPrenos.Label2.Visible := false;

        frmPrenos.Refresh;
        frmPrenos.FormStyle := fsStayOnTop;
        frmPrenos.ActiveControl := frmPrenos.grdPrenos;

      {  windows.Sleep(3000);
        frmPrenos.Close;  }
      end;

      {sqlPrenosDS.Close;}
    end;
  end;

begin
  if sqldodstor.fieldbyname('VRSTA_STORITVE').asinteger<5 then Exit;

  if (sqldodstor.fieldbyname('RACUN_ID_PLACILO').asinteger<>0) OR
     (sqldodstor.fieldbyname('PRIJAVLJEN').asstring<>'D') then begin
    if Prevedi_prm then
      Tekst := 'Uslugu veè obuhaèa raèunu, promjena nije dozvoljena!'
    else
      Tekst := 'Storitev je že zajeta v raèunu, ni je možno spreminjati!';
    MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    Exit;
  end;

  OK := false;

  if Prevedi_prm then
    Tekst := 'Prenos izabrane usluge drugome gostu?'
  else
    Tekst := 'Prenos izbrane storitve drugemu gostu?';


  if frmPrenos.Visible then
    OK := true

  else if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
    if ListaZasedenihSob(TekociObrat,9,Soba,Tip) AND
       ListaGostovSobe(TekociObrat,Soba,st_gosta,naziv,naslov,kraj,rojen,opomba,dmPremestitve.PrijavaPrenos) then
      OK := true;
  end;

  if OK then begin
    PrikaziGostaInPrenos;
    DlgDodatneStoritve.Activate;

    if IzpisDodatnih then PripraviDodatneStoritve(TekocaPrijava)
                     else PripraviVseStoritve(TekocaPrijava);
    DatumCenika  := DatumAktualnegaCenika(TekociObrat);
    DlgDodatneStoritve.ActiveControl := DlgDodatneStoritve.mreza;
  end;
end;

procedure TDlgDodatneStoritve.BitBtn2Click(Sender: TObject);
begin
  PrenosStoritve;
end;

procedure TDlgDodatneStoritve.btnPTTClick(Sender: TObject);
begin
  if IzpisDodatnih then
  try
    if frmImpulziDS = nil then begin
      frmImpulziDS:=TfrmImpulziDS.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmImpulziDS');
      Prevedi_formo(12, frmImpulziDS);
    end;

    frmImpulziDS.Prijavljen := 'D';
    frmImpulziDS.ObdelajImpulze_Prijava(StrToInt(stsobe.text),TekocaPrijava,Podatki1.text);
    PripraviDodatneStoritve(TekocaPrijava);
  finally
    frmImpulziDS.Free;
    frmImpulziDS:=Nil;
  end;
end;

procedure TDlgDodatneStoritve.Button1Click(Sender: TObject);
begin
  if Recepcija_prm = 'BLED_GHT' then begin
    try
      if QR_Obrazec_Sava = nil then begin
        QR_Obrazec_Sava:=TQR_Obrazec_Sava.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Obrazec_Sava');
        Prevedi_formo(18, QR_Obrazec_Sava);
      end;

      TiskajObrazec_Sava(GostID,0,0,0, '', '', {DateToStr(DatBiva_od), DateToStr(DatBiva_do),}
                          '','','','','','','','','');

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

      TiskajObrazec_Morje(GostID,0, '', '', {DateToStr(DatBiva_od), DateToStr(DatBiva_do),}
                          '','','','','','','','','');

    finally
      QR_Obrazec_Morje.Free;
      QR_Obrazec_Morje:=Nil;
    end;
  end;
end;

end.
