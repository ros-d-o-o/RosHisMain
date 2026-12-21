unit DataReta;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,stdctrls,DataSQL,DB;

type
  TdmReta = class(TDataModule)
    procedure dmRetaCreate(Sender: TObject);
    procedure dmRetaDestroy(Sender: TObject);
  private
    AI : Integer;
    S_T :TdateTime;
    FTimeOut : Integer;
    MojDmSQL : TDmSQL;
    Reta_Error_Msg_Dir : String;
    Fajl    : TStringList;
    File_ART, File_BON, File_PAY, File_NBON : String;
    Function Izbrisi_Prepovedane_Znake(S:String):String;
    Function CSV(U : Array Of String):String;
    procedure Delay(msecs:integer;Wait:Boolean);
    Function Novi_AI : String;
    Function Trenuten_AI : String;
    Procedure TimeOutStart;
    Function TimeOut:Boolean;
    { Private declarations }
    Function Poslji_PAY(Racun_id:Integer;Storno:Boolean) : Boolean;
    Function Poslji_CMD(Cmd:String;Znesek:Double;Tekst : String) : Boolean;
    Function Flag:String;
    Function Poslji_ART(Cenik_ID:Integer) : Boolean;
    Function Poslji_BON(Racun_id:Integer;Storno:Boolean) : Boolean;
    Function Poslji_NBON(Racun_id:Integer;Storno:Boolean) : Boolean;
    Function Poslji_TXT(Tekst :String) : Boolean;
    Function Vrednost_Polja(Tabela : TDataSet;Ime_Polja:String):String;
    Function Zatvori_Dan:Boolean;
  public
//    To_Fp   : String;
//    From_Fp : String;
    Function Natisni_Racun(Racun_id:Integer;Storno:Boolean) : Boolean;
    Function Poslji_Cenik(Cenik_ID:Integer):Boolean;
    Function Zakljucni_Obracun:Boolean;
    Function Tiskam_Na_Reto(Racun_ID:Integer):Boolean;
    Function Tiskam_Na_POS(Racun_ID:Integer):Boolean;
    { Public declarations }
  end;

var
  dmReta: TdmReta;

  To_Reta                         : String ='C:\Reta\Lnk_exch\To_FP\';
  From_Reta                       : String ='C:\Reta\Lnk_exch\From_FP\';

Const Na_Reta_Tiskalnik_Tiska_Kasa : Boolean = True;
implementation

uses StrFunc, INiFIles, AppGlob, KasaVariable, MyDialog;

{$R *.DFM}
Function TdmReta.Tiskam_Na_POS(Racun_ID:Integer):Boolean;
Var Inkaso, NeInkaso : Boolean;
 Begin
    MojDmSQL.Query(' SELECT SUM(A.DELNI_ZNESEK*DECODE(B.INKASO,1,1,0)) AS INKASO, '+
                   ' SUM(A.DELNI_ZNESEK*DECODE(B.INKASO,1,0,1)) AS NEINKASO '+
                   ' FROM RACPLACI A, NACPLAC B '+
                   ' WHERE A.PLACILO_ID=B.PLACILO_ID '+
                   ' AND A.RACUN_ID='+IntToStr(Racun_ID),'GASTRO');
    Inkaso   :=  MojDmSQL.SQL.FieldByName('INKASO').AsFloat <> 0;
    NeInkaso :=  MojDmSQL.SQL.FieldByName('NEINKASO').AsFloat <> 0;
    If NeInkaso Then
     Begin
      Result := NeFiskalni_Boni_Na_POS;
     End Else
     Begin
      Result := Fiskalni_Boni_Na_POS;
     End;
 End;

Function TdmReta.Tiskam_Na_Reto(Racun_ID:Integer):Boolean;
Var Inkaso, NeInkaso : Boolean;
 Begin
    MojDmSQL.Query(' SELECT SUM(A.DELNI_ZNESEK*DECODE(B.INKASO,1,1,0)) AS INKASO, '+
                   ' SUM(A.DELNI_ZNESEK*DECODE(B.INKASO,1,0,1)) AS NEINKASO '+
                   ' FROM RACPLACI A, NACPLAC B '+
                   ' WHERE A.PLACILO_ID=B.PLACILO_ID '+
                   ' AND A.RACUN_ID='+IntToStr(Racun_ID),'GASTRO');
    Inkaso   :=  MojDmSQL.SQL.FieldByName('INKASO').AsFloat <> 0;
    NeInkaso :=  MojDmSQL.SQL.FieldByName('NEINKASO').AsFloat <> 0;
    If NeInkaso Then
     Begin
      Result := NeFiskalni_Boni_Na_Reta;
     End Else
     Begin
      Result := Fiskalni_Boni_Na_Reta;
     End;
 End;

Function TdmReta.Zakljucni_Obracun:Boolean;
 Begin
  Zatvori_Dan;
 End;

Function TdmReta.Poslji_Cenik(Cenik_ID:Integer):Boolean;
 Begin
  Poslji_Art(Cenik_ID);
 End;

Function TdmReta.Flag:String;
Var r : String;
 Begin
  R := DateTimeToStr(Now);
  Replace(R,'/','-',False);
  Replace(R,'\','-',False);
  Replace(R,':','-',False);
  Replace(R,'*','-',False);
  Replace(R,'"','-',False);
  Replace(R,'?','-',False);
  Result := R;
 End;

Function TdmReta.Vrednost_Polja(Tabela : TDataSet;Ime_Polja:String):String;
 Begin
  Try
   Result := Trim(Tabela.FieldByName(Ime_Polja).AsString);
   vvPiko(Result);
  Except
   Result := '';
  End;
  //
 End;

Function TdmReta.Natisni_Racun(Racun_id:Integer;Storno:Boolean) : Boolean;
Var Inkaso,NeInkaso : Boolean;

 Begin
 If Na_Reta_Tiskalnik_Tiska_Kasa Then
  Begin
   If Storno Then
    Begin
     Result := False;
     Exit;
    End;


    MojDmSQL.Query(' SELECT SUM(A.DELNI_ZNESEK*DECODE(B.INKASO,1,1,0)) AS INKASO, '+
                   ' SUM(A.DELNI_ZNESEK*DECODE(B.INKASO,1,0,1)) AS NEINKASO '+
                   ' FROM RACPLACI A, NACPLAC B '+
                   ' WHERE A.PLACILO_ID=B.PLACILO_ID '+
                   ' AND A.RACUN_ID='+IntToStr(Racun_ID),'GASTRO');
    Inkaso   :=  MojDmSQL.SQL.FieldByName('INKASO').AsFloat <> 0;
    NeInkaso :=  MojDmSQL.SQL.FieldByName('NEINKASO').AsFloat <> 0;
    If Not(Inkaso) And Not(NeInkaso) Then
     Begin
      VRedu('Raèun še ni plaèan!');
      Result := False;
      Exit;
     End Else
    If Inkaso And NeInkaso Then
     Begin
      VRedu('Napaèna kombinacija plaèil!');
      Result := False;
      Exit;
     End Else
    If NeInkaso Then
     Begin
      Result := Poslji_NBON(racun_ID,Storno); //NEFISKALNI RAÈUN
     End Else
      Result := Poslji_BON(racun_ID,Storno);  //FISKALNI RAÈUN
  End Else
  Begin
   //IGOR tukaj napiši svojo kontrolo za FISKALNE in NEFISKALNE raèune
  End;
 End;

Function TdmReta.Zatvori_Dan:Boolean;
 Begin
  Poslji_CMD('90',0,'');

  If FileExists(From_Reta+'ZETUJ_OK.TXT') Then
   Begin
    Result := True;
    DeleteFile(From_Reta+'ZETUJ_OK.TXT');
   End Else
   Begin
    Result := False;
    DeleteFile(From_Reta+'ZETUJ_NE.TXT');
   End;

 End;

Procedure TdmReta.TimeOutStart;
 Begin
  S_T := Now;
 End;

Function TdmReta.TimeOut:Boolean;
 Begin
  Result := (Now-S_T)*24*60*60 > FTimeOut;
 End;

Function TdmReta.Novi_AI : String;
 Begin
  Inc(AI);
  Result := Trenuten_AI;
 End;

Function TdmReta.Trenuten_AI : String;
 Begin
  Result := IntToStr(AI);
  While Length(Result) < 4 Do Result := '0'+Result;
 End;

 procedure TdmReta.Delay(msecs:integer;Wait:Boolean);
   var
      FirstTickCount:longint;
   begin
    If Wait Then
     Begin
      Sleep(Msecs);
     End Else
     Begin
        FirstTickCount:=GetTickCount;
        repeat
              Application.ProcessMessages; {allowing access to other
                                            controls, etc.}
        until ((GetTickCount-FirstTickCount) >= Longint(msecs));
     End;

   end;

Function TdmReta.Izbrisi_Prepovedane_Znake(S:String):String;
 Begin
  Replace(S,'š','s',False);
  Replace(S,'è','c',False);
  Replace(S,'æ','c',False);
  Replace(S,'ž','z',False);
  Replace(S,'ð','d',False);
  Replace(S,'Š','S',False);
  Replace(S,'È','C',False);
  Replace(S,'Æ','C',False);
  Replace(S,'Ž','Z',False);
  Replace(S,'Ð','D',False);

  Replace(S,'?',' ',False);
  Replace(S,',','.',False);
  Result := S;
 End;

Function TdmReta.
CSV(U : Array Of String):String;
Var I : Integer;
 Begin
  Result := '';
  For I := 0 To High(U) Do
   Begin
    If I > 0 Then Result := Result+',';
    If U[I]<>'' Then Result := Result + '"'+Izbrisi_Prepovedane_Znake(U[I])+'"';
   End;
 End;


Function TdmReta.Poslji_ART(Cenik_ID:Integer) : Boolean;
Var Sql : String;
 Begin
  Fajl.LoadFromFile(File_Art);
  Sql := Fajl.Text;
  Replace(Sql,'-CENIK_ID-',IntToStr(Cenik_ID),False);

  MojDmSQL.Query(Sql,'GASTRO');
  Fajl.Clear;
  While Not MojDmSQL.SQL.EOF DO
   Begin
    Fajl.Add(CSV([
    Vrednost_Polja(MojDmSQL.Sql,'ID'),
    Vrednost_Polja(MojDmSQL.Sql,'BAR_CODE'),
    Vrednost_Polja(MojDmSQL.Sql,'PLU'),
    Vrednost_Polja(MojDmSQL.Sql,'PLU_NAZIV'),
    Vrednost_Polja(MojDmSQL.Sql,'KOL'),
    Vrednost_Polja(MojDmSQL.Sql,'CENA'),
    Vrednost_Polja(MojDmSQL.Sql,'TARIFA'),
    Vrednost_Polja(MojDmSQL.Sql,'IND_DECKOL'),
    Vrednost_Polja(MojDmSQL.Sql,'IND_OTV'),
    Vrednost_Polja(MojDmSQL.Sql,'IND_BOTTLE'),
    Vrednost_Polja(MojDmSQL.Sql,'KAU_ID'),
    Vrednost_Polja(MojDmSQL.Sql,'UNOS_L')
    ]));
    MojDmSQL.SQL.Next;
   End;
  Fajl.SaveToFile(To_Reta+'ART_'+Novi_AI+'.CSV');

  TimeOutStart;
  Repeat
   Delay(100,True);
  Until (FileExists(From_Reta+'ART_'+Trenuten_AI+'.ok')
         Or
         FileExists(From_Reta+'ART_'+Trenuten_AI+'.err')
         Or
         TimeOut);

  If FileExists(From_Reta+'ART_'+Trenuten_AI+'.ok') Then
   Begin
    Result := True;
    DeleteFile(From_Reta+'ART_'+Trenuten_AI+'.ok');
   End Else
   Begin
    Result := False;

    CopyFile(Pchar(From_Reta+'ART_'+Trenuten_AI+'.err'),PChar(ExeFilePath+Reta_Error_Msg_Dir+Flag+'ART_'+Trenuten_AI+'.err'),False);
    DeleteFile(From_Reta+'ART_'+Trenuten_AI+'.err');
    CopyFile(Pchar(To_Reta+'ART_'+Trenuten_AI+'.CSV'),Pchar(ExeFilePath+Reta_Error_Msg_Dir+Flag+'ART_'+Trenuten_AI+'.CSV'),False);
    DeleteFile(To_Reta+'ART_'+Trenuten_AI+'.CSV');
//    DeleteFile(From_Reta+'ART_'+Trenuten_AI+'.err');
//    DeleteFile(To_Reta+'ART_'+Trenuten_AI+'.CSV');
   End;
 End;

Function TdmReta.Poslji_NBON(Racun_id:Integer;Storno:Boolean) : Boolean;
Var SQL : String;
 Begin
  Fajl.LoadFromFile(File_NBon);
  Sql := Fajl.Text;
  Replace(Sql,'-RACUN_ID-',IntToStr(Racun_ID),False);

  MojDmSQL.Query(Sql,'GASTRO');
  Fajl.Clear;
  While Not MojDmSQL.SQL.EOF DO
   Begin
    Fajl.Add(
    Vrednost_Polja(MojDmSQL.Sql,'PRINT')
    );
    MojDmSQL.SQL.Next;
   End;

   Result := Poslji_TXT(Fajl.Text);

 End;
Function TdmReta.Poslji_BON(Racun_id:Integer;Storno:Boolean) : Boolean;
Var SQL : String;
 Begin
  Fajl.LoadFromFile(File_Bon);
  Sql := Fajl.Text;
  Replace(Sql,'-RACUN_ID-',IntToStr(Racun_ID),False);

  Poslji_PAY(Racun_ID,Storno);
  Delay(400,True);

  MojDmSQL.Query(Sql,'GASTRO');
  Fajl.Clear;
  While Not MojDmSQL.SQL.EOF DO
   Begin
    Fajl.Add(CSV([
    Vrednost_Polja(MojDmSQL.Sql,'ART_ID'),
    Vrednost_Polja(MojDmSQL.Sql,'BAR_CODE'),
    Vrednost_Polja(MojDmSQL.Sql,'PLU'),
    Vrednost_Polja(MojDmSQL.Sql,'KOL'),
    Vrednost_Polja(MojDmSQL.Sql,'CENA'),
    Vrednost_Polja(MojDmSQL.Sql,'IND_POPUST'),
    Vrednost_Polja(MojDmSQL.Sql,'PRC_POPUST'),
    Vrednost_Polja(MojDmSQL.Sql,'IZN_POPUST'),
    Vrednost_Polja(MojDmSQL.Sql,'IND_ERROR'),
    Vrednost_Polja(MojDmSQL.Sql,'PRVI_RED'),
    Vrednost_Polja(MojDmSQL.Sql,'DRUGI_RED'),
    Vrednost_Polja(MojDmSQL.Sql,'IME_KASIRA'),
    Vrednost_Polja(MojDmSQL.Sql,'V_PLACANJA'),
    Vrednost_Polja(MojDmSQL.Sql,'ZADNJI_1'),
    Vrednost_Polja(MojDmSQL.Sql,'ZADNJI_2'),
    Vrednost_Polja(MojDmSQL.Sql,'ZADNJI_3'),
    Vrednost_Polja(MojDmSQL.Sql,'ZADNJI_4'),
    Vrednost_Polja(MojDmSQL.Sql,'FP_COMMAND')
    ]));

    MojDmSQL.SQL.Next;
   End;

  Fajl.SaveToFile(To_Reta+'BON_'+Trenuten_AI+'.CSV');
  TimeOutStart;
  Repeat
   Delay(100,True);
  Until (FileExists(From_Reta+'BON_'+Trenuten_AI+'.ok')
         Or
         FileExists(From_Reta+'BON_'+Trenuten_AI+'.err')
         Or
         TimeOut);

  If FileExists(From_Reta+'BON_'+Trenuten_AI+'.ok') Then
   Begin
    Result := True;
    DeleteFile(From_Reta+'BON_'+Trenuten_AI+'.ok');
   End Else
   Begin
    Result := False;
    CopyFile(Pchar(To_Reta+'BON_'+Trenuten_AI+'.CSV'),Pchar(ExeFilePath+Reta_Error_Msg_Dir+Flag+'BON_'+Trenuten_AI+'.CSV'),False);
    DeleteFile(To_Reta+'BON_'+Trenuten_AI+'.CSV');
    CopyFile(Pchar(From_Reta+'BON_'+Trenuten_AI+'.err'),Pchar(ExeFilePath+Reta_Error_Msg_Dir+Flag+'BON_'+Trenuten_AI+'.err'),False);
    DeleteFile(From_Reta+'BON_'+Trenuten_AI+'.err');
    CopyFile(Pchar(From_Reta+'PAY_'+Trenuten_AI+'.err'),Pchar(ExeFilePath+Reta_Error_Msg_Dir+Flag+'PAY_'+Trenuten_AI+'.err'),False);
    DeleteFile(From_Reta+'PAY_'+Trenuten_AI+'.err');
    CopyFile(Pchar(To_Reta+'PAY_'+Trenuten_AI+'.CSV'),Pchar(ExeFilePath+Reta_Error_Msg_Dir+Flag+'PAY_'+Trenuten_AI+'.CSV'),False);
    DeleteFile(To_Reta+'PAY_'+Trenuten_AI+'.CSV');
//    DeleteFile(From_Reta+'BON_'+Trenuten_AI+'.err');
//    DeleteFile(To_Reta+'BON_'+Trenuten_AI+'.CSV');
   End;

 End;

Function TdmReta.Poslji_PAY(Racun_id:Integer;Storno:Boolean) : Boolean;
Var SQL : String;
 Begin
  Fajl.LoadFromFile(File_Pay);
  Sql := Fajl.Text;
  Replace(Sql,'-RACUN_ID-',IntToStr(Racun_ID),False);

  MojDmSQL.Query(Sql,'GASTRO');
  Fajl.Clear;
  If  Not MojDmSQL.SQL.EOF Then
   Begin
    Fajl.Add(CSV([
    Vrednost_Polja(MojDmSQL.Sql,'PAY_1'),
    Vrednost_Polja(MojDmSQL.Sql,'PAY_2'),
    Vrednost_Polja(MojDmSQL.Sql,'PAY_3'),
    Vrednost_Polja(MojDmSQL.Sql,'PAY_4')
    ]));
    MojDmSQL.SQL.Next;
   End;
  Fajl.SaveToFile(To_Reta+'PAY_'+Novi_AI+'.CSV');
 End;

Function TdmReta.Poslji_CMD(Cmd:String;Znesek:Double;Tekst : String) : Boolean;
 Var Znesek_Str : String;

 Begin
  If Znesek <> 0
     Then Znesek_Str := FloatToStr(Round(Znesek*100)/100)
     Else Znesek_Str := '';
  Fajl.Clear;
  Fajl.Add(CSV([Cmd,
  Znesek_str,
  Tekst,
  ''
  ]));
  Fajl.SaveToFile(To_Reta+'CMD_'+Novi_AI+'.CSV');
  TimeOutStart;
  Repeat
   Delay(100,True);
  Until (FileExists(From_Reta+'CMD_'+Trenuten_AI+'.ok')
         Or
         FileExists(From_Reta+'CMD_'+Trenuten_AI+'.err')
         Or
         TimeOut);

  If FileExists(From_Reta+'CMD_'+Trenuten_AI+'.ok') Then
   Begin
    Result := True;
    DeleteFile(From_Reta+'CMD_'+Trenuten_AI+'.ok');
   End Else
   Begin
    Result := False;
//    DeleteFile(From_Reta+'CMD_'+Trenuten_AI+'.err');
    CopyFile(Pchar(From_Reta+'CMD_'+Trenuten_AI+'.err'),Pchar(ExeFilePath+Reta_Error_Msg_Dir+Flag+'CMD_'+Trenuten_AI+'.err'),False);
    DeleteFile(From_Reta+'CMD_'+Trenuten_AI+'.err');
    CopyFile(Pchar(To_Reta+'CMD_'+Trenuten_AI+'.CSV'),Pchar(ExeFilePath+Reta_Error_Msg_Dir+Flag+'CMD_'+Trenuten_AI+'.CSV'),False);
    DeleteFile(To_Reta+'CMD_'+Trenuten_AI+'.CSV');
   End;

 End;

Function TdmReta.Poslji_TXT(Tekst :String) : Boolean;
Var  Lista :TStringList;
     I : Integer;
 Begin
 Lista := TStringList.Create;
 Lista.Clear;
 Fajl.Clear;
 Lista.Text := Tekst;
 For I := 0 To Lista.Count-1 Do
  Begin
   Fajl.Add(CSV([Lista[I]]));
  End;
  Fajl.SaveToFile(To_Reta+'TXT_'+Novi_AI+'.CSV');
 Lista.Free;
  TimeOutStart;
  Repeat
   Delay(100,True);
  Until (FileExists(From_Reta+'TXT_'+Trenuten_AI+'.ok')
         Or
         FileExists(From_Reta+'TXT_'+Trenuten_AI+'.err')
         Or
         TimeOut);

  If FileExists(From_Reta+'TXT_'+Trenuten_AI+'.ok') Then
   Begin
    Result := True;
    DeleteFile(From_Reta+'TXT_'+Trenuten_AI+'.ok');
   End Else
   Begin
    Result := False;
    CopyFile(Pchar(From_Reta+'TXT_'+Trenuten_AI+'.err'),Pchar(ExeFilePath+Reta_Error_Msg_Dir+Flag+'TXT_'+Trenuten_AI+'.err'),False);
    DeleteFile(From_Reta+'TXT_'+Trenuten_AI+'.err');
    CopyFile(Pchar(To_Reta+'TXT_'+Trenuten_AI+'.CSV'),Pchar(ExeFilePath+Reta_Error_Msg_Dir+Flag+'TXT_'+Trenuten_AI+'.CSV'),False);
    DeleteFile(To_Reta+'TXT_'+Trenuten_AI+'.CSV');
   End;

 End;


procedure TdmReta.dmRetaCreate(Sender: TObject);
 Begin
 Reta_Error_Msg_Dir := 'Reta_Error_Msg\';
  With TiniFIle.Create(IniFIleName) Do
   Begin
    File_Art  := ReadString('RetaLNK','SQL za ART',ExeFilePath+'RetaART.sql');
    File_Bon  := ReadString('RetaLNK','SQL za BON',ExeFilePath+'RetaBON.sql');
    File_Pay  := ReadString('RetaLNK','SQL za PAY',ExeFilePath+'RetaPay.sql');
    File_NBon := ReadString('RetaLNK','SQL za Nefiskalen BON',ExeFilePath+'RetaNBON.sql');
    WriteString('RetaLNK','SQL za ART',File_Art);
    WriteString('RetaLNK','SQL za BON',File_Bon);
    WriteString('RetaLNK','SQL za PAY',File_Pay);
    WriteString('RetaLNK','SQL za Nefiskalen BON',File_NBon);
   End;
 Try
  CreateDir(ExeFilePath+Reta_Error_Msg_Dir);
 Except
 End;

 MojDmSQL := TDmSQL.Create(Self);
 Fajl    := TStringList.Create;
 AI      := 1;
 FTimeOut := 30; //15 sekund
end;

procedure TdmReta.dmRetaDestroy(Sender: TObject);
begin
 Try
  MojDmSQL.Free;
  Fajl.Free;
 Except
 End;
end;

end.
