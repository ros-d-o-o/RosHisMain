unit DialogStatSobe;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, StdCtrls, Mask, DBCtrls, wwdbedit, Wwdotdot, Wwdbcomb, Wwdatsrc, 
  Buttons, ExtCtrls, ComCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxDBLookupComboBox, cxDropDownEdit, cxButtonEdit, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, Vcl.Menus, cxButtons,
  Generics.Collections, Generics.Defaults, System.Math, DateUtils;

type
  TStatusiSobe = class // Prijavnina, taksa,...
    AI: Integer;
    Status: Integer;
    DatumOd : TDateTime;
    DatumDo : TDateTime;
    BazaDatumOd : TDateTime;
    BazaDatumDo : TDateTime;
    JeIzbrisan: Boolean;
  end;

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
    sqlSobaOSEBA_ID: TFloatField;
    pnlNeuporabnaTbl: TPanel;
    sqlProstoriStanje: TFDQuery;
    dsProstorStanje: TDataSource;
    sqlProstoriStanjeNextAi: TFDQuery;
    Panel2: TPanel;
    grdProstoriStanje: TcxGrid;
    grdProstoriStanje_tv: TcxGridDBTableView;
    grdProstoriStanje_lv: TcxGridLevel;
    btStanAdd: TcxButton;
    Label9: TLabel;
    btDelete: TcxButton;
    sqlProstoriStanjePROSTOR_STANJE_AI: TFloatField;
    sqlProstoriStanjeOBRAT_ID: TFloatField;
    sqlProstoriStanjeVRSTA_PROSTORA: TFloatField;
    sqlProstoriStanjePROSTOR_ID: TFloatField;
    sqlProstoriStanjeSTATUS: TFloatField;
    sqlProstoriStanjeDATUM_OD: TDateTimeField;
    sqlProstoriStanjeDATUM_DO: TDateTimeField;
    sqlProstoriStanjeRAZLOG: TStringField;
    sqlProstoriStanjeOSEBA_ID: TFloatField;
    sqlProstoriStanjeOSEBA_NAZIV: TStringField;
    grdProstoriStanje_tvPROSTOR_STANJE_AI: TcxGridDBColumn;
    grdProstoriStanje_tvOBRAT_ID: TcxGridDBColumn;
    grdProstoriStanje_tvVRSTA_PROSTORA: TcxGridDBColumn;
    grdProstoriStanje_tvPROSTOR_ID: TcxGridDBColumn;
    grdProstoriStanje_tvSTATUS: TcxGridDBColumn;
    grdProstoriStanje_tvDATUM_OD: TcxGridDBColumn;
    grdProstoriStanje_tvDATUM_DO: TcxGridDBColumn;
    grdProstoriStanje_tvRAZLOG: TcxGridDBColumn;
    grdProstoriStanje_tvOSEBA_ID: TcxGridDBColumn;
    grdProstoriStanje_tvOSEBA_NAZIV: TcxGridDBColumn;
    procedure sqlSobaCalcFields(DataSet: TDataSet);
    procedure cmbStatusExit(Sender: TObject);
    procedure cmbStatusEnter(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnNeuporabnaClick(Sender: TObject);
    procedure sqlProstoriStanjeBeforePost(DataSet: TDataSet);
    procedure btStanAddClick(Sender: TObject);
    procedure sqlProstoriStanjeAfterPost(DataSet: TDataSet);
    procedure grdProstoriStanje_tvFocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure grdProstoriStanjeExit(Sender: TObject);
    procedure btDeleteClick(Sender: TObject);
    procedure sqlProstoriStanjeDATUM_ODChange(Sender: TField);
  private
    { Private declarations }
    PrviStatus,OldStatus : Integer;
    PrviDatum,Do_Datum : TDateTime;
    Neuporab_1,Neuporab_2 : integer;
    Datum_od_1, Datum_do_1, Datum_od_2, Datum_do_2 : TDateTime;
    TStatusiSobeList:  TObjectList<TStatusiSobe>;

    function JeSobaNeuporabnaNaDan(pDan: TDateTime): Boolean;  overload;
    function JeSobaNeuporabnaNaDan(pDan: TDateTime; var pOdDatuma, pDoDatuma: TDateTime; var pOpomba: string): Boolean; overload;
  public
    { Public declarations }
    function ObdelajStatusSobe(Obrat,Soba : integer) : boolean;
    procedure OcistiVseSobe(Obrat : integer);
  end;

var
  dlgStatSobe: TdlgStatSobe;
  doPost: Boolean;

implementation

uses
  UnitListeREC, DataSQL, AppGlob, DataProstori, Global_params, UnitPrevod,
  DataCheckPTT, DataKronologija, FormStylesRcp;

{$R *.DFM}

function TdlgStatSobe.ObdelajStatusSobe(Obrat,Soba : integer) : boolean;
var
  Year, Month, Day : word;
  Refresh_Status, InBaza, InNovi: boolean;
  opomba: string;
  i: Integer;
  MinD, MaxD, Dt, Dt1, Dt2: TDateTime;


//  function PostaviKljucnoPolje(Obrat, Tip, Soba : LongInt; Datum : TDateTime) : Double;
//  var
//    Divid,I : integer;
//  begin
//    if TP_TRI_Invert_prm then begin
//
//      if Obrat > 99 then begin
//        Divid := 1;
//        for I := 2 to DigitInvert_prm do
//          Divid := Divid * 10;
//
//        Obrat := Obrat div Divid;
//
//        Obrat := Obrat mod ModInvert_prm;
//      end;
//
//
//      if Soba < 0 then
//        Soba := ABS(Soba) + 10000;
//
//      if Datum > dmProstori.MejniDatum then
//        Datum := Int(Datum) - Int(dmProstori.MejniDatum)
//      else
//        Datum := 0;
//
//      Result := (Obrat * 1000000000000.0) +
//                (Tip   * 1000000000.0   ) +
//                (Soba  * 10000.0        ) +
//                 Datum;
//
//
//
//    end
//    else begin
//      if (Recepcija_prm='BLED_GHT') AND NoviTP_prm then begin
//        if Obrat < 200000 then
//          Obrat := ((Obrat div 1000)*10) + (Obrat mod 10)
//        else
//          Obrat := Obrat div 100;
//      end
//      else if Obrat > 99 then begin
//        Divid := 1;
//        for I := 2 to DigitInvert_prm do
//          Divid := Divid * 10;
//
//        Obrat := Obrat div Divid;
//
//        Obrat := Obrat mod ModInvert_prm;
//      end;
//
//
//      if Soba < 0 then
//        Soba := ABS(Soba) + 10000;
//
//      if Datum > dmProstori.MejniDatum then
//        Datum := Int(Datum) - Int(dmProstori.MejniDatum)
//      else
//        Datum := 0;
//
//      Result := (Obrat * 100000000000.0) +
//                (Tip   * 1000000000.0  ) +
//                (Soba  * 10000.0       ) +
//                 Datum;
//    end;
//  end;
//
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
            sqlInvr_insert.ParamByName('KLJUCNO_POLJE').AsExtended := KljucPolje;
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

  procedure PosredujStatusFacility;
  var
    D1,D2 : TDateTime;
  begin
    if (Neuporab_1 = Neuporab_2) AND
       (Datum_od_1 = Datum_od_2) AND
       (Datum_do_1 = Datum_do_2) then
      Exit;

    if (Neuporab_1 <> 3) AND (Neuporab_2 = 3) then begin
      {brisi:  uporabna --> neuporabna}
      dmCheckPTT.ZapisiStatusSobeFacility(3, sqlSobaOBRAT_ID.AsInteger,sqlSobaPROSTOR_ID.AsInteger, Datum_od_2,Datum_do_2, sqlSobaOPOMBA.AsString);
    end
    else if (Neuporab_1 = 3) AND (Neuporab_2 <> 3) then begin
      {zapisi:  neuporabna --> uporabna}
      dmCheckPTT.ZapisiStatusSobeFacility(0, sqlSobaOBRAT_ID.AsInteger,sqlSobaPROSTOR_ID.AsInteger, Datum_od_1,Datum_do_1, sqlSobaOPOMBA.AsString);

    end
    else if (Neuporab_1 = 3) AND (Neuporab_2 = 3) then begin

      dmCheckPTT.ZapisiStatusSobeFacility(3, sqlSobaOBRAT_ID.AsInteger,sqlSobaPROSTOR_ID.AsInteger, Datum_od_2,Datum_do_2, sqlSobaOPOMBA.AsString);

    end;
  end;

  procedure PosredujStatus;
  begin
    if (PrviStatus <> sqlSobaSTATUS_PROSTOR.AsInteger) AND
       (sqlSobaSTATUS_PROSTOR.AsInteger in [0,2,3,4]) then
      dmCheckPTT.PostaviStatusSobe(sqlSobaPROSTOR_ID.AsInteger,sqlSobaOBRAT_ID.AsInteger, sqlSobaSTATUS_PROSTOR.AsInteger);


    if Facility then
      PosredujStatusFacility;

  end;

  procedure Postavi_cmbStatus;
  begin
    cmbStatus.Items.Clear;
    cmbStatus.Items.Add('Zasedena - očiščena' + #9 +'1');
    cmbStatus.Items.Add('Zasedena - neočiščena' + #9 +'2');
  end;

  function JeOk : boolean;
  begin
    Result := true;
    if Facility AND (PrviStatus <> sqlSobaSTATUS_PROSTOR.AsInteger) AND
                    (PrviStatus <> 3) AND
                    (sqlSobaSTATUS_PROSTOR.AsInteger in [0,2,4]) then
      Result := MessageDlg(PrevedenTekst('Ta status primarno spreminja sistem Facility, spremenim kljub temu ?'),mtWarning,[mbYes,mbNo],0)=mrYes

    else if ShowNeMoti_prm AND (PrviStatus <> sqlSobaSTATUS_PROSTOR.AsInteger) AND
                    (PrviStatus <> 3) AND
                    (sqlSobaSTATUS_PROSTOR.AsInteger in [0,2,4]) then
      Result := MessageDlg(PrevedenTekst('Ta status primarno spreminja sistem roomkeeping, spremenim kljub temu ?'),mtWarning,[mbYes,mbNo],0)=mrYes;



  end;

  procedure ZapisiKronologijo;
  var
    tekst : string;

    function Status_str(S : integer) : string;
    begin
      case S of
        0 : result := Prosta_Stat_str;
        1 : result := Zased_Stat_str;
        2 : result := Neocis_Stat_str;
        3 : result := Neupor_Stat_str;
      end;
    end;

  begin
    tekst := '';
    if ((Neuporab_1 <> 3) AND (Neuporab_2 = 3)) OR
       ((Neuporab_2 = 3) AND ((Datum_od_1 <> Datum_od_2) OR (Datum_do_1 <> Datum_do_2))) then begin
      tekst := 'postavite v neuporabna' +
                       ' - ' + DateToStr(sqlSobaDAT_NEUPORAB_OD.AsDateTime)+
                       ' - ' + DateToStr(sqlSobaDAT_NEUPORAB_DO.AsDateTime)
    end
    else if (Neuporab_1 = 3) AND (Neuporab_2 <> 3) then
      tekst := 'sprostitev iz neuporabne'
    else if PrviStatus <> sqlSobaSTATUS_PROSTOR.AsInteger then
      tekst := Status_str(PrviStatus) + ' --> ' + Status_str(sqlSobaSTATUS_PROSTOR.AsInteger);


    if tekst<>'' then
      dmKronologija.VpisiKronologijo(sqlSobaOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                         'SPREMEMBA STATUS SOBE' +
                         ' - Soba:' + IntToStr(sqlSobaPROSTOR_ID.AsInteger)+
                         ' - '+tekst);
  end;

  procedure KontolaStatusSobe;
  begin
    Refresh_Status := false;

    dmSQL.Query('select S.OBRAT_ID, S.PROSTOR_ID, S.STATUS_PROSTOR, S.STATUS_Z, P.PROSTOR_ID as P_ID_PRIJ, KP.PRIJAVA_ID '+
                 ' from PROSTOR S '+
                      ' left outer join PREMESTITEV P on P.OBRAT_ID = S.OBRAT_ID '+
                                              ' and P.PROSTOR_ID = S.PROSTOR_ID '+
                                              ' and P.PRIJAVLJEN=''D'''+
                                              ' and P.VRSTA_STORITVE=3 '+
                                              ' and P.STATUS=''A'''+
                      ' left outer join KARTPRIJ KP on KP.OBRAT_ID = s.OBRAT_ID '+
                                                 ' and KP.PROSTOR_ID = s.PROSTOR_ID '+
                                                 ' and KP.TIP_KART <> (''X'') '+
                ' where S.OBRAT_ID = '+IntToStr(Obrat) +
                  ' and S.PROSTOR_ID = '+IntToStr(Soba), 'dbRecepc');
    if not dmSQL.Prazno then begin
      if (dmSQL.SQL.FieldByName('STATUS_PROSTOR').AsInteger = 1) and
         (dmSQL.SQL.FieldByName('P_ID_PRIJ').AsInteger = 0) and
         (dmSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger = 0) then begin

        dmsql.exec('update PROSTOR set STATUS_PROSTOR='+IntToStr(StatusSobeOdjava_prm)+
                                    ', STATUS_Z='+IntToStr(StatusSobeOdjava_prm)+
                   ' where OBRAT_ID = '+IntToStr(Obrat) +
                     ' and PROSTOR_ID = '+IntToStr(Soba), 'dbRecepc');

        MessageDlg(PrevedenTekst('Zaradi neskladja statusa sobe se je status posodobil!'),mtWarning,[mbOk],0);
        Refresh_Status := true;
      end
      else if (dmSQL.SQL.FieldByName('STATUS_PROSTOR').AsInteger <> 1) and
              (dmSQL.SQL.FieldByName('P_ID_PRIJ').AsInteger = dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger) and
              (dmSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger <> 0) then begin

        dmsql.exec('update PROSTOR set STATUS_PROSTOR='+IntToStr(1)+
                                    ', STATUS_Z='+IntToStr(1)+
                   ' where OBRAT_ID = '+IntToStr(Obrat) +
                     ' and PROSTOR_ID = '+IntToStr(Soba), 'dbRecepc');

        MessageDlg(PrevedenTekst('Zaradi neskladja statusa sobe se je status posodobil!'),mtWarning,[mbOk],0);
        Refresh_Status := true;
      end;
    end;
  end;

begin
  Result := false;

  try

    KontolaStatusSobe;

    sqlSoba.Close;
    sqlSoba.ParamByName('Obr').asinteger:=Obrat;
    sqlSoba.ParamByName('Soba').asinteger:=Soba;
    sqlSoba.Open;
    sqlSoba.Edit;

    if Vnos_stanja_sob_prm then
    begin


    end else
    begin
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
    if Result AND JeOk then
    begin
      if Vnos_stanja_sob_prm then
      begin

        if (sqlProstoriStanje.State in dsEditModes) then sqlProstoriStanje.Post;

        sqlProstoriStanje.ApplyUpdates(-1);
        sqlProstoriStanje.CommitUpdates;

        // Popravek invertov
        for i := 0 to TStatusiSobeList.Count - 1 do
        begin
          // Sproščanje kapacitet (dodajanje v inverte) - Izbrisani
          if (TStatusiSobeList[i].JeIzbrisan = True) and
             (TStatusiSobeList[i].BazaDatumDo > 0) and
             (TStatusiSobeList[i].BazaDatumOd > 0)  then
          begin
            InsertInvertov(sqlSobaOBRAT_ID.AsInteger,
                           sqlSobaTIP_PROSTOR_ID.AsInteger,
                           sqlSobaPROSTOR_ID.AsInteger,
                           KapacitetaTipa(sqlSobaTIP_PROSTOR_ID.AsInteger),
                           TStatusiSobeList[i].BazaDatumOd,
                           TStatusiSobeList[i].BazaDatumDo);

            UpdateInvertov_tip(sqlSobaOBRAT_ID.AsInteger,
                               sqlSobaTIP_PROSTOR_ID.AsInteger,
                               0,
                               1,
                               TStatusiSobeList[i].BazaDatumOd,
                               TStatusiSobeList[i].BazaDatumDo);
            if Facility then
            begin
              {zapisi:  neuporabna --> uporabna}
              dmCheckPTT.ZapisiStatusSobeFacility(0,
                                                  sqlSobaOBRAT_ID.AsInteger,
                                                  sqlSobaPROSTOR_ID.AsInteger,
                                                  TStatusiSobeList[i].BazaDatumOd,
                                                  TStatusiSobeList[i].BazaDatumDo,
                                                  sqlSobaOPOMBA.AsString);
            end;
          end else
          // brisanje kapacitet  (brisanje invertov) - Na novo dodane neuporabne sobe
          if (TStatusiSobeList[i].BazaDatumOd = 0) and
             (TStatusiSobeList[i].BazaDatumDo = 0) and
             (TStatusiSobeList[i].DatumOd >= Date) and
             (TStatusiSobeList[i].DatumDo >= Date) and
             (TStatusiSobeList[i].JeIzbrisan = False) then
          begin
            DeleteInvertov(sqlSobaOBRAT_ID.AsInteger,
                           sqlSobaTIP_PROSTOR_ID.AsInteger,
                           sqlSobaPROSTOR_ID.AsInteger,
                           TStatusiSobeList[i].DatumOd,
                           TStatusiSobeList[i].DatumDo);
            UpdateInvertov_tip(sqlSobaOBRAT_ID.AsInteger,
                               sqlSobaTIP_PROSTOR_ID.AsInteger,
                               0,
                               -1,
                               TStatusiSobeList[i].DatumOd,
                               TStatusiSobeList[i].DatumDo);
            if Facility then
            begin
               {brisi:  uporabna --> neuporabna}
              dmCheckPTT.ZapisiStatusSobeFacility(3,
                                                  sqlSobaOBRAT_ID.AsInteger,
                                                  sqlSobaPROSTOR_ID.AsInteger,
                                                  TStatusiSobeList[i].BazaDatumOd,
                                                  TStatusiSobeList[i].BazaDatumDo,
                                                  sqlSobaOPOMBA.AsString);
            end;
          end else
          // Korekcija kapacitet - glede na spremenjen datum neuporanosti je treba dodajati ali brisati kapacitete
          if (TStatusiSobeList[i].BazaDatumOd > 0) and
             (TStatusiSobeList[i].BazaDatumDo > 0) and
             (TStatusiSobeList[i].DatumOd > 0) and
             (TStatusiSobeList[i].DatumDo > 0) and
             ((TStatusiSobeList[i].BazaDatumOd <> TStatusiSobeList[i].DatumOd) or (TStatusiSobeList[i].BazaDatumDo <> TStatusiSobeList[i].DatumDo)) then  // Je neka sprememba na datumih
          begin
            MinD := Min(TStatusiSobeList[i].BazaDatumOd, TStatusiSobeList[i].DatumOd);
            MaxD := Max(IncDay(TStatusiSobeList[i].BazaDatumDo, -1), IncDay(TStatusiSobeList[i].DatumDo, -1));

            dt := MinD;
            while dt <= MaxD do
            begin
              InBaza := (dt >= TStatusiSobeList[i].BazaDatumOd) and (dt <= IncDay(TStatusiSobeList[i].BazaDatumDo, -1));
              InNovi := (dt >= TStatusiSobeList[i].DatumOd) and (dt <= IncDay(TStatusiSobeList[i].DatumDo, -1));

              if InBaza and InNovi then
              begin
                // Ne naredimo nič, ker za ta dan ni spremembe - tukaj so inveri že pobrisani
              end
              else
              if InBaza then
              begin
                // Naja se v bazi in ni v novem -> dodaj nazaj inverte
                InsertInvertov(sqlSobaOBRAT_ID.AsInteger,
                               sqlSobaTIP_PROSTOR_ID.AsInteger,
                               sqlSobaPROSTOR_ID.AsInteger,
                               KapacitetaTipa(sqlSobaTIP_PROSTOR_ID.AsInteger),
                               dt,
                               IncDay(dt));

                UpdateInvertov_tip(sqlSobaOBRAT_ID.AsInteger,
                                   sqlSobaTIP_PROSTOR_ID.AsInteger,
                                   0,
                                   1,
                                   dt,
                                   IncDay(dt));
              end
              else if InNovi then
              begin
                // Nahja se v novem in ni v bazi -> briši inverte - na novo neuporabno
                DeleteInvertov(sqlSobaOBRAT_ID.AsInteger,
                               sqlSobaTIP_PROSTOR_ID.AsInteger,
                               sqlSobaPROSTOR_ID.AsInteger,
                               dt,
                               IncDay(dt));
                UpdateInvertov_tip(sqlSobaOBRAT_ID.AsInteger,
                                   sqlSobaTIP_PROSTOR_ID.AsInteger,
                                   0,
                                   -1,
                                   dt,
                                   IncDay(dt));
              end;

              dt := IncDay(dt);
            end;

            if Facility then
            begin
               {zapisi RESET:  neuporabna --> uporabna}
              dmCheckPTT.ZapisiStatusSobeFacility(0,
                                                  sqlSobaOBRAT_ID.AsInteger,
                                                  sqlSobaPROSTOR_ID.AsInteger,
                                                  MinD,
                                                  MaxD,
                                                  sqlSobaOPOMBA.AsString);
              {brisi:  uporabna --> neuporabna}
              dmCheckPTT.ZapisiStatusSobeFacility(3,
                                                  sqlSobaOBRAT_ID.AsInteger,
                                                  sqlSobaPROSTOR_ID.AsInteger,
                                                  TStatusiSobeList[i].DatumOd,
                                                  TStatusiSobeList[i].DatumDo,
                                                  sqlSobaOPOMBA.AsString);
            end;
          end else
          begin

          end;
        end;

        // Ali je eden izmd zapisov neuporabnost nastavljen na današnji dan
        if JeSobaNeuporabnaNaDan(Date, Datum_od_1, Datum_do_1, opomba) then
        begin
          if (sqlSobaSTATUS_PROSTOR.AsInteger <> 1) then  // Če je zasedena ignorirajmo vnos
          begin
            sqlSoba['STATUS_PROSTOR'] := 3;
            sqlSoba['STATUS_N'] := 3;
            sqlSoba['OSEBA_ID'] := AppGlob.Uporabnik;
            sqlSoba['DAT_NEUPORAB_OD'] := Datum_od_1;
            sqlSoba['DAT_NEUPORAB_DO'] := Datum_do_1;
            sqlSoba['OPOMBA'] := opomba;
          end;
        end else
        begin
          if (sqlSobaSTATUS_PROSTOR.AsInteger = 3) AND
             (sqlSobaDAT_NEUPORAB_DO.AsDateTime <= Date) then begin
            sqlSobaSTATUS_PROSTOR.AsInteger := StatusSobeOdjava_prm;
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

          Neuporab_2 := 0;
          Datum_od_2 := Date;
          Datum_do_2 := Date;

          sqlSoba['STATUS_N'] := null;
          sqlSoba['OSEBA_ID'] := null;
          sqlSoba['DAT_NEUPORAB_OD'] := null;
          sqlSoba['DAT_NEUPORAB_DO'] := null;
          sqlSoba['OPOMBA'] := null;

          if sqlSobaSTATUS_PROSTOR.AsInteger=3 then begin
            sqlSobaSTATUS_PROSTOR.AsInteger := StatusSobeOdjava_prm;
            sqlSobaSTATUS_Z.AsInteger := sqlSobaSTATUS_PROSTOR.AsInteger;
          end;

        end;
      end else
      begin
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
          sqlSoba['OSEBA_ID'] := AppGlob.Uporabnik;

        end
        else begin
          Neuporab_2 := 0;
          Datum_od_2 := Date;
          Datum_do_2 := Date;

          sqlSoba['STATUS_N'] := null;
          sqlSoba['OSEBA_ID'] := null;
          sqlSoba['DAT_NEUPORAB_OD'] := null;
          sqlSoba['DAT_NEUPORAB_DO'] := null;
          sqlSoba['OPOMBA'] := null;

          if sqlSobaSTATUS_PROSTOR.AsInteger=3 then begin
            sqlSobaSTATUS_PROSTOR.AsInteger := StatusSobeOdjava_prm;
            sqlSobaSTATUS_Z.AsInteger := sqlSobaSTATUS_PROSTOR.AsInteger;
          end;
        end;
      end;

      sqlSoba.Post;

      ZapisiKronologijo;

      if Vnos_stanja_sob_prm = False then
      begin
        if sqlSobaVRSTA_PROSTORA.AsInteger = 0 then begin
          KontrolaStatusa;
          PosredujStatus;
        end;
      end;
    end
    else
      sqlSoba.Cancel;
  except

  end;


  sqlSoba.Close;

  if Refresh_Status then
    Result := true;

end;

procedure TdlgStatSobe.sqlProstoriStanjeAfterPost(DataSet: TDataSet);
var
  jeNeup, fnd: Boolean;
  i: Integer;
  ss: TStatusiSobe;
begin
  // Shrani lokalno
  fnd := False;
  for i := 0 to TStatusiSobeList.Count - 1 do
  begin
    if TStatusiSobeList[i].AI = sqlProstoriStanjePROSTOR_STANJE_AI.AsInteger then
    begin
      fnd := True;
      TStatusiSobeList[i].DatumOd := sqlProstoriStanjeDATUM_OD.AsDateTime;
      TStatusiSobeList[i].DatumDo := sqlProstoriStanjeDATUM_DO.AsDateTime;
    end;
  end;
  // Ni ga našel lokalno kar pomeni, da še ni v bazi
  if fnd = False then
  begin
    ss := TStatusiSobe.Create;
    ss.AI := sqlProstoriStanje.FieldByName('PROSTOR_STANJE_AI').AsInteger;
    ss.Status := 3;
    ss.BazaDatumOd := 0;
    ss.BazaDatumDo := 0;
    ss.DatumOd := sqlProstoriStanje.FieldByName('DATUM_OD').AsDateTime;
    ss.DatumDo := sqlProstoriStanje.FieldByName('DATUM_DO').AsDateTime;
    ss.JeIzbrisan := False;
    TStatusiSobeList.Add(ss);
  end;

  jeNeup := False;
  jeNeup := JeSobaNeuporabnaNaDan(Date);

//  sqlProstoriStanje.First;
//  while not sqlProstoriStanje.Eof do
//  begin
//    if (sqlProstoriStanjeDATUM_OD.AsDateTime <= Date) and (sqlProstoriStanjeDATUM_DO.AsDateTime >= Date) then
//    begin
//      jeNeup := True;
//      Break;
//    end;
//    sqlProstoriStanje.Next;
//  end;

  if jeNeup = False then sqlSobaSTATUS_PROSTOR.AsInteger := PrviStatus; // StatusSobeOdjava_prm;


end;

procedure TdlgStatSobe.sqlProstoriStanjeBeforePost(DataSet: TDataSet);
var
  i: Integer;
  Napaka, M_Z, Prosto_L: Integer;
  isOK: Boolean;

  MinD, MaxD, dt: TDateTime;
  InBaza, InNovi: Boolean;
begin
  // Kontrole
  if (sqlSobaSTATUS_PROSTOR.AsInteger = 1) and ((sqlProstoriStanjeDATUM_OD.AsDateTime <= Date) and (sqlProstoriStanjeDATUM_DO.AsDateTime >= Date)) then
  begin
    ShowMessage('Za zasedeno sobo ne morete nastaviti neuporabnost!');
    Abort;
  end;
  if (sqlProstoriStanjeDATUM_OD.AsDateTime < Date) or (sqlProstoriStanjeDATUM_DO.AsDateTime < Date) then
  begin
    ShowMessage('Začetni in končni datum mora biti v prihodnost!');
    Abort;
  end;
  if (sqlProstoriStanjeDATUM_OD.AsDateTime = sqlProstoriStanjeDATUM_DO.AsDateTime) then
  begin
    ShowMessage('Med začetnim in končnim datumom mora biti vsaj en dan razlike!');
    Abort;
  end;
  if (sqlProstoriStanjeDATUM_OD.AsDateTime > sqlProstoriStanjeDATUM_DO.AsDateTime) then
  begin
    ShowMessage('Začetni datum mora biti manjši od končnega!');
    Abort;
  end;

  // Naredimo kontrolo, če nima prostorov že vnešeno neuporabnost za to obdobje
  for i := 0 to TStatusiSobeList.Count - 1 do
  begin
    if (((sqlProstoriStanjePROSTOR_STANJE_AI.AsInteger > 0) and (TStatusiSobeList[i].AI <> sqlProstoriStanjePROSTOR_STANJE_AI.AsInteger)) or (sqlProstoriStanjePROSTOR_STANJE_AI.AsInteger = 0)) and
       (TStatusiSobeList[i].JeIzbrisan = False) and
       (TStatusiSobeList[i].DatumOd <= sqlProstoriStanjeDATUM_DO.AsDateTime) and
       (TStatusiSobeList[i].DatumDo >= sqlProstoriStanjeDATUM_OD.AsDateTime)  then
    begin
      ShowMessage('Vnešen datumski obseg neuporabnosti sobe se prekriva z enim od obstoječih vnosov!');
      Abort;
    end;
  end;

//  ss := TStatusiSobe.Create;
//      ss.AI := sqlProstoriStanje.FieldByName('PROSTOR_STANJE_AI').AsInteger;
//      ss.Status := 3;
//      ss.BazaDatumOd := sqlProstoriStanje.FieldByName('DATUM_OD').AsDateTime;
//      ss.BazaDatumDo := sqlProstoriStanje.FieldByName('DATUM_DO').AsDateTime;
//      ss.DatumOd := ss.BazaDatumOd;
//      ss.DatumDo := ss.BazaDatumDo;
//      TStatusiSobeList.Add(ss);
//      sqlProstoriStanje.Next;

  // TODO: preveri če se spoaj vnese parameter datum od do obratno!!!
  // TODO: to ni ok, ker ne preverja teh, ki še niso zapusani v bazo
//  if sqlProstoriStanje.State in [dsInsert] then
//  begin
//    dmsql.Query('SELECT DISTINCT PROSTOR_ID FROM PROSTOR_STANJE WHERE OBRAT_ID = '+ sqlSobaOBRAT_ID.AsString +
//                                                              ' AND PROSTOR_ID = '+ sqlSobaPROSTOR_ID.AsString +
//                                                              ' AND DATUM_OD <= ' + FormatSQLDate(sqlProstoriStanjeDATUM_OD.AsDateTime) + ' AND DATUM_DO >= ' + FormatSQLDate(sqlProstoriStanjeDATUM_DO.AsDateTime), 'dbRecepc');
//  end
//  else if sqlProstoriStanje.State in [dsEdit] then
//  begin
//    dmsql.Query('SELECT DISTINCT PROSTOR_ID FROM PROSTOR_STANJE WHERE OBRAT_ID = '+ sqlSobaOBRAT_ID.AsString +
//                                                              ' AND PROSTOR_ID = '+ sqlSobaPROSTOR_ID.AsString +
//                                                              ' AND DATUM_OD <= ' + FormatSQLDate(sqlProstoriStanjeDATUM_OD.AsDateTime) + ' AND DATUM_DO >= ' + FormatSQLDate(sqlProstoriStanjeDATUM_DO.AsDateTime) +
//                                                              ' AND PROSTOR_STANJE_AI <> ' + sqlProstoriStanjePROSTOR_STANJE_AI.AsString, 'dbRecepc');
//  end;



  // Kontrola če za to obdobje soba že ni blokirana
  if sqlProstoriStanje.State in [dsInsert, dsEdit] then
  begin
    dmsql.Query('SELECT DISTINCT PROSTOR_ID FROM BLOKIRANE_SOBE WHERE OBRAT_ID = ' + sqlSobaOBRAT_ID.AsString +
                                                              ' AND TIP_PROSTOR_ID = ' + sqlSobaTIP_PROSTOR_ID.AsString +
                                                              ' AND PROSTOR_ID = ' + sqlSobaPROSTOR_ID.AsString +
                                                              ' AND VRSTA_PROSTORA = ' + sqlSobaVRSTA_PROSTORA.AsString +
                                                              ' AND DATUM_ZAC <= ' + FormatSQLDate(sqlProstoriStanjeDATUM_DO.AsDateTime) + ' AND DATUM_KON >= ' + FormatSQLDate(sqlProstoriStanjeDATUM_OD.AsDateTime), 'dbRecepc');
    if not dmsql.Prazno then
    begin
      ShowMessage('Prostor št. ' + sqlSobaPROSTOR_ID.AsString + ' je že označen kot BLOKIRAN zato označevanje kot NEUPORABNO ni možno!');
      Abort;
    end;
  end;

  // Kontrola invertov. Izvede kontrolo zasedenost, zakupov,...
  M_Z := $FF;
  // Če dodajam novi datumski obseg lahko preverjam za celotno vneseno obdobje
  // drugače pa samo za vsak dan posebej če se ne prekriva z že vnesenim v bazo
  if sqlProstoriStanje.State in [dsInsert] then
  begin
    isOK := Invert_Prosto(sqlSobaOBRAT_ID.AsInteger,
                           sqlSobaVRSTA_PROSTORA.AsInteger,
                           sqlSobaTIP_PROSTOR_ID.AsInteger,
                           sqlSobaPROSTOR_ID.AsInteger,
                           0,
                           sqlProstoriStanjeDATUM_OD.AsDateTime,
                           sqlProstoriStanjeDATUM_DO.AsDateTime,
                           0, { operacija zasedanja }
                           1, { koliko oseb }
                           M_Z,
                           Napaka, Prosto_L,
                           False { ne dovolimo prebukiranja } );
  end else
  if sqlProstoriStanje.State in [dsEdit] then
  begin
    isOK := True;
    for i := 0 to TStatusiSobeList.Count - 1 do
    begin
      if (sqlProstoriStanjePROSTOR_STANJE_AI.AsInteger = sqlProstoriStanjePROSTOR_STANJE_AI.AsInteger) then
      begin
        MinD := Min(TStatusiSobeList[i].BazaDatumOd, sqlProstoriStanjeDATUM_OD.AsDateTime);
        MaxD := Max(IncDay(TStatusiSobeList[i].BazaDatumDo, -1), IncDay(sqlProstoriStanjeDATUM_DO.AsDateTime, -1));

        dt := MinD;
        while dt <= MaxD do
        begin
          InBaza := (dt >= TStatusiSobeList[i].BazaDatumOd) and (dt <= IncDay(TStatusiSobeList[i].BazaDatumDo, -1));
          InNovi := (dt >= sqlProstoriStanjeDATUM_OD.AsDateTime) and (dt <= IncDay(sqlProstoriStanjeDATUM_DO.AsDateTime, -1));

          if InBaza and InNovi then
          begin
            // Ne naredimo nič, ker za ta dan ni spremembe - tukaj so inveri že pobrisani
          end
          else
          if InBaza then
          begin
            // Če je že v bazi ne kntroliraj, ker so že pobrisani. Kontrola bi dodala manjajoči invert
          end
          else if InNovi then
          begin
            isOK := Invert_Prosto(sqlSobaOBRAT_ID.AsInteger,
                           sqlSobaVRSTA_PROSTORA.AsInteger,
                           sqlSobaTIP_PROSTOR_ID.AsInteger,
                           sqlSobaPROSTOR_ID.AsInteger,
                           0,
                           dt,
                           IncDay(dt),
                           0, { operacija zasedanja }
                           1, { koliko oseb }
                           M_Z,
                           Napaka, Prosto_L,
                           False { ne dovolimo prebukiranja } );
          end;
          if isOK = False then Break;

          dt := IncDay(dt);
        end;
        Break;
      end;
    end;
  end;

//  if not Invert_Prosto(sqlSobaOBRAT_ID.AsInteger,
//                       sqlSobaVRSTA_PROSTORA.AsInteger,
//                       sqlSobaTIP_PROSTOR_ID.AsInteger,
//                       sqlSobaPROSTOR_ID.AsInteger,
//                       0,
//                       sqlProstoriStanjeDATUM_OD.AsDateTime,
//                       sqlProstoriStanjeDATUM_DO.AsDateTime,
//                       0, { operacija zasedanja }
//                       1, { koliko oseb }
//                       M_Z,
//                       Napaka, Prosto_L,
//                       False { ne dovolimo prebukiranja } ) then
  if not isOK then
  begin
    if Napaka > 0 then
    begin
//      ShowMessage('Prostor ' + IntToStr(prostor_id) + ' bo preskočen pri postavitvi stanja na ' + cbStanje.EditText + ', ker je v tem obdobju že zaseden!');
      Abort;
    end;
  end;

  if sqlProstoriStanje.State in [dsInsert] then
  begin
    sqlProstoriStanjeNextAi.Close;
    sqlProstoriStanjeNextAi.Open;
    sqlProstoriStanjePROSTOR_STANJE_AI.AsInteger := sqlProstoriStanjeNextAi.Fields[0].AsInteger;
  end;

  // če je novi datum neuporabnosti med današnjim dnevom nastavi status - kontra kontrola bo v postu
  if (sqlProstoriStanjeDATUM_OD.AsDateTime <= Date) and (sqlProstoriStanjeDATUM_DO.AsDateTime >= Date) then
  begin
    sqlSobaSTATUS_PROSTOR.AsInteger := 3;
    sqlSoba['DAT_NEUPORAB_OD'] := sqlProstoriStanjeDATUM_OD.AsDateTime;
    sqlSoba['DAT_NEUPORAB_DO'] := sqlProstoriStanjeDATUM_DO.AsDateTime ;
  end;

end;

procedure TdlgStatSobe.sqlProstoriStanjeDATUM_ODChange(Sender: TField);
var
  DatumOd, DatumDo: TDateTime;
begin
  if Sender.IsNull then Exit;

  DatumOd := Sender.AsDateTime;

  if not sqlProstoriStanje.FieldByName('DATUM_DO').IsNull then
  begin
    DatumDo := sqlProstoriStanje.FieldByName('DATUM_DO').AsDateTime;

    if DatumDo <= DatumOd then
      sqlProstoriStanje.FieldByName('DATUM_DO').AsDateTime := DatumOd + 1;
  end;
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


  if Vnos_stanja_sob_prm  then
  begin
    if (not JeSobaNeuporabnaNaDan(Date)) and (sqlSobaSTATUS_PROSTOR.AsInteger = 3) then
    begin
      ShowMessage('Status sobe NAUPORABNA nastavite tako, da spodaj vnesete datumski obseg neuporabnosti!');
      sqlSobaSTATUS_PROSTOR.AsInteger := OldStatus;
    end else
    if (JeSobaNeuporabnaNaDan(Date)) and (sqlSobaSTATUS_PROSTOR.AsInteger <> 3) then
    begin
      ShowMessage('Soba je z vnešenim terminom NAUPORABNOSTI označena kot neuporabna! Pobrište termin če želite spremeniti status sobe.');
      sqlSobaSTATUS_PROSTOR.AsInteger := OldStatus;
    end;
  end else
  begin
    if ((OldStatus=3) OR (sqlSobaSTATUS_PROSTOR.AsInteger=3)) AND
       (OldStatus<>sqlSobaSTATUS_PROSTOR.AsInteger) then
    begin
      if btnNeuporabna.Down <> (sqlSobaSTATUS_PROSTOR.AsInteger=3) then begin
        btnNeuporabna.Down := sqlSobaSTATUS_PROSTOR.AsInteger=3;
        btnNeuporabnaClick(Self);
      end;

      if sqlSobaSTATUS_PROSTOR.AsInteger=3 then
        ActiveControl := DBEdit8;
    end;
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

procedure TdlgStatSobe.btStanAddClick(Sender: TObject);
var
  startDate: TDateTime;
  i: Integer;
begin
  startDate := Date;
  if TStatusiSobeList.Count > 0 then
  begin
    for i := 0 to TStatusiSobeList.Count - 1 do
      if (TStatusiSobeList[i].DatumDo > startDate) then startDate := TStatusiSobeList[i].DatumDo;
  end;
  if startDate > Date then startDate := IncDay(startDate);

  doPost := False;
  sqlProstoriStanje.Append;
  sqlProstoriStanjeOBRAT_ID.AsInteger := sqlSobaOBRAT_ID.AsInteger;
  sqlProstoriStanjeVRSTA_PROSTORA.AsInteger := sqlSobaVRSTA_PROSTORA.AsInteger;
  sqlProstoriStanjePROSTOR_ID.AsInteger := sqlSobaPROSTOR_ID.AsInteger;
  sqlProstoriStanjeSTATUS.AsInteger := 3;
  sqlProstoriStanjeDATUM_OD.AsDateTime := startDate;
  sqlProstoriStanjeDATUM_DO.AsDateTime := IncDay(startDate);
  sqlProstoriStanjeOSEBA_ID.AsInteger := AppGlob.Uporabnik;
end;

procedure TdlgStatSobe.cmbStatusEnter(Sender: TObject);
begin
  OldStatus := sqlSobaSTATUS_PROSTOR.AsInteger;
end;

procedure TdlgStatSobe.FormCreate(Sender: TObject);
var
  I : integer;
begin

  if MSSQL then
  begin
    sqlProstoriStanjeNextAi.SQL.Text := 'SELECT NEXT VALUE FOR PROSTOR_STANJE_AI_SEQ';
  end else
  begin
    sqlProstoriStanjeNextAi.SQL.Text := 'SELECT PROSTOR_STANJE_AI_SEQ.NEXTVAL FROM DUAL';
  end;

  if Prevedi_prm then begin
    cmbStatus.Items.Strings[0] := 'Slobodna'+#9+'0';
    cmbStatus.Items.Strings[1] := 'Zauzeta'+#9+'1';
    cmbStatus.Items.Strings[2] := 'Neočiščena'+#9+'2';
    cmbStatus.Items.Strings[3] := 'Neopotrebljiva'+#9+'3';
  end;

  if Recepcija_prm = 'KRKA_ZDR' then
    cmbStatus.Items.Add('Urgentno čiščenje' + #9 +'4');

  if Prosta_StatusSobe_prm then begin
    cmbStatus.Items.Add('' + #9 +'0');

    for I:=cmbStatus.Items.Count-1 downto 1 do
      cmbStatus.Items.Strings[I] := cmbStatus.Items.Strings[I-1];

    cmbStatus.Items.Strings[0] := 'Brezhibna' + #9 +'-1';
  end;

  if Vnos_stanja_sob_prm then
  begin
    Self.Height :=  Self.Height - pnlNeuporabna.Height;
    ScrollBox1.Height :=  ScrollBox1.Height - pnlNeuporabna.Height;
  end else
  begin
    Self.Height :=  Self.Height - pnlNeuporabnaTbl.Height;
    ScrollBox1.Height :=  ScrollBox1.Height - pnlNeuporabnaTbl.Height;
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
    Tekst := 'Potvrdi promjenu statusa svih soba : NEČISTE --> SLOBODNE !'
  else
    Tekst := 'Potrdi spremembo statusa vseh sob : NEOČIŠČENE --> PROSTE !';

  if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then
    dmsql.exec('update PROSTOR set STATUS_PROSTOR=0 where STATUS_PROSTOR=2 '+
                '  and OBRAT_ID='+IntToStr(Obrat), 'dbRecepc');
end;

procedure TdlgStatSobe.FormShow(Sender: TObject);
var ss: TStatusiSobe;
begin
  ScrollBox1.Enabled := Glob_StatusSobe;
  btnNeuporabna.Enabled := Glob_NeuporabnaSoba;
  pnlNeuporabna.Enabled := Glob_NeuporabnaSoba;

  sqlSobaOPIS_LEGE.ReadOnly := not Glob_OpisLegaSobe;
  sqlSobaOPREMA.ReadOnly := not Glob_OpisLegaSobe;


  btnNeuporabna.Visible := not Vnos_stanja_sob_prm;
  pnlNeuporabnaTbl.Visible := Vnos_stanja_sob_prm;

  if Vnos_stanja_sob_prm then
  begin
    pnlNeuporabna.Visible := False;
    doPost := True;
    sqlProstoriStanje.Close;
    sqlProstoriStanje.paramByName('OBRAT_ID').AsInteger := sqlSobaOBRAT_ID.AsInteger;
    sqlProstoriStanje.paramByName('VRSTA_PROSTORA').AsInteger := sqlSobaVRSTA_PROSTORA.AsInteger;
    sqlProstoriStanje.paramByName('PROSTOR_ID').AsInteger := sqlSobaPROSTOR_ID.AsInteger;
    sqlProstoriStanje.paramByName('PRIKAZ_OD_DATUMA').AsDateTime := Date;
    sqlProstoriStanje.paramByName('STATUS').AsInteger := 3;
    sqlProstoriStanje.Open;

    // Napolnimo lokalno listo
    if Assigned(TStatusiSobeList)
        then TStatusiSobeList.Clear
        else TStatusiSobeList:= TObjectList<TStatusiSobe>.Create(false);

    while not sqlProstoriStanje.Eof do
    begin
      ss := TStatusiSobe.Create;
      ss.AI := sqlProstoriStanje.FieldByName('PROSTOR_STANJE_AI').AsInteger;
      ss.Status := 3;
      ss.BazaDatumOd := sqlProstoriStanje.FieldByName('DATUM_OD').AsDateTime;
      ss.BazaDatumDo := sqlProstoriStanje.FieldByName('DATUM_DO').AsDateTime;
      ss.DatumOd := ss.BazaDatumOd;
      ss.DatumDo := ss.BazaDatumDo;
      ss.JeIzbrisan := False;
      TStatusiSobeList.Add(ss);
      sqlProstoriStanje.Next;
    end;
  end;

end;

procedure TdlgStatSobe.grdProstoriStanjeExit(Sender: TObject);
begin
  doPost := True;
  if (sqlProstoriStanje.State in dsEditModes) and doPost then
  begin
    try
      sqlProstoriStanje.Post;
    except
      Abort; // prepreči menjavo vrstice, če je napaka
    end;
  end;
end;

procedure TdlgStatSobe.grdProstoriStanje_tvFocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
begin
  if (sqlProstoriStanje.State in dsEditModes) and doPost then
  begin
    try
      sqlProstoriStanje.Post;
    except
      Abort; // prepreči menjavo vrstice, če je napaka
    end;
  end;
end;

procedure TdlgStatSobe.btDeleteClick(Sender: TObject);
var
  jeNeup: Boolean;
  i: Integer;
begin
  if MessageDlg('Ali ste prepričani, da želite izbrisati izbrani termin neuporabnosti sobe?' ,mtConfirmation,[mbYes,mbNo],0)=mrYes then
  begin
    for i := 0 to TStatusiSobeList.Count - 1 do
    begin
      if TStatusiSobeList[i].AI = sqlProstoriStanjePROSTOR_STANJE_AI.AsInteger then
      begin
        TStatusiSobeList[i].JeIzbrisan := True;
        Break;
      end;
    end;

    sqlProstoriStanje.Delete;

    jeNeup := False;
    jeNeup := JeSobaNeuporabnaNaDan(Date);

    if jeNeup = False then
    begin
      if PrviStatus <> 3
      then sqlSobaSTATUS_PROSTOR.AsInteger := PrviStatus
      else sqlSobaSTATUS_PROSTOR.AsInteger := StatusSobeOdjava_prm;
      sqlSoba['DAT_NEUPORAB_OD'] := null;
      sqlSoba['DAT_NEUPORAB_DO'] := null;
    end;
  end;
end;

function TdlgStatSobe.JeSobaNeuporabnaNaDan(pDan: TDateTime): Boolean;
var
  pOdDatuma, pDoDatuma: TDateTime;
  pOpomba: string;
begin
  Result := JeSobaNeuporabnaNaDan(pDan, pOdDatuma, pDoDatuma, pOpomba);
end;

function TdlgStatSobe.JeSobaNeuporabnaNaDan(pDan: TDateTime; var pOdDatuma, pDoDatuma: TDateTime; var pOpomba: string): Boolean;
var recID: Integer;
begin
  Result := False;

  if sqlProstoriStanje.RecordCount = 0 then Exit;

  try
    pOdDatuma := 0;
    pDoDatuma := 0;
    recID := sqlProstoriStanje.RecNo;
    sqlProstoriStanje.DisableControls;
    sqlProstoriStanje.First;
    while not sqlProstoriStanje.Eof do
    begin
      if (sqlProstoriStanjeDATUM_OD.AsDateTime <= pDan) and (sqlProstoriStanjeDATUM_DO.AsDateTime >= pDan) then
      begin
        pOdDatuma := sqlProstoriStanjeDATUM_OD.AsDateTime;
        pDoDatuma := sqlProstoriStanjeDATUM_DO.AsDateTime;
        Result := True;
        Break;
      end;
      sqlProstoriStanje.Next;
    end;
    sqlProstoriStanje.RecNo := recID;
  finally
    sqlProstoriStanje.EnableControls;
  end;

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
