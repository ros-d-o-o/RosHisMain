unit DialogStatSobe;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, StdCtrls, Mask, DBCtrls, wwdbedit, Wwdotdot, Wwdbcomb, Wwdatsrc, 
  Wwquery, Buttons, ExtCtrls, ComCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdlgStatSobe = class(TForm)
    sqlSoba: TFDQuery;
    sqlSobaOBRAT_ID: TFloatField;
    sqlSobaVRSTA_PROSTORA: TFloatField;
    sqlSobaPROSTOR_ID: TFloatField;
    sqlSobaTIP_PROSTOR_ID: TFloatField;
    sqlSobaSTATUS_PROSTOR: TFloatField;
    sqlSobaNADSTROPJE: TFloatField;
    sqlSobaOPIS_LEGE: TStringField;
    sqlSobaOPREMA: TStringField;
    sqlSobaBIVANJE: TFloatField;
    sqlSobaTEL: TFloatField;
    sqlSobaKAPACITETA: TFloatField;
    dsSoba: TwwDataSource;
    sqlSobaNazivTipaSobe: TStringField;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    pnlGumbi: TPanel;
    pnlGlava: TPanel;
    ScrollBox1: TScrollBox;
    sqlSobaDAT_NEUPORAB_DO: TDateTimeField;
    sqlSobaRAJON: TStringField;
    sqlSobaOPOMBA: TStringField;
    sqlSobaSTATUS_Z: TFloatField;
    sqlSobaDAT_NEUPORAB_OD: TDateTimeField;
    Panel1: TPanel;
    Label1: TLabel;
    DBEdit1: TDBEdit;
    DBEdit7: TDBEdit;
    Label3: TLabel;
    cmbStatus: TwwDBComboBox;
    pnlNeuporabna: TPanel;
    Panel3: TPanel;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    Label6: TLabel;
    DBEdit6: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label7: TLabel;
    DBEdit3: TDBEdit;
    btnNeuporabna: TSpeedButton;
    Label8: TLabel;
    DBEdit8: TDBEdit;
    sqlSobaSTATUS_N: TFloatField;
    procedure sqlSobaCalcFields(DataSet: TDataSet);
    procedure cmbStatusExit(Sender: TObject);
    procedure cmbStatusEnter(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnNeuporabnaClick(Sender: TObject);
  private
    { Private declarations }
    PrviStatus,OldStatus : Integer;
    PrviDatum,Do_Datum : TDateTime;
    Neuporab_1,Neuporab_2 : integer;
    Datum_od_1, Datum_do_1, Datum_od_2, Datum_do_2 : TDateTime;
  public
    { Public declarations }
    function ObdelajStatusSobe(Obrat,Soba : integer) : boolean;
    procedure OcistiVseSobe(Obrat : integer);
  end;

var
  dlgStatSobe: TdlgStatSobe;

implementation

uses
  UnitListeREC, DataSQL, AppGlob, DataProstori, Global_params, UnitPrevod, 
  DataCheckPTT;

{$R *.DFM}

function TdlgStatSobe.ObdelajStatusSobe(Obrat,Soba : integer) : boolean;
var
  Year, Month, Day : word;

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

  function KapacitetaTipa(Sifra : LongInt) : LongInt;
  begin
    Result := 0;
    try
      dmSQL.Query('select ST_LEZISC,ST_POM_LEZISC from TIP_PROSTOR where '+
                         'VRSTA_PROSTORA=0 and '+
                         'TIP_PROSTOR_ID='+IntToStr(Sifra), 'dbRecepc');
      if not dmSQL.Prazno then
        Result := dmSQL.SQL.FieldByName('ST_LEZISC').AsInteger +
                  dmSQL.SQL.FieldByName('ST_POM_LEZISC').AsInteger;
    except
    end;
  end;

  procedure InsertInvertov(Obrat,Tip,Soba,Kapaciteta : integer; D1,D2 : TDateTime);
  var
    TekociDatum,KoncniDatum : TDateTime;
    KljucPolje : Double;
    Kapac,Kapac_L : Integer;

    procedure PodajZac_KonDatum;
    var
      Year, Month, Day : word;
    begin
      {TekociDatum := Date;
      DecodeDate(TekociDatum, Year, Month, Day);
      KoncniDatum := EncodeDate(Year+1, 1, 1);}

      TekociDatum := D1;
      KoncniDatum := D2-1;
    end;

    procedure KopirajDoKonca;
    begin
      with dmProstori do begin
        while TekociDatum <= KoncniDatum do begin
          try
            sqlInvr_insert.Close;
            sqlInvr_insert.ParamByName('KLJUCNO_POLJE').AsFloat := KljucPolje;
            sqlInvr_insert.ParamByName('OBRAT_ID').AsInteger := Obrat;
            sqlInvr_insert.ParamByName('TIP_PROSTOR_ID').AsInteger := Tip;
            sqlInvr_insert.ParamByName('PROSTOR_ID').AsInteger := Soba;
            sqlInvr_insert.ParamByName('DATUM').AsDateTime := TekociDatum;
            sqlInvr_insert.ParamByName('KAPACITETA').AsInteger := Kapac;
            sqlInvr_insert.ParamByName('KAPACITETA_L').AsInteger := Kapac_L;
            sqlInvr_insert.execSQL;
          except
          end;

          TekociDatum := TekociDatum + 1;
          KljucPolje := KljucPolje + 1;

        end;
      end;
    end;

  begin
    with dmProstori do begin
      PodajZac_KonDatum;

      if Soba=0 then begin
        Kapac := 0;
        Kapac_L := Kapaciteta;
      end
      else begin
        Kapac := Kapaciteta;
        Kapac_L := 0;
      end;

      KljucPolje := PostaviKljucnoPolje(Obrat,Tip,Soba,TekociDatum);

      KopirajDoKonca;
    end;
  end;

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



  procedure KontrolaStatusa;
  var
    D1,D2 : TDateTime;
  begin
    if (Neuporab_1 = Neuporab_2) AND
       (Datum_od_1 = Datum_od_2) AND
       (Datum_do_1 = Datum_do_2) then
      Exit;

    if (Neuporab_1 <> 3) AND (Neuporab_2 = 3) then begin
      {brisi:  uporabna --> neuporabna}
      DeleteInvertov(sqlSobaOBRAT_ID.AsInteger,sqlSobaTIP_PROSTOR_ID.AsInteger,sqlSobaPROSTOR_ID.AsInteger, Datum_od_2,Datum_do_2);
      UpdateInvertov_tip(sqlSobaOBRAT_ID.AsInteger,sqlSobaTIP_PROSTOR_ID.AsInteger,0, -1, Datum_od_2,Datum_do_2);
    end
    else if (Neuporab_1 = 3) AND (Neuporab_2 <> 3) then begin
      {zapisi:  neuporabna --> uporabna}
      if Datum_od_1 > Date then
        D1 := Datum_od_1
      else
        D1 := Date;

      if Datum_do_1 > Date then
        D2 := Datum_do_1
      else
        D2 := Date;

      InsertInvertov(sqlSobaOBRAT_ID.AsInteger,sqlSobaTIP_PROSTOR_ID.AsInteger,sqlSobaPROSTOR_ID.AsInteger,
                     KapacitetaTipa(sqlSobaTIP_PROSTOR_ID.AsInteger), D1,D2);
      UpdateInvertov_tip(sqlSobaOBRAT_ID.AsInteger,sqlSobaTIP_PROSTOR_ID.AsInteger,0, 1, D1,D2);
    end
    else if (Neuporab_1 = 3) AND (Neuporab_2 = 3) then begin
      if Datum_od_1 > Date then
        D1 := Datum_od_1
      else
        D1 := Date;

      if Datum_do_1 > Date then
        D2 := Datum_do_1
      else
        D2 := Date;

      InsertInvertov(sqlSobaOBRAT_ID.AsInteger,sqlSobaTIP_PROSTOR_ID.AsInteger,sqlSobaPROSTOR_ID.AsInteger,
                     KapacitetaTipa(sqlSobaTIP_PROSTOR_ID.AsInteger), D1,D2);
      UpdateInvertov_tip(sqlSobaOBRAT_ID.AsInteger,sqlSobaTIP_PROSTOR_ID.AsInteger,0, 1, D1,D2);


      if Datum_od_2 > Date then
        D1 := Datum_od_2
      else
        D1 := Date;

      if Datum_do_2 > Date then
        D2 := Datum_do_2
      else
        D2 := Date;

      DeleteInvertov(sqlSobaOBRAT_ID.AsInteger,sqlSobaTIP_PROSTOR_ID.AsInteger,sqlSobaPROSTOR_ID.AsInteger, D1,D2);
      UpdateInvertov_tip(sqlSobaOBRAT_ID.AsInteger,sqlSobaTIP_PROSTOR_ID.AsInteger,0, -1, D1,D2);
    end;

(*    if (PrviStatus = 3) AND (sqlSobaSTATUS_PROSTOR.AsInteger<>3) then begin
      {zapisi:  neuporabna --> uporabna}
      InsertInvertov(sqlSobaOBRAT_ID.AsInteger,sqlSobaTIP_PROSTOR_ID.AsInteger,sqlSobaPROSTOR_ID.AsInteger,
                     KapacitetaTipa(sqlSobaTIP_PROSTOR_ID.AsInteger), Do_Datum,PrviDatum);
      UpdateInvertov_tip(sqlSobaOBRAT_ID.AsInteger,sqlSobaTIP_PROSTOR_ID.AsInteger,0, 1, Do_Datum,PrviDatum);
    end
    else if (PrviStatus = 3) AND (sqlSobaSTATUS_PROSTOR.AsInteger = 3) then begin
      if PrviDatum < Do_Datum then begin
        {brisi:  podaljsanje neuporabna}
        DeleteInvertov(sqlSobaOBRAT_ID.AsInteger,sqlSobaTIP_PROSTOR_ID.AsInteger,sqlSobaPROSTOR_ID.AsInteger, PrviDatum,Do_Datum);
        UpdateInvertov_tip(sqlSobaOBRAT_ID.AsInteger,sqlSobaTIP_PROSTOR_ID.AsInteger,0, -1, PrviDatum,Do_Datum);
      end
      else if PrviDatum > Do_Datum then begin
        {zapisi:  krajsanje neuporabna}
        InsertInvertov(sqlSobaOBRAT_ID.AsInteger,sqlSobaTIP_PROSTOR_ID.AsInteger,sqlSobaPROSTOR_ID.AsInteger,
                       KapacitetaTipa(sqlSobaTIP_PROSTOR_ID.AsInteger), Do_Datum,PrviDatum);
        UpdateInvertov_tip(sqlSobaOBRAT_ID.AsInteger,sqlSobaTIP_PROSTOR_ID.AsInteger,0, 1, Do_Datum,PrviDatum);
      end;
    end
    else if (PrviStatus <> 3) AND (sqlSobaSTATUS_PROSTOR.AsInteger=3) then begin
      {brisi:  uporabna --> neuporabna}
      DeleteInvertov(sqlSobaOBRAT_ID.AsInteger,sqlSobaTIP_PROSTOR_ID.AsInteger,sqlSobaPROSTOR_ID.AsInteger, PrviDatum,Do_Datum);
      UpdateInvertov_tip(sqlSobaOBRAT_ID.AsInteger,sqlSobaTIP_PROSTOR_ID.AsInteger,0, -1, PrviDatum,Do_Datum);
    end;  *)
  end;

  procedure PosredujStatus;
  begin
    if (PrviStatus <> sqlSobaSTATUS_PROSTOR.AsInteger) AND
       (sqlSobaSTATUS_PROSTOR.AsInteger in [0,2,3,4]) then
      dmCheckPTT.PostaviStatusSobe(sqlSobaPROSTOR_ID.AsInteger,sqlSobaOBRAT_ID.AsInteger, sqlSobaSTATUS_PROSTOR.AsInteger);
  end;

  procedure Postavi_cmbStatus;
  begin
    cmbStatus.Items.Clear;
    cmbStatus.Items.Add('Zasedena - oèišèena' + #9 +'1');
    cmbStatus.Items.Add('Zasedena - neoèišèena' + #9 +'2');
  end;

begin
  Result := false;

  try
    sqlSoba.Close;
    sqlSoba.ParamByName('Obr').asinteger:=Obrat;
    sqlSoba.ParamByName('Soba').asinteger:=Soba;
    sqlSoba.Open;
    sqlSoba.Edit;


    Neuporab_1 := sqlSobaSTATUS_N.AsInteger;
    Datum_od_1 := Date;
    Datum_do_1 := Date;

    if Neuporab_1 = 3 then begin
      if sqlSoba['DAT_NEUPORAB_OD'] = null then
        sqlSobaDAT_NEUPORAB_OD.AsDateTime := Datum_od_1
      else
        Datum_od_1 := sqlSobaDAT_NEUPORAB_OD.AsDateTime;

      if sqlSoba['DAT_NEUPORAB_DO'] = null then
        sqlSobaDAT_NEUPORAB_DO.AsDateTime := Datum_do_1
      else
        Datum_do_1 := sqlSobaDAT_NEUPORAB_DO.AsDateTime;

      btnNeuporabna.Down := true;
      btnNeuporabna.Caption := PrevedenTekst('Postavljena - neuporabna');
      btnNeuporabna.Font.Color := clRed;
      btnNeuporabna.Font.Style := [fsBold];
    end
    else begin
      pnlNeuporabna.Visible := false;
      dlgStatSobe.Height := dlgStatSobe.Height - pnlNeuporabna.Height; {  300;}
      btnNeuporabna.Down := false;
      btnNeuporabna.Caption := PrevedenTekst('Postavi v neuporabno');
      btnNeuporabna.Font.Color := clBlack;
      btnNeuporabna.Font.Style := [];
    end;


    if Zasedena_StatusSobe_prm AND (sqlSobaSTATUS_PROSTOR.AsInteger = 1) then begin
      Postavi_cmbStatus;
      PrviStatus := sqlSobaSTATUS_PROSTOR.AsInteger;
      sqlSobaSTATUS_PROSTOR.AsInteger := sqlSobaSTATUS_Z.AsInteger;
    end
    else if Prosta_StatusSobe_prm AND (sqlSobaSTATUS_PROSTOR.AsInteger = 0) then begin
      PrviStatus := sqlSobaSTATUS_PROSTOR.AsInteger;
      sqlSobaSTATUS_PROSTOR.AsInteger := sqlSobaSTATUS_Z.AsInteger;
    end
    else
      PrviStatus := sqlSobaSTATUS_PROSTOR.AsInteger;

    if (sqlSobaSTATUS_PROSTOR.AsInteger = 1) AND (not Zasedena_StatusSobe_prm) then begin
      cmbStatus.ReadOnly := true;
      ActiveControl := DBEdit4;
    end
    else begin
      cmbStatus.ReadOnly := false;
      ActiveControl := cmbStatus;
    end;

(*    if PrviStatus = 3 then begin
      Label2.Visible := true;
      DBEdit2.Visible := true;
      Label7.Visible := true;
      DBEdit3.Visible := true;
      {DBEdit2.Enabled := false;}
      if sqlSoba['DAT_NEUPORAB_DO'] = null then begin
        {DecodeDate(Date, Year, Month, Day);
        PrviDatum := EncodeDate(Year+1, 1, 1);}
        PrviDatum := Date;
        sqlSobaDAT_NEUPORAB_DO.AsDateTime := PrviDatum;
      end
      else
        PrviDatum := sqlSobaDAT_NEUPORAB_DO.AsDateTime;
    end
    else begin
      Label2.Visible := false;
      DBEdit2.Visible := false;
      Label7.Visible := false;
      DBEdit3.Visible := false;
      {DBEdit2.Enabled := false;}
      PrviDatum := Date;
    end;  *)

    Result := ShowModal = mrOK;
    if Result then begin
      if (sqlSobaSTATUS_PROSTOR.AsInteger = 3) AND
         (sqlSobaDAT_NEUPORAB_DO.AsDateTime <= Date) then begin
        sqlSobaSTATUS_PROSTOR.AsInteger := StatusSobeOdjava_prm;
        btnNeuporabna.Down := false;
      end;

      if Zasedena_StatusSobe_prm AND (PrviStatus = 1) then begin
        sqlSobaSTATUS_Z.AsInteger := sqlSobaSTATUS_PROSTOR.AsInteger;
        sqlSobaSTATUS_PROSTOR.AsInteger := 1;
      end
      else if Prosta_StatusSobe_prm AND (sqlSobaSTATUS_PROSTOR.AsInteger=-1) then begin
        sqlSobaSTATUS_Z.AsInteger := sqlSobaSTATUS_PROSTOR.AsInteger;
        sqlSobaSTATUS_PROSTOR.AsInteger := 0;
      end
      else
        sqlSobaSTATUS_Z.AsInteger := sqlSobaSTATUS_PROSTOR.AsInteger;


      if btnNeuporabna.Down AND (sqlSobaDAT_NEUPORAB_DO.AsDateTime > Date) then begin
        Neuporab_2 := 3;
        Datum_od_2 := sqlSobaDAT_NEUPORAB_OD.AsDateTime;
        Datum_do_2 := sqlSobaDAT_NEUPORAB_DO.AsDateTime;

        if (Datum_od_2 <= Date) AND (sqlSobaSTATUS_PROSTOR.AsInteger<>1) then begin
          sqlSobaSTATUS_PROSTOR.AsInteger := 3;
          sqlSobaSTATUS_Z.AsInteger := sqlSobaSTATUS_PROSTOR.AsInteger;
        end
        else if (Datum_od_2 > Date) AND (sqlSobaSTATUS_PROSTOR.AsInteger=3) then begin
          sqlSobaSTATUS_PROSTOR.AsInteger := StatusSobeOdjava_prm;
          sqlSobaSTATUS_Z.AsInteger := sqlSobaSTATUS_PROSTOR.AsInteger;
        end;

        sqlSoba['STATUS_N'] := 3;

      end
      else begin
        Neuporab_2 := 0;
        Datum_od_2 := Date;
        Datum_do_2 := Date;

        sqlSoba['STATUS_N'] := null;
        sqlSoba['DAT_NEUPORAB_OD'] := null;
        sqlSoba['DAT_NEUPORAB_DO'] := null;
        sqlSoba['OPOMBA'] := null;

        if sqlSobaSTATUS_PROSTOR.AsInteger=3 then begin
          sqlSobaSTATUS_PROSTOR.AsInteger := StatusSobeOdjava_prm;
          sqlSobaSTATUS_Z.AsInteger := sqlSobaSTATUS_PROSTOR.AsInteger;
        end;
      end;

      sqlSoba.Post;

      if sqlSobaVRSTA_PROSTORA.AsInteger = 0 then begin
        KontrolaStatusa;
        PosredujStatus;
      end;
    end
    else
      sqlSoba.Cancel;
  except
  end;

  sqlSoba.Close;
end;

procedure TdlgStatSobe.sqlSobaCalcFields(DataSet: TDataSet);
begin
  sqlSoba['NazivTipaSobe'] := NazivTipaSobe(sqlSobaTIP_PROSTOR_ID.AsInteger);
end;

procedure TdlgStatSobe.cmbStatusExit(Sender: TObject);
begin
  if Zasedena_StatusSobe_prm AND (PrviStatus = 1) then Exit;

  if (OldStatus<>sqlSobaSTATUS_PROSTOR.AsInteger) and
     ((sqlSobaSTATUS_PROSTOR.AsInteger = 1){ or
      (sqlSobaSTATUS_PROSTOR.AsInteger = 3)}) then
    sqlSobaSTATUS_PROSTOR.AsInteger := OldStatus;

  if (OldStatus<>sqlSobaSTATUS_PROSTOR.AsInteger) and
     (sqlSobaSTATUS_PROSTOR.AsInteger = 3) and
     (not Glob_NeuporabnaSoba) then
    sqlSobaSTATUS_PROSTOR.AsInteger := OldStatus;

  if (OldStatus<>sqlSobaSTATUS_PROSTOR.AsInteger) and
     (sqlSobaSTATUS_PROSTOR.AsInteger = -1) and
     (not Glob_BrezhibnaSoba) then
    sqlSobaSTATUS_PROSTOR.AsInteger := OldStatus;

  if ((OldStatus=3) OR (sqlSobaSTATUS_PROSTOR.AsInteger=3)) AND
     (OldStatus<>sqlSobaSTATUS_PROSTOR.AsInteger) then begin

    if btnNeuporabna.Down <> (sqlSobaSTATUS_PROSTOR.AsInteger=3) then begin
      btnNeuporabna.Down := sqlSobaSTATUS_PROSTOR.AsInteger=3;
      btnNeuporabnaClick(Self);
    end;

    if sqlSobaSTATUS_PROSTOR.AsInteger=3 then
      ActiveControl := DBEdit8;
  end;

{  if sqlSobaSTATUS_PROSTOR.AsInteger = 3 then begin
    Label2.Visible := true;
    DBEdit2.Visible := true;
    Label7.Visible := true;
    DBEdit3.Visible := true;
    ActiveControl := DBEdit2;
    if sqlSoba['DAT_NEUPORAB_DO'] = null then
      sqlSoba['DAT_NEUPORAB_DO'] := Date;
  end
  else begin
    Label2.Visible := false;
    DBEdit2.Visible := false;
    Label7.Visible := false;
    DBEdit3.Visible := false;
  end;  }
end;

procedure TdlgStatSobe.cmbStatusEnter(Sender: TObject);
begin
  OldStatus := sqlSobaSTATUS_PROSTOR.AsInteger;
end;

procedure TdlgStatSobe.FormCreate(Sender: TObject);
var
  I : integer;
begin
  if Prevedi_prm then begin
    cmbStatus.Items.Strings[0] := 'Slobodna'+#9+'0';
    cmbStatus.Items.Strings[1] := 'Zauzeta'+#9+'1';
    cmbStatus.Items.Strings[2] := 'Neoèišèena'+#9+'2';
    cmbStatus.Items.Strings[3] := 'Neopotrebljiva'+#9+'3';
  end;

  if Recepcija_prm = 'KRKA_ZDR' then
    cmbStatus.Items.Add('Urgentno èišèenje' + #9 +'4');

  if Prosta_StatusSobe_prm then begin
    cmbStatus.Items.Add('' + #9 +'0');

    for I:=cmbStatus.Items.Count-1 downto 1 do
      cmbStatus.Items.Strings[I] := cmbStatus.Items.Strings[I-1];

    cmbStatus.Items.Strings[0] := 'Brezhibna' + #9 +'-1';
  end;

(*  try
    dmSql.Query('select DAT_NEUPORAB_DO from PROSTOR','dbrecepc');
    if not dmSQL.prazno then begin
      Exit;
    end;
  except
  end;

  try
    if oracle then
      dmsql.exec('ALTER TABLE PROSTOR ADD (DAT_NEUPORAB_DO date null)','dbrecepc');
    if MsSQL then
      dmsql.exec('ALTER TABLE PROSTOR ADD DAT_NEUPORAB_DO datetime null','dbrecepc');
  except
  end;
*)
end;


procedure TdlgStatSobe.OcistiVseSobe(Obrat : integer);
var
  Tekst : string;
begin
  if Prevedi_prm then
    Tekst := 'Potvrdi promjenu statusa svih soba : NEÈISTE --> SLOBODNE !'
  else
    Tekst := 'Potrdi spremembo statusa vseh sob : NEOÈIŠÈENE --> PROSTE !';

  if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then
    dmsql.exec('update PROSTOR set STATUS_PROSTOR=0 where STATUS_PROSTOR=2 '+
                '  and OBRAT_ID='+IntToStr(Obrat), 'dbRecepc');
end;

procedure TdlgStatSobe.FormShow(Sender: TObject);
begin
  ScrollBox1.Enabled := Glob_StatusSobe;
  btnNeuporabna.Enabled := Glob_NeuporabnaSoba;
  pnlNeuporabna.Enabled := Glob_NeuporabnaSoba;
end;

procedure TdlgStatSobe.btnNeuporabnaClick(Sender: TObject);
begin
  if Neuporab_1 = 3 then begin
    pnlNeuporabna.Enabled := btnNeuporabna.Down;
    DBEdit8.Enabled := btnNeuporabna.Down;
    DBEdit2.Enabled := btnNeuporabna.Down;
    DBEdit3.Enabled := btnNeuporabna.Down;
    if btnNeuporabna.Down then begin
      btnNeuporabna.Caption := PrevedenTekst('Postavljena - neuporabna');
      btnNeuporabna.Font.Color := clRed;
      btnNeuporabna.Font.Style := [fsBold];
    end
    else begin
      btnNeuporabna.Caption := PrevedenTekst('Sprostitev - neuporabna');
      btnNeuporabna.Font.Color := clGreen;
      btnNeuporabna.Font.Style := [fsBold];
    end;
  end

  else begin
    pnlNeuporabna.Visible := btnNeuporabna.Down;
    if btnNeuporabna.Down then begin
      dlgStatSobe.Height := dlgStatSobe.Height + pnlNeuporabna.Height;
      btnNeuporabna.Font.Color := clRed;
      btnNeuporabna.Font.Style := [fsBold];
    end
    else begin
      dlgStatSobe.Height := dlgStatSobe.Height - pnlNeuporabna.Height;
      btnNeuporabna.Font.Color := clBlack;
      btnNeuporabna.Font.Style := [];
    end;

    if sqlSoba['DAT_NEUPORAB_OD'] = null then
      sqlSobaDAT_NEUPORAB_OD.AsDateTime := Date;

    if sqlSoba['DAT_NEUPORAB_DO'] = null then
      sqlSobaDAT_NEUPORAB_DO.AsDateTime := Date;
  end;

end;

end.
