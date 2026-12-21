{$DEFINE TEST}
{**********************************************************************}
{*  PROJEKT : BRANJE PTT CENTRALE                                     *}
{*  MODUL   : PttInit                                                 *}
{*  OPIS    : Osnovni program                                         *}
{*  AVTOR   : Slavek SAJKO & Inko ZUPANIC                             *}
{**********************************************************************}
{*  SPREMEMBE                                                         *}
{**********************************************************************}
{*  SZ   | apr   1994   | V1.0                                        *}
{**********************************************************************}

unit Telefon;

interface

var
   ComPort      : string[4];
   hitrost      : word;
   databit      : word;
   stopbit      : word;
   sekvenca     : string[4];
   pariteta     : Integer;
   komunikacija : string[10];
   Buffer       : String;
   endchar1,
   endchar2     : char;
   index        : integer;
   COM_PORT     : Integer;  { stevilka COM kanala }
   Status       : Integer;
   buffpoint    : Integer;
   prebrano,
   prebranEND1  : Boolean;

   RecpPtt      : string[1];
   Prekinitev   : string[2];
   signal       : string;
   prvic        : boolean;
   go_out       : boolean;
   keyCode      : Word;
   NumWrit      : Word;
   IoBuf        : array[1..270] of char;
   sifra_soba,                 (* sifra storitve v ceniku za sobo   *)
   sifra_kabina : word;        (* sifra storitve v ceniku za kabino *)
   Extenzija    : String[3];  (* Podaljsek za zacasne datoteke.        *)
                              (* Zadeva mora delovati v mreznem okolju *)

implementation

uses
  SerijskaKomunikacija,SysUtils,Dialogs;

procedure InitVsiObjekti;

begin (* InitVsiObjekti *)
  (* parametri *)
  komunikacija:= ParamStr(1);
  ComPort:= ParamStr(2);
  if ComPort = 'COM1' then
    COM_PORT:= 1
  else if ComPort = 'COM2' then
    COM_PORT:= 2
  else
    COM_PORT:= 1;

  Hitrost := StrToIntDef(ParamStr(3),9600);

  Pariteta := StrToIntDef(ParamStr(4),0);
  DataBit  := StrToIntDef(ParamStr(5),8);
  StopBit  := StrToIntDef(ParamStr(6),1);

  Sekvenca:= ParamStr(7);
  if Length(Sekvenca)<>4 then
    Sekvenca := 'CRLF';
  if sekvenca[1] = 'C' then begin
    endchar1:= #13;
    if sekvenca[3] = 'C' then          (* CR           *)
      endchar2:= #13
    else
      endchar2:= #10
  end
  else if sekvenca[1] = 'L' then begin (* LF = LineFeed *)
    endchar1:= #10;
    if sekvenca[3] = 'C' then
      endchar2:= #13
    else
      endchar2:= #10;
  end
  else if sekvenca[1] = 'E' then begin  (* Esc = ESCAPE *)
    endchar1:= #27;
    if sekvenca[3] = 'C' then
      endchar2:= #13
    else
      endchar2:= #10;
  end;

  RecpPtt:= ParamStr(8);
  Prekinitev:= ParamStr(9);

  sifra_soba := StrToInt(ParamStr(10));   (* sifra storitve v ceniku za sobo   *)
  sifra_kabina := StrToInt(ParamStr(11)); (* sifra storitve v ceniku za kabino *)

  Extenzija:= ParamStr(12);
  if not(Extenzija[1] in ['0'..'9']) then
    Extenzija:= '001';

(*!DV!
  dane.Init(spor3,' STOP ');

  if RecpPtt[1] = 'R' then begin
    status:= Gostje.Open(GostjeDat,'',boNormal,blNolock,DatBufGostje,KeyBufGostje);
    if status<>0 then
      napaka.Alert('Napaka pri odpiranju '+GostjeDat+Form('###',status));
    status:= Prijava.Open(PrijavaDat,'',boNormal,blNolock,DatBufPrijava,KeyBufPrijava);
    if status<>0 then
      napaka.Alert('Napaka pri odpiranju '+PrijavaDat+Form('###',status));
    status:= Gibanje.Open(GibanjeDat,'',boNormal,blNolock,DatBufGibanje,KeyBufGibanje);
    if status<>0 then
      napaka.Alert('Napaka pri odpiranju '+GibanjeDat+Form('###',status));
    status:= Storitve.Open(StoritveDat,'',boNormal,blNolock,DatBufStoritve,KeyBufStoritve);
    if status<>0 then
      napaka.Alert('Napaka pri odpiranju '+StoritveDat+Form('###',status));
    status:= Sobe.Open(SobeDat,'',boNormal,blNolock,DatBufSobe,KeyBufSobe);
    if status<>0 then
      napaka.Alert('Napaka pri odpiranju '+SobeDat+Form('###',status));
    status:= TipGosta.Open(TipGostaDat,'',boNormal,blNolock,DatBufTipgosta,KeyBufTipgosta);
    if status<>0 then
      napaka.Alert('Napaka pri odpiranju '+TipGostaDat+Form('###',status));
  end;

  status:= Cenik.Open(CenikDat,'',boNormal,blNolock,DatBufCenik,KeyBufCenik);
  if status<>0 then
    napaka.Alert('Napaka pri odpiranju '+CenikDat+Form('###',status));

  if not ExistFile(SignalDat) then
    Status:= PttSignal.CustomCreate(SignalDat,InfoPttSignal,TRUE);
  status:= PttSignal.Open(SignalDat,'',boNormal,blNolock,
                            DatBufSignal,KeyBufSignal);
  if status<>0 then
    napaka.Alert('Napaka pri odpiranju '+SignalDat+Form('###',status));
!DV!*)
end;

Procedure DoneVsiObjekti;

begin (* DoneVsiObjekti *)
(*!DV!
  if RecpPtt[1] = 'R' then begin
    Gostje.Done;
    Prijava.Done;
    Gibanje.Done;
    Storitve.Done;
    Sobe.Done;
  end;
  Cenik.Done;
  PttSignal.Done;
  dane.done;
!DV!*)
end;

(*!DV!
procedure ControlKeyBoard;

begin (* ControlKeyBoard * )
  if CheckKbd(KeyCode) then
    if (Lo(KeyCode)=27) then begin
      KeyCode:= ReadKeyWord;
      IF dane.Alert('Nadaljujem z branjem ?')=2 THEN
        go_out:= true;
    end;
end;
!DV!*)


procedure Init_RS;
begin
  (* Record Options trenutno ni uporaben *)
  case komunikacija[1] of
    'P': begin                          { Panasonic    }
           SK.Inicializacija(COM_PORT,2400,8,1,0);
         end;

    'S': begin                          { Iskra SI2000 old VER 0.14 }
           (* BRDO *)
           SK.Inicializacija(COM_PORT,300,7,1,2);  { even parity }
         end;

    'R': begin                          { Iskra SI2000 old VER 0.14 }
           (* RIVIERA  *)
           SK.Inicializacija(COM_PORT,300,7,1,0);
         end;

    'O': begin                          { Iskra SI2000 old VER 0.14 }
           (* Otocec   *)
           SK.Inicializacija(COM_PORT,300,8,1,0);
         end;

    'D': begin                          { Iskra SI2000 new VER 0.24 }
           (* HOTEL Dolenjske toplice *)
           SK.Inicializacija(COM_PORT,300,7,1,2);  { even parity }
         end;

    'L',                                { Alcatel Sava    }
    'A': begin                          { Alcatel Donat   }
           SK.Inicializacija(COM_PORT,9600,8,1,0);
         end;

    'B': begin                          { SIEMENS         }
           SK.Inicializacija(COM_PORT,2400,8,1,2);  { even parity }
         end;

    'K': begin                          { KAPSCH  - Brdo  }
           (* HOTEL Brdo  *)
           SK.Inicializacija(COM_PORT,2400,7,1,2);  { even parity }
         end;
  end;
end;

PROCEDURE Done_RS;
BEGIN
  SK.Finalizacija;
END;

procedure CitajCom;
CONST
  MAX_STEVEC = 200;

var
  ch       : char;
  InQSize  : word;
  PStatus  : word;
  good     : boolean;
  nn       : integer;

  counter  : word; (* lokalni stevec za potrebe ISKRINE centrale na OtoŸcu *)

begin { CitajCom }
  BuffPoint := 0;
  Buffer := '';
  prebrano := False;
  prebranEND1 := False;
  counter:= 0;
  repeat
    ErrorStat:= SK.PrecitajZnak(Ch);

    case komunikacija[1] of
      'L',  (* Alcatel Sava *)
      'A' : if (ord(ch) in [$0A,$0D,$20,$3C,$5F,$30..$39,$41..$5A])and(ErrorStat = 0)then begin
              inc(BuffPoint);
              IF NOT prebrano THEN
                IF ch = ENDCHAR2 THEN
                  prebrano:= True;
              write(ch);
              buffer[BuffPoint]:= ch;
            end;

      'P',
      'S' : if (ord(ch) in [$3B,$2f,$2C,$27,$0A,$0D,$20,$3A,$30..$39])and(ErrorStat = 0)then begin
              inc(BuffPoint);
              IF NOT prebrano THEN
                IF ch = ENDCHAR2 THEN
                  prebrano:= True;
              write(ch);
              buffer[BuffPoint]:= ch;
            end;

      'O' : if (ord(ch) in [$00..$7A])and(ErrorStat = 0)then begin
              inc(BuffPoint);
              buffer[BuffPoint]:= ch;
              IF NOT prebrano THEN BEGIN
                (* Ko zaznamo, da je prvi kontrolni znak enak ESC potem *)
                (* preberemo çe æEST znakov do konca niza               *)
                if prebranEND1 then
                  inc(counter);

                IF (ch=ENDCHAR1)and(counter=0) THEN
                  prebranEND1:= true;

                IF (counter=6) THEN
                  prebrano:= True;
              END;
              (*  write(ch);  *)
            end;

      'R' : if (ord(ch) in [$3B,$2f,$2C,$27,$2E,$0A,$0D,$20,$3A,$3C,$30..$39])and(ErrorStat = _OK)then begin
              if not((BuffPoint=0)and
                     ((ord(ch)=$0A)or(ord(ch)=$0D)or
                      (ord(ch)=$2E)or(ord(ch)=$3C))) then begin
                inc(BuffPoint);
                buffer[BuffPoint]:= ch;
                IF NOT prebrano THEN
                  IF (ch=ENDCHAR2) THEN
                    prebrano:= True;
              end
            end;

      'D' : if (ord(ch) in [$3B,$2f,$2C,$27,$0A,$0D,$20,$3A,$30..$39])and(ErrorStat = _OK)then begin
              if not((BuffPoint=0)and((ord(ch)=$0A)or(ord(ch)=$0D))) then begin
                inc(BuffPoint);
                buffer[BuffPoint]:= ch;

                IF NOT prebrano THEN
                  IF (ch=ENDCHAR2) THEN
                    prebrano:= True;

                write(ch);
              end
            end;

      'B' : if (ord(ch) in [$0A,$0D,$20,$3A,$2F,$30..$39])and(ErrorStat = _OK)then begin
              inc(BuffPoint);
              IF NOT prebrano THEN
                IF ch = ENDCHAR2 THEN
                  prebrano:= True;
              write(ch);
              buffer[BuffPoint]:= ch;
            end;

      'K' : if (ord(ch) in [$4E,$54,$41,$26,$2F,$0A,$0D,$20,$3A,$30..$39])and(ErrorStat = _OK)then begin
              inc(BuffPoint);
              buffer[BuffPoint]:= ch;
              IF NOT prebrano THEN
                IF (BuffPoint>101)and(ch=ENDCHAR2) THEN  (* dolzina stavka = 103 znake *)
                  prebrano:= True;
            end;

    end;  (* case *)

    if Prekinitev = 'DA' then
      ControlKeyBoard;

  until NOT (ErrorStat IN [_OK,10]) or (prebrano) or (go_out);

  IF prebrano THEN
    Buffer[0] := CHR(BuffPoint-2); { popravimo dolzino prebranega (brez CRLF) }

end;

procedure TransFormMessage;

var
   kazalec,
   stevec   : word;  (* stevec za kompletni string = buffer     *)
   count    : word;  (* stevec za posamezne segmente v bufferju *)
   strword  : string[5];
   code     : integer;

begin (* TransFormMessage *)
  stevec:= 0;
  index:= 1;
  with DatBufSignal do begin
    if (komunikacija[1]='S')or(komunikacija[1]='R')then begin { ISKRA SI2000 }
      Move(buffer[01],strword[1], 04);
      strword[0]:= char(04);
      Str2Word(strword,pttstevilka);

   (* Move(buffer[06],pttkam[1], 14);    veljalo do 12.08.94    *)
      Move(buffer[08],pttkam[1], 15);
      pttkam[0]:= char(15);

   (* Move(buffer[21],strword[1], 04);    veljalo do 12.08.94    *)
      Move(buffer[25],strword[1], 04);
      strword[0]:= char(04);
      Str2Word(strword,pttsignali);

   (* Move(buffer[26],strword[1], 05);    veljalo do 12.08.94    *)
      Move(buffer[31],strword[1], 05);
      strword[0]:= char(05);
      ptttrajanje:= TimeStringToTime('mm:ss',strword);
    end
    else if komunikacija[1] = 'P' then begin   (* PANASONIC *)
      Move(buffer[12],strword[1], 03);
      strword[0]:= char(03);
      Str2Word(strword,pttstevilka);

      Move(buffer[17],pttkam[1], 18);
      pttkam[0]:= char(18);

      Move(buffer[42],strword[1], 04);
      strword[0]:= char(04);
      Str2Word(strword,pttsignali);
      (*
      Move(buffer[31],strword[1], 05);
      strword[0]:= char(05);
      ptttrajanje:= TimeStringToTime('hh:mm',strword);
      *)
      ptttrajanje:= CurrentTime;
    end
    else if (komunikacija[1]='A')or(komunikacija[1]='L') then begin   (* ALCATEL DONAT or SAVA *)

      (* !!!!! Samo zacasno ! *)
      (*
      WriteLn(protokol,buffer);
      *)

      Move(buffer[13],strword[1], 04);
      strword[0]:= char(04);
      Str2Word(strword,pttstevilka);

      Move(buffer[17],pttkam[1], 16);
      pttkam[0]:= char(16);

      Move(buffer[33],strword[1], 05);
      strword[0]:= char(05);
      Str2Word(strword,pttsignali);

      ptttrajanje:= CurrentTime;
    end
    else if komunikacija[1] = 'B' then begin   (* SIEMENS    *)
      Move(buffer[28],strword[1], 03);
      strword[0]:= char(03);
      Str2Word(strword,pttstevilka);

      Move(buffer[33],pttkam[1], 16);
      pttkam[0]:= char(16);

      Move(buffer[55],strword[1], 05);
      strword[0]:= char(05);
      Str2Word(strword,pttsignali);

      ptttrajanje:= CurrentTime;
    end
    else if komunikacija[1] = 'D'then begin { ISKRA SI2000 new VER 0.24 }
      (* Dolenjske toplice *)
      (* POZOR ! String iz centrale se zacne z TREMI blanki in *)
      (* tudi med posameznimi segmenti so zmerom TRI blanki !! *)

      (* preskocim tri blanke *)
      stevec:= stevec+04;

      (* napolnimo kdo klice - soba *)
      count:= 0;
      strword:='';
      while (buffer[stevec]<>' ') do begin
        inc(count);
        strword[count]:= buffer[stevec];
        inc(stevec);
      end;
      strword[0]:= char(count);
      Val(strword,pttstevilka,code);
      WriteLn('Stevilka telefona : '+Form('#####',pttstevilka));

      (* preskocim tri blanke *)
      stevec:= stevec+03;

      (* napolnimo kam klice - klicna stevilka *)
      count:= 0;
      while (buffer[stevec]<>' ') do begin
        inc(count);
        pttkam[count]:= buffer[stevec];
        inc(stevec);
      end;
      pttkam[0]:= char(count);
      WriteLn('Kam               : '+pttkam);

      (* preskocim tri blanke *)
      stevec:= stevec+03;

      (* NE VEM KAJ !!!!! ??? *)
      while (buffer[stevec]<>' ') do
        inc(stevec);

      (* preskocim tri blanke *)
      stevec:= stevec+03;

      (* napolnimo stevilo impulzov           *)
      count:= 0;
      strword:='';
      while (buffer[stevec]<>' ') do begin
        inc(count);
        strword[count]:= buffer[stevec];
        inc(stevec);
      end;
      strword[0]:= char(count);
      Val(strword,pttsignali,code);
      WriteLn('Stevilo impulzov  : '+Form('#####',pttsignali));

      (* trajanje klica                      *)
      ptttrajanje:= CurrentTime;
    end
    else if komunikacija[1] = 'O'then begin { ISKRA SI2000 new VER ?.?? }
      (* Otocec *)
      (* POZOR ! Ta centrala je novost med ISKRINIMI centralami   *)
      (* Telofonski klic je zapisan v vecih vrsticah s komentarji *)
      Move(buffer[83],strword[1], 04);   (* mozno je tudi pozicija 79,dolzina 8 *)
      strword[0]:= char(04);
      Str2Word(strword,pttstevilka);

      Move(buffer[101],pttkam[1], 15);
      pttkam[0]:= char(15);

      Move(buffer[152],strword[1], 05);
      strword[0]:= char(05);
      Str2Word(strword,pttsignali);

      Move(buffer[132],strword[1], 05);
      strword[0]:= char(05);
      ptttrajanje:= TimeStringToTime('mm:ss',strword);
    end
    else if (komunikacija[1]='K') then begin { KAPSCH }
      Move(buffer[12],strword[1], 03);
      strword[0]:= char(03);
      Str2Word(strword,pttstevilka);

      Move(buffer[43],strword[1], 05);
      strword[0]:= char(05);
      ptttrajanje:= TimeStringToTime('mm:ss',strword);

      (* klicna stevilka ni fiksne dolzine, zato je potrebno to informacijo *)
      (* prebrati dinamicno.                                                *)
      (* POZOR ! Ker je dolzina klicne stevilke spremenljiva, je potrebno   *)
      (*         nadaljne informacije (stev.impulzov) brati s pomcjo stevca *)
      stevec:= 55;
      count:= 0;
      while (buffer[stevec]<>#$0D) do begin
        inc(count);
        pttkam[count]:= buffer[stevec];
        inc(stevec);
      end;
      pttkam[0]:= char(count);

      (* preskocim na impulze *)
      stevec:= stevec+27;

      Move(buffer[stevec],strword[1], 05);
      strword[0]:= char(05);
      Str2Word(strword,pttsignali);
    end;

    pttsoba:= pttstevilka;
    pttdatum:= Today;
    ptturakonec:= CurrentTime;   (* TimeStringToTime('hh:mm:ss',strword); *)
    pttcena:= 0;
    pttstatus:= 0;
  end;  (* with *)

end;

procedure ZapisiTelefon;

begin (* ZapisiTelefon *)
  if RecpPtt[1] = 'R' then begin
    if PrijavaPrekoSobe(DatBufSignal.pttstevilka) then begin
      with DatBufStoritve,DatBufSignal do begin
        ssPrijava:= DatBufGibanje.ogPrijava;
        ssStevilka:= 0;
        ssObrat:= DatBufSobe.sObrat;
        ssKolicina:= pttsignali;

        if (komunikacija[1]='A')or(komunikacija[1]='L') then begin   (* ALCATEL DONAT or SAVA *)
          (* Centrale ALACATEL ne tarifirajo tako kot SI2000,         *)
          (* zato programsko locimo ali je klic v tujino,ali domac.   *)
          (* Ce je klic v tujino vzamemo ceno za tuje sicer domace    *)
          if (pttkam[1]='0')and(pttkam[2]='0') then begin (* klic v tujino *)
            ssStoritev:= sifra_soba;
            ssCenaSIT:= CenaStoritve(sifra_soba,ssObrat)
          end
          else begin                                      (* klic doma     *)
            ssStoritev:= sifra_kabina;
            ssCenaSIT:= CenaStoritve(sifra_kabina,ssObrat)
          end
        end
        else begin
    (*!*) ssStoritev:= sifra_soba;   (* telefon soba v ceniku *)
          ssCenaSIT:= CenaStoritve(ssStoritev,ssObrat);
        end;

        ssDatumP:= Today;
        ssUraP:= ptturakonec;
        ssDatumZ:= Today;
        ssUraZ:= ptturakonec;
        ssVrstaP:= 0;
        ssTipP:= 0;
        ssStevP:= 0;
        ssObracun:= $FF;
        ssStatus:= AliClanSkupine(ssPrijava);
        ssCenaDEM:= 0;
        ssRecept:= 0;
        ssValuta:= 280;    (* DEM *)

        pttcena:= ssCenaSIT;
        pttstatus:= 1;
        ssVrstaS:= 4;
      end;     (* with *)

      if (komunikacija[1]='A')or(komunikacija[1]='L') then begin   (* ALCATEL DONAT or SAVA *)
        (* Zapisemo samo tiste klice, katerih stevilo impulzov *)
        (* je vecje od 1. Ta protokol zahteva centrala ALCATEL *)
        if(DatBufSignal.pttsignali>1)then begin
          status:= Storitve.Insert;
            (*
          if status<>0 then
            WriteLn(protokol,'Napaka pri zapisu v STORITVE = '+Form('###',status));
            *)
        end
      end
      else begin
        status:= Storitve.Insert;
          (*
        if status<>0 then
          WriteLn(protokol,'Napaka pri zapisu v STORITVE = '+Form('###',status));
          *)
      end;

    end   (* if najde sobo *)
    else begin
      if (komunikacija[1]='A')or(komunikacija[1]='L') then begin   (* ALCATEL DONAT or SAVA *)
        (* Centrale ALACATEL ne tarifirajo tako kot SI2000,         *)
        (* zato programsko locimo ali je klic v tujino,ali domac.   *)
        (* Ce je klic v tujino vzamemo ceno za tuje sicer domace    *)
        if (DatBufSignal.pttkam[1]='0')and(DatBufSignal.pttkam[2]='0') then (* klic v tujino *)
          DatBufSignal.pttcena:= CenaStoritve(sifra_soba,01)
        else
          DatBufSignal.pttcena:= CenaStoritve(sifra_kabina,01);
      end
      else 
        DatBufSignal.pttcena:= CenaStoritve(sifra_kabina,01);(* 11 = telefon kabina *)

      DatBufSignal.pttstatus:= 0;
    end;

  end  (* if povezava z recepcijo *)
  else begin
    if (komunikacija[1]='A')or(komunikacija[1]='L') then begin   (* ALCATEL DONAT or SAVA *)
      (* Centrale ALACATEL ne tarifirajo tako kot SI2000,         *)
      (* zato programsko locimo ali je klic v tujino,ali domac.   *)
      (* Ce je klic v tujino vzamemo ceno za tuje sicer domace    *)
      if (DatBufSignal.pttkam[1]='0')and(DatBufSignal.pttkam[2]='0') then (* klic v tujino *)
        DatBufSignal.pttcena:= CenaStoritve(sifra_soba,01)
      else
        DatBufSignal.pttcena:= CenaStoritve(sifra_kabina,01);
    end
    else
      DatBufSignal.pttcena:= CenaStoritve(sifra_kabina,01);(* 11 = telefon kabina *)
  end;

  if (komunikacija[1]='A')or(komunikacija[1]='L') then begin   (* ALCATEL DONAT or SAVA *)
     (* Zapisemo samo tiste klice, katerih stevilo impulzov *)
     (* je vecje od 1. Ta protokol zahteva centrala ALCATEL *)
    if(DatBufSignal.pttsignali>1)then begin
      status:= PttSignal.SetKey(0);
      status:= PttSignal.Insert;
        (*
      if status<>0 then
        WriteLn(protokol,'Napaka pri zapisu v IMPULZE = '+Form('###',status));
        *)
    end
  end
  else begin
    WriteLn(' ******************************************** ');
    status:= PttSignal.SetKey(0);
    status:= PttSignal.Insert;
      (*
    if status<>0 then
      WriteLn(protokol,'Napaka pri zapisu v IMPULZE = '+Form('###',status));
      *)
    (* zacasno *)
  end;

  (*
  if status<>0 then
    WriteLn(protokol,'Napaka pri zapisu v IMPULZE = '+Form('###',status));
  *)
end;

procedure GlavnaZanka;

var
   Escaped,
   loop     : boolean;

begin { GlavnaZanka }
  go_out:= false;

  Init_RS;

  while not go_out do begin
    IF komunikacija[1] = 'P' THEN BEGIN{ panasonic }
      { ukaz za posiljanje }
      ErrorStat:=__WrtChA1(COM_PORT,'@');
      ErrorStat:=__WrtChA1(COM_PORT,'N'); (* citamo samo neprebrane zapise *)
    END;

    CitajCom;

    if ((not go_out) and (prebrano)) then begin
      if komunikacija[1] = 'A' then begin
        if (Buffer[1]='B')and(Buffer[2]='D')and(Buffer[3]='I')and
           (Buffer[9]='2')and(Buffer[10]='<')and(Buffer[11]='2')and
           (Buffer[12]='C') then begin
          WRITELN(Buffer);
          TransformMessage;
          ZapisiTelefon;
        end
      end
      else if komunikacija[1] = 'L' then begin
        if (Buffer[2]='2')and(Buffer[3]='2')and
           (Buffer[9]='2')and(Buffer[10]='<')and(Buffer[11]='2')and
           (Buffer[12]='C') then begin
          WRITELN(Buffer);
          TransformMessage;
          ZapisiTelefon;
        end
      end
      else if (komunikacija[1]='R') then begin
        if (Buffer[1] in ['0'..'9'])or(Buffer[4] in ['0'..'9']) then begin
          WRITELN(Buffer);
          TransformMessage;
          ZapisiTelefon;
        end
      end
      else if (komunikacija[1]='O') then begin
        if (Buffer[1]=#$20)and
           (Buffer[2]=#$00)and(Buffer[3]=#$00)and(Buffer[4]=#$00) then begin
          WRITELN(Buffer);
          TransformMessage;
          ZapisiTelefon;
        end
      end
      else if (komunikacija[1]='K') then begin
        if (Buffer[3]=#$4E) then begin
          WRITELN(Buffer);
          TransformMessage;
          ZapisiTelefon;
        end
      end
      else begin
        if (Buffer[1] in ['0'..'9'])or(Buffer[4] in ['0'..'9']) then begin
          WRITELN(Buffer);
          TransformMessage;
          ZapisiTelefon;
        end
      end
    end;

    IF komunikacija[1] = 'P' THEN BEGIN{ panasonic }
      ErrorStat:=__WrtChA1(COM_PORT,'@');
      ErrorStat:=__WrtChA1(COM_PORT,'E'); (* citamo od prvega zapisa *)
      CitajCom;
    END;

  end;

  Done_RS;
end;

begin (* Telefon *)
  ClrScr;

  InitGlobalData;

  InitVsiObjekti;

  GlavnaZanka;

  DoneVsiObjekti;

  ClrScr;
end.

