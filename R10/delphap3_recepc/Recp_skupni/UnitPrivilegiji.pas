unit unitPrivilegiji;

interface
uses Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, appGlob, DataSQL, DB,  menus, StrFunc, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

 Type TPrivilegiji = Class(TComponent)
   Private
    sqlPrioritete : TFDQuery;
    FPrivilegij_String : String;
    FProjekt_ID : Integer;
    FOseba_Id   : Integer;
    FAdmin : Boolean;
    FPo_Captionu : Boolean;
    Function Sestavi_Sina_in_Oceta(FOceSt,FSinSt :String):String;
    Procedure Napolni_Tabelo_PodMeniji(Meni : TMenuItem);
    Function FDovoljeno(Defolt:Boolean;Caption,Name:String):Boolean;
    Function FDovoljeno2(Defolt:Boolean;Caption,Name:String):Boolean;
    Procedure Napolni_Tabelo(Glavni_Meni : TMainMenu);
   Public
    Strm   : Integer;
    Opomba : String;
    FVrstniRedMenijev : TstringList;
    FVrstniRedMenijev_2 : TstringList;
    Function GetPrivilegij_StringRaw(FProjekt_ID,FOseba_ID:Integer):String; //raw
    Function GetPrivilegij_String(FProjekt_ID,FOseba_ID:Integer;BrezOsebe:Boolean):String; Overload;
    Function GetPrivilegij_String(FProjekt_ID,FOseba_ID:Integer;FSkupine:String;BrezOsebe:Boolean):String; Overload;
    Procedure Nastavi_Prioritete(Sender: TObject);
    Procedure Nastavi_Menije(Upostevaj_Privilegije:Boolean;Glavni_Meni : TMainMenu; Oseba_ID, Projekt_ID : Integer); //za novodobne programe z ribbonom je lahko Glavni_Meni=Nil
    Function  Dovoljeno(Defolt:Boolean;Kaj:String):Boolean;Overload;
    Function  Dovoljeno(Kdo:Integer;Defolt:Boolean;Kaj:String):Boolean;Overload;//da lahko za drugega userja preèekiramo, medtem ko smo prijavljeni kot prvi uporabnik
    Function  Dovoljeno(Defolt:Boolean;Kaj:String;Info_Iz_Starih_Menijev:Boolean):Boolean;Overload; //èe je Info_Iz_Starih_Menijev=True lahko v Ribbon programih uporabimo prioritete, ki so bile nekoè zapisane neposredno iz TMainMenu

    Property POseba_ID : Integer Read FOseba_ID Write FOseba_ID;
    Property ProjektID : Integer Read FProjekt_ID Write FProjekt_ID;

   End;


Var
 Privilegiji : TPrivilegiji;
 DBNamePrioritete : String = 'DBRECEPC';

implementation
 Uses (*FormPrioritete_Sifrant, DialogPrioritete_Sifrant, ni samodejne integracije urejevalnika prioritet*) UnitPrevod;

function GetComputerName: string;
var
  buffer: array[0..MAX_COMPUTERNAME_LENGTH + 1] of Char;
  Size: Cardinal;
begin
  Size := MAX_COMPUTERNAME_LENGTH + 1;
  Windows.GetComputerName(@buffer, Size);
  Result := StrPas(buffer);
end;

 Function TPrivilegiji.GetPrivilegij_StringRaw(FProjekt_ID,FOseba_ID:Integer):String; //raw
 Var MojDmSQL : TdmSQL;
  Begin
   MojDmSQL := TdmSQL.Create(Application);
     MojDmSQL.Query('SELECT PRIVILEGIJ_STRING FROM PRIORITETE_OSEBJA WHERE PROJEKT_ID='+IntToStr(FProjekt_ID)+' AND OSEBA_ID='+IntToStr(FOseba_ID),DBNamePrioritete);
     Result := PadChr(MojDmSQL.SQL.FieldByName('PRIVILEGIJ_STRING').AsString,1500,'-');
   MojDmSQL.Free;
  End;

 Function TPrivilegiji.GetPrivilegij_String(FProjekt_ID,FOseba_ID:Integer;FSkupine:String;BrezOsebe:Boolean):String;
 Var MojDmSQL : TdmSQL;
    SO,SS : String;
    FSeznam : TStringList;
    I : Integer;
  Begin
   FSeznam := TStringList.Create;
   MojDmSQL := TdmSQL.Create(Application);
   FSeznam.CommaText := FSkupine;
   SO := PadChr('',1500,'-');
   for I := 0 to Fseznam.Count - 1 do
    Begin
     Try
      StrToInt(Fseznam[I]);
      MojDmSQL.Query('SELECT PRIVILEGIJ_STRING FROM PRIORITETE_OSEBJA WHERE PROJEKT_ID='+IntToStr(FProjekt_ID)+' AND OSEBA_ID='+Fseznam[I],DBNamePrioritete);
      SS := MojDmSQL.SQL.FieldByName('PRIVILEGIJ_STRING').AsString;
      SO := Sestavi_Sina_in_Oceta(SO,SS);
     Except
     End;
    End;


   if Not BrezOsebe then
    Begin
     MojDmSQL.Query('SELECT PRIVILEGIJ_STRING FROM PRIORITETE_OSEBJA WHERE PROJEKT_ID='+IntToStr(FProjekt_ID)+' AND OSEBA_ID='+IntToStr(FOseba_ID),DBNamePrioritete);
     SS := MojDmSQL.SQL.FieldByName('PRIVILEGIJ_STRING').AsString;
     SO := Sestavi_Sina_in_Oceta(SO,SS);
    End;

   Result := SO;
   MojDmSQL.Free;
   FSeznam.Free;
  End;


 Function TPrivilegiji.GetPrivilegij_String(FProjekt_ID,FOseba_ID:Integer;BrezOsebe:Boolean):String;
 Var MojDmSQL : TdmSQL;
     MojDmSQLSkupine : TdmSQL;
    SO,SS : String;
//    FSeznam : TStringList;
    I : Integer;
  Begin
//   FSeznam := TStringList.Create;
   MojDmSQL := TdmSQL.Create(Application);
   MojDmSQLSkupine := TdmSQL.Create(Application);
//   FSeznam.CommaText := FSkupine;
   MojDmSQLSkupine.Query('SELECT SKUPINA_ID, VRSTNI_RED FROM PRIORITETE_SKUPINE WHERE PROJEKT_ID='+IntToStr(FProjekt_ID)+' AND OSEBA_ID='+IntToStr(FOseba_ID)+' '+
                         'ORDER BY VRSTNI_RED' ,DBNamePrioritete);
   SO := PadChr('',1500,'-');
   while Not MojDmSQLSkupine.SQL.Eof do
    Begin
     Try
      MojDmSQL.Query('SELECT PRIVILEGIJ_STRING FROM PRIORITETE_OSEBJA WHERE PROJEKT_ID='+IntToStr(FProjekt_ID)+' AND OSEBA_ID='+MojDmSQLSkupine.SQL.FieldByName('SKUPINA_ID').AsString,DBNamePrioritete);
      SS := MojDmSQL.SQL.FieldByName('PRIVILEGIJ_STRING').AsString;
      SO := Sestavi_Sina_in_Oceta(SO,SS);
     Except
     End;
     MojDmSQLSkupine.SQL.Next;
    End;


   if Not BrezOsebe then
    Begin
     MojDmSQL.Query('SELECT PRIVILEGIJ_STRING FROM PRIORITETE_OSEBJA WHERE PROJEKT_ID='+IntToStr(FProjekt_ID)+' AND OSEBA_ID='+IntToStr(FOseba_ID),DBNamePrioritete);
     SS := MojDmSQL.SQL.FieldByName('PRIVILEGIJ_STRING').AsString;
     SO := Sestavi_Sina_in_Oceta(SO,SS);
    End;

   Result := SO;
   MojDmSQL.Free;
   MojDmSQLSkupine.Free;
//   FSeznam.Free;
  End;


 Function TPrivilegiji.Sestavi_Sina_in_Oceta(FOceSt,FSinSt :String):String;
 Var I : Integer;
     Rez : String;
  Begin
     Rez := PadChr('',1500,'-');
     FOceSt := PadChr(FOceSt,1500,'-');
     FSinSt := PadChr(FSinSt,1500,'-');
    for I  := 1 to 1500 do
      Begin
       if FSinSt[I]='X' then Rez[I] := 'X'
       Else
       if FSinSt[I]='-' then Rez[I] := '-'
       Else Rez[I] := FOceST[I];
      End;
     Result := Rez; 
  End;

 Function  TPrivilegiji.Dovoljeno(Kdo:Integer;Defolt:Boolean;Kaj:String):Boolean;
  Var MojDmSQL : TDMSQL;
  OldFPrivilegij_String : String;
  Begin
   OldFPrivilegij_String := FPrivilegij_String;

   FPrivilegij_String := GetPrivilegij_String(FProjekt_ID,Kdo,False);// PFDChr(MojdmSQL.SQL.FieldByName('PRIVILEGIJ_STRING').AsString,1500,'o');
   Result := Dovoljeno(Defolt,Kaj);
   FPrivilegij_String := OldFPrivilegij_String;
 //
  End;

  Function  TPrivilegiji.Dovoljeno(Defolt:Boolean;Kaj:String;Info_Iz_Starih_Menijev:Boolean):Boolean;
   Begin
    sqlPrioritete := TFDQuery.Create(Self);
    if Info_Iz_Starih_Menijev then
    sqlPrioritete.sql.Add('SELECT * FROM PRIORITETE_PROJEKTOV WHERE PROJEKT_ID='+IntToStr(FProjekt_ID)+' AND CAPTION='''+Kaj+''' ')
    Else
    sqlPrioritete.sql.Add('SELECT * FROM PRIORITETE_PROJEKTOV WHERE PROJEKT_ID='+IntToStr(FProjekt_ID)+' AND NAME='''+Kaj+''' ');


    sqlPrioritete.ConnectionName := DBNamePrioritete;
    sqlPrioritete.UpdateOptions.RequestLive := True;
    sqlPrioritete.Open;
    If Info_Iz_Starih_Menijev
     Then Result := FDovoljeno2(Defolt,Kaj,Kaj)
     Else Result := FDovoljeno(Defolt,Kaj,Kaj);
    sqlPrioritete.Free;
   End;

  Function  TPrivilegiji.Dovoljeno(Defolt:Boolean;Kaj:String):Boolean;
   Begin

    sqlPrioritete := TFDQuery.Create(Self);
    sqlPrioritete.sql.Add('SELECT * FROM PRIORITETE_PROJEKTOV WHERE PROJEKT_ID='+IntToStr(FProjekt_ID)+' AND NAME='''+Kaj+''' ');
    sqlPrioritete.ConnectionName := DBNamePrioritete;
    sqlPrioritete.UpdateOptions.RequestLive := True;
    sqlPrioritete.Open;
    Result := FDovoljeno(Defolt,Kaj,Kaj);
    sqlPrioritete.Free;
   End;

  Procedure TPrivilegiji.Nastavi_Prioritete(Sender: TObject);
   Begin
    Sporocilo('Urejanje prioritet je možno zgolj v programu PRIORITETE.EXE');
    (*FrmPrioritete_Sifrant := TFrmPrioritete_Sifrant.Create(Application);
    PrevediFormo(FrmPrioritete_Sifrant);

    Prioritete := TPrioritete.Create(Application);
    FrmPrioritete_Sifrant.FProjekt_ID := FProjekt_ID;
    FrmPrioritete_Sifrant.ShowModal;
    FrmPrioritete_Sifrant.Free;
    Prioritete.Free;*)
   End;

  Procedure TPrivilegiji.Nastavi_Menije(Upostevaj_Privilegije:Boolean;Glavni_Meni : TMainMenu; Oseba_ID, Projekt_ID : Integer);
   Begin
     FPo_Captionu := False;
     FProjekt_ID := Projekt_ID;
     FOseba_ID   := Oseba_ID;
     If Not Upostevaj_Privilegije Then Exit;
     Napolni_Tabelo(Glavni_Meni);
   End;

  Function TPrivilegiji.FDovoljeno2(Defolt:Boolean;Caption,Name:String):Boolean;
   Begin
     FPo_Captionu := True;
     Result := FDovoljeno(Defolt,Caption,Name);
     FPo_Captionu := False;
   End;

  Function TPrivilegiji.FDovoljeno(Defolt:Boolean;Caption,Name:String):Boolean;
   Var MojDmSQL : TDMSql;
    Fkljuc : String;
   Begin
     Result := True;
     If FPo_Captionu  Then Fkljuc := 'CAPTION'
                      Else Fkljuc := 'NAME';

    MojDmSQL := TDMSql.Create(DmSQL);
    If sqlPrioritete.Locate(Fkljuc,Name,[]) Then
     Begin
      If (FAdmin) And Defolt Then FPrivilegij_String[sqlPrioritete.FieldByName('POZICIJA_ID').AsInteger] := 'X';
      Result :=  UpperCase(FPrivilegij_String[sqlPrioritete.FieldByName('POZICIJA_ID').AsInteger])  = 'X';
      Try
       MojdmSQL.Exec('UPDATE PRIORITETE_PROJEKTOV SET UPORABLJANO = 0 WHERE PROJEKT_ID='+IntToStr(FProjekt_ID) +' AND POZICIJA_ID='+IntToStr(sqlPrioritete.FieldByName('POZICIJA_ID').AsInteger)+' ', DBNamePrioritete);
      Except
      End;
     End Else
     Begin
      sqlPrioritete.Insert;
      Replace(Caption,'&','',False);
      MojdmSQL.Query('SELECT MAX(POZICIJA_ID) AS POZICIJA_ID FROM PRIORITETE_PROJEKTOV WHERE PROJEKT_ID='+IntToStr(FProjekt_ID),DBNamePrioritete);
      sqlPrioritete.FieldByName('POZICIJA_ID').AsInteger := MojDmSQL.SQL.FieldByName('POZICIJA_ID').AsInteger+1;
      MojdmSQL.Query('SELECT MAX(VRSTNI_RED) AS VR FROM PRIORITETE_PROJEKTOV WHERE PROJEKT_ID='+IntToStr(FProjekt_ID),DBNamePrioritete);
      sqlPrioritete.FieldByName('VRSTNI_RED').AsInteger := MojDmSQL.SQL.FieldByName('VR').AsInteger+1;
      sqlPrioritete.FieldByName('PROJEKT_ID').AsInteger := FProjekt_Id;
      sqlPrioritete.FieldByName('CAPTION').AsString := Caption;
      sqlPrioritete.FieldByName('NAME').AsString := Name;
      sqlPrioritete.FieldByName('STATUS').AsInteger := 1;
      Try
       sqlPrioritete.FieldByName('UPORABLJANO').AsInteger := 0;
      Except
      End;
      Try
       sqlPrioritete.FieldByName('IZVOR_ZAPISA').AsString := GetComputerName;

      Except
      End;

      If (FAdmin) And Defolt Then FPrivilegij_String[sqlPrioritete.FieldByName('POZICIJA_ID').AsInteger] := 'X';
      Result :=  UpperCase(FPrivilegij_String[sqlPrioritete.FieldByName('POZICIJA_ID').AsInteger])  = 'X';
      sqlPrioritete.Post;
     End;

    MojDmSQL.Free;
   End;

  Procedure TPrivilegiji.Napolni_Tabelo_PodMeniji(Meni : TMenuItem);
   Var I : Integer;
       St : String;
   Begin

    For I := 0 To Meni.Count -1 Do
    If Meni.Items[I].Visible Then
     Begin
      If Meni.Items[I].Caption <> '-' Then
        Meni.Items[I].Enabled :=FDovoljeno(Meni.Items[I].Enabled, Meni.Caption+'->'+Meni.Items[I].Caption, Meni.Items[I].Name);

       St := Meni.Caption+'->'+Meni.Items[I].Caption;
       Replace(st,'&','',False);
       If Meni.Items[I].Caption <> '-' Then
        Begin
         FVrstniRedMenijev.Add(Trim(St));
         FVrstniRedMenijev_2.Add(Trim(Meni.Items[I].Name));
        End;

      Napolni_Tabelo_PodMeniji(Meni.Items[I]);
     End;
    End;


  Procedure TPrivilegiji.Napolni_Tabelo(Glavni_Meni : TMainMenu);
   Var I : Integer;
    Prvic: Boolean;
    Nova : TmenuItem;
    St : STring;
   Begin

   try

     FVrstniRedMenijev := TstringList.Create;
     FVrstniRedMenijev_2 := TstringList.Create;
     Nova := TMenuItem.Create(Application);
    dmSql.Query('SELECT PRIVILEGIJI FROM OSEBJE WHERE OSEBA_ID='+IntToStr(FOseba_ID),DBNamePrioritete);
    if dmSql.SQL.FieldByName('PRIVILEGIJI').AsString='XXL' then
      FAdmin:=true
    else
      FAdmin:=false;
     if FOseba_ID= 9999 then Fadmin:=True; // back compatibility


    sqlPrioritete := TFDQuery.Create(Self);
    sqlPrioritete.sql.Add('SELECT * FROM PRIORITETE_PROJEKTOV WHERE PROJEKT_ID='+IntToStr(FProjekt_ID));


    sqlPrioritete.ConnectionName := DBNamePrioritete;
    sqlPrioritete.UpdateOptions.RequestLive := True;
    sqlPrioritete.Open;
    dmSQL.Query('SELECT PRIVILEGIJ_STRING,STR_MESTO_ID,OPOMBA FROM PRIORITETE_OSEBJA WHERE PROJEKT_ID='+IntToStr(FProjekt_ID)+' AND OSEBA_ID='+IntToStr(FOseba_ID),DBNamePrioritete);
    Opomba := dmSQL.SQL.FieldByName('OPOMBA').AsString;
    Strm := dmSQL.SQL.FieldByName('STR_MESTO_ID').AsInteger;
    FPrivilegij_String := GetPrivilegij_String(FProjekt_ID,FOseba_ID,False); //PFDChr(dmSQL.SQL.FieldByName('PRIVILEGIJ_STRING').AsString,1500,'o');
    If (FAdmin) And
       dmSQL.SQL.EOF AND
       dmSQL.SQL.BOF
       Then Prvic := True
       Else Prvic := False;

    If Glavni_Meni <> Nil Then
    For I := 0 To Glavni_Meni.Items.Count -1 Do
     If Glavni_Meni.Items[I].Visible Then
       Begin
        Glavni_Meni.Items[I].Enabled :=FDovoljeno(Glavni_Meni.Items[I].Enabled, Glavni_Meni.Items[I].Caption, Glavni_Meni.Items[I].Name);

        St := Glavni_Meni.Items[I].Caption;
        Replace(st,'&','',False);
        FVrstniRedMenijev.Add(Trim(St));
        FVrstniRedMenijev_2.Add(Trim(Glavni_Meni.Items[I].Name));

        Napolni_Tabelo_PodMeniji(Glavni_Meni.Items[I])
       End;

     If Prvic Then
      Begin
       dmSQL.QueryLive('SELECT * FROM PRIORITETE_OSEBJA WHERE PROJEKT_ID='+IntToStr(FProjekt_ID)+' AND OSEBA_ID='+IntToStr(FOseba_ID),DBNamePrioritete);
       dmSQL.SQL.Insert;
       dmSQL.SQL.FieldByName('OSEBA_ID').AsInteger := FOseba_ID;
       dmSQL.SQL.FieldByName('PROJEKT_ID').AsInteger := FProjekt_ID;
       dmSQL.SQL.FieldByName('PRIVILEGIJ_STRING').AsString := FPrivilegij_String;
       dmSQL.SQL.FieldByName('STATUS').AsInteger := 1;
       dmSQL.SQL.Post;
      End;

     sqlPrioritete.Close;
     sqlPrioritete.free;

    If Glavni_Meni <> Nil Then
    If FAdmin Then
     Begin
      Nova.Visible := True;
      Nova.Enabled := True;
     End Else
      Nova.Visible := Nova.Enabled;

   finally
      FVrstniRedMenijev.Free;
      FVrstniRedMenijev_2.Free;
   end;


   End;

initialization
 Privilegiji := TPrivilegiji.Create(Application);
finalization
// Privilegiji.Free;
// Privilegiji := Nil;
end.

