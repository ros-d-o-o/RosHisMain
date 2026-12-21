unit FormRacunToReta;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Grids, DBGrids, ComCtrls, ExtCtrls, StdCtrls, Buttons, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmRacunToReta = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    StatusBar1: TStatusBar;
    DBGrid1: TDBGrid;
    sqlRacToReta: TFDQuery;
    dsRacToReta: TDataSource;
    sqlRacToRetaDOKUMENT: TStringField;
    sqlRacToRetaRACUN: TFloatField;
    sqlRacToRetaZAPOREDNI: TStringField;
    sqlRacToRetaIME_GOSTA: TStringField;
    sqlRacToRetaSKUPINA: TStringField;
    sqlRacToRetaVRSTA: TStringField;
    sqlRacToRetaDATUM_RACUNA: TDateTimeField;
    btnGost: TBitBtn;
    btnSoba: TBitBtn;
    BtnCancel: TBitBtn;
    sqlRacToRetaRACUN_ZAP: TFloatField;
    sqlRacToRetaZNESEK_RACUNA: TFloatField;
    sqlRacToRetaF_POS_ID: TFloatField;
    sqlRacToRetaF_POSLOVNI_PROSTOR_ID: TFloatField;
    sqlRacToRetaF_STEVILKA_RACUNA: TFloatField;
    procedure btnGostClick(Sender: TObject);
    procedure btnSobaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure IzpisiRecRacun;
  public
    { Public declarations }
  end;

var
  frmRacunToReta: TfrmRacunToReta;

implementation

uses
  DataSQL, DataReta, DataOdjava, Global_params, OdjavaGlob, UnitPrevod, 
  DataKronologija, FormIzpisRac_U, UnitListeREC, UnitKonvertSQL, Appglob,
  FormPlacila;

{$R *.DFM}

procedure TfrmRacunToReta.FormShow(Sender: TObject);
var
  Stavek : string;
begin
  btnSoba.Visible := not FiskalDLL_prm;
  if FiskalDLL_prm then begin
    Panel1.Caption := 'SEZNAM NEFISKALIZIRANIH RAÈUNOV';
    btnGost.Caption := 'IZPIS';
  end;

  if FiskalDLL_prm AND FiskalSI_prm then begin
    if MsSql then
      Stavek :=
        'select SUBSTRING(RACUNI.DOKUMENT_ID,1,7) as DOKUMENT, cast(RACUNI.RACUN_ID as float) as RACUN, '+
               'SUBSTRING(CASE RACUNI.RACUN_ZAP WHEN 0 THEN '''+Koncni_str+''' ELSE CONVERT(VARCHAR(40),RACUNI.RACUN_ZAP) + '''+Vmesni_str+''' END ,1,10) AS ZAPOREDNI,'+
               'SUBSTRING(CASE RACUNI.GOST_ID WHEN 0 THEN RACUNI.NAZIV_GOST ELSE case IsNull(RACUNI.NAZIV_GOST,'''') when '''' then GOST.NAZIV else RACUNI.NAZIV_GOST+'' / ''+GOST.NAZIV end END ,1,35) as IME_GOSTA,'+
               'SUBSTRING(PARTNER.NAZIV,1,30) as SKUPINA,'+
               'CASE RACUNI.HOTEL_PROST WHEN 0 THEN '''+Hotelski_str+''' WHEN 1 THEN '''+Prosti_str+''' WHEN 2  THEN '''+Zunanji_str+'''  ELSE '''' END  as VRSTA, '+
               'RACUNI.DATUM_RACUNA, RACUNI.RACUN_ZAP, '+
               'Round(RACUNI.ZNESEK_RACUNA,2) as ZNESEK_RACUNA, F_POS_ID, F_POSLOVNI_PROSTOR_ID, F_STEVILKA_RACUNA '+
        'from RACUNI LEFT OUTER JOIN GOST ON RACUNI.GOST_ID=GOST.GOST_ID '+
                    'LEFT OUTER JOIN PARTNER ON RACUNI.PARTNER_ID=PARTNER.PARTNER_ID  '+
        'where RACUNI.FISKALIZACIJA = 1 '+
         ' and RACUNI.F_PODPIS is null '+
         ' and RACUNI.STATUS in (1,2) '+
         ' and RACUNI.DATUM_RACUNA>='+FormatSQLDate(Date-3)+
         ' and OBRAT_ID = :Obrat '
    else
      Stavek :=
        'select substr(RACUNI.DOKUMENT_ID,1,7) as DOKUMENT, RACUNI.RACUN_ID as RACUN, '+
               'substr(decode(RACUNI.RACUN_ZAP,0,'''+Koncni_str+''',to_char(RACUNI.RACUN_ZAP) || '''+Vmesni_str+'''),1,10) AS ZAPOREDNI,'+
               'substr(decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZIV),1,35) as IME_GOSTA,'+
               'substr(PARTNER.NAZIV,1,30) as SKUPINA,'+
               'decode(RACUNI.HOTEL_PROST,0,'''+Hotelski_str+''',1,'''+Prosti_str+''',2,'''+Zunanji_str+''','''') as VRSTA,'+
               'RACUNI.DATUM_RACUNA, RACUNI.RACUN_ZAP, '+
               'ZNESEK_RACUNA, F_POS_ID, F_POSLOVNI_PROSTOR_ID, F_STEVILKA_RACUNA '+
        'from RACUNI, GOST, PARTNER '+
        'where RACUNI.GOST_ID = GOST.GOST_ID(+) '+
         ' and RACUNI.PARTNER_ID = PARTNER.PARTNER_ID(+) '+
         ' and RACUNI.FISKALIZACIJA = 1 '+
         ' and RACUNI.F_PODPIS is null '+
         ' and RACUNI.STATUS in (1,2) '+
         ' and RACUNI.DATUM_RACUNA>='+FormatSQLDate(Date-3)+
         ' and RACUNI.OBRAT_ID = :Obrat ';
  end
  else if FiskalDLL_prm then
    Stavek :=
      'select substr(RACUNI.DOKUMENT_ID,1,7) as DOKUMENT, RACUNI.RACUN_ID as RACUN, '+
             'substr(decode(RACUNI.RACUN_ZAP,0,'''+Koncni_str+''',concat(RACUNI.RACUN_ZAP,'''+Vmesni_str+''')),1,10) AS ZAPOREDNI,'+
             'substr(decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZIV),1,35) as IME_GOSTA,'+
             'substr(PARTNER.NAZIV,1,30) as SKUPINA,'+
             'decode(RACUNI.HOTEL_PROST,0,'''+Hotelski_str+''',1,'''+Prosti_str+''',2,'''+Zunanji_str+''','''') as VRSTA,'+
             'RACUNI.DATUM_RACUNA, RACUNI.RACUN_ZAP, '+
             'ZNESEK_RACUNA, F_POS_ID, F_POSLOVNI_PROSTOR_ID, F_STEVILKA_RACUNA '+
      'from RACUNI, GOST, PARTNER '+
      'where RACUNI.GOST_ID = GOST.GOST_ID(+) '+
       ' and RACUNI.PARTNER_ID = PARTNER.PARTNER_ID(+) '+
       ' and RACUNI.FISKALIZACIJA = 1 '+
       ' and RACUNI.F_OZNAKA_DU is null '+
       ' and RACUNI.STATUS=1 '+
       ' and RACUNI.OBRAT_ID = :Obrat '
  else
    Stavek :=
      'select substr(RACUNI.DOKUMENT_ID,1,7) as DOKUMENT, RACUNI.RACUN_ID as RACUN, '+
             'substr(decode(RACUNI.RACUN_ZAP,0,'''+Koncni_str+''',concat(RACUNI.RACUN_ZAP,'''+Vmesni_str+''')),1,10) AS ZAPOREDNI,'+
             'substr(decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZIV),1,35) as IME_GOSTA,'+
             'substr(PARTNER.NAZIV,1,30) as SKUPINA,'+
             'decode(RACUNI.HOTEL_PROST,0,'''+Hotelski_str+''',1,'''+Prosti_str+''',2,'''+Zunanji_str+''','''') as VRSTA,'+
             'RACUNI.DATUM_RACUNA, RACUNI.RACUN_ZAP, '+
             'ZNESEK_RACUNA, F_POS_ID, F_POSLOVNI_PROSTOR_ID, F_STEVILKA_RACUNA '+
      'from RACUNI, GOST, PARTNER '+
      'where RACUNI.GOST_ID = GOST.GOST_ID(+) '+
       ' and RACUNI.PARTNER_ID = PARTNER.PARTNER_ID(+) '+
       ' and RACUNI.STATUS=1 '+
       ' and RACUNI.OBRAT_ID = :Obrat ';

  sqlRacToReta.Close;
  sqlRacToReta.SQL.Text := KonvertSQL.Prevedi_SQL(Stavek);
  sqlRacToReta.paramByName('Obrat').AsInteger:=dmOdjava.TekociObrat;
  sqlRacToReta.Open;
end;

procedure TfrmRacunToReta.btnGostClick(Sender: TObject);
var
  OK : boolean;
  Tekst : string;

  procedure ObdelajRetaRacun;
  begin
    if Prevedi_prm then
      Tekst := 'Raèun ni izpisan na reta tiskalniku! Potrdi ponovni izpis raèuna.'
    else
      Tekst := 'Raèun ni izpisan na reta tiskalniku! Potrdi ponovni izpis raèuna.';

    if SporociloPotrdi(Tekst) then begin
      OK := false;
      repeat
        try
          OK := dmReta.Natisni_Racun(sqlRacToRetaDOKUMENT.AsInteger,dmOdjava.TekociObrat,false);
          if OK then begin
            IzpisiRecRacun;

            dmSQL.Exec('update RACUNI set STATUS=2 '+
                       ' where DOKUMENT_ID='+#39+IntToStr(sqlRacToRetaDOKUMENT.AsInteger)+#39+
                         ' and OBRAT_ID='+IntToStr(dmOdjava.TekociObrat), 'dbRecepc');
            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,dmOdjava.TekocaOseba,Now,
                   'IZPIS RETA RAÈUNA       - R:'+
                   IntToStr(sqlRacToRetaRACUN.AsInteger)+'/'+
                   sqlRacToRetaZAPOREDNI.AsString+
                   ' - DOKUMENT:'+IntToStr(sqlRacToRetaDOKUMENT.AsInteger));
            if MessageDlg(PrevedenTekst('AKO SI UZEO RAÈUN IZ FISKALNOK ŠTAMPAÈA -> POTVRDI (nastavi)'),mtConfirmation,[mbYes,mbNo],0)=mrYes then
              dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,dmOdjava.TekocaOseba,Now,
                     'POTRDITEV RETA RAÈUNA       - R:'+
                     IntToStr(sqlRacToRetaRACUN.AsInteger)+'/'+
                     sqlRacToRetaZAPOREDNI.AsString+
                     ' - DOKUMENT:'+IntToStr(sqlRacToRetaDOKUMENT.AsInteger));
          end
          else
            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,dmOdjava.TekocaOseba,Now,
                   'NEUSPEŠEN IZPIS RETA RAÈUNA       - R:'+
                   IntToStr(sqlRacToRetaRACUN.AsInteger)+'/'+
                   sqlRacToRetaZAPOREDNI.AsString+
                   ' - DOKUMENT:'+IntToStr(sqlRacToRetaDOKUMENT.AsInteger));
        except
        end;
        if not OK then begin
  //        OK := MessageDlg(PrevedenTekst('Reta štampaè nije završio štampanja! Pripremi štampaè i ponovi radnju!'),mtWarning,[mbYes,mbNo],0)=mrNo;
          MessageDlg(PrevedenTekst('RETA ŠTAMPAÈ NIJE ZAVRŠIO ŠTAMPANJA! PRIPREMI ŠTAMPAÈ!'),mtWarning,[mbOk],0);
          OK := MessageDlg(PrevedenTekst('Ponovi radnju?'),mtConfirmation,[mbYes,mbNo],0)=mrNo;
        end;
      until OK;

      sqlRacToReta.Close;
      sqlRacToReta.Open;
    end;
  end;

  procedure ObdelajFiskalDLL_Racun;
  var
    JIR_s, ZKI_s : string;
    Opis, Tekst1,Tekst2 : string;
  begin
    if Prevedi_prm then
      Tekst := 'Raèun ni fiskaliziran! Potrdi ponovno fiskaliziranje.'
    else
      Tekst := 'Raèun ni fiskaliziran! Potrdi ponovno fiskaliziranje.';


    if SporociloPotrdi(Tekst) then begin
      OK := false;
      repeat
        try
          OK := Get_JIR(IntToStr(sqlRacToRetaF_POS_ID.AsInteger),
                        IntToStr(sqlRacToRetaF_POSLOVNI_PROSTOR_ID.AsInteger),
                        IntToStr(sqlRacToRetaRACUN.AsInteger),
                        IntToStr(sqlRacToRetaRACUN_ZAP.AsInteger),
                        IntToStr(sqlRacToRetaF_STEVILKA_RACUNA.AsInteger),
                        FormatDateTime('dd.mm.yyyy',sqlRacToRetaDATUM_RACUNA.AsDateTime),
                        FormatDateTime('hh:nn:ss',sqlRacToRetaDATUM_RACUNA.AsDateTime),
                        FormatFloat('##,###,##0.00',sqlRacToRetaZNESEK_RACUNA.AsFloat),
                        JIR_s, ZKI_s);
          if OK then begin
            dmSQL.Exec('update RACUNI set F_OZNAKA_DU = '+#39+JIR_s+#39+
                                        ',F_PODPIS = '+#39+ZKI_s+#39+
                       ' where RACUN_ID='+IntToStr(sqlRacToRetaRACUN.AsInteger)+
                         ' and RACUN_ZAP='+IntToStr(sqlRacToRetaRACUN_ZAP.AsInteger)+
                         ' and OBRAT_ID='+IntToStr(dmOdjava.TekociObrat), 'dbRecepc');
            IzpisiRecRacun;

            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,dmOdjava.TekocaOseba,Now,
                   'FISKALIZACIJA RAÈUNA       - R:'+
                   IntToStr(sqlRacToRetaRACUN.AsInteger)+'/'+
                   sqlRacToRetaZAPOREDNI.AsString+
                   ' - DOKUMENT:'+IntToStr(sqlRacToRetaDOKUMENT.AsInteger));

            if mBillsAktiven_prm then
              dmOdjava.PreveriInPosljiNaFurs(sqlRacToRetaRACUN.AsInteger,sqlRacToRetaRACUN_ZAP.AsInteger);

// Igor TB
            if TB_prm then
              frmPlacila.DepositTB_InPosljiNaFurs(sqlRacToRetaRACUN.AsInteger,sqlRacToRetaRACUN_ZAP.AsInteger);


          end
          else
            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,dmOdjava.TekocaOseba,Now,
                   'NEUSPEŠNA FISKALIZACIJA RAÈUNA       - R:'+
                   IntToStr(sqlRacToRetaRACUN.AsInteger)+'/'+
                   sqlRacToRetaZAPOREDNI.AsString+
                   ' - DOKUMENT:'+IntToStr(sqlRacToRetaDOKUMENT.AsInteger));
        except
          on e:exception do begin
            if ZKI_s = '' then
              Opis := 'ZOI=x, '
            else
              Opis := 'ZOI=ok, ';

            if JIR_s = '' then
              Opis := Opis+'EOR=x, '
            else
              Opis := Opis+'EOR=ok ';

            Opis := Opis + e.message;

            dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,dmOdjava.TekocaOseba,Now,
                         'FISKALIZACIJA NAPAKA   - R:'+
                         IntToStr(sqlRacToRetaRACUN.AsInteger)+'/'+
                         sqlRacToRetaZAPOREDNI.AsString+
                         ' - DOKUMENT:'+IntToStr(sqlRacToRetaDOKUMENT.AsInteger) + ' '+ Opis);
          end;
        end;
        if not OK then begin
          if FiskalSI_prm then begin
            Tekst1 := 'FISKALIZACIJA RAÈUNA NI USPELA!';
            Tekst2 := 'Ponovi postopek?';
          end
          else begin
            Tekst1 := 'FISKALIZACIJA RAÈUNA NIJE USPJELA!';
            Tekst2 := 'Ponovi radnju?'
          end;
//            OK := MessageDlg(PrevedenTekst('Reta štampaè nije završio štampanja! Pripremi štampaè i ponovi radnju!'),mtWarning,[mbYes,mbNo],0)=mrNo;
          MessageDlg(PrevedenTekst(Tekst1),mtWarning,[mbOk],0);
          OK := MessageDlg(PrevedenTekst(Tekst2),mtConfirmation,[mbYes,mbNo],0)=mrNo;
        end;
      until OK;

      sqlRacToReta.Close;
      sqlRacToReta.Open;
    end;
  end;

begin
  if sqlRacToReta.EOF and sqlRacToReta.BOF then
    Exit;

  if FiskalDLL_prm then
    ObdelajFiskalDLL_Racun
  else
    ObdelajRetaRacun;

end;

procedure TfrmRacunToReta.IzpisiRecRacun;
begin
  with dmOdjava do begin
    tblRacuni.Cancel;
    OdpriRacun(sqlRacToRetaRACUN.AsInteger,0,sqlRacToRetaRACUN_ZAP.AsInteger);
    if tblRacuni.Locate('RACUN_ID;RACUN_ZAP',
                        VarArrayOf([sqlRacToRetaRACUN.AsInteger,sqlRacToRetaRACUN_ZAP.AsInteger]),[]) then begin

      StRacuna_1 := tblRacuni['RACUN_ID'];
      StRacuna_2 := 0;
      StRacuna_zap := tblRacuni['RACUN_ZAP'];

      dmOdjava.tblRacuni_stor.DisableControls;

      try
        if QRListForm = nil then begin
          QRListForm:=TQRListForm.create(Self);
          KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRListForm');
        end;


        if JezikovnaSkupina_prm and (JS_Slo_prm<>0) then begin

          ObdelajIzpisRacuna(StRacuna_1,StRacuna_2, JS_Slo_prm);

//          if JS_Slo_prm <> dmOdjava.tblRacuniJEZIK_SK.AsInteger then
//            ObdelajIzpisRacuna(StRacuna_1,StRacuna_2, dmOdjava.tblRacuniJEZIK_SK.AsInteger);

        end
        else
          ObdelajIzpisRacuna(StRacuna_1,StRacuna_2, dmOdjava.tblRacuniJEZIK_SK.AsInteger);

//        ObdelajIzpisRacuna(StRacuna_1,StRacuna_2);

      finally
        QRListForm.Free;
        QRListForm:=Nil;
      end;

      dmOdjava.tblRacuni_stor.EnableControls;
    end;
  end;
end;

procedure TfrmRacunToReta.btnSobaClick(Sender: TObject);
var
  Tekst : string;
begin
  if sqlRacToReta.EOF and sqlRacToReta.BOF then
    Exit;

  if Prevedi_prm then
    Tekst := 'Raèun je na reta tiskalniku izpisan! Potrdi zakljuèek raèuna.'
  else
    Tekst := 'Raèun je na reta tiskalniku izpisan! Potrdi zakljuèek raèuna.';

  if SporociloPotrdi(Tekst) then begin

    IzpisiRecRacun;

    dmSQL.Exec('update RACUNI set STATUS=2 '+
               ' where DOKUMENT_ID='+#39+IntToStr(sqlRacToRetaDOKUMENT.AsInteger)+#39, 'dbRecepc');

    dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,dmOdjava.TekocaOseba,Now,
           'RETA = OK - RAÈUNA       - R:'+
           IntToStr(sqlRacToRetaRACUN.AsInteger)+'/'+
           sqlRacToRetaZAPOREDNI.AsString+
           ' - DOKUMENT:'+IntToStr(sqlRacToRetaDOKUMENT.AsInteger));

    sqlRacToReta.Close;
    sqlRacToReta.Open;
  end;
end;

end.


