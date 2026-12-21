unit DataHotel;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmHotel = class(TDataModule)
    Ime_SQL: TFDQuery;
    Knizi_SQL: TFDQuery;
    procedure dmHotelCreate(Sender: TObject);
  private
    { Private declarations }
    function OmejitevUre : boolean;
  public
    SQL_Za_Ime_S, SQL_Za_Ime_G,
    SQL_Za_Insert : String;
    Procedure Preberi_INI;
    Function Ime_Gosta(Soba_Str : Array Of Char) : String;
    Function Poknjizi_Gostu(Soba_Str,Kasa_Str,Natakar_Str,Znesek1_Str,Napitnina_Str,Racun_Str  : Array Of Char;Tarifa:String) : String;

    { Public declarations }
  end;

var
  dmHotel: TdmHotel;
  Tarifa0,
  Tarifa1,
  Tarifa2,
  Tarifa3,
  Tarifa4 : String;
  Trace_prm,Debug : boolean;
  MejUraOd_prm,
  MejUraDo_prm : Integer;

implementation

uses
  StrFunc, IniFiles, BazeROS, Comm_Glob;

{$R *.DFM}
 Procedure TdmHotel.Preberi_INI;
Var I : Integer;
  Begin
    With TIniFile.Create(dmBazeRos.IniFileName) Do
     Begin
     Try
      WriteString('SQLi','..............................................................','');
      WriteString('SQLi','.   Del SQLa, ki naj se zamenja z št. sobe oznaèi z -A-      .','');
      WriteString('SQLi','.   Del SQLa, ki naj se zamenja z št. gosta oznaèi z -B-     .','');
      WriteString('SQLi','.   Del SQLa, ki naj se zamenja z št. natakarja oznaèi z -C- .','');
      WriteString('SQLi','.   Del SQLa, ki naj se zamenja z št. kase oznaèi z -D-      .','');
      WriteString('SQLi','.   Del SQLa, ki naj se zamenja z zneskom oznaèi z -E-       .','');
      WriteString('SQLi','.   Del SQLa, ki naj se zamenja z Prijavo_ID oznaèi z -F-    .','');
      WriteString('SQLi','.   Del SQLa, ki naj se zamenja z Pozicijo oznaèi z -G-      .','');
      WriteString('SQLi','.   Del SQLa, ki naj se zamenja z Obrat_ID oznaèi z -H-      .','');
      WriteString('SQLi','.   Del SQLa, ki naj se zamenja z ObracStor oznaèi z -I-     .','');
      WriteString('SQLi','.   Del SQLa, ki naj se zamenja z DatumUraStr oznaèi z -K-   .','');
      WriteString('SQLi','.   Del SQLa, ki naj se zamenja z Racunom oznaèi z -M-       .','');
      WriteString('SQLi','.   Del SQLa, ki naj se zamenja z Napitnino oznaèi z -N-     .','');
      WriteString('SQLi','.   Del SQLa, ki naj se zamenja z Šifro tarife oznaèi z -O-  .','');
      WriteString('SQLi','............................................................ .','');
     Except
     End;


     Try
      SQL_Za_Ime_S := ReadString('SQLi','SQL za Soba SELECT IMEGOST, PRIJAVA, OBRAT - 1. del','');
      SQL_Za_Ime_S := SQL_Za_Ime_S + ' '+ReadString('SQLi','SQL za Soba SELECT IMEGOST, PRIJAVA, OBRAT - 2. del','');
      SQL_Za_Ime_S := SQL_Za_Ime_S + ' '+ReadString('SQLi','SQL za Soba SELECT IMEGOST, PRIJAVA, OBRAT - 3. del','');
      SQL_Za_Ime_S := SQL_Za_Ime_S + ' '+ReadString('SQLi','SQL za Soba SELECT IMEGOST, PRIJAVA, OBRAT - 4. del','');
      SQL_Za_Ime_S := SQL_Za_Ime_S + ' '+ReadString('SQLi','SQL za Soba SELECT IMEGOST, PRIJAVA, OBRAT - 5. del','');
      If Trim(SQL_Za_Ime_S) = '' Then
       Begin
        WriteString('SQLi','SQL za Soba SELECT IMEGOST, PRIJAVA, OBRAT - 1. del','');
        WriteString('SQLi','SQL za Soba SELECT IMEGOST, PRIJAVA, OBRAT - 2. del','');
        WriteString('SQLi','SQL za Soba SELECT IMEGOST, PRIJAVA, OBRAT - 3. del','');
        WriteString('SQLi','SQL za Soba SELECT IMEGOST, PRIJAVA, OBRAT - 4. del','');
        WriteString('SQLi','SQL za Soba SELECT IMEGOST, PRIJAVA, OBRAT - 5. del','');
       End;
     Except
     End;

     Try
      SQL_Za_Ime_G := ReadString('SQLi','SQL za Gost SELECT IMEGOST, PRIJAVA, OBRAT - 1. del','');
      SQL_Za_Ime_G := SQL_Za_Ime_G + ' '+ReadString('SQLi','SQL za Gost SELECT IMEGOST, PRIJAVA, OBRAT - 2. del','');
      SQL_Za_Ime_G := SQL_Za_Ime_G + ' '+ReadString('SQLi','SQL za Gost SELECT IMEGOST, PRIJAVA, OBRAT - 3. del','');
      SQL_Za_Ime_G := SQL_Za_Ime_G + ' '+ReadString('SQLi','SQL za Gost SELECT IMEGOST, PRIJAVA, OBRAT - 4. del','');
      SQL_Za_Ime_G := SQL_Za_Ime_G + ' '+ReadString('SQLi','SQL za Gost SELECT IMEGOST, PRIJAVA, OBRAT - 5. del','');
      If Trim(SQL_Za_Ime_G) = '' Then
       Begin
        WriteString('SQLi','SQL za Gost SELECT IMEGOST, PRIJAVA, OBRAT - 1. del','');
        WriteString('SQLi','SQL za Gost SELECT IMEGOST, PRIJAVA, OBRAT - 2. del','');
        WriteString('SQLi','SQL za Gost SELECT IMEGOST, PRIJAVA, OBRAT - 3. del','');
        WriteString('SQLi','SQL za Gost SELECT IMEGOST, PRIJAVA, OBRAT - 4. del','');
        WriteString('SQLi','SQL za Gost SELECT IMEGOST, PRIJAVA, OBRAT - 5. del','');
       End;
     Except
     End;

     Try
      SQL_Za_Insert := ReadString('SQLi','SQL za INSERT - 1. del ','');
      SQL_Za_Insert := SQL_Za_Insert + ' '+ReadString('SQLi','SQL za INSERT - 2. del','');
      SQL_Za_Insert := SQL_Za_Insert + ' '+ReadString('SQLi','SQL za INSERT - 3. del','');
      SQL_Za_Insert := SQL_Za_Insert + ' '+ReadString('SQLi','SQL za INSERT - 4. del','');
      SQL_Za_Insert := SQL_Za_Insert + ' '+ReadString('SQLi','SQL za INSERT - 5. del','');
      If Trim(SQL_Za_Insert) = '' Then
       Begin
        WriteString('SQLi','SQL za INSERT - 1. del','');
        WriteString('SQLi','SQL za INSERT - 2. del','');
        WriteString('SQLi','SQL za INSERT - 3. del','');
        WriteString('SQLi','SQL za INSERT - 4. del','');
        WriteString('SQLi','SQL za INSERT - 5. del','');
       End;
     Except
     End;

     Try
      Tarifa0 := ReadString('SQLi','Tarifa za stopnjo 0','0');
      Tarifa1 := ReadString('SQLi','Tarifa za stopnjo 8.5','10');
      Tarifa2 := ReadString('SQLi','Tarifa za stopnjo 20','15');
      Tarifa3 := ReadString('SQLi','Tarifa za èetrti poslani znesek (OSCAR)','15');
      Tarifa4 := ReadString('SQLi','Tarifa za peti poslani znesek (OSCAR)','15');
      Sistem  := ReadInteger('SISTEM','Katera verzija komunikacije (FDS48-1  FDS53-1  OSCAR-2)',Sistem);
      Stevilo_SynH := ReadInteger('SISTEM','Število (SYN) na zaèetku',Stevilo_SynH);
      Stevilo_SynB := ReadInteger('SISTEM','Število (SYN) pred koncem',Stevilo_SynB);
      Namesto_ST_Sobe_ST_Kartice := ReadBool('SISTEM','Namesto št. sobe je št. kartice',Namesto_ST_Sobe_ST_Kartice);
     Except
     End;
      Try
       WriteString('SQLi','Tarifa za stopnjo 0',Tarifa0);
       WriteString('SQLi','Tarifa za stopnjo 8.5',Tarifa1);
       WriteString('SQLi','Tarifa za stopnjo 20',Tarifa2);
       WriteString('SQLi','Tarifa za èetrti poslani znesek (OSCAR)',Tarifa3);
       WriteString('SQLi','Tarifa za peti poslani znesek (OSCAR)',Tarifa4);
       WriteInteger('SISTEM','Katera verzija komunikacije (FDS48-1  FDS53-1  OSCAR-2)',Sistem);
       WriteInteger('SISTEM','Število (SYN) na zaèetku',Stevilo_SynH);
       WriteInteger('SISTEM','Število (SYN) pred koncem',Stevilo_SynB);
       WriteBool('SISTEM','Namesto št. sobe je št. kartice',Namesto_ST_Sobe_ST_Kartice);
      Except
      End;

      MejUraOd_prm := 7;
      MejUraDo_prm := 12;

      try
        MejUraOd_prm := ReadInteger('SQLi','BLOKADA URE OD', 7);
        MejUraDo_prm := ReadInteger('SQLi','BLOKADA URE DO', 12);
      except
      end;


    End; //with INI

    If Sistem = 1 Then
     Begin
      RCV_Start_H := Syn+Syn+Enq;
      RCV_Start_B := Syn+Syn+Stx;
      SND_Start_H := Enq;
      SND_Start_B := Stx;
     End Else
     Begin
      RCV_Start_H := Syn+Enq;
      RCV_Start_B := Syn+Stx;

      SND_Start_H := Enq;
       For I := 1 To Stevilo_SynH Do
        SND_Start_H := Syn+SND_Start_H;

      SND_Start_B := Stx;
       For I := 1 To Stevilo_SynB Do
       SND_Start_B := Syn+SND_Start_B;
     End;

  End;

 function TdmHotel.OmejitevUre : boolean;
 var
   H,M,S,Ms : word;
 begin
   Result := true;

   try
     DecodeTime(Time, H,M,S,Ms);

     if (H >= MejUraOd_prm) AND (H < MejUraDo_prm) then
       Result := false;

   except
   end;
 end;

 Function TdmHotel.Poknjizi_Gostu(Soba_Str,Kasa_Str,Natakar_Str,Znesek1_Str,Napitnina_Str,Racun_Str  : Array Of Char;Tarifa:String) : String;
 Var SQL : String;
     ST_Sobe  : Integer;
     ST_OSebe : Integer;
     ST_Kase  : Integer;
     ST_Kelner: Integer;
     St_Kartice : STring;
     Znesek1,
     Znesek2,
     Napitnina: Double;
     ST_Racuna: Integer;
     //----------------
     Obrat_ID,
     Prijava_ID,
     Pozicija,
     ObracStor : LongInt;
     NazivGost,
     DatumUraStr,
     CenaStor_str,
     CenaNapit_str : String;
     Soba_StrVL : double;
  Begin
    If Brez_Connecta Then
     Begin
      Result := 'OKTAVIJAN AARAM';
      Exit;
     End;

   Try
    Try
     ST_Kase   := StrToInt(Kasa_Str[0]+Kasa_Str[1]+Kasa_Str[2]+Kasa_Str[3]);
    Except
     ST_Kase   := 0;
    End;
    Try
     ST_Kelner := StrToInt(Natakar_Str[0]+Natakar_Str[1]+Natakar_Str[2]+Natakar_Str[3]);
    Except
     ST_Kelner := 0;
    End;

    Try
     If Sistem = 1
      Then Znesek1    := StrToInt(Znesek1_Str[0]+Znesek1_Str[1]+Znesek1_Str[2]+Znesek1_Str[3]+Znesek1_Str[4]+Znesek1_Str[5]+Znesek1_Str[6])/100
      Else
     If Sistem = 2
      Then Znesek1    := StrToInt(Znesek1_Str[0]+Znesek1_Str[1]+Znesek1_Str[2]+Znesek1_Str[3]+Znesek1_Str[4]+Znesek1_Str[5]+Znesek1_Str[6]+Znesek1_Str[7]+Znesek1_Str[8])/100;
    Except
     Znesek1 := 0;
    End;

    Try
     If Sistem = 1 Then
      Begin
       If Znesek1_Str[7] = '-' Then Znesek1 := Znesek1*(-1);
      End Else
     If Sistem = 2 Then
      Begin
       If Znesek1_Str[9] = '-' Then Znesek1 := Znesek1*(-1);
      End;
     Except
     End;

     If Sistem = 1
      Then Napitnina    := StrToInt(Napitnina_Str[0]+Napitnina_Str[1]+Napitnina_Str[2]+Napitnina_Str[3]+Napitnina_Str[4]+Napitnina_Str[5]+Napitnina_Str[6])/100
      Else
     If Sistem = 2
      Then Napitnina    := StrToInt(Napitnina_Str[0]+Napitnina_Str[1]+Napitnina_Str[2]+Napitnina_Str[3]+Napitnina_Str[4]+Napitnina_Str[5]+Napitnina_Str[6]+Napitnina_Str[7]+Napitnina_Str[8])/100;

     If Sistem = 1 Then
      Begin
       If Napitnina_Str[7] = '-' Then Napitnina := Napitnina*(-1);
      End Else
     If Sistem = 2 Then
      Begin
       If Napitnina_Str[9] = '-' Then Napitnina := Napitnina*(-1);
      End;

    Try
     ST_racuna    := StrToInt(Racun_Str[0]+Racun_Str[1]+Racun_Str[2]+Racun_Str[3]+Racun_Str[4]+Racun_Str[5]+Racun_Str[6]+Racun_Str[7]);
    Except
     ST_racuna    := 0;
    End;
   Except
   End;

     CenaStor_str := FormatFloat('##########0.00',Znesek1);
     Replace(CenaStor_str,',','.',False);
     CenaNapit_str := FormatFloat('##########0.00',Napitnina);
     Replace(CenaNapit_str,',','.',False);


//Dobimo ime, Obrat, Prijavo
    SQL := SQL_Za_Ime_S;
    Try
     If (Sistem = 1) or Namesto_ST_Sobe_ST_Kartice
        Then ST_Sobe := StrToInt(Soba_Str[0]+Soba_Str[1]+Soba_Str[2]+Soba_Str[3])
        Else
     If Sistem = 2
        Then ST_Sobe := StrToInt(Soba_Str[0]+Soba_Str[1]+Soba_Str[2]+Soba_Str[3]+Soba_Str[4]);

    Except
     ST_Sobe := 0;
    End;

    Try
     ST_Osebe := StrToInt(Soba_Str[5]);
    Except
     ST_Osebe := 0;
    End;

   If Namesto_ST_Sobe_ST_Kartice Then
    Begin
      try
        Soba_StrVL := Str2Float(Soba_Str);
      except
        {Replace(Soba_Str,'.',',',False);}
        Soba_StrVL := StrToFloat(Soba_Str);
      end;


     {if Soba_Str[10]='.' then  Begin}

      if Frac(Soba_StrVL) > 0 then begin

        ST_Sobe := Trunc(Soba_StrVL);
        ST_Osebe := Trunc(Soba_StrVL * 10) MOD 10;

       {try
         ST_Sobe := StrToInt(Soba_Str[6]+Soba_Str[7]+Soba_Str[8]+Soba_Str[9]);
         ST_Osebe := StrToInt(Soba_Str[11]);
       Except
         ST_Sobe := 0;
         ST_Osebe := 0;
       End;}

       Replace(SQL,'-A-',IntToStr(St_Sobe),False);
       Replace(SQL,'-B-',IntToStr(St_Osebe),False);
     end
     else Begin
       SQL := SQL_Za_Ime_G;
       Replace(SQL,'-A-',Soba_Str,False);
       Replace(SQL,'-B-',Soba_Str,False);
     end;
    End ELse
    Begin
     Replace(SQL,'-A-',IntToStr(St_Sobe),False);
     Replace(SQL,'-B-',IntToStr(St_Osebe),False);
    End;

//   Replace(SQL,'-A-',IntToStr(St_Sobe),False);
//   Replace(SQL,'-B-',IntToStr(St_Osebe),False);


   Ime_SQL.Active := False;
   Ime_SQL.sql.Clear;
   Ime_SQL.SQL.Add(SQL);
   Try
    Ime_SQL.Open;
   Except
    Result := 'ERROR';
    Exit;
   End;

   Try
    if Ime_SQL.EOF AND Ime_SQL.BOF then begin
      Result := 'NE OBSTAJA';
      Exit;
    end
    else if (Ime_SQL.fieldByName('TIP_KART').AsString = 'Q') AND OmejitevUre then begin
      Result := 'NEDOVOLJENO KNJIZENJE';
      Exit;
    end;


    Prijava_ID := Ime_SQL.FieldByName('PRIJAVA').AsInteger;
    Obrat_ID   := Ime_SQL.FieldByName('OBRAT').AsInteger;
    NazivGost  := Ime_SQL.fieldByName('IMEGOSTA').AsString;

   Except
    Result := 'ERROR';
    Exit;
   End;

   Try
    Ime_SQL.Active := False;
   Except
   End;

//Dobimo POZICIJO
   Ime_SQL.sql.Clear;
   Ime_SQL.SQL.Add('select Max(PREMESTITEV_ID) as POZICIJA from PREMESTITEV '+
                   'where PRIJAVA_ID='+IntToStr(Prijava_ID));
   Try
    Ime_SQL.Open;
   Except
    Result := 'ERROR';
    Exit;
   End;

  Pozicija := Ime_SQL.FieldByName('POZICIJA').AsInteger +1;

   Try
    Ime_SQL.Active := False;
   Except
   End;

//    Dobimo ObracStor

   Ime_SQL.sql.Clear;
   Ime_SQL.SQL.Add('select TIP_GOST.NAC_OBR_STORITEV from TIP_GOST,PRIJAVA'+
                   ' where TIP_GOST.TIP_GOST_ID = PRIJAVA.TIP_GOST_ID'+
                   ' and PRIJAVA.OBRAT_ID = '+IntToStr(Obrat_ID)+
                   ' and PRIJAVA.PRIJAVA_ID = '+IntToStr(Prijava_Id));
   Try
    Ime_SQL.Open;
   Except
    Result := 'ERROR';
    Exit;
   End;
  ObracStor :=  Ime_SQL.FieldByName('NAC_OBR_STORITEV').AsInteger;

   Try
    Ime_SQL.Active := False;
   Except
   End;

//   Dobimo DateTimeStr
    DateTimeToString(DatumUraStr, 'dd.mm.yyyy hh:nn:ss' , Now);

// Izvedemo ustrezne replace

 SQL := SQL_Za_Insert;

   Replace(SQL,'-A-',IntToStr(St_Sobe),False);
   Replace(SQL,'-B-',IntToStr(St_Osebe),False);
   Replace(SQL,'-C-',IntToStr(St_Kelner),False);
   Replace(SQL,'-D-',IntToStr(St_Kase),False);
   Replace(SQL,'-E-',CenaStor_str,False);
   Replace(SQL,'-F-',IntToStr(Prijava_ID),False);
   Replace(SQL,'-G-',IntToStr(Pozicija),False);
   Replace(SQL,'-H-',IntToStr(Obrat_ID),False);
   Replace(SQL,'-I-',IntToStr(ObracStor),False);
   Replace(SQL,'-K-',DatumUraStr,False);
   Replace(SQL,'-N-',CenaNapit_str,False);
   Replace(SQL,'-M-',IntToStr(St_Racuna),False);
   Replace(SQL,'-O-',Tarifa,False);


   Knizi_SQL.sql.Clear;
   Knizi_SQL.SQL.Add(SQL);
   Try
    Knizi_SQL.ExecSQL;
   Except
    Result := 'ERROR';
    Exit;
   End;

   If Knizi_SQL.RowsAffected = 0
      Then  Result := 'ERROR'
      Else  Result := NazivGost;


  End;

 Function TdmHotel.Ime_Gosta(Soba_Str : Array Of Char) : String;
 Var SQL : String;
     ST_Sobe  : Integer;
     ST_OSebe : Integer;
     St_Kartice : STring;
     Soba_StrVL : double;
  Begin

    If Brez_Connecta Then
     Begin
      Result := 'OKTAVIJAN AARAM';
      Exit;
     End;

    SQL := SQL_Za_Ime_S;
    Try
     If (Sistem = 1) or Namesto_ST_Sobe_ST_Kartice
        Then ST_Sobe := StrToInt(Soba_Str[0]+Soba_Str[1]+Soba_Str[2]+Soba_Str[3])
        Else
     If Sistem = 2 Then
          ST_Sobe := StrToInt(Soba_Str[0]+Soba_Str[1]+Soba_Str[2]+Soba_Str[3]+Soba_Str[4]);
    Except
     ST_Sobe := 0;
    End;

    Try
     ST_Osebe := StrToInt(Soba_Str[5]);
    Except
     ST_Osebe := 0;
    End;

   If Namesto_ST_Sobe_ST_Kartice Then
    Begin
      try
        Soba_StrVL := Str2Float(Soba_Str);
      except
        {Replace(Soba_Str,'.',',',False);}
        Soba_StrVL := StrToFloat(Soba_Str);
      end;

     {if Soba_Str[10]='.' then  Begin}

      if Frac(Soba_StrVL) > 0 then begin

        ST_Sobe := Trunc(Soba_StrVL);
        ST_Osebe := Trunc(Soba_StrVL * 10) MOD 10;

       {try
         ST_Sobe := StrToInt(Soba_Str[6]+Soba_Str[7]+Soba_Str[8]+Soba_Str[9]);
         ST_Osebe := StrToInt(Soba_Str[11]);
       Except
         ST_Sobe := 0;
         ST_Osebe := 0;
       End;}

       Replace(SQL,'-A-',IntToStr(St_Sobe),False);
       Replace(SQL,'-B-',IntToStr(St_Osebe),False);
     end
     else Begin
       SQL := SQL_Za_Ime_G;
       Replace(SQL,'-A-',Soba_Str,False);
       Replace(SQL,'-B-',Soba_Str,False);
     end;
    End ELse
    Begin
     Replace(SQL,'-A-',IntToStr(St_Sobe),False);
     Replace(SQL,'-B-',IntToStr(St_Osebe),False);
    End;


   Ime_SQL.Active := False;
   Ime_SQL.sql.Clear;
   Ime_SQL.SQL.Add(SQL);
   Try
    Ime_SQL.Open;
   Except
    Result := 'ERROR';
    Exit;
   End;

   Try
    if Ime_SQL.EOF AND Ime_SQL.BOF then
      Result := 'NE OBSTAJA'
    else if (Ime_SQL.fieldByName('TIP_KART').AsString = 'Q') AND OmejitevUre then
      Result := 'NEDOVOLJENO KNJIZENJE'
    else
      Result := Ime_SQL.fieldByName('IMEGOSTA').AsString;

    Replace(Result,'Š','S',False);
    Replace(Result,'È','C',False);
    Replace(Result,'Ž','Z',False);
    Replace(Result,'Ð','D',False);
    Replace(Result,'Æ','C',False);
   Except
    Result := 'ERROR';
    Exit;
   End;

   Try
    Ime_SQL.Active := False;
   Except
   End;
  End;

procedure TdmHotel.dmHotelCreate(Sender: TObject);
begin
 Preberi_INI;
end;

end.
