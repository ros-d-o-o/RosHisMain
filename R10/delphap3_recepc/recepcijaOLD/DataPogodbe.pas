unit DataPogodbe;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DataPogodbeOsnova, DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmPogodbe = class(TdmPogodbeOsnova)
    dsPogodbe: TDataSource;
    sqlPogodbe: TFDQuery;
    sqlPogodbePOGODBA_ID: TFloatField;
    sqlPogodbePOG_PARTNER_ID: TFloatField;
    sqlPogodbeNAZIV: TStringField;
    sqlPogodbeDRZAVA: TStringField;
    sqlPogodbeDAT_POGODBA: TDateTimeField;
    sqlPogodbeDAT_VELJ_OD: TDateTimeField;
    sqlPogodbeDAT_VELJ_DO: TDateTimeField;
    sqlPogodbeKON_OSEBA: TStringField;
    dsSqlPogodbe: TDataSource;
    sqlPogodbeOPOMBE: TStringField;
    sqlPogodbeOPOMBA2: TMemoField;
    sqlPogodbeSoba: TIntegerField;
    sqlPogodbeSTATUS: TStringField;
    sqlPogodbePRODAJNIK: TStringField;
    sqlPogodbePOZOR: TFloatField;
    procedure tblPogodbeBeforePost(DataSet: TDataSet);
    procedure tblPogodbeNewRecord(DataSet: TDataSet);
    procedure tblPogodbeBeforeEdit(DataSet: TDataSet);
    procedure tblPogodbeBeforeInsert(DataSet: TDataSet);
    procedure sqlPogodbeCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
    FPartner_id,F_WEB,F_ObrTT : LongInt;
  public
    { Public declarations }
    PogKopija : array[0..2000] of Char;
    PrikaziVseRez, PrikaziStorno : boolean;
    DatumOd, DatumDo : TDateTime;
    function PreveriPodatke:Boolean;
    function PreveriPartnerja:Boolean;
    function PreveriNarocnika:Boolean;
    function PreveriNosilca : boolean;
    function Preveri_TG:Boolean;
    function Preveri_TP:Boolean;
    function Preveri_PK:Boolean;
    function Preveri_DN:Boolean;

  end;

var
  dmPogodbe: TdmPogodbe;

implementation

uses
  DataPartner, FinGlob, Global_params, DialogPogodba, DataSQL, UnitKonvertSQL, 
  DataDolocila, AppGlob;

{$R *.DFM}

procedure TdmPogodbe.tblPogodbeBeforePost(DataSet: TDataSet);
var
  dmSQL1:TdmSql;
begin
  inherited;

  if Length(dlgPogodba.Memo1.Text) > 255 then begin
    tblPogodbeOPOMBE.AsString := Copy(dlgPogodba.Memo1.Text,1,255);
    tblPogodbeOPOMBA2.AsString := Copy(dlgPogodba.Memo1.Text,256,Length(dlgPogodba.Memo1.Text)-255);
  end
  else begin
    tblPogodbeOPOMBE.AsString := Copy(dlgPogodba.Memo1.Text,1,Length(dlgPogodba.Memo1.Text));
    if MsSQL then
      tblPogodbeOPOMBA2.AsString := ' '
    else
      tblPogodbeOPOMBA2.AsString := '';
  end;

  if not Preveripodatke then
    Abort;

  { preverimo ali se je spremenil partner }
  if (tblPogodbe.State = dsEdit) AND
     ((FPartner_id <> tblPogodbePOG_PARTNER_ID.AsInteger) OR
      (F_ObrTT <> tblPogodbeNAC_OBR_TT.AsInteger)) then begin { sprememba }

    dmsql.Exec('update REZERVACIJA set PARTNER_ID='+IntToStr(tblPogodbePOG_PARTNER_ID.AsInteger)+
               ' where POGODBA_ID='+IntToStr(tblPogodbePOGODBA_ID.AsInteger), 'dbRecepc');

    if (FPartner_id <> tblPogodbePOG_PARTNER_ID.AsInteger) then
      dmsql.Exec('update ZAKUP set PARTNER_ID='+IntToStr(tblPogodbePOG_PARTNER_ID.AsInteger)+
                 ' where POGODBA_ID='+IntToStr(tblPogodbePOGODBA_ID.AsInteger), 'dbRecepc');


    try
      dmSQL1:=TdmSql.Create(self);
      dmsql1.query('SELECT REZERVACIJA_ID FROM REZERVACIJA WHERE POGODBA_ID='+IntToStr(tblPogodbePOGODBA_ID.AsInteger),'dbRecepc');
      while not dmsql1.SQL.Eof do begin
        dmDolocila.SpremembaPogodbeDolocilRezervacije(dmsql1.sql.fieldbyname('REZERVACIJA_ID').AsInteger,
                                                      tblPogodbePOGODBA_ID.AsInteger,
                                                      tblPogodbePOG_PARTNER_ID.AsInteger,
                                                      tblPogodbeNAC_OBR_TT.AsInteger);

        dmSQL1.SQL.Next;
      end;

    finally
      dmSQL1.Free;
      dmSQL1:=Nil;
    end;
  end;

  { preverimo ali se je spremenil WEB }
  if (tblPogodbe.State = dsEdit) AND
     (F_WEB <> tblPogodbeWEB.AsInteger) then begin { sprememba }

    dmsql.Exec('update CENIK set WEB='+IntToStr(tblPogodbeWEB.AsInteger)+
               ' where POGODBA_ID='+IntToStr(tblPogodbePOGODBA_ID.AsInteger), 'dbRecepc');
  end;
end;

function TdmPogodbe.PreveriPodatke:Boolean;
begin
  Result := PreveriPartnerja and PreveriNarocnika and PreveriNosilca and Preveri_TG and Preveri_TP and Preveri_PK and Preveri_DN;
end;

function TdmPogodbe.PreveriPartnerja:Boolean;
var
  pozor : boolean;
begin
  Result := tblPogodbePOG_PARTNER_ID.AsInteger>0;
  if not Result then begin
    if Prevedi_prm then
      SplosnaNapaka('Agencija ili grupa neje upisana !')
    else
      SplosnaNapaka('Partner ni doloèen !');
    tblPogodbePOG_PARTNER_ID.FocusControl;
  end
  else
    begin
      Result := dmPartner.PartnerObstaja(tblPogodbePOG_PARTNER_ID.AsInteger, pozor);
      if not Result then begin
        if Prevedi_prm then
          SplosnaNapaka('Agencija ili grupa ne postoji !')
        else
          SplosnaNapaka('Napaèna številka partnerja !');
        tblPogodbePOG_PARTNER_ID.FocusControl;
      end
      else if BlokadaPartnerPozor_prm AND pozor and (tblPogodbe.State=dsInsert) then begin
        SplosnaNapaka('Partner je oznaèen z opozorilom. Izbira ni dovoljena !');
        tblPogodbePOG_PARTNER_ID.FocusControl;
        Result := false;
      end;
    end;
end;

function TdmPogodbe.PreveriNosilca:Boolean;
begin
  Result := true;
  if ObvezenProdajnik_prm OR ObvezenProdajnikRez_prm then begin

    if tblPogodbeOSEBA_ID.AsInteger = 0 then
      Result := false
    else begin
      dmSQL.Query('SELECT OSEBA_ID FROM OSEBJE '+
                  'WHERE FUNKCIJA in ('+ID_Prodajnik_prm+')'+
                   ' and OSEBA_ID='+IntToStr(tblPogodbeOSEBA_ID.AsInteger), 'dbRecepc');
      if dmSQL.Prazno then
        Result := false;
    end;

    if not Result then begin
      if Prevedi_prm then
        SplosnaNapaka('Oseba ne postoji !')
      else
        SplosnaNapaka('Napaèna številka nosilca !');

      tblPogodbeOSEBA_ID.FocusControl;
    end;
  end;
end;

function TdmPogodbe.PreveriNarocnika:Boolean;
var
  pozor : boolean;
begin
  Result := tblPogodbeNAR_PARTNER_ID.AsInteger>0;
  if not Result then
    begin
      { narocnik je lahko prazen }
      Result := True;
    end
  else
    begin
      Result := dmPartner.PartnerObstaja(tblPogodbeNAR_PARTNER_ID.AsInteger, pozor);
      if not Result then begin
        if Prevedi_prm then
          SplosnaNapaka('Agencija ili grupa ne postoji !')
        else
          SplosnaNapaka('Napaèna številka partnerja !');
        tblPogodbeNAR_PARTNER_ID.FocusControl;
      end
      else if BlokadaPartnerPozor_prm AND pozor and (tblPogodbe.State=dsInsert) then begin
        SplosnaNapaka('Partner je oznaèen z opozorilom. Izbira ni dovoljena !');
        tblPogodbeNAR_PARTNER_ID.FocusControl;
        Result := false;
      end;
    end;
end;

function TdmPogodbe.Preveri_TG:Boolean;
begin
  Result := tblPogodbeTIP_GOST_ID.AsInteger>0;
  if not Result then
    begin
      { narocnik je lahko prazen }
      Result := True;
    end
  else
    begin
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'SELECT TIP_GOST_ID FROM TIP_GOST '+
                  'WHERE NVL(NEAKTIVNO,0)<>1 AND TIP_GOST_ID='+IntToStr(tblPogodbeTIP_GOST_ID.AsInteger)),'dbRecepc');
      Result := not dmSQL.Prazno;
      if not Result then begin
        if Prevedi_prm then
          SplosnaNapaka('Tip gosta ne postoji !')
        else
          SplosnaNapaka('Napaèna številka tipa gosta !');
        tblPogodbeTIP_GOST_ID.FocusControl;
      end;
    end;
end;

function TdmPogodbe.Preveri_TP:Boolean;
var
  Stavek : string;
begin
  Result := tblPogodbeTIP_PROGRAM_ID.AsInteger>0;
  if not Result then
    begin
      { narocnik je lahko prazen }
      Result := True;
    end
  else
    begin
      if OmejiTG_TP_PK_prm then
        Stavek := 'SELECT TP.TIP_PROGRAM_ID '+
                   ' FROM TIP_PROGRAM TP, TIP_GOST_TIP_PROGRAM TGTP '+
                  ' WHERE NVL(TP.NEAKTIVNO,0)<>1 '+
                    ' and TP.TIP_PROGRAM_ID = TGTP.TIP_PROGRAM_ID '+
                    ' and TGTP.TIP_GOST_ID = '+IntToStr(tblPogodbeTIP_GOST_ID.AsInteger)+
                    ' and TP.TIP_PROGRAM_ID='+IntToStr(tblPogodbeTIP_PROGRAM_ID.AsInteger)
      else
        Stavek := 'SELECT TIP_PROGRAM_ID FROM TIP_PROGRAM '+
                  'WHERE NVL(NEAKTIVNO,0)<>1 AND TIP_PROGRAM_ID='+IntToStr(tblPogodbeTIP_PROGRAM_ID.AsInteger);

      dmSQL.Query(KonvertSQL.Prevedi_SQL(Stavek),'dbRecepc');

      Result := not dmSQL.Prazno;
      if not Result then begin
        if Prevedi_prm then
          SplosnaNapaka('Tip programa ne postoji !')
        else
          SplosnaNapaka('Napaèna številka tipa programa !');
        tblPogodbeTIP_PROGRAM_ID.FocusControl;
      end;
    end;
end;

function TdmPogodbe.Preveri_PK:Boolean;
var
  Stavek : string;
begin
  Result := tblPogodbeTIP_PK_ID.AsInteger>0;
  if not Result then
    begin
      { narocnik je lahko prazen }
      Result := True;
    end
  else
    begin
      if OmejiTG_TP_PK_prm then
        Stavek := 'SELECT PK.TIP_PK_ID '+
                   ' FROM TIP_PRODKANAL PK, TIP_GOST_TIP_PRODKANAL TGPK '+
                  ' WHERE NVL(PK.NEAKTIVNO,0)<>1 '+
                    ' and PK.TIP_PK_ID = TGPK.TIP_PK_ID '+
                    ' and TGPK.TIP_GOST_ID = '+IntToStr(tblPogodbeTIP_GOST_ID.AsInteger)+
                    ' and PK.TIP_PK_ID='+IntToStr(tblPogodbeTIP_PK_ID.AsInteger)
      else
        Stavek := 'SELECT TIP_PK_ID FROM TIP_PRODKANAL '+
                  'WHERE NVL(NEAKTIVNO,0)<>1 AND TIP_PK_ID='+IntToStr(tblPogodbeTIP_PK_ID.AsInteger);

      dmSQL.Query(KonvertSQL.Prevedi_SQL(Stavek),'dbRecepc');

      Result := not dmSQL.Prazno;
      if not Result then begin
        if Prevedi_prm then
          SplosnaNapaka('Prodajni kanal ne postoji !')
        else
          SplosnaNapaka('Napaèna številka prodajnega kanala !');
        tblPogodbeTIP_PK_ID.FocusControl;
      end;
    end;
end;

function TdmPogodbe.Preveri_DN:Boolean;
begin
  Result := tblPogodbeDN_AI.AsInteger>0;
  if not Result then
    begin
      { narocnik je lahko prazen }
      Result := True;
    end
  else
    begin
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'SELECT DN_AI FROM DN_GL '+
                  'WHERE DN_AI='+IntToStr(tblPogodbeDN_AI.AsInteger)),'dbRecepc');
      Result := not dmSQL.Prazno;
      if not Result then begin
        if Prevedi_prm then
          SplosnaNapaka('Tip gosta ne postoji !')
        else
          SplosnaNapaka('Napaèna številka delovnega naloga !');
        tblPogodbeDN_AI.FocusControl;
      end;
    end;
end;

procedure TdmPogodbe.tblPogodbeNewRecord(DataSet: TDataSet);
begin
  inherited;
  tblPogodbeDAT_VELJ_OD.AsDateTime := Date;
  tblPogodbeDAT_VELJ_DO.AsDateTime := Date+1;
end;

procedure TdmPogodbe.tblPogodbeBeforeEdit(DataSet: TDataSet);
begin
  inherited;
  FPartner_id := tblPogodbePOG_PARTNER_ID.AsInteger;
  F_WEB := tblPogodbeWEB.AsInteger;
  F_ObrTT := tblPogodbeNAC_OBR_TT.AsInteger;
end;

procedure TdmPogodbe.tblPogodbeBeforeInsert(DataSet: TDataSet);
begin
  inherited;
  FPartner_id := 0;
  F_WEB := 0;
  F_ObrTT := ObracunTT_prm;
end;

procedure TdmPogodbe.sqlPogodbeCalcFields(DataSet: TDataSet);
begin
  if (sqlPogodbeSTATUS.AsString='L') OR (sqlPogodbeSTATUS.AsString='C') then begin

    dmSQL.Query('select PROSTOR_ID from ZAKUP '+
                  ' where POGODBA_ID = '+IntToStr(sqlPogodbePOGODBA_ID.AsInteger) +
                    ' and DATUM_OD <= '+FormatSQLDate(Date)+
                    ' and DATUM_DO >= '+FormatSQLDate(Date),'dbRecepc');
      if not dmSQL.Prazno then
        sqlPogodbeSoba.AsInteger := dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger;

  end;
end;

end.
