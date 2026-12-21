unit FormSpoolInvr;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls;

type
  TfrmInverti = class(TForm)
    pnlGlava: TPanel;
    cbObrat: TComboBox;
    BtnInverti: TButton;
    btnDolgiInvert: TButton;
    btnPolniInvr: TButton;
    btnPrazniInvr: TButton;
    btnSinhro: TButton;
    btnPopolni: TButton;
    btnDelete: TButton;
    btnNaslednjeLeto: TButton;
    btnPolniInvKred: TButton;
    btnKapacitete: TButton;
    procedure FormActivate(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure BtnInvertiClick(Sender: TObject);
    procedure btnDolgiInvertClick(Sender: TObject);
    procedure btnPolniInvrClick(Sender: TObject);
    procedure btnPrazniInvrClick(Sender: TObject);
    procedure btnSinhroClick(Sender: TObject);
    procedure btnPopolniClick(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);
    procedure btnNaslednjeLetoClick(Sender: TObject);
    procedure btnPolniInvKredClick(Sender: TObject);
    procedure btnKapaciteteClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmInverti: TfrmInverti;

implementation

uses DataProstori, DataSpoolInvr, DataRec_init, OdjavaGlob,
  DataSQL, BazeROS, AppGlob, Global_params, UnitKonvertSQL;

{$R *.DFM}

procedure TfrmInverti.FormActivate(Sender: TObject);
begin
  with cbObrat,dmSpoolInvr do
    begin
      Items.Assign(SeznamObratov);
      cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
    end;

  BtnInverti.Visible := UpperCase(AppGlob.UporabniskoIme) = 'ROS';
  btnPopolni.Visible := UpperCase(AppGlob.UporabniskoIme) = 'ROS';
  btnPolniInvr.Visible := UpperCase(AppGlob.UporabniskoIme) = 'ROS';
  btnPrazniInvr.Visible := UpperCase(AppGlob.UporabniskoIme) = 'ROS';
  btnDelete.Visible := UpperCase(AppGlob.UporabniskoIme) = 'ROS';
  btnPolniInvKred.Visible := UpperCase(AppGlob.UporabniskoIme) = 'ROS';
end;

procedure TfrmInverti.cbObratChange(Sender: TObject);
begin
  with dmSpoolInvr do
    TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
end;

{------------------------------------------------------}
{----------------- priprava invertov ------------------}
{------------------------------------------------------}

var
  {MejniDatum : TDateTime;}
  ZacetniDatum,KoncniDatum : TDateTime;
  Podaljsaj,Sinhro,Letos : boolean;

procedure PodajZac_KonDatum;
var
  Year, Month, Day : word;
begin
  DecodeDate(Date, Year, Month, Day);
  ZacetniDatum := Date; {EncodeDate(Year, 1, 1);}
  if Letos then
    KoncniDatum := EncodeDate(Year+1, 1, 1)
  else
    KoncniDatum := EncodeDate(Year+2, 1, 1);
//    KoncniDatum := EncodeDate(Year+4, 1, 1);
end;

function PostaviKljucnoPolje(Obrat, Tip, Soba : LongInt; Datum : TDateTime) : Double;
var
  Divid,I : integer;
begin
  if TP_TRI_Invert_prm then begin

    if Obrat > 99 then begin
      Divid := 1;
      for I := 2 to DigitInvert_prm do
        Divid := Divid * 10;

      Obrat := Obrat div Divid;

      Obrat := Obrat mod ModInvert_prm;
    end;


    if Soba < 0 then
      Soba := ABS(Soba) + 10000;

    if Datum > dmProstori.MejniDatum then
      Datum := Int(Datum) - Int(dmProstori.MejniDatum)
    else
      Datum := 0;

    Result := (Obrat * 1000000000000.0) +
              (Tip   * 1000000000.0   ) +
              (Soba  * 10000.0        ) +
               Datum;



  end
  else begin
    if (Recepcija_prm='BLED_GHT') AND NoviTP_prm then begin
      if Obrat < 200000 then
        Obrat := ((Obrat div 1000)*10) + (Obrat mod 10)
      else
        Obrat := Obrat div 100;
    end
    else if Obrat > 99 then begin
      Divid := 1;
      for I := 2 to DigitInvert_prm do
        Divid := Divid * 10;

      Obrat := Obrat div Divid;

      Obrat := Obrat mod ModInvert_prm;
    end;


    if Soba < 0 then
      Soba := ABS(Soba) + 10000;

    if Datum > dmProstori.MejniDatum then
      Datum := Int(Datum) - Int(dmProstori.MejniDatum)
    else
      Datum := 0;

    Result := (Obrat * 100000000000.0) +
              (Tip   * 1000000000.0  ) +
              (Soba  * 10000.0       ) +
               Datum;
  end;
end;

procedure PripraviInverte;
var
  TekociTip,StevSob,KapacLezi_T,KapacLezi_S : LongInt;
  TekociDatum : TDateTime;
  NiPrvi : boolean;

  procedure PoisciTip_prostora;
  begin
    dmSQL.Query('select ST_LEZISC,ST_POM_LEZISC from TIP_PROSTOR where '+
                       'VRSTA_PROSTORA=0 and '+
                       'TIP_PROSTOR_ID='+IntToStr(TekociTip), 'dbRecepc');
    if not dmSQL.Prazno then begin
      if Recepcija_prm='PALACE' then begin
        KapacLezi_T := dmSQL.SQL.FieldByName('ST_LEZISC').AsInteger +
                       dmSQL.SQL.FieldByName('ST_POM_LEZISC').AsInteger;
        KapacLezi_S := dmSQL.SQL.FieldByName('ST_LEZISC').AsInteger;
      end
      else if Recepcija_prm='OLIMJE' then begin
        KapacLezi_T := dmSQL.SQL.FieldByName('ST_LEZISC').AsInteger +
                       dmSQL.SQL.FieldByName('ST_POM_LEZISC').AsInteger;
        KapacLezi_S := dmSQL.SQL.FieldByName('ST_LEZISC').AsInteger +
                       dmSQL.SQL.FieldByName('ST_POM_LEZISC').AsInteger;
      end
      else if KapacSobePomLez_prm then begin
        KapacLezi_T := dmSQL.SQL.FieldByName('ST_LEZISC').AsInteger;
        KapacLezi_S := dmSQL.SQL.FieldByName('ST_LEZISC').AsInteger +
                       dmSQL.SQL.FieldByName('ST_POM_LEZISC').AsInteger;
      end
      else begin
        KapacLezi_T := dmSQL.SQL.FieldByName('ST_LEZISC').AsInteger;
        KapacLezi_S := dmSQL.SQL.FieldByName('ST_LEZISC').AsInteger;
      end;
    end
    else begin
      KapacLezi_T := 0;
      KapacLezi_S := 0;
    end;
  end;

  procedure PopraviSoboNaprej;
  var
    Kljuc_Od,Kljuc_Do : Double;
  begin
    with dmSpoolInvr,dmProstori do begin
      sqlInvr_update.close;
      sqlInvr_update.sql.clear;
      sqlInvr_update.sql.add('update INVERTI set KAPACITETA=' + IntToStr(KapacLezi_S) +
                             ' where OBRAT_ID=' + IntToStr(tblProstor['OBRAT_ID']) +
                             ' AND TIP_PROSTOR_ID=' + IntToStr(tblProstor['TIP_PROSTOR_ID']) +
                             ' AND PROSTOR_ID=' + IntToStr(tblProstor['PROSTOR_ID']) +
                             ' AND DATUM>'+FormatSQLDate(ZacetniDatum));
      sqlInvr_update.execSQL;
    end;
  end;

  procedure VpisiZapisSobe;
  var
    KljucPolje : Double;
  begin
    with dmSpoolInvr,dmProstori do begin
      if Oracle then
        dmBazeROS.dbRecepcija.StartTransaction;

      KljucPolje := PostaviKljucnoPolje(tblProstor['OBRAT_ID'],
                                        tblProstor['TIP_PROSTOR_ID'],
                                        tblProstor['PROSTOR_ID'],
                                        ZacetniDatum);
      if tblInvr_polni.Locate('KLJUCNO_POLJE',KljucPolje,[]) then begin
        tblInvr_polni.Edit;
        tblInvr_polni['KAPACITETA'] := KapacLezi_S;
        tblInvr_polni.Post;

        PopraviSoboNaprej;
      end
      else begin

        TekociDatum := ZacetniDatum;
        repeat
          try
            sqlInvr_insert.Close;
            sqlInvr_insert.ParamByName('KLJUCNO_POLJE').AsFloat := KljucPolje;
            sqlInvr_insert.ParamByName('OBRAT_ID').AsInteger := tblProstor['OBRAT_ID'];
            sqlInvr_insert.ParamByName('TIP_PROSTOR_ID').AsInteger := tblProstor['TIP_PROSTOR_ID'];
            sqlInvr_insert.ParamByName('PROSTOR_ID').AsInteger := tblProstor['PROSTOR_ID'];
            sqlInvr_insert.ParamByName('DATUM').AsDateTime := TekociDatum;
            sqlInvr_insert.ParamByName('KAPACITETA').AsInteger := KapacLezi_S;
            sqlInvr_insert.ParamByName('KAPACITETA_L').AsInteger := 0;
            sqlInvr_insert.execSQL;
          except
          end;
          TekociDatum := TekociDatum + 1;
          KljucPolje := KljucPolje + 1;
        until TekociDatum > KoncniDatum;

      end;

      if Oracle then
        dmBazeROS.dbRecepcija.Commit;
    end;
  end;

  procedure PopraviTipNaprej;
  var
    Kljuc_Od,Kljuc_Do : Double;
  begin
    with dmSpoolInvr do begin
      sqlInvr_update.close;
      sqlInvr_update.sql.clear;
      sqlInvr_update.sql.add('update INVERTI set KAPACITETA=' + IntToStr(StevSob) +
                                              ', KAPACITETA_L=' + IntToStr(KapacLezi_T) +
                             ' where OBRAT_ID=' + IntToStr(TekociObrat) +
                             ' AND TIP_PROSTOR_ID=' + IntToStr(TekociTip) +
                             ' AND PROSTOR_ID=0' +
                             ' AND DATUM>'+FormatSQLDate(ZacetniDatum));
      sqlInvr_update.execSQL;
    end;
  end;

  procedure VpisiZapisTipa;
  var
    KljucPolje : Double;
  begin
    with dmSpoolInvr do begin
      if Oracle then
        dmBazeROS.dbRecepcija.StartTransaction;

      KljucPolje := PostaviKljucnoPolje(TekociObrat, TekociTip, 0, ZacetniDatum);
      if tblInvr_polni.Locate('KLJUCNO_POLJE',KljucPolje,[]) then begin
        tblInvr_polni.Edit;
        tblInvr_polni['KAPACITETA'] := StevSob;
        tblInvr_polni['KAPACITETA_L'] := KapacLezi_T;
        tblInvr_polni.Post;

        PopraviTipNaprej;
      end
      else begin

        TekociDatum := ZacetniDatum;
        repeat
          try
            sqlInvr_insert.Close;
            sqlInvr_insert.ParamByName('KLJUCNO_POLJE').AsFloat := KljucPolje;
            sqlInvr_insert.ParamByName('OBRAT_ID').AsInteger := TekociObrat;
            sqlInvr_insert.ParamByName('TIP_PROSTOR_ID').AsInteger := TekociTip;
            sqlInvr_insert.ParamByName('PROSTOR_ID').AsInteger := 0;
            sqlInvr_insert.ParamByName('DATUM').AsDateTime := TekociDatum;
            sqlInvr_insert.ParamByName('KAPACITETA').AsInteger := StevSob;
            sqlInvr_insert.ParamByName('KAPACITETA_L').AsInteger := KapacLezi_T;
            sqlInvr_insert.execSQL;
          except
          end;
          TekociDatum := TekociDatum + 1;
          KljucPolje := KljucPolje + 1;
        until TekociDatum > KoncniDatum;

      end;

      if Oracle then
        dmBazeROS.dbRecepcija.Commit;
    end;
  end;

  procedure PobrisiNeuporabne;
  var
    D1,D2 : TDateTime;

    procedure UpdateInvertov_tip(Obrat,Tip,Soba,Kapaciteta : integer; D1,D2 : TDateTime);
    begin
      with dmProstori do begin
        sqlInvr_update.close;
        sqlInvr_update.sql.clear;
        sqlInvr_update.sql.add('update INVERTI set KAPACITETA=KAPACITETA+' + IntToStr(Kapaciteta) +
                               ' where OBRAT_ID=' + IntToStr(Obrat) +
                               ' AND TIP_PROSTOR_ID=' + IntToStr(Tip) +
                               ' AND PROSTOR_ID=' + IntToStr(Soba) +
                               ' AND DATUM>='+FormatSQLDate(D1) +
                               ' AND DATUM< '+FormatSQLDate(D2));
        sqlInvr_update.execSQL;
      end;
    end;

    procedure DeleteInvertov(Obrat,Tip,Soba : integer; D1,D2 : TDateTime);
    begin
      with dmProstori do begin
        sqlInvr_update.close;
        sqlInvr_update.sql.clear;
        sqlInvr_update.sql.add('delete INVERTI ' +
                               ' where OBRAT_ID=' + IntToStr(Obrat) +
                               ' AND TIP_PROSTOR_ID=' + IntToStr(Tip) +
                               ' AND PROSTOR_ID=' + IntToStr(Soba) +
                               ' AND DATUM>='+FormatSQLDate(D1) +
                               ' AND DATUM< '+FormatSQLDate(D2));
        sqlInvr_update.execSQL;
      end;
    end;

  begin
    with dmSpoolInvr,dmProstori do begin
      sqlNeuporabne.Close;
      sqlNeuporabne.ParamByName('Obrat').AsInteger := TekociObrat;
      sqlNeuporabne.ParamByName('Datum').AsDateTime := ZacetniDatum;
      sqlNeuporabne.Open;

      while not sqlNeuporabne.Eof do begin

        if sqlNeuporabneDAT_NEUPORAB_OD.AsDateTime > Date then
          D1 := sqlNeuporabneDAT_NEUPORAB_OD.AsDateTime
        else
          D1 := Date;

        if sqlNeuporabneDAT_NEUPORAB_DO.AsDateTime > Date then
          D2 := sqlNeuporabneDAT_NEUPORAB_DO.AsDateTime
        else
          D2 := Date;

        DeleteInvertov(sqlNeuporabneOBRAT_ID.AsInteger,sqlNeuporabneTIP_PROSTOR_ID.AsInteger,sqlNeuporabnePROSTOR_ID.AsInteger, D1,D2);
        UpdateInvertov_tip(sqlNeuporabneOBRAT_ID.AsInteger,sqlNeuporabneTIP_PROSTOR_ID.AsInteger,0, -1, D1,D2);

        sqlNeuporabne.Next;
      end;

      sqlNeuporabne.Close;
    end;
  end;

  procedure PobrisiNapacne;
  begin
    with dmSpoolInvr,dmProstori do begin
      dmSQL.Exec('delete from inverti where tip_prostor_id||''/''||prostor_id in ( '+
                  ' select distinct tip_prostor_id||''/''||prostor_id '+
                    ' from inverti '+
                   ' where obrat_id='+IntToStr(TekociObrat)+
                   '   and prostor_id<>0 '+
                   '   and DATUM>='+FormatSQLDate(ZacetniDatum)+
                   ' minus '+
                  ' select distinct tip_prostor_id||''/''||prostor_id '+
                    ' from prostor '+
                   ' where obrat_id='+IntToStr(TekociObrat)+
                   '   and vrsta_prostora=0) '+
                 ' and obrat_id='+IntToStr(TekociObrat)+
                 ' and DATUM>='+FormatSQLDate(ZacetniDatum), 'dbRecepc');
    end;
  end;

begin
  with dmSpoolInvr,dmProstori do begin
    TekociTip := -1;
    NiPrvi := false;

    MejniDatum := EncodeDate(1990, 01, 01);
    PodajZac_KonDatum;
    {ZacetniDatum := Date;}

    tblProstor.IndexFieldNames := 'OBRAT_ID;VRSTA_PROSTORA;TIP_PROSTOR_ID;PROSTOR_ID';
    tblProstor.SetRange([TekociObrat,0],
                        [TekociObrat,0]);
    tblProstor.First;

    while not tblProstor.EOF do begin
      if (tblProstor['VRSTA_PROSTORA'] = 0) {AND
         (tblProstor['STATUS_PROSTOR'] <> 3)} then begin

        if (TekociObrat <> tblProstor['OBRAT_ID']) OR
           (TekociTip <> tblProstor['TIP_PROSTOR_ID']) then begin
          if NiPrvi then
            VpisiZapisTipa;
          NiPrvi := true;
          {TekociObrat := tblProstor['OBRAT_ID'];}
          TekociTip := tblProstor['TIP_PROSTOR_ID'];
          StevSob := 0;

          PoisciTip_prostora;
        end;

        Inc(StevSob);
        VpisiZapisSobe;
      end;

      tblProstor.Next;
    end;

    if NiPrvi then
      VpisiZapisTipa;

    PobrisiNeuporabne;

    PobrisiNapacne;
  end;
end;

{-------------- Priprava podatkov o kapacitetah tipov prostorov ---------------------}

procedure PripraviKapaciteteTipov;

  procedure ObdelajDan;
  var
    CurrTip, KapacLezi_T,
    KapacSob, KapacZak,
    KapacNajem : Integer;

    procedure NapolniKapacTipa(Tip, Kapac : Integer);

      procedure ZapisiPodatke;
      var
        KljucPolje : Double;
      begin
        with dmSpoolInvr,dmProstori do begin
          KljucPolje := PostaviKljucnoPolje(TekociObrat, Tip, 0, ZacetniDatum);

          try
            sqlInvr_insert.Close;
            sqlInvr_insert.ParamByName('KLJUCNO_POLJE').AsFloat := KljucPolje;
            sqlInvr_insert.ParamByName('OBRAT_ID').AsInteger := TekociObrat;
            sqlInvr_insert.ParamByName('TIP_PROSTOR_ID').AsInteger := Tip;
            sqlInvr_insert.ParamByName('PROSTOR_ID').AsInteger := 0;
            sqlInvr_insert.ParamByName('DATUM').AsDateTime := ZacetniDatum;
            sqlInvr_insert.ParamByName('KAPACITETA').AsInteger := Kapac;
            sqlInvr_insert.ParamByName('KAPACITETA_L').AsInteger := KapacLezi_T;
            sqlInvr_insert.execSQL;
          except
          end;
        end;
      end;

    begin
      with dmSpoolInvr,dmProstori do begin
        dmSQL.Exec('update INVERTI set KAPACITETA = '+IntToStr(Kapac)+
                   ' where OBRAT_ID='+IntToStr(TekociObrat)+
                     ' and PROSTOR_ID=0 '+
                     ' and TIP_PROSTOR_ID='+IntToStr(Tip)+
                     ' and DATUM='+FormatSQLDate(ZacetniDatum), 'dbRecepc');

        if dmSQL.SQL.RowsAffected = 0 then
          ZapisiPodatke;
      end;
    end;

  begin
    with dmSpoolInvr,dmProstori do begin
      KapacNajem := 0;

      sqlTipi.Close;
      sqlTipi.paramByName('Obrat').AsInteger:=TekociObrat;
      sqlTipi.paramByName('Dan').AsDateTime:=ZacetniDatum;
      sqlTipi.Open;

      while not sqlTipi.Eof do begin

        CurrTip := sqlTipiTIP_PROSTOR_ID.AsInteger;
        KapacLezi_T := sqlTipiKAPACITETA_L.AsInteger;

        dmSQL.Query('select count(1) as KAP '+
                    'from PROSTOR '+
                    'where OBRAT_ID='+IntToStr(TekociObrat)+
                     ' and VRSTA_PROSTORA=0 '+
                     ' and TIP_PROSTOR_ID='+IntToStr(CurrTip)+
                     ' and ( (STATUS_PROSTOR<>3) OR '+
                            '(STATUS_PROSTOR=3 AND DAT_NEUPORAB_DO<'+FormatSQLDate(ZacetniDatum)+') )', 'dbRecepc');
        if not dmSQL.Prazno then begin
          KapacSob := dmSQL.SQL.FieldByName('KAP').AsInteger;

          dmSQL.Query('select count(1) as KAP '+
                      'from ZAKUP,PROSTOR '+
                      'where ZAKUP.OBRAT_ID=PROSTOR.OBRAT_ID '+
                       ' and ZAKUP.PROSTOR_ID=PROSTOR.PROSTOR_ID '+
                       ' and PROSTOR.VRSTA_PROSTORA=0 '+
                       ' and PROSTOR.OBRACUN_SOBE=1 '+
                       ' and ZAKUP.OBRAT_ID='+IntToStr(TekociObrat)+
                       ' and ZAKUP.TIP_PROSTOR_ID='+IntToStr(CurrTip)+
                       ' and ZAKUP.STEVILO = 1 '+
                       ' and nvl(ZAKUP.PROSTOR_ID,0) <> 0 '+
                       ' and ZAKUP.DATUM_OD <= '+FormatSQLDate(ZacetniDatum)+
                       ' and ZAKUP.DATUM_DO >  '+FormatSQLDate(ZacetniDatum), 'dbRecepc');
          if not dmSQL.Prazno then
            KapacZak := dmSQL.SQL.FieldByName('KAP').AsInteger
          else
            KapacZak := 0;

          KapacNajem := KapacNajem + KapacZak;

          NapolniKapacTipa(CurrTip, KapacSob-KapacZak);
          if KapacZak<>0 then
            NapolniKapacTipa(CurrTip+TP_najem_prm, KapacZak);

        end;

        sqlTipi.Next;
      end;

      {if KapacNajem<>0 then
        NapolniKapacTipa(TP_najem_prm, KapacNajem);}
    end;
  end;

begin
  with dmSpoolInvr,dmProstori do begin

    MejniDatum := EncodeDate(1990, 01, 01);
    {ZacetniDatum := EncodeDate(2003, 01, 01);}
    ZacetniDatum := Date;
    KoncniDatum := EncodeDate(2004, 1, 1);

    sqlMaxDatumInvr.Close;
    sqlMaxDatumInvr.sql.clear;
    sqlMaxDatumInvr.sql.add('select Max(DATUM) as MaxDatum from INVERTI ' +
                            ' where OBRAT_ID='+IntToStr(TekociObrat));
    sqlMaxDatumInvr.Open;

    if (not (sqlMaxDatumInvr.BOF AND sqlMaxDatumInvr.EOF)) AND
        (sqlMaxDatumInvr['MaxDatum'] <> Null) then
      KoncniDatum := Int(sqlMaxDatumInvr['MaxDatum']);

    dmSQL.Exec('update INVERTI set KAPACITETA = '+IntToStr(0)+
               ' where OBRAT_ID='+IntToStr(TekociObrat)+
                 ' and PROSTOR_ID=0 '+
                 ' and TIP_PROSTOR_ID>='+IntToStr(50)+
                 ' and DATUM>='+FormatSQLDate(ZacetniDatum), 'dbRecepc');

    while ZacetniDatum <= KoncniDatum do begin

      ObdelajDan;

      ZacetniDatum := ZacetniDatum + 1;
    end;
  end;
end;

{-------------- podaljsaj inverte ---------------------}

procedure PodaljsajInverte;
var
  TekociTip,TekocaSoba : LongInt;

  procedure ObdelajTekociTip_Soba;
  var
    TekociDatum : TDateTime;
    KljucPolje : Double;
    CurRec : array[0..1000] of Char;

    procedure KopirajDoKonca;
    begin
      with dmSpoolInvr,dmProstori do begin
        if Oracle then
          dmBazeROS.dbRecepcija.StartTransaction;
        while TekociDatum < KoncniDatum do begin
          TekociDatum := TekociDatum + 1;
          KljucPolje := KljucPolje + 1;

          try
            sqlInvr_insert.Close;
            sqlInvr_insert.ParamByName('KLJUCNO_POLJE').AsFloat := KljucPolje;
            sqlInvr_insert.ParamByName('OBRAT_ID').AsInteger := TekociObrat;
            sqlInvr_insert.ParamByName('TIP_PROSTOR_ID').AsInteger := TekociTip;
            sqlInvr_insert.ParamByName('PROSTOR_ID').AsInteger := TekocaSoba;
            sqlInvr_insert.ParamByName('DATUM').AsDateTime := TekociDatum;
            sqlInvr_insert.ParamByName('KAPACITETA').AsInteger := sqlInvr_sobatip['KAPACITETA'];
            sqlInvr_insert.ParamByName('KAPACITETA_L').AsInteger := sqlInvr_sobatip['KAPACITETA_L'];
            sqlInvr_insert.execSQL;
          except
          end;

        end;
        if Oracle then
          dmBazeROS.dbRecepcija.Commit;
      end;
    end;

  begin
    with dmSpoolInvr,dmProstori do begin
      sqlInvr_sobatip.Close;
      sqlInvr_sobatip.paramByName('Obrat').AsInteger:=TekociObrat;
      sqlInvr_sobatip.paramByName('Tip').AsInteger:=TekociTip;
      sqlInvr_sobatip.paramByName('Soba').AsInteger:=TekocaSoba;
      sqlInvr_sobatip.Open;

      if not (sqlInvr_sobatip.Eof AND sqlInvr_sobatip.Bof) then begin

        if Podaljsaj then
          TekociDatum := Int(sqlInvr_sobatip['DATUM'])
        else
          TekociDatum := ZacetniDatum;

        KljucPolje := PostaviKljucnoPolje(TekociObrat,
                                          TekociTip,
                                          TekocaSoba,
                                          TekociDatum);
        KopirajDoKonca;
      end;
    end;
  end;

begin
  with dmSpoolInvr,dmProstori do begin

    MejniDatum := EncodeDate(1990, 01, 01);
    PodajZac_KonDatum;

    tblProstor.IndexFieldNames := 'OBRAT_ID;VRSTA_PROSTORA;TIP_PROSTOR_ID;PROSTOR_ID';
    tblProstor.SetRange([TekociObrat,0],
                        [TekociObrat,0]);
    tblProstor.First;

    while not tblProstor.EOF do begin
      TekociTip := tblProstor['TIP_PROSTOR_ID'];
      TekocaSoba := tblProstor['PROSTOR_ID'];

      ObdelajTekociTip_Soba;

      tblProstor.Next;
    end;


    sqlInverti_obrat.Close;
    sqlInverti_obrat.paramByName('Obrat').AsInteger:=TekociObrat;
    sqlInverti_obrat.paramByName('Dan').AsDateTime:=ZacetniDatum;
    sqlInverti_obrat.Open;

    while not sqlInverti_obrat.Eof do begin
      TekociTip := sqlInverti_obratTIP_PROSTOR_ID.AsInteger;
      TekocaSoba := sqlInverti_obratPROSTOR_ID.AsInteger;

      if TekocaSoba=0 then
        ObdelajTekociTip_Soba;

      sqlInverti_obrat.Next;
    end;
  end;
end;

{-------------- napolni inverte ---------------------}

(*
procedure NapolniInverte;
var
  M_Z : LongInt;

  procedure NapolniRezervacije;
  var
    ZacDat : TDateTime;
    KolikoR,KolikoP,Koliko, M_Z : LongInt;

    procedure NapolniFizicneSobe;
    begin
      with dmSpoolInvr,dmProstori do begin
        ZacDat := Date;
        Rezerv_prostor.IndexFieldNames := 'REZERVACIJA_ID;DOLOCILO_ID;VRSTA_PROSTORA;TIP_PROSTOR_ID;PROSTOR_ID';
        Rezerv_prostor.SetRange([tblRezerv_doloc['REZERVACIJA_ID'],tblRezerv_doloc['DOLOCILO_ID']],
                                 [tblRezerv_doloc['REZERVACIJA_ID'],tblRezerv_doloc['DOLOCILO_ID']]);

        Rezerv_prostor.First;

        while not Rezerv_prostor.EOF do begin

          if tblRezerv_glavaSTATUS.AsString = 'P' then begin
            KolikoR := 0;
            KolikoP := Rezerv_prostorKOLIKO_OSEB.AsInteger;
          end
          else begin
            KolikoR := Rezerv_prostorKOLIKO_OSEB.AsInteger;
            KolikoP := 0;
          end;

          Invert_Zasedi(TekociObrat,
                        Rezerv_prostorVRSTA_PROSTORA.AsInteger,
                        Rezerv_prostorTIP_PROSTOR_ID.AsInteger,
                        Rezerv_prostorPROSTOR_ID.AsInteger,
                        Rezerv_prostor['DATUM_ZAC'], Rezerv_prostor['DATUM_KON'],
                        1, KolikoR,KolikoP, M_Z);


          Rezerv_prostor.Next;
        end;

        Rezerv_prostor.CancelRange;
      end;
    end;

    procedure NapolniTipProstora;
    begin
      with dmSpoolInvr,dmProstori do begin
        M_Z := $FF;
        Koliko := tblRezerv_dolocKOLIKO_SOB.AsInteger;
        if tblRezerv_dolocALI_ZASEDA_LEZ.Value = 'D' then begin
          if tblRezerv_dolocSPOL.Value = 'M' then
            M_Z := 0
          else
            M_Z := 1;
          Koliko := tblRezerv_dolocKOLIKO_OSEB.AsInteger;
        end;

        if tblRezerv_glavaSTATUS.AsString = 'P' then begin
          KolikoR := 0;
          KolikoP := Koliko;
        end
        else begin
          KolikoR := Koliko;
          KolikoP := 0;
        end;

        Invert_Zasedi(TekociObrat,
                      tblRezerv_dolocVRSTA_PROSTORA.AsInteger,
                      tblRezerv_dolocTIP_PROSTORA.AsInteger, 0,
                      tblRezerv_doloc['DATUM_ZAC'], tblRezerv_doloc['DATUM_KON'],
                      1, KolikoR,KolikoP, M_Z);
      end;
    end;

  begin
    with dmSpoolInvr,dmProstori do begin
      ZacDat := Date;
      tblRezerv_doloc.IndexFieldNames := 'OBRAT_ID;DATUM_ZAC;NAZIV_OSEBA';
      tblRezerv_doloc.SetRange([TekociObrat,ZacDat],[TekociObrat,ZacDat+100]);

      tblRezerv_doloc.First;

      while not tblRezerv_doloc.EOF do begin

        if tblRezerv_glava.Locate('REZERVACIJA_ID',
                                  tblRezerv_doloc['REZERVACIJA_ID'],[]) then begin
          NapolniTipProstora;
          NapolniFizicneSobe;
        end;

        tblRezerv_doloc.Next;
      end;

      tblRezerv_doloc.CancelRange;
    end;
  end;

  procedure NapolniPrijave;
  begin
    with dmSpoolInvr,dmProstori do begin
      tblPrijave_gib.IndexFieldNames := 'OBRAT_ID;VRSTA_STORITVE;PRIJAVLJEN;STATUS;PROSTOR_ID';
      tblPrijave_gib.SetRange([TekociObrat,3,'D','A'],
                              [TekociObrat,3,'D','A']);

      tblPrijave_gib.First;

      while not tblPrijave_gib.EOF do begin

        M_Z := $FF;
        if tblPrijave.Locate('OBRAT_ID;PRIJAVA_ID',
                             VarArrayOf([TekociObrat,tblPrijave_gib['PRIJAVA_ID']]),[]) then
          if tblGosti.Locate('GOST_ID',tblPrijave['GOST_ID'],[]) then
            if tblPrijaveALI_ZASEDA_LEZ.Value = 'D' then begin
              if tblGostiSPOL.Value = 'M' then
                M_Z := 0
              else
                M_Z := 1;
            end;


        Invert_Zasedi_ST(TekociObrat,
                         tblPrijave_gibVRSTA_PROSTORA.AsInteger,
                         tblPrijave_gibTIP_PROSTOR_ID.AsInteger,
                         tblPrijave_gibPROSTOR_ID.AsInteger,
                         tblPrijave_gib['DAT_ZAC'], tblPrijave_gib['DAT_KON'],
                         1, 1, M_Z);

        PostaviStatusSobe(TekociObrat,0,tblPrijave_gibPROSTOR_ID.AsInteger, 1);

        tblPrijave_gib.Next;
      end;

      tblPrijave_gib.CancelRange;
    end;
  end;

begin
  NapolniRezervacije;
  NapolniPrijave;
end;                             *)

{-------------- izprazni inverte ---------------------}

procedure IzprazniInverte;

 (* procedure IzprazniZapis;
  begin
    with dmSpoolInvr do begin

      if  (tblInvr_polni['ZASEDENO'] <>  0) OR
          (tblInvr_polni['ZASEDENO_M'] <> 0) OR
          (tblInvr_polni['ZASEDENO_Z'] <> 0) OR
          (tblInvr_polni['REZERVIRANO'] <>  0) OR
          (tblInvr_polni['REZERVIRANO_M'] <> 0) OR
          (tblInvr_polni['REZERVIRANO_Z'] <> 0) OR
          (tblInvr_polni['POTRJENO'] <> 0) OR
          (tblInvr_polni['POTRJENO_M'] <> 0) OR
          (tblInvr_polni['POTRJENO_Z'] <> 0) then begin

        dmBazeROS.dbRecepcija.StartTransaction;
        tblInvr_polni.Edit;
        tblInvr_polni['ZASEDENO'] :=  0;
        tblInvr_polni['ZASEDENO_M'] := 0;
        tblInvr_polni['ZASEDENO_Z'] := 0;
        tblInvr_polni['REZERVIRANO'] :=  0;
        tblInvr_polni['REZERVIRANO_M'] := 0;
        tblInvr_polni['REZERVIRANO_Z'] := 0;
        tblInvr_polni['POTRJENO'] :=  0;
        tblInvr_polni['POTRJENO_M'] := 0;
        tblInvr_polni['POTRJENO_Z'] := 0;
        tblInvr_polni.Post;

        dmBazeROS.dbRecepcija.Commit;
      end;
    end;
  end;              *)

begin
  with dmSpoolInvr,dmProstori do begin
    PodajZac_KonDatum;
    ZacetniDatum := Date;

    if Oracle then
      dmBazeROS.dbRecepcija.StartTransaction;

    sqlInvr_update.close;
    sqlInvr_update.sql.clear;
    sqlInvr_update.sql.add('update INVERTI set ZASEDENO=0, ZASEDENO_M=0, ZASEDENO_Z=0 '+
                             ' where OBRAT_ID=' + IntToStr(TekociObrat) +
                             ' AND DATUM>='+FormatSQLDate(ZacetniDatum) +
                             ' AND (ZASEDENO<>0 OR ZASEDENO_M<>0 OR ZASEDENO_Z<>0)');
{zaèasno   sqlInvr_update.sql.add('update INVERTI set ZASEDENO=0, ZASEDENO_M=0, ZASEDENO_Z=0, '+
                                              'REZERVIRANO=0, REZERVIRANO_M=0, REZERVIRANO_Z=0, '+
                                              'POTRJENO=0, POTRJENO_M=0, POTRJENO_Z=0'+
                             ' where OBRAT_ID=' + IntToStr(TekociObrat) +
                             ' AND DATUM>='+FormatSQLDate(ZacetniDatum) +
                             ' AND (ZASEDENO<>0 OR ZASEDENO_M<>0 OR ZASEDENO_Z<>0 OR '+
                                   'REZERVIRANO<>0 OR REZERVIRANO_M<>0 OR REZERVIRANO_Z<>0 OR '+
                                   'POTRJENO<>0 OR POTRJENO_M<>0 OR POTRJENO_Z<>0)');  }
    sqlInvr_update.execSQL;

    if Oracle then
      dmBazeROS.dbRecepcija.Commit;



 (*   tblInvr_polni.IndexFieldNames := 'OBRAT_ID;TIP_PROSTOR_ID;PROSTOR_ID;DATUM';
    tblInvr_polni.SetRange([TekociObrat],[TekociObrat]);
    tblInvr_polni.First;

    while not tblInvr_polni.EOF do begin

      IzprazniZapis;

      tblInvr_polni.Next;
    end;  *)
  end;
end;

{-------------- sinhronizacija invertov ---------------------}

procedure SinhronizacijaInvertov;
var
  M_Z : LongInt;
  OK : boolean;

  procedure IzprazniInverte;
  begin
    with dmSpoolInvr,dmProstori do begin
      if Oracle then
        dmBazeROS.dbRecepcija.StartTransaction;

      {sqlInvr_update.close;
      sqlInvr_update.sql.clear;
      {sqlInvr_update.sql.add('update INVERTI set ZASEDENO=0, ZASEDENO_M=0, ZASEDENO_Z=0, '+
                                                'REZERVIRANO=0, REZERVIRANO_M=0, REZERVIRANO_Z=0, '+
                                                'POTRJENO=0, POTRJENO_M=0, POTRJENO_Z=0'+
                               ' where OBRAT_ID=' + IntToStr(TekociObrat) +
                               ' AND DATUM>=To_Date('+#39 +DateToStr(ZacetniDatum)+ #39+','+#39+'DD.MM.YYYY'+#39+')');}

      if Recepcija_prm='UNIOR' then begin
        sqlInvr_update.close;
        sqlInvr_update.sql.clear;
        sqlInvr_update.sql.add('update INVERTI set ZASEDENO=0, ZASEDENO_M=0, ZASEDENO_Z=0 '+
                               ' where OBRAT_ID=' + IntToStr(TekociObrat) +
                               ' AND DATUM>='+FormatSQLDate(ZacetniDatum) +
                               ' AND (ZASEDENO<>0 OR ZASEDENO_M<>0 OR ZASEDENO_Z<>0)');
        sqlInvr_update.execSQL;
      end;


      sqlInvr_update.close;
      sqlInvr_update.sql.clear;
      sqlInvr_update.sql.add('update INVERTI set REZERVIRANO=0, REZERVIRANO_M=0, REZERVIRANO_Z=0, '+
                                                'POTRJENO=0, POTRJENO_M=0, POTRJENO_Z=0'+
                               ' where OBRAT_ID=' + IntToStr(TekociObrat) +
                               ' AND DATUM>='+FormatSQLDate(ZacetniDatum) +
                               ' AND (REZERVIRANO<>0 OR REZERVIRANO_M<>0 OR REZERVIRANO_Z<>0 OR '+
                                     'POTRJENO<>0 OR POTRJENO_M<>0 OR POTRJENO_Z<>0)');
      sqlInvr_update.execSQL;

      if Oracle then
        dmBazeROS.dbRecepcija.Commit;
    end;
  end;


  procedure NapolniRezervacije;
  var
    DatumZac,DatumKon : TDateTime;
    KolikoR,KolikoP,Koliko, M_Z : LongInt;
    NoShow_Sobe : LongInt;

    procedure NapolniFizicneSobe;
    begin
      with dmSpoolInvr,dmProstori do begin
        sqlRezerv_prostor.Close;
        sqlRezerv_prostor.paramByName('Rez').AsInteger:=sqlRezerv_doloc['REZERVACIJA_ID'];
        sqlRezerv_prostor.paramByName('Dol').AsInteger:=sqlRezerv_doloc['DOLOCILO_ID'];
        sqlRezerv_prostor.Open;

        while not sqlRezerv_prostor.EOF do begin

          if (tblRezerv_glavaSTATUS.AsString = 'P') OR (tblRezerv_glavaSTATUS.AsString = 'A') OR (tblRezerv_glavaSTATUS.AsString = 'R') then begin
            KolikoR := 0;
            KolikoP := sqlRezerv_prostorKOLIKO_OSEB.AsInteger - sqlRezerv_prostorKORISTI_OSEB.AsInteger;
          end
          else begin
            KolikoR := sqlRezerv_prostorKOLIKO_OSEB.AsInteger - sqlRezerv_prostorKORISTI_OSEB.AsInteger;
            KolikoP := 0;
          end;

          Invert_Zasedi(TekociObrat,
                        sqlRezerv_prostorVRSTA_PROSTORA.AsInteger,
                        sqlRezerv_prostorTIP_PROSTOR_ID.AsInteger,
                        sqlRezerv_prostorPROSTOR_ID.AsInteger,
                        DatumZac, DatumKon,
                        1, KolikoR,KolikoP, M_Z);


          sqlRezerv_prostor.Next;
        end;

        sqlRezerv_prostor.Close;
      end;

   (*   with dmSpoolInvr,dmProstori do begin
        Rezerv_prostor.IndexFieldNames := 'REZERVACIJA_ID;DOLOCILO_ID;VRSTA_PROSTORA;TIP_PROSTOR_ID;PROSTOR_ID';
        Rezerv_prostor.SetRange([sqlRezerv_doloc['REZERVACIJA_ID'],sqlRezerv_doloc['DOLOCILO_ID']],
                                 [sqlRezerv_doloc['REZERVACIJA_ID'],sqlRezerv_doloc['DOLOCILO_ID']]);

        Rezerv_prostor.First;

        while not Rezerv_prostor.EOF do begin

          if (tblRezerv_glavaSTATUS.AsString = 'P') OR (tblRezerv_glavaSTATUS.AsString = 'A') OR (tblRezerv_glavaSTATUS.AsString = 'R') then begin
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
                        DatumZac, DatumKon{Rezerv_prostor['DATUM_KON']},
                        1, KolikoR,KolikoP, M_Z);


          Rezerv_prostor.Next;
        end;

        Rezerv_prostor.CancelRange;
      end;  *)
    end;

    procedure Doloci_NoShow_Sobe;
    var
      modul,koristi_sob : Double;
    begin
      with dmProstori do begin
        if sqlRezerv_dolocALI_ZASEDA_LEZ.Value = 'D' then begin    { rez. lezisc }
          NoShow_Sobe := sqlRezerv_dolocKOLIKO_OSEB.AsInteger -
                         sqlRezerv_dolocKORISTI_OSEB.AsInteger;
        end

        else begin
          if sqlRezerv_dolocKORISTI_OSEB.AsInteger = 0 then        { nekorisceno }
            NoShow_Sobe := sqlRezerv_dolocKOLIKO_SOB.AsInteger

          else begin                                               { delno nekorisceno }
            if sqlRezerv_dolocKOLIKO_SOB.AsInteger <> 0 then
              modul := sqlRezerv_dolocKOLIKO_OSEB.AsInteger / sqlRezerv_dolocKOLIKO_SOB.AsInteger
            else
              modul := 0;


            if Frac(modul) > 0 then
              modul := Int(modul) + 1;

            if modul <> 0 then
              koristi_sob := sqlRezerv_dolocKORISTI_OSEB.AsInteger / modul
            else
              koristi_sob := 0;

            if Frac(koristi_sob) > 0 then
              koristi_sob := Int(koristi_sob) + 1;

            if Trunc(koristi_sob) < sqlRezerv_dolocKOLIKO_SOB.AsInteger then
              NoShow_Sobe := sqlRezerv_dolocKOLIKO_SOB.AsInteger - Trunc(koristi_sob)
            else
              NoShow_Sobe := 0;
          end;
        end;
      end;
    end;

    procedure NapolniTipProstora;

    begin
      with dmSpoolInvr,dmProstori do begin
        M_Z := $FF;
        if sqlRezerv_dolocALI_ZASEDA_LEZ.Value = 'D' then begin
          if sqlRezerv_dolocSPOL.Value = 'M' then
            M_Z := 0
          else
            M_Z := 1;
        end;

        if (tblRezerv_glavaSTATUS.AsString = 'P') OR (tblRezerv_glavaSTATUS.AsString = 'A') OR (tblRezerv_glavaSTATUS.AsString = 'R') then begin
          KolikoR := 0;
          KolikoP := NoShow_Sobe;
        end
        else begin
          KolikoR := NoShow_Sobe;
          KolikoP := 0;
        end;

        if sqlRezerv_doloc['DATUM_ZAC'] > ZacetniDatum then
          DatumZac := sqlRezerv_doloc['DATUM_ZAC']
        else
          DatumZac := ZacetniDatum;

        DatumKon := sqlRezerv_doloc['DATUM_KON'];

        Invert_Zasedi(TekociObrat,
                      sqlRezerv_dolocVRSTA_PROSTORA.AsInteger,
                      sqlRezerv_dolocTIP_PROSTORA.AsInteger, 0,
                      DatumZac, DatumKon{sqlRezerv_doloc['DATUM_KON']},
                      1, KolikoR,KolikoP, M_Z);
      end;
    end;

  begin
    with dmSpoolInvr,dmProstori do begin
      if Oracle AND Transaction_prm then
        dmBazeROS.dbRecepcija.StartTransaction;

      sqlRezerv_doloc.Close;
      sqlRezerv_doloc.SQL.Text := KonvertSQL.Prevedi_SQL(
                                  'select REZERVACIJA_ID,DOLOCILO_ID,DATUM_ZAC,DATUM_KON,'+
                                         'PARTNER_ID,VRSTA_PROSTORA,TIP_PROSTORA,'+
                                         'STATUS,KOLIKO_SOB,KOLIKO_OSEB,KORISTI_OSEB,ALI_ZASEDA_LEZ,SPOL '+
                                  'from REZERV_DOLOCILA '+
                                  'where nvl(VRSTA_PROSTORA,0) = 0 AND '+
                                        'OBRAT_ID=:Obrat AND '+
                                        'DATUM_ZAC>=:Datum');
      sqlRezerv_doloc.paramByName('Obrat').AsInteger:=TekociObrat;
      sqlRezerv_doloc.paramByName('Datum').AsDateTime:=ZacetniDatum;
      sqlRezerv_doloc.Open;

     { tblRezerv_doloc.IndexFieldNames := 'OBRAT_ID;DATUM_ZAC;NAZIV_OSEBA';
      tblRezerv_doloc.SetRange([TekociObrat,ZacetniDatum],
                               [TekociObrat,ZacetniDatum+100]);

      tblRezerv_doloc.First;}

      while not sqlRezerv_doloc.EOF do begin

        if (sqlRezerv_dolocSTATUS.AsString <> 'S') AND
           (tblRezerv_glava.Locate('REZERVACIJA_ID',
                                  sqlRezerv_doloc['REZERVACIJA_ID'],[])) then begin

          if (tblRezerv_glavaSTATUS.AsString <> 'U') AND (tblRezerv_glavaSTATUS.AsString <> 'V') AND (tblRezerv_glavaSTATUS.AsString <> 'W') then begin
            NoShow_Sobe := 0;
            Doloci_NoShow_Sobe;

            if NoShow_Sobe <> 0 then begin
              NapolniTipProstora;
              NapolniFizicneSobe;
            end;
          end;
        end;

        sqlRezerv_doloc.Next;
      end;

      if Oracle AND Transaction_prm then
        dmBazeROS.dbRecepcija.Commit;
    end;
  end;

  procedure NapolniPrijave;
  var
    G_ID : double;
    SobaOd,SobaDo : Integer;
    OK : boolean;
  begin
    with dmSpoolInvr,dmProstori do begin
      if Oracle AND Transaction_prm then
        dmBazeROS.dbRecepcija.StartTransaction;


     { dmSQL.Query('select Min(PROSTOR_ID) SobaOd, Max(PROSTOR_ID) SobaDo from PROSTOR '+
                  'where VRSTA_PROSTORA=0 AND OBRAT_ID='+IntToStr(TekociObrat), 'dbRecepc');
      if not dmSQL.Prazno then begin
        P_od_prm := dmSQL.SQL.FieldByName('SobaOd').AsInteger;
        P_do_prm := dmSQL.SQL.FieldByName('SobaDo').AsInteger;
      end; }

      SobaOd := P_od_prm;
      SobaDo := P_do_prm;
      {SobaDo := SobaOd + 50;}

      {OK := false;
      repeat}
        sqlPrijave_gib.Close;
        sqlPrijave_gib.SQL.Clear;
        sqlPrijave_gib.SQL.Add('select PRIJAVA_ID,DAT_ZAC,DAT_KON,VRSTA_PROSTORA,TIP_PROSTOR_ID,PROSTOR_ID ' +
                                 'from PREMESTITEV ' +
                                'where OBRAT_ID = ' + IntToStr(TekociObrat) +
                                 ' and VRSTA_STORITVE = 3' +
                                 ' and PRIJAVLJEN = ' +#39+'D'+#39+
                                 ' and STATUS = ' +#39+'A'+#39+
                                 ' and DAT_KON > '+FormatSQLDate(ZacetniDatum) +
                                 ' and VRSTA_PROSTORA = 0' +
                                 ' and PROSTOR_ID >= ' + IntToStr(SobaOd) +
                                 ' and PROSTOR_ID <= ' + IntToStr(SobaDo));
        sqlPrijave_gib.Open;


  // marjan 13.08.2004
        try
        if Oracle AND Transaction_prm then
          if dmBazeROS.dbRecepcija.InTransaction then
             dmBazeROS.dbRecepcija.Commit;
        if Oracle AND Transaction_prm then
          dmBazeROS.dbRecepcija.StartTransaction;
        except
        end;
  // end marjan
        while not sqlPrijave_gib.EOF do begin

          M_Z := $FF;
          if (Trunc(sqlPrijave_gib.FieldByName('DAT_ZAC').AsDateTime) <= ZacetniDatum) AND        {!!!!!!}
             (Trunc(sqlPrijave_gib.FieldByName('DAT_KON').AsDateTime) > ZacetniDatum) then begin

            dmSQL.Query('select GOST_ID, ALI_ZASEDA_LEZ from PRIJAVA '+
                        'where PRIJAVA.OBRAT_ID='+IntToStr(TekociObrat)+
                         ' and PRIJAVA.PRIJAVA_ID='+IntToStr(sqlPrijave_gib.FieldByName('PRIJAVA_ID').AsInteger), 'dbRecepc');
            if not dmSQL.Prazno then begin
              if dmSQL.SQL.FieldByName('ALI_ZASEDA_LEZ').AsString = 'D' then begin
                G_ID := dmSQL.SQL.FieldByName('GOST_ID').AsFloat;
                dmSQL.Query('select SPOL from GOST where GOST_ID='+FloatToStr(G_ID), 'dbRecepc');
                if not dmSQL.Prazno then begin
                  if dmSQL.SQL.FieldByName('SPOL').AsString = 'M' then
                    M_Z := 0
                  else
                    M_Z := 1;
                end;
              end;
            end;


            Invert_Zasedi_ST(TekociObrat,
                             sqlPrijave_gib.FieldByName('VRSTA_PROSTORA').AsInteger,
                             sqlPrijave_gib.FieldByName('TIP_PROSTOR_ID').AsInteger,
                             sqlPrijave_gib.FieldByName('PROSTOR_ID').AsInteger,
                             ZacetniDatum, sqlPrijave_gib.FieldByName('DAT_KON').AsDateTime,
                             1, 1, M_Z);
          end;

          PostaviStatusSobe(TekociObrat,sqlPrijave_gib.FieldByName('VRSTA_PROSTORA').AsInteger,
                                        sqlPrijave_gib.FieldByName('PROSTOR_ID').AsInteger, 1);

  // marjan 13.08.2004
          try
            if Oracle then
              dmBazeROS.dbRecepcija.Commit;
            if Oracle AND Transaction_prm then
              dmBazeROS.dbRecepcija.StartTransaction;
          except
          end;
  // end marjan

          sqlPrijave_gib.Next;
        end;

        sqlPrijave_gib.Close;

      {  SobaOd := SobaDo + 1;
        SobaDo := SobaOd + 50;
        OK := SobaOd > P_do_prm;

      until OK;}

      if Oracle AND Transaction_prm then
        dmBazeROS.dbRecepcija.Commit;
    end;
  end;

// Igor 27.12.2013 >>
  procedure NapolniPrijaveVnaprej;
  var
    G_ID : double;
    SobaOd,SobaDo : Integer;
    OK : boolean;
  begin
    with dmSpoolInvr,dmProstori do begin
      if Oracle AND Transaction_prm then
        dmBazeROS.dbRecepcija.StartTransaction;


     { dmSQL.Query('select Min(PROSTOR_ID) SobaOd, Max(PROSTOR_ID) SobaDo from PROSTOR '+
                  'where VRSTA_PROSTORA=0 AND OBRAT_ID='+IntToStr(TekociObrat), 'dbRecepc');
      if not dmSQL.Prazno then begin
        P_od_prm := dmSQL.SQL.FieldByName('SobaOd').AsInteger;
        P_do_prm := dmSQL.SQL.FieldByName('SobaDo').AsInteger;
      end; }

      SobaOd := P_od_prm;
      SobaDo := P_do_prm;
      {SobaDo := SobaOd + 50;}

      {OK := false;
      repeat}
        sqlPrijave_gib.Close;
        sqlPrijave_gib.SQL.Clear;
        sqlPrijave_gib.SQL.Add('select PRIJAVA_ID,DAT_ZAC,DAT_KON,VRSTA_PROSTORA,TIP_PROSTOR_ID,PROSTOR_ID ' +
                                 'from PREMESTITEV ' +
                                'where OBRAT_ID = ' + IntToStr(TekociObrat) +
                                 ' and VRSTA_STORITVE = 3' +
                                 ' and PRIJAVLJEN = ' +#39+'D'+#39+
                                 ' and STATUS = ' +#39+'B'+#39+
                                 ' and DAT_KON > '+FormatSQLDate(ZacetniDatum) +
                                 ' and VRSTA_PROSTORA = 0' +
                                 ' and PROSTOR_ID >= ' + IntToStr(SobaOd) +
                                 ' and PROSTOR_ID <= ' + IntToStr(SobaDo));
        sqlPrijave_gib.Open;


  // marjan 13.08.2004
        try
        if Oracle AND Transaction_prm then
          if dmBazeROS.dbRecepcija.InTransaction then
             dmBazeROS.dbRecepcija.Commit;
        if Oracle AND Transaction_prm then
          dmBazeROS.dbRecepcija.StartTransaction;
        except
        end;
  // end marjan
        while not sqlPrijave_gib.EOF do begin

          M_Z := $FF;
          if (Trunc(sqlPrijave_gib.FieldByName('DAT_ZAC').AsDateTime) >= ZacetniDatum) AND        {!!!!!!}
             (Trunc(sqlPrijave_gib.FieldByName('DAT_KON').AsDateTime) > ZacetniDatum) then begin

            dmSQL.Query('select GOST_ID, ALI_ZASEDA_LEZ from PRIJAVA '+
                        'where PRIJAVA.OBRAT_ID='+IntToStr(TekociObrat)+
                         ' and PRIJAVA.PRIJAVA_ID='+IntToStr(sqlPrijave_gib.FieldByName('PRIJAVA_ID').AsInteger), 'dbRecepc');
            if not dmSQL.Prazno then begin
              if dmSQL.SQL.FieldByName('ALI_ZASEDA_LEZ').AsString = 'D' then begin
                G_ID := dmSQL.SQL.FieldByName('GOST_ID').AsFloat;
                dmSQL.Query('select SPOL from GOST where GOST_ID='+FloatToStr(G_ID), 'dbRecepc');
                if not dmSQL.Prazno then begin
                  if dmSQL.SQL.FieldByName('SPOL').AsString = 'M' then
                    M_Z := 0
                  else
                    M_Z := 1;
                end;
              end;
            end;


            Invert_Zasedi_ST(TekociObrat,
                             sqlPrijave_gib.FieldByName('VRSTA_PROSTORA').AsInteger,
                             sqlPrijave_gib.FieldByName('TIP_PROSTOR_ID').AsInteger,
                             sqlPrijave_gib.FieldByName('PROSTOR_ID').AsInteger,
                             sqlPrijave_gib.FieldByName('DAT_ZAC').AsDateTime, sqlPrijave_gib.FieldByName('DAT_KON').AsDateTime,
                             1, 1, M_Z);
          end;

  // marjan 13.08.2004
          try
            if Oracle then
              dmBazeROS.dbRecepcija.Commit;
            if Oracle AND Transaction_prm then
              dmBazeROS.dbRecepcija.StartTransaction;
          except
          end;
  // end marjan

          sqlPrijave_gib.Next;
        end;

        sqlPrijave_gib.Close;

      {  SobaOd := SobaDo + 1;
        SobaDo := SobaOd + 50;
        OK := SobaOd > P_do_prm;

      until OK;}

      if Oracle AND Transaction_prm then
        dmBazeROS.dbRecepcija.Commit;
    end;
  end;
// Igor 27.12.2013 <<

  procedure StartSinhro;
  begin
    dmSQL.Exec('insert into INVERTI_SINHRONIZACIJA '+
                     '(OBRAT_ID) '+
                     'values ('+IntToStr(dmSpoolInvr.TekociObrat)+')', 'DBRECEPC');

    OK := dmSQL.SQL.RowsAffected > 0;

    if OK then
      dmSQL.Exec('update INVERTI set '+
                        'PROSTO_OLD = TRUNC(KAPACITETA - ((ZASEDENO + ((ZASEDENO_M + ZASEDENO_Z) / KAPACITETA_L)) + '+
                                                         '(REZERVIRANO + ((REZERVIRANO_M + REZERVIRANO_Z) / KAPACITETA_L)) + '+
                                                         '(POTRJENO + ((POTRJENO_M + POTRJENO_Z) / KAPACITETA_L)))) '+
                 ' where OBRAT_ID = ' + IntToStr(dmSpoolInvr.TekociObrat) +
                   ' AND DATUM >= '+FormatSQLDate(ZacetniDatum) +
                   ' AND PROSTOR_ID = 0', 'dbRecepc');
  end;

  procedure StopSinhro;
  begin
    dmSQL.Exec('delete INVERTI_SINHRONIZACIJA where OBRAT_ID = ' + IntToStr(dmSpoolInvr.TekociObrat), 'DBRECEPC');
  end;

begin    { SinhronizacijaInvertov }
  ZacetniDatum := Date;

//Igor 26.02.2013 >>
  if Recepcija_prm='UNIOR' then begin

    OK := true;
    StartSinhro;
    if OK then begin
      IzprazniInverte;
      NapolniPrijave;
      NapolniPrijaveVnaprej;
      NapolniRezervacije;

      StopSinhro;
    end;

  end

  else begin

    if Sinhro then begin
      IzprazniInverte;
      {IzprazniSobe;}

      NapolniRezervacije;
      {NapolniPrijave;}

    end
    else begin
  {zaèasno NapolniRezervacije; }
      NapolniPrijave;
      NapolniPrijaveVnaprej;
    end;
  end;
end;

{------------------------------------------------------}

procedure BrisanjeStarihInvertov;
var
  Year, Month, Day : word;

  function PostaviDatum(Y,M,D : word) : TDateTime;
  begin
    if M>12 then
      Result := EncodeDate(Y+1, 1, D)
    else
      Result := EncodeDate(Y, M, D);
  end;

  procedure DolociZac_KonDatum;
  begin
    with dmSpoolInvr,dmProstori do begin
      DecodeDate(Date, Year, Month, Day);
      KoncniDatum := EncodeDate(Year, 1, 1);

      sqlInvr_update.close;
      sqlInvr_update.sql.clear;
      sqlInvr_update.sql.add('select Min(DATUM) as MinDatum from INVERTI ' +
                             ' where OBRAT_ID='+IntToStr(TekociObrat));
      sqlInvr_update.open;

      if (not (sqlInvr_update.BOF AND sqlInvr_update.EOF)) AND
          (sqlInvr_update['MinDatum'] <> Null) then begin

        DecodeDate(Int(sqlInvr_update['MinDatum']), Year, Month, Day);
        ZacetniDatum := PostaviDatum(Year, Month+1, 1);

      end
      else
        ZacetniDatum := EncodeDate(Year, 1, 1);

    end;
  end;

begin
  with dmSpoolInvr,dmProstori do begin
    DolociZac_KonDatum;

    while ZacetniDatum <= KoncniDatum do begin

      if Oracle then
        dmBazeROS.dbRecepcija.StartTransaction;

      sqlInvr_update.close;
      sqlInvr_update.sql.clear;
      sqlInvr_update.sql.add('delete INVERTI ' +
                              'where PROSTOR_ID<>0 ' +
                               ' and DATUM<'+FormatSQLDate(ZacetniDatum));

                             {' where OBRAT_ID='+IntToStr(TekociObrat) +}

      sqlInvr_update.execSQL;

      if Oracle then
        dmBazeROS.dbRecepcija.Commit;

      DecodeDate(ZacetniDatum, Year, Month, Day);
      ZacetniDatum := PostaviDatum(Year, Month+1, 1);
    end;
  end;
end;

{------------------------------------------------------}

procedure TfrmInverti.BtnInvertiClick(Sender: TObject);
begin
  if SporociloPotrdi('Priprava podatkov o zasedenosti') then begin
    Letos := true;
    PripraviInverte;
    SplosnoSporocilo('Postopek je zakljuèen');
  end;
end;

procedure TfrmInverti.btnKapaciteteClick(Sender: TObject);
begin
  if SporociloPotrdi('Priprava podatkov o kapacitetah tipov prostorov') then begin
    Letos := true;
    PripraviKapaciteteTipov;
    SplosnoSporocilo('Postopek je zakljuèen');
  end;
end;

procedure TfrmInverti.btnDolgiInvertClick(Sender: TObject);
begin
  if SporociloPotrdi('Podaljšanje podatkov o zasedenosti') then begin
    Podaljsaj := true;
    Letos := true;
    PodaljsajInverte;
    SplosnoSporocilo('Postopek je zakljuèen');
  end;
end;

procedure TfrmInverti.btnNaslednjeLetoClick(Sender: TObject);
begin
  if SporociloPotrdi('Podaljšanje podatkov o zasedenosti za naslednje leto') then begin
    Podaljsaj := true;
    Letos := false;
    PodaljsajInverte;
    SplosnoSporocilo('Postopek je zakljuèen');
  end;
end;

procedure TfrmInverti.btnPopolniClick(Sender: TObject);
begin
  if SporociloPotrdi('Popolni podatkov o zasedenosti') then begin
    Podaljsaj := false;
    Letos := true;
    PodaljsajInverte;
    SplosnoSporocilo('Postopek je zakljuèen');
  end;
end;


procedure TfrmInverti.btnPolniInvrClick(Sender: TObject);
begin
  if Recepcija_prm='UNIOR' then Exit;

  if SporociloPotrdi('Napolni podatke o zasedenosti') then begin
    Sinhro := false;
    Letos := true;
    SinhronizacijaInvertov;
    {NapolniInverte;}
    SplosnoSporocilo('Postopek je zakljuèen');
  end;
end;

procedure TfrmInverti.btnPrazniInvrClick(Sender: TObject);
begin
  if Recepcija_prm='UNIOR' then Exit;

  if SporociloPotrdi('Izprazni podatke o zasedenosti') then begin
    Letos := true;
    IzprazniInverte;
    SplosnoSporocilo('Postopek je zakljuèen');
  end;
end;

procedure TfrmInverti.btnSinhroClick(Sender: TObject);
begin
  if SporociloPotrdi('Sinhroniziraj podatke o zasedenosti') then begin
    Sinhro := true;
    Letos := true;
    SinhronizacijaInvertov;
    SplosnoSporocilo('Postopek je zakljuèen');
  end;
end;

(*
procedure TfrmInverti.btnPopraviSobo(Sender: TObject);

  procedure PopraviSobo;
  var
    KljucPolje : Double;
  begin
    with dmSpoolInvr,dmProstori do begin
      MejniDatum := EncodeDate(1990, 01, 01);
      dmBazeROS.dbRecepcija.StartTransaction;

      tblInvr_polni.IndexFieldNames := 'OBRAT_ID;TIP_PROSTOR_ID;PROSTOR_ID;DATUM';
      tblInvr_polni.SetRange([TekociObrat,2,2203],[TekociObrat,2,2203]);

      tblInvr_polni.First;

      while not tblInvr_polni.EOF do begin

        KljucPolje := PostaviKljucnoPolje(TekociObrat,2,2203,
                                          tblInvr_polni['DATUM']);

        tblInvr_polni.Edit;
        tblInvr_polni['KLJUCNO_POLJE'] := KljucPolje;
        tblInvr_polni.Post;

        tblInvr_polni.Next;
      end;

      dmBazeROS.dbRecepcija.Commit;
    end;
  end;

begin
  if SporociloPotrdi('Popravi sobo') then begin
    PopraviSobo;
    SplosnoSporocilo('Postopek je zakljuèen');
  end;
end;   *)

procedure TfrmInverti.btnDeleteClick(Sender: TObject);
begin
  if SporociloPotrdi('Potrdi brisanje starih podatkov o kapacitetah') then
    if SporociloPotrdi('Ali resnièno želiš brisati podatke') then begin
      BrisanjeStarihInvertov;
      SplosnoSporocilo('Postopek je zakljuèen');
    end;
end;

procedure TfrmInverti.btnPolniInvKredClick(Sender: TObject);
begin
  if SporociloPotrdi('Napolni podatke za plan kreditirjev') then begin

   { NapolniInverteKreditorjev(dmSpoolInvr.TekociObrat);}

    SplosnoSporocilo('Postopek je zakljuèen');
  end;
end;

procedure TfrmInverti.FormCreate(Sender: TObject);
begin
  InicializirajGlobalneParametre;
end;

end.
