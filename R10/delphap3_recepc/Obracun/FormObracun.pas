unit FormObracun;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, ExtCtrls, DB, Psapi, Vcl.CategoryButtons,
  Vcl.WinXCtrls, System.Actions, Vcl.ActnList, System.ImageList, Vcl.ImgList,
  Vcl.Imaging.pngimage;

//{$DEFINE HIT_GOST}

type
  TfrmObracun = class(TForm)
    StatusBar1: TStatusBar;
    Timer: TTimer;
    pnlToolbar: TPanel;
    imgMenu: TImage;
    lblTitle: TLabel;
    cbObrat: TComboBox;
    imlIcons: TImageList;
    ActionList1: TActionList;
    actObracun: TAction;
    actIzpis: TAction;
    actIztrzek: TAction;
    actIztrRecept: TAction;
    actSinhro: TAction;
    SV: TSplitView;
    catMenuItems: TCategoryButtons;
    pnlMain: TPanel;
    btnClose: TButton;
    actClose: TAction;
    procedure actCloseExecute(Sender: TObject);
    procedure actIzpisExecute(Sender: TObject);
    procedure actIztrReceptExecute(Sender: TObject);
    procedure actIztrzekExecute(Sender: TObject);
    procedure actObracunExecute(Sender: TObject);
    procedure actSinhroExecute(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnIzpisClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure TCtimeout(Sender:Tobject);
    procedure FormShow(Sender: TObject);
    procedure imgMenuClick(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
  private
    { Private declarations }
    TekstErr : string;
    AutoObracOK : boolean;
    procedure PostaviBurgerMenu(const pvidno:boolean);
    Procedure PripraviBMformo(pforma : Tform);
    procedure FormoVpanelo(Sender:Tform);
    procedure FormoIzpanele(Sender:Tform);
  public
    { Public declarations }
  end;

var
  frmObracun: TfrmObracun;
  timeout : boolean; //timeout za branje pbf

implementation

uses
  DataObracun, {$IFDEF HIT_GOST}
  HITosebe_API, {$ENDIF}
  FormUNZ, DataReta, UnitListeREC, UnitPrevod, DataKartPrij, DataCheckPTT,Globals,
  Global_Params,AppGlob,DataSQL,UnitKonvertSQL,DataProstori,
  DataKronologija, DataStor_Cenik, IniFiles,BazeROS,FormDelamPozor,OdjavaGlob,
  FormIzpisObracuna,FormIztrzek,FormIztrzekReceptor,FormIzbiraDatuma,FormCitanjeOsebe,FormCitanjeOsebeAD,
  RecpGlob, UnitPrivilegiji, DataPremestitve, DataDolocila, DialogPalisada;

{$R *.DFM}

procedure TfrmObracun.FormCreate(Sender: TObject);
begin
  InicializirajGlobalneParametre;

  if WinMinimize_prm then begin
    Self.BorderIcons := [biSystemMenu,biMaximize];
  end;

  with cbObrat,dmObracun do
    begin
      Items.Assign(SeznamObratov);
      cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
    end;

  actSinhro.Visible := SinhroInverti_prm;
  actSinhro.Enabled := SinhroInverti_prm;
  SV.CloseStyle := TSplitViewCloseStyle(1);
end;

procedure TfrmObracun.FormShow(Sender: TObject);
begin
  if (UpperCase(Application.Title) = 'OBRACUN') then begin
    if AvtomatskiObracun_prm then begin

      if AvtomatskiObracunLogin_prm then begin
        if FDprijava then Begin
          if not frmcitanjeosebeAD.PrecitajOsebo(appglob.Uporabnik) then begin
            AutoObracOK := true;
            Application.Terminate;
          end
          else begin
            AutoObracOK := false;
            dmKronologija.VpisiKronologijo(TekociObrat,  AppGlob.Uporabnik,now,'PRIJAVA V APLIKACIJO '+UpperCase(Application.Title)+' ŠIFRA OSEBE: '+ AppGlob.Uporabnik.ToString + ' ' + AppGlob.UporabnikovNaziv);
            KonvertSQL.debug := false;
            KonvertSQL.Zapisi_SQL_Stavke_v_objekte('');
          end;
        end
        else begin
          if not frmCitanjeOsebe.PrecitajOsebo(appglob.Uporabnik,Preverigeslo_prm) then begin
            AutoObracOK := true;
            Application.Terminate;
          end
          else begin
            AutoObracOK := false;
            dmKronologija.VpisiKronologijo(TekociObrat,  AppGlob.Uporabnik,now,'PRIJAVA V APLIKACIJO '+UpperCase(Application.Title)+' ŠIFRA OSEBE: '+ AppGlob.Uporabnik.ToString + ' ' + AppGlob.UporabnikovNaziv);
            KonvertSQL.debug := false;
            KonvertSQL.Zapisi_SQL_Stavke_v_objekte('');
          end;
        end;
      end
      else begin
        AutoObracOK := false;
        appglob.Uporabnik := 9999;
        dmKronologija.VpisiKronologijo(TekociObrat,  AppGlob.Uporabnik,now,'PRIJAVA V APLIKACIJO '+UpperCase(Application.Title)+' ŠIFRA OSEBE: '+ AppGlob.Uporabnik.ToString + ' ' + NazivOsebja(AppGlob.Uporabnik));
        KonvertSQL.debug := false;
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('');
      end;
    end

    else begin
      if FDprijava then Begin
        if not frmcitanjeosebeAD.PrecitajOsebo(appglob.Uporabnik) then
          Application.Terminate
        else begin
          dmKronologija.VpisiKronologijo(TekociObrat,  AppGlob.Uporabnik,now,'PRIJAVA V APLIKACIJO '+UpperCase(Application.Title)+' ŠIFRA OSEBE: '+ AppGlob.Uporabnik.ToString + ' ' + AppGlob.UporabnikovNaziv);
          KonvertSQL.debug := false;
          KonvertSQL.Zapisi_SQL_Stavke_v_objekte('');
        end;
      end
      else begin
        if not frmCitanjeOsebe.PrecitajOsebo(appglob.Uporabnik,Preverigeslo_prm) then
          Application.Terminate
        else begin
          dmKronologija.VpisiKronologijo(TekociObrat,  AppGlob.Uporabnik,now,'PRIJAVA V APLIKACIJO '+UpperCase(Application.Title)+' ŠIFRA OSEBE: '+ AppGlob.Uporabnik.ToString + ' ' + AppGlob.UporabnikovNaziv);
          KonvertSQL.debug := false;
          KonvertSQL.Zapisi_SQL_Stavke_v_objekte('');
        end;
      end;
    end;
  end;
end;

procedure TfrmObracun.cbObratChange(Sender: TObject);
begin
  try
    with dmObracun do
      TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  except
  end;
end;

procedure TfrmObracun.TCtimeout(Sender:Tobject);
begin
  timeout := true;
end;

{----------------------------------------------------------}

procedure KontrolirajGoste;


  procedure UpdateOdhod_Premestitev(Prijava : LongInt; Datum1 : TDateTime);
  var
    Prem_id : integer;
    StariCenik_ai,NoviCenik_ai : LongInt;
    CenaStor : Double;

    procedure ZasediSobo(Vrsta,Soba : LongInt);
    begin
      with dmObracun do
        PostaviStatusSobe(TekociObrat,Vrsta,Soba, 1, false);
    end;

    procedure PostaviInverte;
    var
      M_Z : LongInt;
    begin
      with dmObracun do begin
        M_Z := $FF;
        if sqlPrij_prijALI_ZASEDA_LEZ.Value = 'D' then begin
          if SpolGosta(sqlPrij_prijGOST_ID.Value) = 'M' then
            M_Z := 0
          else
            M_Z := 1;
        end;

        Invert_Zasedi_ST(TekociObrat,
                         sqlPrijave_gib.FieldByName('VRSTA_PROSTORA').AsInteger,
                         sqlPrijave_gib.FieldByName('TIP_PROSTOR_ID').AsInteger,
                         sqlPrijave_gib.FieldByName('PROSTOR_ID').AsInteger,
                         Datum1, DatumDo,
                         1, 1, M_Z);
      end;
    end;



    {---------- kontrola spremenjene cene -----------}
    function NimaPredplacila : boolean;
    begin
      Result := true;    { ni predplacila }

      if LomiCenik_prm then Exit;

      with dmObracun do
        if (sqlPrijave_gib.FieldByName('RACUN_ID_PLACILO').AsInteger <> 0) AND
           (sqlPrijave_gib.FieldByName('RACUN_ZAP_PLACILO').AsInteger <> 0) then begin

           Result := false;    { obstaja predplacilo }

        end;
    end;

    function SpremembaDovoljena : boolean;
    begin
      Result := true;

      if dmObracun.sqlPrijave_gib.FieldByName('VRSTA_STORITVE').AsInteger = Bivanje then
        Result := dmObracun.sqlPrij_prij['FIKSNA_CENA'] <> 'D'
      else
        Result := true;
    end;

    function PotrebnaSpremembaZaradiCene : boolean;
    var
      PrvotnaCena : Double;
    begin
      with dmObracun do begin
        if (sqlPrijave_gib.FieldByName('POPUST_ODS').AsFloat <> 0) OR
           (sqlPrijave_gib.FieldByName('AG_POPUST_ODS').AsFloat <> 0) then   { èe je popust, prvotna cena ni jasna }
          PrvotnaCena := -1
        else if sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger = VodilnaValuta_prm then
          PrvotnaCena := sqlPrijave_gib.FieldByName('CENA_SIT').AsFloat
        else
          PrvotnaCena := sqlPrijave_gib.FieldByName('CENA_VLT').AsFloat;

        StariCenik_ai := sqlPrijave_gib.FieldByName('CENIK_AI').AsInteger;

        Result := SpremembaDovoljena AND
                  RazlicnaCena(sqlPrijave_gib.FieldByName('CENIK_AI').AsInteger,
                               sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger,Int(DatumOd),PrvotnaCena,
                               NoviCenik_ai,CenaStor) AND
                  NimaPredplacila;
      end;
    end;


    function PotrebnaSpremembaZaradiCeneTT : boolean;
    var
      PrvotnaCena : Double;
    begin
      with dmObracun do begin
        if sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger = VodilnaValuta_prm then
          PrvotnaCena := sqlPrijave_gib.FieldByName('CENA_SIT').AsFloat
        else
          PrvotnaCena := sqlPrijave_gib.FieldByName('CENA_VLT').AsFloat;

        StariCenik_ai := sqlPrijave_gib.FieldByName('CENIK_AI').AsInteger;

        Result := RazlicnaCena(sqlPrijave_gib.FieldByName('CENIK_AI').AsInteger,
                               sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger,Int(DatumOd),PrvotnaCena,
                               NoviCenik_ai,CenaStor);
      end;
    end;

    procedure PopraviInVstaviNoviZapisTT;

      procedure PopraviStariZapis;
      begin
        with dmObracun do begin
          dmSQL.Exec('update PREMESTITEV set DAT_KON = '+FormatSQLDate(DatumOd) +
                                          ', STATUS = ' +#39+'N'+#39 +
                     ' where PRIJAVA_ID='+IntToStr(sqlPrijave_gib.FieldByName('PRIJAVA_ID').AsInteger) +
                       ' and PREMESTITEV_ID='+IntToStr(sqlPrijave_gib.FieldByName('PREMESTITEV_ID').AsInteger), 'dbRecepc');
        end;
      end;

    begin
      with dmObracun do begin

        dmSQL.Exec('update PREMESTITEV set DAT_KON = '+FormatSQLDate(DatumOd) +
                                        ', STATUS = ' +#39+'N'+#39 +
                   ' where PRIJAVA_ID='+IntToStr(sqlPrijave_gib.FieldByName('PRIJAVA_ID').AsInteger) +
                     ' and PREMESTITEV_ID='+IntToStr(sqlPrijave_gib.FieldByName('PREMESTITEV_ID').AsInteger), 'dbRecepc');

      end;
    end;


    procedure KontroliraPremestitve;
    begin
      with dmObracun do begin
        dmSQL.Query('select Max(DAT_KON) as DATUM from PREMESTITEV '+
                    ' where PRIJAVA_ID = ' + IntToStr(Prijava) +
                      ' and VRSTA_STORITVE in (3,4)', 'dbRecepc');

        if (not dmSQL.Prazno) then
          Datum1 := dmSQL.SQL.FieldByName('DATUM').AsDateTime;


        sqlPrijave_gib.Close;
        sqlPrijave_gib.SQL.Clear;
        sqlPrijave_gib.SQL.Add(KonvertSQL.Prevedi_SQL(
                               'select PRIJAVA_ID, PREMESTITEV_ID, OBRAT_ID, VRSTA_PROSTORA, TIP_PROSTOR_ID, PROSTOR_ID, STATUS, DAT_ZAC, DAT_KON, '+
                                      'VRSTA_STORITVE, STORITEV_ID, CENIK_AI, CENA_SIT, CENA_VLT, VALUTA_ID, '+
                                      'POPUST_ID, POPUST_ODS, AG_POPUST_ODS, DAT_PLACILO, PRIJAVLJEN, KOLICINA, NAC_OBR_STORITEV, '+
                                      'RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, POGODBA_ID, OSEBA_ID, OBLIKA_STORITVE, OBROKI, RECEPTOR_ID '+
                               'from PREMESTITEV ' +
                               'where PRIJAVA_ID = ' + IntToStr(Prijava) +
                                ' and VRSTA_STORITVE in (3,4) ' + {IntToStr(Vrsta) +}
                                ' and PRIJAVLJEN = ' +#39+'D'+#39 +
                                ' and DAT_KON = ' +FormatSQLDate(Datum1)));
                                //' and STATUS <> ' +#39+'N'+#39));
        sqlPrijave_gib.Open;
//        dmKronologija.VpisiKronologijo(0,TekocaOseba,Now,'OBR - Select premestitve 2. - P:'+IntToStr(Prijava));
      end;
    end;

  var
    Korekcija_cene_VR : double;
  begin
    with dmObracun do begin
      sqlPrijave_gib.Close;
      sqlPrijave_gib.SQL.Clear;
      sqlPrijave_gib.SQL.Add(KonvertSQL.Prevedi_SQL(
                             'select PRIJAVA_ID, PREMESTITEV_ID, OBRAT_ID, VRSTA_PROSTORA, TIP_PROSTOR_ID, PROSTOR_ID, STATUS, DAT_ZAC, DAT_KON, '+
                                    'VRSTA_STORITVE, STORITEV_ID, CENIK_AI, CENA_SIT, CENA_VLT, VALUTA_ID, '+
                                    'POPUST_ID, POPUST_ODS, AG_POPUST_ODS, DAT_PLACILO, PRIJAVLJEN, KOLICINA, NAC_OBR_STORITEV, '+
                                    'RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, POGODBA_ID, OSEBA_ID, OBLIKA_STORITVE, OBROKI, RECEPTOR_ID '+
                             'from PREMESTITEV ' +
                             'where PRIJAVA_ID = ' + IntToStr(Prijava) +
                              ' and VRSTA_STORITVE in (3,4) ' + {IntToStr(Vrsta) +}
                              ' and PRIJAVLJEN = ' +#39+'D'+#39 +
                              ' and DAT_KON = ' +FormatSQLDate(Datum1) +
                              ' and STATUS <> ' +#39+'N'+#39));
      sqlPrijave_gib.Open;
//      dmKronologija.VpisiKronologijo(0,TekocaOseba,Now,'OBR - Select premestitve 1. - P:'+IntToStr(Prijava));

      if sqlPrijave_gib.Bof and sqlPrijave_gib.Eof then
        KontroliraPremestitve;


      while not sqlPrijave_gib.EOF do begin

        if (sqlPrijave_gib.FieldByName('VRSTA_STORITVE').AsInteger in [3,4]) then begin

          if (Datum1 < Int(DatumDo)) then begin  // podaljšanje

            if (sqlPrijave_gib.FieldByName('VRSTA_STORITVE').AsInteger = 3) AND (dmObracun.sqlPrij_prijPOGODBA_ID.AsInteger<>0) then
              Korekcija_cene_VR := Vrednost_TT_V_CENI(Prijava)
            else
              Korekcija_cene_VR := 0;


            Prem_id:=SteviloPremestitev(Prijava);

            with dmStor_Cenik do begin
              sqlInsertPodaljsaj.Close;
              sqlInsertPodaljsaj.ParamByName('P_Id').AsInteger := Prijava;
              sqlInsertPodaljsaj.ParamByName('Pr_Id').AsInteger := sqlPrijave_gib.FieldByName('PREMESTITEV_ID').AsInteger;
              sqlInsertPodaljsaj.ParamByName('Zap_Id').AsInteger := Prem_id;
//              sqlInsertPodaljsaj.ParamByName('DatOd').AsDateTime := Trunc(Datum1-1); //Datum1-1=zaèasno    // pišèi zaèetek paketa iz premestive
              sqlInsertPodaljsaj.ParamByName('DatDo').AsDateTime := Trunc(DatumDo-1);
              sqlInsertPodaljsaj.ParamByName('DatObr').AsDateTime := Trunc(DatumObracuna);
              sqlInsertPodaljsaj.ParamByName('Oseba_Id').AsInteger := TekocaOseba;
              sqlInsertPodaljsaj.ParamByName('FiksCena').AsString := dmObracun.sqlPrij_prijFIKSNA_CENA.AsString;
              sqlInsertPodaljsaj.ParamByName('Korekcija_cene').AsFloat := Korekcija_cene_VR;

              sqlInsertPodaljsaj.ExecSQL;
            end;

//            dmKronologija.VpisiKronologijo(0,TekocaOseba,Now,'OBR - Insert premestitve - P:'+IntToStr(Prijava)+
//                                                             ' zapisov: '+IntToStr(dmStor_Cenik.sqlInsertPodaljsaj.RowsAffected));
          end;

//          else {if DodatnaKontrolaLomljenegaCenika_prm then} begin  // UpdatePremeti  TT
//            if PotrebnaSpremembaZaradiCeneTT then begin
//              PopraviInVstaviNoviZapisTT;
//            end;
////            else if Datum1 < Int(DatumDo) then begin
////              dmSQL.Exec('update PREMESTITEV set DAT_KON = '+FormatSQLDate(DatumDo) +
////                         ' where PRIJAVA_ID='+IntToStr(sqlPrijave_gib.FieldByName('PRIJAVA_ID').AsInteger) +
////                           ' and PREMESTITEV_ID='+IntToStr(sqlPrijave_gib.FieldByName('PREMESTITEV_ID').AsInteger), 'dbRecepc');
////            end;
//          end;
        end;


        if (sqlPrijave_gib.FieldByName('VRSTA_STORITVE').AsInteger = Bivanje) AND (Datum1 < Int(DatumDo)) then begin
          if sqlPrijave_gib.FieldByName('VRSTA_PROSTORA').AsInteger = 0 then
            PostaviInverte;
          ZasediSobo(sqlPrijave_gib.FieldByName('VRSTA_PROSTORA').AsInteger,
                     sqlPrijave_gib.FieldByName('PROSTOR_ID').AsInteger);

        end;

        sqlPrijave_gib.Next;
      end;

    end;
  end;


  procedure ObdelajHotelStoritve(Prijava : LongInt);
  var
    Bookmark : TBookmarkStr;
    StariCenik_ai,NoviCenik_ai : LongInt;
    CenaStor : Double;
    Datum_prij_do : TDateTime;

    function NovaPozicija  : Integer;
    begin
      Result := 1;
      dmSQL.Query('select Max(PREMESTITEV_ID) as POZICIJA from PREMESTITEV'+
                  ' where PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then
        Result := dmSQL.SQL.FieldByName('POZICIJA').AsInteger + 1;
    end;

    {---------- kontrola datuma izselitve -----------}
    procedure ZasediSobo(Vrsta,Soba : LongInt);
    begin
      with dmObracun do
        PostaviStatusSobe(TekociObrat,Vrsta,Soba, 1, false);
    end;

    procedure PostaviInverte;
    var
      M_Z : LongInt;
    begin
      with dmObracun do begin
        M_Z := $FF;
        if sqlPrij_prijALI_ZASEDA_LEZ.Value = 'D' then begin
          if SpolGosta(sqlPrij_prijGOST_ID.Value) = 'M' then
            M_Z := 0
          else
            M_Z := 1;
        end;

        Invert_Zasedi_ST(TekociObrat,
                         sqlPrijave_gib.FieldByName('VRSTA_PROSTORA').AsInteger,
                         sqlPrijave_gib.FieldByName('TIP_PROSTOR_ID').AsInteger,
                         sqlPrijave_gib.FieldByName('PROSTOR_ID').AsInteger,
                         Datum_prij_do, DatumDo,
                         1, 1, M_Z);
      end;
    end;

    procedure PreveriInPostaviDS_paketa;
    var
      Cena : Double;
      Kolicina : Integer;

      procedure VpisiDS_Premestitev;
      const
        CenaNic : Double = 0;
      var
        Pozicija : LongInt;
        Cena1_str,Cena2_str : string;
      begin
        with dmObracun do begin
          Pozicija := NovaPozicija;

          if sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger=VodilnaValuta_prm then begin
            str(Cena:16:5,   Cena1_str);
            str(CenaNic:16:5,Cena2_str);
          end
          else begin
            str(CenaNic:16:5,Cena1_str);
            str(Cena:16:5,   Cena2_str);
          end;

          dmSQL.Exec('insert into PREMESTITEV '+
                     '(PRIJAVA_ID,PREMESTITEV_ID,OBRAT_ID,STATUS,PRIJAVLJEN,IZPIS_DANE,NAC_OBR_STORITEV,'+
                      'DAT_ZAC,DAT_KON,VRSTA_PROSTORA,VRSTA_STORITVE,STORITEV_ID,CENIK_AI,'+
                      'KOLICINA,VALUTA_ID,CENA_SIT,CENA_VLT,OSEBA_ID,RECEPTOR_ID) '+
                     'values ('+IntToStr(sqlPrijave_gib.FieldByName('PRIJAVA_ID').AsInteger)+','+
                                IntToStr(Pozicija)+','+
                                IntToStr(sqlPrijave_gib.FieldByName('OBRAT_ID').AsInteger)+','+
                                #39+'N'+#39+',' + #39+'D'+#39+',' +
                                IntToStr(sqlPaket_ds.fieldbyname('IZPIS_DANE').AsInteger) +','+
                                '0' +','+
                                FormatSQLDateTime(Int(DatumDo))+','+
                                FormatSQLDateTime(Int(DatumDo))+','+
                               '0' +','+
                                IntToStr(sqlPaket_ds.fieldbyname('VRSTA_STORITVE').AsInteger)+','+
                                IntToStr(sqlPaket_ds.fieldbyname('STORITEV_ID').AsInteger)+','+
                                IntToStr(sqlPaket_ds.fieldbyname('SES_CENIK_AI').AsInteger)+','+
                                IntToStr(Kolicina{ sqlPaket_ds.fieldbyname('KOLICINA').AsInteger})+','+
                                IntToStr(sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger)+','+
                                Cena1_str+','+
                                Cena2_str+','+
                                IntToStr(sqlPrijave_gib.FieldByName('OBRAT_ID').AsInteger)+','+
                                IntToStr(TekocaOseba)+')', 'DBRECEPC');
        end;
      end;

    begin
      with dmObracun do begin
        sqlPaket_ds.Close;
        sqlPaket_ds.SQL.Clear;
        sqlPaket_ds.SQL.Add(KonvertSQL.Prevedi_SQL(
                            'select D.VRSTA_STORITVE,D.STORITEV_ID,P.KOLICINA PAKET, B.OBLIKA_PAKETA,'+
                                   '(D.KOLICINA/decode(nvl(P.KOLICINA,0),0,1,P.KOLICINA)) KOLICINA,D.SES_CENIK_AI,D.IZPIS_DANE,D.DOVOLJEN_POPUST '+
                            'from ( '+
                            'select VRSTA_STORITVE,STORITEV_ID,KOLICINA,SES_CENIK_AI,IZPIS_DANE,DOVOLJEN_POPUST '+
                            'from CENIK_SEST '+
                            'where CENIK_AI='+IntToStr(sqlPrijave_gib.FieldByName('CENIK_AI').AsInteger)+
                            '  and VRSTA_STORITVE>4 '+
                            ') D, '+
                            '( '+
                            'select KOLICINA '+
                            'from CENIK_SEST '+
                            'where CENIK_AI='+IntToStr(sqlPrijave_gib.FieldByName('CENIK_AI').AsInteger)+
                            '  and VRSTA_STORITVE=1 '+
                            ') P, '+
                            '( '+
                            'select STORITEV.OBLIKA_PAKETA '+
                            'from CENIK,STORITEV '+
                            'where CENIK_AI='+IntToStr(sqlPrijave_gib.FieldByName('CENIK_AI').AsInteger)+
                             ' and CENIK.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE '+
                             ' and CENIK.STORITEV_ID=STORITEV.STORITEV_ID '+
                            ') B '+
                            'where nvl(B.OBLIKA_PAKETA,0)=1 OR D.KOLICINA>=P.KOLICINA'));


                         {   'select D.VRSTA_STORITVE,D.STORITEV_ID,(D.KOLICINA/decode(nvl(P.KOLICINA,0),0,1,P.KOLICINA)) KOLICINA,D.SES_CENIK_AI,D.IZPIS_DANE,D.DOVOLJEN_POPUST '+
                            'from ( '+
                            'select VRSTA_STORITVE,STORITEV_ID,KOLICINA,SES_CENIK_AI,IZPIS_DANE,DOVOLJEN_POPUST '+
                            'from CENIK_SEST '+
                            'where CENIK_AI='+IntToStr(sqlPrijave_gib.FieldByName('CENIK_AI').AsInteger)+
                            '  and VRSTA_STORITVE>4 '+
                            ') D, '+
                            '( '+
                            'select KOLICINA '+
                            'from CENIK_SEST '+
                            'where CENIK_AI='+IntToStr(sqlPrijave_gib.FieldByName('CENIK_AI').AsInteger)+
                            '  and VRSTA_STORITVE=1 '+
                            ') P '+
                            'where D.KOLICINA>=P.KOLICINA'));  }
        sqlPaket_ds.Open;

        if not (sqlPaket_ds.EOF AND sqlPaket_ds.BOF) then begin
          while not sqlPaket_ds.EOF do begin

            Cena:=CenaSestavine(sqlPaket_ds.fieldbyname('SES_CENIK_AI').AsInteger,
                                sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger);
            Kolicina := sqlPaket_ds.fieldbyname('KOLICINA').AsInteger;


            if Odbitek_prm AND (Cena=0) then begin
              if (sqlPaket_ds.fieldbyname('PAKET').AsInteger > 1) AND
                 (sqlPaket_ds.fieldbyname('OBLIKA_PAKETA').AsInteger = 1) then begin
                {Cena := DolociPovpCenoPribitka(TekociObrat,sqlPrijave_gib.FieldByName('CENIK_AI').AsInteger,
                                               sqlPaket_ds.fieldbyname('VRSTA_STORITVE').AsInteger,
                                               sqlPaket_ds.fieldbyname('STORITEV_ID').AsInteger,
                                               sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger,
                                               sqlPaket_ds.fieldbyname('PAKET').AsInteger,
                                               Int(DatumDo));}
                Cena := CenaOdbitkaNaDan(TekociObrat,sqlPrijave_gib.FieldByName('CENIK_AI').AsInteger,
                                         sqlPaket_ds.fieldbyname('VRSTA_STORITVE').AsInteger,
                                         sqlPaket_ds.fieldbyname('STORITEV_ID').AsInteger,
                                         sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger,
                                         Int(DatumDo));
                Kolicina := 1;
              end
              else
                Cena := CenaOdbitkaNaDan(TekociObrat,sqlPrijave_gib.FieldByName('CENIK_AI').AsInteger,
                                         sqlPaket_ds.fieldbyname('VRSTA_STORITVE').AsInteger,
                                         sqlPaket_ds.fieldbyname('STORITEV_ID').AsInteger,
                                         sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger,
                                         Int(DatumDo));
            end;


            if (sqlPrijave_gib.FieldByName('POPUST_ID').AsInteger <> 0) AND
               (sqlPaket_ds.fieldbyname('DOVOLJEN_POPUST').AsInteger <> 1) then begin     {dovoljen popust}
              if sqlPrijave_gib.FieldByName('POPUST_ODS').AsFloat<>0 then
                Cena := Cena - (Cena*sqlPrijave_gib.FieldByName('POPUST_ODS').AsFloat/100);
            end;

            if sqlPrijave_gib.FieldByName('AG_POPUST_ODS').AsFloat<>0 then
              Cena := Cena - (Cena*sqlPrijave_gib.FieldByName('AG_POPUST_ODS').AsFloat/100);


            VpisiDS_Premestitev;

            sqlPaket_ds.Next;
          end;
        end;
        sqlPaket_ds.Close;
      end;
    end;

    procedure PopraviDatumIzselitve;
    begin
      with dmObracun do begin
        dmSQL.Exec('update PREMESTITEV set DAT_KON = '+FormatSQLDate(DatumDo) +
                   ' where PRIJAVA_ID='+IntToStr(sqlPrijave_gib.FieldByName('PRIJAVA_ID').AsInteger) +
                     ' and PREMESTITEV_ID='+IntToStr(sqlPrijave_gib.FieldByName('PREMESTITEV_ID').AsInteger), 'dbRecepc');

        if (sqlPrijave_gib.FieldByName('VRSTA_STORITVE').AsInteger = Bivanje) then begin
          if sqlPrijave_gib.FieldByName('VRSTA_PROSTORA').AsInteger = 0 then
            PostaviInverte;
          ZasediSobo(sqlPrijave_gib.FieldByName('VRSTA_PROSTORA').AsInteger,
                     sqlPrijave_gib.FieldByName('PROSTOR_ID').AsInteger);

          PreveriInPostaviDS_paketa;
        end;
      end;
    end;

    {---------- kontrola spremenjene cene -----------}
    function NimaPredplacila : boolean;
    begin
      Result := true;    { ni predplacila }

      if LomiCenik_prm then Exit;

      with dmObracun do
        if (sqlPrijave_gib.FieldByName('RACUN_ID_PLACILO').AsInteger <> 0) AND
           (sqlPrijave_gib.FieldByName('RACUN_ZAP_PLACILO').AsInteger <> 0) then begin

          dmSQL.Query('select DATUM_DO from RACUNI ' +
                      ' where RACUN_ID = '+IntToStr(sqlPrijave_gib['RACUN_ID_PLACILO'])+
                        ' and RACUN_ZAP = '+IntToStr(sqlPrijave_gib['RACUN_ZAP_PLACILO']), 'dbRecepc');
          if (not dmSQL.Prazno) then
            if Int(DatumDo) > dmSQL.SQL.FieldByName('DATUM_DO').AsDateTime then
              Result := true     { ni predplacila }
            else
              Result := false;    { obstaja predplacilo }

        end;
    end;

    function SpremembaDovoljena : boolean;
    begin
      Result := true;

      if dmObracun.sqlPrijave_gib.FieldByName('VRSTA_STORITVE').AsInteger = Bivanje then
        Result := dmObracun.sqlPrij_prij['FIKSNA_CENA'] <> 'D'
      else
        Result := true;
    end;

    function PotrebnaSpremembaZaradiCene : boolean;
    var
      PrvotnaCena : Double;
    begin
      with dmObracun do begin
        if (sqlPrijave_gib.FieldByName('POPUST_ODS').AsFloat <> 0) OR
           (sqlPrijave_gib.FieldByName('AG_POPUST_ODS').AsFloat <> 0) then   { èe je popust, prvotna cena ni jasna }
          PrvotnaCena := -1
        else if sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger = VodilnaValuta_prm then
          PrvotnaCena := sqlPrijave_gib.FieldByName('CENA_SIT').AsFloat
        else
          PrvotnaCena := sqlPrijave_gib.FieldByName('CENA_VLT').AsFloat;

        StariCenik_ai := sqlPrijave_gib.FieldByName('CENIK_AI').AsInteger;

        Result := SpremembaDovoljena AND
                  RazlicnaCena(sqlPrijave_gib.FieldByName('CENIK_AI').AsInteger,
                               sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger,Int(DatumOd),PrvotnaCena,
                               NoviCenik_ai,CenaStor) AND
                  NimaPredplacila;
      end;
    end;

    procedure PopraviInVstaviNoviZapis;

      procedure PopraviStariZapis;
      begin
        with dmObracun do begin
          dmSQL.Exec('update PREMESTITEV set DAT_KON = '+FormatSQLDate(DatumOd) +
                                          ', STATUS = ' +#39+'N'+#39 +
                     ' where PRIJAVA_ID='+IntToStr(sqlPrijave_gib.FieldByName('PRIJAVA_ID').AsInteger) +
                       ' and PREMESTITEV_ID='+IntToStr(sqlPrijave_gib.FieldByName('PREMESTITEV_ID').AsInteger), 'dbRecepc');
        end;
      end;

      procedure PreveriInPopraviDS_paketa;
      const
        CenaNic : Double = 0;
      var
        Novi_AI : LongInt;
        Cena : Double;
        Cena1_str,Cena2_str : string;
      begin
        with dmObracun do begin

          sqlPaket_ds.Close;
          sqlPaket_ds.SQL.Clear;
          sqlPaket_ds.SQL.Add('select VRSTA_STORITVE,STORITEV_ID,KOLICINA,IZPIS_DANE,SES_CENIK_AI,DOVOLJEN_POPUST '+
                              'from CENIK_SEST '+
                              'where CENIK_AI='+IntToStr(StariCenik_ai)+
                              ' and VRSTA_STORITVE>4');
          sqlPaket_ds.Open;

          if not (sqlPaket_ds.EOF AND sqlPaket_ds.BOF) then begin
            while not sqlPaket_ds.EOF do begin

              dmSQL.Query('select CENIK_SEST.VRSTA_STORITVE,CENIK_SEST.STORITEV_ID, '+
                                 'CENIK_SEST.SES_CENIK_AI,CENIK_SESTAV_VR.CENA '+
                           ' from CENIK_SEST,CENIK_SESTAV_VR '+
                           'where CENIK_SEST.CENIK_AI='+IntToStr(NoviCenik_ai)+
                            ' and CENIK_SEST.VRSTA_STORITVE='+IntToStr(sqlPaket_ds.fieldbyname('VRSTA_STORITVE').AsInteger)+
                            ' and CENIK_SEST.STORITEV_ID='+IntToStr(sqlPaket_ds.fieldbyname('STORITEV_ID').AsInteger)+
                            ' and CENIK_SEST.SES_CENIK_AI=CENIK_SESTAV_VR.SES_CENIK_AI '+
                            ' and CENIK_SESTAV_VR.VALUTA_ID='+IntToStr(sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger), 'dbRecepc');


              if (not dmSQL.Prazno) then begin
                Novi_AI := dmSQL.SQL.FieldByName('SES_CENIK_AI').AsInteger;
                Cena    := dmSQL.SQL.FieldByName('CENA').AsFloat;

                if (sqlPrijave_gib.FieldByName('POPUST_ID').AsInteger <> 0) AND
                   (sqlPaket_ds.fieldbyname('DOVOLJEN_POPUST').AsInteger <> 1) then begin     {dovoljen popust}
                  if sqlPrijave_gib.FieldByName('POPUST_ODS').AsFloat<>0 then
                    Cena := Cena - (Cena*sqlPrijave_gib.FieldByName('POPUST_ODS').AsFloat/100);
                end;

                if sqlPrijave_gib.FieldByName('AG_POPUST_ODS').AsFloat<>0 then
                  Cena := Cena - (Cena*sqlPrijave_gib.FieldByName('AG_POPUST_ODS').AsFloat/100);

                if sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger=VodilnaValuta_prm then begin
                  str(Cena:16:5,   Cena1_str);
                  str(CenaNic:16:5,Cena2_str);
                end
                else begin
                  str(CenaNic:16:5,Cena1_str);
                  str(Cena:16:5,   Cena2_str);
                end;

                if Odbitek_prm AND (Cena=0) then
                  dmSQL.Exec('update PREMESTITEV set CENIK_AI='+IntToStr(Novi_AI)+
                             ' where PRIJAVA_ID='+IntToStr(Prijava)+
                               ' and VRSTA_STORITVE='+IntToStr(sqlPaket_ds.fieldbyname('VRSTA_STORITVE').AsInteger)+
                               ' and STORITEV_ID='+IntToStr(sqlPaket_ds.fieldbyname('STORITEV_ID').AsInteger)+
                               ' and CENIK_AI='+IntToStr(sqlPaket_ds.fieldbyname('SES_CENIK_AI').AsInteger)+
                               ' and DAT_KON>='+FormatSQLDateTime(Int(DatumDo)), 'dbRecepc')
                else
                  dmSQL.Exec('update PREMESTITEV set CENIK_AI='+IntToStr(Novi_AI)+
                                                  ', CENA_SIT = '+Cena1_str+
                                                  ', CENA_VLT = '+Cena2_str+
                             ' where PRIJAVA_ID='+IntToStr(Prijava)+
                               ' and VRSTA_STORITVE='+IntToStr(sqlPaket_ds.fieldbyname('VRSTA_STORITVE').AsInteger)+
                               ' and STORITEV_ID='+IntToStr(sqlPaket_ds.fieldbyname('STORITEV_ID').AsInteger)+
                               ' and CENIK_AI='+IntToStr(sqlPaket_ds.fieldbyname('SES_CENIK_AI').AsInteger)+
                               ' and DAT_KON>='+FormatSQLDateTime(Int(DatumDo)), 'dbRecepc');
              end;

              sqlPaket_ds.Next;
            end;
          end;

          sqlPaket_ds.Close;
        end;
      end;

      procedure VstaviNoviZapis;
      const
        CenaNic : Double = 0;
      var
        CenaDajatev : Double;
        Pozicija : LongInt;
        Cena1_str,Cena2_str : string;
        DatumKon : TDateTime;
      begin
        with dmObracun do begin
          Pozicija := NovaPozicija;

          if (sqlPrijave_gib['STATUS'] = 'A') AND (sqlPrijave_gib['DAT_KON'] < Int(DatumDo)) then
            DatumKon := Int(DatumDo)
          else
            DatumKon := sqlPrijave_gib['DAT_KON'];

          if sqlPrijave_gib.FieldByName('POPUST_ODS').AsFloat <> 0 then begin
               {!! ne upostevaj dajatev !!}
            CenaDajatev := OsnovnaCenaDajatevIzBivanja(NoviCenik_ai,sqlPrijave_gib['VALUTA_ID']);
            CenaStor := CenaStor - ((CenaStor-CenaDajatev) * sqlPrijave_gib['POPUST_ODS'] / 100);
          end;

          if sqlPrijave_gib.FieldByName('AG_POPUST_ODS').AsFloat<>0 then
            CenaStor := CenaStor - (CenaStor*sqlPrijave_gib.FieldByName('AG_POPUST_ODS').AsFloat/100);

          if sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger=VodilnaValuta_prm then begin
            str(CenaStor:16:5, Cena1_str);
            str(CenaNic:16:5,  Cena2_str);
          end
          else begin
            str(CenaNic:16:5,  Cena1_str);
            str(CenaStor:16:5, Cena2_str);
          end;


          dmSQL.Exec('insert into PREMESTITEV '+
                     '(PRIJAVA_ID, PREMESTITEV_ID, OBRAT_ID, VRSTA_PROSTORA, TIP_PROSTOR_ID, PROSTOR_ID, STATUS,'+
                      'DAT_ZAC, DAT_KON, VRSTA_STORITVE, STORITEV_ID, CENIK_AI, CENA_SIT, CENA_VLT,'+
                      'JEZIKOVNA_SKUPINA, VALUTA_ID, POPUST_ID, POPUST_ODS, AG_POPUST_ID, AG_POPUST_ODS,'+
                      'DAT_PLACILO, PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV,'+
                      'RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, POGODBA_ID, OSEBA_ID, OBLIKA_STORITVE, OBROKI, RECEPTOR_ID)'+
                      '(select '+
                      'PRIJAVA_ID, '+IntToStr(Pozicija)+', OBRAT_ID, VRSTA_PROSTORA, TIP_PROSTOR_ID, PROSTOR_ID, '+
                      #39+sqlPrijave_gib['STATUS']+#39+','+
                      FormatSQLDateTime(Int(DatumOd))+','+
                      FormatSQLDateTime(Int(DatumKon))+','+
                      'VRSTA_STORITVE, STORITEV_ID, '+IntToStr(NoviCenik_ai)+', '+
                      Cena1_str+','+
                      Cena2_str+','+
                      'JEZIKOVNA_SKUPINA, VALUTA_ID, POPUST_ID, POPUST_ODS, AG_POPUST_ID, AG_POPUST_ODS,'+
                      'DAT_PLACILO, PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV,'+
                      'RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, POGODBA_ID, OSEBA_ID, OBLIKA_STORITVE, OBROKI, RECEPTOR_ID '+
                      '  from PREMESTITEV '+
                      ' where PRIJAVA_ID='+IntToStr(sqlPrijave_gib.FieldByName('PRIJAVA_ID').AsInteger) +
                        ' and PREMESTITEV_ID='+IntToStr(sqlPrijave_gib.FieldByName('PREMESTITEV_ID').AsInteger)+')', 'dbRecepc');
        end;
      end;

    begin
      with dmObracun do begin

        PopraviStariZapis;

        VstaviNoviZapis;

        if (sqlPrijave_gib.FieldByName('VRSTA_STORITVE').AsInteger = Bivanje) then
          PreveriInPopraviDS_paketa;
      end;
    end;

  begin            { ObdelajHotelStoritve }
    with dmObracun do begin
      sqlPrijave_gib.Close;
      sqlPrijave_gib.SQL.Clear;
      sqlPrijave_gib.SQL.Add(KonvertSQL.Prevedi_SQL(
                             'select PRIJAVA_ID, PREMESTITEV_ID, OBRAT_ID, VRSTA_PROSTORA, TIP_PROSTOR_ID, PROSTOR_ID, STATUS, DAT_ZAC, DAT_KON, '+
                                    'VRSTA_STORITVE, STORITEV_ID, CENIK_AI, CENA_SIT, CENA_VLT, VALUTA_ID, '+
                                    'POPUST_ID, POPUST_ODS, AG_POPUST_ODS, DAT_PLACILO, PRIJAVLJEN, KOLICINA, NAC_OBR_STORITEV, '+
                                    'RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, POGODBA_ID, OSEBA_ID, OBLIKA_STORITVE, OBROKI, RECEPTOR_ID '+
                             'from PREMESTITEV ' +
                             'where PRIJAVA_ID = ' + IntToStr(Prijava) +
                              ' and VRSTA_STORITVE in (3,4) ' + {IntToStr(Vrsta) +}
                              ' and PRIJAVLJEN = ' +#39+'D'+#39 +
                              ' and STATUS = ' +#39+'A'+#39));
      sqlPrijave_gib.Open;

      while not sqlPrijave_gib.EOF do begin

        if PotrebnaSpremembaZaradiCene then begin
          PopraviInVstaviNoviZapis;
        end
        else if (sqlPrijave_gib['STATUS'] = 'A') AND (sqlPrijave_gib['DAT_KON'] < Int(DatumDo)) then begin
          Datum_prij_do := Int(sqlPrijave_gib['DAT_KON']);
          PopraviDatumIzselitve;
        end;

        sqlPrijave_gib.Next;
      end;

      sqlPrijave_gib.Close;
    end;
  end;

  procedure ObdelajTrajajoceStoritve(Prijava : LongInt);
  var
    Bookmark : TBookmarkStr;
    NoviCenik_ai : LongInt;
    CenaStor : Double;
    Datum_prij_do : TDateTime;

    function NovaPozicija  : Integer;
    begin
      Result := 1;
      dmSQL.Query('select Max(PREMESTITEV_ID) as POZICIJA from PREMESTITEV'+
                  ' where PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then
        Result := dmSQL.SQL.FieldByName('POZICIJA').AsInteger + 1;
    end;

    {---------- kontrola datuma izselitve -----------}
    procedure PopraviDatumIzselitve;
    begin
      with dmObracun do begin
        dmSQL.Exec('update PREMESTITEV set DAT_KON = '+FormatSQLDate(DatumDo) +
                   ' where PRIJAVA_ID='+IntToStr(sqlPrijave_gib.FieldByName('PRIJAVA_ID').AsInteger) +
                     ' and PREMESTITEV_ID='+IntToStr(sqlPrijave_gib.FieldByName('PREMESTITEV_ID').AsInteger), 'dbRecepc');

      end;
    end;

    {---------- kontrola spremenjene cene -----------}
    function NimaPredplacila : boolean;
    begin
      Result := true;    { ni predplacila }

      with dmObracun do
        if (sqlPrijave_gib.FieldByName('RACUN_ID_PLACILO').AsInteger <> 0) AND
           (sqlPrijave_gib.FieldByName('RACUN_ZAP_PLACILO').AsInteger <> 0) then begin

          dmSQL.Query('select DATUM_DO from RACUNI ' +
                      ' where RACUN_ID = '+IntToStr(sqlPrijave_gib['RACUN_ID_PLACILO'])+
                        ' and RACUN_ZAP = '+IntToStr(sqlPrijave_gib['RACUN_ZAP_PLACILO']), 'dbRecepc');
          if (not dmSQL.Prazno) then
            if Int(DatumDo) > dmSQL.SQL.FieldByName('DATUM_DO').AsDateTime then
              Result := true     { ni predplacila }
            else
              Result := false;    { obstaja predplacilo }

        end;
    end;

    function SpremembaDovoljena : boolean;
    begin
      Result := true;

      Result := dmObracun.sqlPrij_prij['FIKSNA_CENA'] <> 'D';
    end;

    function PotrebnaSpremembaZaradiCene : boolean;
    var
      PrvotnaCena : Double;
    begin
      with dmObracun do begin
        if (sqlPrijave_gib.FieldByName('POPUST_ODS').AsFloat <> 0) OR
           (sqlPrijave_gib.FieldByName('AG_POPUST_ODS').AsFloat <> 0) then   { èe je popust, prvotna cena ni jasna }
          PrvotnaCena := -1
        else if sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger = VodilnaValuta_prm then
          PrvotnaCena := dmObracun.sqlPrijave_gib.FieldByName('CENA_SIT').AsFloat
        else
          PrvotnaCena := dmObracun.sqlPrijave_gib.FieldByName('CENA_VLT').AsFloat;

        Result := (sqlPrijave_gib.FieldByName('VRSTA_STORITVE').AsInteger <> Paketi) AND
                  ( (sqlPrijave_gib['STATUS'] = 'A') OR
                    ((sqlPrijave_gib['STATUS']<>'A') AND (sqlPrijave_gib['DAT_KON'] >= Int(DatumDo))) ) AND
                  SpremembaDovoljena AND
                  RazlicnaCena(sqlPrijave_gib.FieldByName('CENIK_AI').AsInteger,
                               sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger,Int(DatumOd),PrvotnaCena,
                               NoviCenik_ai,CenaStor) AND
                  NimaPredplacila;
      end;
    end;

    procedure PopraviInVstaviNoviZapis;

      procedure PopraviStariZapis;
      begin
        with dmObracun do begin
          dmSQL.Exec('update PREMESTITEV set DAT_KON = '+FormatSQLDate(DatumOd) +
                                          ', STATUS = ' +#39+'N'+#39 +
                     ' where PRIJAVA_ID='+IntToStr(sqlPrijave_gib.FieldByName('PRIJAVA_ID').AsInteger) +
                       ' and PREMESTITEV_ID='+IntToStr(sqlPrijave_gib.FieldByName('PREMESTITEV_ID').AsInteger), 'dbRecepc');
        end;
      end;

      procedure VstaviNoviZapis;
      const
        CenaNic : Double = 0;
      var
        CenaDajatev : Double;
        Pozicija : LongInt;
        Cena1_str,Cena2_str : string;
        DatumKon : TDateTime;
      begin
        with dmObracun do begin
          Pozicija := NovaPozicija;

          if (sqlPrijave_gib['STATUS'] = 'A') AND (sqlPrijave_gib['DAT_KON'] < Int(DatumDo)) then
            DatumKon := Int(DatumDo)
          else
            DatumKon := sqlPrijave_gib['DAT_KON'];

          if sqlPrijave_gib.FieldByName('POPUST_ODS').AsFloat <> 0 then begin
               {!! ne upostevaj dajatev !!}
            CenaDajatev := OsnovnaCenaDajatevIzBivanja(NoviCenik_ai,sqlPrijave_gib['VALUTA_ID']);
            CenaStor := CenaStor - ((CenaStor-CenaDajatev) * sqlPrijave_gib['POPUST_ODS'] / 100);
          end;

          if sqlPrijave_gib.FieldByName('AG_POPUST_ODS').AsFloat<>0 then
            CenaStor := CenaStor - (CenaStor*sqlPrijave_gib.FieldByName('AG_POPUST_ODS').AsFloat/100);

          if sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger=VodilnaValuta_prm then begin
            str(CenaStor:16:5, Cena1_str);
            str(CenaNic:16:5,  Cena2_str);
          end
          else begin
            str(CenaNic:16:5,  Cena1_str);
            str(CenaStor:16:5, Cena2_str);
          end;


          dmSQL.Exec('insert into PREMESTITEV '+
                     '(PRIJAVA_ID, PREMESTITEV_ID, OBRAT_ID, VRSTA_PROSTORA, TIP_PROSTOR_ID, PROSTOR_ID, STATUS,'+
                      'DAT_ZAC, DAT_KON, VRSTA_STORITVE, STORITEV_ID, CENIK_AI, CENA_SIT, CENA_VLT,'+
                      'JEZIKOVNA_SKUPINA, VALUTA_ID, POPUST_ID, POPUST_ODS, AG_POPUST_ID, AG_POPUST_ODS,'+
                      'DAT_PLACILO, PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV,'+
                      'RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, POGODBA_ID, OSEBA_ID, OBLIKA_STORITVE, '+
                      'OBROKI, KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V, RECEPTOR_ID)'+
                      '(select '+
                      'PRIJAVA_ID, '+IntToStr(Pozicija)+', OBRAT_ID, VRSTA_PROSTORA, TIP_PROSTOR_ID, PROSTOR_ID, '+
                      #39+sqlPrijave_gib['STATUS']+#39+','+
                      FormatSQLDateTime(Int(DatumOd))+','+
                      FormatSQLDateTime(Int(DatumKon))+','+
                      'VRSTA_STORITVE, STORITEV_ID, '+IntToStr(NoviCenik_ai)+', '+
                      Cena1_str+','+
                      Cena2_str+','+
                      'JEZIKOVNA_SKUPINA, VALUTA_ID, POPUST_ID, POPUST_ODS, AG_POPUST_ID, AG_POPUST_ODS,'+
                      'DAT_PLACILO, PRIJAVLJEN, KOLICINA, IZPIS_DANE, NAC_OBR_STORITEV,'+
                      'RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, POGODBA_ID, OSEBA_ID, OBLIKA_STORITVE, '+
                      'OBROKI, KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V, RECEPTOR_ID '+
                      '  from PREMESTITEV '+
                      ' where PRIJAVA_ID='+IntToStr(sqlPrijave_gib.FieldByName('PRIJAVA_ID').AsInteger) +
                        ' and PREMESTITEV_ID='+IntToStr(sqlPrijave_gib.FieldByName('PREMESTITEV_ID').AsInteger)+')', 'dbRecepc');
        end;
      end;

    begin
      with dmObracun do begin

        PopraviStariZapis;

        VstaviNoviZapis;
      end;
    end;

  begin            { ObdelajTrajajoceStoritve }
    with dmObracun do begin
      sqlPrijave_gib.Close;
      sqlPrijave_gib.SQL.Clear;
      sqlPrijave_gib.SQL.Add(KonvertSQL.Prevedi_SQL(
                             'select * ' +
                             'from PREMESTITEV ' +
                             'where PRIJAVA_ID = ' + IntToStr(Prijava) +
                              ' and (VRSTA_STORITVE = ' + IntToStr(Dodatne) +
                                ' OR VRSTA_STORITVE = ' + IntToStr(Zdr_stor) +
                                ' OR VRSTA_STORITVE = ' + IntToStr(Paketi) + ')' +
                              ' and NVL(OBLIKA_STORITVE,0) = 1 ' +
                              ' and PRIJAVLJEN = ' +#39+'D'+#39));
                              {' and STATUS = ' +#39+'A'+#39);}
      sqlPrijave_gib.Open;

      while not sqlPrijave_gib.EOF do begin

//  25.10.2021 - CENA TRAJAJOÈE DODATNE STORITVE SE NE SPREMINJA S SPREMEMBO CENIKA - razliène cene so zapisane že v premestitvi
//        if PotrebnaSpremembaZaradiCene then begin
//          PopraviInVstaviNoviZapis;
//        end
//        else
        if {false and {DodatnaKontrolaLomljenegaCenika_prm AND} PotrebnaSpremembaZaradiCene then begin
          PopraviInVstaviNoviZapis;
        end
        else
          if (sqlPrijave_gib['STATUS'] = 'A') AND (sqlPrijave_gib['DAT_KON'] < Int(DatumDo)) then begin
            Datum_prij_do := Int(sqlPrijave_gib['DAT_KON']);
            PopraviDatumIzselitve;
          end;

        sqlPrijave_gib.Next;
      end;

      sqlPrijave_gib.Close;
    end;
  end;

  procedure ObdelajPaketi_Storitve(Prijava : LongInt);
  var
    Cena,C1,C2 : Double;
    CenaSIT_str,CenaVLT_str : string;
    Cen_AI,Oblika : integer;
  begin          
    with dmObracun do begin
      sqlPrijave_gib.Close;
      sqlPrijave_gib.SQL.Clear;
      sqlPrijave_gib.SQL.Add(KonvertSQL.Prevedi_SQL(
                             'select PRIJAVA_ID, PREMESTITEV_ID, VRSTA_STORITVE, STORITEV_ID, POGODBA_ID, '+
                                    'CENIK_AI, OBLIKA_STORITVE, VALUTA_ID, POPUST_ODS, AG_POPUST_ODS, OBRAT_ID, DAT_ZAC '+
                              ' from PREMESTITEV '+
                             ' where OBLIKA_STORITVE = 1 '+
                               ' and VRSTA_STORITVE ='+IntToStr(Paketi)+
                               ' and STATUS='+#39+'A'+#39+
                               ' and PRIJAVA_ID = ' + IntToStr(Prijava) +
                               ' and PRIJAVLJEN = ' +#39+'D'+#39));
                              {' and STATUS = ' +#39+'A'+#39);}
      sqlPrijave_gib.Open;

      while not sqlPrijave_gib.EOF do begin


        Cena := CenaStoritveNaDan_Paket(sqlPrijave_gib.FieldByName('POGODBA_ID').AsInteger,
                                        sqlPrijave_gib.FieldByName('OBRAT_ID').AsInteger,
                                        sqlPrijave_gib.FieldByName('VRSTA_STORITVE').AsInteger,
                                        sqlPrijave_gib.FieldByName('STORITEV_ID').AsInteger,
                                        sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger,
                                        sqlPrijave_gib.FieldByName('DAT_ZAC').AsDateTime, DatumDo,
                                        Cen_AI, Oblika);

        if sqlPrijave_gib.FieldByName('AG_POPUST_ODS').AsFloat <> 0 then
          Cena := Cena * (100-sqlPrijave_gib.FieldByName('AG_POPUST_ODS').AsFloat) / 100;
        if sqlPrijave_gib.FieldByName('POPUST_ODS').AsFloat <> 0 then
          Cena := Cena * (100-sqlPrijave_gib.FieldByName('POPUST_ODS').AsFloat) / 100;

        if sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger=VodilnaValuta_prm then begin
          C1:=Cena;
          C2:=0;
        end
        else begin
          C1:=0;
          C2:=Cena;
        end;

        str(C1:15:5,CenaSIT_str);
        str(C2:15:5,CenaVLT_str);

        dmsql.Exec('update PREMESTITEV set CENA_SIT = '+CenaSIT_str+
                                        ', CENA_VLT = '+CenaVLT_str+
                                        ', CENIK_AI = '+IntToStr(Cen_AI)+
                                        ', DAT_KON = '+FormatSQLDate(DatumDo)+
                    ' where OBLIKA_STORITVE = 1 '+
                      ' and VRSTA_STORITVE = '+IntToStr(Paketi)+
                      ' and STORITEV_ID = '+IntToStr(sqlPrijave_gib.FieldByName('STORITEV_ID').AsInteger)+
                      ' and PREMESTITEV_ID = '+IntToStr(sqlPrijave_gib.FieldByName('PREMESTITEV_ID').AsInteger)+
                      ' and PRIJAVA_ID = '+IntToStr(Prijava), 'dbRecepc');


        sqlPrijave_gib.Next;
      end;

      sqlPrijave_gib.Close;
    end;
  end;


  procedure UpdateOdhod;
  begin
    with dmObracun do
      dmSQL.Exec('update PRIJAVA set DAT_ODH = '+FormatSQLDate(DatumDo) +
                                   ',DATUM_SPREMEMBE = '+FormatSQLDateTime(Now)+
                                   ',DATUM_ODHODA = '+FormatSQLDateTime(Int(DatumDo)+StrToTime('11:00:00'))+
                  ' where PRIJAVA_ID='+IntToStr(sqlPrij_prijPRIJAVA_ID.AsInteger), 'dbRecepc');

//    dmKronologija.VpisiKronologijo(0,TekocaOseba,Now,'OBR - Update prijave - P:'+IntToStr(dmObracun.sqlPrij_prijPRIJAVA_ID.AsInteger));


    if TiskajAkcija_prm then
      dmPremestitve.ObdelajAkcija_kuponi(3, dmObracun.sqlPrij_prijPRIJAVA_ID.AsInteger,
                                            Int(dmObracun.DatumOd), //dmObracun.sqlPrij_prijDAT_PRI.AsDateTime,
                                            Int(dmObracun.DatumDo), 0);


{$IFDEF HIT_GOST}
    if HIT_GOST_prm then
      try
        if (dmSQL.SQL.RowsAffected > 0) AND (dmObracun.sqlPrij_prijGOST_ID.Value > 0) then
          Sprejemna_Tabela(3,dmObracun.TekociObrat,
                           AppGlob.UporabniskoIme,
                           dmObracun.sqlPrij_prijGOST_ID.Value,
                           dmObracun.sqlPrij_prijDAT_PRI.AsDateTime, Int(dmObracun.DatumDo));
      except
      end;
{$ENDIF}
  end;

  procedure UpdateAktivniZapis;
  begin
    with dmObracun do begin
      sqlUpdateAktivni.Close;
      sqlUpdateAktivni.ParamByName('Obrat').AsInteger := dmObracun.TekociObrat;
      sqlUpdateAktivni.ParamByName('DatumOd').AsDateTime := Trunc(DatumOd);
      sqlUpdateAktivni.ParamByName('DatumDo').AsDateTime := Trunc(DatumDo);
      sqlUpdateAktivni.ParamByName('DatumDoMinusEna').AsDateTime := Trunc(DatumDo)-1;

      sqlUpdateAktivni.ExecSQL;
    end;
  end;

begin     { KontrolirajGoste }
  with dmObracun do begin
    sqlPrij_prij.Close;
    sqlPrij_prij.paramByName('Obrat').AsInteger:=dmObracun.TekociObrat;
    sqlPrij_prij.Open;

    if DnevneCene_prm then begin
      while not sqlPrij_prij.EOF do begin    // omeji samo na prijavam ki jih je potrebno podaljšati

        if sqlPrij_prij['DAT_ODH'] < Int(DatumDo) then   {popravi izselitev}
          UpdateOdhod;

        UpdateOdhod_Premestitev(sqlPrij_prijPRIJAVA_ID.AsInteger, sqlPrij_prijDAT_ODH.AsDateTime);

        ObdelajTrajajoceStoritve(sqlPrij_prijPRIJAVA_ID.AsInteger);

        sqlPrij_prij.Next;
      end;

      UpdateAktivniZapis;
    end

    else begin
      sqlPrij_prij.Close;
      sqlPrij_prij.paramByName('Obrat').AsInteger:=dmObracun.TekociObrat;
      sqlPrij_prij.Open;

      while not sqlPrij_prij.EOF do begin

        if sqlPrij_prij['DAT_ODH'] < Int(DatumDo) then   {popravi izselitev}
          UpdateOdhod;

        ObdelajHotelStoritve(sqlPrij_prijPRIJAVA_ID.AsInteger);
        ObdelajTrajajoceStoritve(sqlPrij_prijPRIJAVA_ID.AsInteger);
        //ObdelajPaketi_Storitve(sqlPrij_prijPRIJAVA_ID.AsInteger);

        sqlPrij_prij.Next;
      end;
    end;

    sqlPrij_prij.Close;
  end;
end;

{----------------------------------------------------------}

procedure ObdelajObracun;

  {---------- sintetika storitev --------------------------}
  function NovaPozicija : Integer;
  begin
    with dmObracun do begin
      Result := 1;
      dmSQL.Query('select Max(POZICIJA) as POZICIJA from SINT_STORITVE'+
                  ' where OBRAT_ID='+IntToStr(TekociObrat)+
                    ' and DATUM='+FormatSQLDate(DatumObracuna), 'dbRecepc');

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then
        Result := dmSQL.SQL.FieldByName('POZICIJA').AsInteger + 1;
    end;
  end;

  procedure VpisiStoritevVObracun(Dom_tuj,Kategor,TP,Vrsta,Sifra, Drz,Tip_g,Tip_p,Tip_pk,Skup,Pog_id,SM_id : LongInt; Cena,Koliko,Znesek : Double);
  var
    k_str,c_str,z_str : string;
    kol_old,znes_old : double;

    function ZapisObstaja : boolean;
    begin
      kol_old := 0;
      znes_old:= 0;

      Result := false;

      with dmObracun do begin
        if Vrsta >= Dodatne then     { dodatne storitve }
          dmSQL.Query('select POZICIJA,KOLICINA,ZNESEK from SINT_STORITVE'+
                      ' where OBRAT_ID='+IntToStr(TekociObrat)+
                        ' and DATUM='+FormatSQLDate(DatumObracuna)+
                        ' and DOMACI_TUJ='+IntToStr(Dom_tuj)+
                        ' and KATEGORIJA_ID ='+IntToStr(Kategor)+
                        ' and TIP_PROSTOR_ID ='+IntToStr(TP)+
                        ' and DRZAVA_ID ='+IntToStr(Drz)+
                        ' and TIP_GOST_ID ='+IntToStr(Tip_g)+
                        ' and TIP_PROGRAM_ID ='+IntToStr(Tip_p)+
                        ' and TIP_PK_ID ='+IntToStr(Tip_pk)+
                        ' and SKUPINA_ID ='+IntToStr(Skup)+
                        ' and POGODBA_ID ='+IntToStr(Pog_id)+
                        ' and STR_MESTO_ID ='+IntToStr(SM_id)+
                        ' and VRSTA_STORITVE='+IntToStr(Vrsta)+
                        ' and STORITEV_ID='+IntToStr(Sifra), 'dbRecepc')

        else                         { bivanje }
          dmSQL.Query('select POZICIJA,KOLICINA,ZNESEK from SINT_STORITVE'+
                      ' where OBRAT_ID='+IntToStr(TekociObrat)+
                        ' and DATUM='+FormatSQLDate(DatumObracuna)+
                        ' and DOMACI_TUJ='+IntToStr(Dom_tuj)+
                        ' and KATEGORIJA_ID ='+IntToStr(Kategor)+
                        ' and TIP_PROSTOR_ID ='+IntToStr(TP)+
                        ' and DRZAVA_ID ='+IntToStr(Drz)+
                        ' and TIP_GOST_ID ='+IntToStr(Tip_g)+
                        ' and TIP_PROGRAM_ID ='+IntToStr(Tip_p)+
                        ' and TIP_PK_ID ='+IntToStr(Tip_pk)+
                        ' and SKUPINA_ID ='+IntToStr(Skup)+
                        ' and POGODBA_ID ='+IntToStr(Pog_id)+
                        ' and STR_MESTO_ID ='+IntToStr(SM_id)+
                        ' and VRSTA_STORITVE='+IntToStr(Vrsta)+
                        ' and STORITEV_ID='+IntToStr(Sifra)+
                        ' and CENA='+c_str, 'dbRecepc');

        Result := (not dmSQL.Prazno) AND
                  (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0);

        if Result then begin
          kol_old := dmSQL.SQL.FieldByName('KOLICINA').AsFloat;
          znes_old:= dmSQL.SQL.FieldByName('ZNESEK').AsFloat;
        end;
      end;
    end;

    procedure PopraviVrednosti;
    var
      kol,cen,znes : Double;
    begin
      kol  := kol_old  + Koliko;
      znes := znes_old + Znesek;
      cen  := 0;

      if Vrsta >= Dodatne then begin   { dodatne storitve }
        if kol <> 0 then
          cen := znes / kol
        else
          cen := 0;

        str(cen:16:5,c_str);
      end;

      str(kol:16:5,k_str);
      str(znes:16:5,z_str);

      with dmObracun do begin
        if Vrsta >= Dodatne then     { dodatne storitve }
          dmSQL.Exec('update SINT_STORITVE set KOLICINA = '+k_str+
                                            ', ZNESEK = '+z_str+
                                            ', CENA = '+c_str+
                     ' where OBRAT_ID='+IntToStr(TekociObrat)+
                       ' and DATUM='+FormatSQLDate(DatumObracuna)+
                       ' and DOMACI_TUJ='+IntToStr(Dom_tuj)+
                       ' and KATEGORIJA_ID ='+IntToStr(Kategor)+
                       ' and TIP_PROSTOR_ID ='+IntToStr(TP)+
                       ' and DRZAVA_ID ='+IntToStr(Drz)+
                       ' and TIP_GOST_ID ='+IntToStr(Tip_g)+
                       ' and TIP_PROGRAM_ID ='+IntToStr(Tip_p)+
                       ' and TIP_PK_ID ='+IntToStr(Tip_pk)+
                       ' and SKUPINA_ID ='+IntToStr(Skup)+
                       ' and POGODBA_ID ='+IntToStr(Pog_id)+
                       ' and STR_MESTO_ID ='+IntToStr(SM_id)+
                       ' and VRSTA_STORITVE='+IntToStr(Vrsta)+
                       ' and STORITEV_ID='+IntToStr(Sifra), 'dbRecepc')

        else                         { bivanje }
          dmSQL.Exec('update SINT_STORITVE set KOLICINA = '+k_str+
                                            ', ZNESEK = '+z_str+
                     ' where OBRAT_ID='+IntToStr(TekociObrat)+
                       ' and DATUM='+FormatSQLDate(DatumObracuna)+
                       ' and DOMACI_TUJ='+IntToStr(Dom_tuj)+
                       ' and KATEGORIJA_ID ='+IntToStr(Kategor)+
                       ' and TIP_PROSTOR_ID ='+IntToStr(TP)+
                       ' and DRZAVA_ID ='+IntToStr(Drz)+
                       ' and TIP_GOST_ID ='+IntToStr(Tip_g)+
                       ' and TIP_PROGRAM_ID ='+IntToStr(Tip_p)+
                       ' and TIP_PK_ID ='+IntToStr(Tip_pk)+
                       ' and SKUPINA_ID ='+IntToStr(Skup)+
                       ' and POGODBA_ID ='+IntToStr(Pog_id)+
                       ' and STR_MESTO_ID ='+IntToStr(SM_id)+
                       ' and VRSTA_STORITVE='+IntToStr(Vrsta)+
                       ' and STORITEV_ID='+IntToStr(Sifra)+
                       ' and CENA='+c_str, 'dbRecepc');
      end;
    end;

    procedure VstaviNoviZapis;
    var
      Pozic : Integer;
      Tarifa : integer;
      Procent : Double;
      proc : string;
    begin
      with dmObracun do begin
        PodajTarifoInProcentStoritve(Vrsta,Sifra, Tarifa, Procent);
        str(Procent:16:5,proc);

        Pozic := NovaPozicija;

        dmSQL.Exec('insert into SINT_STORITVE '+
                   '(OBRAT_ID,DATUM,POZICIJA,DOMACI_TUJ,KATEGORIJA_ID,TIP_PROSTOR_ID,DRZAVA_ID,TIP_GOST_ID,TIP_PROGRAM_ID,TIP_PK_ID,SKUPINA_ID,POGODBA_ID,STR_MESTO_ID,VRSTA_STORITVE,STORITEV_ID,KOLICINA,CENA,ZNESEK,TARIFA_ID,DAVEK_PROC) '+
                   'values ('+IntToStr(TekociObrat)+','+
                              FormatSQLDate(DatumObracuna)+','+
                              IntToStr(Pozic)+','+
                              IntToStr(Dom_tuj)+','+
                              IntToStr(Kategor)+','+
                              IntToStr(TP)+','+
                              IntToStr(Drz)+','+
                              IntToStr(Tip_g)+','+
                              IntToStr(Tip_p)+','+
                              IntToStr(Tip_pk)+','+
                              IntToStr(Skup)+','+
                              IntToStr(Pog_id)+','+
                              IntToStr(SM_id)+','+
                              IntToStr(Vrsta)+','+
                              IntToStr(Sifra)+','+
                              k_str+','+
                              c_str+','+
                              z_str+','+
                              IntToStr(Tarifa)+','+
                              proc+')', 'dbRecepc');
      end;
    end;

  begin
    str(Koliko:13:2,k_str);
    str(Cena:16:5,c_str);
    str(Znesek:16:5,z_str);

    if Pog_id=0 then
      Pog_id := ind_cenik;

    if ZapisObstaja then
      PopraviVrednosti
    else
      VstaviNoviZapis;
  end;

  {---------- sintetika storitev --------------------------}


  procedure ZapisiNapako;
  var
    AsciiFile:TextFile;
  begin
    try
      if not FileExists(ExeFilePath+'OBRAC_ERR.TXT') then begin
        AssignFile(AsciiFile,ExeFilePath+'OBRAC_ERR.TXT');
        Rewrite(AsciiFile);
        system.Reset(AsciiFile);
        system.Append(AsciiFile);
        Write(AsciiFile,'[PARAMETRI]');
        Flush(AsciiFile);
        CloseFile(AsciiFile);
      end;

      with TIniFile.Create(ExeFilePath+'OBRAC_ERR.TXT') do begin
        WriteString('PARAMETRI','NAPAKA '+DateToStr(Date)+
                                ' - OBRAT '+IntToStr(dmObracun.TekociObrat)+
                                ' - CENIK_AI '+IntToStr(dmObracun.sqlPrijave_gib.FieldByName('CENIK_AI').AsInteger),
                                'ni OK');
        Free;
      end;

    except
    end;
  end;


  var
    Dom_tuj,Kategorija,Tip_prostora : LongInt;
    Drzava,Tip_gost,Tip_program,Tip_PK,Skupina,Pogodba_id,StrM : LongInt;

  function RazstaviZdrPaket(SM_paket, AI,Vrsta,Stor,Valuta, OblikaStor : integer;
                            C_SIT, C_VLT, KOL, ZNES : double) : boolean;
  var
    Cenik_ai,ValutaStor, C_ai, SM_id, SM, OblikaSt : integer;
    VredPaketa, Cena,Kolicina,Znesek,Popust : Double;
    OK : boolean;
    Konto, TipObrok : string;
  begin
    with dmObracun do begin
      Result := false;
      Cenik_ai := 0;

      try
        if (SM_paket <> 0) AND (SM_paket <> TekociObrat) then begin
          C_ai := AI_StoritveNaDan(IND_CENIK,SM_paket, Vrsta, Stor, DatumObracuna);
          if C_ai <> 0 then
            Cenik_ai := C_ai;
        end
        else begin
          C_ai := AI_StoritveNaDan(Pogodba_id, TekociObrat,
                                   Vrsta, Stor, DatumObracuna);
          if C_ai <> 0 then
            Cenik_ai := C_ai;
        end;

        if (Cenik_ai=0) AND (AI > 100) then
          Cenik_ai := AI;

        ValutaStor := Valuta;

        if ValutaStor <> VodilnaValuta_prm then
          VredPaketa := C_VLT {* KOL}
        else
          VredPaketa := C_SIT {* KOL};


        if Vrsta = Paketi then
          OblikaSt := OblikaStor
        else
          OblikaSt := -1;

        OK := false;
        if DS_SestavaCene_prm then begin
          sqlZdrPaket.SQL.Text := sqlD_P_osn.SQL.Text;

          sqlZdrPaket.Close;
          sqlZdrPaket.paramByName('C_Ai').AsInteger:=Cenik_ai;
          sqlZdrPaket.paramByName('Val_id').AsInteger:=ValutaStor;
          sqlZdrPaket.paramByName('VrPaket').AsFloat:=VredPaketa;
          sqlZdrPaket.paramByName('Tar_id').AsInteger:=0;
          sqlZdrPaket.paramByName('Oblika').AsInteger:=OblikaSt;
          sqlZdrPaket.Open;

          OK := not sqlZdrPaket.EOF;
        end;

        if (not OK) then begin

          sqlZdrPaket.SQL.Text := sqlZ_P_osn.SQL.Text;
          sqlZdrPaket.Close;
          sqlZdrPaket.paramByName('C_Ai').AsInteger:=Cenik_ai;
          sqlZdrPaket.paramByName('Val_id').AsInteger:=ValutaStor;
          sqlZdrPaket.paramByName('VrPaket').AsFloat:=VredPaketa;
          sqlZdrPaket.paramByName('Tar_id').AsInteger:=0;
          sqlZdrPaket.paramByName('Oblika').AsInteger:=OblikaSt;
          sqlZdrPaket.Open;

          OK := not sqlZdrPaket.EOF;
        end;

        if (not OK) AND (ValutaStor <> VodilnaValuta_prm) then begin
          ValutaStor := VodilnaValuta_prm;
          VredPaketa := C_SIT {* KOL};

          sqlZdrPaket.Close;
          sqlZdrPaket.paramByName('C_Ai').AsInteger:=Cenik_ai;
          sqlZdrPaket.paramByName('Val_id').AsInteger:=ValutaStor;
          sqlZdrPaket.paramByName('VrPaket').AsFloat:=VredPaketa;
          sqlZdrPaket.paramByName('Tar_id').AsInteger:=0;
          sqlZdrPaket.paramByName('Oblika').AsInteger:=OblikaSt;
          sqlZdrPaket.Open;

          OK := not sqlZdrPaket.EOF;
        end;


        if OK then begin

          while not sqlZdrPaket.EOF do begin

            if ValutaStor <> VodilnaValuta_prm then begin
              if C_VLT = 0 then
                Cena := Tolarska_Cena(0, sqlZdrPaketC_ZA_VPIS.AsFloat, ValutaStor, DatumObracuna)
              else
                Cena := sqlZdrPaketC_ZA_VPIS.AsFloat * C_SIT / C_VLT;
            end
            else
              Cena := sqlZdrPaketC_ZA_VPIS.AsFloat;

            Kolicina := sqlZdrPaketKOLICINA.AsInteger * KOL;

            Znesek := Kolicina * Cena;


            PostaviStrMestoStoritveKategor(TekociObrat,
                                           Kategorija,
                                           sqlZdrPaketVRSTA_STORITVE.AsInteger,
                                           sqlZdrPaketSTORITEV_ID.AsInteger,
                                           SM, Konto, TipObrok);
            if SM<>0 then
              SM_id := SM
            else
              SM_id := sqlPrijave_gib.FieldByName('OSEBA_ID').AsInteger;


            VpisiStoritevVObracun(Dom_tuj,Kategorija,Tip_prostora,
                                  sqlZdrPaketVRSTA_STORITVE.AsInteger,
                                  sqlZdrPaketSTORITEV_ID.AsInteger,
                                  Drzava,Tip_gost,Tip_program,Tip_PK,Skupina,Pogodba_id,SM_id,
                                  Cena, Kolicina, Znesek);

            sqlZdrPaket.Next;
          end;

          Result := true;
        end;

        sqlZdrPaket.Close;

      except
      end;
    end;
  end;


  procedure ObracunajStoritve;
//  var
//    Dom_tuj,Kategorija : LongInt;
//    Drzava,Tip_gost,Tip_program,Tip_PK,Skupina,Pogodba_id,StrM : LongInt;

    function SteviloDniNazaj : integer;
    begin
      Result := 0;

      with dmObracun do begin
        if (Recepcija_prm='PALACE') AND (sqlPrijave_gib.FieldByName('STALNOST').AsString = Status_id_OTROK) then
          Exit;

        if (sqlPrijave_gib.FieldByName('DATUM_PRIHODA').AsDateTime > DatumOd) AND
           (sqlPrijave_gib.FieldByName('DATUM_PRIHODA').AsDateTime < DatumDo) then begin

          Result := Trunc(DatumOd) - Trunc(sqlPrijave_gib.FieldByName('DAT_PRI').AsDateTime);

          if (Result > 0) AND                                    { kasnejši prihod in isti dan odjava }
             (sqlPrijave_gib.FieldByName('DAT_ODH').AsDateTime >= Int(DatumOd)) AND
             (sqlPrijave_gib.FieldByName('DAT_ODH').AsDateTime < Int(DatumDo)) then begin
            Dec(Result);
          end;
        end;
      end;
    end;

    procedure ObdelajHotelskeStoritve;
    var
      Kolicina,Cena,Znesek : Double;
      CenaBivanja, CenaSestavin : Double;
      Cenik_ai, DoVrste : LongInt;
      OsnCena, ProcPopravka, ZnesekPopravka, CenaDajatev : Double;
      OK : boolean;

      procedure ObdelajSestavino;
      var
        Datum : TDateTime;
        SifraTT : LongInt;
        CenaTT : Double;
        SM_id, SM, ItiDan : integer;
        Konto, TipObrok : string;

        function PodajPravoTaksoOK : boolean;
        var
          DatRojen : TDateTime;
          Year : Integer;
          OK,Oproscen : boolean;

          procedure PoisciOproscen;
          begin
            try
              with dmObracun do begin
                if OproscenJeTG_TP_prm = 0 then
                  dmsql.query('SELECT OPROSCEN FROM TIP_GOST WHERE TIP_GOST_ID='+IntToStr(sqlPrijave_gib.FieldByName('TIP_GOST_ID').AsInteger),'DBRECEPC')
                else
                  dmsql.query('SELECT OPROSCEN FROM TIP_PROGRAM WHERE TIP_PROGRAM_ID='+IntToStr(sqlPrijave_gib.FieldByName('TIP_PROGRAM_ID').AsInteger),'DBRECEPC');

                if not dmsql.Prazno then
                  Oproscen := dmsql.sql.fieldbyname('OPROSCEN').AsString = '1';
              end;
            except
            end;
          end;

        begin
          Result := false;
          OK := false;

          if CheckVkljucenaTT_prm AND (not TT_Vkljucena(Cenik_ai)) then
            Exit;


          with dmObracun do begin
            DatRojen := sqlPrijave_gib.FieldByName('DAT_ROJSTVA').AsDateTime;
            Year := Trunc((Date-DatRojen)/365);

            Oproscen := false;
            PoisciOproscen;


            sqlTaksa.First;
            while (not sqlTaksa.EOF) AND (not OK) do begin
              if (Oproscen AND ((sqlTaksaOPROSCEN.AsInteger=1)OR(sqlTaksaLETO_OD.AsInteger=999))) OR
                 ((Year >= sqlTaksaLETO_OD.AsInteger) AND
                  (Year <  sqlTaksaLETO_DO.AsInteger)) then begin

                SifraTT := sqlTaksaSTORITEV_ID.AsInteger;
                CenaTT  := sqlTaksaCENASTORITVE.AsFloat;

                if Oproscen then begin
                  if (sqlTaksaOPROSCEN.AsInteger=1) OR
                     (sqlTaksaLETO_OD.AsInteger=999) then
                    OK := true;
                end
                else
                  OK := true;

              end;

              sqlTaksa.next;
            end;
          end;

          Result := OK;
        end;

        function XtiDan(Iti, Kol : Integer) : integer;
        var
          I : integer;
        begin
          I := Iti;
          repeat
            Dec(I,Kol);
          until I <= Kol;

          if (Iti >= Kol) AND (Kol<>1) then  // podaljšani paket
            Result := Kol-I+1                // zamenjaj vrsti red --> postavi na zadnji dan
          else
            Result := I;
        end;

      begin
        with dmObracun,dmStor_Cenik do begin

          if sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger >= 5 then begin

            ItiDan := Trunc(sqlPrijave_gib.FieldByName('DAT_ZAC').AsDateTime) - Trunc(sqlPrijave_gib.FieldByName('DAT_PRI').AsDateTime) + 1;
            Cena := 0;

            sqlRazbijPaket_ID.Close;
            sqlRazbijPaket_ID.paramByName('C_AI').AsInteger:=Cenik_AI;
            sqlRazbijPaket_ID.paramByName('Val_id').AsInteger:=sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger;
            sqlRazbijPaket_ID.paramByName('VS').AsInteger:=sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger;
            sqlRazbijPaket_ID.paramByName('S_ID').AsInteger:=sqlCenik_ses.FieldByName('STORITEV_ID').AsInteger;
            sqlRazbijPaket_ID.Open;

            while not sqlRazbijPaket_ID.EOF do begin

              if (ItiDan = sqlRazbijPaket_IDN.AsInteger) OR
                 ((sqlRazbijPaket_IDPER_STAY.AsInteger=0) AND
                  (ItiDan>sqlRazbijPaket_IDKOL_PAKET.AsInteger) AND
                  (XtiDan(ItiDan,sqlRazbijPaket_IDKOL_PAKET.AsInteger) = sqlRazbijPaket_IDN.AsInteger)) then begin
                if (Proporc_Izravnava_prm) AND (sqlPrijave_gib.FieldByName('POPUST_ODS').AsFloat <> 0) then
                  Cena := Cena + (sqlRazbijPaket_IDX.AsInteger * (sqlRazbijPaket_IDCENA.AsFloat * (100-sqlPrijave_gib.FieldByName('POPUST_ODS').AsFloat)/100))
                else
                  Cena := Cena + (sqlRazbijPaket_IDX.AsInteger * sqlRazbijPaket_IDCENA.AsFloat);
              end;

              sqlRazbijPaket_ID.Next;
            end;

            if Cena <> 0 then begin

              if sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger <> VodilnaValuta_prm then begin

                if (sqlPrijave_gib.FieldByName('DAT_PLACILO').AsDateTime <> 0) AND
                   (not (PrenosEuro_prm AND (DatumObracuna >= EuroDatum_prm) AND (sqlPrijave_gib.FieldByName('DAT_PLACILO').AsDateTime < EuroDatum_prm) )) then
                  Datum := sqlPrijave_gib.FieldByName('DAT_PLACILO').AsDateTime
                else
                  Datum := DatumObracuna;  {Int(dmObracun.DatumDo);}

                Cena := Tolarska_Cena(0, Cena,
                                      sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger,
                                      Datum);
              end;


              CenaSestavin := CenaSestavin + Cena;
            end
            else
              Exit;
          end

          else begin

            Cena := sqlCenik_sesCENA.AsFloat;
//            Cena := CenaSestavine(sqlCenik_ses.FieldByName('SES_CENIK_AI').AsInteger,
//                                  sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger);

            if sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger <> VodilnaValuta_prm then begin

              if (sqlPrijave_gib.FieldByName('DAT_PLACILO').AsDateTime <> 0) AND
                 (not (PrenosEuro_prm AND (DatumObracuna >= EuroDatum_prm) AND (sqlPrijave_gib.FieldByName('DAT_PLACILO').AsDateTime < EuroDatum_prm) )) then
                Datum := sqlPrijave_gib.FieldByName('DAT_PLACILO').AsDateTime
              else
                Datum := DatumObracuna;  {Int(dmObracun.DatumDo);}

              Cena := Tolarska_Cena(0, Cena,
                                    sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger,
                                    Datum);
            end;


            if (sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger = prostor) then begin
//              Cena := Cena - ZnesekPopravka;  { sprememba samo na prostor }
              Cena := CenaBivanja - CenaSestavin;
            end

            else begin

              if (not Proporc_Izravnava_prm) OR (Recepcija_prm = 'LARIX') OR (Recepcija_prm = 'DELFIN') then begin
  //              if (sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger = prostor) then begin
  //                Cena := Cena - ZnesekPopravka;  { sprememba samo na prostor }
  //                Cena:= CenaBivanja - CenaSestavin;
  //              end;
              end
              else begin
                if (sqlPrijave_gib.FieldByName('POPUST_ODS').AsFloat <> 0) AND
                   (sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger <> Dajatve) AND
                   (sqlCenik_ses.FieldByName('DOVOLJEN_POPUST').AsInteger = 0) then
                  Cena := Cena * (100-sqlPrijave_gib.FieldByName('POPUST_ODS').AsFloat) / 100;


                if ProcPopravka = 100 then
                  Cena := 0
                else if ProcPopravka <> 0 then
                  Cena := Cena * ProcPopravka / 100;
              end;

              CenaSestavin := CenaSestavin + Cena;
            end;

          end;

          if Auto_TT_prm AND (sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger = prostor) then begin

            if PodajPravoTaksoOK then begin    { znižanje prostora in umetni vpis takse }
              Cena := Cena - CenaTT;
              Znesek := Kolicina * CenaTT;
              SaldoDneva := SaldoDneva + Znesek;

              SM_id := StrM;
              PostaviStrMestoStoritveKategor(TekociObrat,
                                             Kategorija,
                                             Dajatve, SifraTT,
                                             SM, Konto, TipObrok);
              if SM<>0 then
                SM_id := SM;

              VpisiStoritevVObracun(Dom_tuj,Kategorija,Tip_prostora, Dajatve, SifraTT,
                                    Drzava,Tip_gost,Tip_program,Tip_PK,Skupina,Pogodba_id,SM_id,
                                    CenaTT, Kolicina, Znesek);
            end;
          end;

          Znesek := Kolicina * Cena;
          SaldoDneva := SaldoDneva + Znesek;

          SM_id := StrM;
          PostaviStrMestoStoritveKategor(TekociObrat,
                                         Kategorija,
                                         sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger,
                                         sqlCenik_ses.FieldByName('STORITEV_ID').AsInteger,
                                         SM, Konto, TipObrok);
          if SM<>0 then
            SM_id := SM;

          if (sqlPrijave_gib.FieldByName('VRSTA_STORITVE').AsInteger = 3) AND
             (sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger = 2) then begin
            if TipObrok = 'Z' then begin
              if sqlPrijave_gib.FieldByName('KUHINJA_ID').AsInteger > 0 then
                SM_id := sqlPrijave_gib.FieldByName('KUHINJA_ID').AsInteger;
            end
            else if TipObrok = 'K' then begin
              if sqlPrijave_gib.FieldByName('KUHINJA_ID_K').AsInteger > 0 then
                SM_id := sqlPrijave_gib.FieldByName('KUHINJA_ID_K').AsInteger;
            end
            else if TipObrok = 'V' then begin
              if sqlPrijave_gib.FieldByName('KUHINJA_ID_V').AsInteger > 0 then
                SM_id := sqlPrijave_gib.FieldByName('KUHINJA_ID_V').AsInteger;
            end;
          end;


          VpisiStoritevVObracun(Dom_tuj,Kategorija,Tip_prostora,
                                sqlCenik_ses.FieldByName('VRSTA_STORITVE').AsInteger,
                                sqlCenik_ses.FieldByName('STORITEV_ID').AsInteger,
                                Drzava,Tip_gost,Tip_program,Tip_PK,Skupina,Pogodba_id,SM_id,
                                Cena, Kolicina, Znesek);
        end;
      end;

      function JePaketDS_obdelan : boolean;
      begin
        Result := false;
        dmSQL.Query('select count(1) CNT '+
                    ' from PREMESTITEV PR '+
                         ' inner join CENIK_SEST CS on CS.CENIK_AI = PR.CENIK_AI and CS.VRSTA_STORITVE>=5 '+
                         ' inner join PREMESTITEV PRDS on PRDS.PRIJAVA_ID = PR.PRIJAVA_ID '+
                                                    ' and PRDS.CENIK_AI = CS.SES_CENIK_AI '+
                                                    ' and PRDS.DAT_ZAC = PR.DAT_KON '+
                   ' where PR.CENIK_AI = '+IntToStr(Cenik_ai) +
                    // ' and PR.DAT_ZAC = DatumObracuna
                     ' and PR.PRIJAVA_ID='+IntToStr(dmObracun.sqlPrijave_gib.FieldByName('PRIJAVA_ID').AsInteger), 'dbRecepc');

        if (not dmSQL.Prazno) AND
           (dmSQL.SQL.FieldByName('CNT').AsInteger<>0) then
          Result := true;
      end;



    begin
      with dmObracun,dmStor_Cenik do begin
        Kolicina := ObracunskihDni + SteviloDniNazaj;

        Cenik_ai := sqlPrijave_gib.FieldByName('CENIK_AI').AsInteger;
        OsnCena := 0;
        ProcPopravka := 0;
        ZnesekPopravka := 0;
        CenaDajatev := 0;
        OK := false;

        if DnevneCene_prm then begin
          with dmStor_cenik do begin
            sqlCena_dnevni.Close;
            sqlCena_dnevni.paramByName('PogId').AsInteger:=sqlPrijave_gib.FieldByName('POGODBA_ID').AsInteger;
            sqlCena_dnevni.paramByName('ObrId').AsInteger:=TekociObrat;
            sqlCena_dnevni.ParamByName('VS').AsInteger := sqlPrijave_gib.FieldByName('VRSTA_STORITVE').AsInteger;
            sqlCena_dnevni.ParamByName('Sid').AsInteger := sqlPrijave_gib.FieldByName('STORITEV_ID').AsInteger;
            sqlCena_dnevni.ParamByName('ValId').AsInteger := sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger;
            sqlCena_dnevni.ParamByName('TP_id').AsInteger := sqlPrijave_gib.FieldByName('TIP_PROSTOR_ID').AsInteger;
            sqlCena_dnevni.paramByName('Datum').AsDateTime:=DatumObracuna;
//            sqlCena_dnevni.paramByName('DatPak').AsDateTime:=DatumObracuna;
            sqlCena_dnevni.Open;
            if not (sqlCena_dnevni.Eof AND sqlCena_dnevni.Bof) then begin
              OK := true;
              OsnCena := sqlCena_dnevniCENA_SIT.AsFloat;
              Cenik_ai := sqlCena_dnevniCENIK_AI.AsInteger;
            end;
          end;
        end;

        if not OK then begin
          if not CenaHotelBivanjaNaDan(sqlPrijave_gib.FieldByName('CENIK_AI').AsInteger,
                                         sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger, OsnCena) then begin

            OsnCena := CenaHotelStoritveNaDan(IND_CENIK,TekociObrat,
                                              sqlPrijave_gib.FieldByName('VRSTA_STORITVE').AsInteger,
                                              sqlPrijave_gib.FieldByName('STORITEV_ID').AsInteger,
                                              sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger,
                                              sqlPrijave_gib.FieldByName('DATUM_PRIHODA').AsDateTime,
                                              Cenik_ai);
          end;
        end;


        if Cenik_ai = 0 then begin
          ZapisiNapako;
          Cenik_ai := sqlPrijave_gib.FieldByName('CENIK_AI').AsInteger;
        end

        else begin
        {if Cenik_ai <> 0 then begin}

          if sqlPrijave_gib.FieldByName('POPUST_ODS').AsFloat <> 0 then begin
            CenaDajatev := OsnovnaCenaDajatevIzBivanja(Cenik_ai,sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger);
            OsnCena := OsnCena - CenaDajatev;
            if sqlPrijave_gib.FieldByName('POPUST_ODS').AsFloat<>100 then begin
              ZnesekPopravka := OsnCena * (sqlPrijave_gib.FieldByName('POPUST_ODS').AsFloat) / 100;
              OsnCena := OsnCena * (100-sqlPrijave_gib.FieldByName('POPUST_ODS').AsFloat) / 100;
            end
            else begin
              ZnesekPopravka := OsnCena;
              OsnCena := 0;
            end;
            OsnCena := OsnCena + CenaDajatev;

            if sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger <> VodilnaValuta_prm then
              ZnesekPopravka := Tolarska_Cena(0, ZnesekPopravka,
                                              sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger,
                                              DatumObracuna);
          end;


          if sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger = VodilnaValuta_prm then begin
            if (ABS(OsnCena - sqlPrijave_gib.FieldByName('CENA_SIT').AsFloat)>0.0001) AND (OsnCena <> 0) then begin
//            if (OsnCena <> sqlPrijave_gib.FieldByName('CENA_SIT').AsFloat) AND (OsnCena <> 0) then begin
              if sqlPrijave_gib.FieldByName('CENA_SIT').AsFloat = 0 then
                ProcPopravka := 100
              else
                ProcPopravka := sqlPrijave_gib.FieldByName('CENA_SIT').AsFloat / OsnCena * 100;
              ZnesekPopravka := ZnesekPopravka + (OsnCena- sqlPrijave_gib.FieldByName('CENA_SIT').AsFloat);
            end
            else
              ProcPopravka := 0;
          end
          else begin
            if (OsnCena <> sqlPrijave_gib.FieldByName('CENA_VLT').AsFloat) AND (OsnCena <> 0) then begin
              if sqlPrijave_gib.FieldByName('CENA_VLT').AsFloat = 0 then
                ProcPopravka := 100
              else
                ProcPopravka := sqlPrijave_gib.FieldByName('CENA_VLT').AsFloat / OsnCena * 100;
              ZnesekPopravka := ZnesekPopravka + Tolarska_Cena(0, (OsnCena- sqlPrijave_gib.FieldByName('CENA_VLT').AsFloat),
                                                               sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger,
                                                               DatumObracuna);
            end
            else
              ProcPopravka := 0;
          end;
        end;

        // Preveri ali je DS_paketa že zapisana na premetitvi
        // if JE then DoVrste = Dajatve else 99

        if JePaketDS_obdelan then
          DoVrste := Dajatve
        else
          DoVrste := 99;

        sqlCenik_ses.Close;
        sqlCenik_ses.paramByName('CenikAi').AsInteger:=Cenik_ai {sqlPrijave_gib.FieldByName('CENIK_AI').AsInteger};
        sqlCenik_ses.paramByName('OdVrste').AsInteger:=Prostor;
        sqlCenik_ses.paramByName('DoVrste').AsInteger:=DoVrste;
        sqlCenik_ses.paramByName('Val').AsInteger:=sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger;
        sqlCenik_ses.Open;

        CenaBivanja := sqlPrijave_gib.FieldByName('CENA_SIT').AsFloat;
        if sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger <> VodilnaValuta_prm then
          CenaBivanja := Tolarska_Cena(0, CenaBivanja,
                                          sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger,
                                          DatumObracuna);
        CenaSestavin := 0;


        while not sqlCenik_ses.EOF do begin

          ObdelajSestavino;

          sqlCenik_ses.Next;
        end;
        sqlCenik_ses.Close;
      end;
    end;

    procedure ObdelajTuristicnoTakso;
    var
      Kolicina,Cena,Znesek : Double;
      SM_id, SM, SM_paketa : integer;
      Konto, TipObrok : string;
      OK : boolean;
    begin
      with dmObracun do begin
        if Auto_TT_prm AND CheckVkljucenaTT_prm AND
           (sqlPrijave_gib.FieldByName('VRSTA_STORITVE').AsInteger = dajatve) AND
           (sqlPrijave_gib.FieldByName('STORITEV_ID').AsInteger = SifraTT_Vkljuc_prm) then
          Exit;

        Kolicina := ObracunskihDni + SteviloDniNazaj;

        Cena := Tolarska_Cena(sqlPrijave_gib.FieldByName('CENA_SIT').AsFloat,
                              sqlPrijave_gib.FieldByName('CENA_VLT').AsFloat,
                              sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger,
                              DatumObracuna);
        Znesek := Kolicina * Cena;
        SaldoDneva := SaldoDneva + Znesek;


//---------
        if JeSestavljenaStoritev(sqlPrijave_gib.FieldByName('VRSTA_STORITVE').AsInteger,
                                 sqlPrijave_gib.FieldByName('STORITEV_ID').AsInteger, SM_paketa) then
          OK := RazstaviZdrPaket(SM_paketa,
                                 sqlPrijave_gib.FieldByName('CENIK_AI').AsInteger,
                                 sqlPrijave_gib.FieldByName('VRSTA_STORITVE').AsInteger,
                                 sqlPrijave_gib.FieldByName('STORITEV_ID').AsInteger,
                                 sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger,
                                 1 {trajajoèa},
                                 sqlPrijave_gib.FieldByName('CENA_SIT').AsFloat,
                                 sqlPrijave_gib.FieldByName('CENA_VLT').AsFloat,
                                 Kolicina,
                                 Znesek)
        else
          OK := false;
//---------

        if not OK then begin

          SM_id := StrM;

          PostaviStrMestoStoritveKategor(TekociObrat,
                                         Kategorija,
                                         sqlPrijave_gib.FieldByName('VRSTA_STORITVE').AsInteger,
                                         sqlPrijave_gib.FieldByName('STORITEV_ID').AsInteger,
                                         SM, Konto, TipObrok);
          if SM<>0 then
            SM_id := SM;

          VpisiStoritevVObracun(Dom_tuj,Kategorija,Tip_prostora,
                                sqlPrijave_gib.FieldByName('VRSTA_STORITVE').AsInteger,
                                sqlPrijave_gib.FieldByName('STORITEV_ID').AsInteger,
                                Drzava,Tip_gost,Tip_program,Tip_PK,Skupina,Pogodba_id,SM_id,
                                Cena, Kolicina, Znesek);
        end;
      end;
    end;

  begin       { ObracunajStoritve }
    with dmObracun do begin
      if Auto_TT_prm then begin
        sqlTaksa.Close;
        sqlTaksa.paramByName('Valuta').AsInteger:=VodilnaValuta_prm;
        sqlTaksa.paramByName('Obr').AsInteger:=TekociObrat;
        sqlTaksa.paramByName('Pog').AsInteger:=IND_CENIK;
        sqlTaksa.paramByName('Vrsta').AsInteger:=Dajatve;
        sqlTaksa.Open;
      end;

      sqlPrijave_gib.Close;
      sqlPrijave_gib.SQL.Clear;
      {sqlPrijave_gib.SQL.Add('select PRIJAVA_ID,VRSTA_STORITVE,STORITEV_ID,CENIK_AI,CENA_SIT,CENA_VLT,VALUTA_ID,POPUST_ODS,DAT_PLACILO ' +
                             'from PREMESTITEV ' +
                             'where OBRAT_ID = ' + IntToStr(TekociObrat) +
                              ' and PRIJAVLJEN <> ' +#39+'S'+#39+
                              ' and STATUS = ' +#39+'A'+#39+
                              ' and (VRSTA_STORITVE = ' + IntToStr(Bivanje) +
                                ' OR VRSTA_STORITVE = ' + IntToStr(Dajatve) + ')' +
                              ' and DAT_KON >= '+FormatSQLDate(Int(DatumDo))+
                              ' and DAT_ZAC <  '+FormatSQLDate(Int(DatumDo)));}

      sqlPrijave_gib.SQL.Add(KonvertSQL.Prevedi_SQL(
                             'select PREMESTITEV.PRIJAVA_ID,'+
                                    'PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,PREMESTITEV.CENIK_AI,PREMESTITEV.POGODBA_ID,'+
                                    'PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VALUTA_ID,PREMESTITEV.OSEBA_ID,'+
                                    'PREMESTITEV.POPUST_ODS,PREMESTITEV.AG_POPUST_ODS,PREMESTITEV.DAT_PLACILO,PREMESTITEV.DAT_ZAC, '+
                                    'PRIJAVA.TIP_GOST_ID,PRIJAVA.TIP_PROGRAM_ID,PRIJAVA.TIP_PK_ID,GOST.DAT_ROJSTVA,GOST.STALNOST,GOST.TIP_GOST,GOST.DRZAVA_ID,'+
                                    'PRIJAVA.DAT_PRI,PRIJAVA.DAT_ODH,PRIJAVA.DATUM_PRIHODA,PRIJAVA.SKUPINA_ID,PREMESTITEV.TIP_PROSTOR_ID,'+
                                    'PREMESTITEV.KUHINJA_ID, PREMESTITEV.KUHINJA_ID_K, PREMESTITEV.KUHINJA_ID_V '+
                             'from PREMESTITEV,PRIJAVA,GOST ' +
                             'where PREMESTITEV.OBRAT_ID = ' + IntToStr(TekociObrat) +
                              ' and PRIJAVA.OBRAT_ID = PREMESTITEV.OBRAT_ID ' +
                              ' and PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID ' +
                              ' and GOST.GOST_ID = PRIJAVA.GOST_ID ' +
                              ' and PRIJAVA.PRIJAVLJEN <> ' +#39+'S'+#39+
                              ' and PREMESTITEV.PRIJAVLJEN <> ' +#39+'S'+#39+
                              ' and PREMESTITEV.STATUS = ' +#39+'A'+#39+
                              ' and (PREMESTITEV.VRSTA_STORITVE = ' + IntToStr(Bivanje) +
                                ' OR PREMESTITEV.VRSTA_STORITVE = ' + IntToStr(Dajatve) + ')' +
                              ' and ((PRIJAVA.DAT_ODH >= '+FormatSQLDate(Int(DatumDo))+ ' and '+
                                     'PRIJAVA.DAT_PRI <  '+FormatSQLDate(Int(DatumDo))+') OR '+
                                    '(PRIJAVA.DAT_ODH < '+FormatSQLDate(Int(DatumDo))+ ' and '+
	                             'PRIJAVA.DATUM_PRIHODA > '+FormatSQLDateTime(DatumOd)+'))'));

                              {' and PREMESTITEV.DAT_KON >= '+FormatSQLDate(Int(DatumDo))+
                               ' and PREMESTITEV.DAT_ZAC <  '+FormatSQLDate(Int(DatumDo)) ));}



      sqlPrijave_gib.Open;

      while not sqlPrijave_gib.EOF do begin

        {if ObstajaGost_JeDomaci_Tuj(sqlPrijave_gib.FieldByName('PRIJAVA_ID').AsInteger,Dom_tuj) then begin}
          if (sqlPrijave_gib.FieldByName('TIP_GOST').AsString = 'D') OR
             (sqlPrijave_gib.FieldByName('DRZAVA_ID').AsInteger = DrzavaDomaci_prm) OR
             ((not Prevedi_prm) AND (not PrevediAll_prm) AND (sqlPrijave_gib.FieldByName('DRZAVA_ID').AsInteger = 705)) then
            Dom_tuj := 0
          else
            Dom_tuj := 1;

          //Kategorija := KategorajaProstoraGosta(sqlPrijave_gib.FieldByName('PRIJAVA_ID').AsInteger);
          if not Kategoraja_TipProstora_Gosta(sqlPrijave_gib.FieldByName('PRIJAVA_ID').AsInteger,
                                              Kategorija, Tip_prostora) then begin
            Kategorija := Kat_ProstiRac_prm;
            Tip_prostora := 0;
          end;
          Drzava     := sqlPrijave_gib.FieldByName('DRZAVA_ID').AsInteger;
          Tip_gost   := sqlPrijave_gib.FieldByName('TIP_GOST_ID').AsInteger;
          Tip_program:= sqlPrijave_gib.FieldByName('TIP_PROGRAM_ID').AsInteger;
          Tip_PK     := sqlPrijave_gib.FieldByName('TIP_PK_ID').AsInteger;
          Pogodba_id := sqlPrijave_gib.FieldByName('POGODBA_ID').AsInteger;
          Skupina    := sqlPrijave_gib.FieldByName('SKUPINA_ID').AsInteger;
          StrM       := sqlPrijave_gib.FieldByName('OSEBA_ID').AsInteger;

          if sqlPrijave_gib.FieldByName('VRSTA_STORITVE').AsInteger = Bivanje then
            ObdelajHotelskeStoritve
          else
            ObdelajTuristicnoTakso;
        {end;}

        sqlPrijave_gib.Next;
      end;

      sqlPrijave_gib.Close;
      sqlTaksa.Close;
    end;
  end;



  procedure ObracunajTrajajoceStoritve;
//  var
//    Dom_tuj,Kategorija : LongInt;
//    Drzava,Tip_gost,Tip_program,Tip_PK,Skupina,Pogodba_id,StrM : LongInt;

    procedure ObdelajTrajajoceStoritve;
    var
      Kolicina,Cena,Znesek : Double;
      SM_id, SM, SM_paketa : integer;
      OK : boolean;
      Konto, TipObrok : string;
    begin
      with dmObracun do begin
        Kolicina := ObracunskihDni;
        Cena := Tolarska_Cena(sqlPrijave_gib.FieldByName('CENA_SIT').AsFloat,
                              sqlPrijave_gib.FieldByName('CENA_VLT').AsFloat,
                              sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger,
                              DatumObracuna);
        Znesek := Kolicina * Cena;
        SaldoDneva := SaldoDneva + Znesek;

//---------
        if JeSestavljenaStoritev(sqlPrijave_gib.FieldByName('VRSTA_STORITVE').AsInteger,
                                 sqlPrijave_gib.FieldByName('STORITEV_ID').AsInteger, SM_paketa) then
          OK := RazstaviZdrPaket(SM_paketa,
                                 sqlPrijave_gib.FieldByName('CENIK_AI').AsInteger,
                                 sqlPrijave_gib.FieldByName('VRSTA_STORITVE').AsInteger,
                                 sqlPrijave_gib.FieldByName('STORITEV_ID').AsInteger,
                                 sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger,
                                 1 {trajajoèa},
                                 sqlPrijave_gib.FieldByName('CENA_SIT').AsFloat,
                                 sqlPrijave_gib.FieldByName('CENA_VLT').AsFloat,
                                 Kolicina,
                                 Znesek)
        else
          OK := false;
//---------

        if not OK then begin

          SM_id := StrM;

          if sqlPrijave_gib.FieldByName('VRSTA_STORITVE').AsInteger = 5 then begin
            PostaviStrMestoStoritveKategor(TekociObrat,
                                           Kategorija,
                                           sqlPrijave_gib.FieldByName('VRSTA_STORITVE').AsInteger,
                                           sqlPrijave_gib.FieldByName('STORITEV_ID').AsInteger,
                                           SM, Konto, TipObrok);
            if SM<>0 then
              SM_id := SM;
          end;

          VpisiStoritevVObracun(Dom_tuj,Kategorija,Tip_prostora,
                                sqlPrijave_gib.FieldByName('VRSTA_STORITVE').AsInteger,
                                sqlPrijave_gib.FieldByName('STORITEV_ID').AsInteger,
                                Drzava,Tip_gost,Tip_program,Tip_PK,Skupina,Pogodba_id,SM_id,
                                Cena, Kolicina, Znesek);
        end;
      end;
    end;

  begin       { ObracunajTrajajoceStoritve }
    with dmObracun do begin
      sqlPrijave_gib.Close;
      sqlPrijave_gib.SQL.Clear;
      sqlPrijave_gib.SQL.Add(KonvertSQL.Prevedi_SQL(
                             'select PREMESTITEV.PRIJAVA_ID,'+
                                    'PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,PREMESTITEV.CENIK_AI,PREMESTITEV.POGODBA_ID,'+
                                    'PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VALUTA_ID,PREMESTITEV.OSEBA_ID,'+
                                    'PREMESTITEV.POPUST_ODS,PREMESTITEV.AG_POPUST_ODS,PREMESTITEV.DAT_PLACILO,'+
                                    'PRIJAVA.TIP_GOST_ID,PRIJAVA.TIP_PROGRAM_ID,PRIJAVA.TIP_PK_ID,PRIJAVA.SKUPINA_ID, GOST.TIP_GOST,GOST.DRZAVA_ID '+
                             'from PREMESTITEV,PRIJAVA,GOST ' +
                             'where GOST.GOST_ID = PRIJAVA.GOST_ID ' +
                              ' and PRIJAVA.OBRAT_ID = PREMESTITEV.OBRAT_ID ' +
                              ' and PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID ' +
                              ' and PREMESTITEV.OBRAT_ID = ' + IntToStr(TekociObrat) +
                              ' and PREMESTITEV.PRIJAVLJEN <> ' +#39+'S'+#39+
                              ' and PREMESTITEV.VRSTA_STORITVE >= ' + IntToStr(Dodatne) +
                              ' and NVL(PREMESTITEV.OBLIKA_STORITVE,0) = 1 ' +
                              ' and PREMESTITEV.DAT_KON >= '+FormatSQLDate(Int(DatumDo))+
                              ' and PREMESTITEV.DAT_ZAC <  '+FormatSQLDate(Int(DatumDo))));
      sqlPrijave_gib.Open;

      while not sqlPrijave_gib.EOF do begin

        {if ObstajaGost_JeDomaci_Tuj(sqlPrijave_gib.FieldByName('PRIJAVA_ID').AsInteger,Dom_tuj) then begin}
          if (sqlPrijave_gib.FieldByName('TIP_GOST').AsString = 'D') OR
             (sqlPrijave_gib.FieldByName('DRZAVA_ID').AsInteger = DrzavaDomaci_prm) OR
             ((not Prevedi_prm) AND (not PrevediAll_prm) AND (sqlPrijave_gib.FieldByName('DRZAVA_ID').AsInteger = 705)) then
            Dom_tuj := 0
          else
            Dom_tuj := 1;

          //Kategorija := KategorajaProstoraGosta(sqlPrijave_gib.FieldByName('PRIJAVA_ID').AsInteger);
          if not Kategoraja_TipProstora_Gosta(sqlPrijave_gib.FieldByName('PRIJAVA_ID').AsInteger,
                                              Kategorija, Tip_prostora) then begin
            Kategorija := Kat_ProstiRac_prm;
            Tip_prostora := 0;
          end;
          Drzava     := sqlPrijave_gib.FieldByName('DRZAVA_ID').AsInteger;
          Tip_gost   := sqlPrijave_gib.FieldByName('TIP_GOST_ID').AsInteger;
          Tip_program:= sqlPrijave_gib.FieldByName('TIP_PROGRAM_ID').AsInteger;
          Tip_PK     := sqlPrijave_gib.FieldByName('TIP_PK_ID').AsInteger;
          Pogodba_id := sqlPrijave_gib.FieldByName('POGODBA_ID').AsInteger;
          Skupina    := sqlPrijave_gib.FieldByName('SKUPINA_ID').AsInteger;
          StrM       := sqlPrijave_gib.FieldByName('OSEBA_ID').AsInteger;

          ObdelajTrajajoceStoritve;
        {end;}

        sqlPrijave_gib.Next;
      end;
      sqlPrijave_gib.Close;
    end;
  end;


  procedure ObracunajDodatneStoritve;
  var
    Datum_1,Datum_2 : String;
//    Dom_tuj,Kategorija : LongInt;
//    Drzava,Tip_gost,Tip_program,Tip_PK,Skupina,Pogodba_id,StrM : LongInt;

    procedure ObdelajDodatneStoritve;
    var
      Cena,Znesek : Double;
      SM_id,SM, SM_paketa : integer;
      OK : boolean;
      Konto, TipObrok : string;
    begin
      with dmObracun do begin
        Cena := Tolarska_Cena(sqlPrijave_gib.FieldByName('CENA_SIT').AsFloat,
                              sqlPrijave_gib.FieldByName('CENA_VLT').AsFloat,
                              sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger,
                              DatumObracuna);
        Znesek := sqlPrijave_gib.FieldByName('KOLICINA').AsFloat * Cena;
        SaldoDneva := SaldoDneva + Znesek;

//---------
        if JeSestavljenaStoritev(sqlPrijave_gib.FieldByName('VRSTA_STORITVE').AsInteger,
                                 sqlPrijave_gib.FieldByName('STORITEV_ID').AsInteger, SM_paketa) then
          OK := RazstaviZdrPaket(SM_paketa,
                                 sqlPrijave_gib.FieldByName('CENIK_AI').AsInteger,
                                 sqlPrijave_gib.FieldByName('VRSTA_STORITVE').AsInteger,
                                 sqlPrijave_gib.FieldByName('STORITEV_ID').AsInteger,
                                 sqlPrijave_gib.FieldByName('VALUTA_ID').AsInteger,
                                 0 {kolièinska},
                                 sqlPrijave_gib.FieldByName('CENA_SIT').AsFloat,
                                 sqlPrijave_gib.FieldByName('CENA_VLT').AsFloat,
                                 sqlPrijave_gib.FieldByName('KOLICINA').AsFloat,
                                 Znesek)
        else
          OK := false;
//---------

        if not OK then begin
          SM_id := StrM;

          if sqlPrijave_gib.FieldByName('VRSTA_STORITVE').AsInteger = 5 then begin
            PostaviStrMestoStoritveKategor(TekociObrat,
                                           Kategorija,
                                           sqlPrijave_gib.FieldByName('VRSTA_STORITVE').AsInteger,
                                           sqlPrijave_gib.FieldByName('STORITEV_ID').AsInteger,
                                           SM, Konto, TipObrok);
            if SM<>0 then
              SM_id := SM;
          end;

          VpisiStoritevVObracun(Dom_tuj,Kategorija,Tip_prostora,
                                sqlPrijave_gib.FieldByName('VRSTA_STORITVE').AsInteger,
                                sqlPrijave_gib.FieldByName('STORITEV_ID').AsInteger,
                                Drzava,Tip_gost,Tip_program,Tip_PK,Skupina,Pogodba_id,SM_id,
                                Cena,
                                sqlPrijave_gib.FieldByName('KOLICINA').AsFloat,
                                Znesek);
        end;
      end;
    end;

  begin  { ObracunajDodatneStoritve }
    with dmObracun do begin
      DateTimeToString(Datum_1, 'dd.mm.yyyy hh:nn:ss' , DatumOd);
      DateTimeToString(Datum_2, 'dd.mm.yyyy hh:nn:ss' , DatumDo);

      {---- Storitve po prijavah ----------   }
      sqlPrijave_gib.Close;
      sqlPrijave_gib.SQL.Clear;
      sqlPrijave_gib.SQL.Add(KonvertSQL.Prevedi_SQL(
                             'select PREMESTITEV.PRIJAVA_ID,'+
                                    'PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,PREMESTITEV.CENIK_AI,PREMESTITEV.POGODBA_ID,'+
                                    'PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VALUTA_ID,PREMESTITEV.KOLICINA,PREMESTITEV.OSEBA_ID,'+
                                    'PRIJAVA.TIP_GOST_ID,PRIJAVA.TIP_PROGRAM_ID,PRIJAVA.TIP_PK_ID,PRIJAVA.SKUPINA_ID, GOST.TIP_GOST,GOST.DRZAVA_ID '+
                             'from PREMESTITEV,PRIJAVA,GOST ' +
                             'where GOST.GOST_ID = PRIJAVA.GOST_ID ' +
//                              ' and PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID ' +
                              ' and PRIJAVA.PRIJAVA_ID = ABS(PREMESTITEV.PRIJAVA_ID) ' +
                              ' and PREMESTITEV.OBRAT_ID = ' + IntToStr(TekociObrat) +
                              ' and PREMESTITEV.PRIJAVA_ID <> 0 ' +
                              ' and PREMESTITEV.PRIJAVLJEN <> ' +#39+'S'+#39+
                              ' and PREMESTITEV.VRSTA_STORITVE >= ' + IntToStr(Dodatne) +
                              ' and NVL(PREMESTITEV.OBLIKA_STORITVE,0) <> 1 ' +
                              ' and PREMESTITEV.DAT_KON >= '+FormatSQLDateTime(DatumOd) +
                              ' and PREMESTITEV.DAT_KON <  '+FormatSQLDateTime(DatumDo)));
      sqlPrijave_gib.Open;

      while not sqlPrijave_gib.EOF do begin

        {if ObstajaGost_JeDomaci_Tuj(sqlPrijave_gib.FieldByName('PRIJAVA_ID').AsInteger,Dom_tuj) then begin}
          if (sqlPrijave_gib.FieldByName('TIP_GOST').AsString = 'D') OR
             (sqlPrijave_gib.FieldByName('DRZAVA_ID').AsInteger = DrzavaDomaci_prm) OR
             ((not Prevedi_prm) AND (not PrevediAll_prm) AND (sqlPrijave_gib.FieldByName('DRZAVA_ID').AsInteger = 705)) then
            Dom_tuj := 0
          else
            Dom_tuj := 1;

//          Kategorija := KategorajaProstoraGosta(ABS(sqlPrijave_gib.FieldByName('PRIJAVA_ID').AsInteger));
          if not Kategoraja_TipProstora_Gosta(ABS(sqlPrijave_gib.FieldByName('PRIJAVA_ID').AsInteger),
                                              Kategorija, Tip_prostora) then begin
            Kategorija := Kat_ProstiRac_prm;
            Tip_prostora := 0;
          end;
          Drzava     := sqlPrijave_gib.FieldByName('DRZAVA_ID').AsInteger;
          Tip_gost   := sqlPrijave_gib.FieldByName('TIP_GOST_ID').AsInteger;
          Tip_program:= sqlPrijave_gib.FieldByName('TIP_PROGRAM_ID').AsInteger;
          Tip_PK     := sqlPrijave_gib.FieldByName('TIP_PK_ID').AsInteger;
          if (sqlPrijave_gib.FieldByName('CENIK_AI').AsInteger<>0) AND (sqlPrijave_gib.FieldByName('POGODBA_ID').Value<>0)
                                                                   AND (sqlPrijave_gib.FieldByName('POGODBA_ID').Value<2147483647) then
            Pogodba_id := sqlPrijave_gib.FieldByName('POGODBA_ID').AsInteger
          else
            Pogodba_id := IND_CENIK;
          Skupina    := sqlPrijave_gib.FieldByName('SKUPINA_ID').AsInteger;
          StrM       := sqlPrijave_gib.FieldByName('OSEBA_ID').AsInteger;

          ObdelajDodatneStoritve;
        {end;}

        sqlPrijave_gib.Next;
      end;

      {---- Storitve na prijavo 0 - prosti raèun;  ----------   }
      sqlPrijave_gib.Close;
      sqlPrijave_gib.SQL.Clear;
      sqlPrijave_gib.SQL.Add(KonvertSQL.Prevedi_SQL(
                             'select PRIJAVA_ID,VRSTA_STORITVE,STORITEV_ID,CENIK_AI,POGODBA_ID,'+
                                    'CENA_SIT,CENA_VLT,VALUTA_ID,KOLICINA,OSEBA_ID ' +
                             'from PREMESTITEV ' +
                             'where OBRAT_ID = ' + IntToStr(TekociObrat) +
                              ' and PRIJAVA_ID = 0 ' +
                              ' and PRIJAVLJEN <> ' +#39+'S'+#39+
                              ' and VRSTA_STORITVE >= ' + IntToStr(Dodatne) +
                              ' and NVL(OBLIKA_STORITVE,0) <> 1 ' +
                              ' and DAT_KON >= '+FormatSQLDateTime(DatumOd) +
                              ' and DAT_KON <  '+FormatSQLDateTime(DatumDo)));
                              {' and DAT_ZAC >= '+FormatSQLDateTime(DatumOd) +
                               ' and DAT_ZAC <  '+FormatSQLDateTime(DatumDo)));}
      sqlPrijave_gib.Open;

      while not sqlPrijave_gib.EOF do begin

        Dom_tuj := 0;
        Kategorija := Kat_ProstiRac_prm;
        Tip_prostora:= 0;
        Drzava     := DrzavaDomaci_prm;
        Tip_gost   := TG_ProstiRac_prm;
        Tip_program:= TP_ProstiRac_prm;
        Tip_PK     := PK_ProstiRac_prm;
        Skupina    := 0;
        Pogodba_id := IND_CENIK;
        StrM       := sqlPrijave_gib.FieldByName('OSEBA_ID').AsInteger;

        if sqlPrijave_gib.FieldByName('STORITEV_ID').AsInteger <> 0 then
          ObdelajDodatneStoritve;

        sqlPrijave_gib.Next;
      end;

      sqlPrijave_gib.Close;
    end;
  end;

  {---------- sintetika iztrzka --------------------------}
  procedure ObracunajIztrzek;
  var
    Datum_1,Datum_2 : String;

    procedure ObdelajPlacilo;

      function ZapisObstaja : boolean;
      begin
        Result := false;
        with dmObracun do begin
          dmSQL.Query('select TIP_PLACILO_ID from SINT_PLACILA'+
                      ' where OBRAT_ID='+IntToStr(TekociObrat)+
                        ' and DATUM='+FormatSQLDate(DatumObracuna)+
                        ' and TIP_PLACILO_ID='+IntToStr(sqlRacuni_plac.FieldByName('TIP_PLACILO_ID').AsInteger), 'dbRecepc');

          Result := (not dmSQL.Prazno) AND
                    (dmSQL.SQL.FieldByName('TIP_PLACILO_ID').AsInteger<>0);
        end;
      end;

      procedure PopraviVrednosti;
      var
        zb_str,zn_str : string;
      begin
        with dmObracun do begin
          str(sqlRacuni_plac.FieldByName('ZNESEK').AsFloat:13:2,zb_str);
          str(sqlRacuni_plac.FieldByName('NETO_ZNESEK').AsFloat:13:2,zn_str);

          dmSQL.Exec('update SINT_PLACILA set ZNESEK = ZNESEK +'+zb_str+
                                           ', NETO_ZNESEK = NETO_ZNESEK +'+zn_str+
                      ' where OBRAT_ID='+IntToStr(TekociObrat)+
                        ' and DATUM='+FormatSQLDate(DatumObracuna)+
                        ' and TIP_PLACILO_ID='+IntToStr(sqlRacuni_plac.FieldByName('TIP_PLACILO_ID').AsInteger), 'dbRecepc');
        end;
      end;

      procedure VstaviNoviZapis;
      var
        zb_str,zn_str : string;
      begin
        with dmObracun do begin
          str(sqlRacuni_plac.FieldByName('ZNESEK').AsFloat:13:2,zb_str);
          str(sqlRacuni_plac.FieldByName('NETO_ZNESEK').AsFloat:13:2,zn_str);

          dmSQL.Exec('insert into SINT_PLACILA '+
                     '(OBRAT_ID,DATUM,TIP_PLACILO_ID,ZNESEK,NETO_ZNESEK) '+
                     'values ('+IntToStr(TekociObrat)+','+
                                FormatSQLDate(DatumObracuna)+','+
                                IntToStr(sqlRacuni_plac.FieldByName('TIP_PLACILO_ID').AsInteger)+','+
                                zb_str+','+
                                zn_str+')', 'dbRecepc');
        end;
      end;

    begin
      if ZapisObstaja then
        PopraviVrednosti
      else
        VstaviNoviZapis;
    end;

  begin       { ObracunajIztrzek }
    with dmObracun do begin
      DateTimeToString(Datum_1, 'dd.mm.yyyy hh:nn:ss' , DatumOd);
      DateTimeToString(Datum_2, 'dd.mm.yyyy hh:nn:ss' , DatumDo);

      sqlRacuni_plac.Close;
      sqlRacuni_plac.SQL.Clear;
      sqlRacuni_plac.SQL.Add('select TIP_PLACILO_ID,ZNESEK,NETO_ZNESEK ' +
                             'from RACUNI_PLACILA ' +
                             'where OBRAT_ID = ' + IntToStr(TekociObrat) +
                              ' and (STATUS = 1 or STATUS = 2)' +
                              ' and DATUM_PLAC >= '+FormatSQLDateTime(DatumOd) +
                              ' and DATUM_PLAC <  '+FormatSQLDateTime(DatumDo));
      sqlRacuni_plac.Open;

      while not sqlRacuni_plac.EOF do begin

        if sqlRacuni_plac.FieldByName('TIP_PLACILO_ID').AsInteger <> 0 then begin
          SaldoDneva := SaldoDneva - sqlRacuni_plac.FieldByName('ZNESEK').AsFloat;
          ObdelajPlacilo;
        end;

        sqlRacuni_plac.Next;
      end;

      sqlRacuni_plac.Close;
    end;
  end;

  {---------- sintetika popustov in status racuna --------------}
  procedure ObracunajPopusteInRacune;

    procedure ObdelajPopuste(Popust,Nocitev : LongInt; Znesek : Double);

      function ZapisObstaja : boolean;
      begin
        Result := false;
        with dmObracun do begin
          dmSQL.Query('select POPUST_ID from SINT_POPUSTI'+
                      ' where OBRAT_ID='+IntToStr(TekociObrat)+
                        ' and DATUM='+FormatSQLDate(DatumObracuna)+
                        ' and POPUST_ID='+IntToStr(Popust), 'dbRecepc');

          Result := (not dmSQL.Prazno) AND
                    (dmSQL.SQL.FieldByName('POPUST_ID').AsInteger<>0);
        end;
      end;

      procedure PopraviVrednosti;
      var
        z_str : string;
      begin
        with dmObracun do begin
          str(Znesek:13:2,z_str);

          dmSQL.Exec('update SINT_POPUSTI set STEVILO_NOCITEV = STEVILO_NOCITEV +'+IntToStr(Nocitev)+
                                           ', ZNESEK = ZNESEK +'+z_str+
                      ' where OBRAT_ID='+IntToStr(TekociObrat)+
                        ' and DATUM='+FormatSQLDate(DatumObracuna)+
                        ' and POPUST_ID='+IntToStr(Popust), 'dbRecepc');
        end;
      end;

      procedure VstaviNoviZapis;
      var
        z_str : string;
      begin
        with dmObracun do begin
          str(Znesek:13:2,z_str);

          dmSQL.Exec('insert into SINT_POPUSTI '+
                     '(OBRAT_ID,DATUM,POPUST_ID,STEVILO_NOCITEV,ZNESEK) '+
                     'values ('+IntToStr(TekociObrat)+','+
                                FormatSQLDate(DatumObracuna)+','+
                                IntToStr(Popust)+','+
                                IntToStr(Nocitev)+','+
                                z_str+')', 'dbRecepc');
        end;
      end;

    begin
      if ZapisObstaja then
        PopraviVrednosti
      else
        VstaviNoviZapis;
    end;

    function SteviloNocitevRacuna : LongInt;
    begin
      Result := 0;
      with dmObracun do begin
        dmSQL.Query('select SUM(KOLICINA) as Nocitev from RACUN_STORITVE'+
                    ' where RACUN_ID='+IntToStr(sqlRacuniDanRACUN_ID.AsInteger)+
                      ' and RACUN_ZAP='+IntToStr(sqlRacuniDanRACUN_ZAP.AsInteger)+
                      ' and VRSTA_STORITVE='+IntToStr(Bivanje), 'dbRecepc');

        if (not dmSQL.Prazno) AND
           (dmSQL.SQL.FieldByName('Nocitev').AsInteger<>0) then
          Result := dmSQL.SQL.FieldByName('Nocitev').AsInteger;
      end;
    end;

    procedure PostaviPopuste;
    var
      Nocitev : LongInt;
    begin
      with dmObracun do begin
        Nocitev := SteviloNocitevRacuna;

        if (sqlRacuniDanVR_PROC_POPUST_1.AsFloat <> 0) OR
           (sqlRacuniDanZNESEK_POPUST_1.AsFloat <> 0) then
          ObdelajPopuste(sqlRacuniDanPOPUST_ID_1.AsInteger, Nocitev,
                         (sqlRacuniDanVR_PROC_POPUST_1.AsFloat+
                          sqlRacuniDanZNESEK_POPUST_1.AsFloat));

        if (sqlRacuniDanVR_PROC_POPUST_2.AsFloat <> 0) OR
           (sqlRacuniDanZNESEK_POPUST_2.AsFloat <> 0) then
          ObdelajPopuste(sqlRacuniDanPOPUST_ID_2.AsInteger, Nocitev,
                         (sqlRacuniDanVR_PROC_POPUST_2.AsFloat+
                          sqlRacuniDanZNESEK_POPUST_2.AsFloat));

        if (sqlRacuniDanVR_PROC_POPUST_3.AsFloat <> 0) OR
           (sqlRacuniDanZNESEK_POPUST_3.AsFloat <> 0) then
          ObdelajPopuste(sqlRacuniDanPOPUST_ID_3.AsInteger, Nocitev,
                         (sqlRacuniDanVR_PROC_POPUST_3.AsFloat+
                          sqlRacuniDanZNESEK_POPUST_3.AsFloat));

        if (sqlRacuniDanVR_PROC_POPUST_4.AsFloat <> 0) OR
           (sqlRacuniDanZNESEK_POPUST_4.AsFloat <> 0) then
          ObdelajPopuste(sqlRacuniDanPOPUST_ID_4.AsInteger, Nocitev,
                         (sqlRacuniDanVR_PROC_POPUST_4.AsFloat+
                          sqlRacuniDanZNESEK_POPUST_4.AsFloat));
      end;
    end;

    procedure PostaviStatusRacuna;
    begin
      with dmObracun do
        dmSQL.Exec('update RACUNI set STATUS = 2 '+
                    ' where RACUN_ID='+IntToStr(sqlRacuniDanRACUN_ID.AsInteger)+
                      ' and RACUN_ZAP='+IntToStr(sqlRacuniDanRACUN_ZAP.AsInteger), 'dbRecepc');
    end;

  begin  { ObracunajPopusteInRacune }
    with dmObracun do begin
      sqlRacuniDan.Close;
      sqlRacuniDan.paramByName('Obr').AsInteger:=TekociObrat;
      sqlRacuniDan.ParamByName('DatOd').AsDateTime := DatumOd;
      sqlRacuniDan.ParamByName('DatDo').AsDateTime:= DatumDo;
      sqlRacuniDan.Open;

      while not sqlRacuniDan.EOF do begin

        if (sqlRacuniDan['STATUS'] = 1) OR
           (sqlRacuniDan['STATUS'] = 2) then begin

          SaldoDneva := SaldoDneva - (sqlRacuniDanVR_PROC_POPUST_1.AsFloat +
                                      sqlRacuniDanZNESEK_POPUST_1.AsFloat +
                                      sqlRacuniDanVR_PROC_POPUST_2.AsFloat +
                                      sqlRacuniDanZNESEK_POPUST_2.AsFloat +
                                      sqlRacuniDanVR_PROC_POPUST_3.AsFloat +
                                      sqlRacuniDanZNESEK_POPUST_3.AsFloat +
                                      sqlRacuniDanVR_PROC_POPUST_4.AsFloat +
                                      sqlRacuniDanZNESEK_POPUST_4.AsFloat);

          PostaviStatusRacuna;
          PostaviPopuste;
        end;

        sqlRacuniDan.Next;
      end;

      sqlRacuniDan.Close;
    end;
  end;

  {---------- sintetika saldo po prijavah -----------------}
  procedure ObracunajSaldoGostov;
  var
    Prijavljen : string;
    KoristiVred,PlacaVred,PopustVred,OdprtoVred : Double;
    Prijava,Soba : LongInt;
    Gost : Double;

    procedure VpisiPrijavo;
    var
      zk_str,zi_str,zp_str,zd_str : string;

      function StatusGostaJeOtrok : boolean;
      var
        Drz : LongInt;
        StatusG : string;
      begin
        Result := false;
        Drz := 0;

        try
          Drz := DrzavaGosta(Gost, StatusG);
          Result := StatusG = dmObracun.Status_id_OTROK;
        except
        end;
      end;

    begin
      with dmObracun do begin
        dmSQL.Query('select PRIJAVA_ID, KORISTI, PLACA, POPUST, DOLG from SINT_PRIJAVE '+
                    ' where OBRAT_ID='+IntToStr(TekociObrat)+
                      ' and PRIJAVA_ID='+IntToStr(Prijava)+
                      ' and DATUM='+FormatSQLDate(DatumObracuna), 'dbRecepc');

        if dmSQL.Prazno then begin
          str(KoristiVred:13:2,zk_str);
          str(PlacaVred:13:2,zi_str);
          str(PopustVred:13:2,zp_str);
          str(OdprtoVred:13:2,zd_str);

          if StatusGostaJeOtrok then
            dmSQL.Exec('insert into SINT_PRIJAVE '+
                       '(OBRAT_ID, DATUM, PRIJAVA_ID, PROSTOR_ID, PRIJAVLJEN, KORISTI, PLACA, POPUST, DOLG, STATUS) '+
                       'values ('+IntToStr(TekociObrat)+','+
                                  FormatSQLDate(DatumObracuna)+','+
                                  IntToStr(Prijava)+','+
                                  IntToStr(Soba)+','+
                                  #39+Prijavljen+#39+','+
                                  zk_str+','+
                                  zi_str+','+
                                  zp_str+','+
                                  zd_str+','+
                                  #39+'3'+#39+')', 'dbRecepc')
          else
            dmSQL.Exec('insert into SINT_PRIJAVE '+
                       '(OBRAT_ID, DATUM, PRIJAVA_ID, PROSTOR_ID, PRIJAVLJEN, KORISTI, PLACA, POPUST, DOLG) '+
                       'values ('+IntToStr(TekociObrat)+','+
                                  FormatSQLDate(DatumObracuna)+','+
                                  IntToStr(Prijava)+','+
                                  IntToStr(Soba)+','+
                                  #39+Prijavljen+#39+','+
                                  zk_str+','+
                                  zi_str+','+
                                  zp_str+','+
                                  zd_str+')', 'dbRecepc');
        end
        else if Prijavljen = 'M' then begin
          str(dmSQL.SQL.FieldByName('KORISTI').AsFloat + KoristiVred:13:2,zk_str);
          str(dmSQL.SQL.FieldByName('PLACA').AsFloat + PlacaVred:13:2,zi_str);
          str(dmSQL.SQL.FieldByName('POPUST').AsFloat + PopustVred:13:2,zp_str);
          str(dmSQL.SQL.FieldByName('DOLG').AsFloat + OdprtoVred:13:2,zd_str);

          dmSQL.Exec('update SINT_PRIJAVE set KORISTI = '+zk_str+
                                           ', PLACA = '+zi_str+
                                           ', POPUST = '+zp_str+
                                           ', DOLG = '+zd_str+
                      ' where OBRAT_ID='+IntToStr(TekociObrat)+
                        ' and PRIJAVA_ID='+IntToStr(Prijava)+
                        ' and DATUM='+FormatSQLDate(DatumObracuna), 'dbRecepc');
        end;
      end;
    end;

    procedure ObdelajPrijavo;

      function KolicinaStoritve : Double;
      var
        DatumPrijOd,DatumPrijDo,
        DatStorOd,DatStorDo : TDateTime;
      begin
        with dmObracun do begin
          DatumPrijOd := Int(sqlPremestitev['DAT_ZAC']);
          DatumPrijDo := Int(sqlPremestitev['DAT_KON']);

          if DatumPrijOd < Int(DatumDo) then
            DatStorOd := DatumPrijOd
          else
            DatStorOd := Int(DatumDo);

          if (sqlPremestitev['STATUS'] = 'A') AND (sqlPremestitev['PRIJAVLJEN'] = 'D') then
            DatStorDo := Int(DatumDo)
          else begin
            if DatumPrijDo < Int(DatumDo) then
              DatStorDo := DatumPrijDo
            else
              DatStorDo := Int(DatumDo);
          end;

          Result := DatStorDo - DatStorOd;
        end;
      end;

      procedure ObdelajHotelskeStoritve;
      var
        Koliko,Cena : Double;
      begin
        Koliko := KolicinaStoritve;
        if Koliko<>0 then
          with dmObracun do begin

            Cena := Tolarska_Cena(sqlPremestitevCENA_SIT.AsFloat,
                                  sqlPremestitevCENA_VLT.AsFloat,
                                  sqlPremestitevVALUTA_ID.AsInteger,
                                  DatumObracuna);

            KoristiVred := KoristiVred + (Koliko * Cena);

          end;
      end;

      procedure ObdelajDodatneStoritve;
      var
        Cena : Double;
      begin
        with dmObracun do begin
          if (sqlPremestitev['DAT_ZAC'] < DatumDo) then begin

            Cena := Tolarska_Cena(sqlPremestitevCENA_SIT.AsFloat,
                                  sqlPremestitevCENA_VLT.AsFloat,
                                  sqlPremestitevVALUTA_ID.AsInteger,
                                  DatumObracuna);

            KoristiVred := KoristiVred + (sqlPremestitevKOLICINA.value *
                                          Cena);
          end;
        end;
      end;

      procedure DolociKoriscenoVrednost;
      begin
        KoristiVred := 0;

        with dmObracun do begin
          sqlPremestitev.Close;
          sqlPremestitev.SQL.Clear;
          sqlPremestitev.SQL.Add('select * ' +
                                   'from PREMESTITEV ' +
                                  'where PRIJAVA_ID = ' + IntToStr(Prijava));
          sqlPremestitev.Open;

          while not sqlPremestitev.EOF do begin

            if (sqlPremestitev['PRIJAVLJEN'] <> 'S') then begin
              if (sqlPremestitev['VRSTA_STORITVE'] = Bivanje) OR
                 (sqlPremestitev['VRSTA_STORITVE'] = Dajatve) then
                ObdelajHotelskeStoritve
              else begin
                if sqlPremestitevOBLIKA_STORITVE.AsInteger = 1 then
                  ObdelajHotelskeStoritve
                else
                  ObdelajDodatneStoritve;
              end;
            end;

            sqlPremestitev.Next;
          end;

          sqlPremestitev.Close;
        end;
      end;

      procedure DolociPlacanoVrednost;
      var
        Vrednost : double;
      begin
        PlacaVred := 0;
        PopustVred := 0;

        with dmObracun do begin
          sqlRacuniGosta.Close;
          sqlRacuniGosta.paramByName('Prijava').AsInteger:=Prijava;
          sqlRacuniGosta.Open;

          while not sqlRacuniGosta.EOF do begin

            if ((sqlRacuniGosta['STATUS'] = 1) OR
                (sqlRacuniGosta['STATUS'] = 2) OR
                (sqlRacuniGosta['STATUS'] = 4)) AND
               (sqlRacuniGosta['DATUM_RACUNA'] < DatumDo) then begin

              Vrednost := sqlRacuniGostaZNESEK_RACUNA.AsFloat -
                          sqlRacuniGostaDOLG_RACUNA.AsFloat;

              if PrenosEuro_prm AND (VodilnaValuta_prm=SifraEuro) AND
                (not Je_v_EvroObdobju(sqlRacuniGostaOBRAT_ID.AsInteger,sqlRacuniGostaDATUM_RACUNA.Value)) then
                Vrednost := Vrednost / 239.64;

              PlacaVred := PlacaVred + Vrednost;

              if sqlRacuniGosta['STATUS'] <> 4 then begin
                Vrednost := sqlRacuniGostaVR_PROC_POPUST_1.AsFloat +
                            sqlRacuniGostaZNESEK_POPUST_1.AsFloat +
                            sqlRacuniGostaVR_PROC_POPUST_2.AsFloat +
                            sqlRacuniGostaZNESEK_POPUST_2.AsFloat +
                            sqlRacuniGostaVR_PROC_POPUST_3.AsFloat +
                            sqlRacuniGostaZNESEK_POPUST_3.AsFloat +
                            sqlRacuniGostaVR_PROC_POPUST_4.AsFloat +
                            sqlRacuniGostaZNESEK_POPUST_4.AsFloat;

                if PrenosEuro_prm AND (VodilnaValuta_prm=SifraEuro) AND
                   (not Je_v_EvroObdobju(sqlRacuniGostaOBRAT_ID.AsInteger,sqlRacuniGostaDATUM_RACUNA.Value)) then
                  Vrednost := Vrednost / 239.64;

                PopustVred := PopustVred + Vrednost;
              end;
            end;

            sqlRacuniGosta.Next;
          end;

          sqlRacuniGosta.Close;
        end;
      end;

    begin     { ObdelajPrijavo }
      DolociKoriscenoVrednost;
      DolociPlacanoVrednost;
      OdprtoVred := KoristiVred - (PlacaVred+PopustVred);

      VpisiPrijavo;
    end;

    {-------------- odjavljeni gosti --------------------}
    procedure KontrolaOdjavljenih;
    var
      RacunNosilca : LongInt;

      function PrijavaJeNosilec(Prijava : LongInt;
                                var Racun : LongInt) : boolean;
      begin
        Racun := 0;
        Result := false;

        try
          dmSQL.Query('select RACUN_ID from RACUNI where '+
                             'HOTEL_PROST=0 and '+
                             'PRIJAVA_ID='+IntToStr(Prijava)+' and '+
                             'STATUS<>3', 'dbRecepc');
          Result := (not dmSQL.Prazno) AND
                    (dmSQL.SQL.FieldByName('RACUN_ID').AsInteger<>0);

          if Result then
            Racun := dmSQL.SQL.FieldByName('RACUN_ID').AsInteger;
        except
        end;
      end;

      function Prijavljenost(Prijava : LongInt; var Datum : TDateTime) : string;
      begin
        Result := '';
        Datum := 0.33;

        with dmObracun do begin
          try
            dmSQL.Query('select PRIJAVA_ID,PRIJAVLJEN,DAT_ODH from PRIJAVA where OBRAT_ID='+IntToStr(TekociObrat)+
                        ' and PRIJAVA_ID='+IntToStr(Prijava), 'dbRecepc');

            if (not dmSQL.Prazno) AND
               (dmSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger<>0) then begin
              Result := dmSQL.SQL.FieldByName('PRIJAVLJEN').AsString;
              Datum := dmSQL.SQL.FieldByName('DAT_ODH').AsDateTime;
            end;
          except
          end;
        end;
      end;

      procedure ObdelajPovezanePrijave;
      var
        DatumOdhoda : TDateTime;
      begin
        with dmObracun do begin
          sqlRacuni_prij.Close;
          sqlRacuni_prij.paramByName('Rac').AsInteger:=RacunNosilca;
          sqlRacuni_prij.Open;

          while not sqlRacuni_prij.EOF do begin

            Prijavljen := Prijavljenost(sqlRacuni_prijPRIJAVA_ID.AsInteger,DatumOdhoda);
            if (Prijavljen = 'N') AND (DatumOdhoda < DatumDo) then begin
              Prijava := sqlRacuni_prijPRIJAVA_ID.AsInteger;
              Soba := StevilkaSobeGosta(sqlRacuni_prijPRIJAVA_ID.AsInteger);
              Gost := Gost_ID_prijava(sqlRacuni_prijPRIJAVA_ID.AsInteger);

              ObdelajPrijavo;
            end;

            sqlRacuni_prij.Next;
          end;

          sqlRacuni_prij.Close;
        end;
      end;

      procedure ObdelajPrijave_odjave;
      begin
        with dmObracun do begin
          Prijavljen := 'N';

          sqlPrijava_odjava.Close;
          sqlPrijava_odjava.paramByName('Prij').AsInteger:=SqlPrijavePRIJAVA_ID.AsInteger;
          sqlPrijava_odjava.Open;

          while not sqlPrijava_odjava.EOF do begin

            Prijava := sqlPrijava_odjavaPRIJAVA_ID_ODJ.AsInteger;
            Soba := StevilkaSobeGosta(sqlPrijava_odjavaPRIJAVA_ID_ODJ.AsInteger);
            Gost := 0;

            ObdelajPrijavo;

            sqlPrijava_odjava.Next;
          end;

          sqlPrijava_odjava.Close;
        end;
      end;

    begin        { KontrolaOdjavljenih }
      with dmObracun do
        if PrijavaJeNosilec(SqlPrijavePRIJAVA_ID.AsInteger, RacunNosilca) then
          ObdelajPovezanePrijave;

        ObdelajPrijave_odjave;
    end;

    {------------ gostje v mirovanju --------------------}

    procedure KontrolaMirovanja;
    begin
      with dmObracun do begin
        Prijavljen := 'M';

        sqlRacuni_mir.Close;
        sqlRacuni_mir.paramByName('Obr').AsInteger:=TekociObrat;
        sqlRacuni_mir.Open;

        while not sqlRacuni_mir.EOF do begin

          if (sqlRacuni_mirPRIJAVA_ID.AsInteger <> 0) then begin

            Prijava := sqlRacuni_mirPRIJAVA_ID.AsInteger;
            Soba := StevilkaSobeGosta(sqlRacuni_mirPRIJAVA_ID.AsInteger);
            Gost := 0;

            KoristiVred := sqlRacuni_mirZNESEK_RACUNA.AsInteger;
            PlacaVred := sqlRacuni_mirPLACANO.AsInteger;
            PopustVred := 0;
            OdprtoVred := sqlRacuni_mirDOLG_RACUNA.AsInteger;

            VpisiPrijavo;
          end;

          sqlRacuni_mir.Next;
        end;

        sqlRacuni_mir.Close;
      end;


{ --- staro ---
(select RACUNI.HOTEL_PROST,RACUNI.PRIJAVA_ID from RACUNI
 where RACUNI.STATUS=4 and RACUNI.OBRAT_ID=:Obr)
union
(select RACUNI.HOTEL_PROST,RACUN_PRIJAVE.PRIJAVA_ID from RACUN_PRIJAVE,RACUNI
 where RACUN_PRIJAVE.RACUN_ID = RACUNI.RACUN_ID and
       RACUNI.STATUS=4 and RACUNI.OBRAT_ID=:Obr)


        sqlRacuni_mir.Close;
        sqlRacuni_mir.paramByName('Obr').AsInteger:=TekociObrat;
        sqlRacuni_mir.Open;

        while not sqlRacuni_mir.EOF do begin

          if (sqlRacuni_mirPRIJAVA_ID.AsInteger <> 0) AND
             (sqlRacuni_mirHOTEL_PROST.AsInteger = 0) then begin
            Soba := StevilkaSobeGosta(sqlRacuni_mirPRIJAVA_ID.AsInteger);
            ObdelajPrijavo(sqlRacuni_mirPRIJAVA_ID.AsInteger, Soba,0);
          end;

          sqlRacuni_mir.Next;
        end;

        sqlRacuni_mir.Close;
      end;   }
    end;
    {----------------------------------------------------}

  begin      { ObracunajSaldoGostov }
    with dmObracun do begin
      SqlPrijave.First;

      while not SqlPrijave.EOF do begin

        Prijavljen := SqlPrijavePRIJAVLJEN.AsString;
        Prijava := SqlPrijavePRIJAVA_ID.AsInteger;
        Soba := SqlPrijavePROSTOR_ID.AsInteger;
        Gost := SqlPrijaveGOST_ID.AsFloat;
        ObdelajPrijavo;

        KontrolaOdjavljenih;

        SqlPrijave.Next;
      end;

      KontrolaMirovanja;
    end;
  end;
  {--------------------------------------------------------}

  procedure ZapisiNoviOdprtiSaldo;
  var
    sd_str : string;
  begin
    with dmObracun do
      try
        str(SaldoDneva:13:2,sd_str);

        dmSQL.Exec('update OBRACUN set KONCNI_SALDO = ZACETNI_SALDO + '+sd_str+
                   ' where OBRAT_ID = '+IntToStr(TekociObrat)+
                     ' and DATUM = '+FormatSQLDate(DatumObracuna),'DBRECEPC');

        if dmSQL.SQL.RowsAffected = 0 then
          SplosnaNapaka('Napaka pri vpisu novega salda obraèuna!');
      except
        SplosnaNapaka('Napaka pri vpisu novega salda obraèuna!');
      end;
  end;

begin    { ObdelajObracun }
  dmObracun.SaldoDneva := 0;

  if VecKategorij_prm then begin
    dmStor_Cenik.sqlSM_Kategor.Close;
    dmStor_Cenik.sqlSM_Kategor.paramByName('Obrat').AsInteger:=dmObracun.TekociObrat;
    dmStor_Cenik.sqlSM_Kategor.Open;
  end;

  ObracunajStoritve;
  ObracunajTrajajoceStoritve;
  ObracunajDodatneStoritve;

  dmStor_Cenik.sqlSM_Kategor.Close;

  ObracunajPopusteInRacune;
  ObracunajIztrzek;

  ZapisiNoviOdprtiSaldo;

{  if NultaPostavka_prm then begin
    dmSQL.Exec('delete from SINT_STORITVE '+
               'where CENA=0 and ZNESEK=0 '+
                ' and OBRAT_ID='+IntToStr(dmObracun.TekociObrat)+
                ' and DATUM='+FormatSQLDate(dmObracun.DatumObracuna) +
                ' and VRSTA_STORITVE = 5 '+
                ' and STORITEV_ID in (select STORITEV_ID from STORITEV where VRSTA_STORITVE=5 and STS_AKT=1)', 'dbRecepc');
  end;  }

  ObracunajSaldoGostov;
end;

{----------------------------------------------------------}

procedure ObdelajDnevnePodatke;

  {----------------------------------------------------}
  procedure ObdelajPremestitveVnaprej;

    procedure SpremeniGostaKartPrij(Prijava, Soba : LongInt);
    var
      Tip_K : string;
    begin
      try
        Tip_K := 'R';
        {if (Recepcija_prm='HIT') and (TipGost=TipGostBlokada_prm) then
          Tip_K := 'Q';}

        dmSQL.Exec('update KARTPRIJ set TIP_KART=coalesce(TIP_KART_STOP,'+#39+Tip_K{'R'}+#39+')'+
                        ', PROSTOR_ID = ' + IntToStr(Soba)+
                   ' where PRIJAVA_ID='+IntToStr(Prijava),'DBRECEPC');
      except
      end;
    end;

    procedure AktivirajZapisPrijave(Prijava,VrstaStor,Soba_B : LongInt);
    var
      Soba_A : LongInt;
    begin
      with dmObracun do begin
        sqlP_gib_pom.Close;
        sqlP_gib_pom.SQL.Clear;
        sqlP_gib_pom.SQL.Add('select PREMESTITEV_ID,VRSTA_PROSTORA,PROSTOR_ID,DAT_ZAC,STATUS, PRIJAVLJEN ' +
                                 'from PREMESTITEV ' +
                                'where PRIJAVA_ID = ' + IntToStr(Prijava) +
                                 ' and (STATUS = ' +#39+'A'+#39+ ' or ' +
                                      ' STATUS = ' +#39+'B'+#39+ ') ' +
                                 ' and VRSTA_STORITVE = ' + IntToStr(VrstaStor) +
                                 ' order by STATUS');
        sqlP_gib_pom.Open;
        Soba_A := sqlP_gib_pom.FieldByName('PROSTOR_ID').AsInteger;

        while not sqlP_gib_pom.EOF do begin
          if (sqlP_gib_pom.FieldByName('STATUS').AsString = 'B') AND
             (Int(sqlP_gib_pom.FieldByName('DAT_ZAC').AsDateTime) = Int(DatumDo)) then begin

            dmSQL.Exec('update PREMESTITEV set STATUS = ' +#39+'A'+#39 +
                       ' where PRIJAVA_ID='+IntToStr(Prijava) +
                         ' and PREMESTITEV_ID='+IntToStr(sqlP_gib_pom.FieldByName('PREMESTITEV_ID').AsInteger), 'dbRecepc');

            if (VrstaStor=Bivanje) AND (Soba_A<>Soba_B) AND (sqlP_gib_pom.FieldByName('PRIJAVLJEN').AsString = 'D') then begin
              SpremeniGostaKartPrij(Prijava, sqlP_gib_pom.FieldByName('PROSTOR_ID').AsInteger);
              PostaviStatusSobe(TekociObrat,sqlP_gib_pom.FieldByName('VRSTA_PROSTORA').AsInteger,
                                            sqlP_gib_pom.FieldByName('PROSTOR_ID').AsInteger, 1, false);
            end;

          end
          else if (sqlP_gib_pom.FieldByName('STATUS').AsString = 'A')  AND
                  (Int(sqlP_gib_pom.FieldByName('DAT_ZAC').AsDateTime) <> Int(DatumDo)) then begin

            dmSQL.Exec('update PREMESTITEV set STATUS = ' +#39+'N'+#39 +
                       ' where PRIJAVA_ID='+IntToStr(Prijava) +
                         ' and PREMESTITEV_ID='+IntToStr(sqlP_gib_pom.FieldByName('PREMESTITEV_ID').AsInteger), 'dbRecepc');

            if (VrstaStor=Bivanje) AND (Soba_A<>Soba_B) AND (sqlP_gib_pom.FieldByName('PRIJAVLJEN').AsString = 'D') then
              PostaviStatusSobe(TekociObrat,sqlP_gib_pom.FieldByName('VRSTA_PROSTORA').AsInteger,
                                            sqlP_gib_pom.FieldByName('PROSTOR_ID').AsInteger, StatusSobeOdjava_prm, false);

          end;

          sqlP_gib_pom.Next;
        end;
        sqlP_gib_pom.Close;
      end;
    end;

  begin
    with dmObracun do begin
      sqlPrijave_gib.Close;
      sqlPrijave_gib.SQL.Clear;
      sqlPrijave_gib.SQL.Add('select PRIJAVA_ID,VRSTA_STORITVE, PROSTOR_ID ' +
                               'from PREMESTITEV ' +
                              'where OBRAT_ID = ' + IntToStr(TekociObrat) +
                               //' and PRIJAVLJEN = ' +#39+'D'+#39+
                               ' and PRIJAVLJEN <> ' +#39+'S'+#39+
                               ' and STATUS = ' +#39+'B'+#39+
                               ' and VRSTA_STORITVE in (3,4)' +
                               ' and DAT_ZAC = '+FormatSQLDate(Int(DatumDo)));
      sqlPrijave_gib.Open;

      while not sqlPrijave_gib.EOF do begin

        AktivirajZapisPrijave(sqlPrijave_gib.FieldByName('PRIJAVA_ID').AsInteger,
                              sqlPrijave_gib.FieldByName('VRSTA_STORITVE').AsInteger,
                              sqlPrijave_gib.FieldByName('PROSTOR_ID').AsInteger);

        sqlPrijave_gib.Next;
      end;
      sqlPrijave_gib.Close;
    end;
  end;

  {----------------------------------------------------}
  procedure ObdelajPodatkeZaKuhinjo;
  var
    Zajtrk,Kosilo,Vecerja,
    Z,K,V : LongInt;
    SifraZ,SifraK,SifraV : LongInt;
    Dieta,Dieta_id,Flambe : Integer;
    G_id : Double;
    Zas,Obrok_P,Obrok_O : string;
    DatPrihod,DatOdhod : TDateTime;

    procedure VpisiZapisZaKuhinjo;

      function ZapisObstaja : boolean;
      begin
        Result := false;
        with dmObracun do begin
          dmSQL.Query('select PRIJAVA_ID from PRIJAVA_OBROKI'+
                      ' where OBRAT_ID='+IntToStr(TekociObrat)+
                        ' and DATUM='+FormatSQLDate(Int(DatumDo))+
                        ' and PRIJAVA_ID='+IntToStr(sqlPremestitev['PRIJAVA_ID']), 'dbRecepc');

          Result := (not dmSQL.Prazno) AND
                    (dmSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger<>0);
        end;
      end;

      procedure VstaviNoviZapis;
      begin
        with dmObracun do begin
          dmSQL.Exec('insert into PRIJAVA_OBROKI '+
                     '(OBRAT_ID, DATUM, PRIJAVA_ID, PROSTOR_ID, '+
                      'KOLICINA_Z, KOLICINA_K, KOLICINA_V, STORITEV_ID_Z, '+
                      'STORITEV_ID_K, STORITEV_ID_V, DIETA, DIETA_ID, FLAMBE) '+
                     'values ('+IntToStr(TekociObrat)+','+
                                FormatSQLDate(Int(DatumDo))+','+
                                IntToStr(sqlPremestitev['PRIJAVA_ID'])+','+
                                IntToStr(sqlPremestitev['PROSTOR_ID'])+','+
                                IntToStr(Zajtrk)+','+
                                IntToStr(Kosilo)+','+
                                IntToStr(Vecerja)+','+
                                IntToStr(SifraZ)+','+
                                IntToStr(SifraK)+','+
                                IntToStr(SifraV)+','+
                                IntToStr(Dieta)+','+
                                IntToStr(Dieta_id)+','+
                                IntToStr(Flambe)+')', 'dbRecepc');
        end;
      end;

    begin
      if not ZapisObstaja then
        VstaviNoviZapis;

    end;

    procedure ObdelajObroke;
    begin
      Zajtrk := 0;  Kosilo := 0;  Vecerja := 0;
      Flambe := 0;  Dieta := 0; Dieta_id := 0;

      with dmObracun do begin
        DolociObrokeStoritve(sqlPremestitev['CENIK_AI'], Z,K,V, SifraZ,SifraK,SifraV);

        dmSQL.Query('select MAX(STS_AKT) as STS_AKT from STORITEV where VRSTA_STORITVE=2 '+
                      ' and STORITEV_ID in ('+IntToStr(SifraZ)+','+IntToStr(SifraK)+','+IntToStr(SifraV)+')','dbRecepc');

        if not dmSQL.Prazno then
          try
            Flambe := dmSQL.SQL.FieldByName('STS_AKT').AsInteger;
          except
            Flambe := 0;
          end;

        dmSql.query('SELECT DIETA,DIETA_ID FROM PRIJAVA_OBROKI '+
                    'WHERE OBRAT_ID='+inttostr(Tekociobrat)+
                     ' AND DATUM='+FormatSQLDate(Int(DatumOd))+
                     ' AND PRIJAVA_ID='+IntToStr(sqlPremestitev['PRIJAVA_ID']), 'DBRECEPC');

        if not dmSQL.Prazno then
          try
            Dieta := dmSQL.SQL.FieldByName('DIETA').AsInteger;
            Dieta_id := dmSQL.SQL.FieldByName('DIETA_ID').AsInteger;
          except
            Dieta := 0;
            Dieta_id := 0;
          end;


        try
          Z := StrToInt(copy(sqlPremestitevOBROKI.AsString,1,1));
          K := StrToInt(copy(sqlPremestitevOBROKI.AsString,2,1));
          V := StrToInt(copy(sqlPremestitevOBROKI.AsString,3,1));
        except
        end;

        if Int(DatumDo) = Int(DatPrihod) then begin  { zacetni dan }

          if Obrok_P ='Z' then begin
            Inc(Zajtrk, Z);
            Inc(Kosilo, K);
            Inc(Vecerja, V);
          end
          else if Obrok_P ='K' then begin
            Inc(Kosilo, K);
            Inc(Vecerja, V);
          end
          else if Obrok_P ='V' then begin
            Inc(Vecerja, V);
          end;

        end
        else if Int(DatumDo) = Int(DatOdhod) then begin  { koncni dan }

          if Obrok_O ='Z' then begin
            Inc(Zajtrk, Z);
          end
          else if Obrok_O ='K' then begin
            Inc(Zajtrk, Z);
            Inc(Kosilo, K);
          end
          else if Obrok_O ='V' then begin
            Inc(Zajtrk, Z);
            Inc(Kosilo, K);
            Inc(Vecerja, V);
          end;

        end
        else begin

          Inc(Zajtrk, Z);
          Inc(Kosilo, K);
          Inc(Vecerja, V);

        end;

        VpisiZapisZaKuhinjo;
      end;
    end;

  begin     { ObdelajPodatkeZaKuhinjo }
    with dmObracun do begin
      sqlPremestitev.Close;
      sqlPremestitev.SQL.Clear;
      sqlPremestitev.SQL.Add('select * ' +
                               'from PREMESTITEV ' +
                              'where OBRAT_ID = ' + IntToStr(TekociObrat) +
                               ' and VRSTA_STORITVE = 3' +
                               ' and STATUS = ' +#39+'A'+#39+
                               ' and DAT_KON >= '+FormatSQLDate(Int(DatumDo)));
      sqlPremestitev.Open;

      while not sqlPremestitev.EOF do begin

        if (sqlPremestitevVRSTA_PROSTORA.AsInteger = 0) AND
           (Int(sqlPremestitev['DAT_ZAC']) <= Int(DatumDo)) AND
           ( (sqlPremestitev['PRIJAVLJEN'] = 'D') OR
             ( (sqlPremestitev['PRIJAVLJEN'] = 'N') AND
               (sqlPremestitev['DAT_PLACILO'] = Int(DatumDo)) )  ) then begin

          if PrijavaGostaObstaja(sqlPremestitev['PRIJAVA_ID'], G_id,Zas,Obrok_P,Obrok_O, DatPrihod,DatOdhod) then
            ObdelajObroke;
        end;

        sqlPremestitev.Next;
      end;
      sqlPremestitev.Close;
    end;
  end;

  {----------------------------------------------------}
  (*procedure KontrolirajRezervacije;
  var
    NoShow_Sobe : LongInt;

    procedure AnulirajDolocilo;
    var
      KolikoR,KolikoP, M_Z : LongInt;

      procedure AnulirajFizicneSobe;
      begin
        with dmObracun do begin
          Rezerv_prostor.IndexFieldNames := 'REZERVACIJA_ID;DOLOCILO_ID;VRSTA_PROSTORA;TIP_PROSTOR_ID;PROSTOR_ID';
          Rezerv_prostor.SetRange([tblRezerv_doloc['REZERVACIJA_ID'],tblRezerv_doloc['DOLOCILO_ID']],
                                   [tblRezerv_doloc['REZERVACIJA_ID'],tblRezerv_doloc['DOLOCILO_ID']]);

          Rezerv_prostor.First;

          while not Rezerv_prostor.EOF do begin

            if (Rezerv_prostorKOLIKO_OSEB.AsInteger > Rezerv_prostorKORISTI_OSEB.AsInteger) then begin

              if tblRezerv_glavaSTATUS.AsString = 'P' then begin
                KolikoR := 0;
                KolikoP := Rezerv_prostorKOLIKO_OSEB.AsInteger - Rezerv_prostorKORISTI_OSEB.AsInteger;
              end
              else begin
                KolikoR := Rezerv_prostorKOLIKO_OSEB.AsInteger - Rezerv_prostorKORISTI_OSEB.AsInteger;
                KolikoP := 0;
              end;

              Invert_Zasedi(TekociObrat,
                            Rezerv_prostorVRSTA_PROSTORA.AsInteger,
                            Rezerv_prostorTIP_PROSTOR_ID.AsInteger,
                            Rezerv_prostorPROSTOR_ID.AsInteger,
                            tblRezerv_doloc['DATUM_ZAC'], tblRezerv_doloc['DATUM_KON'],
                            0, KolikoR,KolikoP, M_Z);
            end;

            Rezerv_prostor.Next;
          end;

          {Rezerv_prostor.CancelRange;}
        end;
      end;

    begin
      with dmObracun do
        if tblRezerv_glava.Locate('REZERVACIJA_ID',
                                  tblRezerv_doloc['REZERVACIJA_ID'],[]) then begin

          if tblRezerv_glavaSTATUS.AsString = 'P' then begin
            KolikoR := 0;
            KolikoP := NoShow_Sobe;
          end
          else begin
            KolikoR := NoShow_Sobe;
            KolikoP := 0;
          end;

          if tblRezerv_dolocKORISTI_OSEB.AsInteger = 0 then begin
            try
              tblRezerv_doloc.Edit;
              tblRezerv_doloc['STATUS'] := 'S';
              tblRezerv_doloc.Post;
            except
              tblRezerv_doloc.Cancel;
            end;
          end;

          M_Z := $FF;
          if tblRezerv_dolocALI_ZASEDA_LEZ.Value = 'D' then begin
            if tblRezerv_dolocSPOL.Value = 'M' then
              M_Z := 0
            else
              M_Z := 1;
          end;

          try
            Invert_Zasedi(TekociObrat,
                          tblRezerv_dolocVRSTA_PROSTORA.AsInteger,
                          tblRezerv_dolocTIP_PROSTORA.AsInteger, 0,
                          tblRezerv_doloc['DATUM_ZAC'], tblRezerv_doloc['DATUM_KON'],
                          0, KolikoR,KolikoP, M_Z);
          except
          end;

          AnulirajFizicneSobe;

        end;
    end;

    procedure Doloci_NoShow_Sobe;
    var
      modul,koristi_sob : Double;
    begin
      with dmObracun do begin
        if tblRezerv_dolocALI_ZASEDA_LEZ.Value = 'D' then begin    { rez. lezisc }
          NoShow_Sobe := tblRezerv_dolocKOLIKO_OSEB.AsInteger -
                         tblRezerv_dolocKORISTI_OSEB.AsInteger;
        end

        else begin
          if tblRezerv_dolocKORISTI_OSEB.AsInteger = 0 then        { nekorisceno }
            NoShow_Sobe := tblRezerv_dolocKOLIKO_SOB.AsInteger

          else begin                                               { delno nekorisceno }
            if tblRezerv_dolocKOLIKO_SOB.AsInteger <> 0 then
              modul := tblRezerv_dolocKOLIKO_OSEB.AsInteger / tblRezerv_dolocKOLIKO_SOB.AsInteger
            else
              modul := 0;


            if Frac(modul) > 0 then
              modul := Int(modul) + 1;

            if modul <> 0 then
              koristi_sob := tblRezerv_dolocKORISTI_OSEB.AsInteger / modul
            else
              koristi_sob := 0;

            if Frac(koristi_sob) > 0 then
              koristi_sob := Int(koristi_sob) + 1;

            if Trunc(koristi_sob) < tblRezerv_dolocKOLIKO_SOB.AsInteger then
              NoShow_Sobe := tblRezerv_dolocKOLIKO_SOB.AsInteger - Trunc(koristi_sob)
            else
              NoShow_Sobe := 0;
          end;
        end;
      end;
    end;

  begin      { KontrolirajRezervacije }
    with dmObracun do begin
      tblRezerv_doloc.IndexFieldNames := 'OBRAT_ID;DATUM_ZAC;NAZIV_OSEBA';
      tblRezerv_doloc.SetRange([TekociObrat,Int(DatumOd)],[TekociObrat,Int(DatumOd)]);
      tblRezerv_doloc.First;

      while not tblRezerv_doloc.EOF do begin

        if (tblRezerv_dolocDATUM_ZAC.AsDateTime = Int(DatumOd)) AND
           (tblRezerv_dolocSTATUS.AsString <> 'S') then begin

          NoShow_Sobe := 0;
          Doloci_NoShow_Sobe;

          if NoShow_Sobe <> 0 then begin
            AnulirajDolocilo;
          end;
        end;

        tblRezerv_doloc.Next;
      end;

      {tblRezerv_doloc.CancelRange;}
    end;
  end; *)

  procedure StornirajRezervacije_PotekleOpcije;
  var
    dmSQL_R,dmSQL_F : TdmSql;

    function NiAvansa(rez : Integer) : boolean;
    begin
      Result := true;
      try
        dmSQL.Query('select SUM(ZNESEK) as ZNESEK from RACUNI_PLACILA '+
                     'where RACUN_ID=0 and RACUN_ZAP=0 and STATUS<>3 and REZERVACIJA_ID='+IntToStr(rez), 'dbRecepc');
        if dmSQL.SQL.FieldByName('ZNESEK').AsFloat <> 0 then
          Result := false;
      except
      end;
    end;

    procedure StornirajPrek_SatusRez;
    begin
      with dmObracun do begin
//      select R.REZERVACIJA_ID, R.STATUS, SR.STATUS, SR.STATUS_POTEKLA_OPCIJA, SR.ZAMIK_POTEKLA_OPCIJA,
//             RP.ZNESEK,
//             R.DAT_OPCIJA
//      from REZERVACIJA R
//           inner join STATUS_REZ SR on SR.STATUS = R.STATUS
//           left outer join (select REZERVACIJA_ID, SUM(ZNESEK) as ZNESEK from RACUNI_PLACILA
//                             where RACUN_ID=0 and RACUN_ZAP=0 and STATUS<>3
//                             group by REZERVACIJA_ID) RP on RP.REZERVACIJA_ID = R.REZERVACIJA_ID
//      where R.OBRAT_ID=111001
//        AND SR.STATUS_POTEKLA_OPCIJA is not NULL
//        AND R.DAT_OPCIJA >= :Datum + SR.ZAMIK_POTEKLA_OPCIJA -- '12feb18'
//        AND 0 = (select coalesce(SUM(ZNESEK),0)
//                          from RACUNI_PLACILA
//                         where RACUN_ID=0 and RACUN_ZAP=0 and STATUS<>3
//                           and REZERVACIJA_ID = R.REZERVACIJA_ID)

//      update REZERVACIJA R set STATUS = (select SR.STATUS_POTEKLA_OPCIJA from STATUS_REZ SR where SR.STATUS = R.STATUS)
//                              ,DATUM_UPDATE = SysDate
//      where R.REZERVACIJA_ID in (
//          select REZERVACIJA_ID
//          from REZERVACIJA R
//               inner join STATUS_REZ SR on SR.STATUS = R.STATUS
//          where R.OBRAT_ID = 111001
//            AND SR.STATUS_POTEKLA_OPCIJA is not NULL
//            AND R.DAT_OPCIJA >= :Datum + SR.ZAMIK_POTEKLA_OPCIJA -- '12feb18'
//            AND 0 = (select coalesce(SUM(ZNESEK),0)
//                              from RACUNI_PLACILA
//                             where RACUN_ID=0 and RACUN_ZAP=0 and STATUS<>3
//                               and REZERVACIJA_ID = R.REZERVACIJA_ID)
//      )

//      dmSQL.Exec('update REZERVACIJA R set STATUS = (select SR.STATUS_POTEKLA_OPCIJA from STATUS_REZ SR where SR.STATUS = R.STATUS) '+
//                                         ',DATUM_UPDATE = ' + FormatSQLDateTime(Now) +
//                 ' where R.REZERVACIJA_ID in ( '+
//                     ' select REZERVACIJA_ID '+
//                     ' from REZERVACIJA R '+
//                          ' inner join STATUS_REZ SR on SR.STATUS = R.STATUS '+
//                     ' where R.OBRAT_ID = '+IntToStr(dmObracun.TekociObrat)+
//                       ' AND SR.STATUS_POTEKLA_OPCIJA is not NULL '+
//                       ' AND R.DAT_OPCIJA + SR.ZAMIK_POTEKLA_OPCIJA = '+FormatSQLDate(dmObracun.DatumObracuna)+
////                       ' AND R.DAT_OPCIJA = '+FormatSQLDate(DatumObracuna)+' - SR.ZAMIK_POTEKLA_OPCIJA '+
//                       ' AND 0 = (select coalesce(SUM(ZNESEK),0) '+
//                                         ' from RACUNI_PLACILA '+
//                                        ' where RACUN_ID=0 and RACUN_ZAP=0 and STATUS<>3 '+
//                                          ' and REZERVACIJA_ID = R.REZERVACIJA_ID) )', 'dbRecepc');

        dmSQL_R.Query('select R.REZERVACIJA_ID  '+
                       ' from REZERVACIJA R '+
                            ' inner join STATUS_REZ SR on SR.STATUS = R.STATUS '+
                            ' left outer join (select REZERVACIJA_ID, SUM(ZNESEK) VR '+
                                               ' from RACUNI_PLACILA '+
                                              ' where RACUN_ID=0 and RACUN_ZAP=0 and STATUS<>3 '+
                                              ' group by REZERVACIJA_ID) RP on RP.REZERVACIJA_ID = R.REZERVACIJA_ID '+
                       ' where R.OBRAT_ID = '+IntToStr(dmObracun.TekociObrat)+
                         ' AND SR.STATUS_POTEKLA_OPCIJA is not NULL '+
                         ' AND R.DAT_OPCIJA + SR.ZAMIK_POTEKLA_OPCIJA = '+FormatSQLDate(dmObracun.DatumObracuna)+
                         ' AND coalesce(RP.VR,0) = 0', 'dbRecepc');

        while not dmSQL_R.SQL.EOF do begin

          dmSQL.Exec('update REZERVACIJA R set STATUS = (select SR.STATUS_POTEKLA_OPCIJA from STATUS_REZ SR where SR.STATUS = R.STATUS) '+
                                          ', DATUM_UPDATE=' + FormatSQLDateTime(Now) +
                     ' where REZERVACIJA_ID='+IntToStr(dmSQL_R.SQL.FieldByName('REZERVACIJA_ID').AsInteger), 'dbRecepc');

//    dmSQL.Query('select STATUS from POGODBA where POGODBA_ID='+IntToStr(dmDolocila.tblDolocilaPOGODBA_ID.AsInteger), 'dbRecepc');
//    if (not dmSQL.Prazno) AND JePosebnaPogodba(dmSQL.SQL.FieldByName('STATUS').AsString) then
//      dmDolocila.PopraviKontingent(0);
//



          if Recepcija_prm='BLED_GHT' then
            dmSQL.Exec('update REZERV_DOLOCILA set STATUS=' +#39+'S'+#39 +
                       ' where '+//OBRAT_ID='+IntToStr(TekociObrat)+
                         '     TIP_GOST_ID in (11,13) '+
                         ' and REZERVACIJA_ID='+IntToStr(dmSQL_R.SQL.FieldByName('REZERVACIJA_ID').AsInteger), 'dbRecepc')
          else
            dmSQL.Exec('update REZERV_DOLOCILA set STATUS=' +#39+'S'+#39 +
                       ' where '+//OBRAT_ID='+IntToStr(TekociObrat)+
                         '     REZERVACIJA_ID='+IntToStr(dmSQL_R.SQL.FieldByName('REZERVACIJA_ID').AsInteger), 'dbRecepc');

          if Facility then begin

            dmSQL_F.Query('select REZERVACIJA_ID, DOLOCILO_ID, PROSTOR_ID '+
                           ' from REZERV_PROSTORI '+
                          ' where coalesce(VRSTA_PROSTORA,0) = 0 '+
                            ' and REZERVACIJA_ID = '+IntToStr(dmSQL_R.SQL.FieldByName('REZERVACIJA_ID').AsInteger), 'dbRecepc');

            while not dmSQL_F.SQL.EOF do begin

              dmCheckPTT.ZapisiFacility(4, dmSQL_F.SQL.FieldByName('REZERVACIJA_ID').AsInteger,
                                           dmSQL_F.SQL.FieldByName('DOLOCILO_ID').AsInteger,
                                           dmSQL_F.SQL.FieldByName('PROSTOR_ID').AsInteger,dmSQL_F.SQL.FieldByName('PROSTOR_ID').AsInteger);

              dmSQL_F.SQL.Next;
            end;

          end;

          dmKronologija.VpisiKronologijo(dmObracun.TekociObrat,AppGlob.Uporabnik,Now,
                           'SAMODEJNO STORNIRANJE REZERVACIJE S POTEKLO OPCIJO - REZ:'+
                           IntToStr(dmSQL_R.SQL.FieldByName('REZERVACIJA_ID').AsInteger));

          dmSQL_R.SQL.Next;
        end;

      end;
    end;

    procedure Storniraj_direktno;
    begin
      with dmObracun do begin
        if Recepcija_prm='BLED_GHT' then
          dmSQL_R.Query('select REZERVACIJA_ID from REZERVACIJA '+
                         'where OBRAT_ID='+IntToStr(TekociObrat)+
                          ' AND STATUS in ('+#39+'N'+#39+','+#39+'I'+#39+','+#39+'U'+#39+')'+
//                        ' AND STATUS in ('+#39+'N'+#39+','+#39+'T'+#39+','+#39+'I'+#39+','+#39+'U'+#39+')'+
                          ' AND DAT_OPCIJA='+FormatSQLDate(DatumObracuna - PlusDni_prm), 'dbRecepc')
        else if StatusAutoStornoRez_prm='Y' then
          dmSQL_R.Query('select REZERVACIJA_ID from REZERVACIJA '+
                         'where OBRAT_ID='+IntToStr(TekociObrat)+
                          ' AND STATUS in ('+#39+'N'+#39+','+#39+'I'+#39+','+#39+'U'+#39+','+#39+'V'+#39+')'+
                          ' AND DAT_OPCIJA='+FormatSQLDate(DatumObracuna - PlusDni_prm), 'dbRecepc')
        else
          dmSQL_R.Query('select REZERVACIJA_ID from REZERVACIJA '+
                         'where OBRAT_ID='+IntToStr(TekociObrat)+
                          ' AND STATUS in ('+#39+'N'+#39+','+#39+'I'+#39+','+#39+'U'+#39+')'+
                          ' AND DAT_OPCIJA='+FormatSQLDate(DatumObracuna - PlusDni_prm), 'dbRecepc');

        while not dmSQL_R.SQL.EOF do begin

          if NiAvansa(dmSQL_R.SQL.FieldByName('REZERVACIJA_ID').AsInteger) then begin
            if StatusAutoStornoRez_prm <> 'S' then  { rezervacija --> ponudbo 'U' ali 'V' }
              dmSQL.Exec('update REZERVACIJA set STATUS=' +#39+StatusAutoStornoRez_prm+#39 +
                                              ', DATUM_UPDATE=' + FormatSQLDateTime(Now) +
                         ' where OBRAT_ID='+IntToStr(TekociObrat)+
                           ' and REZERVACIJA_ID='+IntToStr(dmSQL_R.SQL.FieldByName('REZERVACIJA_ID').AsInteger), 'dbRecepc')
            else begin                                  { storno doloèil --> 'S' }
              dmSQL.Exec('update REZERV_DOLOCILA set STATUS=' +#39+'S'+#39 +
                         ' where OBRAT_ID='+IntToStr(TekociObrat)+
                           ' and REZERVACIJA_ID='+IntToStr(dmSQL_R.SQL.FieldByName('REZERVACIJA_ID').AsInteger), 'dbRecepc');
              dmSQL.Exec('update REZERVACIJA set DATUM_UPDATE=' + FormatSQLDateTime(Now) +
                         ' where OBRAT_ID='+IntToStr(TekociObrat)+
                           ' and REZERVACIJA_ID='+IntToStr(dmSQL_R.SQL.FieldByName('REZERVACIJA_ID').AsInteger), 'dbRecepc')
            end;

            if Facility AND (StatusAutoStornoRez_prm = 'S') then begin

              dmSQL_F.Query('select REZERVACIJA_ID, DOLOCILO_ID, PROSTOR_ID '+
                             ' from REZERV_PROSTORI '+
                            ' where coalesce(VRSTA_PROSTORA,0) = 0 '+
                              ' and REZERVACIJA_ID = '+IntToStr(dmSQL_R.SQL.FieldByName('REZERVACIJA_ID').AsInteger), 'dbRecepc');

              while not dmSQL_F.SQL.EOF do begin

                dmCheckPTT.ZapisiFacility(4, dmSQL_F.SQL.FieldByName('REZERVACIJA_ID').AsInteger,
                                             dmSQL_F.SQL.FieldByName('DOLOCILO_ID').AsInteger,
                                             dmSQL_F.SQL.FieldByName('PROSTOR_ID').AsInteger,dmSQL_F.SQL.FieldByName('PROSTOR_ID').AsInteger);

                dmSQL_F.SQL.Next;
              end;

            end;

            dmKronologija.VpisiKronologijo(dmObracun.TekociObrat,AppGlob.Uporabnik,Now,
                             'SAMODEJNO STORNIRANJE REZERVACIJE S POTEKLO OPCIJO - REZ:'+
                             IntToStr(dmSQL_R.SQL.FieldByName('REZERVACIJA_ID').AsInteger));
          end;

          dmSQL_R.SQL.Next;
        end;
      end;
    end;


  begin
    try
      with dmObracun do begin
        dmSQL_R:=TdmSql.Create(nil);
        dmSQL_F:=TdmSql.Create(nil);

        if SatusRezTabela_prm then
          StornirajPrek_SatusRez

        else
          Storniraj_direktno;

      end;

    except
    end;
  end;

begin     { ObdelajDnevnePodatke }
  ObdelajPremestitveVnaprej;
  ObdelajPodatkeZaKuhinjo;

  if AutoStornoRez_prm then
    StornirajRezervacije_PotekleOpcije;

  {KontrolirajRezervacije;}   {zacasno}
end;

{----------------------------------------------------------}

procedure ObdelajStatistiko;
var
  IDNO : LongInt;

  {----------------------------------------------------}

  function IzlociSoboIzStatistike(Vrsta,Soba : LongInt) : boolean;
  begin
    Result := false;
    IDNO := 0;

    try
      dmSQL.Query('select OBRACUN_SOBE, IDNO_AJPES from PROSTOR '+
                  'where VRSTA_PROSTORA='+IntToStr(Vrsta) +
                   ' and OBRAT_ID='+IntToStr(dmObracun.TekociObrat) +
                   ' and PROSTOR_ID='+IntToStr(Soba), 'dbRecepc');
      if not dmSQL.Prazno then begin
        Result := dmSQL.SQL.FieldByName('OBRACUN_SOBE').AsString <> '';             { soba je oznaèena za obraèun }
        IDNO := dmSQL.SQL.FieldByName('IDNO_AJPES').AsInteger;
      end;

      if Result then begin
        Result := false;
        dmSQL.Query('select * from ZAKUP '+
                    'where OBRAT_ID='+IntToStr(dmObracun.TekociObrat) +
                     ' and PROSTOR_ID='+IntToStr(Soba)+
                     ' and DATUM_OD <= '+FormatSQLDate(dmObracun.DatumObracuna)+
                     ' and DATUM_DO > '+FormatSQLDate(dmObracun.DatumObracuna), 'dbRecepc');
        if not dmSQL.Prazno then
          if (dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger = Soba) then
            Result := true;                                                        { soba je v zakupu - izloèi }
      end;
    except
    end;
  end;

  procedure ObdelajStatistikoGostov;
  var
    Kategorija,Drzava,Tip_gosta,Tip_programa,Tip_PK,Tip_prostora,Bivanje_id : LongInt;
    StPrijav,StNocitev  : LongInt;
    Promet_H,Promet_D,Promet_Z,Promet_T : Double;

    procedure PostaviInVpisiStatistiko;

      function ZapisObstaja : boolean;
      begin
        Result := false;
        with dmObracun do begin
          dmSQL.Query('select TIP_GOST_ID from SINT_GOSTI'+
                      ' where OBRAT_ID='+IntToStr(TekociObrat)+
                        ' and KATEGORIJA_ID='+IntToStr(Kategorija)+
                        ' and DATUM='+FormatSQLDate(DatumObracuna)+
                        ' and DRZAVA_ID='+IntToStr(Drzava)+
                        ' and TIP_GOST_ID='+IntToStr(Tip_gosta) +
                        ' and PROGRAM_ID='+IntToStr(Tip_programa)+
                        ' and TIP_PK_ID='+IntToStr(Tip_PK) +
                        ' and TIP_PROSTOR_ID='+IntToStr(Tip_prostora)+
                        ' and BIVANJE_ID='+IntToStr(Bivanje_id), 'dbRecepc');

          Result := (not dmSQL.Prazno) AND
                    (dmSQL.SQL.FieldByName('TIP_GOST_ID').AsInteger<>0);
        end;
      end;

      procedure PopraviVrednosti;
      var
        P_H_str,P_D_str,P_Z_str,P_T_str : string;
      begin
        with dmObracun do begin
          str(Promet_H:13:2,P_H_str);
          str(Promet_D:13:2,P_D_str);
          str(Promet_Z:13:2,P_Z_str);
          str(Promet_T:13:2,P_T_str);

          dmSQL.Exec('update SINT_GOSTI set STEV_PRIJAV = STEV_PRIJAV +'+IntToStr(StPrijav)+
                                         ', STEV_NOCITEV = STEV_NOCITEV +'+IntToStr(StNocitev)+
                                         ', PROMET_H = PROMET_H +'+P_H_str+
                                         ', PROMET_D = PROMET_D +'+P_D_str+
                                         ', PROMET_Z = PROMET_Z +'+P_Z_str+
                                         ', PROMET_T = PROMET_T +'+P_T_str+
                      ' where OBRAT_ID='+IntToStr(TekociObrat)+
                        ' and KATEGORIJA_ID='+IntToStr(Kategorija)+
                        ' and DATUM='+FormatSQLDate(DatumObracuna)+
                        ' and DRZAVA_ID='+IntToStr(Drzava)+
                        ' and TIP_GOST_ID='+IntToStr(Tip_gosta) +
                        ' and PROGRAM_ID='+IntToStr(Tip_programa)+
                        ' and TIP_PK_ID='+IntToStr(Tip_PK) +
                        ' and TIP_PROSTOR_ID='+IntToStr(Tip_prostora)+
                        ' and BIVANJE_ID='+IntToStr(Bivanje_id), 'dbRecepc');
        end;
      end;

      procedure VstaviNoviZapis;
      var
        P_H_str,P_D_str,P_Z_str,P_T_str : string;
      begin
        with dmObracun do begin
          str(Promet_H:13:2,P_H_str);
          str(Promet_D:13:2,P_D_str);
          str(Promet_Z:13:2,P_Z_str);
          str(Promet_T:13:2,P_T_str);

          {dmSQL.Exec('insert into SINT_GOSTI '+
                     '(OBRAT_ID,KATEGORIJA_ID,DATUM,DRZAVA_ID,TIP_GOST_ID,PROGRAM_ID,TIP_PROSTOR_ID,BIVANJE_ID,STEV_PRIJAV,STEV_NOCITEV) '+
                     'values ('+IntToStr(TekociObrat)+','+
                                IntToStr(Kategorija)+','+
                                FormatSQLDate(DatumObracuna)+','+
                                IntToStr(Drzava)+','+
                                IntToStr(Tip_gosta)+','+
                                IntToStr(Tip_programa)+','+
                                IntToStr(Tip_prostora)+','+
                                IntToStr(Bivanje_id)+','+
                                IntToStr(StPrijav)+','+
                                IntToStr(StNocitev)+')', 'dbRecepc');}

          dmSQL.Exec('insert into SINT_GOSTI '+
                     '(OBRAT_ID,KATEGORIJA_ID,DATUM,DRZAVA_ID,TIP_GOST_ID,PROGRAM_ID,TIP_PK_ID,TIP_PROSTOR_ID,BIVANJE_ID,STEV_PRIJAV,STEV_NOCITEV,PROMET_H,PROMET_D,PROMET_Z,PROMET_T) '+
                     'values ('+IntToStr(TekociObrat)+','+
                                IntToStr(Kategorija)+','+
                                FormatSQLDate(DatumObracuna)+','+
                                IntToStr(Drzava)+','+
                                IntToStr(Tip_gosta)+','+
                                IntToStr(Tip_programa)+','+
                                IntToStr(Tip_PK)+','+
                                IntToStr(Tip_prostora)+','+
                                IntToStr(Bivanje_id)+','+
                                IntToStr(StPrijav)+','+
                                IntToStr(StNocitev)+','+
                                P_H_str+','+
                                P_D_str+','+
                                P_Z_str+','+
                                P_T_str+')', 'dbRecepc');
        end;
      end;

      function DanasnjaPrijava : LongInt;
      begin
        with dmObracun do
          if (SqlPrijaveDATUM_PRIHODA.AsDateTime > DatumOd) AND
             (SqlPrijaveDATUM_PRIHODA.AsDateTime < DatumDo) then
            Result := 1
          else
            Result := 0;
      end;

      function DolociKategotijoSobeGosta(Vrsta,Tip_prostora_osn,Prostor : LongInt;
                                         var Tip_prostora,Kategorija : LongInt) : boolean;

      begin
        Result := false;
        Tip_prostora := Tip_prostora_osn;
        Kategorija := 0;

        with dmObracun do begin
          try
            if IzlociSoboIzStatistike(Vrsta,Prostor) then
              Tip_prostora := Tip_prostora + TP_najem_prm;

            Kategorija := KategorijaTipaProstora(TekociObrat, Vrsta, Tip_prostora);
            Result := true;
          except
          end;
        end;
      end;

      procedure DolociZneske;

        procedure ObdelajHotelskeStoritve;
        var
          Koliko,Cena : Double;
        begin
          with dmObracun do begin
            if (sqlPremestitev['STATUS'] = 'A') AND
               (sqlPremestitev['DAT_KON'] >= Int(DatumDo)) AND
               (sqlPremestitev['DAT_ZAC'] < Int(DatumDo)) then begin

              Koliko := StNocitev {ObracunskihDni};
              Cena := Tolarska_Cena(sqlPremestitevCENA_SIT.AsFloat,
                                    sqlPremestitevCENA_VLT.AsFloat,
                                    sqlPremestitevVALUTA_ID.AsInteger,
                                    DatumObracuna);

              if sqlPremestitev['VRSTA_STORITVE'] = Bivanje then
                Promet_H := Promet_H + (Koliko * Cena)
              else
                Promet_T := Promet_T + (Koliko * Cena);

            end;
          end;
        end;

        procedure ObdelajTrajajoceStoritve;
        var
          Koliko,Cena : Double;
        begin
          with dmObracun do begin
            if (sqlPremestitev['DAT_KON'] >= Int(DatumDo)) AND
               (sqlPremestitev['DAT_ZAC'] < Int(DatumDo)) then begin

              Koliko := StNocitev {ObracunskihDni};
              Cena := Tolarska_Cena(sqlPremestitevCENA_SIT.AsFloat,
                                    sqlPremestitevCENA_VLT.AsFloat,
                                    sqlPremestitevVALUTA_ID.AsInteger,
                                    DatumObracuna);

// Igor 07.06.2013 >> ok
              if (sqlPremestitev['VRSTA_STORITVE'] = Zdr_stor) OR
                 (sqlPremestitev['VRSTA_STORITVE'] = Zdravstvo) OR
                 (sqlPremestitev['VRSTA_STORITVE'] = Zdr_stor1) OR
                 (sqlPremestitev['VRSTA_STORITVE'] = Zdravstvo1) then
// Igor 07.06.2013 <<

                Promet_Z := Promet_Z + (Koliko * Cena)
              else
                Promet_D := Promet_D + (Koliko * Cena);
            end;
          end;
        end;

        procedure ObdelajDodatneStoritve;
        var
          Cena : Double;
        begin
          with dmObracun do begin
            if (sqlPremestitev['DAT_KON'] >= DatumOd) AND
               (sqlPremestitev['DAT_KON'] < DatumDo) then begin

              Cena := Tolarska_Cena(sqlPremestitevCENA_SIT.AsFloat,
                                    sqlPremestitevCENA_VLT.AsFloat,
                                    sqlPremestitevVALUTA_ID.AsInteger,
                                    DatumObracuna);

// Igor 07.06.2013 >> ok
              if (sqlPremestitev['VRSTA_STORITVE'] = Zdr_stor) OR
                 (sqlPremestitev['VRSTA_STORITVE'] = Zdravstvo) OR
                 (sqlPremestitev['VRSTA_STORITVE'] = Zdr_stor1) OR
                 (sqlPremestitev['VRSTA_STORITVE'] = Zdravstvo1) then
// Igor 07.06.2013 <<
                Promet_Z := Promet_Z + (sqlPremestitevKOLICINA.value * Cena)
              else
                Promet_D := Promet_D + (sqlPremestitevKOLICINA.value * Cena);
            end;
          end;
        end;

      begin
        Promet_H := 0;
        Promet_D := 0;
        Promet_Z := 0;
        Promet_T := 0;

        with dmObracun do begin
          sqlPremestitev.Close;
          sqlPremestitev.SQL.Clear;
          sqlPremestitev.SQL.Add('select * ' +
                                   'from PREMESTITEV ' +
                                  'where PRIJAVA_ID = ' + IntToStr(SqlPrijavePRIJAVA_ID.AsInteger));
          sqlPremestitev.Open;

          while not sqlPremestitev.EOF do begin

            if (sqlPremestitev['PRIJAVLJEN'] <> 'S') then begin
              if (sqlPremestitev['VRSTA_STORITVE'] = Bivanje) OR
                 (sqlPremestitev['VRSTA_STORITVE'] = Dajatve) then
                ObdelajHotelskeStoritve
              else begin
                if sqlPremestitevOBLIKA_STORITVE.AsInteger = 1 then
                  ObdelajTrajajoceStoritve
                else
                  ObdelajDodatneStoritve;
              end;
            end;

            sqlPremestitev.Next;
          end;

          sqlPremestitev.Close;
        end;
      end;

      function SteviloDniNazaj : integer;
      begin
        Result := 0;
        if (Recepcija_prm='PALACE') then   { ne gre v statistiko - kasnejši prihod }
          Exit;

        with dmObracun do
          if (SqlPrijaveDATUM_PRIHODA.AsDateTime > DatumOd) AND
             (SqlPrijaveDATUM_PRIHODA.AsDateTime < DatumDo) then begin

            Result := Trunc(DatumOd) - Trunc(SqlPrijaveDAT_PRI.AsDateTime);

            if (Result > 0) AND                                    { kasnejši prihod in isti dan odjava }
               (SqlPrijaveDAT_ODH.AsDateTime >= Int(DatumOd)) AND
               (SqlPrijaveDAT_ODH.AsDateTime < Int(DatumDo)) then begin
              Dec(Result);
            end;
          end;
      end;

    var
      Status : string;
    begin
      with dmObracun do
        if DolociKategotijoSobeGosta(SqlPrijaveVRSTA_PROSTORA.AsInteger,SqlPrijaveTIP_PROSTOR_ID.AsInteger,SqlPrijavePROSTOR_ID.AsInteger,
                                     Tip_prostora,Kategorija) then begin
          Drzava := DrzavaGosta(SqlPrijaveGOST_ID.Value, Status);

          if (Recepcija_prm='PALACE') AND (Status = Status_id_OTROK) then
            Exit;

          if (Recepcija_prm='PALACE') AND (SqlPrijavePRIJAVLJEN.AsString = 'N') then  { ne gre v statistiko - predèasni odhod }
            Exit;

          Tip_gosta := SqlPrijaveTIP_GOST_ID.AsInteger;
          Tip_programa := SqlPrijaveTIP_PROGRAM_ID.AsInteger;
          Tip_PK       := SqlPrijaveTIP_PK_ID.AsInteger;
          {Tip_prostora := SqlPrijaveTIP_PROSTOR_ID.AsInteger;}
          Bivanje_id := SqlPrijaveSTORITEV_ID.AsInteger;
          StPrijav := DanasnjaPrijava;

          StNocitev := Trunc(ObracunskihDni) + SteviloDniNazaj;

          DolociZneske;

          if ZapisObstaja then
            PopraviVrednosti
          else
            VstaviNoviZapis;
        end;
    end;

  begin        { ObdelajStatistikoGostov }
    with dmObracun do begin
      SqlPrijave.First;

      while not SqlPrijave.EOF do begin

        if SqlPrijaveVRSTA_PROSTORA.AsInteger=0 then
          PostaviInVpisiStatistiko;

        SqlPrijave.Next;
      end;
    end;
  end;

  {----------------------------------------------------}
  procedure ObdelajStatistikoSob;
  var
    Kategorija,Tip_prostora,CurrSoba,StSob: LongInt;

    procedure PostaviInVpisiStatistiko;

      function ZapisObstaja : boolean;
      begin
        Result := false;
        with dmObracun do begin
          dmSQL.Query('select KATEGORIJA_ID from SINT_SOBE'+
                      ' where OBRAT_ID='+IntToStr(TekociObrat)+
                        ' and KATEGORIJA_ID='+IntToStr(Kategorija)+
                        ' and TIP_PROSTOR_ID='+IntToStr(Tip_prostora)+
                        ' and IDNO_AJPES='+IntToStr(IDNO)+
                        ' and DATUM='+FormatSQLDate(DatumObracuna), 'dbRecepc');

          Result := (not dmSQL.Prazno) AND
                    (dmSQL.SQL.FieldByName('KATEGORIJA_ID').AsInteger<>0);
        end;
      end;

      procedure PopraviVrednosti;
      begin
        with dmObracun do begin
          dmSQL.Exec('update SINT_SOBE set ZASEDENE_SOBE = ZASEDENE_SOBE +'+IntToStr(StSob)+
                      ' where OBRAT_ID='+IntToStr(TekociObrat)+
                        ' and KATEGORIJA_ID='+IntToStr(Kategorija)+
                        ' and TIP_PROSTOR_ID='+IntToStr(Tip_prostora)+
                        ' and IDNO_AJPES='+IntToStr(IDNO)+
                        ' and DATUM='+FormatSQLDate(DatumObracuna), 'dbRecepc');
        end;
      end;

      procedure VstaviNoviZapis;
      begin
        with dmObracun do begin
          dmSQL.Exec('insert into SINT_SOBE '+
                     '(OBRAT_ID,KATEGORIJA_ID,TIP_PROSTOR_ID,IDNO_AJPES,DATUM,ZASEDENE_SOBE) '+
                     'values ('+IntToStr(TekociObrat)+','+
                                IntToStr(Kategorija)+','+
                                IntToStr(Tip_prostora)+','+
                                IntToStr(IDNO)+','+
                                FormatSQLDate(DatumObracuna)+','+
                                IntToStr(StSob)+')', 'dbRecepc');
        end;
      end;

    begin
      with dmObracun do begin


        if IzlociSoboIzStatistike(sqlPrijave_gib.FieldByName('VRSTA_PROSTORA').AsInteger,sqlPrijave_gib.FieldByName('PROSTOR_ID').AsInteger) then
          Tip_prostora := sqlPrijave_gib.FieldByName('TIP_PROSTOR_ID').AsInteger + TP_najem_prm
        else
          Tip_prostora := sqlPrijave_gib.FieldByName('TIP_PROSTOR_ID').AsInteger;

        Kategorija := KategorijaTipaProstora(TekociObrat, sqlPrijave_gib.FieldByName('VRSTA_PROSTORA').AsInteger, Tip_prostora);

        if ZapisObstaja then
          PopraviVrednosti
        else
          VstaviNoviZapis;
      end;
    end;

  begin       { ObdelajStatistikoSob }
    with dmObracun do begin
      sqlPrijave_gib.Close;
      sqlPrijave_gib.SQL.Clear;
      if (Recepcija_prm='PALACE') then   { ne gre v statistiko - kasnejši prihod, samo 'D' }
        sqlPrijave_gib.SQL.Add('select DISTINCT VRSTA_PROSTORA, TIP_PROSTOR_ID, PROSTOR_ID ' +
                                 'from PREMESTITEV ' +
                                'where OBRAT_ID = ' + IntToStr(TekociObrat) +
                                 ' and PRIJAVLJEN = ' +#39+'D'+#39+
                                 ' and STATUS = ' +#39+'A'+#39+
                                 ' and VRSTA_PROSTORA = 0 '+
                                 ' and VRSTA_STORITVE = ' + IntToStr(Bivanje) +
                                 ' and DAT_KON >= '+FormatSQLDate(Int(DatumDo))+
                                 ' and DAT_ZAC <= '+FormatSQLDate(Int(DatumDo)))
      else
        sqlPrijave_gib.SQL.Add('select DISTINCT VRSTA_PROSTORA, TIP_PROSTOR_ID, PROSTOR_ID ' +
                                 'from PREMESTITEV ' +
                                'where OBRAT_ID = ' + IntToStr(TekociObrat) +
                                 ' and PRIJAVLJEN <> ' +#39+'S'+#39+
                                 ' and STATUS = ' +#39+'A'+#39+
                                 ' and VRSTA_PROSTORA = 0 '+
                                 ' and VRSTA_STORITVE = ' + IntToStr(Bivanje) +
                                 ' and DAT_KON >= '+FormatSQLDate(Int(DatumDo))+
                                 ' and DAT_ZAC <= '+FormatSQLDate(Int(DatumDo)));
      sqlPrijave_gib.Open;

      while not sqlPrijave_gib.EOF do begin

        StSob := 1;
        PostaviInVpisiStatistiko;


        sqlPrijave_gib.Next;
      end;

      sqlPrijave_gib.Close;

      if (Recepcija_prm='PALACE') then   { ne gre v statistiko - kasnejši prihod }
        Exit;

      { kontrola kajsnejših prihodov }
      sqlPrijave_gib.Close;
      sqlPrijave_gib.SQL.Clear;
      sqlPrijave_gib.SQL.Add(KonvertSQL.Prevedi_SQL(
                              'select DISTINCT PREMESTITEV.VRSTA_PROSTORA, PREMESTITEV.TIP_PROSTOR_ID, PREMESTITEV.PROSTOR_ID, ' +
                                             'Trunc(PRIJAVA.DAT_PRI) as DAT_PRI '+
                               'from PREMESTITEV,PRIJAVA ' +
                              'where PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID '+
                               ' and PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID '+
                               ' and PREMESTITEV.OBRAT_ID = ' + IntToStr(TekociObrat) +
                               ' and PREMESTITEV.PRIJAVLJEN <> ' +#39+'S'+#39+
                               ' and PREMESTITEV.STATUS = ' +#39+'A'+#39+
                               ' and PREMESTITEV.VRSTA_STORITVE = ' + IntToStr(Bivanje) +
                               ' and PRIJAVA.DAT_PRI < '+FormatSQLDate(Int(DatumOd)) +
                               ' and PRIJAVA.DATUM_PRIHODA > '+FormatSQLDateTime(DatumOd)+
                               ' and PRIJAVA.DATUM_PRIHODA < '+FormatSQLDateTime(DatumDo) ));

      sqlPrijave_gib.Open;

      while not sqlPrijave_gib.EOF do begin

        StSob := Trunc(DatumOd) - Trunc(sqlPrijave_gib.FieldByName('DAT_PRI').AsDateTime);
        PostaviInVpisiStatistiko;


        sqlPrijave_gib.Next;
      end;
      sqlPrijave_gib.Close;
    end;
  end;

  procedure ObdelajSINT_KAPACITETE;
  begin
    try
      with dmObracun do begin
        sqlInsertSintKapacitete.Close;
        sqlInsertSintKapacitete.ParamByName('ObratOd').AsInteger := dmObracun.TekociObrat;
        sqlInsertSintKapacitete.ParamByName('ObratDo').AsInteger := dmObracun.TekociObrat;
//        sqlInsertSintKapacitete.ParamByName('DatumOd').AsDateTime:= dmObracun.DatumObracuna;
//        sqlInsertSintKapacitete.ParamByName('DatumDo').AsDateTime:= dmObracun.DatumObracuna;
        sqlInsertSintKapacitete.ParamByName('DatumOd').AsDateTime:= Trunc(dmObracun.DatumOd);
        sqlInsertSintKapacitete.ParamByName('DatumDo').AsDateTime:= Trunc(dmObracun.DatumDo-1);


        sqlInsertSintKapacitete.ExecSQL;
      end;
    except
    end;
  end;

begin     { ObdelajStatistiko }
  ObdelajStatistikoGostov;
  ObdelajStatistikoSob;

  ObdelajSINT_KAPACITETE;

end;

{-------------- analitika plaèanih storitev ---------------------}

procedure ObdelajAnalitikoPlacStor;
begin
  dmObracun.PripraviAnalitikoPlacaneStoritve(1);
end;


procedure DnevnoCiscenje;

  procedure SpremeniPodatkeRampe_Rezervacij;
  var
    dmSQL_R,dmSQL_F : TdmSql;
  begin
    try
      dmSQL_R:=TdmSql.Create(nil);

      if RampeModel_prm = 'TENSOR' then
        dmSQL_R.Query('select RAMPE.RAMPE_AI, RD.REZERVACIJA_ID, RAMPE.REGTABLICE, '+
                            ' RD.OBRAT_ID, RD.DATUM_ZAC, RD.DATUM_KON, RD.TIP_PROSTORA, RP.PROSTOR_ID, RAMPE.STORITEV_ID '+
                       ' from REZERV_DOLOCILA RD '+
                            ' left outer join (select min(PROSTOR_ID) PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID '+
                                               ' from REZERV_PROSTORI group by REZERVACIJA_ID, DOLOCILO_ID) RP on RP.REZERVACIJA_ID = RD.REZERVACIJA_ID and RP.DOLOCILO_ID = RD.DOLOCILO_ID '+
                            ' join RAMPE on RAMPE.REZERVACIJA_ID = RD.REZERVACIJA_ID '+
                      ' where not exists (select null from OBRAT_RAMPE RO where RO.OBRAT_ID = RD.OBRAT_ID and RO.SAMO_CHECK_ID=1) '+
                        ' and RD.OBRAT_ID = '+IntToStr(dmObracun.TekociObrat)+
                        ' and RD.DATUM_ZAC = '+FormatSQLDate(Int(dmObracun.DatumDo)), 'dbRecepc')
      else
        dmSQL_R.Query('select RAMPE.RAMPE_AI, RD.REZERVACIJA_ID, RAMPE.REGTABLICE, '+
                            ' RD.OBRAT_ID, RD.DATUM_ZAC, RD.DATUM_KON, RD.TIP_PROSTORA, RP.PROSTOR_ID, RAMPE.STORITEV_ID '+
                       ' from REZERV_DOLOCILA RD '+
                            ' left outer join (select min(PROSTOR_ID) PROSTOR_ID, REZERVACIJA_ID, DOLOCILO_ID '+
                                               ' from REZERV_PROSTORI group by REZERVACIJA_ID, DOLOCILO_ID) RP on RP.REZERVACIJA_ID = RD.REZERVACIJA_ID and RP.DOLOCILO_ID = RD.DOLOCILO_ID '+
                            ' join RAMPE on RAMPE.REZERVACIJA_ID = RD.REZERVACIJA_ID '+
                      ' where RD.OBRAT_ID = '+IntToStr(dmObracun.TekociObrat)+
                        ' and RD.DATUM_ZAC = '+FormatSQLDate(Int(dmObracun.DatumDo)), 'dbRecepc');

      while not dmSQL_R.SQL.EOF do begin

        dlgPalisada.Rampa_Novi := false;
        dlgPalisada.RampaAi := dmSQL_R.SQL.FieldByName('RAMPE_AI').AsInteger;
        dlgPalisada.ObratId := dmObracun.TekociObrat;
        dlgPalisada.RezervacijaId := dmSQL_R.SQL.FieldByName('REZERVACIJA_ID').AsInteger;
        dlgPalisada.RacunId := 0;
        dlgPalisada.PrijavaId := 0;
        dlgPalisada.daturaod := dmSQL_R.SQL.FieldByName('DATUM_ZAC').AsDateTime + StrToTime('00:00:01');;
        dlgPalisada.daturado := dmSQL_R.SQL.FieldByName('DATUM_KON').AsDateTime + StrToTime('23:59:00');
        dlgPalisada.RegTablice := dmSQL_R.SQL.FieldByName('REGTABLICE').AsString;
        dlgPalisada.StoritevId := dmSQL_R.SQL.FieldByName('STORITEV_ID').AsInteger;
        dlgPalisada.TipProstorId := dmSQL_R.SQL.FieldByName('TIP_PROSTORA').AsInteger;
        dlgPalisada.ProstorId := dmSQL_R.SQL.FieldByName('PROSTOR_ID').AsInteger;

        if dlgPalisada.SpremeniRampe then
          dmKronologija.VpisiKronologijo(dmObracun.TekociObrat,AppGlob.Uporabnik,Now,
                             'SAMODEJNO AKTIVIRANJE PODATKOV ZA PARKIRIŠÈE - REZ:'+
                             IntToStr(dmSQL_R.SQL.FieldByName('REZERVACIJA_ID').AsInteger));




        dmSQL_R.SQL.Next;
      end;
    except
    end;
  end;

  procedure ObdelajCancel_Rez_KK;
  var
    dmSQL_R,dmSQL_F : TdmSql;
    St_Slipa_int : integer;
    OK : boolean;
  begin
    try
      dmSQL_R:=TdmSql.Create(nil);

      dmSQL_R.Query('select RP.RACUN_ID, RP.RACUN_ZAP, '+
                           'RP.PRIJAVA_ID, RP.POZICIJA, '+
                           'RP.ZNESEK, '+
                           'RP.ACQTRANSREF, '+
                           'RP.OSEBA_ID '+
                     ' from RACUNI_PLACILA RP '+
                          ' join PRIJAVA P on P.PRIJAVA_ID = RP.PRIJAVA_ID and P.PRIJAVLJEN<>''D'''+
                    ' where RP.PRIJAVA_ID is not null '+
                      ' and RP.STATUS <> 3 '+
                      ' and RP.TIP_PLACILO_ID = 6 '+
                      ' and RP.RACUN_ID = 0 '+
                      ' and P.OBRAT_ID = '+IntToStr(dmObracun.TekociObrat), 'dbRecepc');

      while not dmSQL_R.SQL.EOF do begin

        St_Slipa_int := dmSQL_R.SQL.FieldByName('PRIJAVA_ID').AsInteger + dmSQL_R.SQL.FieldByName('POZICIJA').AsInteger;
        OK := CancelRez_Kreditno_Kartico_SixPay( dmSQL_R.SQL.FieldByName('PRIJAVA_ID').AsInteger,
                                                 St_Slipa_int,
                                                 dmSQL_R.SQL.FieldByName('ZNESEK').AsFloat, VodilnaValuta_prm,
                                                 dmSQL_R.SQL.FieldByName('OSEBA_ID').AsInteger,
                                                 dmSQL_R.SQL.FieldByName('ACQTRANSREF').AsString);


        if OK then begin
          dmSQL.Exec('update RACUNI_PLACILA set STATUS = 3 '+
                     ' where RACUN_ID = 0 '+
                       ' and POZICIJA = '+IntToStr(dmSQL_R.SQL.FieldByName('POZICIJA').AsInteger) +
                       ' and PRIJAVA_ID = '+IntToStr(dmSQL_R.SQL.FieldByName('PRIJAVA_ID').AsInteger), 'dbRecepc');


          dmKronologija.VpisiKronologijo(TekociObrat,AppGlob.Uporabnik,Now,
                         'STORNIRANJE REZERVACIJE KARTIÈNEGA PLAÈILA   '+
                         ' - P:'+IntToStr(dmSQL_R.SQL.FieldByName('PRIJAVA_ID').AsInteger)+
                         ' - '  +NazivGostaIzPrijave(dmSQL_R.SQL.FieldByName('PRIJAVA_ID').AsInteger) + ' - ' +
      //                   tblRacuni_placNazivPlacila.Value+' '+
                         FormatFloat('###,###,##0.00',dmSQL_R.SQL.FieldByName('ZNESEK').AsFloat));
        end;


        dmSQL_R.SQL.Next;
      end;
    except
    end;
  end;

begin
  try
    if PisiMetra_prm AND StornoMetraKart_prm  then begin
      dmSQL.Query('select KART_AI, ST_KARTICE from KARTPRIJ '+
                  ' where OBRAT_ID='+IntToStr(dmObracun.TekociObrat)+
                    ' and TIP_KART=' +#39+'P'+#39, 'dbRecepc');

      while not dmSQL.SQL.EOF do begin

        try
          if dmSQL.SQL.FieldByName('KART_AI').AsInteger <> dmSQL.SQL.FieldByName('ST_KARTICE').AsInteger then
            CrnaListaMETRA_kartice(dmSQL.SQL.FieldByName('ST_KARTICE').AsInteger, dmObracun.TekociObrat);
        except
        end;

        dmSQL.SQL.Next;
      end;

    end;

// 22.05.2019 omejitev DAT_PRI < danes
    dmSQL.Exec('update KARTPRIJ set TIP_KART='+#39+'X'+#39+
               ' where OBRAT_ID='+IntToStr(dmObracun.TekociObrat)+
                 ' and DAT_PRI<'+FormatSQLDate(Int(dmObracun.DatumDo))+
                 ' and TIP_KART=' +#39+'P'+#39, 'dbRecepc');

    dmSQL.Exec('update KARTPRIJ set TIP_KART='+#39+'X'+#39+
               ' where KART_AI in ( '+
                    'select KART_AI from KARTPRIJ left outer join PRIJAVA on KARTPRIJ.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID '+
                    ' where coalesce(PRIJAVA.PRIJAVLJEN,'+#39+'N'+#39+') <> '+#39+'D'+#39+
                      ' and KARTPRIJ.TIP_KART = '+#39+'R'+#39+')', 'dbRecepc');

// Obdelava neuporabnih sob
// postavitev na neuporabna
    dmSQL.Exec('update PROSTOR set STATUS_PROSTOR=3, STATUS_Z=3 '+
               ' where STATUS_N = 3 '+
                 ' and STATUS_PROSTOR not in (1,3) '+
                 ' and DAT_NEUPORAB_OD <= '+FormatSQLDate(Int(dmObracun.DatumDo))+
                 ' and DAT_NEUPORAB_DO > '+FormatSQLDate(Int(dmObracun.DatumDo))+
                 ' and OBRAT_ID = '+IntToStr(dmObracun.TekociObrat), 'dbRecepc');

    dmSQL.Exec('update PROSTOR set STATUS_PROSTOR=3, STATUS_Z=3, STATUS_N=3, '+
                                 ' DAT_NEUPORAB_OD = (select min(PS.DATUM_OD) '+
                                                     '  from PROSTOR_STANJE PS '+
                                                     ' where PS.STATUS = 3 '+
                                                     '   and PS.DATUM_OD <= '+FormatSQLDate(Int(dmObracun.DatumDo))+
                                                     '   and PS.DATUM_DO > '+FormatSQLDate(Int(dmObracun.DatumDo))+
                                                     '   and PS.OBRAT_ID = PROSTOR.OBRAT_ID '+
                                                     '   and PS.VRSTA_PROSTORA = PROSTOR.VRSTA_PROSTORA '+
                                                     '   and PS.PROSTOR_ID = PROSTOR.PROSTOR_ID '+
                                                     '), '+
                                 ' DAT_NEUPORAB_DO = (select min(PS.DATUM_DO) '+
                                                     '  from PROSTOR_STANJE PS '+
                                                     ' where PS.STATUS = 3 '+
                                                     '   and PS.DATUM_OD <= '+FormatSQLDate(Int(dmObracun.DatumDo))+
                                                     '   and PS.DATUM_DO > '+FormatSQLDate(Int(dmObracun.DatumDo))+
                                                     '   and PS.OBRAT_ID = PROSTOR.OBRAT_ID '+
                                                     '   and PS.VRSTA_PROSTORA = PROSTOR.VRSTA_PROSTORA '+
                                                     '   and PS.PROSTOR_ID = PROSTOR.PROSTOR_ID '+
                                                     ') '+
               ' where PROSTOR_ID in '+
                  '(select PROSTOR_ID from PROSTOR_STANJE '+
                   ' where STATUS = 3 '+
                   '   and DATUM_OD <= '+FormatSQLDate(Int(dmObracun.DatumDo))+
                   '   and DATUM_DO > '+FormatSQLDate(Int(dmObracun.DatumDo))+
                   '   and OBRAT_ID = '+IntToStr(dmObracun.TekociObrat) +
                  ') '+
                 ' and STATUS_PROSTOR not in (1,3) '+
                 ' and OBRAT_ID = '+IntToStr(dmObracun.TekociObrat), 'dbRecepc');



// sprostitev neuporabnih
    if Facility then
      dmCheckPTT.ZapisiStatusSobeFacility(0, dmObracun.TekociObrat,0, Int(dmObracun.DatumDo),Int(dmObracun.DatumDo), '');

    dmSQL.Exec('update PROSTOR set STATUS_PROSTOR='+IntToStr(StatusSobeOdjava_prm)+', '+
                                  'STATUS_Z='+IntToStr(StatusSobeOdjava_prm)+', '+
                                  'STATUS_N=null, '+
				                          'DAT_NEUPORAB_OD=null, '+
                                  'DAT_NEUPORAB_DO=null, '+
				                          'OPOMBA=null '+
               ' where STATUS_N = 3 '+
                 ' and STATUS_PROSTOR = 3 '+
                 ' and DAT_NEUPORAB_DO <= '+FormatSQLDate(Int(dmObracun.DatumDo))+
                 ' and OBRAT_ID = '+IntToStr(dmObracun.TekociObrat), 'dbRecepc');

    dmSQL.Exec('update PROSTOR set STATUS_PROSTOR='+IntToStr(StatusSobeOdjava_prm)+', '+
                                  'STATUS_Z='+IntToStr(StatusSobeOdjava_prm)+', '+
                                  'STATUS_N=null, '+
				                          'DAT_NEUPORAB_OD=null, '+
                                  'DAT_NEUPORAB_DO=null, '+
				                          'OPOMBA=null '+
               ' where PROSTOR_ID in '+
                  '(select PROSTOR_ID from PROSTOR_STANJE '+
                   ' where STATUS = 3 '+
                   '   and DATUM_DO >= '+FormatSQLDate(Int(dmObracun.DatumOd))+
                   '   and DATUM_DO <= '+FormatSQLDate(Int(dmObracun.DatumDo))+
                   '   and OBRAT_ID = '+IntToStr(dmObracun.TekociObrat) +
                   '   and not exists (select null '+
                                       ' from PROSTOR_STANJE '+
                                      ' where STATUS = 3 '+
                                        ' and DATUM_OD <= '+FormatSQLDate(Int(dmObracun.DatumDo))+
                                        ' and DATUM_DO > '+FormatSQLDate(Int(dmObracun.DatumDo))+
                                        ' and OBRAT_ID = '+IntToStr(dmObracun.TekociObrat)+') '+
                  ') '+
                 ' and STATUS_N = 3 '+
                 ' and STATUS_PROSTOR = 3 '+
                 ' and OBRAT_ID = '+IntToStr(dmObracun.TekociObrat), 'dbRecepc');


//
    if PrijavaRegOznaka_prm then
      dmSQL.Exec('update PRIJAVA set REGTABLICA=null '+
                 ' where OBRAT_ID='+IntToStr(dmObracun.TekociObrat)+
                   ' and PRIJAVLJEN != ''D'''+
                   ' and coalesce(REGTABLICA,'''')<>''''', 'dbRecepc');


  except
  end;


  if Rampe_prm AND Rampe_SamoPrijava_prm then begin
    SpremeniPodatkeRampe_Rezervacij;
  end;


//    Rez_KK
//  if Obdelaj_SixPay_prm and Rezerviraj_SixPay_prm then
//      ObdelajCancel_Rez_KK;

end;

{-------------- obdelava status gostov - stalnost ---------------------}

procedure ObdelajStatusGosta;
var
  dmSQL_S : TdmSql;
  Stavek : string;
begin
  if AutoUpdateStatGost_prm then
    try
      dmSQL_S:=TdmSql.Create(nil);

      dmSQL_S.Query('select STATUS_GOSTA_ID, BIV_OD, BIV_DO, NOC_OD, NOC_DO '+
                     ' from STATUS_GOSTA where nvl(BIV_OD,0)<>0 and nvl(NOC_OD,0)<>0 '+
                    ' order by BIV_OD, NOC_OD', 'dbRecepc');

      while not dmSQL_S.SQL.EOF do begin

        Stavek := 'update GOST set STALNOST = '+IntToStr(dmSQL_S.SQL.FieldByName('STATUS_GOSTA_ID').AsInteger)+
                  ' where GOST_ID in ( '+
                  ' select GOST_ID from ( '+
                  ' select PRIJAVA.GOST_ID, '+
                  '        COUNT(PRIJAVA.PRIJAVA_ID) as BIVANJA, '+
                  '        SUM(PRIJAVA.DAT_ODH-trunc(PRIJAVA.DAT_PRI)) as ST_NOCI '+
                  ' from PRIJAVA '+
                  ' where PRIJAVA.PRIJAVLJEN <> ''S'''+
                  ' group by PRIJAVA.GOST_ID '+
                  ' ) '+
                  ' where ';

        if dmSQL_S.SQL.FieldByName('BIV_DO').AsInteger <> 0 then
          Stavek := Stavek + '((BIVANJA between '+IntToStr(dmSQL_S.SQL.FieldByName('BIV_OD').AsInteger)+
                                          ' and '+IntToStr(dmSQL_S.SQL.FieldByName('BIV_DO').AsInteger)+')'
        else
          Stavek := Stavek + '((BIVANJA >= '+IntToStr(dmSQL_S.SQL.FieldByName('BIV_OD').AsInteger)+')';

        Stavek := Stavek + ' or ';

        if dmSQL_S.SQL.FieldByName('NOC_DO').AsInteger <> 0 then
          Stavek := Stavek + '(ST_NOCI between '+IntToStr(dmSQL_S.SQL.FieldByName('NOC_OD').AsInteger)+
                                          ' and '+IntToStr(dmSQL_S.SQL.FieldByName('NOC_DO').AsInteger)+'))'
        else
          Stavek := Stavek + '(ST_NOCI >= '+IntToStr(dmSQL_S.SQL.FieldByName('NOC_OD').AsInteger)+'))';

        Stavek := Stavek + ' and STALNOST <> '+IntToStr(dmSQL_S.SQL.FieldByName('STATUS_GOSTA_ID').AsInteger)+')';


        dmSQL.Exec(Stavek, 'dbRecepc');


        dmSQL_S.SQL.Next;
      end;

    except
    end;
end;

{-------------- analiza odprtega salda ---------------------}

function ZadnjiObracunVMesecu : boolean;
var
  Year, Month, Day : Word;
begin
  if AnalizaSaldaDnevno_prm then
    Result := true

  else begin
    DecodeDate(Int(dmObracun.DatumDo), Year, Month, Day);
    Result := Day = 1;
  end;
end;

procedure ObdelajAnalizoOdprtegaSalda;
begin
  with dmObracun do
    PripraviAnalizoOdprtegaSalda(TekociObrat,DatumObracuna);
end;


procedure TfrmObracun.actCloseExecute(Sender: TObject);
begin
  self.Close;
end;

procedure TfrmObracun.actIzpisExecute(Sender: TObject);
begin
  try
    if QRDnevniObrac = nil then begin
      QRDnevniObrac:=TQRDnevniObrac.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRDnevniObrac');
      Prevedi_formo(19, QRDnevniObrac);
    end;

    with dmObracun do
      if IzbraniObracunOK(DatumObracuna,DatumOd,DatumDo) then begin

        with QRDnevniObrac do begin
          AnalitikaPrijav := AnalitikaObr_prm;

          if OutputBin_Izp_prm <> 0 then
            QuickReport.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

          try
            QuickReport.Preview;
            {QuickReport.Print;}

          except
            QuickReport.QRPrinter.Free;
            QuickReport.QRPrinter := nil;
          end;
        end;

      end;
  finally
    QRDnevniObrac.Free;
    QRDnevniObrac:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmObracun.actIztrReceptExecute(Sender: TObject);
begin
  try
    if frmIztrzekReceptor = nil then begin
      frmIztrzekReceptor:=TfrmIztrzekReceptor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmIztrzekReceptor');
      Prevedi_formo(19, frmIztrzekReceptor);
    end;
//    frmIztrzekReceptor.btnCancel.enabled:=False;
//    frmObracun.FormoVpanelo(frmIztrzekReceptor);
    PripraviBMformo(frmIztrzekReceptor);
    frmIztrzekReceptor.ObdelajIztrzekReceptorja;
  finally
//    frmIztrzekReceptor.Free;
//    frmIztrzekReceptor:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmObracun.actIztrzekExecute(Sender: TObject);
begin
  try
    if frmIztrzek = nil then begin
      frmIztrzek:=TfrmIztrzek.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmIztrzek');
      Prevedi_formo(19, frmIztrzek);
    end;
//    frmIztrzek.btnCancel.enabled:=False;
//    frmObracun.FormoVpanelo(frmIztrzek);
    PripraviBMformo(frmIztrzek);
    frmIztrzek.ObdelajIztrzekRecepcije(0);
  finally
//    frmIztrzek.Free;
//    frmIztrzek:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

{----------------------------------------------------------}

procedure TfrmObracun.actObracunExecute(Sender: TObject);
var
  OK : boolean;

  function CasivniIntervalOK : boolean;
  var
    StariSaldo : Double;
    OK : boolean;

    procedure ZapisiTecajnico;
    const
      Tec : Double = 239.64;
    var
      T_ID : Integer;
      Tec_str : string;
    begin
      str(Tec:13:4, Tec_str);

      dmSQL.Query('select TECAJNICA_ID, DAT_VELJ_OD, DAT_VELJ_DO '+
                  'from TECAJNICA where TECAJNICA_ID = (select max(TECAJNICA_ID) as ID from TECAJNICA)', 'dbRecepc');

      if (not dmSQL.Prazno) then
        T_ID := dmSQL.SQL.FieldByName('TECAJNICA_ID').AsInteger
      else
        T_ID := 0;

      if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('DAT_VELJ_OD').AsDateTime >= EuroDatum_prm) then begin
         // obstaja

        if Frac(dmSQL.SQL.FieldByName('DAT_VELJ_OD').AsDateTime) = 0 then
          dmSQL.Exec('update TECAJNICA set DAT_VELJ_OD = '+FormatSQLDateTime(EuroDatum_prm+EncodeTime(0,1,0,0))+
                     ' where TECAJNICA_ID = '+IntToStr(T_ID), 'dbRecepc');

        dmSQL.Exec('update TECAJ SET NAK_TEC_EFE=1, NAK_TEC_CEK=1, SRE_TEC=1, PRO_TEC_EFE=1, PRO_TEC_CEK=1 '+
                   ' where VALUTA_ID = '+IntToStr(978) +
                     ' and TECAJNICA_ID = '+IntToStr(T_ID), 'dbRecepc');
        if dmSQL.SQL.RowsAffected = 0 then
          dmSQL.Exec('insert into TECAJ '+
                     '(TECAJNICA_ID, VALUTA_ID, EM, NAK_TEC_EFE, NAK_TEC_CEK, SRE_TEC, PRO_TEC_EFE, PRO_TEC_CEK ) '+
                     'values ('+IntToStr(T_ID)+','+
                                IntToStr(978)+','+
                                IntToStr(1)+','+
                                IntToStr(1)+','+
                                IntToStr(1)+','+
                                IntToStr(1)+','+
                                IntToStr(1)+','+
                                IntToStr(1)+')', 'dbRecepc');

        dmSQL.Exec('update TECAJ SET NAK_TEC_EFE=239.64, NAK_TEC_CEK=239.64, SRE_TEC=239.64, PRO_TEC_EFE=239.64, PRO_TEC_CEK=239.64 '+
                    'where VALUTA_ID = '+IntToStr(705) +
                     ' and TECAJNICA_ID = '+IntToStr(T_ID), 'dbRecepc');
        if dmSQL.SQL.RowsAffected = 0 then
          dmSQL.Exec('insert into TECAJ '+
                     '(TECAJNICA_ID, VALUTA_ID, EM, NAK_TEC_EFE, NAK_TEC_CEK, SRE_TEC, PRO_TEC_EFE, PRO_TEC_CEK ) '+
                     'values ('+IntToStr(T_ID)+','+
                                IntToStr(705)+','+
                                IntToStr(1)+','+
                                Tec_str+','+
                                Tec_str+','+
                                Tec_str+','+
                                Tec_str+','+
                                Tec_str+')', 'dbRecepc');
      end

      else begin
        T_ID := T_ID + 1;

        dmSQL.Exec('insert into TECAJNICA '+
                   '(TECAJNICA_ID, TIP_TECAJNICA, DAT_VELJ_OD, DAT_VELJ_DO) '+
                   'values ('+IntToStr(T_ID)+','+
                              #39+'I'+#39+',' +
                              FormatSQLDateTime(EuroDatum_prm+EncodeTime(0,1,0,0))+','+
                              FormatSQLDateTime(EuroDatum_prm+1)+')', 'dbRecepc');

        //insert teèaja za Euro
        dmSQL.Exec('insert into TECAJ '+
                   '(TECAJNICA_ID, VALUTA_ID, EM, NAK_TEC_EFE, NAK_TEC_CEK, SRE_TEC, PRO_TEC_EFE, PRO_TEC_CEK ) '+
                   'values ('+IntToStr(T_ID)+','+
                              IntToStr(978)+','+
                              IntToStr(1)+','+
                              IntToStr(1)+','+
                              IntToStr(1)+','+
                              IntToStr(1)+','+
                              IntToStr(1)+','+
                              IntToStr(1)+')', 'dbRecepc');

        //insert teèaja za SIT
        dmSQL.Exec('insert into TECAJ '+
                   '(TECAJNICA_ID, VALUTA_ID, EM, NAK_TEC_EFE, NAK_TEC_CEK, SRE_TEC, PRO_TEC_EFE, PRO_TEC_CEK ) '+
                   'values ('+IntToStr(T_ID)+','+
                              IntToStr(705)+','+
                              IntToStr(1)+','+
                              Tec_str+','+
                              Tec_str+','+
                              Tec_str+','+
                              Tec_str+','+
                              Tec_str+')', 'dbRecepc');
      end;

(*
select tecajnica.TECAJNICA_ID, tecajnica.dat_velj_od,tecajnica.dat_velj_do where tecajnica.dat_velj_od>=FormatSqlDate(Eurodatum)



2. update z zaèetno uro

update tecajnica set dat_velj_od=dat_velj_od+zacetna_ura where tecajnica.dat_velj_od>=FormatSqlDate(Eurodatum)



3. insert èe ni teèaja za Euro

INSERT INTO TECAJ (TECAJNICA_ID, VALUTA_ID, EM,  NAK_TEC_EFE, NAK_TEC_CEK,SRE_TEC, PRO_TEC_EFE, PRO_TEC_CEK ) VALUES (TECAJNICA_ID,978,1,1,1,1,1,1) WHERE tecajnica_id=??



//ZA ZIHER ÈE OBSTAJA

UPDATE TECAJ SET  NAK_TEC_EFE=1, NAK_TEC_CEK=1,SRE_TEC=1, PRO_TEC_EFE=1, PRO_TEC_CEK=1 WHERE VALUTA_ID=978



4. insert èe ni teèaja za Euro



INSERT INTO TECAJ (TECAJNICA_ID, VALUTA_ID, EM, NAK_TEC_EFE, NAK_TEC_CEK,SRE_TEC, PRO_TEC_EFE, PRO_TEC_CEK ) VALUES (TECAJNICA_ID,705,1.239.64,239.64,239.64,239.64,239.64) WHERE tecajnica_id=??



// ZA ZIHER

UPDATE TECAJ SET  NAK_TEC_EFE=239.64, NAK_TEC_CEK=239.64,SRE_TEC=239.64, PRO_TEC_EFE=239.64, PRO_TEC_CEK=239.64 WHERE VALUTA_ID=705
*)



    end;

    procedure TvoriNoviZapis;
    var
      zs_str, Tekst : string;
    begin
      with dmObracun do begin
        DatumObracuna := Int(DatumOd);

        Tekst := '';
        if (UpperCase(Application.Title) = 'OBRACUN') then
          Tekst := 'OBR - ';
        Tekst := Tekst + 'SPROŽITEV DNEVNEGA OBRAÈUNA';

        dmKronologija.VpisiKronologijo(TekociObrat,AppGlob.Uporabnik,Now,Tekst);

        if PrenosEuro_prm AND (VodilnaValuta_prm=SifraEuro) AND (DatumObracuna < EuroDatum_prm) then begin
          VodilnaValuta_prm := SifraTolar;
          TekocaValuta      := VodilnaValuta_prm;
          SIT_str           := 'SIT';
          EuroAktiven_prm   := false;
        end;

        if PrenosEuro_prm AND (Date = EuroDatum_prm) then
          try
            ZapisiTecajnico;
          except
          end;


        if PrenosEuro_prm AND (VodilnaValuta_prm=SifraEuro) AND (DatumObracuna = EuroDatum_prm) then
          StariSaldo := StariSaldo / 239.64;

        str(StariSaldo:13:2,zs_str);

        dmSQL.Exec('insert into OBRACUN '+
                   '(OBRAT_ID, DATUM_URA_OD, DATUM_URA_DO, DATUM, ZACETNI_SALDO, OSEBA_ID) '+
                   'values ('+IntToStr(TekociObrat)+','+
                              FormatSQLDateTime(DatumOd)+','+
                              FormatSQLDateTime(DatumDo)+','+
                              FormatSQLDate(DatumObracuna)+','+
                              zs_str+','+
                              IntToStr(TekocaOseba)+')', 'dbRecepc');

      end;
    end;

    function BlokadaObracunaOK : boolean;
    var
      H,M,S,Ms : word;
    begin
      Result := true;

      if BlokadaMejUre_prm <> 0 then begin
        DecodeTime(dmObracun.DatumDo, H,M,S,Ms);

        if H < BlokadaMejUre_prm then
          Result := false;

      end;
    end;

    function PonovniObracun : boolean;
    var
      Tekst : string;
    begin
      Result := false;
      try
        with dmObracun do begin
          Tekst := PrevedenTekst('DNEVNI OBRAÈUN ZA DAN  "')+DateToStr(dmSQL.SQL.FieldByName('DATUM').AsDateTime)+
                   PrevedenTekst('"  JE BIL SPROŽEN  "')+DateTimeToStr(dmSQL.SQL.FieldByName('DATUM_URA_DO').AsDateTime)+'".'#13#13+
                   {'PREVERI ALI JE OBRAÈUN ŠE VEDNO V TEKU, ALI PA JE PRIŠLO DO MOREBITNE NAPAKE!'#13#13#13+}
                   PrevedenTekst('PREVERI ALI JE OBRAÈUN ŠE VEDNO V TEKU!')+#13#13+
                   PrevedenTekst(' -  V primeru, ko je obraèun še vedno v teku, zapustimo postopek!')+#13+
                   PrevedenTekst(' -  V primeru morebitne napake v obraèunu, ponovimo obdelavo dnevnega obraèuna!')+#13#13#13+
                   PrevedenTekst('ALI PONOVIMO DNEVNI OBRAÈUN?');

          Result := MessageDlg(Tekst,mtWarning,[mbCancel, mbRetry],0) = mrRetry;

          if Result then begin
            if Prevedi_prm then
              Tekst := 'Potvrdi ponovo obradu dnevnog obraèuna!'
            else
              Tekst := 'Ali resnièno ponovimo obdelavo dnevnega obraèuna!';
            Result := SporociloPotrdi(Tekst);
          end;

          if Result then begin
            DatumObracuna := dmSQL.SQL.FieldByName('DATUM').AsDateTime;
            DatumOd := dmSQL.SQL.FieldByName('DATUM_URA_DO').AsDateTime;

            dmSQL.Exec('delete from OBRACUN '+
                       ' where OBRAT_ID='+IntToStr(TekociObrat)+
                              ' and DATUM='+FormatSQLDate(DatumObracuna), 'dbRecepc');
            dmSQL.Exec('delete from SINT_STORITVE '+
                       ' where OBRAT_ID='+IntToStr(TekociObrat)+
                              ' and DATUM='+FormatSQLDate(DatumObracuna), 'dbRecepc');
            dmSQL.Exec('delete from SINT_GOSTI '+
                       ' where OBRAT_ID='+IntToStr(TekociObrat)+
                              ' and DATUM='+FormatSQLDate(DatumObracuna), 'dbRecepc');
            dmSQL.Exec('delete from SINT_PLACILA '+
                       ' where OBRAT_ID='+IntToStr(TekociObrat)+
                              ' and DATUM='+FormatSQLDate(DatumObracuna), 'dbRecepc');
            dmSQL.Exec('delete from SINT_POPUSTI '+
                       ' where OBRAT_ID='+IntToStr(TekociObrat)+
                              ' and DATUM='+FormatSQLDate(DatumObracuna), 'dbRecepc');
            dmSQL.Exec('delete from SINT_PRIJAVE '+
                       ' where OBRAT_ID='+IntToStr(TekociObrat)+
                              ' and DATUM='+FormatSQLDate(DatumObracuna), 'dbRecepc');
            dmSQL.Exec('delete from SINT_SOBE '+
                       ' where OBRAT_ID='+IntToStr(TekociObrat)+
                              ' and DATUM='+FormatSQLDate(DatumObracuna), 'dbRecepc');
//            dmSQL.Exec('delete from SINT_KAPACITETE '+
//                       ' where OBRAT_ID='+IntToStr(TekociObrat)+
//                              ' and DATUM='+FormatSQLDate(DatumObracuna), 'dbRecepc');
            dmSQL.Exec('delete from SINT_KAPACITETE '+
                       ' where OBRAT_ID='+IntToStr(TekociObrat)+
                              ' and DATUM between '+FormatSQLDate(DatumOd)+' and '+FormatSQLDate(DatumDo-1), 'dbRecepc');
            dmSQL.Exec('delete from PLACANE_STOR '+
                       ' where OBRAT_ID='+IntToStr(TekociObrat)+
                              ' and DATUM='+FormatSQLDate(DatumObracuna), 'dbRecepc');
          end;
        end;
      except
      end;
    end;

    function PodatkiOK : boolean;
    var
      Tekst : string;
    begin
      Result := true;

      if PozorGosti_prm then begin
        dmSQL.Query('select count(1) CNT from PRIJAVA '+
                    'where OBRAT_ID = '+IntToStr(dmObracun.TekociObrat)+
                     ' and PRIJAVLJEN=''D'''+
                     ' and DAT_ODH < '+FormatSQLDate(Int(dmObracun.DatumDo)), 'dbRecepc');

        if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('CNT').AsInteger>0) then begin

          if Prevedi_prm then
            Tekst := 'V hotelu so prijavljeni gosti, ki imajo datum odhoda manjši od današnjega dne!'+#13+
                     'Tem gostom bo obraèun podalšal bivanje!'+#13#13+
                     'Ali želimo prekiniti obraèun in roèno urediti goste?'
          else
            Tekst := 'V hotelu so prijavljeni gosti, ki imajo datum odhoda manjši od današnjega dne!'+#13+
                     'Tem gostom bo obraèun podalšal bivanje!'+#13#13+
                     'Ali želimo prekiniti obraèun in roèno urediti goste?';
          Result := not SporociloPotrdi(Tekst);

          if not Result then
            SplosnoSporocilo('Obraèun je prekinjen');
        end;
      end;
    end;

  begin
    with dmObracun do begin
      DatumDo := Now;
      SaldoDneva := 0;
      OK := false;

      REPEAT
        dmSQL.Query('select * from OBRACUN '+
                    'where OBRAT_ID = '+IntToStr(TekociObrat)+
                     ' and DATUM_URA_DO = (select Max(DATUM_URA_DO) from OBRACUN '+
                                           'where OBRAT_ID='+IntToStr(TekociObrat)+')', 'dbRecepc');

        if dmSQL.Prazno then begin
          ObracunskihDni := 1;
          DatumOd := DatumDo - 1;
          StariSaldo := 0;

          if PodatkiOK then begin
            TvoriNoviZapis;
            Result := true;
          end
          else
            Result := false;
          OK := true;
        end

        else begin
          ObracunskihDni := Int(DatumDo) - Int(dmSQL.SQL.FieldByName('DATUM_URA_DO').AsDateTime);
          if ObracunskihDni >= 1  then begin
            if BlokadaObracunaOK then begin
              DatumOd := dmSQL.SQL.FieldByName('DATUM_URA_DO').AsDateTime;
              StariSaldo := dmSQL.SQL.FieldByName('KONCNI_SALDO').AsFloat;

              if PodatkiOK then begin
                TvoriNoviZapis;
                Result := true;
              end
              else
                Result := false;
            end
            else begin
              if not AvtomatskiObracun_prm then
                SplosnaNapaka(PrevedenTekst('Za izvedbo obraèuna je potrebno poèakati do ')+IntToStr(BlokadaMejUre_prm)+PrevedenTekst(' ure!'));
              Result := false;
            end;
            OK := true;
          end

          else if AvtomatskiObracun_prm then begin
            Result := false;
            OK := true;
          end

          else if (ObracunskihDni = 0) AND (dmSQL.SQL.FieldByName('KONCNI_SALDO').Value = null) then begin
            OK := not PonovniObracun;
            Result := false;
          end

          else begin
            if Prevedi_prm then
              SplosnaNapaka('Od posljednog obraèuna još nije prošao dan!')
            else
              SplosnaNapaka('Od prejšnjega obraèuna ni pretekel dan!');
            Result := false;
            OK := true;
          end;

        end;
      UNTIL OK;
    end;
  end;

  function Status_id(Niz:string) : string;
  begin
    Result := '99';
    try
      dmSQL.Query('select * from STATUS_GOSTA where upper(NAZIV) like '''+Niz+'%''', 'DBRECEPC');

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('STATUS_GOSTA_ID').AsString<>'') then begin
        Result := dmSQL.SQL.FieldByName('STATUS_GOSTA_ID').AsString;
      end;
    except
    end;
  end;

  procedure PosljiObracunEmail;
  type priponka = record
    PriponkaPOT: string;
  end;
  var
    priponke: array [0..10] of priponka;
    Zadeva,Telo, OldName, NewName: string;

    nit: Thandle;
    dodajprejemnika: Tdodajprejemnika;
    dodajpriponko: Tdodajpriponko;
    dodaj_vrstico_k_telesu: Tdodaj_vrstico_k_telesu;
    posljimail: Tposljimail;
    i: Integer;
    n: ShortString;


    function File_OK(fName: string): boolean;

      function CheckAttributes(FileNam: string): boolean;
      var
        fa: Integer;
      begin
        fa := GetFileAttributes(PChar(FileNam));
        if (fa and FILE_ATTRIBUTE_READONLY) = 1 then
        {if fa = 33 then}
          Result :=false
        else
          Result :=true;
      end; (* CheckAttributes *)

    begin
      if not FileExists(fName) then begin
        Result:=False;
        Exit;
      end;

      if CheckAttributes(fName) then
        Result := True
      else
        Result:=False;
    end;

    procedure Pocakaj;
    var
      TC : TTimer;
    begin
      timeout := false;
      TC := Ttimer.create(Application);
      TC.Interval := 20000;
      TC.OnTimer := frmObracun.TCtimeout;
      TC.Enabled := true;

      while (not File_OK(OldName)) and (not timeout) do begin
        Application.ProcessMessages;
        Sleep(10);
      end;
      TC.Free;
    end;

  begin
    nit := LoadLibrary('SMTP.dll');
    if nit > 0 then
    begin
      @dodajprejemnika := GetprocAddress(nit, 'dodajprejemnika');
      @dodajpriponko := GetprocAddress(nit, 'dodajpriponko');
      @dodaj_vrstico_k_telesu := GetprocAddress(nit, 'dodaj_vrstico_k_telesu');
      @posljimail := GetprocAddress(nit, 'posljimail');

      dodajprejemnika(EmailPrejemnik_Porocilo_prm, false);
      {if EmailPosiljatelj then
        dodajprejemnika(EmailNaslov_Porocilo_prm, false);}

      // predmet in telo
      Zadeva := 'Obraèun recepcije '+DateToStr(dmObracun.DatumObracuna);
      Telo := 'Pozdravljeni,'+#13+#13+
              'Sporoèamo vam, da je v priponki pregled dnevnega obraèuna recepcije za dan '+DateToStr(dmObracun.DatumObracuna)+'.'+#13+#13+
              'Želimo Vam lep in uspešen dan';

      dodaj_vrstico_k_telesu(Telo);

      OldName := FPotZaWord+'DOKUMENT\'+OsnovniPdfFile_prm;
      NewName := FPotZaWord+'DOKUMENT\'+'OBRACUN_'+FormatDateTime('dd-mm-yyyy',dmObracun.DatumObracuna)+'.PDF';

      if not File_OK(OldName) then
        Pocakaj;

      if RenameFile(OldName, NewName) then
        priponke[0].PriponkaPOT := NewName
      else
        priponke[0].PriponkaPOT := OldName;


      for i := 0 to 10 do
        if priponke[i].PriponkaPOT <> '' then
          dodajpriponko(priponke[i].PriponkaPOT);

      try
        if not posljimail(SMTP_host_prm, SMTP_port_prm, SMTP_user_prm, SMTP_pass_prm, AUTHm_prm,
                      EmailNaslov_Porocilo_prm, Zadeva, n) then
          MessageDlg(PrevedenTekst('Elektronska pošta NI uspešno poslana!  NAPAKA: ')+n,mtError,[mbOk],0);
        {else
          MessageDlg(PrevedenTekst('Elektronska pošta je uspešno poslana!'),mtInformation,[mbOk],0);}

        FreeLibrary(nit);
      except
        on e:exception do begin
          Showmessage('NAPAKA PRI POŠILJANJU POŠTE:' + e.message );
        end;
      end;

    end;
  end;

var
  Tekst,stari : string;
begin
  TekstErr := '';
  if Prevedi_prm then
    Tekst := 'Izdelava dnevnog obraèuna'
  else
    Tekst := 'Izdelava dnevnega obraèuna';

  if AvtomatskiObracun_prm then
    OK := true
  else
    OK := SporociloPotrdi(Tekst);

  if OK then
    if CasivniIntervalOK then begin

//      if (UpperCase(Application.Title) = 'OBRACUN') then
//        EmptyWorkingSet( GetCurrentProcess() );

      try
        if Oracle {AND Transaction_prm} then begin
          if dmBazeRos.DBRECEPCIJA.InTransaction then
            dmBazeRos.DBRECEPCIJA.Commit;

          dmSQL.Exec('COMMIT', 'dbRecepc');
          dmBazeROS.dbRecepcija.Commit;
        end;
      except
      end;

      if Oracle AND Transaction_prm then
        dmBazeROS.dbRecepcija.StartTransaction;

      try
        if Fiskal_prm then
          dmReta.Zakljucni_Obracun;

        dmObracun.Status_id_OTROK := Status_id('OTROK');

        frmDelamPozor.PrikazOpozorilo('  Kontroliranje gostov ','Delam...');
        KontrolirajGoste;

        with dmObracun do begin
          SqlPrijave.Close;
          SqlPrijave.ParamByName('Obrat').AsInteger := TekociObrat;
          SqlPrijave.ParamByName('Datum').AsDateTime := Int(DatumDo);
          SqlPrijave.ParamByName('DatumP').AsDateTime := DatumOd;
          SqlPrijave.Prepare;
          SqlPrijave.Open;
        end;

        frmDelamPozor.PrikazOpozorilo('  Izdelava dnevnega obraèuna ','Delam...');
        ObdelajObracun;

        frmDelamPozor.PrikazOpozorilo('  Izdelava dnevnih podatkov ','Delam...');
        ObdelajDnevnePodatke;

        frmDelamPozor.PrikazOpozorilo('  Izdelava dnevne statistike ','Delam...');
        ObdelajStatistiko;


//--------------------------------------
(*        frmDelamPozor.PrikazOpozorilo('  Izdelava analitike plaèanih storitev ','Delam...');
        ObdelajAnalitikoPlacStor;

        if PrenosEuro_prm AND (Date = EuroDatum_prm) then begin
          frmDelamPozor.PrikazOpozorilo('  Priprava podatkov za prenos EURO  ','Delam...');
          dmObracun.ObdelajPrenosEuro;
        end;   *)
//--------------------------------------


        if Oracle AND Transaction_prm then
          dmBazeROS.dbRecepcija.Commit;

        with dmObracun do
          SqlPrijave.Close;

        OK := true;

        if AutoIzpisObrac_prm then begin
          if IzpisObracPdf_prm then begin
            try
              stari:=SetDefaultPrinter(PDF_Tiskalnik_prm, false);
            except
            end;
          end;

          try
            if QRDnevniObrac = nil then begin
              QRDnevniObrac:=TQRDnevniObrac.create(self);
              KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRDnevniObrac');
              Prevedi_formo(19, QRDnevniObrac);
            end;

            with QRDnevniObrac do begin
              AnalitikaPrijav := AnalitikaObr_prm;

              if OutputBin_Izp_prm <> 0 then
                QuickReport.PrinterSettings.OutputBin :=  PodajOutputBin(OutputBin_Izp_prm);

              try
                QuickReport.Print;

              except
                QuickReport.QRPrinter.Free;
                QuickReport.QRPrinter := nil;
              end;
            end;

          finally
            QRDnevniObrac.Free;
            QRDnevniObrac:=Nil;
          end;

          if IzpisObracPdf_prm then begin
            try
              stari:=SetDefaultPrinter(stari, true);
            except
            end;
          end;

        end;

      except
        on E:exception do begin
          TekstErr := 'NAPAKA: ' + E.message;

          if Oracle AND Transaction_prm then
            dmBazeROS.dbRecepcija.Rollback;

          with dmObracun do begin
            dmSQL.Exec('delete from OBRACUN '+
                       ' where OBRAT_ID='+IntToStr(TekociObrat)+
                              ' and DATUM='+FormatSQLDate(DatumObracuna), 'dbRecepc');
            dmSQL.Exec('delete from SINT_STORITVE '+
                       ' where OBRAT_ID='+IntToStr(TekociObrat)+
                              ' and DATUM='+FormatSQLDate(DatumObracuna), 'dbRecepc');
            dmSQL.Exec('delete from SINT_GOSTI '+
                       ' where OBRAT_ID='+IntToStr(TekociObrat)+
                              ' and DATUM='+FormatSQLDate(DatumObracuna), 'dbRecepc');
            dmSQL.Exec('delete from SINT_PLACILA '+
                       ' where OBRAT_ID='+IntToStr(TekociObrat)+
                              ' and DATUM='+FormatSQLDate(DatumObracuna), 'dbRecepc');
            dmSQL.Exec('delete from SINT_POPUSTI '+
                       ' where OBRAT_ID='+IntToStr(TekociObrat)+
                              ' and DATUM='+FormatSQLDate(DatumObracuna), 'dbRecepc');
            dmSQL.Exec('delete from SINT_PRIJAVE '+
                       ' where OBRAT_ID='+IntToStr(TekociObrat)+
                              ' and DATUM='+FormatSQLDate(DatumObracuna), 'dbRecepc');
            dmSQL.Exec('delete from SINT_SOBE '+
                       ' where OBRAT_ID='+IntToStr(TekociObrat)+
                              ' and DATUM='+FormatSQLDate(DatumObracuna), 'dbRecepc');
            dmSQL.Exec('delete from SINT_KAPACITETE '+
                       ' where OBRAT_ID='+IntToStr(TekociObrat)+
                              ' and DATUM between '+FormatSQLDate(DatumOd)+' and '+FormatSQLDate(DatumDo-1), 'dbRecepc');
            dmSQL.Exec('delete from PLACANE_STOR '+
                       ' where OBRAT_ID='+IntToStr(TekociObrat)+
                              ' and DATUM='+FormatSQLDate(DatumObracuna), 'dbRecepc');
          end;

          if not AvtomatskiObracun_prm then begin
            if Prevedi_prm then
              SplosnaNapaka('Greška kot sastava dnevnog obraèuna! PONOVI!')
            else
              SplosnaNapaka('Napaka pri sestavi dnevnega obraèuna! PONOVI!');
          end;
          OK := false;
        end;
      end; {try}


//--------------------------------------

      if OK then begin
        frmDelamPozor.PrikazOpozorilo('  Izdelava analitike plaèanih storitev ','Delam...');
        ObdelajAnalitikoPlacStor;

        if ZadnjiObracunVMesecu then begin
          frmDelamPozor.PrikazOpozorilo('  Izdelava analize odprtega salda  ','Delam...');
          ObdelajAnalizoOdprtegaSalda;
        end;

        if PrenosEuro_prm AND (Date = EuroDatum_prm) then begin
          frmDelamPozor.PrikazOpozorilo('  Priprava podatkov za prehod v EVRO  ','Delam...');
          dmObracun.ObdelajPrenosEuro;
        end;
      end;

//--------------------------------------

      if OK AND AutoObracunUNZ_prm then begin
        frmDelamPozor.PrikazOpozorilo('  Priprava podatkov za policijo ','Delam...');

        try
          if frmUNZ = nil then begin
            frmUNZ:=TfrmUNZ.create(self);
            KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmUNZ');
            Prevedi_formo(16, frmUNZ);
          end;

          with dmObracun do
            frmUNZ.AutomatskaObdelavaUNZ(TekociObrat,TekocaOseba);
        finally
          frmUNZ.Free;
          frmUNZ:=Nil;
        end;
      end;

      if OK then
        DnevnoCiscenje;

      if OK then
        ObdelajStatusGosta;

      if OK then begin
        try
          if Oracle {AND Transaction_prm} then begin
            if dmBazeRos.DBRECEPCIJA.InTransaction then
              dmBazeRos.DBRECEPCIJA.Commit;

            dmSQL.Exec('COMMIT', 'dbRecepc');
            dmBazeROS.dbRecepcija.Commit;
          end;
        except
        end;

        {try}
// Igor 17.05.2019
//          if Oracle AND Transaction_prm then
//            dmBazeROS.dbRecepcija.StartTransaction;
          frmDelamPozor.PrikazOpozorilo('  Sinhronizacija zasedenosti kapacitet ','Delam...');

//          if (UpperCase(Application.Title) = 'OBRACUN') then
//            EmptyWorkingSet( GetCurrentProcess() );

          OK := dmObracun.SinhronizacijaInvertov(TekstErr);

// Igor 17.05.2019
//          if Oracle AND Transaction_prm then
//            dmBazeROS.dbRecepcija.Commit;
        {except
          on E:exception do begin
            TekstErr := 'NAPAKA: ' + E.message;

            if Oracle AND Transaction_prm then
              dmBazeROS.dbRecepcija.Rollback;
            SplosnaNapaka('Napaka pri sinhronizaciji zasedenosti');
            OK := false;
          end;
        end;}
      end;

      try
        if Oracle {AND Transaction_prm} then begin
          if dmBazeRos.DBRECEPCIJA.InTransaction then
            dmBazeRos.DBRECEPCIJA.Commit;

          dmSQL.Exec('COMMIT', 'dbRecepc');
          dmBazeROS.dbRecepcija.Commit;
        end;
      except
      end;

      {if OK then begin
        try
          if Oracle then
            dmBazeROS.dbRecepcija.StartTransaction;

          frmDelamPozor.PrikazOpozorilo('  Sinhronizacija zasedenosti kreditorjev ','Delam...');
          NapolniInverteKreditorjev(dmObracun.TekociObrat);

          if Oracle then
            dmBazeROS.dbRecepcija.Commit;
        except
          if Oracle then
            dmBazeROS.dbRecepcija.Rollback;
          SplosnaNapaka('Napaka pri sinhronizaciji zasedenosti kreditorjev');
        end;
      end;}


      if IzpisObracPdf_prm then begin
        PosljiObracunEmail;
      end;


      with dmObracun do begin
        Tekst := '';
        if (UpperCase(Application.Title) = 'OBRACUN') then
          Tekst := 'OBR - ';
        if OK then
          Tekst := Tekst + 'ZAKLJUÈEK DNEVNEGA OBRAÈUNA'
        else
          Tekst := Tekst + 'NAPAKA DNEVNEGA OBRAÈUNA - '+TekstErr;

        dmKronologija.VpisiKronologijo(TekociObrat,AppGlob.Uporabnik,Now,Tekst);
      end;

      frmDelamPozor.Close;
      if OK AND (not AvtomatskiObracun_prm) then
        SplosnoSporocilo('Obraèun je zakljuèen');

//      if (UpperCase(Application.Title) = 'OBRACUN') then
//        EmptyWorkingSet( GetCurrentProcess() );

      if (UpperCase(Application.Title) <> 'OBRACUN') then
        Close;
    end;
end;

procedure TfrmObracun.actSinhroExecute(Sender: TObject);
begin
  dmObracun.Prozi_SinhronizacijoZasedenosti;
end;

{----------------------------------------------------------}

procedure TfrmObracun.btnIzpisClick(Sender: TObject);
begin
end;

{----------------------------------------------------------}

procedure TfrmObracun.FormActivate(Sender: TObject);

  procedure AvtoObracun;
  var
    I : integer;
  begin
    for I:=0 to dmObracun.SeznamObratov.Count-1 do begin
      dmObracun.TekociObrat := Integer(dmObracun.SeznamObratov.Objects[I]);
      actObracunExecute(self);
//      btnObracunClick(Self);
    end;
  end;


begin
  dmObracun.TekocaOseba := AppGlob.Uporabnik;
  dmObracun.ImeTekoceOsebe := AppGlob.UporabnikovNaziv;

  if (UpperCase(Application.Title) = 'OBRACUN') AND AvtomatskiObracun_prm AND (not AutoObracOK) then begin
    AutoObracOK := true;

    dmKronologija.VpisiKronologijo(Integer(dmObracun.SeznamObratov.Objects[0]),AppGlob.Uporabnik,Now,'SPROŽITEV SAMODEJNEGA DNEVNEGA OBRAÈUNA');

    AutoIzpisObrac_prm := false;
    IzpisObracPdf_prm := false;
    PozorGosti_prm := false;

    AvtoObracun;

    dmKronologija.VpisiKronologijo(Integer(dmObracun.SeznamObratov.Objects[0]),AppGlob.Uporabnik,Now,'ZAKLJUÈEK SAMODEJNEGA DNEVNEGA OBRAÈUNA');

    Application.ProcessMessages;
    Timer.Enabled := true;
    //Close;
  end;
end;

procedure TfrmObracun.TimerTimer(Sender: TObject);
begin
  Timer.Enabled := false;
  ModalResult := mrOK;
  Close;
end;

{----------------------------------------------------------}

procedure TfrmObracun.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if frmIztrzek<>nil then Begin
    frmIztrzek.Close;
    frmIztrzek.Free;
    frmIztrzek:=Nil;
  End;
  if frmIztrzekReceptor<>nil then Begin
    frmIztrzekReceptor.Close;
    frmIztrzekReceptor.Free;
    frmIztrzekReceptor:=Nil;
  End;

end;

procedure TfrmObracun.FormKeyDown(Sender: TObject; var Key: Word; Shift:
    TShiftState);
begin
  if key=vk_escape then begin
    Close;
    Key := 0;
  end;
end;

procedure TfrmObracun.imgMenuClick(Sender: TObject);
begin
  if SV.Opened then
    SV.Close
  else
    SV.Open;
end;

procedure TfrmObracun.FormoVpanelo(Sender:Tform);
begin
  Sender.parent:=pnlMain;
  Sender.Align := alclient;
  Sender.BorderIcons := [];
  Sender.BorderStyle := bsNone;
end;

procedure TfrmObracun.FormoIzPanele(Sender:Tform);
begin
  Sender.parent:=nil;
  Sender.Align := alclient;
  Sender.BorderIcons := [];
  Sender.BorderStyle := bsSizeable;
  Sender.close;
end;

Procedure TfrmObracun.PripraviBMformo(pforma : Tform);
Begin
// pforma.WindowState:=wsMaximized;
 pforma.BorderIcons:=pforma.BorderIcons- [biMinimize];
pforma.Top:=frmObracun.Top+pnlToolbar.Height+31; // 10 za border height
pforma.left:=frmObracun.Left+sv.width;
pforma.Position:=poDesigned;
pforma.WindowState:=wsNormal;
End;

procedure TfrmObracun.PostaviBurgerMenu(const pvidno:boolean);
var i : Integer;
begin
 i:=0;
 catMenuItems.Categories[0].items.Clear;
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actClose;
//
if privilegiji.dovoljeno(false,actObracun.Caption) then Begin
  inc(i);
  catMenuItems.Categories[0].Items.Add;
  catMenuItems.Categories[0].Items[i].Action:=actObracun;
End;
if privilegiji.dovoljeno(false,actIzpis.Caption) then Begin
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actIzpis;
End;
if privilegiji.dovoljeno(false,actIztrzek.Caption) then Begin
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actIztrzek;
End;
if privilegiji.dovoljeno(false,actIztrRecept.Caption) then Begin
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actIztrRecept;
End;
if privilegiji.dovoljeno(false,actSinhro.Caption) then Begin
 inc(i);
 catMenuItems.Categories[0].Items.Add;
 catMenuItems.Categories[0].Items[i].Action:=actSinhro;
End;
end;


end.
