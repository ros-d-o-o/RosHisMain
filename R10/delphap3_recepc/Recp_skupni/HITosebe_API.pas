unit HITosebe_API;

interface

const
  {HITosebe_dll_name = 'C:\delphap3\Recepc_Main\HITosebe.dll';}
  HITosebe_dll_name = 'HITosebe.dll';


Function Startup(DataXML: PAnsiChar; systemXML: PAnsiChar; var SystemLen: Integer): Integer; stdCall; external HITosebe_dll_name;
Function Shutdown: Integer; stdCall; external HITosebe_dll_name;
Function Login (DataXML: PAnsiChar): Integer; stdCall; external HITosebe_dll_name;
Function Logout(DataXML:PAnsiChar): Integer; stdCall; external HITosebe_dll_name;

Function PersonLookup(DataXML: PAnsiChar;
                      ExtMenus: PAnsiChar; PersonXML: PAnsiChar; var PersonLen: Integer ): Integer; stdCall; external HITosebe_dll_name;
Function RegionsLookup(DataXML: PAnsiChar;
                       RegionsXMl: PAnsiChar; var RegionsLen: Integer): Integer; stdCall; external HITosebe_dll_name;

//-----------------------------------------------------

function PrijaviHIT_Gosta(var ID_gosta : Double;
                          var Priimek,Ime,KrajRoj,Spol,Drzava : string;
                          var DatRoj : TDateTime) : boolean;

function HIT_GOST_OK(gost : Double; stat : string; odobril : integer) : boolean;


procedure Sprejemna_Tabela(Dogodek,Obrat : integer;
                           Uporabnisko_ime : string;
                           ID_gosta : Double;
                           Prihod,Odhod : TDateTime);

procedure Tiskaj_Nalepko(St_gosta : Double; Soba : string;
                         NazivGosta,ImeGosta,Storitev : string;
                         datum_od,datum_do: TDateTime);

implementation
uses Windows, Forms, SysUtils, Classes, Printers, Messages, Dialogs, Controls,Graphics,
     Globals,Global_params, AppGlob, DataSQL, StrFunc, {qrGostHitNalepka,} FormHIToseba_nalepka, FormCitanjeOsebe,
     DataGosti, UnitListeREC, Math;

function PrijaviHIT_Gosta(var ID_gosta : Double;
                          var Priimek,Ime,KrajRoj,Spol,Drzava : string;
                          var DatRoj : TDateTime) : boolean;
var
  DataXML: PAnsiChar;
  systemXML: PAnsiChar;
  SystemLen,PersonLen: Integer;
  ExtMenus: PAnsiChar;
  PersonXML: PAnsiChar;// absolute pXML;   //?????? :)
  Stat : Integer;
  Data : string;
  i: integer;

  Uporabnik_ime, Uporabnik_geslo : string;
  S : string;

  function Vrni(Dat, Niz : string) : string;
  var
    S_pos,E_pos : Integer;
    Podat : string;
  begin
    Result := '';

    S_pos := system.pos('<'+Niz+'>',Dat) + system.length('<'+Niz+'>');
    E_pos := system.pos('</'+Niz,Dat);

    Result := system.copy(Dat,S_pos,E_pos-S_pos);

    Podat := system.copy(Dat,S_pos,E_pos-S_pos);

    ReplaceSA(Podat, '&lt;', '<');
    ReplaceSA(Podat, '&gt;', '>');
    ReplaceSA(Podat, '&apos;', '''');
    ReplaceSA(Podat, '&quot;', '"');
    ReplaceSA(Podat, '&amp;', '&');

    Result := Podat;

  end;

  function VrniDatum(Dat, Niz : string) : TDateTime;
  var
    S_pos : Integer;
    Y,M,D : word;
  begin
    Result := 0;

    S_pos := system.pos('<'+Niz+'>',Dat) + system.length('<'+Niz+'>');

    Y := StrToInt(system.copy(Dat,S_pos,4));
    M := StrToInt(system.copy(Dat,S_pos+5,2));
    D := StrToInt(system.copy(Dat,S_pos+8,2));

    Result := EncodeDate(Y,M,D);
  end;

begin
  Result := false;
  Stat := 0;

  try

    Uporabnik_ime := AppGlob.UporabniskoIme;
    //Uporabnik_geslo := frmCitanjeOsebe.KodiranoGeslo(dmPrijava.tblPrijavaGESLO.AsString);
    try
      dmSql.Query('select UPORABNISKO_IME, GESLO from OSEBJE where OSEBA_ID = '+IntToStr(AppGlob.Uporabnik),'DBRECEPC');
      if not dmSQL.Prazno then begin
        Uporabnik_ime := dmsql.sql.fieldbyname('UPORABNISKO_IME').AsString;
        Uporabnik_geslo := frmCitanjeOsebe.KodiranoGeslo(dmsql.sql.fieldbyname('GESLO').AsString);
      end;
    except
    end;

    try
      Data := '<?xml version="1.0" encoding="UTF-8"?><LOGIN><USERNAME>'+Uporabnik_ime+'</USERNAME><PASSWORD>'+Uporabnik_geslo+'</PASSWORD><EXTERNALLOCATIONID>'+
              IntToStr({1101011}TekociObrat)+'</EXTERNALLOCATIONID></LOGIN>';
      DataXML := PAnsiChar(AnsiString(Data));
      Stat := Login(DataXML);

      if Stat <> 0 then begin
        Stat := Shutdown;

        Data := '<?xml version="1.0" encoding="UTF-8"?><STARTUP><HANDLE>'+IntToStr(Application.Handle)+'</HANDLE><APPLICATIONID>2</APPLICATIONID><SCHEMA>'+OracleSchema_prm+'</SCHEMA><ORACLEDB>'+OracleDB_prm+'</ORACLEDB></STARTUP>';
        DataXML := PAnsiChar(AnsiString(Data));
        Stat := Startup(DataXML, nil, SystemLen);

        if Stat = 0 then begin
          Data := '<?xml version="1.0" encoding="UTF-8"?><LOGIN><USERNAME>'+Uporabnik_ime+'</USERNAME><PASSWORD>'+Uporabnik_geslo+'</PASSWORD><EXTERNALLOCATIONID>'+
                  IntToStr({1101011}TekociObrat)+'</EXTERNALLOCATIONID></LOGIN>';
          DataXML := PAnsiChar(AnsiString(Data));
          Stat := Login(DataXML);
        end;
      end;
    except
      Stat := Shutdown;

      Data := '<?xml version="1.0" encoding="UTF-8"?><STARTUP><HANDLE>'+IntToStr(Application.Handle)+'</HANDLE><APPLICATIONID>2</APPLICATIONID><SCHEMA>'+OracleSchema_prm+'</SCHEMA><ORACLEDB>'+OracleDB_prm+'</ORACLEDB></STARTUP>';
      DataXML := PAnsiChar(AnsiString(Data));
      Stat := Startup(DataXML, nil, SystemLen);

      if Stat = 0 then begin
        Data := '<?xml version="1.0" encoding="UTF-8"?><LOGIN><USERNAME>'+Uporabnik_ime+'</USERNAME><PASSWORD>'+Uporabnik_geslo+'</PASSWORD><EXTERNALLOCATIONID>'+
                IntToStr({1101011}TekociObrat)+'</EXTERNALLOCATIONID></LOGIN>';
        DataXML := PAnsiChar(AnsiString(Data));
        Stat := Login(DataXML);
      end;
    end;

    if Stat = 0 then begin
      if ID_gosta <> 0 then
        Data := '<?xml version="1.0" encoding="UTF-8"?><PERSONLOOKUP><ID>'+FloatToStr(ID_gosta)+'</ID></PERSONLOOKUP>'
      else
        Data := '<?xml version="1.0" encoding="UTF-8"?><PERSONLOOKUP/>';

      DataXML := PAnsiChar(AnsiString(Data));
// marjan 19.12.2017
      PersonXML := PAnsiChar(StrFunc.StrOfStr(' ',1024));
//      Insert(PAnsiChar(' '), PersonXML, 1024);

      Stat := PersonLookup(DataXML, nil, PersonXML, PersonLen);

      Data := copy(PersonXML,1,PersonLen);

      try
        S := Vrni(Data,'ID');
        ID_gosta := StrToFloat(S);

        Priimek := Vrni(Data,'LASTNAME');
        Ime := Vrni(Data,'FIRSTNAME');

        DatRoj := VrniDatum(Data,'BIRTHDATE');
        KrajRoj := Vrni(Data,'BIRTHPLACE');
        Spol := Vrni(Data,'GENDER');
        Drzava := Vrni(Data,'ISOCOUNTRYCODE2');


        DataXML := '<?xml version="1.0" encoding="UTF-8"?><LOGOUT/>';
        Stat := Logout(DataXML);

        Result := true;
      except
        DataXML := '<?xml version="1.0" encoding="UTF-8"?><LOGOUT/>';
        Stat := Logout(DataXML);
      end;
    end;






 (* ---
    DataXML := '<STARTUP>'+#13+
               '  <HANDLE>1841830</HANDLE>'+#13+
               '  <APPLICATIONID>2</APPLICATIONID>'+#13+
               '  <SCHEMA>IRR</SCHEMA>'+#13+
               '  <ORACLEDB>HITIR</ ORACLEDB >'+#13+
               '</STARTUP>';

    OracleDB_prm = test
    OracleSchema_prm = IR

    <SCHEMA>'+OracleSchema_prm+'</SCHEMA><ORACLEDB>'+OracleDB_prm+'</ORACLEDB>
               -----*)


(*
    Data := '<?xml version="1.0" encoding="UTF-8"?><STARTUP><HANDLE>'+IntToStr(Application.Handle)+'</HANDLE><APPLICATIONID>2</APPLICATIONID><SCHEMA>'+OracleSchema_prm+'</SCHEMA><ORACLEDB>'+OracleDB_prm+'</ORACLEDB></STARTUP>';
    DataXML := PAnsiChar(Data);
    Stat := Startup(DataXML, nil, SystemLen);

    if Stat = 0 then begin
      Data := '<?xml version="1.0" encoding="UTF-8"?><LOGIN><USERNAME>'+'HOTELSKI_RECEPTOR'+'</USERNAME><PASSWORD>'+'HOTELSKI_RECEPTOR'+'</PASSWORD><EXTERNALLOCATIONID>'+
              IntToStr(1101011{TekociObrat})+'</EXTERNALLOCATIONID></LOGIN>';
      DataXML := PAnsiChar(Data);
      Stat := Login(DataXML);

      if Stat = 0 then begin
        Data := '<?xml version="1.0" encoding="UTF-8"?><PERSONLOOKUP/>';
        DataXML := PAnsiChar(Data);
        PersonXML := PAnsiChar(StrFunc.StrOfStr(' ',1024));
        Stat := PersonLookup(DataXML, nil, PersonXML, PersonLen);

        Data := copy(PersonXML,1,PersonLen);

        try
          S := Vrni(Data,'ID');
          ID_gosta := StrToFloat(S);

          Priimek := Vrni(Data,'LASTNAME');
          Ime := Vrni(Data,'FIRSTNAME');

          DatRoj := VrniDatum(Data,'BIRTHDATE');
          KrajRoj := Vrni(Data,'BIRTHPLACE');
          Spol := Vrni(Data,'GENDER');
          Drzava := Vrni(Data,'ISOCOUNTRYCODE2');


          DataXML := '<?xml version="1.0" encoding="UTF-8"?><LOGOUT/>';
          Stat := Logout(DataXML);

          Result := true;
        except
          DataXML := '<?xml version="1.0" encoding="UTF-8"?><LOGOUT/>';
          Stat := Logout(DataXML);
        end;
      end;
    end;

    Stat := Shutdown; *)


      (*  Data :=
        '<?xml version="1.0" encoding="windows-1250"?>'#$A#$A+
        '<PERSON><PDAY>2004-02-16T00:00:00</PDAY>'#$A#$D+
        '<ID>99000000001002</ID>'#$A#$D+
        '<LASTNAME>HOTELSKI RECEPTOR</LASTNAME>'#$A#$D+
        '<FIRSTNAME>VSI HOTELI</FIRSTNAME>'#$A#$D+
        '<BIRTHDATE>1960-01-01T00:00:00</BIRTHDATE>'#$A#$D+
        '<BIRTHPLACE></BIRTHPLACE>'#$A#$D+
        '<GENDER>M</GENDER>'#$A#$D+
        '<ISOCOUNTRYCODE2>SI</ISOCOUNTRYCODE2>'#$A#$D+
        '</PERSON>'#$A#$D;


        S := Vrni(Data,'ID');
        ID_gosta := StrToFloat(S);
        {ID_gost := StrToFloat(Vrni(Data,'ID'));}

        Priimek := Vrni(Data,'LASTNAME');
        Ime := Vrni(Data,'FIRSTNAME');

        DatRoj := VrniDatum(Data,'BIRTHDATE');
        KrajRoj := Vrni(Data,'BIRTHPLACE');
        Spol := Vrni(Data,'GENDER');
        Drzava := Vrni(Data,'ISOCOUNTRYCODE2');  *)

  except
  end;
end;

//-----------------------------------------------------

function HIT_GOST_OK(gost : Double; stat : string; odobril : integer) : boolean;
var ID_g : Double;
    Drz_ID,StatusOdobril : Integer;
    P,I,KR,Sp,D,
    P_in_I,D_T,Titula,Status,Stat_id : string;
    DatRoj : TDateTime;
    statG : string;
    odobrilG : integer;

  procedure ZapisiGosta;
  begin
    if (Drz_ID=1) OR ((not Prevedi_prm)AND(Drz_ID=705)) then
      D_T := 'D'
    else
      D_T := 'T';

    Titula := TilulaIzDrzave(Drz_ID,Sp);

    if (Date - Int(DatRoj)) < (Status_otrok_prm * 365) then begin
      if VrniStatus_id('OTROK', stat_id) then
        Status := stat_id
      else
        Status := '1';
    end
    else
      Status := '1';

    StatusOdobril := 0;

    if stat<>'' then begin
      Status := stat;
      StatusOdobril := odobril;
    end;

    DmSql.exec('INSERT INTO GOST (GOST_ID,TIP_GOST,STALNOST,NAZIV,PRIIMEK,IME,SPOL,DRZAVA_ID,DRZAVLJAN_ID,SPOROCILA,DAT_ROJSTVA,KRAJ_ROJSTVA,TITULA,OSEBA_ID_STAT)'+
               ' VALUES ('+FloatToStr(ID_g)+','+#39+D_T+#39+','+#39+Status+#39+','+
                         apo2(P_in_I)+','+apo2(P)+','+apo2(I)+','+
                         {#39+P_in_I+#39+','+#39+P+#39+','+#39+I+#39+','+}
                         #39+Sp+#39+','+IntToStr(Drz_ID)+','+IntToStr(Drz_ID)+','+
                         #39+'N'+#39+','+FormatSQLDate(DatRoj)+','+apo2(KR)+','+#39+Titula+#39+','+IntToStr(StatusOdobril)+')','DBRECEPC');
  end;

  procedure PopraviGosta;
  var
    P_id : LongInt;
  begin
    if stat<>'' then begin
      Status := stat;
      StatusOdobril := odobril;
    end
    else begin
      Status := statG;
      StatusOdobril := odobrilG;
    end;

    DmSql.exec('UPDATE GOST SET NAZIV='+apo2(P_in_I)+   {#39+P_in_I+#39+}
                             ', PRIIMEK='+apo2(P)+   {#39+P+#39+}
                             ', IME='+apo2(I)+   {#39+I+#39+}
                             ', SPOL='+#39+Sp+#39+
                             ', DRZAVA_ID='+IntToStr(Drz_ID)+
                             ', DRZAVLJAN_ID=decode(sign(DRZAVA_ID-DRZAVLJAN_ID),0,'+IntToStr(Drz_ID)+',DRZAVLJAN_ID)'+
                             ', DAT_ROJSTVA='+FormatSQLDate(DatRoj)+
                             ', KRAJ_ROJSTVA='+apo2(KR)+
                             ', STALNOST='+#39+Status+#39+
                             ', OSEBA_ID_STAT='+IntToStr(StatusOdobril)+
               ' WHERE GOST_ID='+FloatToStr(ID_g),'DBRECEPC');


    dmSql.Query('select PRIJAVA_ID from PRIJAVA where PRIJAVLJEN=''D'' and '+
                      ' GOST_ID = '+FloatToStr(ID_g),'DBRECEPC');
    if not dmSQL.Prazno then begin
      P_id := dmsql.sql.fieldbyname('PRIJAVA_ID').AsInteger;
      dmsql.exec('update KARTPRIJ set IMEGOSTA = ' + apo2(P_in_I) +
                 ' where PRIJAVA_ID='+IntToStr(P_id),'DBRECEPC');
    end;
  end;

  procedure PreveriGosta;
  begin
    Drz_ID := SifraDrzave(D);
    P_in_I := Trim(Trim(P)+' '+Trim(I));

    dmsql.query('SELECT GOST.GOST_ID, GOST.NAZIV, GOST.PRIIMEK, GOST.IME, '+
                       'GOST.DAT_ROJSTVA, GOST.KRAJ_ROJSTVA, GOST.SPOL, '+
                       'GOST.DRZAVA_ID, GOST.STALNOST, GOST.OSEBA_ID_STAT '+
                 ' FROM GOST '+
                 ' WHERE GOST_ID='+FloatToStr(ID_g),'DBRECEPC');
    if not dmsql.Prazno then begin

      statG := dmsql.sql.fieldbyname('STALNOST').AsString;
      odobrilG := dmsql.sql.fieldbyname('OSEBA_ID_STAT').AsInteger;

      if (P_in_I <> dmsql.sql.fieldbyname('NAZIV').AsString) OR
         (P      <> dmsql.sql.fieldbyname('PRIIMEK').AsString) OR
         (I      <> dmsql.sql.fieldbyname('IME').AsString) OR
         (KR     <> dmsql.sql.fieldbyname('KRAJ_ROJSTVA').AsString) OR
         (Sp     <> dmsql.sql.fieldbyname('SPOL').AsString) OR
         (Drz_ID <> dmsql.sql.fieldbyname('DRZAVA_ID').AsInteger) OR
         (DatRoj <> dmsql.sql.fieldbyname('DAT_ROJSTVA').AsDateTime) OR
         ( (stat<>'') AND (stat <> dmsql.sql.fieldbyname('STALNOST').AsString) ) OR
         ( (stat<>'') AND (odobril <> dmsql.sql.fieldbyname('OSEBA_ID_STAT').AsInteger) ) then

        PopraviGosta;

    end
    else
      ZapisiGosta;
  end;

begin
  Result := false;

  try
    ID_g := gost;
    if PrijaviHIT_Gosta(ID_g,P,I,KR,Sp,D,DatRoj) then begin

      {MessageDlg('Gost  '+FloatToStr(ID_g)+#13+
                 P + ' ' + I + #13+
                 DateToStr(DatRoj)+ #13+
                 KR + ' ' + D + ' ' + Sp ,mtWarning,[mbOk],0);}

      if (gost=0) OR
         ((gost<>0) AND (gost=ID_g)) then begin
        PreveriGosta;

        dmGosti.aktivengost:=ID_g;
      end;

      Result := true;
    end;
  except
  end;
end;

//-----------------------------------------------------

procedure Sprejemna_Tabela(Dogodek,Obrat : integer;
                           Uporabnisko_ime : string;
                           ID_gosta : Double;
                           Prihod,Odhod : TDateTime);
var
  Mess : string;

  procedure Izjema;
  begin
    try
      DmSql.exec('INSERT INTO '+OracleSchema_prm+'.HR_SPREJEMNA_TABELA_IZJEME '+
                       '(TIP_DOGODKA,'+
                        'DOGODEK_OBDELAN_L,'+
                        'DOGODEK_DATUM,'+
                        'UPORABNISKO_IME,'+
                        'LOKACIJA,'+
                        'DM_NAZIV,'+
                        'ID_OSEBA,'+
                        'PRIJAVA_OD_DATUM,'+
                        'PRIJAVA_DO_DATUM,'+
                        'HOTEL_PRIJAVE,'+
                        'DATUM_ZAPISA,'+
                        'ORACLE_NAPAKA,'+
                        'ORACLE_MESSAGE) '+
                 ' VALUES ('+
                        IntToStr(Dogodek) + ',' +
                        #39+'N'+#39+','+
                        FormatSQLDateTime(Now)+','+
                        #39+Uporabnisko_ime+#39+','+
                        IntToStr(Obrat)+','+
                        #39+ComputerName+#39+','+
                        FloatToStr(ID_gosta)+','+
                        FormatSQLDateTime(Prihod)+','+
                        FormatSQLDateTime(Odhod)+','+
                        IntToStr(Obrat) +','+
                        FormatSQLDateTime(Now)+','+
                        IntToStr(0) +','+
                        #39+Mess+#39+')','DBRECEPC');
    except
    end;
  end;

begin
  Mess := '';

  try
    DmSql.exec('INSERT INTO '+OracleSchema_prm+'.HR_SPREJEMNA_TABELA '+
                     '(TIP_DOGODKA,'+
                      'DOGODEK_OBDELAN_L,'+
                      'DOGODEK_DATUM,'+
                      'UPORABNISKO_IME,'+
                      'LOKACIJA,'+
                      'DM_NAZIV,'+
                      'ID_OSEBA,'+
                      'PRIJAVA_OD_DATUM,'+
                      'PRIJAVA_DO_DATUM,'+
                      'HOTEL_PRIJAVE) '+
               ' VALUES ('+
                      IntToStr(Dogodek) + ',' +
                      #39+'N'+#39+','+
                      FormatSQLDateTime(Now)+','+
                      #39+Uporabnisko_ime+#39+','+
                      IntToStr(Obrat)+','+
                      #39+ComputerName+#39+','+
                      FloatToStr(ID_gosta)+','+
                      FormatSQLDateTime(Prihod)+','+
                      FormatSQLDateTime(Odhod)+','+
                      IntToStr(Obrat) +')','DBRECEPC');
    if dmSQL.SQL.RowsAffected = 0 then
      Izjema;
  except
    on E: Exception do
    begin
      Mess := E.Message;
      Izjema;
    end;
  end;
end;

//-----------------------------------------------------

procedure Tiskaj_Nalepko(St_gosta : Double; Soba : string;
                         NazivGosta,ImeGosta,Storitev : string;
                         datum_od,datum_do: TDateTime);
var
  bkoda,stari : string;
  IndexBarKodaTiskalnik : integer;
  Levo : integer;

  function SetDefaultPrinter(PrinterName: String; All : boolean): string;
  // rezultat je styari default in hkrati se psotavi novi default
  var
     I,old_def: Integer;
     Device : PChar;
     Driver : PChar;
     Port   : PChar;
     HdeviceMode: Thandle;
     aPrinter : TPrinter;
  begin
    Printer.PrinterIndex := -1;
    getmem( device, 255);
    getmem( Driver, 255);
    getmem( Port, 255);
    aPrinter := TPrinter.create;
  //deafult je bil  old_def:=printer.PrinterIndex
    old_def:=printer.PrinterIndex;
    for I := 0 to Printer.printers.Count-1 do
    begin
      if i=old_def then
         result:=Printer.printers[i];

      if (All AND (Printer.printers[i] = PrinterName)) OR
         ((not All) AND (Pos(PrinterName, Printer.printers[i]) > 0) ) then
      begin
        aprinter.printerindex := i;
        aPrinter.getprinter( device, driver, port, HdeviceMode);
        StrCat(Device, ',');
        StrCat(Device, Driver );
        StrCat(Device, Port );
        WriteProfileString('windows', 'device', Device );
        StrCopy( Device, 'windows' );
        SendMessage(HWND_BROADCAST, WM_WININICHANGE, 0, Longint(@Device));
     end;
    end;
    freemem( device, 255);
    freemem( Driver, 255);
    freemem( Port, 255);
    aPrinter.free;
  end;


  procedure PostaviIndexBarKodaTiskalnik;
  var
    I : integer;
  begin
    IndexBarKodaTiskalnik := -1;

    for I := 0 to Printer.Printers.Count-1 do begin
      if Printer.Printers[I] = BarKodaTiskalnik_prm then begin
        IndexBarKodaTiskalnik := I;
        Break;
      end;
    end;
  end;


begin
  if MessageDlg('Potrditev tiskanja nalepke? ',mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

    PostaviIndexBarKodaTiskalnik;

 {   try
      stari:=SetDefaultPrinter(BarKodaTiskalnik_prm, false);
    except
    end;}

    try
      frmHIToseba_nalepka:=TfrmHIToseba_nalepka.create(nil);

      if NalepkaDolzina_prm <> 0 then begin
        frmHIToseba_nalepka.qrNalepka.Width := NalepkaDolzina_prm;
        frmHIToseba_nalepka.qrNalepka.Height := NalepkaDolzina_prm;
      end;



      frmHIToseba_nalepka.Lnaziv.caption:=NazivGosta;
      frmHIToseba_nalepka.Lime.caption:=ImeGosta;
      bkoda:=FormatFloat('00000000000000',St_gosta);

//      if frmHIToseba_nalepka.Barkoda.CheckBarCode(bkoda) then
       try
         frmHIToseba_nalepka.Barkoda.BarCode:=bkoda
      except
        ShowMessage(frmHIToseba_nalepka.Barkoda.ErrorInfo.ExceptionString);
        frmHIToseba_nalepka.Barkoda.BarCode:='11111111111111'
      end;



//      frmHIToseba_nalepka.lSoba.caption:=inttostr(Soba);
      frmHIToseba_nalepka.lSoba.caption:=Soba;
      frmHIToseba_nalepka.lStoritev.caption:=Storitev;
      frmHIToseba_nalepka.lVeljavnost.caption:=DateToStr(datum_od)+' - '+DateToStr(datum_do);

      if NalepkaTekst1_prm <> '' then
        frmHIToseba_nalepka.QRLabel2.Caption := NalepkaTekst1_prm;
      if NalepkaTekst2_prm <> '' then
        frmHIToseba_nalepka.QRLabel3.Caption := NalepkaTekst2_prm;

      if (NalepkaTekst3_prm<>'') OR (NalepkaTekst4_prm<>'') then begin

        Levo := frmHIToseba_nalepka.QRLabel2.Left  + Max(frmHIToseba_nalepka.QRLabel2.Width,frmHIToseba_nalepka.QRLabel3.Width) + 6;

        if NalepkaTekst3_prm <> '' then begin
          frmHIToseba_nalepka.QRLabel5.Enabled := true;
          frmHIToseba_nalepka.QRLabel5.Top := frmHIToseba_nalepka.QRLabel2.Top;
          frmHIToseba_nalepka.QRLabel5.Left := Levo;
          frmHIToseba_nalepka.QRLabel5.Caption := NalepkaTekst3_prm;
        end;

        if NalepkaTekst4_prm <> '' then begin
          frmHIToseba_nalepka.QRLabel6.Enabled := true;
          frmHIToseba_nalepka.QRLabel6.Top := frmHIToseba_nalepka.QRLabel3.Top;
          frmHIToseba_nalepka.QRLabel6.Left := Levo;
          frmHIToseba_nalepka.QRLabel6.Caption := NalepkaTekst4_prm;
        end;
      end
      else if (NalepkaTekst1_prm<>'') OR (NalepkaTekst2_prm<>'') then begin
        frmHIToseba_nalepka.QRLabel2.Font.Style := [fsBold];
        frmHIToseba_nalepka.QRLabel3.Font.Style := [fsBold];
      end;


      if IndexBarKodaTiskalnik <> -1 then
        frmHIToseba_nalepka.qrNalepka.PrinterSettings.PrinterIndex := IndexBarKodaTiskalnik;

    //  frmHIToseba_nalepka.qrNalepka.Preview;
      frmHIToseba_nalepka.qrNalepka.print;
    finally
      frmHIToseba_nalepka.free;
      frmHIToseba_nalepka:=nil;
    end;


(*    try
      qrNalepka:=TqrNalepka.create(nil);

      qrNalepka.Lnaziv.caption:=NazivGosta;
      qrNalepka.Lime.caption:=ImeGosta;
      bkoda:=FormatFloat('00000000000000',St_gosta);

     // if qrNalepka.Barkoda.CheckBarCode(bkoda) then
       try
        qrNalepka.Barkoda.BarCode:=bkoda
      except
      ShowMessage(qrNalepka.Barkoda.ErrorInfo.ExceptionString);
      qrNalepka.Barkoda.BarCode:='11111111111111'
      end;



      qrNalepka.lSoba.caption:=inttostr(Soba);
      qrNalepka.lStoritev.caption:=Storitev;
      qrNalepka.lVeljavnost.caption:=DateToStr(datum_od)+' - '+DateToStr(datum_do);


     {!!! if IndexBarKodaTiskalnik <> -1 then
        qrNalepka.PrinterSettings.PrinterIndex := IndexBarKodaTiskalnik;
      }
      qrNalepka.preview;
    //  qrNalepka.print;
    finally
      qrNalepka.free;
      qrNalepka:=nil;
    end;  *)

{    try
      stari:=SetDefaultPrinter(stari, true);
    except
    end;  }
  end;
end;

end.
