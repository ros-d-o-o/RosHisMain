unit DataTecajiSQL;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnovaM, Db, Wwquery, Wwdatsrc, Menus, wwidlg, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmTecajiSQL = class(TdmOsnovaM)
    sqlTecaji: TFDQuery;
    sqlTecajnica: TFDQuery;
    dsTecajnica: TwwDataSource;
    dsTecaji: TwwDataSource;
    sqlTecajnicaTECAJNICA_ID: TFloatField;
    sqlTecajnicaTECAJNICABANKE: TStringField;
    sqlTecajnicaDAT_VELJ_OD: TDateTimeField;
    sqlTecajnicaDAT_VELJ_DO: TDateTimeField;
    sqlTecajnicaOPOMBA: TStringField;
    popTecajnica: TPopupMenu;
    sqlTecajiTECAJNICA_ID: TFloatField;
    sqlTecajiVALUTA_ID: TFloatField;
    sqlTecajiEM: TFloatField;
    sqlTecajiNAK_TEC_EFE: TFloatField;
    sqlTecajiNAK_TEC_CEK: TFloatField;
    sqlTecajiSRE_TEC: TFloatField;
    sqlTecajiPRO_TEC_EFE: TFloatField;
    sqlTecajiPRO_TEC_CEK: TFloatField;
    IsciTecaj: TwwLookupDialog;
    sqlTecajiIsci: TFDQuery;
    FloatField1: TFloatField;
    FloatField2: TFloatField;
    FloatField3: TFloatField;
    FloatField4: TFloatField;
    FloatField5: TFloatField;
    FloatField6: TFloatField;
    FloatField7: TFloatField;
    FloatField8: TFloatField;
    sqlTecajiIsciNAZIV: TStringField;
    sqlTecajiIsciOZNAKA: TStringField;
    IsciValuto: TwwLookupDialog;
    sqlValuta: TFDQuery;
    sqlTecajnicaTIP_TECAJNICA: TStringField;
    sqlValutaVALUTA_ID: TFloatField;
    sqlValutaEM: TFloatField;
    sqlValutaOZNAKA: TStringField;
    sqlValutaNAZIV: TStringField;
    sqlValutaTIP_PLACILO_ID: TFloatField;
    procedure DataModuleForm_17Zadnji1Click(Sender: TObject);
    procedure DataModuleForm_17Aktualen1Click(Sender: TObject);
    procedure DataModuleForm_17Podatumu1Click(Sender: TObject);
    procedure DataModuleForm_17Pobanki1Click(Sender: TObject);
    procedure IsciTecajUserButton1Click(Sender: TObject;
      LookupTable: TDataSet);
    procedure IsciTecajUserButton2Click(Sender: TObject;
      LookupTable: TDataSet);
    procedure IsciTecajInitDialog(Dialog: TwwLookupDlg);
    procedure IsciValutoUserButton1Click(Sender: TObject;
      LookupTable: TDataSet);
    procedure IsciValutoUserButton2Click(Sender: TObject;
      LookupTable: TDataSet);
    procedure sqlTecajiNewRecord(DataSet: TDataSet);
    procedure sqlTecajnicaNewRecord(DataSet: TDataSet);
    procedure DataModuleForm_7Potevilki1Click(Sender: TObject);
    procedure dmTecajiSQLCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Function  IsciValutoP(TekocePlacilo:Integer): Boolean;
    Function  BrisiTecajnico(Tecajnica : Integer):Boolean;
    Function  KopiTecajnico(Tecajnica : Integer):Boolean;
    Function  IsciTecajnico(Sort:Integer;Niz:String):Integer;
    Function  IsciTecaji(Sort:Integer;Niz:String):Integer;
    Function  Vrni_tecaj(Pomvaluta:Integer;tip:Integer): double;
    Function  TecajZaDan(Datum:TdateTime;Pomvaluta:Integer;tip:Integer):Double;
    Function  CheckTecaji(Tecajnica : Integer) : Boolean;
    Procedure  CheckTecajnica(Tecajnica : Integer);
    Procedure  CleanTecajnica;
    Function   Vrni_tecajM(Pomvaluta:Integer;tip:Integer): double;
end;

var
  dmTecajiSQL: TdmTecajiSQL;
  Tsort:Integer=0;

implementation

uses
  AppGlob, DataSQL, Globals;

{$R *.DFM}

Function  TdmTecajiSQL.IsciTecajnico(Sort:Integer;Niz:String):Integer;
// TSort in TNiz lahkoinicializiram samo tukaj !, klicem pa ....
var Sqlstavek : String;
Datum_1,Datum_2 : String;
Begin
TSort:=Sort;
//TNiz:=Niz;
if  Sort < 99 then
  if (sort = 2) or (sort = 22) then
    niz:=#39+niz+#39
  else
    niz:=#39+niz+'%'+#39
else begin// numerièna vrednost
  if Sort > 99 then Begin
     niz:=Trim(niz); // check ce je numerièna vrednost ok ==> èe ne PFDe ven
     if niz = '' then niz:='1';
     if not IsNumber(Trim(niz)) then
       if MessageBox(0, 'Vnešena vrednost ni numerièna !', 'Napaka', MB_OK + MB_ICONINFORMATION + MB_SETFOREGROUND) = IDOK then
          exit;
   end;
end;

case sort of    //
//ZADNJA
  0,10: Begin
        DateTimeToString(Datum_1, 'dd.mm.yyyy hh:nn:ss' , now);
        if sqlTecajnica.UpdateOptions.RequestLive then sqlTecajnica.UpdateOptions.RequestLive:=False;
        Sqlstavek:='SELECT TECAJNICA.TECAJNICA_ID,TECAJNICA.TECAJNICABANKE, TECAJNICA.DAT_VELJ_OD, TECAJNICA.DAT_VELJ_DO, OPOMBA,TIP_TECAJNICA FROM TECAJNICA WHERE '+
                'DAT_VELJ_OD = (SELECT MAX(DAT_VELJ_OD) FROM TECAJNICA WHERE DAT_VELJ_OD <= To_Date('+#39 +Datum_1+ #39+','+#39+'DD.MM.YYYY HH24:MI:SS'+#39+'))';
//                'DAT_VELJ_OD = (SELECT MAX(DAT_VELJ_OD) FROM TECAJNICA WHERE DAT_VELJ_OD <= TO_DATE(SYSDATE))';
       end;
       //AKTUALNA DNEVNA
  1,11: Begin
        if sqlTecajnica.UpdateOptions.RequestLive then sqlTecajnica.UpdateOptions.RequestLive:=False;
        Sqlstavek:='SELECT TECAJNICA.TECAJNICA_ID,TECAJNICA.TECAJNICABANKE, TECAJNICA.DAT_VELJ_OD, TECAJNICA.DAT_VELJ_DO, OPOMBA,TIP_TECAJNICA FROM TECAJNICA WHERE '+
                'TECAJNICA_ID>=(SELECT MAX(TECAJNICA_ID) FROM TECAJNICA)';
        end;
  //ZA NEK DAN - PARAMETER NIZ
  2,22: Sqlstavek:='SELECT TECAJNICA.TECAJNICA_ID,TECAJNICA.TECAJNICABANKE, TECAJNICA.DAT_VELJ_OD, TECAJNICA.DAT_VELJ_DO, OPOMBA,TIP_TECAJNICA FROM TECAJNICA WHERE '+
                'DAT_VELJ_OD LIKE TO_DATE('+niz+','+#39+'DD.MM.YYYY'+#39+')';

// BANÈNA - PARAMETER NIZ
  3,33: Sqlstavek:='SELECT TECAJNICA.TECAJNICA_ID,TECAJNICA.TECAJNICABANKE, TECAJNICA.DAT_VELJ_OD, TECAJNICA.DAT_VELJ_DO, OPOMBA,TIP_TECAJNICA FROM TECAJNICA WHERE '+
                'TECAJNICABANKE LIKE '+niz+'ORDER BY TECAJNICABANKE';
// po id - PARAMETER NIZ
  100: Sqlstavek:='SELECT TECAJNICA.TECAJNICA_ID,TECAJNICA.TECAJNICABANKE, TECAJNICA.DAT_VELJ_OD, TECAJNICA.DAT_VELJ_DO, OPOMBA,TIP_TECAJNICA FROM TECAJNICA WHERE '+
                'TECAJNICA_ID LIKE '+niz+'ORDER BY TECAJNICA_ID';
  101: Begin
        if not sqlTecajnica.UpdateOptions.RequestLive then sqlTecajnica.UpdateOptions.RequestLive:=True;
        Sqlstavek:='SELECT * FROM TECAJNICA WHERE TECAJNICA_ID ='+niz;
       end;
  end;    //caseÿ
  if sqlTecajnica.Active then
      sqlTecajnica.Close;
  sqlTecajnica.SQL.Clear;
  sqlTecajnica.SQL.Text:=SQLstavek;
  try
    sqlTecajnica.prepare;
    sqlTecajnica.Open;
    Result:=sqlTecajnica.FieldByName('TECAJNICA_ID').AsInteger;
  except
  end;
  //èe je parameter se tecaj potem
  if Sort >= 10 then data(sqlTecaji,6);
End;

Function  TdmTecajiSQL.IsciTecaji(Sort:Integer;Niz:String):Integer;
// TSort in TNiz lahkoinicializiram samo tukaj !, klicem pa ....
var Sqlstavek : String;
Begin
TSort:=Sort;
//TNiz:=Niz;
if  Sort < 99 then
  if (sort = 2) or (sort = 22) then
    niz:=#39+niz+#39
  else
    niz:=#39+niz+'%'+#39
else begin// numerièna vrednost
  if Sort > 99 then Begin
     niz:=Trim(niz); // check ce je numerièna vrednost ok ==> èe ne PFDe ven
     if niz = '' then niz:='1';
     if not IsNumber(Trim(niz)) then
       if MessageBox(0, 'Vnešena vrednost ni numerièna !', 'Napaka', MB_OK + MB_ICONINFORMATION + MB_SETFOREGROUND) = IDOK then
          exit;
   end;
end;

case sort of    //
  0: Sqlstavek:='SELECT A.VALUTA_ID, B.NAZIV, B.OZNAKA,A.EM, A.NAK_TEC_EFE, A.NAK_TEC_CEK,A.SRE_TEC, A.PRO_TEC_EFE, A.PRO_TEC_CEK,A.TECAJNICA_ID '+
  'FROM TECAJ A, VALUTA B WHERE A.TECAJNICA_ID=:TECAJNICA_ID AND A.VALUTA_ID=B.VALUTA_ID '+
  'ORDER BY A.VALUTA_ID';
  1: Sqlstavek:='SELECT A.VALUTA_ID, B.NAZIV, B.OZNAKA,A.EM, A.NAK_TEC_EFE, A.NAK_TEC_CEK,A.SRE_TEC, A.PRO_TEC_EFE, A.PRO_TEC_CEK,A.TECAJNICA_ID '+
  'FROM TECAJ A, VALUTA B WHERE A.TECAJNICA_ID=:TECAJNICA_ID AND A.VALUTA_ID=B.VALUTA_ID '+
  'ORDER BY B.OZNAKA';
  2: Sqlstavek:='SELECT A.VALUTA_ID, B.NAZIV, B.OZNAKA,A.EM, A.NAK_TEC_EFE, A.NAK_TEC_CEK,A.SRE_TEC, A.PRO_TEC_EFE, A.PRO_TEC_CEK,A.TECAJNICA_ID '+
  'FROM TECAJ A, VALUTA B WHERE A.TECAJNICA_ID=:TECAJNICA_ID AND A.VALUTA_ID=B.VALUTA_ID '+
  'ORDER BY B.NAZIV';
  end;    //caseÿ
  if sqlTecajiIsci.Active then
      sqlTecajiIsci.Close;
  sqlTecajiIsci.SQL.Clear;
  sqlTecajiIsci.SQL.Text:=SQLstavek;
  try
    sqlTecajiIsci.prepare;
    sqlTecajiIsci.Open;
    Result:=sqlTecajiIsci.FieldByName('VALUTA_ID').AsInteger;
  except
  end;
End;


Function TdmTecajiSql.TecajZaDan(Datum:TdateTime;Pomvaluta:Integer;tip:Integer): double;
{Funkcija vrne aktualne teèaj v obdobju za posamezno valuto}
var Datum_1 : String;
begin
     try
     DateTimeToString(Datum_1, 'dd.mm.yyyy',Datum);
     dmTecajiSql.IsciTecajnico(22,Datum_1);
     if sqlTecaji.Locate('VALUTA_ID',Pomvaluta,[]) then Begin
     case tip of
          1 : Result := sqlTecajiNAK_TEC_EFE.AsFloat;
          2 : Result := sqlTecajiNAK_TEC_CEK.AsFloat;
          3 : Result := sqlTecajiSRE_TEC.AsFloat;
          4 : Result := sqlTecajiPRO_TEC_EFE.AsFloat;
          5 : Result := sqlTecajiPRO_TEC_CEK.AsFloat;
          else  Result:=0
    end;
    end
    else Result:=0;
    except
    end;
    data(sqlTecaji,7);
    data(sqlTecajnica,7);
end;

Function TdmTecajiSql.Vrni_tecajM(Pomvaluta:Integer;tip:Integer): double;
{Funkcija vrne aktualne teèaj v obdobju za posamezno valuto}
begin
     try
     //timer poglej spremembe ? teèajnice
     dmTecajiSql.IsciTecajnico(10,'');
     if sqlTecaji.Locate('VALUTA_ID',Pomvaluta,[]) then Begin
     case tip of
          1 : Result := sqlTecajiNAK_TEC_EFE.AsFloat/sqlTecajiEM.AsFloat;
          2 : Result := sqlTecajiNAK_TEC_CEK.AsFloat/sqlTecajiEM.AsFloat;
          3 : Result := sqlTecajiSRE_TEC.AsFloat/sqlTecajiEM.AsFloat;
          4 : Result := sqlTecajiPRO_TEC_EFE.AsFloat/sqlTecajiEM.AsFloat;
          5 : Result := sqlTecajiPRO_TEC_CEK.AsFloat/sqlTecajiEM.AsFloat;
          else  Result:=0
    end;
    end
    else Result:=0;
    except
    end;
    data(sqlTecaji,7);
    data(sqlTecajnica,7);
end;

Function TdmTecajiSql.Vrni_tecaj(Pomvaluta:Integer;tip:Integer): double;
{Funkcija vrne aktualne teèaj v obdobju za posamezno valuto}
VAR ST:STRING;
begin
ST:='SELECT TECAJNICA_ID, VALUTA_ID, EM, NAK_TEC_EFE, NAK_TEC_CEK,SRE_TEC, PRO_TEC_EFE, PRO_TEC_CEK '+
'FROM TECAJ WHERE TECAJNICA_ID = '+IntToStr(TekocaTecajnica)+' AND VALUTA_ID = '+IntToStr(Pomvaluta);
     try
     dmSql.Query(ST,'DBRECEPC');
     if not dmSql.Prazno then Begin
     case tip of
          1 : Result := dmSql.sql.FieldByName('NAK_TEC_EFE').AsFloat/dmSql.sql.FieldByName('EM').AsFloat;
          2 : Result := dmSql.sql.FieldByName('NAK_TEC_CEK').AsFloat/dmSql.sql.FieldByName('EM').AsFloat;
          3 : Result := dmSql.sql.FieldByName('SRE_TEC').AsFloat/dmSql.sql.FieldByName('EM').AsFloat;
          4 : Result := dmSql.sql.FieldByName('PRO_TEC_EFE').AsFloat/dmSql.sql.FieldByName('EM').AsFloat;
          5 : Result := dmSql.sql.FieldByName('PRO_TEC_CEK').AsFloat/dmSql.sql.FieldByName('EM').AsFloat;
          else  Result:=0
    end;
    end
    else Result:=0;
    except
    end;
end;


{
Sql za aktualni dnevni teèaj - kalkulacije
SELECT TECAJNICA_ID, VALUTA_ID, EM, NAK_TEC_EFE, NAK_TEC_CEK,
SRE_TEC, PRO_TEC_EFE, PRO_TEC_CEK
FROM TECAJ
WHERE TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FROM TECAJNICA
WHERE DAT_VELJ_OD <=SYSDATE)

Master detail z tecajnico (Datasource=dsTecajnica)
SELECT TECAJNICA_ID, VALUTA_ID, EM, NAK_TEC_EFE, NAK_TEC_CEK,
SRE_TEC, PRO_TEC_EFE, PRO_TEC_CEK
FROM TECAJ
WHERE TECAJNICA_ID=TECAJNICA_ID

Mešano :
SELECT TECAJNICA.TECAJNICA_ID,TECAJNICA.TECAJNICABANKE, TECAJNICA.DAT_VELJ_OD, TECAJNICA.DAT_VELJ_DO,
TECAJ.TECAJNICA_ID, TECAJ.VALUTA_ID, TECAJ.EM, TECAJ.NAK_TEC_EFE, TECAJ.NAK_TEC_CEK,
TECAJ.SRE_TEC, TECAJ.PRO_TEC_EFE, TECAJ.PRO_TEC_CEK
FROM TECAJ, TECAJNICA
WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND
TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FROM TECAJNICA
WHERE DAT_VELJ_OD <=SYSDATE)

Menjalnica :
Teèajnica lahko velja od ure do ure npr datum-1 od 13:00 do datum 13:00
Vnašamo lahko teèajnico, ki velja za dan 13:00 naprej
Za preraèune, uporaba datumov iz nekega obdobja
Devizne razlike

}

procedure TdmTecajiSQL.DataModuleForm_17Zadnji1Click(Sender: TObject);
begin
  inherited;
  Tsort:=1;
end;

procedure TdmTecajiSQL.DataModuleForm_17Aktualen1Click(Sender: TObject);
begin
  inherited;
  Tsort:=0;
end;

procedure TdmTecajiSQL.DataModuleForm_17Podatumu1Click(Sender: TObject);
begin
  inherited;
  Tsort:=2;
end;

procedure TdmTecajiSQL.DataModuleForm_17Pobanki1Click(Sender: TObject);
begin
  inherited;
  Tsort:=3;
end;

procedure TdmTecajiSQL.IsciTecajUserButton1Click(Sender: TObject;
  LookupTable: TDataSet);
begin
  inherited;
  IsciTecaji(1,'');
  with (Sender as TwwLookupDlg) do Begin
    wwKeyCombo1.PrimaryKeyName:='OZNAKA';
    wwIncrementalSearch1.SearchField:='OZNAKA';
    wwIncrementalSearch1.SetFocus;
  END;
end;

procedure TdmTecajiSQL.IsciTecajUserButton2Click(Sender: TObject;
  LookupTable: TDataSet);
begin
  inherited;
  IsciTecaji(2,'');
  with (Sender as TwwLookupDlg) do Begin
    wwKeyCombo1.PrimaryKeyName:='NAZIV';
    wwIncrementalSearch1.SearchField:='NAZIV';
    wwIncrementalSearch1.SetFocus;
  END;
end;

procedure TdmTecajiSQL.IsciTecajInitDialog(Dialog: TwwLookupDlg);
begin
  inherited;
{  with (Dialog as TwwLookupDlg) do Begin
    wwKeyCombo1.InitCombo;
    wwKeyCombo1.ShowAllIndexes:=True;
    wwKeyCombo1.PrimaryKeyName:='OZNAKA';
  end;
  with (Dialog as TwwLookupDlg) do Begin
    wwKeyCombo1.PrimaryKeyName:='OZNAKA';
    wwIncrementalSearch1.SearchField:='OZNAKA';
  END;
}
end;

procedure TdmTecajiSQL.IsciValutoUserButton1Click(Sender: TObject;
  LookupTable: TDataSet);
begin
  inherited;
  with (Sender as TwwLookupDlg) do Begin
    wwKeyCombo1.PrimaryKeyName:='OZNAKA';
    wwIncrementalSearch1.SearchField:='OZNAKA';
    wwIncrementalSearch1.SetFocus;
  END;

end;

procedure TdmTecajiSQL.IsciValutoUserButton2Click(Sender: TObject;
  LookupTable: TDataSet);
begin
  inherited;
  with (Sender as TwwLookupDlg) do Begin
    wwKeyCombo1.PrimaryKeyName:='NAZIV';
    wwIncrementalSearch1.SearchField:='NAZIV';
    wwIncrementalSearch1.SetFocus;
  END;
end;

Function TdmTecajiSQL.IsciValutoP(TekocePlacilo:Integer): Boolean;
Begin
  Data(sqlValuta,7);
  if TekocePlacilo = 1 then Begin
  //èeki
    sqlValuta.sql.clear;
    sqlValuta.sql.add('SELECT VALUTA_ID, EM, OZNAKA, NAZIV, TIP_PLACILO_ID FROM VALUTA WHERE TIP_PLACILO_ID=2');
    Data(sqlValuta,6);
  end
  else Begin
    sqlValuta.sql.clear;
    sqlValuta.sql.add('SELECT VALUTA_ID, EM, OZNAKA, NAZIV, TIP_PLACILO_ID FROM VALUTA WHERE TIP_PLACILO_ID=1');
    Data(sqlValuta,6);
  end;
  if IsciValuto.Execute then
     Result:=True
  else
     Result:=False;
end;

procedure TdmTecajiSQL.sqlTecajiNewRecord(DataSet: TDataSet);
begin
  inherited;
  sqlTecajiTecajnica_id.AsInteger:=sqlTecajnicaTecajnica_id.AsInteger;
end;

procedure TdmTecajiSQL.sqlTecajnicaNewRecord(DataSet: TDataSet);
begin
  inherited;
  dmSql.Query('SELECT MAX(TECAJNICA_ID) AS MAXT FROM TECAJNICA','DBRECEPC');
  sqlTecajnicaTECAJNICA_ID.AsInteger:=dmSql.sql.FieldByName('MAXT').AsInteger+1;
  sqlTecajnicaTIP_TECAJNICA.AsString:='I';
  sqlTecajnicaTECAJNICABANKE.AsString:='B - '+sqlTecajnicaTECAJNICA_ID.AsString;
  sqlTecajnicaDAT_VELJ_OD.AsDateTime:=now;
  sqlTecajnicaDAT_VELJ_DO.AsDateTime:=now+1;
end;

Function  TdmTecajiSQL.KopiTecajnico(Tecajnica : Integer):Boolean;
var Poms:Integer;
    buffer : array[0..1000] of Char;
    St:String;
    Nekaj : Boolean; // da ima telajnica pri kopiranju vsaj 1 tecaj
Begin
sqlTecajnica.Database.StartTransaction;
try
dmSql.query('SELECT * FROM TECAJNICA WHERE TECAJNICA_ID='+IntToStr(Tecajnica),'DBRECEPC');
if not dmSql.Prazno then Begin
   dmSql.SQL.GetCurrentRecord(Buffer);
   sqlTecajnica.UpdateOptions.RequestLive:=True;
   IsciTecajnico(101,IntToStr(Tecajnica));
   Data(sqlTecajnica,1);
   poms:=sqlTecajnica.FieldByName('Tecajnica_id').AsInteger;
   move(Buffer, sqlTecajnica.ActiveBuffer[0],sqlTecajnica.RecordSize);
   sqlTecajnica.FieldByName('Tecajnica_id').AsInteger:=poms;
   sqlTecajnica.FieldByName('DAT_VELJ_OD').AsDateTime:=now;
   sqlTecajnica.FieldByName('DAT_VELJ_DO').AsDateTime:=now+1;
   Nekaj:=False;
   try
     Data(sqlTecajnica,4);
   except
     Data(sqlTecajnica,5);
   end;
   sqlTecajnica.UpdateOptions.RequestLive:=False;
   IsciTecajnico(101,IntToStr(Poms));
   st:='SELECT VALUTA_ID, EM, NAK_TEC_EFE, NAK_TEC_CEK,SRE_TEC, PRO_TEC_EFE, PRO_TEC_CEK,TECAJNICA_ID '+
   ' FROM TECAJ WHERE TECAJNICA_ID='+IntToStr(Tecajnica);
   dmSql.query(St,'DBRECEPC');
   if not dmSql.Prazno then Begin
      While not dmSql.sql.eof do Begin
         dmSql.SQL.GetCurrentRecord(Buffer);
         Data(sqlTecaji,1);
         move(Buffer, sqlTecaji.ActiveBuffer[0],sqlTecaji.RecordSize);
         sqlTecaji.FieldByName('Tecajnica_id').AsInteger:=poms;
         Data(sqlTecaji,4);
         Nekaj:=True;
         dmSql.sql.next;
      end; //while
   end; // if prazno 2.
end; // if prazno 1.
if not nekaj then ShowMessage('Kopirala se je taèjnica brez taèajev !');
sqlTecajnica.Database.Commit;
except
   sqlTecajnica.Database.Rollback;
end;
End;

procedure TdmTecajiSQL.DataModuleForm_7Potevilki1Click(Sender: TObject);
begin
  inherited;
  Tsort:=101;
end;

Function TdmTecajiSql.BrisiTecajnico(Tecajnica : Integer):Boolean;
Begin
  sqlTecajnica.Database.StartTransaction;
  try
    dmSql.Exec('DELETE FROM TECAJNICA WHERE TECAJNICA_ID='+IntToStr(Tecajnica),'DBRECEPC');
    dmSql.Exec('DELETE FROM TECAJ WHERE TECAJNICA_ID='+IntToStr(Tecajnica),'DBRECEPC');
    sqlTecajnica.Database.Commit;
  except
    sqlTecajnica.Database.Rollback;
  end;
end;

Procedure  TdmTecajiSql.CleanTecajnica;
var
st:String;
Begin
  st:='DELETE FROM TECAJNICA where TECAJNICA_ID NOT in (select tecajnica_id from TECAJ)';
  dmSql.Exec(st,'DBRECEPC');
End;

Procedure  TdmTecajiSql.CheckTecajnica(Tecajnica : Integer);
var
st:String;
Begin
  if (Tecajnica=0) or (Tecajnica=Null) then Begin
      st:='SELECT TECAJNICA.TECAJNICA_ID,TECAJNICA.TECAJNICABANKE, TECAJNICA.DAT_VELJ_OD, TECAJNICA.DAT_VELJ_DO, OPOMBA,TIP_TECAJNICA '+
      'FROM TECAJNICA WHERE DAT_VELJ_OD >= TO_DATE(SYSDATE)';
     dmSql.Query(st,'DBRECEPC');
     Tecajnica:=dmSql.sql.FieldByName('TECAJNICA_ID').AsInteger;
  end;
  dmSQL.Query('SELECT COUNT(TECAJNICA_ID) as STTEC FROM TECAJ WHERE TECAJNICA_ID = '+IntToStr(Tecajnica),'DBRECEPC');
  if dmSQL.sql.FieldByName('STTEC').AsInteger < 1 then
     ShowMessage('Za teèajnico št. '+IntToStr(Tecajnica)+' ne obstajajo teèaji !');
End;

function TdmTecajiSql.CheckTecaji(Tecajnica : Integer) : Boolean;
{primerja listo valut in vnešenih teèajev ==> izpiše tiste valute, kjer ni vnešenega teèaja}
VAR Tvaluta:Integer;
  st:string;
Begin
  if (Tecajnica=0) or (Tecajnica=Null) then Begin
      st:='SELECT TECAJNICA.TECAJNICA_ID,TECAJNICA.TECAJNICABANKE, TECAJNICA.DAT_VELJ_OD, TECAJNICA.DAT_VELJ_DO, OPOMBA,TIP_TECAJNICA '+
      'FROM TECAJNICA WHERE DAT_VELJ_OD >= TO_DATE(SYSDATE)';
     dmSql.Query(st,'DBRECEPC');
     Tecajnica:=dmSql.sql.FieldByName('TECAJNICA_ID').AsInteger;
  end;
  Result:=True;
  Data(sqlValuta,6);
  while not sqlValuta.eof do begin
    Tvaluta:=sqlValuta.FieldByName('VALUTA_ID').AsInteger;
    dmSql.Query('SELECT VALUTA_ID FROM TECAJ WHERE VALUTA_ID = '+IntToStr(Tvaluta)+' AND TECAJNICA_ID = '+IntToStr(Tecajnica),'DBRECEPC');
    if dmSql.prazno then Begin
        ShowMessage(IntToStr(Tvaluta)+' - manjka za teèajnico '+IntToStr(Tecajnica));
        Result:=False;
    end;
    sqlValuta.next;
  end;    //while
end;    //function


procedure TdmTecajiSQL.dmTecajiSQLCreate(Sender: TObject);
begin
  inherited;
  TekocaTecajnica:=IsciTecajnico(0,'');
  Data(dmTecajiSQL.sqlTecajnica,7);
end;

end.
