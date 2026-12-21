unit DataEma;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  wwDialog, wwidlg, Db, EmaCOnst, Wwquery, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDmEma = class(TDataModule)
    sqlLojalnost_Natakar: TFDQuery;
    LDLojalnost_Natakar: TwwLookupDialog;
    procedure DmEmaCreate(Sender: TObject);
    procedure sqlLojalnost_NatakarBeforeOpen(DataSet: TDataSet);
    procedure LDLojalnost_NatakarInitDialog(Dialog: TwwLookupDlg);
  private
    { Private declarations }
  public
    Natisni_Slip : TNatisni_Slip;
    DialogFont   : TFont;
    { Public declarations }
    Function Rocna_Avtorizacija(ST_Kartice :String; Var Avtorizacijska_Koda : String;Tip_Kartice:String) : Boolean;
    Function Preveri_Omejitve(St_Kartice:String;Podtip:String;Racun_ID:Integer; Var Avtorizacijska_Koda : String;Var Lojalna : Boolean;Tip_Kartice:String):Boolean;
    Function Preveri_Zaporno_Listo(St_Kartice : String;Var Stevilka_Stop_Liste:Integer;Tip_Kartice:String): Boolean;
    Function Tip_Kartice(St_Kartice:String):String;
    Function Tip_Kartice_Pos_Naziv(POS_Naziv:String):String;
    Function ST_Transakcije(Racun_ID:Integer):String;
    Function ST_Kartice(Racun_ID:Integer):String;
    Function Preveri_Tip_Rocen(Naziv,St_Kartice:String) : Integer;
    Function Napolni_Slip_Tabelo(Racun_ID, POzicija_ID:Integer;Sporocilo: STring;Zaporna_Lista_ID:Integer;Avtorizacijska_Koda:String;PodTip : String;Uspelo:Boolean;Storno:Boolean;Znesek:Double;Tip_KArtice:String): Boolean;
    Function Pos_Naziv(St_Kartice:String):String;
    Function Je_Magna(Racun_ID,Pozicija_ID:Integer):Boolean;
    Function Je_Lojalna(St_KArtice,Tip_Kartice,Podtip_Kartice:String):Boolean;
    Function Je_Predplacniska(St_KArtice,Tip_Kartice,Podtip_Kartice:String):Boolean;
    Function Naziv_Natakar(Natakar_ID:Integer):String;
  end;

var
  DmEma: TDmEma;

implementation

uses
  DataSQL, {KasaVariable,}
  AppGlob, {KasaIzpisi,}
  {FormRacunPlacila, {FormRacunPlacila, {FormRacunPlacila, {FormRacunPlacila, }
  }
  }
  }UnitPrevod, nitPrevod, }UnitPrevod, }
  }UnitPrevod;

{$R *.DFM}
Function TDmEma.Naziv_Natakar(Natakar_ID:Integer):String;
Var MojDmSQL : TDmSQL;
 Begin
  MojDmSQL := TDmSQL.Create(Self);
  MojDmSQL.Query('SELECT NAZIV, FUNKCIJA FROM OSEBJE WHERE OSEBA_ID='+IntToStr(Natakar_Id),'DBRECEPC');
  Ema_Natakar_Naziv := MojDmSQL.SQL.fieldbyName('NAZIV').AsString;

  MojDmSQL.free;
 End;

Function TDmEma.Je_Lojalna(St_KArtice,Tip_Kartice,Podtip_Kartice:String):Boolean;
Var MojDmSQL : TDmSQL;
 Begin
   Try
    dmSQL.Query('SELECT ST_KARTICE, NAZIV_KUPEC FROM LOJALNOSTNA_TRANSAKCIJA WHERE RACUN_ID=0 AND POZICIJA_ID=0',DB_USER_Tabele);
    DZH_Datum_ZadnjegaIzracuna_HOst := StrToDate(dmSQL.SQL.FieldByName('ST_KARTICE').AsString+dmSQL.SQL.FieldByName('NAZIV_KUPEC').AsString);
   Except
    DZH_Datum_ZadnjegaIzracuna_HOst := Date-61;
   End;

  If LeftStr(St_Kartice,6)='708001' Then
   Begin
    Result := True;
    Exit;
   End;

  If Tip_Kartice <> 'PET' Then
   Begin
    Result := False;
    Exit;
   End;
  MojDmSQL := TDmSQL.Create(Self);
  MojDmSQL.Query('SELECT * FROM OMEJITVE_KARTICA WHERE '+
                 'VRSTA_KARTICE='''+Tip_Kartice+''' '+
                 'AND SIFRA_SKUPINE=''LOJALNA'' '+
                 'AND '+
                 '((PODTIP_MAGNET='''+PodTip_Kartice+''' )'+
                 'OR '+
                 '(PODTIP_PLASTIKA='''+PodTip_Kartice+''' )) '+
                 ' ',DB_USER_Tabele);
  If MojDmSQL.SQL.EOF And MojDmSQL.SQL.BOF Then Result := False
                                           Else Result := True;
  MojDmSQL.Free;
 End;
Function TDmEma.Je_Predplacniska(St_KArtice,Tip_Kartice,Podtip_Kartice:String):Boolean;
Var MojDmSQL : TDmSQL;
 Begin
  If LeftStr(St_Kartice,6)='708000' Then
   Begin
    Result := True;
    Exit;
   End;
  Result := Je_Lojalna(St_KArtice,Tip_Kartice,Podtip_Kartice);
 End;

Function TDmEma.Je_Magna(Racun_ID,Pozicija_ID:Integer):Boolean;
Var MojDmSQL : TDmSQL;
 Begin
  MojDmSQL := TDmSQL.Create(Self);
  MojDmSQL.Query('SELECT * FROM SLIP_EMA WHERE STEVILKA_RACUNA='+IntToStr(Racun_ID)+' '+
                 'AND PROJEKT_ID='+IntToStr(Ema_Projekt_ID)+' '+
                 'AND POZICIJA_ID='+IntToSTr(Pozicija_ID),DB_USER_Tabele);
  If MojDmSQL.SQL.FIeldByName('TIP_KARTICE').AsString ='PET'
     Then Result := True
     Else Result := False;
  MojDmSQL.Free;
 End;

Function TDmEma.Pos_Naziv(St_Kartice:String):String;
Var MojDmSQL : TDmSQL;
 Begin
  MojDmSQL := TDmSQL.Create(Self);
  MojDmSQL.Query('SELECT POS_NAZIV FROM TIP_KARTICE WHERE TIP_KARTICE='''+Tip_Kartice(St_Kartice)+''' ',DB_USER_Tabele);
  Result :=MojDmSQL.SQL.FieldByName('POS_NAZIV').AsString;
  MojDmSQL.Free;
  //
 End;

Function TDmEma.ST_Transakcije(Racun_ID:Integer):String;
Var MojDmSQL : TDmSQL;
 Begin
  MojDmSQL := TDmSQL.Create(Self);
  MojDmSQL.Query('SELECT STEV_TRANSAKCIJE FROM SLIP_EMA WHERE STEVILKA_RACUNA='+IntToSTr(Racun_ID)+' '+
                 'AND PROJEKT_ID='+IntToStr(Ema_Projekt_ID)+' '+
                 'AND USPELO = ''DA'' ',DB_USER_Tabele);
  Result := MojDmSQL.SQL.FieldByName('STEV_TRANSAKCIJE').AsString;
  MojDmSQL.Free;
 End;

Function TDmEma.ST_Kartice(Racun_ID:Integer):String;
Var MojDmSQL : TDmSQL;
 Begin
  MojDmSQL := TDmSQL.Create(Self);
  MojDmSQL.Query('SELECT STEVILKA_KARTICE FROM SLIP_EMA WHERE STEVILKA_RACUNA='+IntToSTr(Racun_ID)+' '+
                 'AND PROJEKT_ID='+IntToStr(Ema_Projekt_ID)+' '+
                 'AND USPELO = ''DA'' ',DB_USER_Tabele);
  Result := MojDmSQL.SQL.FieldByName('STEVILKA_KARTICE').AsString;
  MojDmSQL.Free;
 End;

Function TDmEma.Napolni_Slip_Tabelo(Racun_ID, POzicija_ID:Integer;Sporocilo: STring;Zaporna_Lista_ID:Integer;Avtorizacijska_Koda:String;PodTip : String;Uspelo:Boolean;Storno:Boolean;Znesek:Double;Tip_KArtice:String): Boolean;
Var MojDmSQL : TDmSQL;
    TmpMsg   : TSporocilo;
    ChipMsg  : TSporocilo;
    Slip_St  : String;
    Znesek_Za_Slip : Double;
    NL : String;
    Dodaten_Opis : String;
    Datum_transakcije : TdateTime;
 Begin
  Result := False;
  Try
   MojDmSQL := TDmSQL.Create(Self);
   TmpMsg   := TSporocilo.Create;
   ChipMsg  := TSporocilo.Create;
  Except
  End;
  If Storno Then
//   If Je_Magna(Racun_ID,Pozicija_ID) Then
    Begin
     If MsSql Then MojDmSQL.Exec('BEGIN TRANSACTION',DB_USER_Tabele);
     MojDmSQL.Exec('UPDATE SLIP_EMA SET USPELO=''ST'' WHERE STEVILKA_RACUNA='+IntToSTr(Racun_ID) +' AND POZICIJA_ID='+IntToSTr(Pozicija_ID)+' AND PROJEKT_ID='+IntToStr(Ema_Projekt_ID)+' ',DB_USER_Tabele);
//zacasno Igor     MojdmSQL.Exec('COMMIT','GASTRO');
     MojDmSQL.Query('SELECT SLIP_PRINT FROM SLIP_EMA WHERE STEVILKA_RACUNA='+IntToSTr(Racun_ID) +' AND POZICIJA_ID='+IntToSTr(Pozicija_ID)+' AND PROJEKT_ID='+IntToStr(Ema_Projekt_ID)+' ',DB_USER_Tabele);
     Try
      Natisni_Slip('S T O R N O',MojDmSQL.SQL.FieldByName('SLIP_PRINT').AsString);
     Except
     End;
     MojDmSQL.Free;
     TmpMsg.Free;
     ChipMsg.Free;
     Result := True;
     Exit;
    End;

  TmpMsg.Sestavljeno_Sporocilo := Sporocilo;
  MojDmSQL.QueryLive('SELECT * FROM SLIP_EMA WHERE STEVILKA_RACUNA=0 AND POZICIJA_ID=0',DB_USER_Tabele);
  MojDmSQL.SQL.Insert;
  MojDmSQL.SQL.FieldByName('STEVILKA_RACUNA').AsInteger := Racun_ID;
  MojDmSQL.SQL.FieldByName('POZICIJA_ID').AsInteger := Pozicija_ID;
  MojdmSQL.SQL.FieldByName('PROJEKT_ID').AsInteger        := Ema_Projekt_ID;

  If Uspelo Then MojDmSQL.SQL.FieldByName('USPELO').AsString := 'DA'
            Else MojDmSQL.SQL.FieldByName('USPELO').AsString := 'NE';
  If Storno Then MojDmSQL.SQL.FieldByName('USPELO').AsString := 'ST';

  If TmpMsg.Tip_Sporocila ='10' Then
   Begin
    Try
     Znesek_Za_Slip := StrToInt(TmpMsg.FieldByName['Transaction_Amount1'])/100;
    Except
     Znesek_Za_Slip := 0;
    End;
    MojDmSQL.SQL.FieldByName('NACIN_VNOSA').AsString        := TmpMsg.FieldByName['Card_Data_Source'];
    MojDmSQL.SQL.FieldByName('STEVILKA_KARTICE').AsString   := TmpMsg.FieldByName['Card_Number'];
    MojDmSQL.SQL.FieldByName('VELJAVNA_DO').AsString        := TmpMsg.FieldByName['Expiration_Date'];
    MojDmSQL.SQL.FieldByName('ZAPORNA_LISTA').asInteger     := Zaporna_Lista_ID;
    MojDmSQL.SQL.FieldByName('BATCH_NUM').asString          := TmpMsg.FieldByName['Batch_Number'];
    MojDmSQL.SQL.FieldByName('TID').AsString                := TmpMsg.FieldByName['TID_Number'];
    MojDmSQL.SQL.FieldByName('U_ID').AsString               := TmpMsg.FieldByName['UID_Number'];
    MojdmSQL.SQL.FieldByName('STEV_TRANSAKCIJE').AsString   := TmpMsg.FieldByName['Transaction_Number'];
    MojdmSQL.SQL.FieldByName('TRANSACT_ID').AsString        := TmpMsg.FieldByName['Terminal_Id'];
    MojdmSQL.SQL.FieldByName('TIP_KARTICE').AsString        := Tip_KArtice;
    MojdmSQL.SQL.FieldByName('PODTIP_KARTICE').AsString     := PodTip;
    MojdmSQL.SQL.FieldByName('AVTORIZACIJA').AsString       := TmpMsg.FieldByName['Authorization'];//Avtorizacijska_Koda;

    MojdmSQL.SQL.FieldByName('TRANSACTION_TYPE').AsString   := TmpMsg.FieldByName['Transaction_Type'];
    Try
     Datum_transakcije := EncodeDate( StrToInt('20'+RightStr(TmpMsg.FieldByName['Transaction_date'],2)),StrToInt(RightStr(LeftStr(TmpMsg.FieldByName['Transaction_date'],4),2)),StrToInt(LeftStr(TmpMsg.FieldByName['Transaction_date'],2)));
     Datum_transakcije := Datum_transakcije + (StrToInt(LeftStr(TmpMsg.FieldByName['Transaction_Time'],2))+StrToInt(LeftStr(RightStr(TmpMsg.FieldByName['Transaction_Time'],4),2))/60+StrToInt(RightStr(TmpMsg.FieldByName['Transaction_Time'],2))/3600)/24;
    Except
     Datum_transakcije := Now;
    End;
   End Else
  If TmpMsg.Tip_Sporocila ='31' Then
   Begin
    Znesek_Za_Slip := Znesek;
    ChipMsg.Sestavljeno_Sporocilo := 'A3'+TmpMsg.FieldByName['App_Zone3_Data'];
    If Preverjam_PIN
       Then MojdmSQL.SQL.FieldByName('NACIN_VNOSA').AsString         := 'Z'
       Else MojdmSQL.SQL.FieldByName('NACIN_VNOSA').AsString         := 'B';
    MojDmSQL.SQL.FieldByName('STEVILKA_KARTICE').AsString   := ChipMsg.FieldByName['PAN'];
    MojDmSQL.SQL.FieldByName('VELJAVNA_DO').AsString        := RightStr(ChipMsg.FieldByName['ED'],2)+LeftStr(ChipMsg.FieldByName['ED'],2);
    MojDmSQL.SQL.FieldByName('ZAPORNA_LISTA').asInteger     := Zaporna_Lista_ID;
    MojDmSQL.SQL.FieldByName('BATCH_NUM').asString          := Magna_Chip_Dummy_Batch_Number;
    MojDmSQL.SQL.FieldByName('TID').AsString                := Magna_Chip_Dummy_TID_Number;
    MojDmSQL.SQL.FieldByName('U_ID').AsString               := Magna_Chip_Dummy_UID_Number;
    MojdmSQL.SQL.FieldByName('STEV_TRANSAKCIJE').AsString   := Magna_Chip_Dummy_Transaction_Number;
    MojdmSQL.SQL.FieldByName('TRANSACT_ID').AsString        := TmpMsg.FieldByName['Terminal_Id'];
    MojdmSQL.SQL.FieldByName('TIP_KARTICE').AsString        := Tip_KArtice;//Tip_Kartice(ChipMsg.FieldByName['PAN']);
    MojdmSQL.SQL.FieldByName('PODTIP_KARTICE').AsString     := PodTip;
    If Avtorizacijska_Koda = '' Then Avtorizacijska_Koda := '000000';
    MojdmSQL.SQL.FieldByName('AVTORIZACIJA').AsString       := Avtorizacijska_Koda;
    MojdmSQL.SQL.FieldByName('TRANSACTION_TYPE').AsString   := '0';
    Datum_transakcije := Now;
   End Else
    ShowMessage('Napaka - polnjenje SLIPa za neznan naèin plaèila!');

    NL := '|';//+Chr(10);
    Slip_St :=  'B'+Slip_Merchant_Name+          NL+
                'P'+Slip_Merchant_Address+       NL+
                'P'+Slip_Merchant_DS +           NL+
                'P'+RPad('TID  :'+LeftPadChr(MojDmSQL.SQL.FieldByName('TID').AsString,8,'0'),20)+LeftPadChr('Izd.TID  :'+LeftPadChr(MojDmSQL.SQL.FieldByName('TRANSACT_ID').AsString,8,'0'),20,' ')+ NL+
                'P'+RPad(PFDChr('UID  :'+MojDmSQL.SQL.FieldByName('U_ID').AsString,10,' '),20)+LeftPadChr('Št.TRAN. :'+LeftPadChr(MojDmSQL.SQL.FieldByName('STEV_TRANSAKCIJE').AsString,8,'0'),20,' ')+ NL+
                'P'+'Datum:'+DateTimeToStr(Datum_Transakcije)+ NL+
                'P'+'Raèun:'+IntToStr(Racun_ID)+ NL;
    If Tip_Kartice = 'PET'
       Then Slip_ST := Slip_St + 'W'+'MAGNA'+ NL
       Else Slip_ST := Slip_St + 'W'+TmpMsg.FieldByName['Company_Name']+NL;
    Slip_St := Slip_St +
                'B'+'Št. kartice:'+MojDmSQL.SQL.FieldByName('STEVILKA_KARTICE').AsString+ NL+
                'P'+'Velja do:'+LeftStr(MojDmSQL.SQL.FieldByName('VELJAVNA_DO').AsString,2)+'.'+RightStr(MojDmSQL.SQL.FieldByName('VELJAVNA_DO').AsString,2)+ NL+
                'W'+'Znesek:'+FormatFloat('#,##0.00',Znesek_Za_Slip)+' SIT'+ NL+
                'P'+'Prodajalec:'+Ema_Natakar_Naziv +NL;

     If Tip_Kartice = 'PET'
        Then Slip_ST := Slip_St +
                        'P'+'Podpis kupca ni potreben'+NL
        Else
         Begin
          If Not Uspelo
             Then Slip_ST := Slip_St + 'P'+TmpMsg.FieldByName['Display_Message']+NL
             Else
              Begin
              If TmpMsg.FieldByName['Debit_Credit_Message'] = 'DEBIT CARD'
                 Then Slip_ST := Slip_St +'P'+'Podpis kupca ni potreben'+NL
                 Else Slip_ST := Slip_St +
                        'P'+'Podpis'+NL+
                        'P'+'________________________________________'+NL;
              End;
         End;

    Slip_ST := Slip_St +
               'P'+'Šif.Avtor.:'+MojDmSQL.SQL.FieldByName('AVTORIZACIJA').AsString+NL;






    MojdmSQL.SQL.FieldByName('SLIP_PRINT').AsString    := Slip_ST;
                                                     {1 In_Buffer.Merchant_Name +'|'+
                                                     {2 In_Buffer.Merchant_Address +'|'+
                                                     {3 Slip_Davcna_ST+'|'+
                                                     {4 PFDChr('UID      :'+In_Buffer.UID,26,' ')+'TID  :'+LeftPadChr(IntToStr(In_Buffer.TID),8,'0') + '|'+
                                                     {5 PFDChr('Velja do :'+LeftStr(In_Buffer.Expiration_Date,2)+'/'+RightStr(In_Buffer.Expiration_Date,2),26,' ')+'B    :'+LeftPadChr(IntToStr(In_Buffer.Batch_Number),4,'0') + '|'+
                                                     {6 PFDChr('Raèun št.:'+IntToStr(Tocilnica_ID)+'/'+IntToSTr(Racun_id),26,' ')+'TrID :'+LeftPadChr(IntToStr(In_Buffer.Transaction_Num),6,'0') + '|'+
                                                     {7 PFDChr('Datum    :'+LeftPadChr(IntToStr(DD),2,'0')+'-'+ LeftPadChr(IntToStr(MM),2,'0')+'-'+ LeftPadChr(IntToStr(YY),2,'0'),26,' ')+'Ura  :'+LeftPadChr(IntToStr(Hour),2,'0')+':'+LeftPadChr(IntToStr(Min),2,'0')+'|'+
                                                     {8 Avtoriz_Izpis+'|'+
                                                     {9 In_Buffer.Company_Name +'|'+
                                                    {10 In_Buffer.Card_Number +'|'+
                                                    {11 'ZNESEK :'+ '|'+
                                                    {12 LeftPadChr(FormatFloat('#,##0.00',In_Buffer.Transaction_Amount)+' '+In_Buffer.Currency_Symbol,20,' ')+'|'+
                                                    {13 LeftPadChr('PODPIS KUPCA',40,' ')+'|'+
                                                    {14 '________________________________________'+'|';}

   Try
    MojdmSQL.SQL.Post;
   Except
    ShowMessage('Napaka - pri polnjenju SLIPa');
   End;

    If Storno Then Dodaten_Opis := 'S T O R N O '
              Else Dodaten_Opis := '';
    If Not Uspelo Then Dodaten_Opis := Dodaten_Opis+' - N E U S P E Š N O - ';
    Try
     Natisni_Slip(Dodaten_Opis,Slip_ST);
     Natisni_Slip(Dodaten_Opis,Slip_ST);
    Except
    End;

    MojDmSQL.Free;
    TmpMsg.Free;
    ChipMsg.Free;
    Result := True;

 End;


Function TDmEma.Preveri_Tip_Rocen(Naziv,St_Kartice:String) : Integer;
Var LTip_Kartice : String;
 Begin
  Result := 0;
  LTip_Kartice := Tip_Kartice(ST_Kartice);
  If LTip_Kartice <> '' Then
   Begin
    dmSQL.Query(' SELECT NAZIV, ROCNI_VNOS FROM TIP_KARTICE WHERE TIP_KARTICE='''+LTip_Kartice+''' '+
                ' AND NAZIV='''+Naziv+'''',DB_USER_Tabele);
    If dmSQL.SQL.EOF And dmSQL.SQL.BOF
       Then Result := 3 Else
       Begin
        If dmSQL.SQL.FieldByName('ROCNI_VNOS').AsString = 'N' Then Result := 4;
       End;
   End Else Result := 2;
 End;

Function TDmEma.Rocna_Avtorizacija(ST_Kartice :String; Var Avtorizacijska_Koda : String;Tip_Kartice:String) : Boolean;
    Begin
     dmSQL.Query(' SELECT ROCNI_TELEFON FROM TIP_KARTICE WHERE TIP_KARTICE='''+Tip_Kartice+'''' +
                 ' AND ROCNA_AVTORIZACIJA=''D'''  ,DB_USER_Tabele);

     If dmSQL.SQL.EOF And dmSQL.SQL.BOF Then
      Begin
       Vredu('Roèna avtorizacija ni mogoèa!');
       Result := False;
      End Else
      Begin
       DlgRocnaAvtorizacijaEma.lblTelefon.Caption:= ' Avtoriziraj na '+dmSQL.SQL.FieldByName('ROCNI_TELEFON').AsString;
       DlgRocnaAvtorizacijaEma.EdAvtCode.Text := '';
       DlgRocnaAvtorizacijaEma.ShowModal;
       Case DlgRocnaAvtorizacijaEma.ModalResult Of
         MrOK : Begin
                 Avtorizacijska_Koda := DlgRocnaAvtorizacijaEma.EdAvtCode.Text;
                 Result := True;
                End;
           Else
            Begin
             Avtorizacijska_Koda :=  '';
             Result := False;
            End;
          End;
      End;
    End;

Function TDmEma.Preveri_Omejitve(St_Kartice:String;Podtip:String;Racun_ID:Integer; Var Avtorizacijska_Koda : String;Var Lojalna : Boolean;Tip_Kartice:String):Boolean;
   Var MojDmSQL     : TDmSQL;
       Gre_Skouzi   : Boolean;
Begin
  If LeftStr(St_Kartice,6)='708001' Then
   Begin
    Lojalna := True;
    Result := False;
    VRedu('To je lojalna kartica!');
    Exit;
   End;
  If LeftStr(St_Kartice,6)='708000' Then
   Begin
    Lojalna := False;
    Result := False;
    VRedu('To je predplaèniška kartica!');
    Exit;
   End;

  Lojalna := False;
  Avtorizacijska_Koda := '';
  dmSQL.Query('SELECT NACIN_OBDELAVE FROM TIP_KARTICE WHERE TIP_KARTICE='''+Tip_Kartice+''' ',DB_USER_Tabele);

  If dmSQL.SQL.FieldByName('NACIN_OBDELAVE').AsString <> 'K' Then
   Begin
    Result := True;
    Exit;
   End;

//     If In_Buffer.Card_Source = 'M'
//        Then PodTip := LeftStr(RightStr(In_Buffer.Card_Data_Iso2,5),2) //numerièen
//        Else PodTip := FrmPodTip.PodTip;

  If Trim(PodTip) = '' Then
   Begin
    Result := False;
    Exit;
   End;

  Try
   MojDmSQL := TDMSql.Create(Self);
  Except
  End;

  MojDmSQL.Query('SELECT * FROM OMEJITVE_KARTICA WHERE '+
                 'VRSTA_KARTICE='''+Tip_Kartice+''' '+
                 'AND '+
                 '((PODTIP_MAGNET='''+PodTip+''' )'+
                 'OR '+
                 '(PODTIP_PLASTIKA='''+PodTip+''' )) '+
                 ' ',DB_USER_Tabele);
  Gre_Skouzi := True;

//          If (UpperCase(PodTip)='A')Or(UpperCase(PodTip)='D')Or(UpperCase(PodTip)='V')Or(UpperCase(PodTip)='O')Or //Za roèni vnos
//             (UpperCase(PodTip)='01')Or(UpperCase(PodTip)='04')Or(UpperCase(PodTip)='51')Or(UpperCase(PodTip)='54') // za magnetni vnos
//         Then
//           Begin
//            VRedu('TEJ KARTICI NI DOVOLJENO PLAÈEVANJE V GASTRONOMIJI');
//            Gre_Skouzi := False;
//           End;

  While Not MojdmSQl.SQL.EOF Do
   Begin
    If MojdmSQl.SQL.FieldByName('SIFRA_SKUPINE').AsString='LOJALNA' Then Lojalna := True;
    If MojdmSQl.SQL.FieldByName('SIFRA_SKUPINE').AsString='NEROS' Then
     Begin
       VRedu('TEJ KARTICI NI DOVOLJENO PLAÈEVANJE V GASTRONOMIJI');
       Gre_Skouzi := False;
     End Else
    If MojdmSQl.SQL.FieldByName('SIFRA_SKUPINE').AsString='AVTORIZ' Then
     Begin
      Try
      dmSQL.Query('SELECT ZNESEK FROM RACGLAVA WHERE RACUN_ID='+IntToStr(Racun_ID),'GASTRO');
      If dmSQL.SQL.FieldByName('ZNESEK').AsFloat > MojdmSQl.SQL.FieldByName('ZNESEK').AsFloat Then
       Gre_Skouzi := Rocna_Avtorizacija(St_Kartice,Avtorizacijska_Koda,Tip_Kartice);
      Except
      End;
     End Else
     Begin
      Try
      dmSQL.Query('SELECT A.NIVO4_ID, B.NAZIV FROM RACPOZIC A, NIVO4 B '+
                  'WHERE A.NIVO4_ID=B.NIVO4_ID '+
                  'AND A.RACUN_ID='+IntToStr(Racun_ID)+' '+
                  'AND B.NIVO2_ID='+IntToStr(MojdmSQl.SQL.FieldByName('SIFRA_SKUPINE').AsInteger),'GASTRO');
       If Not(dmSQL.Prazno)  Then
        Begin
         VRedu(PrevedenTekst('TEJ KARTICI NI DOVOLJENO PLAÈEVANJE ')+MojdmSQl.SQL.FieldByName('NAZIV_TUJE_SKUPINE').AsString);
         Gre_Skouzi := False;
        End;
      Except
      End;

     End;

    If Not(Gre_Skouzi) Then MojdmSQl.SQL.Last;
    MojdmSQl.SQL.Next
   End;


 Result := Gre_Skouzi;
 Try
  MojdmSQl.Free;
  MojdmSQl := Nil;
 Except
 End;

End;

Function TDmEma.Tip_Kartice_Pos_Naziv(POS_Naziv:String):String;
 Var MojDmSQL     : TDmSQL;
 Begin
  MojDmSQL := TDmSQL.Create(Self);
  MojDmSQL.Query('SELECT TIP_KARTICE FROM TIP_KARTICE WHERE POS_NAZIV='''+Pos_Naziv+''' ',DB_USER_Tabele);
  If MojDmSQL.SQL.EOF And MojDmSQL.SQL.BOF
     Then Result := 'ERR'
     Else Result := MojdmSql.SQL.FIeldByName('TIP_KARTICE').AsString;
  MojDmSQL.Free;
 End;

Function TDmEma.Tip_Kartice(St_Kartice:String):String;
 Var I : Integer;
  Begin
   Try
   dmSQL.Query(' SELECT * FROM BIN_KARTICE '+ //naredimo predizbor....
               ' WHERE BIN_KARTICE LIKE '''+St_Kartice[1]+'%'' ORDER BY DOLZINA_BINA ',DB_USER_Tabele);
   Result := '';
   While Not dmSQL.SQL.EOF Do
    Begin
     If LeftStr(St_Kartice,dmSQL.SQl.FieldByName('DOLZINA_BINA').AsInteger) = LeftStr(dmSQL.SQl.FieldByName('BIN_KARTICE').AsString,dmSQL.SQl.FieldByName('DOLZINA_BINA').AsInteger) Then
     Begin
      Result := dmSQL.SQl.FieldByName('TIP_KARTICE').AsString;
     End;
     dmSQL.SQL.Next;
    End;

   Except
     Result := '';
   End;
   If Result = '' Then
    Begin
//     VRedu('Kartica ni plaèilna '+ST_Kartice);
     Result := 'ERR';
    End;
  End;


Function TDmEma.Preveri_Zaporno_Listo(St_Kartice : String;Var Stevilka_Stop_Liste:Integer;Tip_Kartice:String): Boolean;
   Var LStevilka_Stop_Liste : Integer;
    Begin
     If Tip_Kartice <> 'PET' Then
      Begin
       Result := True;
       Stevilka_Stop_Liste := 0;
       Exit;
      End;
     dmSQL.Query('SELECT * FROM TIP_KARTICE WHERE TIP_KARTICE='''+Tip_Kartice+'''',DB_USER_Tabele);
     If dmSQL.SQL.FieldByName('STEVILKA_STOP_LISTE').AsInteger = 0 Then
      Begin
       Result := True;
       Stevilka_Stop_Liste := 0;
       Exit;
      End Else
      Begin
       If Date - dmSQL.SQL.FieldByName('DATUM').AsDateTime > dmSQL.SQL.FieldByName('MAX_STAROST').AsFloat Then
        Begin
         VRedu(PrevedenTekst('Zaporna lista je stara ')+ IntToStr(Round(Date - dmSQL.SQL.FieldByName('DATUM').AsDateTime))+' dni');
        End;

       Stevilka_Stop_Liste := dmSQL.SQL.FieldByName('STEVILKA_STOP_LISTE').AsInteger;
       dmSQL.Query(' SELECT * FROM ZAPORNA_LISTA WHERE TIP_KARTICE ='''+Tip_Kartice+''' '+
                   ' AND STEVILKA_KARTICE='''+St_Kartice+'''',DB_USER_Tabele);
       If dmSQL.SQL.EOF And dmSQL.SQL.BOF Then
        Begin
         Result := True;
         Exit;
        End Else
        Begin
         Result := False;
         VRedu(PrevedenTekst('Neveljavna kartica! ')+dmSQL.SQL.FieldByName('RAZLOG').AsString);
         Exit;
        End;
      End;

    End;

procedure TDmEma.DmEmaCreate(Sender: TObject);
 Var Treba_Popravit_Lojalnostno_Shemo : Boolean;
begin
  Treba_Popravit_Lojalnostno_Shemo := False;

Try
 dmSQL.Query('SELECT NATAKAR_ID FROM LOJALNOST_NATAKAR WHERE NATAKAR_ID=0',DB_USER_Tabele);
Except
 If Oracle Then
 dmSQL.Exec('CREATE TABLE LOJALNOST_NATAKAR ( '+
            'NATAKAR_ID               NUMBER (4), '+
            'BONITETNI_RAZRED         NUMBER (6), '+
            'OPOMBA                   VARCHAR2 (30))',DB_USER_Tabele);
 If Db2 Then
 dmSQL.Exec('CREATE TABLE LOJALNOST_NATAKAR ( '+
            'NATAKAR_ID               DECIMAL(4), '+
            'BONITETNI_RAZRED         DECIMAL(6), '+
            'OPOMBA                   CHAR(30))',DB_USER_Tabele);
 If MsSQL Then
 dmSQL.Exec('CREATE TABLE LOJALNOST_NATAKAR ( '+
            'NATAKAR_ID               FLOAT, '+
            'BONITETNI_RAZRED         FLOAT, '+
            'OPOMBA                   VARCHAR(30))',DB_USER_Tabele);

End;
If DB2 Then
 Begin
  Try
   dmSQL.Query('SELECT OPOMBA FROM LOJALNOSTNA_SHEMA WHERE SIFRAROS=0',DB_USER_Tabele);
   Treba_Popravit_Lojalnostno_Shemo := False;
  Except
   Treba_Popravit_Lojalnostno_Shemo := True;
  End;

  If Treba_Popravit_Lojalnostno_Shemo Then
   Begin
    Try
     dmSQL.Exec('DROP TABLE LOJALNOSTNA_SHEMA ',DB_USER_Tabele);
     dmSQL.Exec('COMMIT','GASTR0');
    Except
    End;
    Try
     dmSQL.Exec('DROP TABLE LOJALNOSTNA_TRANSAKCIJA ',DB_USER_Tabele);
     dmSQL.Exec('COMMIT','GASTR0');
    Except
    End;
   End;
 End; //If DB2

Try
 dmSQL.Query('SELECT SIFRAROS FROM LOJALNOSTNA_SHEMA WHERE SIFRAROS=0',DB_USER_Tabele);
Except
 If Oracle Then
 dmSQL.Exec('CREATE TABLE LOJALNOSTNA_SHEMA ( '+
            'PODJETJE                 NUMBER (10), '+
            'TIP_LOJALNOSTI           VARCHAR2 (1)  NOT NULL, '+
            'TIP                      VARCHAR2 (2), '+
            'SIFRA_PETROL             NUMBER (13), '+
            'NIVOROS                  NUMBER (4), '+
            'SIFRAROS                 NUMBER (13), '+
            'BONITETNI_RAZRED         NUMBER (6), '+
            'ZNESEK_ELEMENTA_OD       NUMBER (15,2), '+
            'ZNESEK_ELEMENTA_DO       NUMBER (15,2), '+
            'DATUM_VELJA_OD           DATE, '+
            'DATUM_VELJA_DO           DATE, '+
            'PROCENT_POPUSTA          NUMBER (9,5), '+
            'PROCENT_BONITETE_EDENAR  NUMBER (9,5), '+
            'DATUM_VNOSA              DATE, '+
            'DATUM_ZADNJE_SPREMEMBE   DATE, '+
            'ODGOVORNA_OSEBA          NUMBER (10))',DB_USER_Tabele);
 If Db2 Then
 dmSQL.Exec('CREATE TABLE LOJALNOSTNA_SHEMA ( '+
            'PODJETJE                 DOUBLE, '+
            'TIP_LOJALNOSTI           CHAR(1)  NOT NULL, '+
            'TIP                      CHAR(2), '+
            'SIFRA_PETROL             DOUBLE, '+
            'NIVOROS                  DOUBLE, '+
            'SIFRAROS                 DOUBLE, '+
            'BONITETNI_RAZRED         DOUBLE, '+
            'ZNESEK_ELEMENTA_OD       DOUBLE, '+
            'ZNESEK_ELEMENTA_DO       DOUBLE, '+
            'DATUM_VELJA_OD           TIMESTAMP, '+
            'DATUM_VELJA_DO           TIMESTAMP, '+
            'PROCENT_POPUSTA          DOUBLE, '+
            'PROCENT_BONITETE_EDENAR  DOUBLE, '+
            'DATUM_VNOSA              TIMESTAMP, '+
            'DATUM_ZADNJE_SPREMEMBE   TIMESTAMP, '+
            'ODGOVORNA_OSEBA          DOUBLE, '+
            'OPOMBA                   CHAR(40))',DB_USER_Tabele);
 If MsSQL Then
 dmSQL.Exec('CREATE TABLE LOJALNOSTNA_SHEMA ( '+
            'PODJETJE                 FLOAT, '+
            'TIP_LOJALNOSTI           VARCHAR(1)  NOT NULL, '+
            'TIP                      VARCHAR(2), '+
            'SIFRA_PETROL             FLOAT, '+
            'NIVOROS                  FLOAT, '+
            'SIFRAROS                 FLOAT, '+
            'BONITETNI_RAZRED         FLOAT, '+
            'ZNESEK_ELEMENTA_OD       FLOAT, '+
            'ZNESEK_ELEMENTA_DO       FLOAT, '+
            'DATUM_VELJA_OD           DATETIME, '+
            'DATUM_VELJA_DO           DATETIME, '+
            'PROCENT_POPUSTA          FLOAT, '+
            'PROCENT_BONITETE_EDENAR  FLOAT, '+
            'DATUM_VNOSA              DATETIME, '+
            'DATUM_ZADNJE_SPREMEMBE   DATETIME, '+
            'ODGOVORNA_OSEBA          FLOAT)',DB_USER_Tabele);
End;

Try
 dmSQL.Query('SELECT RACUN_ID FROM LOJALNOSTNA_TRANSAKCIJA WHERE RACUN_ID=0',DB_USER_Tabele);
Except
 If Oracle Then
  DmSQL.Exec('CREATE TABLE LOJALNOSTNA_TRANSAKCIJA ( '+
             'TIP_TRANSAKCIJE       VARCHAR2 (20), '+
             'RACUN_ID              NUMBER (10), '+
             'POZICIJA_ID           NUMBER (10), '+
             'BONITETNI_RAZRED      NUMBER (6), '+
             'ST_KARTICE            VARCHAR2 (19), '+
             'ZNESEK                NUMBER (15,2), '+
             'STEVILKA_TRANSAKCIJE  NUMBER (10), '+
             'NAZIV_KUPEC           VARCHAR2 (20))',DB_USER_Tabele);
 If Db2 Then
  DmSQL.Exec('CREATE TABLE LOJALNOSTNA_TRANSAKCIJA ( '+
             'TIP_TRANSAKCIJE       CHAR(20), '+
             'RACUN_ID              DOUBLE, '+
             'POZICIJA_ID           DOUBLE, '+
             'BONITETNI_RAZRED      DOUBLE, '+
             'ST_KARTICE            CHAR(19), '+
             'ZNESEK                DOUBLE, '+
             'STEVILKA_TRANSAKCIJE  DOUBLE, '+
             'NAZIV_KUPEC           CHAR(20))',DB_USER_Tabele);
 If MsSQL Then
  DmSQL.Exec('CREATE TABLE LOJALNOSTNA_TRANSAKCIJA ( '+
             'TIP_TRANSAKCIJE       VARCHAR(20), '+
             'RACUN_ID              FLOAT, '+
             'POZICIJA_ID           FLOAT, '+
             'BONITETNI_RAZRED      FLOAT, '+
             'ST_KARTICE            VARCHAR(19), '+
             'ZNESEK                FLOAT, '+
             'STEVILKA_TRANSAKCIJE  FLOAT, '+
             'NAZIV_KUPEC           VARCHAR(20))',DB_USER_Tabele);
End;
Try
 dmSQL.Query('SELECT STEVILKA_RACUNA FROM SLIP_EMA WHERE STEVILKA_RACUNA = 0',DB_USER_Tabele);
Except
 If Oracle  Then
  dmSQL.Exec(' CREATE TABLE SLIP_EMA ( '+
             ' STEVILKA_RACUNA   NUMBER NOT NULL, '+
             ' STEVILKA_KARTICE  VARCHAR2 (19) NOT NULL, '+
             ' VELJAVNA_DO       VARCHAR2 (4), '+
             ' ZAPORNA_LISTA     NUMBER, '+
             ' BATCH_NUM         NUMBER, '+
             ' TID               VARCHAR2 (12), '+
             ' STEV_TRANSAKCIJE  NUMBER, '+
             ' NACIN_VNOSA       VARCHAR2 (1), '+
             ' TRANSACT_ID       VARCHAR2 (12), '+
             ' TIP_KARTICE       VARCHAR2 (3), '+
             ' PODTIP_KARTICE    VARCHAR2 (2), '+
             ' AVTORIZACIJA      VARCHAR2 (6), '+
             ' TRANSACTION_TYPE  NUMBER, '+
             ' USPELO            VARCHAR2 (2), '+
             ' SLIP_PRINT        VARCHAR2 (1000), '+
             ' POZICIJA_ID       NUMBER, '+
             ' U_ID              VARCHAR2 (12))',DB_USER_Tabele);
 If Db2  Then
  dmSQL.Exec(' CREATE TABLE SLIP_EMA ( '+
             ' STEVILKA_RACUNA   INTEGER NOT NULL, '+
             ' STEVILKA_KARTICE  CHAR(19) NOT NULL, '+
             ' VELJAVNA_DO       CHAR(4), '+
             ' ZAPORNA_LISTA     INTEGER, '+
             ' BATCH_NUM         INTEGER, '+
             ' TID               CHAR(12), '+
             ' STEV_TRANSAKCIJE  INTEGER, '+
             ' NACIN_VNOSA       CHAR(1), '+
             ' TRANSACT_ID       CHAR(12), '+
             ' TIP_KARTICE       CHAR(3), '+
             ' PODTIP_KARTICE    CHAR(2), '+
             ' AVTORIZACIJA      CHAR(6), '+
             ' TRANSACTION_TYPE  INTEGER, '+
             ' USPELO            CHAR(2), '+
             ' SLIP_PRINT        VARCHAR(1000), '+
             ' POZICIJA_ID       INTEGER, '+
             ' U_ID              CHAR(12))',DB_USER_Tabele);
 If MsSQL  Then
  dmSQL.Exec(' CREATE TABLE SLIP_EMA ( '+
             ' STEVILKA_RACUNA   FLOAT, '+
             '   STEVILKA_KARTICE  VARCHAR(19), '+
             '   VELJAVNA_DO       VARCHAR(4), '+
             '   ZAPORNA_LISTA     FLOAT, '+
             '   BATCH_NUM         FLOAT, '+
             '   TID               VARCHAR(12), '+
             '   STEV_TRANSAKCIJE  FLOAT, '+
             '   NACIN_VNOSA       VARCHAR(1), '+
             '   TRANSACT_ID       VARCHAR(12), '+
             '   TIP_KARTICE       VARCHAR(3), '+
             '   PODTIP_KARTICE    VARCHAR(2), '+
             '   AVTORIZACIJA      VARCHAR(6), '+
             '   TRANSACTION_TYPE  FLOAT, '+
             '   USPELO            VARCHAR(2), '+
             '   SLIP_PRINT        VARCHAR(1000), '+
             '   POZICIJA_ID       FLOAT, '+
             '   U_ID              VARCHAR(12))',DB_USER_Tabele);
End;

Try
 dmSQL.Query('SELECT PROJEKT_ID FROM SLIP_EMA WHERE STEVILKA_RACUNA = 0',DB_USER_Tabele);
Except
 If Oracle Then
  dmSQL.Exec('ALTER TABLE SLIP_EMA ADD( PROJEKT_ID    NUMBER) ',DB_USER_Tabele);
 If MSSQL Then
  dmSQL.Exec('ALTER TABLE SLIP_EMA ADD  PROJEKT_ID    FLOAT ',DB_USER_Tabele);
 If Db2 Then
  dmSQL.Exec('ALTER TABLE SLIP_EMA ADD  PROJEKT_ID    INTEGER',DB_USER_Tabele);

End;
end;

procedure TDmEma.sqlLojalnost_NatakarBeforeOpen(DataSet: TDataSet);
begin
 sqlLojalnost_Natakar.ParamByName('Natakar').AsInteger := Ema_Natakar_ID;
end;

procedure TDmEma.LDLojalnost_NatakarInitDialog(Dialog: TwwLookupDlg);
begin
  Dialog.wwDBGrid1.Font.Charset := DialogFont.Charset;
  Dialog.wwDBGrid1.Font.Color := DialogFont.Color;
  Dialog.wwDBGrid1.Font.Height := DialogFont.Height;
  Dialog.wwDBGrid1.Font.Name := DialogFont.Name;
  Dialog.wwDBGrid1.Font.Pitch := DialogFont.Pitch;
  Dialog.wwDBGrid1.Font.Size := DialogFont.Size;
  Dialog.wwDBGrid1.Font.Style := DialogFont.Style;//FrmRacPlac.GridPlacila.Font.Style;

end;

end.
