unit EmaConst;
interface
Type  TPLZPlacujemo = Function(Racun_id:LongInt;Var Boniteta:Integer;Var ST_Kartice:String;Var Datum_Zadnjega_Azuriranja:TDateTime;PodTip_Kartice:String;Var Znesek_Novi:Double):Boolean of object;
Type  TNatisni_Slip = Function(Dodaten_Opis,Slip:String):Boolean of object;
Type  TPreveri_Boniteto =  Function (ST_Kartice:String;Var Boniteta_ID:Integer;Var DatumOd,DatumDo:TDateTime):Boolean of object;
Type TSporocilo = Class
 Private
  FDataString : String;
  FInfoString : String;
  FDescString : String;
   //-----Reading
   Function Polje(InfoStr:String;Katero_Polje:Integer;DataStr:String):String; //vrne polje iz dataStr
   //-----General
   Function Pravilo(InfoStr:String;Katero_Polje:Integer) : String; // Vrne npr N4
   Function MinDolzina(PraviloStr:String):Integer; //minimalna dolžina polja N2 =2, n2=0
   Function MaxDolzina(PraviloStr:String):Integer; //Maximalna dolžina polja  N2 =2, n2=2
   Function Stevilo_Polj(InfoStr:String): Integer; // Vrne število polj v InfoStr
   Function Tip_Polja(PraviloStr:String): String; //Vrne prvo èrko definicije, Ali pa E-Error
   function LeftPadChr(const Niz:string;Len:Integer;Ch:Char):string;
   //-----Writing
   Procedure Napolni_Defolt(InfoStr:String;Var DataStr:String);
   Procedure Spremeni_Polje(InfoStr:String;Var DataStr:String;Katero_Polje:Integer;Vrednost:String);
   //-----Handling
   Procedure FVpisi_Sporocilo(Value : STring);
   Procedure FVpisi_Tip(Value : STring);
   Function  FBeri_Tip : String;
   Function  FBeriFieldByName(ImePolja:String):String;
   Procedure FPisiFieldByName(ImePolja:String;Value:String);
   public
     property FieldByName[ImePolja:String] : String Read FBeriFieldByName Write FPisiFieldByName;
 Published
  Property Sestavljeno_Sporocilo : String Read FDataString Write FVpisi_Sporocilo;
  Property Tip_Sporocila : String Read FBeri_Tip Write FVpisi_Tip;
  Function Info : String;
End;

Type TSporocilnik = Class
 Private
  FStringi : Array[1..2,1..10] Of String; //In, Out stringi
  FAPZ_Zadnjega_Uspesnega_Preverjanja_Pina : String;
  Procedure Sprosti_Vrsto;
  Function  Index_Vrste(Tip : String):Integer;
  Function Handle_Error_Messages(Msg:String):Boolean;
  Function  Poslji_Zahtevek(Invisible:Boolean;Opis:String;OutMsg : STring; Var InMsg : STring):Integer; //0=OK
  Function Placaj_Z_Kreditno_Kartico(Racun_ID:Integer;Znesek:Double;VRocni_Vnos:Boolean;Natakar_ID:Integer;Var Podtip_Rocni : STring;Storno:Boolean;Transaction_Number_Voice:String;Authorization_Code_Voice:String):Boolean; //1
  Function Potrdi_Transakcijo:Boolean;
  Function Rocni_Vnos(Var Iso2 : STring;Var Naziv : String;Var PodTip:String):Integer; //0-OK, -1 Escape, 1-napaka vri vnosu 2-ni dovoljen roèni vnos
  Procedure Reset_Terminal;
 Public
  PLZPlacujemo : TPLZPlacujemo;

 Published
  Function Preberi_Lojalnost(Var Boniteta:Integer;Var ST_Kartice:String;Var Datum_Zadnjega_Azuriranja:TDateTime;Var Naziv_Kupca:String):Boolean;
  Function Preklici_Transakcijo(Dummy:Boolean):Boolean;
  Function Preveri_Pin(A3:String):Boolean;
  Function Beri_lojalnostno_Kartico(Var Boniteta:Integer;Var Datum_Zadnjega_Azuriranja:TDateTime;Var AppZone1,AppZone2,AppZone3 : STring;Var ST_Kartice : String):Boolean;
  Function Pisi_lojalnostno_Kartico(Boniteta:Integer;Datum_Zadnjega_Azuriranja:TDateTime;AppZone1,AppZone2,AppZone3 : STring):Boolean;
  Function Preveri_Lojalnostno_Kartico:Boolean;
  Function Placaj_Z_Kreditno_Kartico_Complete(Racun_id,Pozicija_ID:LongInt;Znesek: Double;Storno:Boolean;VRocni_Vnos:Boolean;Natakar_ID:Integer;Var Lojalnost_ID:Integer;Var St_KArtice : String;Var Datum_Zadnjega_Azuriranja:TDateTime):Boolean;
  Procedure Beri_Iz_INI;
  Procedure Pisi_V_INI;


End;

Procedure Pripravi_Kreditno_Kartico(Osnovni_Ini:String;DB_User:String);
Function  Placaj_Z_Kreditno_Kartico_Complete(Racun_id,Pozicija_ID:LongInt;Znesek: Double;Storno:Boolean;VRocni_Vnos:Boolean;Natakar_ID:Integer;Var Lojalnost_ID:Integer;Var St_KArtice : String;Var Datum_Zadnjega_Azuriranja:TDateTime):Boolean;


Var EmaSporocilo : TSporocilo;
    Sporocilnik  : TSporocilnik;
    IniFileNameEma  : String = 'X:\delphap3\test_ema\Ema.ini';
    Terminal_ID  : STring = 'P0000000';
    Cash_Register_ID : String = '00';
    Sequential_Number:Integer = 1;
    Transaction_NUmber:Integer= 1;
    Magna_Chip_Dummy_Batch_Number : String = '0002';
    Magna_Chip_Dummy_TID_Number   : String = 'M0000000';
    Magna_Chip_Dummy_UID_Number   : STring = '9110';
    Magna_Chip_Dummy_Transaction_Number : STring = '0001';
    Magna_Samo_Skozi_Cip                : Boolean = True;
    Preverjam_PIN                       : Boolean = False;
    Slip_Merchant_Name                  : STring = 'PETROL d.d.';
    Slip_Merchant_Address               : STring = 'Ljubljana, Dunajska 50';
    Slip_Merchant_DS                    : STring = 'Davèna številka:80267432';
    DZH_Datum_ZadnjegaIzracuna_HOst     : TDateTime;
    Debug_MOde_File                     : String = 'C:\Logs\EmaLog.txt';
    Storno_Void                         : Boolean;
    Napacna_St_Transakcije              : Boolean;
    IP_Ema_Serverja                     : String = '10.8.26.2';
    Port_Ema_Serverja                   : Integer = 6000;

    Ema_Natakar_Naziv                   : String = '';
    Ema_Natakar_ID                      : Integer;
    DB_USER_Tabele                      : String = 'GASTRO';
    Ema_Projekt_ID                      : Integer = 0;

Const Stx = Chr(2);
      Etx = Chr(3);
      FS  = Chr(28);
    INI_Section_Petrol_Ema      = 'Èitalec kreditnih kartic - eMa';
//    INI_Pot_Do_Ema_Ini_Datoteke = 'Pot do INI datoteke za projekt eMa';

implementation
Uses StrFunc, SysUtils, IniFiles,Dialogs,FormEmaSend,MyDialog, Forms,
     Controls, DataEma, DialogKreditne_KarticeEma,FormBoniteta,{FormRacunGlava,}
     {DataRacuni,}{KasaVariable, }DialogRocnaAvtorizacijaEma,{AppGlob,}{KasaIni,}ShellApi,UnitPrevod;
Function  Placaj_Z_Kreditno_Kartico_Complete(Racun_id,Pozicija_ID:LongInt;Znesek: Double;Storno:Boolean;VRocni_Vnos:Boolean;Natakar_ID:Integer;Var Lojalnost_ID:Integer;Var St_KArtice : String;Var Datum_Zadnjega_Azuriranja:TDateTime):Boolean;
Begin
 If Sporocilnik = Nil Then
  BEgin
   ShowMessage('Klièi proceduro "Pripravi_Kartico" !');
   Exit;
  End;
 Result := Sporocilnik.Placaj_Z_Kreditno_Kartico_Complete(Racun_id,Pozicija_ID,Znesek,Storno,VRocni_Vnos,Natakar_ID,Lojalnost_ID,St_KArtice,Datum_Zadnjega_Azuriranja);
End;

Procedure Pripravi_Kreditno_Kartico(Osnovni_Ini:String;DB_User:String);
 Begin
  IniFileNameEma := Osnovni_Ini;
  DB_USER_Tabele := DB_User;
  Try
   EmaSporocilo := TSporocilo.Create;
   Sporocilnik := TSporocilnik.Create;
   Sporocilnik.FAPZ_Zadnjega_Uspesnega_Preverjanja_Pina := '';
   Sporocilnik.Beri_Iz_INI;
  Except
  End;
  Try
   DmEma := TDmEma.Create(Application);
   FrmBoniteta := TFrmBoniteta.Create(Application);
   DlgRocnaAvtorizacijaEma := TDlgRocnaAvtorizacijaEma.Create(Application);
   FrmEmaSend := TFrmEmaSend.Create(Application);
  Except
  End;
 End;

Procedure TSporocilnik.Beri_Iz_INI;
 Begin
//   PLZPlacujemo := FrmRacGlava.Preveri_Lojalnost_Ze_Placujemo;

//  With TiniFile.Create(AppGlob.IniFileName) Do
//   Begin
//    IniFileNameEma := ReadString(INI_Section_Petrol_Ema,INI_Pot_Do_Ema_Ini_Datoteke,INI_Pot_Do_Ema_Ini_Datoteke);
//   End;

  With TiniFile.Create(IniFileNameEma) Do
   Begin

    Terminal_ID          := ReadString(INI_Section_Petrol_Ema,'Terminal ID',Terminal_ID);
    Cash_Register_ID     := ReadString(Ini_Section_Petrol_Ema,'Cash register ID',Cash_Register_ID);
    Sequential_Number    := ReadInteger(Ini_Section_Petrol_Ema,'Sequential number',Sequential_Number);
    Transaction_NUmber   := ReadInteger(Ini_Section_Petrol_Ema,'Transaction number',Transaction_NUmber);
    Magna_Chip_Dummy_Batch_Number       := ReadString(INI_Section_Petrol_Ema,'Dummy Batch number',Magna_Chip_Dummy_Batch_Number);
    Magna_Chip_Dummy_TID_Number         := ReadString(INI_Section_Petrol_Ema,'Dummy TID number',Magna_Chip_Dummy_TID_Number);
    Magna_Chip_Dummy_UID_Number         := ReadString(INI_Section_Petrol_Ema,'Dummy UID number',Magna_Chip_Dummy_UID_Number);
    Magna_Chip_Dummy_Transaction_Number := ReadString(INI_Section_Petrol_Ema,'Dummy Transaction number',Magna_Chip_Dummy_Transaction_Number);
    Magna_Samo_Skozi_Cip                := ReadBool(INI_Section_Petrol_Ema,'Magna samo skozi èip',Magna_Samo_Skozi_Cip);
    Preverjam_PIN                       := ReadBool(INI_Section_Petrol_Ema,'Preverjam PIN pri Magni',Preverjam_PIN);
    Slip_Merchant_Name                  := ReadString(INI_Section_Petrol_Ema,'Slip - Merchant name',Slip_Merchant_Name);
    Slip_Merchant_Address               := ReadString(INI_Section_Petrol_Ema,'Slip - Merchant address',Slip_Merchant_Address);
    Slip_Merchant_DS                    := ReadString(INI_Section_Petrol_Ema,'Slip - Merchant DŠ',Slip_Merchant_DS);
    DZH_Datum_ZadnjegaIzracuna_HOst     := StrToDate(ReadString(INI_Section_Petrol_Ema,'Datum zadnjega izraèuna bonitetnih razredov na hostu',DateToStr(DZH_Datum_ZadnjegaIzracuna_HOst)));
    Debug_MOde_File                     := ReadString(INI_Section_Petrol_Ema,'Datoteka za LOG komunikacije z POS terminalom',Debug_MOde_File);
    IP_Ema_Serverja                     := ReadString(INI_Section_Petrol_Ema,'IP eMa POS serverja',IP_Ema_Serverja);
    Port_Ema_Serverja                   := ReadInteger(INI_Section_Petrol_Ema,'Port eMa POS serverja',Port_Ema_Serverja);
    Ema_Projekt_ID                      := ReadInteger(INI_Section_Petrol_Ema,'Šifra projekta - Tabela SLIP',Ema_Projekt_ID);
//    DZH_Datum_ZadnjegaIzracuna_HOst     := Date -50;
   End;
 End;

Procedure TSporocilnik.Pisi_V_INI;
 Begin
 if FileExists(IniFileNameEma) then
  With TiniFile.Create(IniFileNameEma) Do
   Begin
    WriteString(INI_Section_Petrol_Ema,'Terminal ID',Terminal_ID);
    WriteString(INI_Section_Petrol_Ema,'Cash register ID',Cash_Register_ID);
    WriteInteger(INI_Section_Petrol_Ema,'Sequential number',Sequential_Number);
    WriteInteger(INI_Section_Petrol_Ema,'Transaction number',Transaction_NUmber);
    WriteString(INI_Section_Petrol_Ema,'Dummy Batch number',Magna_Chip_Dummy_Batch_Number);
    WriteString(INI_Section_Petrol_Ema,'Dummy TID number',Magna_Chip_Dummy_TID_Number);
    WriteString(INI_Section_Petrol_Ema,'Dummy UID number',Magna_Chip_Dummy_UID_Number);
    WriteString(INI_Section_Petrol_Ema,'Dummy Transaction number',Magna_Chip_Dummy_Transaction_Number);
    WriteBool(INI_Section_Petrol_Ema,'Magna samo skozi èip',Magna_Samo_Skozi_Cip);
    WriteBool(INI_Section_Petrol_Ema,'Preverjam PIN pri Magni',Preverjam_PIN);
    WriteString(INI_Section_Petrol_Ema,'Slip - Merchant name',Slip_Merchant_Name);
    WriteString(INI_Section_Petrol_Ema,'Slip - Merchant address',Slip_Merchant_Address);
    WriteString(INI_Section_Petrol_Ema,'Slip - Merchant DŠ',Slip_Merchant_DS);
    WriteString(INI_Section_Petrol_Ema,'Datum zadnjega izraèuna bonitetnih razredov na hostu',DateToStr(DZH_Datum_ZadnjegaIzracuna_HOst));
    WriteString(INI_Section_Petrol_Ema,'Datoteka za LOG komunikacije z POS terminalom',Debug_MOde_File);
    WriteString(INI_Section_Petrol_Ema,'IP eMa POS serverja',IP_Ema_Serverja);
    WriteInteger(INI_Section_Petrol_Ema,'Port eMa POS serverja',Port_Ema_Serverja);
    WriteInteger(INI_Section_Petrol_Ema,'Šifra projekta - Tabela SLIP',Ema_Projekt_ID);
   End;
 End;

   Function AlfaNumericno(St : String) : Boolean;
    Var I : Integer;
    Begin
     Result := True;
     For I := 1 To Length(St) Do
      If Not( st[I] In ['1','2','3','4','5','6','7','8','9','0']) Then Result :=False;
    End;

 Procedure TSporocilnik.Reset_Terminal;
  Begin

   FrmEmaSend.V_Transakciji := False;
   Try
//    ShellExecute(Application.Handle, 'open','C:\EnePos\Bin\enePOSClient.exe', nil, nil, 0);
//    WinExec(
//    PrenosSank.IzvediProgram('C:\EnePos\Bin\enePOSClient.exe');
//    FMXUtils.ExecuteFile('C:\EnePos\Bin\enePOSClient.exe','','C:\EnePos\Bin\',0);
//    FrmEmaSend.Delay(500);
    FrmEmaSend.CS.Open;
   Except
   End;
//   FrmEmaSend.CS.Socket.Close;
//   FrmEmaSend.CS.Open;

(*   Try
    FrmEmaSend.Free;
    FrmEmaSend := Nil;
   Except
   End;

    Try
     FrmEmaSend := TFrmEmaSend.Create(Application);
    Except
    End;*)
  End;

 Function TSporocilnik.Preberi_Lojalnost(Var Boniteta:Integer;Var ST_Kartice:String;Var Datum_Zadnjega_Azuriranja:TDateTime;Var Naziv_Kupca:String):Boolean;
  Begin
   Result := FrmBoniteta.Preberi_Lojalnost(Boniteta,ST_Kartice,Datum_Zadnjega_Azuriranja,Naziv_Kupca);
  End;

 Function  TSporocilnik.Poslji_Zahtevek(Invisible:Boolean;Opis:String;OutMsg : STring; Var InMsg : STring):Integer; //0=OK
  Begin
   FrmEmaSend.Caption :=Opis;
   If Not(Invisible) Then FrmEmaSend.Show;
   Result := FrmEmaSend.Poslji_Zahtevek(OutMsg,InMsg);
  End;

 Function  TSporocilnik.Rocni_Vnos(Var Iso2 : STring;Var Naziv : String;Var PodTip:String):Integer; //0-OK, -1 Escape, 1-napaka vri vnosu 2-ni dovoljen roèni vnos
  Var Veljavnost, St_Kartice : String;
  Begin
   Try
    DlgKreditne_KarticeEma := TDlgKreditne_KarticeEma.Create(Application);
   Except
    Result := 2;
    Exit;
   End;

   DlgKreditne_KarticeEma.MESt_Kartice.Text := '';
   DlgKreditne_KarticeEma.MEVeljavnost.Text := '';
   DlgKreditne_KarticeEma.Caption := 'Roèni vnos kreditne kartice';
   Repeat;
   DlgKreditne_KarticeEma.ShowModal;
   Case DlgKreditne_KarticeEma.ModalResult  Of
    mrCancel: Result := -1;
    mrOk    : Begin
               Result := 0;
               Naziv := DlgKreditne_KarticeEma.CBTip_Kartice.Items[DlgKreditne_KarticeEma.CBTip_Kartice.ItemIndex];
               Veljavnost := DlgKreditne_KarticeEma.MEVeljavnost.Text;
               St_Kartice := DlgKreditne_KarticeEma.MESt_Kartice.Text;
               PodTip     := DlgKreditne_KarticeEma.MEPodTip.Text;
               Replace(Veljavnost,'.','',false);
               Replace(St_Kartice,'-','',False);
               Replace(St_Kartice,' ','',False);
               Try
                If (StrToInt(RightStr(Veljavnost,2)) > 0) And (StrToInt(RightStr(Veljavnost,2)) < 13) Then
                 Begin
                  If (StrToInt(LeftStr(Veljavnost,2)) > -1) And (StrToInt(LeftStr(Veljavnost,2)) < 100) Then
                   Begin
                    If AlfaNumericno(ST_Kartice) Then Result := Result
                                                 Else Result := 1;
                   End Else Result := 1;
                 End Else Result := 1;

               Except
                Result := 1;
               End;
              End;
     End; //case

      //Preverimo še bin, samo èe prej vse štima
   If Result = 0 Then
    Result := dmEma.Preveri_Tip_Rocen(Naziv,ST_Kartice);

   Case Result Of
    1: DlgKreditne_KarticeEma.Caption := 'Napaka pri vnosu!';
    2: DlgKreditne_KarticeEma.Caption := 'Napaka pri številki kartice!';
    3: DlgKreditne_KarticeEma.Caption := 'Napaka pri izbiri tipa kartice!';
    4: DlgKreditne_KarticeEma.Caption := 'Za ta tip kartic ni dovoljen roèni vnos!';
    End;
  Until Result < 1;

    Iso2 := St_Kartice+'='+Veljavnost;
   Try
    DlgKreditne_KarticeEma.Free;
   Except
   End;
 End;

Function TSporocilnik.Placaj_Z_Kreditno_Kartico_Complete(Racun_id,Pozicija_ID:LongInt;Znesek: Double;Storno:Boolean;VRocni_Vnos:Boolean;Natakar_ID:Integer;Var Lojalnost_ID:Integer;Var St_KArtice : String;Var Datum_Zadnjega_Azuriranja:TDateTime):Boolean;
 Var Skozi_Magnet, Skozi_Cip : Boolean;
     I : Integer;
     TmpMsg1,TmpMsg2,TmpMsg3 :TSporocilo;
     Zaporna_Lista_ID : Integer;
     Avtorizacijska_Koda : STring;
     Lojalna             : Boolean;
     Tip_Kartice         : String;
     PodTip              : String;
     Magna_Storno        : Boolean;
     Potrebno_Preklicat  : Boolean;
 Begin
  Ema_Natakar_Naziv := DmEma.Naziv_Natakar(Natakar_ID);
  Ema_Natakar_ID := Natakar_ID;
  Zaporna_Lista_ID := 0;
  Storno_Void := True;
  Potrebno_Preklicat := False;
  If Storno Then
   Begin
    If dmEma.Je_Magna(Racun_ID,Pozicija_ID)
       Then Magna_Storno := True
       Else Magna_Storno := False;
   End Else Magna_Storno := False;

  Skozi_Magnet := False;
  Skozi_Cip    := False;
 If Not Magna_Storno Then
  Begin
    If NoT(Placaj_Z_Kreditno_Kartico(Racun_ID,Znesek,VRocni_VNos,Natakar_ID,PodTip,Storno,'','')) Then
     Begin
      If DaNe('Napaka pri komunikaciji! Ponovim?') = MrYes Then
       Begin
        Reset_Terminal;
        Result :=  Placaj_Z_Kreditno_Kartico_Complete(Racun_id,Pozicija_ID,Znesek,Storno,VRocni_Vnos,Natakar_ID,Lojalnost_ID,St_KArtice,Datum_Zadnjega_Azuriranja);
        Exit;
       End Else
       Begin//Napaka pri komunikaciji - izhod
        Reset_Terminal;
        Result := False;
        Exit;
       End;//Napaka pri komunikaciji - izhod
     End;//Oèitno je šlo pri plaèilu z terminalom vse OK
     //Èas da preverimo kakšno plaèilo je bilo
     I := Index_Vrste('00');
     TmpMsg1 := TSporocilo.Create;
     TmpMsg2 := TSporocilo.Create;
     TmpMsg1.Sestavljeno_Sporocilo := FStringi[2,I];
     If TmpMsg1.Tip_Sporocila  = '31' Then
      Begin
       Skozi_Magnet := False;
       Skozi_Cip    := True;
      End Else
     If TmpMsg1.Tip_Sporocila = '10' Then
      Begin
       Skozi_Magnet := True;
       Skozi_Cip    := False;
      End Else
     If TmpMsg1.Tip_Sporocila = '-1' Then //Esc v roènem vnosu
      Begin
       Result := False;
       Exit;
      End Else
      Begin //do sem se prebijejo Errorji
       If (TmpMsg1.Tip_Sporocila = '22') And Not(VRocni_Vnos) Then
        If TmpMsg1.FieldByName['Display_Message'] = 'NI PODATKOV O KARTICI' Then
         Begin
          Result := Placaj_Z_Kreditno_Kartico_Complete(Racun_id,Pozicija_ID,Znesek,Storno,True,Natakar_ID,Lojalnost_ID,St_KArtice,Datum_Zadnjega_Azuriranja);
          TmpMsg1.Free;
          TmpMsg2.Free;
          Exit;
         End;
       Result := False;
       TmpMsg1.Free;
       TmpMsg2.Free;
       Exit;
      End;

  //--------Preverjanje loèeno za magnet(roèni vnos) in èip ------------
     If Skozi_Magnet (*And Not(VRocni_Vnos)*) Then
      Begin   //Skozi Magnet
       If VRocni_Vnos
       Then Tip_KArtice :=dmEma.Tip_Kartice(TmpMsg1.FieldByName['Card_Number'])
       Else Tip_KArtice :=dmEma.Tip_Kartice_Pos_Naziv(TmpMsg1.FieldByName['Company_Name']);
        If (Tip_KArtice='PET')
            And Not(VRocni_Vnos)
            And Magna_Samo_Skozi_Cip Then
         Begin
          VRedu('UPORABI ÈIP!');
          Preklici_Transakcijo(True);
          Result := Placaj_Z_Kreditno_Kartico_Complete(Racun_id,Pozicija_ID,Znesek,Storno,VRocni_Vnos,Natakar_ID,Lojalnost_ID,St_KArtice,Datum_Zadnjega_Azuriranja);
          Exit;
         End;

         If Tip_KArtice='ERR' Then
          Begin
           VRedu('S kartico '+TmpMsg1.FieldByName['Company_Name']+' ni dovoljeno plaèevanje!');
           Result := False;
           TmpMsg1.Free;
           TmpMsg2.Free;
           Exit;
          End;

        TmpMsg2.Sestavljeno_Sporocilo := 'M2'+TmpMsg1.FieldByName['Card_ISO2'];
        If Not(VRocni_Vnos) Then
         Begin
          If Tip_KArtice='PET'
             Then PodTip := TmpMsg2.FieldByName['TIPKART']
             Else PodTip := ''; //ostale kartice nimajo podtipov
         End;
        //drugaèe podtip dobimo

        If TmpMsg1.FieldByName['Transaction_Flag']='00' Then
         Begin
          If DaNe('Napaka pri zahtevku! Ponovim?')=mrYes
             Then Result := Placaj_Z_Kreditno_Kartico_Complete(Racun_id,Pozicija_ID,Znesek,Storno,VRocni_Vnos,Natakar_ID,Lojalnost_ID,St_KArtice,Datum_Zadnjega_Azuriranja)
             Else Result := False;
          Exit;
         End Else
        If TmpMsg1.FieldByName['Transaction_Flag']='01' Then
         Begin
          If DmEma.Preveri_Zaporno_Listo(TmpMsg1.FieldByName['Card_Number'], Zaporna_Lista_ID,Tip_Kartice)  Then
           Begin
            If DmEma.Preveri_Omejitve(TmpMsg1.FieldByName['Card_Number'],PodTip,Racun_ID, Avtorizacijska_Koda,Lojalna,Tip_Kartice)
               Then Result := True
               Else Result := False;
           End Else
           Begin
            Result := False;
           End;
         End Else
        If TmpMsg1.FieldByName['Transaction_Flag']='02' Then
         Begin
          If DmEma.Preveri_Zaporno_Listo(TmpMsg1.FieldByName['Card_Number'], Zaporna_Lista_ID,Tip_Kartice)  Then
           Begin
            If DmEma.Preveri_Omejitve(TmpMsg1.FieldByName['Card_Number'],PodTip,Racun_ID, Avtorizacijska_Koda,Lojalna,Tip_Kartice)
               Then Result := True
               Else Result := False;
           End Else
           Begin
            Result := False;
           End;
         End Else
        If TmpMsg1.FieldByName['Transaction_Flag']='03' Then
         Begin
          If DmEma.Preveri_Zaporno_Listo(TmpMsg1.FieldByName['Card_Number'], Zaporna_Lista_ID,Tip_Kartice)  Then
           Begin
            If DmEma.Preveri_Omejitve(TmpMsg1.FieldByName['Card_Number'],PodTip,Racun_ID, Avtorizacijska_Koda,Lojalna,Tip_Kartice)
               Then
                Begin
                 If dmEma.Rocna_Avtorizacija(TmpMsg1.FieldByName['Card_Number'],Avtorizacijska_Koda,Tip_Kartice) Then
                  Begin
                   If Placaj_Z_Kreditno_Kartico(Racun_ID,Znesek,VRocni_VNos,Natakar_ID,PodTip,Storno,TmpMsg1.FieldByName['Transaction_Number'],Avtorizacijska_Koda) Then
                    Begin
                     I := Index_Vrste('00');
                     TmpMsg1.Sestavljeno_Sporocilo := FStringi[2,I];
                     If TmpMsg1.Tip_Sporocila <> '10' Then
                      Begin
                       VRedu('Napaka pri avtorizaciji!');
                       Result := False;
                       TmpMsg1.Free;
                       TmpMsg2.Free;
                       Exit;
                      End;
                     TmpMsg2.Sestavljeno_Sporocilo := 'M2'+TmpMsg1.FieldByName['Card_ISO2'];
                     If (TmpMsg1.FieldByName['Transaction_Flag']='01') Or
                        (TmpMsg1.FieldByName['Transaction_Flag']='02')
                        Then Result := True
                        Else
                     If (TmpMsg1.FieldByName['Transaction_Flag']='00') Or
                        (TmpMsg1.FieldByName['Transaction_Flag']='03') Or
                        (TmpMsg1.FieldByName['Transaction_Flag']='04') Or
                        (TmpMsg1.FieldByName['Transaction_Flag']='05') Or
                        (TmpMsg1.FieldByName['Transaction_Flag']='06')
                        Then
                         Begin
                          VRedu('Napaka pri avtorizaciji');
                          Result := False;
                         End;
                    End Else
                    Begin
                     VRedu('Napaka pri komunikaciji!');
                     Result := False;
                     TmpMsg1.Free;
                     TmpMsg2.Free;
                     Exit;
                    End;
                  End Else
                  Begin
                   Result := False;
                  End;
                End Else Result := False;
           End Else
           Begin
            Result := False;
           End;
         End Else
        If TmpMsg1.FieldByName['Transaction_Flag']='04' Then
         Begin
           VRedu('Zavrnjeno');
           Result := False;
         End Else
        If TmpMsg1.FieldByName['Transaction_Flag']='05' Then
         Begin
           Result := Placaj_Z_Kreditno_Kartico_Complete(Racun_id,Pozicija_ID,Znesek,Storno,True,Natakar_ID,Lojalnost_ID,St_KArtice,Datum_Zadnjega_Azuriranja);
         End Else
        If TmpMsg1.FieldByName['Transaction_Flag']='06' Then
         Begin
           VRedu('Napaka pri avtorizaciji');
           Result := False;
         End Else
         Begin
          VRedu('Neznan odgovor');
          Result := False;
         End;

      End Else//Skozi Magnet
     If Skozi_Cip And Not(VRocni_Vnos) Then
      Begin    //Skozi èip
        TmpMsg2.Sestavljeno_Sporocilo := 'A3'+TmpMsg1.FieldByName['App_Zone3_Data'];
        PodTip        := TmpMsg2.FieldByName['CTN'];
        Tip_Kartice   := 'PET'; //samo Magna gre skozi ÈIP

        If TmpMsg1.FieldByName['Transaction_Flag']='00' Then
         Begin
          If Preveri_PIN(TmpMsg1.FieldByName['App_Zone3_Data']) Then
           Begin
            If DmEma.Preveri_Zaporno_Listo(TmpMsg2.FieldByName['PAN'], Zaporna_Lista_ID,Tip_Kartice)  Then
             Begin
              If DmEma.Preveri_Omejitve(TmpMsg2.FieldByName['PAN'],PodTip,Racun_ID, Avtorizacijska_Koda,Lojalna,Tip_Kartice)
                 Then Result := True
                 Else Result := False;
             End Else
             Begin
              Result := False;
             End;
            End Else
            Begin
             VRedu('Napaèna PIN koda');
             Result := False
            End;
         End Else
        If TmpMsg1.FieldByName['Transaction_Flag']='01' Then
         Begin
          VRedu('Ni kartice');
          Result := False;
         End Else
        If TmpMsg1.FieldByName['Transaction_Flag']='02' Then
         Begin
          VRedu('TimeOut');
          Result := False;
         End Else
        If TmpMsg1.FieldByName['Transaction_Flag']='03' Then
         Begin
          VRedu('Napaèen PIN');
          Result := False;
         End Else
         Begin
          VRedu('Neznan odgovor');
          Result := False;
         End;
      End; //Skozi èip

  //------Napolnimo SLIP--------------------

   If Lojalna And Skozi_Cip And Not(VRocni_Vnos) And Not(Storno) Then
    Begin //Napolnimo kar se tièe Lojalnosti
       Try
        TmpMsg3 := TSporocilo.Create;
       Except
       End;
       TmpMsg3.Sestavljeno_Sporocilo := 'A1'+TmpMsg1.FieldByName['App_Zone1_Data'];
       Try
        Lojalnost_ID := StrToInt(TmpMsg3.FieldByName['Boniteta']);
       Except
        Lojalnost_ID := 0;
       End;

       Try
        Datum_Zadnjega_Azuriranja := EncodeDate(StrToInt(LeftStr(TmpMsg3.FieldByName['Datum_Azur'],4)),
                                                StrToInt(RightStr(LeftStr(TmpMsg3.FieldByName['Datum_Azur'],6),2)),
                                                StrToInt(RightStr(LeftStr(TmpMsg3.FieldByName['Datum_Azur'],8),2)));
       Except
        Datum_Zadnjega_Azuriranja := Date - 3560;
       End;
        TmpMsg3.Sestavljeno_Sporocilo := 'A3'+TmpMsg1.FieldByName['App_Zone3_Data'];
        ST_Kartice := TmpMsg3.FieldByName['PAN'];
       Try
        TmpMsg3.Free;
       Except
       End;
//       If dmEma.Je_Lojalna(St_Kartice,Tip_Kartice, PodTip) Then
       Try
        PLZPlacujemo(Racun_ID,Lojalnost_ID,ST_Kartice,Datum_Zadnjega_Azuriranja,PodTip,Znesek);
       Except
       End;
    End Else
    Begin
     Lojalnost_ID := 0;
     ST_Kartice   := '';
     Datum_Zadnjega_Azuriranja := Date-3560;
    End;
  End Else
  Begin
   Result := True;//Magna_Storno
   Try
    TmpMsg1 := TSporocilo.Create;
    TmpMsg2 := TSporocilo.Create;
   Except
   End;
  End;

 If Storno And Not(Magna_Storno) And Skozi_Magnet Then
  If dmEma.ST_Kartice(Racun_ID) <> TmpMsg1.FieldByName['Card_Number'] Then
   Begin
    VRedu('Številka kartice ni enaka originalni številki');
    Potrebno_Preklicat := True;
    Result := False;
   End;

 Try
  If Not(Potrebno_Preklicat) Then dmEma.Napolni_Slip_Tabelo(Racun_id,Pozicija_ID,TmpMsg1.Sestavljeno_Sporocilo,Zaporna_Lista_ID,Avtorizacijska_Koda,PodTip,Result,Storno,{dmRacuni.Znesek_Buffer}Znesek,Tip_Kartice);
 Except
 End;
//------Še potrdimo transakcijo-----------
 If Potrebno_Preklicat Then
  Begin
   Result := False;
   Preklici_Transakcijo(True);
  End Else
 If Not(Magna_Storno) Then
  If Not Potrdi_Transakcijo Then
   Begin
    VRedu('Transakcija je preklicana');
    Result := False;
    Preklici_Transakcijo(True);
   End;


  Try
   TmpMsg2.Free;
   TmpMsg1.Free;
  Except
  End;
 End;

Function  TSporocilnik.Index_Vrste(Tip : String):Integer;
Var I : Integer;
 Begin
  For I := 1 To 10 do
   Begin
    If (LeftStr(FStringi[1,I],Length(Tip))=Tip) Or
       (LeftStr(FStringi[2,I],Length(Tip))=Tip) Then
        Begin
         Result := I;
         Exit;
        End;
   End;
   Result := 100;
 End;

Procedure TSporocilnik.Sprosti_Vrsto;
Var I : Integer;
 Begin
  For I := 9 DownTo 1 Do
   Begin
     FStringi[1,I+1] := FStringi[1,I];
     FStringi[2,I+1] := FStringi[2,I];
   End;
   FStringi[1,1] := '';
   FStringi[2,1] := '';
 End;


Function TSporocilnik.Handle_Error_Messages(Msg:String):Boolean;
 Var TmpSporocilo : TSporocilo;
 Begin
  Napacna_St_Transakcije := False;
  TmpSporocilo := TSporocilo.Create;
  TmpSporocilo.Sestavljeno_Sporocilo := Msg;
  Result := True;
  If TmpSporocilo.Tip_Sporocila ='10' Then
   Begin
   //odgovor z magnetom
//   VRedu('Kartica je bila prebrana skozi magnet');
   End Else
  If TmpSporocilo.Tip_Sporocila ='31' Then
   Begin
    If (TmpSporocilo.FieldByName['Transaction_Flag']='01')
     Then VRedu('Kartice ni v èitalcu') Else
    If (TmpSporocilo.FieldByName['Transaction_Flag']='02')
     Then VRedu('Kartice ni v èitalcu - TimeOut');
   End Else
  If TmpSporocilo.Tip_Sporocila ='22' Then
   Begin
   //Error
    If TmpSporocilo.FieldByName['Display_Message'] = 'WAIT CONFIRMS.' Then
     Begin
      VRedu('Napaka - transakcija ni bila potrjena!');
//      FrmEmaSend.Delay(2000);
      Result := Preklici_Transakcijo(True);
      Result := Preklici_Transakcijo(True);
      Exit;
     End Else
    If (TmpSporocilo.FieldByName['Display_Message'] = 'INVALID TICKET NUMBER')
       Or (TmpSporocilo.FieldByName['Display_Message'] = 'NAPAÈNA ŠT-TRANSAKCIJE')
       Or (TmpSporocilo.FieldByName['Display_Message'] = 'NAPAÈNA ŠT.TRANSAKCIJE') Then
     Begin
      Napacna_St_Transakcije := True;
      Result := False;
     End Else
     VRedu(PrevedenTekst('Napaka ')+TmpSporocilo.FieldByName['Display_Message']);
   End Else
  If TmpSporocilo.Tip_Sporocila ='33' Then
   Begin //pisanje na app zone
   If (TmpSporocilo.FieldByName['Write_App_Zone1_Succ']='N') //Or
//      (TmpSporocilo.FieldByName['Write_App_Zone2_Succ']='N')
    Then VRedu('Zapis na kartico NI uspel!')
    Else VRedu('Zapis na kartico je uspel');
   End Else
  If TmpSporocilo.Tip_Sporocila ='35' Then
   Begin //pisanje na app zone
   If (TmpSporocilo.FieldByName['Transaction_Flag']='02')
    Then VRedu('Kartice ni v èitalcu - TimeOut');
   End Else
  If TmpSporocilo.Tip_Sporocila ='37' Then
   Begin //pisanje na app zone
   If (TmpSporocilo.FieldByName['Status']='N')
    Then VRedu('PIN NI pravilen!')
    Else VRedu('PIN je OK');
   End;
  TmpSporocilo.Free;
 End;

Function TSporocilnik.Preveri_Lojalnostno_Kartico:Boolean;
Begin
 If FrmEmaSend.V_Transakciji Then
  Begin
   Result := False;
   Exit;
  End;
 Sprosti_Vrsto; //Pomaknemo vrsto dol

 With EmaSporocilo Do
  Begin
   Tip_Sporocila := '34';
   FieldByName['Terminal_ID'] := Terminal_ID;
   FieldByName['Cash_Register_ID'] := Cash_Register_ID;
   FieldByName['Sequential_Number'] := LPadS(IntToSTr(Sequential_Number),4,'0');
   FStringi[1,1] := Sestavljeno_Sporocilo;
  End;


 If Poslji_Zahtevek(True,'Preverjam lojalnostno kartico',FStringi[1,1], FStringi[2,1]) <> 0 Then
  Begin //napaka pri komunikaciji
   FrmEmaSend.Close;
   Result := False;
   Exit;
  End;
 FrmEmaSend.Close;

 With EmaSporocilo Do
  Begin
   Sestavljeno_Sporocilo := FStringi[2,1];
  End;


 If EmaSporocilo.Tip_Sporocila = '35' Then
  Begin
   If EmaSporocilo.FieldByName['Transaction_Flag'] = '00' Then Result := True
   Else
   If EmaSporocilo.FieldByName['Transaction_Flag'] = '01' Then Result := False
   Else
   If EmaSporocilo.FieldByName['Transaction_Flag'] = '02' Then Result := False
   Else
   If EmaSporocilo.FieldByName['Transaction_Flag'] = '03' Then Result := True;
  End Else Result := False;

//  Result := Handle_Error_Messages(EmaSporocilo.Sestavljeno_Sporocilo);
 Result := Result And Handle_Error_Messages(FStringi[2,1]);

End;

Function TSporocilnik.Placaj_Z_Kreditno_Kartico(Racun_ID:Integer;Znesek:Double;VRocni_Vnos:Boolean;Natakar_ID:Integer;Var Podtip_Rocni : STring;Storno:Boolean;Transaction_Number_Voice:String;Authorization_Code_Voice:String):Boolean;
Var Iso2,Naziv : STring;
 Napis: String;
Begin
 If FrmEmaSend.V_Transakciji Then
  Begin
   Result := False;
   Exit;
  End;
 Sprosti_Vrsto; //Pomaknemo vrsto dol

 If VRocni_Vnos Then
  If Rocni_Vnos(Iso2,Naziv,Podtip_Rocni) <> 0 Then
   Begin
    FStringi[1,1] := '00';
    FStringi[2,1] := '-1';
    Result := True;
    Exit;
   End;


 With EmaSporocilo Do
  Begin
   Tip_Sporocila := '00';
   FieldByName['Terminal_ID'] := Terminal_ID;
   FieldByName['Cash_Register_ID'] := Cash_Register_ID;
//   FieldByName['Sequential_Number'] := LPadS(IntToSTr(Sequential_Number),4,'0');
   FieldByName['Sequential_Number'] := '0001';
   If Storno Then
    Begin
     If Storno_Void
        Then FieldByName['Transaction_Type'] := '10'
        Else FieldByName['Transaction_Type'] := '05';
    End Else
    Begin
     If Transaction_Number_Voice <> '' Then FieldByName['Request_PIN'] := 'N';
     If Transaction_Number_Voice <> '' Then FieldByName['Transaction_Type'] := '08'
                                       Else FieldByName['Transaction_Type'] := '01';
    End;
   If Transaction_Number_Voice <> '' Then FieldByName['Authorization'] :=Authorization_Code_Voice;

   FieldByName['Printer_Flag'] := '0';
   FieldByName['Cashier_ID'] := LPadS(IntToSTr(Natakar_ID),6,'0');
   If Transaction_Number_Voice <> ''
      Then
       Begin
        FieldByName['Transaction_Number'] := Transaction_Number_Voice;//LeftStr(Transaction_Number_Voice,6);
        FieldByName['Transaction_Amount2']:= '0';
        FieldByName['Amount_currency']    := '000';
//        FieldByName['Cashier_ID'] := '000000';
//        FieldByName['Authorization_Information'] := RightStr(Transaction_Number_Voice,Length(Transaction_Number_Voice)-6);

       End
      Else
   If Storno Then FieldByName['Transaction_Number'] := DmEma.ST_Transakcije(Racun_ID)
             Else FieldByName['Transaction_Number'] := LPadS(IntToSTr(Transaction_NUmber),6,'0');

   If Storno Then FieldByName['Transaction_Amount1'] := IntToStr(Round(Znesek*100))
             Else FieldByName['Transaction_Amount1'] := IntToStr(Round(Znesek*100));
   If Storno Then FieldByName['Amount_Exponent'] := '+0'
             Else FieldByName['Amount_Exponent'] := '+0';
   If Storno Then FieldByName['Transaction_Amount2'] := '0';
   If VRocni_Vnos Then
    Begin
     FieldByName['Card_Data_Source'] := 'K';
     FieldByName['Card_Data_ISO2']   := Iso2;
    End;
   FStringi[1,1] := Sestavljeno_Sporocilo;
  End;

 If Transaction_Number_Voice <> ''
    Then Napis := 'Preverjanje autorizacije'
 Else
 If Storno And Storno_Void
    Then Napis := 'Storniranje kartice'
 Else
 If Storno And Not(Storno_Void)
    Then Napis := 'Vnesi kartico za storno'
 Else
 If Not(Storno) And Not(VRocni_Vnos)
    Then Napis := 'Vnesi kartico za plaèilo'
 Else
 If Not(Storno) And Not(VRocni_Vnos)
    Then Napis := 'Zahtevek po plaèilu'
 Else Napis := 'Pošiljanje podatkov terminalu';



 If Poslji_Zahtevek(False,Napis,FStringi[1,1], FStringi[2,1]) <> 0 Then
  Begin //napaka pri komunikaciji
   FrmEmaSend.Close;
   Result := False;
   Exit;
  End;
 FrmEmaSend.Close;


 Result := Handle_Error_Messages(FStringi[2,1]);
 If Not(Result) And Storno And Storno_Void And Napacna_St_Transakcije Then
  Begin
   Storno_Void := False;
   Result := Placaj_Z_Kreditno_Kartico(Racun_ID,Znesek,VRocni_Vnos,Natakar_ID,Podtip_Rocni,Storno,'','');
  End;

 Inc(Transaction_NUmber);
 If Transaction_NUmber > 50000 Then Transaction_NUmber := 1;

End;

Function TSporocilnik.Preveri_Pin(A3:String):Boolean;
 Var TmpMsg1,TmpMsg2 :TSporocilo;
 I : Integer;
Begin
 If Not(Preverjam_PIN) Then
  Begin
   Result := TRue;
   Exit;
  End;
 If FAPZ_Zadnjega_Uspesnega_Preverjanja_Pina = A3 Then
  Begin
   Result := TRue;
   Exit;
  End;

 If FrmEmaSend.V_Transakciji Then
  Begin
   Result := False;
   Exit;
  End;
 Sprosti_Vrsto; //Pomaknemo vrsto dol

 TmpMsg1 := TSporocilo.Create;
 TmpMsg2 := TSporocilo.Create;
 If A3 = '' Then
  Begin
   I := Index_Vrste('00');
   TmpMsg1.Sestavljeno_Sporocilo := FStringi[1,I];
   TmpMsg2.Sestavljeno_Sporocilo := FStringi[2,I];

   If TmpMsg2.FieldByName['Indentifier'] <>'31' Then
    Begin
     Result := False;
     //najprej preberi kartico
     Try
      TmpMsg1.Free;
      TmpMsg2.Free;
     Except
     End;
     Exit;
    End;
    A3 := TmpMsg2.FieldByName['App_Zone3_Data'];
   End;

 With EmaSporocilo Do
  Begin
   Tip_Sporocila := '36';
   FieldByName['Terminal_ID'] := Terminal_ID;
   FieldByName['Cash_Register_ID'] := Cash_Register_ID;
   FieldByName['Sequential_Number'] := LPadS(IntToSTr(Sequential_Number),4,'0');
   FieldByName['App_Zone3_Data'] := A3;
   FStringi[1,1] := Sestavljeno_Sporocilo;
  End;
   Try
    TmpMsg1.Free;
    TmpMsg2.Free;
   Except
   End;
 If Poslji_Zahtevek(False,'Preverjam PIN',FStringi[1,1], FStringi[2,1]) <> 0 Then
  Begin //napaka pri komunikaciji
   FrmEmaSend.Close;
   Result := False;
   Exit;
  End;
 FrmEmaSend.Close;

 With EmaSporocilo Do
  Begin
   Sestavljeno_Sporocilo := FStringi[2,1];
  End;
 Result := EmaSporocilo.FieldByName['Status']='Y';
 If Result  Then
  Begin
   FAPZ_Zadnjega_Uspesnega_Preverjanja_Pina := A3;
  End;
// Handle_Error_Messages;
// Result := Result And Handle_Error_Messages(FStringi[2,1]);

End;

Function TSporocilnik.Potrdi_Transakcijo:Boolean;
 Var TmpMsg1,TmpMsg2 :TSporocilo;
 I : Integer;
Begin
 If FrmEmaSend.V_Transakciji Then
  Begin
   Result := False;
   Exit;
  End;

 Sprosti_Vrsto; //Pomaknemo vrsto dol

 If Index_Vrste('10') <  Index_Vrste('31')
  Then I := Index_Vrste('10')
  Else I := Index_Vrste('31');

 TmpMsg1 := TSporocilo.Create;
 TmpMsg2 := TSporocilo.Create;
 TmpMsg1.Sestavljeno_Sporocilo := FStringi[1,I];
 TmpMsg2.Sestavljeno_Sporocilo := FStringi[2,I];

 If TmpMsg2.FieldByName['Indentifier'] ='31' Then
  Begin
   Result := True;
   Try
    TmpMsg1.Free;
    TmpMsg2.Free;
   Except
   End;
   Exit;
  End;

 With EmaSporocilo Do
  Begin
//   FrmEmaSend.Delay(5000);
   Tip_Sporocila := '04';
   FieldByName['Terminal_ID'] := TmpMsg2.FieldByName['Terminal_ID'];
   FieldByName['Cash_Register_ID'] := Cash_Register_ID;
   FieldByName['Sequential_Number'] := TmpMsg1.FieldByName['Sequential_Number'];
   FieldByName['Transaction_Type'] := TmpMsg1.FieldByName['Transaction_Type'];
   If FieldByName['Transaction_Type'] = '08' Then FieldByName['Transaction_Type'] := '01';
   FieldByName['Transaction_Flag'] := '01';
   FieldByName['Transaction_Number'] := TmpMsg2.FieldByName['Transaction_Number'];
   FieldByName['Batch_Number'] := TmpMsg2.FieldByName['Batch_Number'];
   FieldByName['Transaction_Date'] := TmpMsg2.FieldByName['Transaction_Date'];
   FieldByName['Transaction_Time'] := TmpMsg2.FieldByName['Transaction_Time'];
   FieldByName['TID_Number'] := TmpMsg2.FieldByName['TID_Number'];

(*   Tip_Sporocila := '04';
   FieldByName['Terminal_ID'] := Terminal_ID;
   FieldByName['Cash_Register_ID'] := Cash_Register_ID;
   FieldByName['Sequential_Number'] := '0001';
   FieldByName['Transaction_Type'] := '01';
   If FieldByName['Transaction_Type'] = '08' Then FieldByName['Transaction_Type'] := '01';
   FieldByName['Transaction_Flag'] := '01';
   FieldByName['Transaction_Number'] := '000000';
   FieldByName['Batch_Number'] := '0000';
   FieldByName['Transaction_Date'] := '000000';
   FieldByName['Transaction_Time'] := '000000';
   FieldByName['TID_Number'] := '00000000';*)


   FStringi[1,1] := Sestavljeno_Sporocilo;

  End;
   Try
    TmpMsg1.Free;
    TmpMsg2.Free;
   Except
   End;

 If Poslji_Zahtevek(False,'Potrjujem transakcijo',FStringi[1,1], FStringi[2,1]) <> 0 Then
  Begin //napaka pri komunikaciji
   FrmEmaSend.Close;
   Result := False;
   Exit;
  End Else Result := True;
 FrmEmaSend.Close;

// With EmaSporocilo Do
//  Begin
//   Sestavljeno_Sporocilo := FStringi[2,1];
//  End;

 Result := Handle_Error_Messages(FStringi[2,1]);

// Handle_Error_Messages;
End;

Function TSporocilnik.Preklici_Transakcijo(Dummy:Boolean):Boolean;
 Var TmpMsg1,TmpMsg2 :TSporocilo;
 I : Integer;
Begin
 If FrmEmaSend.V_Transakciji Then
  Begin
   Result := False;
   Exit;
  End;
 Sprosti_Vrsto; //Pomaknemo vrsto dol

 If Index_Vrste('10') <  Index_Vrste('31')
  Then I := Index_Vrste('10')
  Else I := Index_Vrste('31');

If Dummy Then
 Begin
    With EmaSporocilo Do
     Begin
      Tip_Sporocila := '04';
      FieldByName['Terminal_ID'] := 'P0000001';//Terminal_ID;
      FieldByName['Cash_Register_ID'] := Cash_Register_ID;
      FieldByName['Sequential_Number'] := '9999';//LPadS(IntToSTr(Sequential_Number),4,'0');
      FieldByName['Transaction_Type'] := '01';
      FieldByName['Transaction_Flag'] := '01';
      FieldByName['Transaction_Number'] := '000000';
      FieldByName['Batch_Number'] := '0000';
      FieldByName['Transaction_Date'] := '000000';
      FieldByName['Transaction_Time'] := '000000';
      FieldByName['TID_Number'] := '00000000';
      FStringi[1,1] := Sestavljeno_Sporocilo;
     End;
 End Else
 Begin
    TmpMsg1 := TSporocilo.Create;
    TmpMsg2 := TSporocilo.Create;
    TmpMsg1.Sestavljeno_Sporocilo := FStringi[1,I];
    TmpMsg2.Sestavljeno_Sporocilo := FStringi[2,I];

    If TmpMsg2.FieldByName['Indentifier'] ='31' Then
     Begin
      Result := False;
      Try
       TmpMsg1.Free;
       TmpMsg2.Free;
      Except
      End;
      Exit;
     End;

    With EmaSporocilo Do
     Begin
      Tip_Sporocila := '04';
      FieldByName['Terminal_ID'] := TmpMsg2.FieldByName['Terminal_ID'];
      FieldByName['Cash_Register_ID'] := TmpMsg1.FieldByName['Cash_Register_ID'];
      FieldByName['Sequential_Number'] := TmpMsg1.FieldByName['Sequential_Number'];
      FieldByName['Transaction_Type'] := TmpMsg1.FieldByName['Transaction_Type'];
      FieldByName['Transaction_Flag'] := '02';
      FieldByName['Transaction_Number'] := TmpMsg2.FieldByName['Transaction_Number'];
      FieldByName['Batch_Number'] := TmpMsg2.FieldByName['Batch_Number'];
      FieldByName['Transaction_Date'] := TmpMsg2.FieldByName['Transaction_Date'];
      FieldByName['Transaction_Time'] := TmpMsg2.FieldByName['Transaction_Time'];
      FieldByName['TID_Number'] := TmpMsg2.FieldByName['TID_Number'];
      FStringi[1,1] := Sestavljeno_Sporocilo;
     End;
      Try
       TmpMsg1.Free;
       TmpMsg2.Free;
      Except
      End;
  End;
 If Poslji_Zahtevek(False,'Preklicujem transakcijo',FStringi[1,1], FStringi[2,1]) <> 0 Then
  Begin //napaka pri komunikaciji
   FrmEmaSend.Close;
   Result := False;
   Exit;
  End;
 FrmEmaSend.Close;
 Result := True;
// With EmaSporocilo Do
//  Begin
//   Sestavljeno_Sporocilo := FStringi[2,1];
//  End;

// Handle_Error_Messages;
// Result := Handle_Error_Messages(FStringi[2,1]);

End;

Function TSporocilnik.Pisi_lojalnostno_Kartico(Boniteta:Integer;Datum_Zadnjega_Azuriranja:TDateTime;AppZone1,AppZone2,AppZone3 : STring):Boolean;
 Var TmpMsg1 :TSporocilo;
  Y,M,D : Word;
  ap : STring;
Begin
 If FrmEmaSend.V_Transakciji Then
  Begin
   Result := False;
   Exit;
  End;
 Sprosti_Vrsto; //Pomaknemo vrsto dol

  Try
   TmpMsg1 := TSporocilo.Create;
  Except
  End;
  DecodeDate(Datum_Zadnjega_Azuriranja,Y,M,D);
  TmpMsg1.Sestavljeno_Sporocilo := 'A1'+AppZone1;
  TmpMsg1.FieldByName['Boniteta'] := LPad0(IntToStr(Boniteta),2);
  TmpMsg1.FieldByName['Datum_Azur'] := IntToSTr(Y)+LPad0(IntToSTr(M),2)+LPad0(IntToSTr(D),2);
  ap := TmpMsg1.Sestavljeno_Sporocilo;
  ap := RightStr(ap,Length(ap)-2);
  Ap := Ap + RIghtStr(AppZone1,Length(AppZone1)-Length(Ap));
//  Ap := RpadS(ap+'!',32,hr(255));
//  Ap := RPad(AppZone1,32);
  Try
   TmpMsg1.Free;
  Except
  End;

 With EmaSporocilo Do
  Begin
   Tip_Sporocila := '32';
   FieldByName['Terminal_ID'] := Terminal_ID;
   FieldByName['Cash_Register_ID'] := Cash_Register_ID;
   FieldByName['Sequential_Number'] := LPadS(IntToSTr(Sequential_Number),4,'0');
   FieldByName['App_Zone1_Data'] := Ap;//AppZone1;
   FieldByName['App_Zone2_Data'] := '';
   FieldByName['App_Zone3_Data'] := '';
   FStringi[1,1] := Sestavljeno_Sporocilo;
  End;

 If Poslji_Zahtevek(False,'Zapisujem lojalnostno kartico',FStringi[1,1], FStringi[2,1]) <> 0 Then
  Begin //napaka pri komunikaciji
   FrmEmaSend.Close;
   Result := False;
   Exit;
  End;
 FrmEmaSend.Close;

 With EmaSporocilo Do
  Begin
   Sestavljeno_Sporocilo := FStringi[2,1];
  End;

 If EmaSporocilo.Tip_Sporocila = '33' Then
  If EmaSporocilo.FieldByName['Write_App_Zone1_Succ'] = 'Y' Then
    Begin
     Result := True;
    End Else Result := False;

// Handle_Error_Messages;
 Result := Handle_Error_Messages(FStringi[2,1]);

End;


Function TSporocilnik.Beri_lojalnostno_Kartico(Var Boniteta:Integer;Var Datum_Zadnjega_Azuriranja:TDateTime;Var AppZone1,AppZone2,AppZone3 : STring;Var ST_Kartice : String):Boolean;
 Var TmpMsg1 :TSporocilo;
      Akcija : STring;
Begin
 If FrmEmaSend.V_Transakciji Then
  Begin
   Result := False;
   Exit;
  End;
 Sprosti_Vrsto; //Pomaknemo vrsto dol

 With EmaSporocilo Do
  Begin
   Tip_Sporocila := '30';
   FieldByName['Terminal_ID'] := Terminal_ID;
   FieldByName['Cash_Register_ID'] := Cash_Register_ID;
   FieldByName['Sequential_Number'] := LPadS(IntToSTr(Sequential_Number),4,'0');
   FieldByName['Application_Zone_Number'] := '00';
   FieldByName['Request_PIN'] := 'N';
   FStringi[1,1] := Sestavljeno_Sporocilo;
  End;

 If Boniteta=-1 Then Akcija := 'Berem predplaèniško kartico'
                Else Akcija := 'Berem lojalnostno kartico';

 If Poslji_Zahtevek(False,Akcija,FStringi[1,1], FStringi[2,1]) <> 0 Then
  Begin //napaka pri komunikaciji
   FrmEmaSend.Close;
   Result := False;
   Exit;
  End;
 FrmEmaSend.Close;

 With EmaSporocilo Do
  Begin
   Sestavljeno_Sporocilo := FStringi[2,1];
  End;

 If EmaSporocilo.Tip_Sporocila = '31' Then
  If EmaSporocilo.FieldByName['Transaction_Flag'] = '00' Then
    Begin
     Try
      TmpMsg1 := TSporocilo.Create;
     Except
     End;

     TmpMsg1.Sestavljeno_Sporocilo := 'A1'+EmaSporocilo.FieldByName['App_Zone1_Data'];
     Try
      Boniteta := StrToInt(TmpMsg1.FieldByName['Boniteta']);
     Except
      Boniteta := 0;
     End;

     Try
      Datum_Zadnjega_Azuriranja := EncodeDate(StrToInt(LeftStr(TmpMsg1.FieldByName['Datum_Azur'],4)),
                                              StrToInt(RightStr(LeftStr(TmpMsg1.FieldByName['Datum_Azur'],6),2)),
                                              StrToInt(RightStr(LeftStr(TmpMsg1.FieldByName['Datum_Azur'],8),2)));

     Except
      Datum_Zadnjega_Azuriranja := Date - 3560;
     End;
      Result := True;

      TmpMsg1.Sestavljeno_Sporocilo := 'A3'+EmaSporocilo.FieldByName['App_Zone3_Data'];
      ST_Kartice := TmpMsg1.FieldByName['PAN'];
     Try
      TmpMsg1.Free;
     Except
     End;
     AppZone1 := EmaSporocilo.FieldByName['App_Zone1_Data'];
     AppZone2 := EmaSporocilo.FieldByName['App_Zone2_Data'];
     AppZone3 := EmaSporocilo.FieldByName['App_Zone3_Data'];
    End Else Result := False;

// Handle_Error_Messages;
 Result := Handle_Error_Messages(FStringi[2,1]);

End;


Function TSporocilo.Info : String;
Var I : Integer;
  Res : String;
 Begin
  Res := '';
  For I := 1 To Stevilo_Polj(FInfoString) Do
    Res := Res+IntToStr(I)+#9+Pravilo(FDescString,I)+#9+Pravilo(FInfoString,I)+#9+Polje(FInfoString,I,FDataString) +#13;
  Replace(Res,FS,'<FS>',False);
  Result := Res;
 End;

Function  TSporocilo.FBeriFieldByName(ImePolja:String):String;
Var I : Integer;
 Begin
  For I := 1 To Stevilo_Polj(FDescString)+1 Do
   Begin
    If UpperCase(ImePolja)=UpperCase(Pravilo(FDescString,I)) Then
     Begin
      Result := Polje(FInfoString,I,FDataString);
      Exit;
     End Else
    If I > Stevilo_Polj(FDescString) Then
     Begin
      ShowMessage('Invalid Field Name ' + ImePOlja +' '+Tip_Sporocila);
      Result := '';
      Exit;
     End;
   End;
 End;

Procedure TSporocilo.FPisiFieldByName(ImePolja:String;Value:String);
Var I : Integer;
 Begin
  For I := 1 To Stevilo_Polj(FDescString)+1 Do
   Begin
    If UpperCase(ImePolja)=UpperCase(Pravilo(FDescString,I)) Then
     Begin
      Spremeni_Polje(FInfoString,FDataString,I,Value);
      Exit;
     End Else
    If I > Stevilo_Polj(FDescString) Then
     Begin
      ShowMessage('Invalid Field Name ' + ImePOlja +' '+Tip_Sporocila);
      Exit;
     End;
   End;
 End;



Procedure TSporocilo.FVpisi_Tip(Value : STring);
Var St : String;
 Begin
  St := Sestavljeno_Sporocilo;
  St := Value + RightStr(St,Length(St)-2);
  Sestavljeno_Sporocilo := St; //dobimo InfoStr
  Napolni_Defolt(FInfoString,FDataString); //izpraznimo
  FDataString := Value + RightStr(FDataString,Length(FDataString)-2);//zapišemo tip
 End;

Function TSporocilo.FBeri_Tip : String;
 Begin //beremo direkt, ker na podlagi tega naložimo info string
  Result := LeftStr(FDataString,2);
 End;

Procedure TSporocilo.FVpisi_Sporocilo(Value:String);
 Begin
  FDataString := Value;
  With TiniFile.Create(IniFileNameEma) Do
   Begin
    FInfoString := ReadString('eMa Message Num:'+Tip_Sporocila,'Information string','');
    FDescString := ReadString('eMa Message Num:'+Tip_Sporocila,'Description string','');
    If FInfoString = '' Then WriteString('eMa Message Num:'+Tip_Sporocila,'Information string',FInfoString);
    If FDescString = '' Then WriteString('eMa Message Num:'+Tip_Sporocila,'Description string',FDescString);
    Replace(FInfoString,' ','',False);
    Replace(FDescString,' ','',False);
   End;
 End;





Procedure TSporocilo.Spremeni_Polje(InfoStr:String;Var DataStr:String;Katero_Polje:Integer;Vrednost:String);
Var I : Integer;
   St : String;
 Begin
  If Trim(DataStr) = '' Then Napolni_Defolt(InfoStr,DataStr);
  If Katero_Polje > Stevilo_Polj(InfoStr) Then Exit;
  St :='';
  For I := 1 To Katero_Polje-1 Do
   St := St + Polje(InfoStr,I,DataStr);

  If Tip_Polja(Pravilo(InfoStr,Katero_Polje))='N'
     Then St := St + LeftPadChr(Vrednost,MinDolzina(Pravilo(InfoStr,Katero_Polje)),'0')
     Else
  If Tip_Polja(Pravilo(InfoStr,Katero_Polje))='S'
     Then St := St + LeftPadChr(Vrednost,MinDolzina(Pravilo(InfoStr,Katero_Polje)),' ')
     Else St := St + LeftPadChr(Vrednost,MinDolzina(Pravilo(InfoStr,Katero_Polje)),'X');

  For I := Katero_Polje+1 To Stevilo_Polj(InfoStr) Do
   St := St + Polje(InfoStr,I,DataStr);

  DataStr := St;
 End;


function TSporocilo.LeftPadChr(const Niz:string;Len:Integer;Ch:Char):string;
var
  Delta : Integer;
begin
  Delta := Len-Length(Niz);
  if Delta<=0 then
    Result := Niz
  else
    Result := StringOfChar(Ch,Delta)+Niz;
end;

Function TSporocilo.Tip_Polja(PraviloStr:String): String; //Vrne prvo èrko definicije, Ali pa E-Error
 Begin
  If Length(PraviloStr)< 1 Then Result := 'E'
  Else Result := PraviloStr[1];
 End;

Procedure TSporocilo.Napolni_Defolt(InfoStr:String;Var DataStr:String);
Var I : Integer;
 Begin
  DataStr := '';
  For I := 1 To Stevilo_Polj(InfoStr) Do
   Begin
    If Pravilo(InfoStr,I) = 'F' Then DataStr := DataStr + FS
     Else
      Begin
       If UpperCase(Tip_Polja(Pravilo(InfoStr,I)))='N' Then DataStr := DataStr + LEftPadChr('',MinDolzina(Pravilo(InfoStr,I)),'9')
       Else
       If UpperCase(Tip_Polja(Pravilo(InfoStr,I)))='S' Then DataStr := DataStr + LEftPadChr('',MinDolzina(Pravilo(InfoStr,I)),'A')
       Else DataStr := DataStr + LEftPadChr('',MinDolzina(Pravilo(InfoStr,I)),'X')
      End
   End;
 End;

Function TSporocilo.Stevilo_Polj(InfoStr:String): Integer; // Vrne število polj v InfoStr
Var I : Integer;
 Begin
  I := 1;
  While Pravilo(InfoStr,I) <> '' Do Inc(I);
  Result := I-1;
 End;


Function TSporocilo.Pravilo(InfoStr:String;Katero_Polje:Integer) : String; // Vrne npr N4
Var I : Integer;
 Tren : Integer;
   Pr : String;
 Begin
  Tren := 1;
  Pr   := '';
  For I := 1 To Length(InfoStr)Do
   Begin
    If InfoStr[I] = '|' Then Inc(Tren)
    Else
    If Tren = Katero_Polje Then Pr  := Pr + InfoStr[I];
   End;
  Result := Pr;
 End;

Function TSporocilo.MinDolzina(PraviloStr:String):Integer; //minimalna dolžina polja N2 =2, n2=0
 Begin
  If UpperCase(PraviloStr)='F' Then Result := 1
  Else
  If UpperCase(PraviloStr)<> PraviloStr Then Result := 0
  Else
   Begin
    Try
     Result := StrToInt(Trim(RightStr(PraviloStr,Length(PraviloStr)-1)));
    Except
     Result := 0; //Error
    End;
   End;
 End;

Function TSporocilo.MaxDolzina(PraviloStr:String):Integer; //Maximalna dolžina polja  N2 =2, n2=2
 Begin
  If UpperCase(PraviloStr)='F' Then Result := 1
  Else
   Begin
    Try
     Result := StrToInt(Trim(RightStr(PraviloStr,Length(PraviloStr)-1)));
    Except
     Result := 0; //Error
    End;
   End;
 End;

Function TSporocilo.Polje(InfoStr:String;Katero_Polje:Integer;DataStr:String):String; //vrne polje iz dataStr
Var I : Integer;
    Poz, PozOld : Integer;
 Begin
  If Pravilo(InfoStr,Katero_Polje)='' Then
   Begin
    Result := 'ERROR - Info String Too Short';
    Exit;
   End;
 Poz := 1;
 For I := 1 To Katero_Polje Do
  Begin
   If Length(DataStr)<Poz Then
    Begin
     If I = Stevilo_Polj(InfoStr)
        Then Result := ''
        Else Result := 'ERROR - Data String Too Short';
     Exit;
    End;
   PozOld := Poz;
   If MaxDolzina(Pravilo(InfoStr,I))  = MinDolzina(Pravilo(InfoStr,I)) Then
    Begin
     Inc(Poz,MaxDolzina(Pravilo(InfoStr,I)));
    End Else
    Begin
     Dec(Poz);
     Repeat
      Inc(Poz);
     Until (DataStr[Poz]=FS)Or (Length(DataStr)<Poz)
    End;
    Result := RightStr(LeftStr(DataStr,Poz-1),Poz-PozOld);
  End;
 End;

Initialization
//  EmaSporocilo := TSporocilo.Create;
//  Sporocilnik := TSporocilnik.Create;
//  Sporocilnik.Beri_Iz_INI;
  Try
//   DmEma := TDmEma.Create(Application);
//   FrmBoniteta := TFrmBoniteta.Create(Application);
//   DlgRocnaAvtorizacijaEma := TDlgRocnaAvtorizacijaEma.Create(Application);
//   FrmEmaSend := TFrmEmaSend.Create(Application);
  Except
  End;

Finalization
 Try
  Sporocilnik.Pisi_V_INI;
  Sporocilnik.free;
 Except
 End;

 Try
  EmaSporocilo.Free;
 Except
 End;

 Try
  if FrmEmaSend<>nil then begin
    FrmEmaSend.Free;
    FrmEmaSend := Nil;
    DmEma.Free;
    DmEma := Nil;
    DlgRocnaAvtorizacijaEma.Free;
    DlgRocnaAvtorizacijaEma := Nil;
    FrmBoniteta.Free;
    FrmBoniteta := Nil;
  end;
 Except
 End;

end.
