unit FormProstori_S;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FormEmpty, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.ComCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData,
  cxDBExtLookupComboBox, cxGrid, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxDateRanges,
  dxScrollbarAnnotations, dxSkinsCore, dxSkinOffice2010Blue, dxSkinOffice2010Silver, FireDAC.Stan.StorageBin;

type
  TfrmProstori_S = class(TfrmEmpty)
    pnlGlava: TPanel;
    Label5: TLabel;
    cbObrat: TComboBox;
    sqlProstori: TFDQuery;
    dsProstori: TDataSource;
    sqlProstoriOBRAT_ID: TFloatField;
    sqlProstoriVRSTA_PROSTORA: TFloatField;
    sqlProstoriPROSTOR_ID: TFloatField;
    sqlProstoriOZNAKA: TStringField;
    sqlProstoriTIP_PROSTOR_ID: TFloatField;
    sqlProstoriSTATUS_PROSTOR: TFloatField;
    sqlProstoriRAJON: TStringField;
    sqlProstoriOPIS_LEGE: TStringField;
    sqlProstoriOPREMA: TStringField;
    sqlProstoriTEL: TFloatField;
    sqlProstoriSTATUS_Z: TFloatField;
    sqlProstoriSTATUS_N: TFloatField;
    sqlProstoriDAT_NEUPORAB_OD: TDateTimeField;
    sqlProstoriDAT_NEUPORAB_DO: TDateTimeField;
    grdProstori: TcxGrid;
    grdProstori_tv: TcxGridDBTableView;
    grdProstori_lv: TcxGridLevel;
    grdProstori_tvOBRAT_ID: TcxGridDBColumn;
    grdProstori_tvVRSTA_PROSTORA: TcxGridDBColumn;
    grdProstori_tvPROSTOR_ID: TcxGridDBColumn;
    grdProstori_tvOZNAKA: TcxGridDBColumn;
    grdProstori_tvTIP_PROSTOR_ID: TcxGridDBColumn;
    grdProstori_tvSTATUS_PROSTOR: TcxGridDBColumn;
    grdProstori_tvNADSTROPJE: TcxGridDBColumn;
    grdProstori_tvRAJON: TcxGridDBColumn;
    grdProstori_tvOPIS_LEGE: TcxGridDBColumn;
    grdProstori_tvOPREMA: TcxGridDBColumn;
    grdProstori_tvTEL: TcxGridDBColumn;
    grdProstori_tvSTATUS_Z: TcxGridDBColumn;
    grdProstori_tvSTATUS_N: TcxGridDBColumn;
    grdProstori_tvDAT_NEUPORAB_OD: TcxGridDBColumn;
    grdProstori_tvDAT_NEUPORAB_DO: TcxGridDBColumn;
    dsVP: TDataSource;
    sqlVP: TFDQuery;
    sqlVPVRSTA_PROSTORA: TFloatField;
    sqlVPNAZIV: TStringField;
    Views: TcxGridViewRepository;
    v_VP: TcxGridDBTableView;
    v_VPVRSTA_PROSTORA: TcxGridDBColumn;
    v_VPNAZIV: TcxGridDBColumn;
    sqlTP: TFDQuery;
    dsTP: TDataSource;
    v_TP: TcxGridDBTableView;
    sqlTPVRSTA_PROSTORA: TFloatField;
    sqlTPTIP_PROSTOR_ID: TFloatField;
    sqlTPNAZIV: TStringField;
    v_TPVRSTA_PROSTORA: TcxGridDBColumn;
    v_TPTIP_PROSTOR_ID: TcxGridDBColumn;
    v_TPNAZIV: TcxGridDBColumn;
    sqlProstoriNADSTROPJE: TFloatField;
    sqlProstoriBIVANJE: TFloatField;
    sqlProstoriKAPACITETA: TFloatField;
    sqlProstoriOBRACUN_SOBE: TStringField;
    sqlProstoriOPOMBA: TStringField;
    sqlProstoriPAY_TV: TFloatField;
    sqlProstoriSISTEM: TFloatField;
    sqlProstoriM_ACCESS: TFloatField;
    sqlProstoriVEZANA: TFloatField;
    sqlProstoriOZNAKA_KLJUC: TStringField;
    sqlProstoriIDNO_AJPES: TFloatField;
    sqlProstoriOPOMBA_RK: TStringField;
    sqlProstoriOZNAKA_PLAHTA: TStringField;
    grdProstori_tvOPOMBA: TcxGridDBColumn;
    grdProstori_tvIDNO_AJPES: TcxGridDBColumn;
    grdProstori_tvPAY_TV: TcxGridDBColumn;
    grdProstori_tvBIVANJE: TcxGridDBColumn;
    grdProstori_tvOBRACUN_SOBE: TcxGridDBColumn;
    grdProstori_tvKAPACITETA: TcxGridDBColumn;
    grdProstori_tvSISTEM: TcxGridDBColumn;
    grdProstori_tvM_ACCESS: TcxGridDBColumn;
    grdProstori_tvVEZANA: TcxGridDBColumn;
    grdProstori_tvOZNAKA_KLJUC: TcxGridDBColumn;
    grdProstori_tvOPOMBA_RK: TcxGridDBColumn;
    grdProstori_tvOZNAKA_PLAHTA: TcxGridDBColumn;
    sqlTPVRSTA: TStringField;
    v_TPVRSTA: TcxGridDBColumn;
    sqlInvr_update: TFDQuery;
    sqlUpdate_soba: TFDQuery;
    sqlUpdate_sobaKLJUCNO_POLJE: TFloatField;
    sqlUpdate_sobaOBRAT_ID: TFloatField;
    sqlUpdate_sobaTIP_PROSTOR_ID: TFloatField;
    sqlUpdate_sobaPROSTOR_ID: TFloatField;
    sqlUpdate_sobaDATUM: TDateTimeField;
    sqlUpdate_sobaKAPACITETA: TFloatField;
    sqlUpdate_sobaZASEDENO: TFloatField;
    sqlUpdate_sobaKAPACITETA_L: TFloatField;
    sqlUpdate_sobaZASEDENO_M: TFloatField;
    sqlUpdate_sobaZASEDENO_Z: TFloatField;
    sqlUpdate_sobaREZERVIRANO: TFloatField;
    sqlUpdate_sobaREZERVIRANO_M: TFloatField;
    sqlUpdate_sobaREZERVIRANO_Z: TFloatField;
    sqlUpdate_sobaPOTRJENO: TFloatField;
    sqlUpdate_sobaPOTRJENO_M: TFloatField;
    sqlUpdate_sobaPOTRJENO_Z: TFloatField;
    sqlInvr_insert: TFDQuery;
    btDodaj: TButton;
    btBrisi: TButton;
    sqlWork: TFDQuery;
    memVezana: TFDMemTable;
    dsVezana: TDataSource;
    v_Vezana: TcxGridDBTableView;
    v_VezanamemVezanaID: TcxGridDBColumn;
    v_VezanamemVezanaNaziv: TcxGridDBColumn;
    procedure cbObratChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure sqlProstoriNewRecord(DataSet: TDataSet);
    procedure sqlProstoriBeforeEdit(DataSet: TDataSet);
    procedure sqlProstoriBeforePost(DataSet: TDataSet);
    procedure sqlProstoriAfterPost(DataSet: TDataSet);
    procedure btDodajClick(Sender: TObject);
    procedure btBrisiClick(Sender: TObject);
  private
    { Private declarations }

    KljucPolje : Extended;
    Vrsta_old, Tip_old, Soba_old, Kap_old, Status_old : Integer;

  public
    { Public declarations }
    SamoNastavitev : boolean;
    TekociDatum,KoncniDatum : TDateTime;

    IzbraniObrat : Integer;
    procedure PostaviPregled;
    procedure ObdelajProstori_S;
  end;

var
  frmProstori_S: TfrmProstori_S;

implementation

{$R *.dfm}

uses DataObracun, Global_params, DataProstori, DataSQL, Appglob, DataKronologija;

{----------- inverti ---------------------------------------------}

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

procedure PodajZac_KonDatum;
var
  Year, Month, Day : word;
begin
  with frmProstori_S do begin
    TekociDatum := Date;
    DecodeDate(TekociDatum, Year, Month, Day);

    if SamoNastavitev then
      KoncniDatum := TekociDatum
    else
      KoncniDatum := EncodeDate(Year+1, 1, 1);
  end;
end;

procedure UpdateInvertov_tip(Obrat,Tip,Soba,Kapaciteta : integer);
var
  Kljuc_Od,Kljuc_Do : Extended;
begin
  with frmProstori_S do begin

    Kljuc_Od := PostaviKljucnoPolje(Obrat, Tip, Soba, TekociDatum);
    Kljuc_Do := PostaviKljucnoPolje(Obrat, Tip, Soba, KoncniDatum);
    PodatkiObstajajo(Kljuc_Od,Kljuc_Do, Obrat,Tip,Soba,TekociDatum,KoncniDatum);


//    dmBazeROS.dbRecepcija.StartTransaction;
    sqlInvr_update.close;
    sqlInvr_update.sql.clear;
    sqlInvr_update.sql.add('update INVERTI set KAPACITETA=KAPACITETA+' + IntToStr(Kapaciteta) +
                           ' where OBRAT_ID=' + IntToStr(Obrat) +
                           ' AND TIP_PROSTOR_ID=' + IntToStr(Tip) +
                           ' AND PROSTOR_ID=' + IntToStr(Soba) +
                           ' AND DATUM>='+FormatSQLDate(Date));
    sqlInvr_update.execSQL;
//    dmBazeROS.dbRecepcija.Commit;
  end;
end;

procedure InsertInvertov(Obrat,Tip,Soba,Kapaciteta : integer);
var
  Kapac,Kapac_L : Integer;

  procedure KopirajDoKonca;
  begin
    with frmProstori_S do begin
//      dmBazeROS.dbRecepcija.StartTransaction;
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
//      dmBazeROS.dbRecepcija.Commit;
    end;
  end;

begin
  with frmProstori_S do begin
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

procedure UpdateInvertov_soba(Obrat,T_old,S_old, T_new,S_new : integer);
var
  Kapaciteta : Integer;
  Kljuc_Od,Kljuc_Do : Extended;

  procedure UpdateDoKonca;
  begin
    with frmProstori_S do begin
//      dmBazeROS.dbRecepcija.StartTransaction;

      while not sqlUpdate_soba.Eof do begin
        try
          KljucPolje := PostaviKljucnoPolje(Obrat,T_new,S_new,sqlUpdate_soba['DATUM']);

          sqlUpdate_soba.Edit;
          sqlUpdate_soba['KLJUCNO_POLJE'] := KljucPolje;
          sqlUpdate_soba['TIP_PROSTOR_ID'] := T_new;
          sqlUpdate_soba['PROSTOR_ID'] := S_new;
          sqlUpdate_soba['KAPACITETA'] := Kapaciteta;
          sqlUpdate_soba.Post;
        except
          sqlUpdate_soba.Cancel;
        end;

        sqlUpdate_soba.Next;
      end;

//      dmBazeROS.dbRecepcija.Commit;
    end;
  end;

begin
  with frmProstori_S do begin

    Kljuc_Od := PostaviKljucnoPolje(Obrat, T_old, S_old, TekociDatum);
    Kljuc_Do := PostaviKljucnoPolje(Obrat, T_old, S_old, KoncniDatum);
    PodatkiObstajajo(Kljuc_Od,Kljuc_Do, Obrat,T_old,S_old,TekociDatum,KoncniDatum);



    Kapaciteta := KapacitetaTipa(T_new);

    sqlUpdate_soba.Close;
    sqlUpdate_soba.ParamByName('Obrat').AsInteger := Obrat;
    sqlUpdate_soba.ParamByName('Tip').AsInteger := T_old;
    sqlUpdate_soba.ParamByName('Soba').AsInteger := S_old;
    sqlUpdate_soba.ParamByName('Datum').AsDateTime := TekociDatum;
    sqlUpdate_soba.Open;


    UpdateDoKonca;
  end;
end;

procedure DeleteInvertov(Obrat,Tip,Soba : integer);
begin
  with frmProstori_S do begin
//    dmBazeROS.dbRecepcija.StartTransaction;
    sqlInvr_update.close;
    sqlInvr_update.sql.clear;
    sqlInvr_update.sql.add('delete INVERTI ' +
                           ' where OBRAT_ID=' + IntToStr(Obrat) +
                           ' AND TIP_PROSTOR_ID=' + IntToStr(Tip) +
                           ' AND PROSTOR_ID=' + IntToStr(Soba) +
                           ' AND DATUM>='+FormatSQLDate(Date));
    sqlInvr_update.execSQL;
//    dmBazeROS.dbRecepcija.Commit;
  end;
end;

{-----------------------------------------------------------------}


procedure TfrmProstori_S.sqlProstoriAfterPost(DataSet: TDataSet);
var
  Kapaciteta : LongInt;
begin
  Kapaciteta := KapacitetaTipa(sqlProstoriTIP_PROSTOR_ID.AsInteger);

  if (Vrsta_old=0) AND (Status_old<>3) AND
     ((Tip_old<>0) OR (Soba_old<>0)) then begin   {spreminjanje obstojecega}


    if (sqlProstoriVRSTA_PROSTORA.AsInteger <> 0) OR  { ni soba }
       (sqlProstoriSTATUS_PROSTOR.AsInteger = 3) then begin {neuporabna}   {samo brisanje starega}
      DeleteInvertov(IzbraniObrat,Tip_old,Soba_old);
      UpdateInvertov_tip(IzbraniObrat,Tip_old,0, -1);
    end
    else begin
      if (Tip_old<>sqlProstoriTIP_PROSTOR_ID.AsInteger) OR
         (Soba_old<>sqlProstoriPROSTOR_ID.AsInteger) then begin {potrebna sprememba}

        UpdateInvertov_soba(IzbraniObrat,Tip_old,Soba_old,
                                   sqlProstoriTIP_PROSTOR_ID.AsInteger,sqlProstoriPROSTOR_ID.AsInteger);
        if (Tip_old<>sqlProstoriTIP_PROSTOR_ID.AsInteger) then begin {sprememba tipa}
          UpdateInvertov_tip(IzbraniObrat,Tip_old,0, -1);
          UpdateInvertov_tip(IzbraniObrat,sqlProstoriTIP_PROSTOR_ID.AsInteger,0, 1);
        end;
      end;
    end;

  end

  else if (sqlProstoriVRSTA_PROSTORA.AsInteger = 0) AND    {je soba}
          (sqlProstoriSTATUS_PROSTOR.AsInteger <> 3) then begin  {ni neupodabna}   {postavitev novega}
    InsertInvertov(IzbraniObrat,sqlProstoriTIP_PROSTOR_ID.AsInteger,sqlProstoriPROSTOR_ID.AsInteger,Kapaciteta);
    UpdateInvertov_tip(IzbraniObrat,sqlProstoriTIP_PROSTOR_ID.AsInteger,0, 1);
  end;
end;

procedure TfrmProstori_S.btDodajClick(Sender: TObject);
begin
  inherited;
//  Perform(WM_key, 0, 0);
  sqlProstori.Insert;
end;

procedure TfrmProstori_S.btBrisiClick(Sender: TObject);
var
  ok: Boolean;
begin
  inherited;
  // Pred prosanjem obvezna kontrola:
  // - èe obstaja kaka rezervacija na tem prostoru
  // - èe je gost prijavljen na tem prostoru
  ok := False;
  sqlWork.Close;
  sqlWork.SQL.Text := 'SELECT RP.REZERVACIJA_ID, RP.DOLOCILO_ID FROM REZERV_PROSTORI RP ' +
                      'LEFT JOIN REZERV_DOLOCILA RD ON RP.REZERVACIJA_ID = RD.REZERVACIJA_ID AND RP.DOLOCILO_ID = RD.DOLOCILO_ID ' +
                      'WHERE RD.DATUM_KON >= :DATUM ' +
                      '  AND RD.OBRAT_ID = :OBRAT_ID ' +
                      '  AND RP.PROSTOR_ID = :PROSTOR_ID ' +
                      '  AND RP.TIP_PROSTOR_ID = :TIP_PROSTOR_ID';
  sqlWork.ParamByName('DATUM').AsDateTime := Date;
  sqlWork.ParamByName('OBRAT_ID').AsInteger := sqlProstoriOBRAT_ID.AsInteger;
  sqlWork.ParamByName('PROSTOR_ID').AsInteger := sqlProstoriPROSTOR_ID.AsInteger;
  sqlWork.ParamByName('TIP_PROSTOR_ID').AsInteger := sqlProstoriTIP_PROSTOR_ID.AsInteger;
  sqlWork.Active := True;
  if sqlWork.RecordCount > 0 then
  begin
    ShowMessage('Brisanje prostora ni možno saj obstaja ena ali veè rezervacij na tej sobi!');
    Exit;
    ok := False;
  end else ok := True;
  if ok then
  begin
    sqlWork.Close;
    sqlWork.SQL.Text := 'SELECT PR.PRIJAVA_ID FROM PREMESTITEV PR ' +
                        'LEFT JOIN PRIJAVA P ON PR.PRIJAVA_ID = P.PRIJAVA_ID ' +
                        'WHERE P.DAT_PRI <= (SELECT MAX(DATUM) FROM OBRACUN WHERE OBRAT_ID = :OBRAT_ID) AND P.DAT_ODH >= (SELECT MAX(DATUM) FROM OBRACUN WHERE OBRAT_ID = :OBRAT_ID) ' +
                        '  AND PR.DAT_ZAC <= (SELECT MAX(DATUM) FROM OBRACUN WHERE OBRAT_ID = :OBRAT_ID) AND PR.DAT_KON >= (SELECT MAX(DATUM) FROM OBRACUN WHERE OBRAT_ID = :OBRAT_ID) ' +
                        '  AND P.OBRAT_ID = :OBRAT_ID ' +
                        '  AND PROSTOR_ID = :PROSTOR_ID ' +
                        '  AND TIP_PROSTOR_ID = :TIP_PROSTOR_ID ' +
                        '  AND P.PRIJAVLJEN = ''D'' ' +
                        '  AND PR.STATUS = ''A'' ' +
                        '  AND VRSTA_STORITVE = 3';
    sqlWork.ParamByName('OBRAT_ID').AsInteger := sqlProstoriOBRAT_ID.AsInteger;
    sqlWork.ParamByName('PROSTOR_ID').AsInteger := sqlProstoriPROSTOR_ID.AsInteger;
    sqlWork.ParamByName('TIP_PROSTOR_ID').AsInteger := sqlProstoriTIP_PROSTOR_ID.AsInteger;
    sqlWork.Active := True;
    if sqlWork.RecordCount > 0 then
    begin
      ShowMessage('Brisanje prostora ni možno saj obstaja ena ali veè prijav na tej sobi!');
      Exit;
      ok := False;
    end else ok := True;
  end;

  if MessageDlg('Ali ste preprièani, da želite izbrisati prostor ' + sqlProstoriPROSTOR_ID.AsString +  ',' + sLineBreak +
                'Tip prostora: ' + sqlProstoriTIP_PROSTOR_ID.AsString + ' na izbranem obratu?',  mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    DeleteInvertov(sqlProstoriOBRAT_ID.AsInteger,
                   sqlProstoriTIP_PROSTOR_ID.AsInteger,
                   sqlProstoriPROSTOR_ID.AsInteger);
    sqlProstori.Delete;
    dmKronologija.VpisiKronologijo(sqlProstoriOBRAT_ID.AsInteger, AppGlob.Uporabnik, Now(), 'BRISANJE PROSTORA IZ SIFRANTA PROSTOR_ID:' + sqlProstoriPROSTOR_ID.AsString + ', TIP PROSTORA: ' + sqlProstoriTIP_PROSTOR_ID.AsString);
  end;
end;

procedure TfrmProstori_S.cbObratChange(Sender: TObject);
begin
  try
    with dmObracun do begin
      IzbraniObrat := dmObracun.SifraObrataIzPozicije(cbObrat.ItemIndex);
    end;

    PostaviPregled;
  except
  end;
end;

procedure TfrmProstori_S.FormCreate(Sender: TObject);
begin
  inherited;
  TcxExtLookupComboBoxProperties(grdProstori_tvVRSTA_PROSTORA.Properties).UseMouseWheel := False;
  TcxExtLookupComboBoxProperties(grdProstori_tvTIP_PROSTOR_ID.Properties).UseMouseWheel := False;
  memVezana.Active := True;
end;

procedure TfrmProstori_S.ObdelajProstori_S;
begin
  with dmObracun do begin

    SamoNastavitev := false;

    with cbObrat do begin
      Items.Assign(SeznamObratov);
      cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
      IzbraniObrat := TekociObrat;
    end;


    cbObrat.Enabled := VecObratov_prm;
    if not cbObrat.Enabled then
      cbObrat.Style := csSimple;

    PodajZac_KonDatum;

    PostaviPregled;

    frmProstori_S.WindowState := wsMaximized;

    ShowModal;

    sqlVP.Close;
    sqlTP.Close;
    sqlProstori.Close;
  end;
end;

procedure TfrmProstori_S.PostaviPregled;
var
  Stavek : string;
begin
  with dmObracun do begin
    sqlVP.Close;
    sqlVP.Open;

    sqlTP.Close;
    sqlTP.Open;

    sqlProstori.Close;
    sqlProstori.ParamByName('Obrat').AsInteger := IzbraniObrat;
    sqlProstori.Open;

//    cxGrid2DBTableView1.Controller.FocusedColumnIndex := 7;
  end;

end;

procedure TfrmProstori_S.sqlProstoriBeforeEdit(DataSet: TDataSet);
begin
  Vrsta_old := sqlProstoriVRSTA_PROSTORA.AsInteger;
  Tip_old   := sqlProstoriTIP_PROSTOR_ID.AsInteger;
  Soba_old  := sqlProstoriPROSTOR_ID.AsInteger;
  Status_old:= sqlProstoriSTATUS_PROSTOR.AsInteger;
end;

procedure TfrmProstori_S.sqlProstoriBeforePost(DataSet: TDataSet);
begin
  if (Status_old = 3) OR (sqlProstoriSTATUS_PROSTOR.AsInteger = 3) then
    sqlProstoriSTATUS_PROSTOR.AsInteger := Status_old;

  sqlProstori['STATUS_Z'] := sqlProstori['STATUS_PROSTOR'];

  if sqlProstori['VEZANA'] = 0 then  sqlProstori['VEZANA'] := Null;
end;

procedure TfrmProstori_S.sqlProstoriNewRecord(DataSet: TDataSet);
begin
  sqlProstori['OBRAT_ID'] := IzbraniObrat;
  sqlProstori['VRSTA_PROSTORA'] := 0;
  sqlProstori['TIP_PROSTOR_ID'] := 1;
  sqlProstori['PROSTOR_ID'] := 0;
  sqlProstori['STATUS_PROSTOR'] := 0;
  sqlProstori['NADSTROPJE'] := 0;
  sqlProstori['BIVANJE'] := 0;
  sqlProstori['TEL'] := 0;
  sqlProstori['STATUS_Z'] := sqlProstori['STATUS_PROSTOR'];

  Vrsta_old := 0;
  Tip_old   := 0;
  Soba_old  := 0;
  Status_old:= 0;
end;

end.
