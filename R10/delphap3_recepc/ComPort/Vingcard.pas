unit VingCard;

interface

function ObdelajGostaPMS_VCS(Komanda : byte; Priseli : boolean;
                             Soba,NewSoba : word;
                             Prij : LongInt; ImeGosta : string;
                             DatumOd,DatumDo : TDateTime;
                             StCard : LongInt):Integer;

function CitajRezultat(BackData:Boolean;
                       var Ime1,Ime2,Room:string;
                       var DatumOd,DatumDo:TDateTime):Integer;

procedure Done_RS;


{*************************************************************}

implementation

uses
  SysUtils,SerijskaKomunikacija,AppGlob,OoMisc,Dialogs,KodDekodKartice;

const

  DD  = '00';
  SS  = '00';

  MaxPoskus = 3;
  TAK = 500;
  TRE = 2000;
  MML = 768;


var
  COM_PORT     : Integer;
  FInicializirano : Boolean = False;

{*************************************************************}


function Init_RS_OK : boolean;
var
  ErrorStat : Integer;
begin
  COM_PORT := 2;
  ErrorStat:=SK.Inicializacija(COM_PORT,4800,8,1,0);
  {ErrorStat:=SK.Inicializacija(COM_PORT,9600,8,1,0);}
  Result := ErrorStat=0;

  {if not Result then}
    {MessageDlg('Napaka inicializacije - '+IntToStr(ErrorStat),mtError,[mbOK],0);}
    {SplosnaNapaka('Napaka inicializacije - '+IntToStr(ErrorStat));}
end;

procedure Done_RS;
var
  ErrorStat : Integer;
begin
  ErrorStat:=SK.Finalizacija;
  {if ErrorStat<>0 then
    SplosnaNapaka('Napaka zapiranja - '+IntToStr(ErrorStat));}
end;

function Vpisi_COM(Buffer : string) : Boolean;
var
  ErrorStat : Integer;
begin
  ErrorStat := SK.PosljiNiz(Buffer);
  Result := ErrorStat=0;
end;

function CitajZnak_COM(Cakaj : Integer; var znak : char) : Boolean;
const
  TAK = 5;  { casi v desetinkah sekunde }
  TRE = 20;

var
  TimeOut  : Integer;
  ErrorStat : Integer;
  ET       : EventTimer;

begin  TimeOut := Secs2Ticks(Cakaj);
  NewTimer(ET, Timeout);
  repeat    ErrorStat := SK.PrecitajZnak(Znak);
  until (ErrorStat >= 0) or TimerExpired(ET);

  Result := ErrorStat=0;
  {if not Result then
    ShowMessage('Err');}
end;

function TestLinkOK : boolean;
var
  Znak : char;
begin
  Result := False;
  if not Vpisi_COM(ENQ) then Exit;
  if not CitajZnak_COM(10,Znak) then Exit;
  Result := Znak=ACK;
end;

{*************************************************************}

function CitajRezultat(BackData:Boolean;
                       var Ime1,Ime2,Room:string;
                       var DatumOd,DatumDo:TDateTime):Integer;
var znak      : char;
    DD,SS,CRC : string[2];
    koda      : string[1];
    data      : string;
    OK        : boolean;
    poskus    : byte;
    K         : word;

  procedure KontrolaKode;
  begin
    case Koda[1] of
      '0'  : begin
               Result := 0; {ShowMessage('Operacija uspešno zakljuèena');}
             end;
      '5'  : begin
               Result := -5; {SplosnaNapaka('VingCard postaja je zasedena. Preveri napako!');}
             end;
      '8'  : begin
               Result := -8; {SplosnaNapaka('Zapis na kartico ni mogoè. Preveri napako!');}
             end;
      else   begin
               Result := -StrToIntDef(Koda,2); {SplosnaNapaka('Napaka med podatki - koda : '+Koda);}
             end;
    end;
  end;

  function KontrolaCRC_OK(Buffer : string) : boolean;
  var
    I,Len : word;
    Rezult: byte;
    Z1,Z2 : byte;
  begin
    Len := Length(Buffer);
    Rezult := 0;

    for I:=1 to Len do begin
      Rezult := Rezult XOR Ord(Buffer[I]);
    end;

    if Ord(CRC[1]) in [$30..$39] then
      Z1 := (Ord(CRC[1]) - $30) shl 4
    else
      Z1 := (Ord(CRC[1]) - $37) shl 4;

    if Ord(CRC[2]) in [$30..$39] then
      Z2 := (Ord(CRC[2]) - $30)
    else
      Z2 := (Ord(CRC[2]) - $37);

    Rezult := Rezult XOR Z1;
    Rezult := Rezult XOR Z2;

    KontrolaCRC_OK := (Rezult = 0);
  end;

  procedure RazpoznajData;
  var
    Dat1,Dat2,Sled : string;
    dolg,I : byte;

    procedure PrikaziPodatke;
    var
      DOd,DDo : TDateTime;
      UraOd,UraDo     : TDateTime;
      D,M,Y, HH,MM    : Word;
    begin
      if Dat1<>'' then begin
        D := StrToInt(System.Copy(Dat1,7,2));
        M := StrToInt(System.Copy(Dat1,5,2));
        Y := StrToInt(System.Copy(Dat1,1,4));
        HH := StrToInt(System.Copy(Dat1,9,2));
        MM := StrToInt(System.Copy(Dat1,11,2));

        DOd := EncodeDate(Y,M,D);
        UraOd   := EncodeTime(HH,MM,0,0);

        D := StrToInt(System.Copy(Dat2,7,2));
        M := StrToInt(System.Copy(Dat2,5,2));
        Y := StrToInt(System.Copy(Dat2,1,4));
        HH := StrToInt(System.Copy(Dat2,9,2));
        MM := StrToInt(System.Copy(Dat2,11,2));

        DDo := EncodeDate(Y,M,D);
        UraDo   := EncodeTime(HH,MM,0,0);

        DatumOd := DOd+UraOd;
        DatumDo := DDo+UraDo;
      end
      else begin
        DatumOd := 0;
        DatumDo := 0;
      end;
(*
      ShowMessage('Podatki o gostu'+#13#13+'Ime : '+Ime1+#13+'      '+Ime2+#13+
                  'Soba : '+Room+#13+
                  'Prihod : '+FormatDateTime('dd.mm.yyyy hh:nn',DatumOd+UraOd)+#13+
                  'Odhod : '+FormatDateTime('dd.mm.yyyy hh:nn',DatumDo+UraDo)+#13+
                  'Kartica: '+Sled);
*)
    end;

  begin
    Room := '';
    Ime1 := '';
    Ime2 := '';
    Dat1 := '';
    Dat2 := '';
    Sled := '';
    DatumOd := 0;
    DatumDo := 0;

    dolg := Length(data);
    I    := 1;

    while I<dolg do begin
      if data[I]=RS then
        Inc(I);

      case data[I] of
        'R' : begin
                Inc(I);
                while (I<dolg) AND (data[I]<>RS) do begin
                  Room := Room + data[I];
                  Inc(I);
                end;
              end;
        'N' : begin
                Inc(I);
                while (I<dolg) AND (data[I]<>RS) do begin
                  Ime1 := Ime1 + data[I];
                  Inc(I);
                end;
              end;
        'F' : begin
                Inc(I);
                while (I<dolg) AND (data[I]<>RS) do begin
                  Ime2 := Ime2 + data[I];
                  Inc(I);
                end;
              end;
        'D' : begin
                Inc(I);
                while (I<dolg) AND (data[I]<>RS) do begin
                  Dat1 := Dat1 + data[I];
                  Inc(I);
                end;
              end;
        'O' : begin
                Inc(I);
                while (I<dolg) AND (data[I]<>RS) do begin
                  Dat2 := Dat2 + data[I];
                  Inc(I);
                end;
              end;
        '1' : begin
                Inc(I);
                while (I<dolg) AND (data[I]<>RS) do begin
                  Sled := Sled + data[I];
                  Inc(I);
                end;
              end;
        '2' : begin
                Inc(I);
                while (I<dolg) AND (data[I]<>RS) do begin
                  Sled := Sled + data[I];
                  Inc(I);
                end;
              end;
        else  begin
                while (I<dolg) AND (data[I]<>RS) do
                  Inc(I);
              end;
      end;
    end;

    PrikaziPodatke;
  end;

begin
  Result := -2;

  Poskus := 1;

  OK := false;

  repeat
    if not CitajZnak_COM(40,znak) then
      {ShowMessage('TO'); //}Exit;
    if Znak<>STX then begin
      Result := -3;
      Exit;
    end;

    DD[0] := #2;
    if not CitajZnak_COM(10,znak) then Exit;
    DD[1] := znak;
    if not CitajZnak_COM(10,znak) then Exit;
    DD[2] := znak;

    SS[0] := #2;
    if not CitajZnak_COM(10,znak) then Exit;
    SS[1] := znak;
    if not CitajZnak_COM(10,znak) then Exit;
    SS[2] := znak;

    if not CitajZnak_COM(10,znak) then Exit;
    koda := znak;

    K:=7;  data := '';
    repeat
      if not CitajZnak_COM(10,znak) then Exit;
      Inc(K);
      data := data + znak;
    until (znak=ETX) OR (K>MML);

    if (K>MML) then begin
      Result := -3;
      Exit;
    end;

    CRC[0] := #2;
    if not CitajZnak_COM(10,znak) then Exit;
    CRC[1] := znak;
    if not CitajZnak_COM(10,znak) then Exit;
    CRC[2] := znak;

    if KontrolaCRC_OK(DD+SS+koda+data{ETX}) then begin
      Vpisi_COM(ACK);
      KontrolaKode;
      if Result<>0 then Exit;
      if BackData then
        RazpoznajData;

      OK := true
    end

    else begin
      Vpisi_COM(NCK);
      Inc(poskus);
      if poskus>MaxPoskus then begin
        Exit;
        {SplosnaNapaka('Napaka komunikacije - (CRC)');}
        OK := true;
      end;
    end;

  until OK;
end;

{*************************************************************}

function ObdelajGostaPMS_VCS(Komanda : byte; Priseli : boolean;
                             Soba,NewSoba : word;
                             Prij : LongInt; ImeGosta : string;
                             DatumOd,DatumDo : TDateTime;
                             StCard : LongInt):Integer;

var CommCode : string[1];



  function VpisiPodatke:Integer;
  var
    Data     : string;
    CRC      : string[2];
    OK       : boolean;
    poskus   : byte;
    znak     : char;

    procedure PostaviData;
    var
      Ime,Priimek : string;
      NazivOK : boolean;
      I : Integer;
      UraOd,UraDo     : TDateTime;
      Hour, Min, Sec, MSec: Word;
    begin
      if ImeGosta<>''then begin
        NazivOK := True;
        I := Pos(' ',ImeGosta);
        if I=0 then { ni imena }
          begin
            Priimek := Trim(System.Copy(ImeGosta,1,15));
            Ime := IntToStr(Prij);
          end
        else
          begin
            if I>15 then { predolg priimek }
              Priimek := Trim(System.Copy(ImeGosta,1,15))
            else
              Priimek := Trim(System.Copy(ImeGosta,1,I-1));
            Ime := Trim(System.Copy(ImeGosta,I+1,9))+ ' ' + System.Copy(IntToStr(Prij),1,5)
          end;
      end
      else begin
        NazivOK := False;
        Priimek := '';
        Ime     := '';
      end;

      UraDo := Frac(DatumDo);
      DecodeTime(UraDo, Hour, Min, Sec, MSec);
      if Hour<13 then
        UraDo := EncodeTime(13,0,0,0);

      Data := '';

      case CommCode[1] of
        'I','G','A' : begin      { Check-in }
                Data := RS + 'R' + IntToZeroStr(Soba,3) +
                        RS + 'T' + 'GOST' +
                        RS + 'N' + Priimek +
                        RS + 'F' + Ime +
                        RS + 'D' + FormatDateTime('yyyymmdd',DatumOd) + {'1200' +}
                                   FormatDateTime('hhnn',Now{UraOd}) +
                        RS + 'O' + FormatDateTime('yyyymmdd',DatumDo) + {'1300' +}
                                   FormatDateTime('hhnn',UraDo) +
                        RS + 'U' + 'GOST';
                if StCard>0 then
                  Data := Data + RS + '2' + ZakodirajKartico(0,StCard);

                Data := Data + RS + 'A' + '1111111111';
              end;
        'H','D','F' : begin              { Add Guest; Replace Card, User ID }
                Data := RS + 'R' + IntToZeroStr(Soba,3) +
                        RS + 'T' + 'GOST' +
                        RS + 'N' + Priimek +
                        RS + 'F' + Ime +
                        RS + 'U' + 'GOST';
                if StCard>0 then
                  Data := Data + RS + '2' + ZakodirajKartico(0,StCard);
                Data := Data + RS + 'A' + '1111111111';
              end;
        'C' : begin              { Change Guest Status }
                Data := RS + 'R' + IntToZeroStr(Soba,3) +
                        RS + 'T' + 'GOST' +
                        RS + 'N' + Priimek +
                        RS + 'F' + Ime +

                        RS + 'R' + IntToZeroStr(NewSoba,3) +
                        RS + 'T' + 'GOST' +
                        RS + 'D' + FormatDateTime('yyyymmdd',DatumOd) +
                                   FormatDateTime('nnss',Now) +
                        RS + 'O' + FormatDateTime('yyyymmdd',DatumDo) +
                                   FormatDateTime('hhnn',UraDo);
                if StCard>0 then
                  Data := Data + RS + '2' + ZakodirajKartico(0,StCard);
                Data := Data + RS + 'A' + '1111111111';
              end;
        'B' : begin              { Check-out }
                Data := RS + 'R' + IntToZeroStr(NewSoba,3) +
                        RS + 'T' + 'GOST';

                if NazivOK then
                  Data := Data + RS + 'N' + Priimek +
                                 RS + 'F' + Ime;
              end;
        'E' : begin              { Verify Card }
                Data := '';
              end;
      end;
    end; { PostaviData }

    procedure PostaviCRC(Buffer : string);
    var
      I,Len : word;
      Rezult: byte;
      Z1,Z2 : byte;
    begin
      Len := Length(Buffer);
      Rezult := 0;

      for I:=1 to Len do begin
        Rezult := Rezult XOR Ord(Buffer[I]);
      end;

      if (Rezult shr 4) < 10 then
        Z1 := (Rezult shr 4) + $30
      else
        Z1 := (Rezult shr 4) + $37;

      if (Rezult and $0F) < 10 then
        Z2 := (Rezult and $0F) + $30
      else
        Z2 := (Rezult and $0F) + $37;

      CRC[0] := #2;
      CRC[1] := Chr(Z1);
      CRC[2] := Chr(Z2);
    end;

    procedure KontrolaPoskusa;
    begin
      Inc(poskus);
      if poskus>MaxPoskus then begin
        Result := -2; {SplosnaNapaka('Napaka komunikacije');}
        OK := true;
      end;
    end;

  begin  { VpisiPodatke }
    Result := 0;
    PostaviData;
    PostaviCRC(DD+SS+CommCode+Data+ETX);

    Poskus := 1;

    OK := False;

    repeat
      if not Vpisi_COM(STX+DD+SS+CommCode+Data+ETX+CRC) then
        begin
          Result := -2;
          Exit;
        end;

      if not CitajZnak_COM(40,Znak) then
        begin
          Result := -2;
          Exit;
        end;

      case znak of
        ACK : begin
                Exit;
             (*   CitajRezultat(Uspeh);
                       if Uspeh then
                  OK := True
                else
                  KontrolaPoskusa; *)
              end;
        NCK : begin
                KontrolaPoskusa;
              end;
      end;
    until OK;
  end;

{  0: OK
  -1: napaka komande
  -2: napaka pri inicializaciji RS
}
begin
  if not FInicializirano then begin
    if not Init_RS_OK then
      begin
        Result := -2;
        Exit;
      end;
    FInicializirano := True;
  end;

  case Komanda of
    1 : if Priseli then
          CommCode := 'H'       { Add Guest }
        else
          CommCode := 'I';      { Check-out old - Check-in New }
    2 : CommCode := 'G';        { Check-in New }
    3 : CommCode := 'C';        { Change Guest Status }
    4 : CommCode := 'B';        { Check-out }
    5 : CommCode := 'F';        { Replace User ID }
    6 : CommCode := 'E';        { Verify Card }

    else begin
           Result := -1; {SplosnaNapaka('Napaka komande');}
           Exit;
         end;
  end;

  if TestLinkOK then
    Result := VpisiPodatke
  else
    Result := -2; { napaka RS }
end;

end.
