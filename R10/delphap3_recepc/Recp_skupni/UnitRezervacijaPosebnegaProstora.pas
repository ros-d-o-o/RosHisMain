unit UnitRezervacijaPosebnegaProstora;
interface
  uses System.Classes, FireDac.Comp.Client;

  type TRezervacijaPosebnegaProstora = class
  public
    class function RezervirajPosebnoSobo(pPogodbaID: Integer; var pStatus: string): Integer; overload;
    class function RezervirajPosebnoSobo(pVirKlica: Byte; pPogodbaID: Integer; pObratID: Integer; pRezervacijaID: Integer; var pStatus: string): Integer; overload;
    class procedure RezervirajPosebneSobeVPogodbah(pStDni: Integer);
    class procedure RezervirajPosebneSobeVRezervacijah(pStDni: Integer);
  end;

implementation

uses
  SysUtils, FireDAC.Stan.Param,
  Dialogs, System.UITypes, System.DateUtils, System.Math,
  DataAIOsnovaSeqRCP, DataProstori, DataPremestitve, DataKartPrij, DataKronologija,
  Globals, Global_params, BazeROS, UnitListeREC, AppGlob;

class function TRezervacijaPosebnegaProstora.RezervirajPosebnoSobo(pPogodbaID: Integer; var pStatus: string): Integer;
begin
  Result := RezervirajPosebnoSobo(0, pPogodbaID, -1, -1, pStatus);
end;

class function TRezervacijaPosebnegaProstora.RezervirajPosebnoSobo(pVirKlica: Byte; pPogodbaID: Integer; pObratID: Integer; pRezervacijaID: Integer; var pStatus: string): Integer;
var
  Query, qryPogodba, qryPogodbaRez, qryGost, qryPrijava, sqlStoritev, sqlProstor, qryUpdate, qryVezaniObrat: TFDQuery;
  obratID, gostID, rezervID, prijavaID, prostorID, tipProstorID, premestitevID, tipGostID, tipProgramID, tipPkID: Integer; //prostorOldStatus
  tempDate: TDate;
  K1, K2 : boolean;
  PisiMetra_prm_old, PisiVCV_Metra_prm_old, PisiSALTO_prm_old: Boolean;
  doMapping, tempStr: string;
begin
  Query := TFDQuery.Create(nil);
  Query.Connection := dmBazeRos.dbRecepcija; // 'DBRECEPC';
  qryPogodba := TFDQuery.Create(nil);
  qryPogodba.Connection := dmBazeRos.dbRecepcija;
  qryPogodbaRez := TFDQuery.Create(nil);
  qryPogodbaRez.Connection := dmBazeRos.dbRecepcija;
  qryGost := TFDQuery.Create(nil);
  qryGost.Connection := dmBazeRos.dbRecepcija;
  qryPrijava := TFDQuery.Create(nil);
  qryPrijava.Connection := dmBazeRos.dbRecepcija;
  sqlStoritev := TFDQuery.Create(nil);
  sqlStoritev.Connection := dmBazeRos.dbRecepcija;
  sqlProstor := TFDQuery.Create(nil);
  sqlProstor.Connection := dmBazeRos.dbRecepcija;
  qryUpdate := TFDQuery.Create(nil);
  qryUpdate.Connection := dmBazeRos.dbRecepcija;
  qryVezaniObrat := TFDQuery.Create(nil);
  qryVezaniObrat.Connection := dmBazeRos.dbRecepcija;

  // Èe je vhodni parameter pVirKlica:
  // 0 - pomeni, da je klican iz pogodbe. Podan je samo PogodbaID, ObratID in RezervacijaID pa moramo poiskat
  // 1 - klican je iz Rezervacije. Podano je vse: PogodbaID, RezervacijaID in ObratID

  // Poišèemo pogodbo  - je obvezna, ker iz nje dobimo tipe gosta, programa,....
  qryPogodba.Close;
  qryPogodba.SQL.Text := 'SELECT POGODBA_ID, POG_PARTNER_ID, KON_OSEBA, DAT_VELJ_OD, DAT_VELJ_DO, TIP_GOST_ID, TIP_PROGRAM_ID, TIP_PK_ID FROM POGODBA WHERE POGODBA_ID = :POGODBA_ID';
  qryPogodba.ParamByName('POGODBA_ID').AsInteger := pPogodbaID;
  qryPogodba.Open();
  if qryPogodba.RecordCount = 0 then
  begin
    pStatus := 'Pogodba je obvezen podatek!';
    Result := -1;
    Exit;
  end;
//  DebugMsg('POGODBA ID: ' + IntToStr(pPogodbaID));

  if (qryPogodba.FieldByName('TIP_GOST_ID').AsString = '')
    then tipGostID := DefTGEvent_prm
    else tipGostID := qryPogodba.FieldByName('TIP_GOST_ID').AsInteger;
  if (qryPogodba.FieldByName('TIP_PROGRAM_ID').AsString = '')
    then tipProgramID := DefTPEvent_prm
    else tipProgramID := qryPogodba.FieldByName('TIP_PROGRAM_ID').AsInteger;
  if (qryPogodba.FieldByName('TIP_PK_ID').AsString = '')
    then tipPkID := DefPKEvent_prm
    else tipPkID := qryPogodba.FieldByName('TIP_PK_ID').AsInteger;

  // Najdi prvo rezervacijo na pogodbi
  rezervID := pRezervacijaID;
  obratID := pObratID;

  // Èe ni podana RezervacijaID poišèemo prvo in z njo tudi ObratID
  if rezervID = -1 then
  begin
  //  qryPogodbaRez.SQL.Text := Cenik.VrniPrviZapisSQL('REZERVACIJA', 'POGODBA_ID = ' + IntToStr(pPogodbaID), 'REZERVACIJA_ID DESC', 'REZERVACIJA_ID, OBRAT_ID');
    if MSSQL then
      qryPogodbaRez.SQL.Text := 'SELECT REZERVACIJA_ID, OBRAT_ID FROM (SELECT TOP 1 * FROM REZERVACIJA WHERE POGODBA_ID = ' + IntToStr(pPogodbaID) + ' ORDER BY REZERVACIJA_ID DESC) s'
    else
      qryPogodbaRez.SQL.Text := 'SELECT REZERVACIJA_ID, OBRAT_ID FROM REZERVACIJA WHERE POGODBA_ID = ' + IntToStr(pPogodbaID) + ' AND ROWNUM = 1 ORDER BY REZERVACIJA_ID DESC';

    qryPogodbaRez.Active := True;
    if qryPogodbaRez.RecordCount > 0 then
    begin
      rezervID := qryPogodbaRez.FieldByName('REZERVACIJA_ID').AsInteger;
      obratID := qryPogodbaRez.FieldByName('OBRAT_ID').AsInteger;
    end;
  end;

  if rezervID < 0 then
  begin
    if pVirKlica = 0
      then pStatus := 'Na pogodbi mora obstajati vsaj ena rezervacija!'
      else pStatus := 'Številka je obvezen podatek!';
    Result := -3;
    Exit;
  end;
  if obratID < 0 then
  begin
    pStatus := 'Obrat je obvezen podatek!';
    Result := -2;
    Exit;
  end;
//  DebugMsg('REZERVACIJA ID: ' + IntToStr(rezervID));
//  DebugMsg('OBRAT ID: ' + IntToStr(obratID));

  // Mapiranje, da ne drobimo preveè prostorov po obratih
  qryVezaniObrat.SQL.Text := 'SELECT MIN(OBRAT_PP) AS OBRAT_PP FROM OBRAT_VEZANI WHERE OBRAT_ID = :OBRAT_ID AND COALESCE(OBRAT_PP,0) > 0 HAVING COALESCE(MIN(OBRAT_PP), 0) > 0';
  qryVezaniObrat.ParamByName('OBRAT_ID').AsInteger := obratID;
  qryVezaniObrat.Active := True;
  doMapping := '';
  if qryVezaniObrat.RecordCount > 0 then
  begin
    doMapping := IntToStr(obratID) + ' v ' + qryVezaniObrat.Fields[0].AsString;
//    DebugMsg('MAPIRANJE OBRAT ID: ' + IntToStr(obratID) + '->' + qryVezaniObrat.Fields[0].AsString);
    obratID := qryVezaniObrat.Fields[0].AsInteger;
  end;

  PisiMetra_prm_old := PisiMetra_prm;
  PisiVCV_Metra_prm_old := PisiVCV_Metra_prm;
  PisiSALTO_prm_old := PisiSALTO_prm;

  try
    dmBazeRos.dbRecepcija.StartTransaction;
    try
      // Prijava gosta
      gostID := dmAIOsnovaSeqRCP.NovaSifra('GOST_ID');
      qryGost.SQL.Text := 'INSERT INTO GOST (GOST_ID, NAZIV, TIP_GOST, STALNOST) VALUES (:GOST_ID, :NAZIV, :TIP_GOST, :STALNOST)';
      qryGost.ParamByName('GOST_ID').AsInteger := gostID;
      qryGost.ParamByName('NAZIV').AsString := qryPogodba.FieldByName('KON_OSEBA').AsString;
      qryGost.ParamByName('TIP_GOST').AsString := 'D';
      qryGost.ParamByName('STALNOST').AsString := '1';
      qryGost.ExecSQL;
//      DebugMsg('GOST ID: ' + IntToStr(gostID) + ' CREATE V TABELI GOST');

      // Prijava
      prijavaID := dmAIOsnovaSeqRCP.NovaSifra('PRIJAVA_ID');
      qryPrijava.SQL.Text := 'INSERT INTO PRIJAVA (PRIJAVA_ID, OBRAT_ID, GOST_ID, SKUPINA_ID, REZERVACIJA_ID, PRIJAVLJEN, POGODBA_ID, TIP_GOST_ID, TIP_PROGRAM_ID, TIP_PK_ID, DAT_PRI, DAT_ODH) ' +
                             'VALUES (:PRIJAVA_ID, :OBRAT_ID, :GOST_ID, :SKUPINA_ID, :REZERVACIJA_ID, :PRIJAVLJEN, :POGODBA_ID, :TIP_GOST_ID, :TIP_PROGRAM_ID, :TIP_PK_ID, :DAT_PRI, :DAT_ODH)';
      qryPrijava.ParamByName('PRIJAVA_ID').AsInteger := prijavaID;
      qryPrijava.ParamByName('OBRAT_ID').AsInteger := obratID;
      qryPrijava.ParamByName('GOST_ID').AsInteger := gostID;
      qryPrijava.ParamByName('SKUPINA_ID').AsInteger := qryPogodba.FieldByName('POG_PARTNER_ID').AsInteger;
      qryPrijava.ParamByName('REZERVACIJA_ID').AsInteger := rezervID;
      qryPrijava.ParamByName('PRIJAVLJEN').AsString := 'D';
      qryPrijava.ParamByName('POGODBA_ID').AsInteger := pPogodbaID;
      qryPrijava.ParamByName('TIP_GOST_ID').AsInteger := tipGostID;
      qryPrijava.ParamByName('TIP_PROGRAM_ID').AsInteger := tipProgramID;
      qryPrijava.ParamByName('TIP_PK_ID').AsInteger := tipPkID;
      qryPrijava.ParamByName('DAT_PRI').AsDate := Date;
      qryPrijava.ParamByName('DAT_ODH').AsDate := qryPogodba.FieldByName('DAT_VELJ_DO').asDateTime;
      //DefTGEvent_prm TIP GOSTA, DefTPEvent_prm TIP PROGRAMA,, DefPKEvent_prm PRODAJNI KANAL  ÈE NI V POGODBI
      qryPrijava.ExecSQL;
      // - DATUM ODHODA
//      DebugMsg('PRIJAVA ID: ' + IntToStr(prijavaID) + ' CREATE V TABELI PRIJAVA');

      // Rezervacija prostora - poišèi prvi prostor!!!
      prostorID := -1;
//      sqlProstor.SQL.Text :=  Cenik.VrniPrviZapisSQL('PROSTOR', 'OBRAT_ID = ' + IntToStr(obratID) + ' AND VRSTA_PROSTORA = 1 AND STATUS_PROSTOR <> 1', 'PROSTOR_ID', 'PROSTOR_ID, TIP_PROSTOR_ID, STATUS_PROSTOR');
      if MSSQL then
        sqlProstor.SQL.Text := 'SELECT PROSTOR_ID, TIP_PROSTOR_ID, STATUS_PROSTOR FROM (SELECT TOP 1 * FROM PROSTOR WHERE OBRAT_ID = ' + IntToStr(obratID) + ' AND VRSTA_PROSTORA = 1 AND STATUS_PROSTOR <> 1 ORDER BY PROSTOR_ID) s'
      else
        sqlProstor.SQL.Text := 'SELECT PROSTOR_ID, TIP_PROSTOR_ID, STATUS_PROSTOR FROM PROSTOR WHERE OBRAT_ID = ' + IntToStr(obratID) + ' AND VRSTA_PROSTORA = 1 AND STATUS_PROSTOR <> 1 AND ROWNUM = 1 ORDER BY PROSTOR_ID';
      sqlProstor.Active := True;
      if sqlProstor.RecordCount > 0 then
      begin
        prostorID := sqlProstor.FieldByName('PROSTOR_ID').AsInteger;
        tipProstorID := sqlProstor.FieldByName('TIP_PROSTOR_ID').AsInteger;
//        prostorOldStatus := sqlProstor.FieldByName('STATUS_PROSTOR').AsInteger;
        // Izvedemo takoj rezervacijo prostora
        PostaviStatusSobe(obratID, 1, prostorID, 1, False);
//        DebugMsg('PROSTOR ID: ' + IntToStr(prostorID) + ' REZERVACIJA PROSTORA');
      end else
      begin
        Result := -4;
        tempStr := 'Noben prostor ni na voljo!';
        if doMapping <> ''
          then tempStr := tempStr + sLineBreak + sLineBreak + 'Zgodilo se je prešifriranje obrata iz ' + doMapping + '!' + sLineBreak +
                          'Preverite nastavitev v tabeli OBRAT_VEZANI.OBRAT_PP.';
        raise Exception.Create(tempStr);
      end;

      // Pošèemo storitev_ai in naziv storitve
      sqlStoritev.SQL.Text := 'SELECT CENIK_AI, NAZIV FROM CENIK WHERE POGODBA_ID = 999999 AND OBRAT_ID = :OBRAT_ID AND VRSTA_STORITVE = 3 ';
      if MSSQL
        then sqlStoritev.SQL.Text := sqlStoritev.SQL.Text + 'AND DAT_VELJ_OD <= GETDATE() AND DAT_VELJ_DO >= GETDATE() '
        else sqlStoritev.SQL.Text := sqlStoritev.SQL.Text + 'AND DAT_VELJ_OD <= CURRENT_DATE AND DAT_VELJ_DO >= CURRENT_DATE ';
      sqlStoritev.SQL.Text := sqlStoritev.SQL.Text + 'AND STORITEV_ID = :STORITEV_ID' ; // --DefStorEvent_prm + OBRAT'
      sqlStoritev.ParamByName('OBRAT_ID').AsInteger := obratID;
      sqlStoritev.ParamByName('STORITEV_ID').AsInteger := DefStorEvent_prm;
      sqlStoritev.Active := True;
      if sqlStoritev.RecordCount = 0 then
      begin
        Result := -5;
        raise Exception.Create('Storitev prijava dogodka s šifro ' + IntToStr(DefStorEvent_prm) + ' ne obstaja!');
      end;

      // Premestitev
      Globals.DatumObracuna := Trunc(DatumZadnjegaObracuna(obratID));
      Globals.TekociObrat := obratID;
      Globals.TekocaPrijava := prijavaID;
      if DataPremestitve.dmPremestitve.ZapisiVPremestitvePoDnevih( 1,
                                                                   tipProstorID,
                                                                   prostorID,
                                                                   1, //JezikId,
                                                                   999999, //pPogodbaID, //SifraPogodbe,
                                                                   3,
                                                                   DefStorEvent_prm, //StrToInt(Storitev_Id.text),
                                                                   sqlStoritev.FieldByName('CENIK_AI').AsInteger, //Storitev_Ai,
                                                                   0, //CenaBivAllPopusti(OsnovaBivanja),
                                                                   0,0,'A',
                                                                   Date, //IIFdate((qryPogodba.FieldByName('DAT_VELJ_OD').asDateTime < Date), Date, qryPogodba.FieldByName('DAT_VELJ_OD').asDateTime),  //TekociPrihod,
                                                                   qryPogodba.FieldByName('DAT_VELJ_DO').asDateTime,  //TekociOdhod,
                                                                   0, //skupinskinacinobracuna,
                                                                   0,
                                                                   0, //PopustId,
                                                                   0, //PopustOds,
                                                                   0,
                                                                   0, //AgPopust,
                                                                   DefValuta_prm, // TekocaValuta,
                                                                   '','D', 0,
                                                                   obratID, // TekociObrat,
                                                                   0,0,0, 0, 0, 'N', 0, 0) = False then
      begin
        Result := -6;
        raise Exception.Create('Napaka pri kreiranju premestitve!');
//          pStatus := 'Napaka pri kreiranju premestitve!';
      end;

      PisiMetra_prm := False;
      PisiVCV_Metra_prm := False;
      PisiSALTO_prm := False;
      try
        DataKartPrij.VpisGostaKartPrijOK(obratID,  //TekociObrat,
                                          prijavaID, //TekocaPrijava,
                                          gostID, // dmPrijave.TblPrijaveGost_Id.Value,
                                          qryPogodba.FieldByName('POG_PARTNER_ID').AsInteger,  //dmprijave.tblPrijaveSKUPINA_ID.asInteger,
                                          prostorID,
                                          sqlStoritev.FieldByName('CENIK_AI').AsInteger, //Storitev_Ai,
                                          qryPogodba.FieldByName('KON_OSEBA').AsString, //PriimekInIme,    NAZIV V POGODBI!!!
                                          sqlStoritev.FieldByName('NAZIV').AsString, //Storitev.Text,
                                          Date, //IIFdate((qryPogodba.FieldByName('DAT_VELJ_OD').asDateTime < Date), Date, qryPogodba.FieldByName('DAT_VELJ_OD').asDateTime), //TekociPrihod,
                                          qryPogodba.FieldByName('DAT_VELJ_DO').asDateTime, //TekociOdhod,
                                          qryPogodba.FieldByName('TIP_GOST_ID').asInteger ,  //dmPrijave.tblPrijaveTIP_GOST_ID.asinteger,  TG defailt ce je prazn
                                          {dmPrijave.tblPrijavePLACILO_ID.AsInteger} 1,
                                          K1,
                                          K2);
      except on E1: Exception do
        begin
          Result := -7;
          raise Exception.Create('Napaka pri vpisu kartice prijave gosta: ' + E1.Message);
        end;
      end;

      // Shranimo prostor
      if pVirKlica = 0 then  // v pogodbo
      begin
        qryUpdate.Close;
        qryUpdate.SQL.Text := 'UPDATE POGODBA SET PROSTOR_ID = :PROSTOR_ID WHERE POGODBA_ID = :POGODBA_ID';
        qryUpdate.ParamByName('PROSTOR_ID').AsInteger := prostorID;
        qryUpdate.ParamByName('POGODBA_ID').AsInteger := pPogodbaID;
        qryUpdate.ExecSQL;
      end
      else if pVirKlica = 1 then // v rezervacijo
      begin
        qryUpdate.Close;
        qryUpdate.SQL.Text := 'UPDATE REZERVACIJA SET PROSTOR_ID = :PROSTOR_ID WHERE REZERVACIJA_ID = :REZERVACIJA_ID';
        qryUpdate.ParamByName('PROSTOR_ID').AsInteger := prostorID;
        qryUpdate.ParamByName('REZERVACIJA_ID').AsInteger := rezervID;
        qryUpdate.ExecSQL;
      end;

      if pVirKlica = 0
        then dmKronologija.VpisiKronologijo(0, tekocaoseba, now(), 'REZERVACIJA POSEBNEGA PROSTORA ŠT. ' + IntToStr(prostorID) + ' na POG:' + IntToStr(pPogodbaID))
      else if pVirKlica = 1
        then dmKronologija.VpisiKronologijo(0, tekocaoseba, now(), 'REZERVACIJA POSEBNEGA PROSTORA ŠT. ' + IntToStr(prostorID) + ' na REZ:' + IntToStr(rezervID));

      dmBazeRos.dbRecepcija.Commit;

      pStatus := 'OK';
      Result := prostorID;
    except on E: Exception do
      begin
        dmBazeRos.dbRecepcija.Rollback;
        pStatus := E.Message;
        if pVirKlica = 0
          then dmKronologija.VpisiKronologijo(0, tekocaoseba, now(), 'NAPAKA NA REZERVACIJI POSEBNEGA PROSTORA ŠT. ' + IntToStr(prostorID) + ' na POG:' + IntToStr(pPogodbaID) + ': ' +pStatus)
        else if pVirKlica = 1
          then dmKronologija.VpisiKronologijo(0, tekocaoseba, now(), 'NAPAKA NA REZERVACIJI POSEBNEGA PROSTORA ŠT. ' + IntToStr(prostorID) + ' na REZ:' + IntToStr(rezervID) + ': ' +pStatus);
        Result := -100;
      end;
    end;

  finally
    Query.Close;
    Query.Free;
    qryPogodba.Close;
    qryPogodba.Free;
    qryPogodbaRez.Close;
    qryPogodbaRez.Free;
    qryGost.Close;
    qryGost.Free;
    qryPrijava.Close;
    qryPrijava.Free;
    sqlStoritev.Close;
    sqlStoritev.Free;
    sqlProstor.Close;
    sqlProstor.Free;
    qryUpdate.Close;
    qryUpdate.Free;
    qryVezaniObrat.Close;
    qryVezaniObrat.Free;
    PisiMetra_prm := PisiMetra_prm_old;
    PisiVCV_Metra_prm := PisiVCV_Metra_prm_old;
    PisiSALTO_prm := PisiSALTO_prm_old;
  end;

end;

class procedure TRezervacijaPosebnegaProstora.RezervirajPosebneSobeVPogodbah(pStDni: Integer);
var
  sqlPogodbe: TFDQuery;
  status: string;
begin
  dmKronologija.VpisiKronologijo(0, tekocaoseba, now(), 'SAMODEJNO KREIRANJE PROSTORA IZ POGODB - START');
  sqlPogodbe := TFDQuery.Create(nil);
  // Poišèe vse pogodbe, ki imajo:
  // - nastavljen autocreate
  // - še nimajo prostora
  // - pogodba se še ni zaèela
  // - danes + št dni <= zaèetka pogodbe
  sqlPogodbe.ConnectionName := 'DBRECEPC';
  sqlPogodbe.SQL.Text := 'SELECT POGODBA_ID FROM POGODBA WHERE DAT_VELJ_OD <= :DATUM AND DAT_VELJ_OD > :DATUMDANES AND PROSTOR_AUTOCREATE = 1 AND COALESCE(PROSTOR_ID, 0) = 0';  //CURRENT_DATE
  sqlPogodbe.ParamByName('DATUM').AsDate := IncDay(Date, pStDni);
  sqlPogodbe.ParamByName('DATUMDANES').AsDate := Date;
  sqlPogodbe.Active := True;
  if sqlPogodbe.RecordCount > 0 then
  begin
    while not sqlPogodbe.Eof do
    begin
      // Rezerviramo sobo in jo shranimo v POGODBO
      RezervirajPosebnoSobo(sqlPogodbe.Fields[0].AsInteger, status);
      sqlPogodbe.Next;
    end;
  end else dmKronologija.VpisiKronologijo(0, tekocaoseba, now(), 'SAMODEJNO KREIRANJE PROSTORA IZ POGODBE: NOBENA POGODBA NI BILA NAJDENA');
  FreeAndNil(sqlPogodbe);
end;

class procedure TRezervacijaPosebnegaProstora.RezervirajPosebneSobeVRezervacijah(pStDni: Integer);
var
  sqlRezervacije: TFDQuery;
  status: string;
begin
  dmKronologija.VpisiKronologijo(0, tekocaoseba, now(), 'SAMODEJNO KREIRANJE PROSTORA IZ REZERVACIJ - START');
  sqlRezervacije := TFDQuery.Create(nil);
  // Poišèe vse rezervacije, ki imajo:
  // - nastavljen autocreate
  // - še nimajo prostora
  // - rezervacija se še ni zaèela
  // - danes + št dni <= zaèetka rezervacije
  sqlRezervacije.ConnectionName := 'DBRECEPC';
//  qryPogodbe.SQL.Text := 'SELECT POGODBA_ID FROM POGODBA WHERE DAT_VELJ_OD <= :DATUM AND DAT_VELJ_OD > :DATUMDANES AND PROSTOR_AUTOCREATE = 1 AND COALESCE(PROSTOR_ID, 0) = 0';  //CURRENT_DATE
  sqlRezervacije.SQL.Text := 'SELECT R.REZERVACIJA_ID, R.POGODBA_ID, R.OBRAT_ID, D.MIN_DATUM_ZAC  ' +
                          ' FROM REZERVACIJA R ' +
                          ' LEFT JOIN (SELECT REZERVACIJA_ID, MIN (DATUM_ZAC) AS MIN_DATUM_ZAC FROM REZERV_DOLOCILA GROUP BY REZERVACIJA_ID) D ON R.REZERVACIJA_ID = D.REZERVACIJA_ID '+
                          ' WHERE R.PROSTOR_AUTOCREATE = 1 AND COALESCE(R.PROSTOR_ID, 0) = 0 AND COALESCE(R.POGODBA_ID, 0) > 0' +
                          '   AND D.MIN_DATUM_ZAC <= :DATUM AND MIN_DATUM_ZAC > :DATUMDANES';
  sqlRezervacije.ParamByName('DATUM').AsDate := IncDay(Date, pStDni);
  sqlRezervacije.ParamByName('DATUMDANES').AsDate := Date;
  sqlRezervacije.Active := True;
  if sqlRezervacije.RecordCount > 0 then
  begin
    while not sqlRezervacije.Eof do
    begin
      // Rezerviramo sobo in jo shranimo v REZERVACIJO
      RezervirajPosebnoSobo(1,
                            sqlRezervacije.FieldByName('POGODBA_ID').AsInteger,
                            sqlRezervacije.FieldByName('OBRAT_ID').AsInteger,
                            sqlRezervacije.FieldByName('REZERVACIJA_ID').AsInteger,
                            status);
      sqlRezervacije.Next;
    end;
  end else dmKronologija.VpisiKronologijo(0, tekocaoseba, now(), 'SAMODEJNO KREIRANJE PROSTORA IZ REZERVACIJE: NOBENA REZERVACIJA NI BILA NAJDENA');
  FreeAndNil(sqlRezervacije);
end;

end.
