unit UnitPyTVToRec;

interface

  function VpisiPyTVToRec(Soba,Kolicina : Integer) : boolean;

  procedure InicializirajParametre;

implementation
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DataSQL,
   ExtCtrls,IniFiles,appglob;

var
  TekociObrat_prm,SifraPyTV_prm : Integer;
  VhodJeVrednost_prm : boolean; 


function VpisiPyTVToRec(Soba,Kolicina : Integer) : boolean;
const
  IND_CENIK = 999999;
  SifraTolar = 705;

  Prostor  = 1;
  Obroki   = 2;
  Bivanje  = 3;
  Dajatve  = 4;
  Dodatne  = 5;
  Zdr_stor = 6;

var
  TmpSQL : TdmSQL;
  Prijava_id,Obrat_id,Soba_id,Cenik_ai : LongInt;
  CenaPyTV : Double;


  function CenaStoritveNaDan(Pog,ObratID,Vrsta,Stor,Valuta : LongInt;
                             Datum : TDateTime;
                             var CenikAI : LongInt) : Double;
  begin
    Result := 0;
    CenikAI := 0;

    try
      TmpSQL.Query('select CENIK_VR.CENA as CENA,CENIK.CENIK_AI from CENIK_VR,CENIK ' +
                  ' where CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI' +
                    ' and CENIK_VR.VALUTA_ID = '+IntToStr(Valuta)+
                    ' and CENIK.POGODBA_ID = '+IntToStr(Pog)+
                    ' and CENIK.OBRAT_ID = ' +IntToStr(ObratID)+
                    ' and CENIK.VRSTA_STORITVE = ' +IntToStr(Vrsta)+
                    ' and CENIK.STORITEV_ID = ' +IntToStr(Stor)+
                    ' and CENIK.DAT_VELJ_OD = (select MAX(DAT_VELJ_OD) from CENIK'+
                                              ' where DAT_VELJ_OD <='+FormatSQLDate(Datum)+
                                                ' and OBRAT_ID='+IntToStr(ObratID)+
                                                ' and POGODBA_ID='+IntToStr(Pog)+')', 'dbRecepc');

      if (not TmpSQL.Prazno) then begin
        Result := TmpSQL.SQL.FieldByName('CENA').AsFloat;
        CenikAI := TmpSQL.SQL.FieldByName('CENIK_AI').AsInteger;
      end;
    except
    end;
  end;


  function VpisStoritveGostuOK(PrijavaID,ObratID,Vrsta,Storitev,CenikAI : LongInt;
                               Kolicina : LongInt; CenaStor : Double;
                               Racun,Izvor : LongInt) : boolean;
  var
    Pozicija,ObracStor : LongInt;
    Sedaj : TDateTime;
    CenaStor_str : string;

    function NovaPozicija  : Integer;
    begin
      Result := 1;
      TmpSQL.Query('select Max(PREMESTITEV_ID) as POZICIJA from PREMESTITEV'+
                  ' where PRIJAVA_ID='+IntToStr(PrijavaID), 'DBRECEPC');

      if (not TmpSQL.Prazno) AND
         (TmpSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then
        Result := TmpSQL.SQL.FieldByName('POZICIJA').AsInteger + 1;
    end;

    function NacinObracunaStoritve : LongInt;
    begin
      Result := 0;
      TmpSQL.Query('select TIP_GOST.NAC_OBR_STORITEV from TIP_GOST,PRIJAVA'+
                  ' where TIP_GOST.TIP_GOST_ID = PRIJAVA.TIP_GOST_ID'+
                    ' and PRIJAVA.OBRAT_ID = '+IntToStr(ObratID)+
                    ' and PRIJAVA.PRIJAVA_ID = '+IntToStr(PrijavaID), 'DBRECEPC');

      if (not TmpSQL.Prazno) then
        Result := TmpSQL.SQL.FieldByName('NAC_OBR_STORITEV').AsInteger;
    end;

  begin
    Result := false;

    try
      ObracStor := NacinObracunaStoritve;
      Sedaj := Now;
      str(CenaStor:13:2,CenaStor_str);
      Pozicija := NovaPozicija;

      TmpSQL.Exec('insert into PREMESTITEV '+
                 '(PRIJAVA_ID,PREMESTITEV_ID,OBRAT_ID,STATUS,PRIJAVLJEN,IZPIS_DANE,NAC_OBR_STORITEV,'+
                  'DAT_ZAC,DAT_KON,VRSTA_PROSTORA,VRSTA_STORITVE,STORITEV_ID,CENIK_AI,'+
                  'KOLICINA,VALUTA_ID,CENA_SIT,CENA_VLT,POGODBA_ID,OSEBA_ID) '+
                 'values ('+IntToStr(PrijavaID)+','+
                            IntToStr(Pozicija)+','+
                            IntToStr(ObratID)+','+
                            #39+'N'+#39+',' + #39+'D'+#39+',' + '0' +','+
                            IntToStr(ObracStor)+','+
                            FormatSQLDateTime(Sedaj)+','+
                            FormatSQLDateTime(Sedaj)+','+
                           '0' +','+
                            IntToStr(Vrsta)+','+
                            IntToStr(Storitev)+','+
                            IntToStr(CenikAI)+','+
                            IntToStr(Kolicina)+','+
                           '705' +','+
                            CenaStor_str+','+
                           '0' +','+
                            IntToStr(Racun)+','+
                            IntToStr(Izvor)+')', 'DBRECEPC');
      Result := true;
    except
    end;
  end;


  procedure PostaviPrijavoGosta;
  begin
    try
      TmpSQL.Query('select PRIJAVA_ID from PREMESTITEV '+
                    'where OBRAT_ID = '+IntToStr(Obrat_id)+
                     ' and VRSTA_STORITVE = 3'+
                     ' and PRIJAVLJEN = '+#39+'D'+#39+
                     ' and STATUS = '+#39+'A'+#39+
                     ' and PROSTOR_ID = '+IntToStr(Soba_id), 'DBRECEPC');

      if (not TmpSQL.Prazno) AND
         (TmpSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger<>0) then
        Prijava_id := TmpSQL.SQL.FieldByName('PRIJAVA_ID').AsInteger;
    except
    end;
  end;

begin
  TmpSQL := TdmSQL.Create(nil);

  Result := false;
  Obrat_id   := 0;
  Soba_id    := 0;
  Prijava_id := 0;


  Obrat_id   := TekociObrat_prm;
  Soba_id := Soba;

  if Soba_id<>0 then
    PostaviPrijavoGosta;

  if (Prijava_id<>0) then begin
    if VhodJeVrednost_prm then begin
      CenaPyTV := Kolicina;
      Kolicina := 1;
    end
    else begin
      CenaPyTV := CenaStoritveNaDan(IND_CENIK,Obrat_id,Dodatne,SifraPyTV_prm,SifraTolar,
                                    Date, Cenik_ai);
    end;

    Result := VpisStoritveGostuOK(Prijava_id,Obrat_id,Dodatne,SifraPyTV_prm,
                                  Cenik_ai,Kolicina,CenaPyTV,IND_CENIK,0);

  end;
end;


procedure InicializirajParametre;
begin
  TekociObrat_prm   := 1;
  SifraPyTV_prm     := 1;

  if IniFileName<>'' then
    with TIniFile.Create(IniFileName) do begin

      TekociObrat_prm     := ReadInteger('PARAMETRI','TekociObrat', 1);
      SifraPyTV_prm       := ReadInteger('PARAMETRI','SIFRA PyTV', 1);
      VhodJeVrednost_prm  := ReadString('PARAMETRI','VHOD JE VREDNOST','0') = '1';

      Free;
    end;
end;
end.
