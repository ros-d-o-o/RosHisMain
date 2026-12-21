unit FormIceVcl;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, IdBaseComponent, IdComponent,IdGlobal,
  IdTCPConnection, IdTCPClient, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Buttons, ICE5500Ecr,
  Vcl.StdCtrls, System.StrUtils;



type
  TFrmIceVcl = class(TForm)
    naslov: TPanel;
    delo: TLabel;
    prekin: TLabel;
    Image1: TImage;
    btn_koncaj: TSpeedButton;
    lNaslov: TLabel;
    p: TProgressBar;
    Timer1: TTimer;
    acktimer: TTimer;
    AllTimer: TTimer;
    HoldTimer: TTimer;
    CasTimer: TTimer;
    tcp1: TIdTCPClient;
    procedure acktimerTimer(Sender: TObject);
    procedure AllTimerTimer(Sender: TObject);
    procedure btn_koncajClick(Sender: TObject);
    procedure CasTimerTimer(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure Timer1Timer(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    pPlacilo:TEcrPlacilo;
//    k_slipid, k_kartica, k_status: string;
    preklicano: boolean;
    tipposa: string;
//    znesekOrg:Currency;
//    znesekPOS: Currency;
    storno_placilo: boolean;
    POS_ID: string;
    status: string;
//    kartica: string;
//    slipid: string;
//    Slip_text: String;
    koncano: boolean;
    tiskanje: boolean;
    def_valuta: integer;
    // s: TString;
    z_pravilno_poslano: boolean;
    z_stkartice: boolean;
    z_cakanje: boolean;
    z_avtorizacija_poteka: boolean;
    z_avtorizacija: boolean;
    z_prekinitev: boolean;
    z_ok: boolean;
    z_nok: boolean;
    z_hold: boolean;
    z_com_odprt: boolean;
    t_zacni_transakcijo: integer;
    c_ack: integer;
    c_stx: integer;
    c_etx: integer;
    c_fs: integer;
    c_nack: integer;
    st_poskusov: integer;
    DEBUG: boolean;
    BANKA: string;     // banka parameter za ICE in razlišne banke , podprte: ABANKA,SKB
    BLAGAJNIK: boolean;
    DOKONCNOKONCANO: boolean;
    ACKTIMEOUT: integer;
    HOLDTIMEOUT: integer;
    ALLTIMEOUT: integer;
    FlastString: string;
    FiniDat: string;
    TIP_COM: integer;
    IPADDR: String;
    PORT: integer;

    function getstatus: string;
    function getkonec: boolean;
    function getkartica: string;
    function get_slipid: string;
    function getok: boolean;
//    function getlrc(data: string): Char;


    function nastavicom:Boolean;
    function getZnesekPos(Str: string): Currency;

    function IsStrANumber(const S: string): boolean;
    function parsestring(Str: string): string;
    function getimekartice(Str: string): string;
    function getsqn(data: string): string;
    function getID(Str: string): integer;
    function getTRID(Str: string): string;
    function getavtorizacija(Str: PChar): boolean;
//    function Replace(var Str: string; const OldS, NewS: string; const CaseSensitive: boolean): string;

    function UniEcr(var TempPlacilo:TEcrPlacilo): boolean;
  end;

var
  FrmIceVcl: TFrmIceVcl;
  cas: integer;
  // plac: tFrmIceVcl;
  blagajna_DEBUG: string;
  datoteka: TextFile;

implementation

{$R *.dfm}



procedure TFrmIceVcl.acktimerTimer(Sender: TObject);
begin
  if (z_hold = false) and (koncano = false) then
  begin
    koncano := True;
    pPlacilo.Status:='PREKINJENO (ÈASOVNA OMEJITEV, POS NI ODGOVORIL)!!!';
    status := 'PREKINJENO (ÈASOVNA OMEJITEV, POS NI ODGOVORIL)!!!';
    alltimer.Enabled := false;
    holdtimer.Enabled := false;
    acktimer.Enabled := false;
  end;
end;

procedure TFrmIceVcl.AllTimerTimer(Sender: TObject);
begin
  if not koncano then
  begin
    koncano := True;
    pPlacilo.Status:='PREKINJENO (ÈASOVNA OMEJITEV)!!!';
    status := 'PREKINJENO (ÈASOVNA OMEJITEV)!!!';
    alltimer.Enabled := false;
    holdtimer.Enabled := false;
    acktimer.Enabled := false;
    DOKONCNOKONCANO := True;
  end;
end;

procedure TFrmIceVcl.btn_koncajClick(Sender: TObject);
var
  Str, kstr: String;
var
  lrc: Char;
begin
  delo.Caption := 'UPORABNIŠKA PREKINITEV PLAÈILA!';

  try

    IF tcp1.Connected then begin
     try
       kstr := '23000000' + chr(c_fs);
       kstr := kstr + chr(c_etx);
       lrc := getlrc(PChar(kstr));
       Str := chr(c_stx) + kstr + lrc;
//       tcp1.Socket.Write(str);
//       tcp1.Socket.Write(str);
       tcp1.IOHandler.write(str,IndyTextEncoding_8Bit);
       tcp1.IOHandler.write(str,IndyTextEncoding_8Bit);
       Sleep(1000);
       if tcp1.IOHandler.InputBufferIsEmpty then Begin
         if not tcp1.IOHandler.CheckForDataOnSource(250) then
            exit;
       End;
       Str := tcp1.IOHandler.InputBufferAsString;
       tcp1.IOHandler.WriteLn(chr(c_ack),IndyTextEncoding_8Bit);
(*       tcp1.Socket.CheckForDataOnSource(0);
       if not tcp1.Socket.InputBufferIsEmpty then
       begin
          Str := tcp1.Socket.InputBufferAsString;
          tcp1.Socket.WriteLn(chr(c_ack));
       end;
*)
     except
     end;
    end;
    try
      holdtimer.Enabled := false;
      alltimer.Enabled := false;
    except
    end;
  finally
    z_prekinitev := True;
    z_hold := false;
    koncano := True;
    DOKONCNOKONCANO := True;
    FrmIceVcl.close;
  end;

end;

procedure TFrmIceVcl.CasTimerTimer(Sender: TObject);
var
  vmc: integer;
begin

  p.Position := ALLTIMEOUT div 1000;

  cas := cas + 1;
  vmc := (ALLTIMEOUT div 1000) - cas;
  p.Position := vmc;
  prekin.Caption := 'ÈAS DO PREKINITVE TRANSAKCIJE:' + IntToStr(vmc) + ' s';

  // 9.7.2014 - pri niÈli prekinem vse !!!!
  if vmc <= 0 then
  begin

    delo.Caption := 'PREKINITEV PLAÈILA - ÈASOVNA OMEJITEV JE POTEKLA!';

    try
      try
        holdtimer.Enabled := false;
        alltimer.Enabled := false;
      except
      end;
    finally
      z_prekinitev := True;
      z_hold := false;
      koncano := True;
      DOKONCNOKONCANO := True;
    end;

  end;

  // p.Refresh;
end;

procedure TFrmIceVcl.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  try
    tcp1.Disconnect;
    alltimer.Enabled := false;
    holdtimer.Enabled := false;
    acktimer.Enabled := false;
  except
  end;
end;

// copy paste

function tFrmIceVcl.UniEcr(var TempPlacilo:TEcrPlacilo): boolean;
var
  Str: string;
begin
// result:=False;
  FrmIceVcl.show;
  storno_placilo:=false;
  if (TempPlacilo.TransType='01') or (TempPlacilo.TransType='02') or (TempPlacilo.TransType='04') or (TempPlacilo.TransType='05') then begin
    lNaslov.Caption := 'POS PLAÈILO...';
    delo.Caption := 'VSTAVI/POTEGNI KARTICO!';
    prekin.Caption := 'ÈAS DO PREKINITVE TRANSAKCIJE:' + IntToStr(ALLTIMEOUT) + ' s';
  end;

  if (TempPlacilo.TransType='10') or (TempPlacilo.TransType='12') then begin
    storno_placilo:=True;
    lNaslov.Caption := 'POS STORNO...';
    delo.Caption := 'VSTAVI/POTEGNI KARTICO!';
    prekin.Caption := 'ÈAS DO PREKINITVE TRANSAKCIJE:' + IntToStr(ALLTIMEOUT) + ' s';
  end;
  cas := 0;
  p.Position:=100;
  castimer.Enabled := True;
  if not nastavicom then Begin // ip naslov etc
//     TempPlacilo.OdgFault:='CONNECT ERROR '+FrmIceVcl.pPlacilo.pIpadress+' PORT: '+FrmIceVcl.pPlacilo.pPort.ToString;
     TempPlacilo.OdgFault:='CONNECT ERROR '+TempPlacilo.pIpadress+' PORT: '+TempPlacilo.pPort.ToString;
     exit;
  End;


  z_pravilno_poslano := false;
  z_stkartice := false;
  z_cakanje := false;
  z_avtorizacija_poteka := false;
  z_avtorizacija := false;
  z_prekinitev := false;
  z_ok := false;
  z_nok := false;
  z_hold := false;
  z_com_odprt := false;
  t_zacni_transakcijo := 0;
  koncano := false;
  TempPlacilo.NazivKartice:= '';

//  PPplaciloUni(znesekv, valutav, blagajnav,stracuna,referenca,TransType);

  acktimer.Interval := 40000;
  str:=PayTenErc(TempPlacilo); // napolnimo request

  try
    if DEBUG then
    begin
      writeLN(datoteka, 'Transaction Type'+TempPlacilo.TransType+': ' + Str);
      writeLN(datoteka, 'Znesek: ' + TempPlacilo.znesek.ToString);
      writeLN(datoteka, 'Valuta: ' + TempPlacilo.ValutaId);
      writeLN(datoteka, 'Blagajna: ' + TempPlacilo.TerminalId);
    end;
  except
  end;
  if tcp1.Connected then begin
    try
      btn_koncaj.Enabled:=True;
      tcp1.IOHandler.write(str,IndyTextEncoding_8Bit);
      tcp1.IOHandler.write(str,IndyTextEncoding_8Bit);
//      tcp1.Socket.Write(str);
//      tcp1.Socket.Write(str);
      FlastString := Str;
      alltimer.Enabled := True;
    except
       delo.Caption:='Napaka pri povezavi !';
       self.Close;
       exit;
    end;
  end;


  Timer1.Enabled := True;
  //

  // while not getkonec and not preklicano and do
  try
//  while not DOKONCNOKONCANO do // 25.12.2023 dal ven in zamenjal/poenotil s spodnjim (storno)
  while not getkonec do
    begin
    application.ProcessMessages;
    sleep(100);
    end;
  except

  end;

  Timer1.Enabled := false;
  result := getok;
  TempPlacilo.Status:=getstatus;
//  k_status := getstatus; // TRANSAKCIJA ODOBRENA, 'NEUSPEŠNA TRANSAKCIJA'
//  k_slipid := get_slipid; //št.potrdila
//  k_kartica := getkartica;   // mastercard
  castimer.Enabled := false;

  sleep(1000);

end;

function tFrmIceVcl.IsStrANumber(const S: string): boolean;
var
  p: PChar;

begin
  try
    p := PChar(S);
    result := false;
    while p^ <> #0 do
    begin
      if not(p^ in ['0' .. '9']) then
	      Exit;
      Inc(p);
    end;
    result := True;
  except
    result := false;
    if DEBUG then
    begin
      try
	      writeLN(datoteka, 'NAPAKA v IsStrANumber :' + S);
      except
      end;
    end;
  end;
end;


function tFrmIceVcl.getID(Str: string): integer;
var
  kstr: string;

begin
  try
    if length(Str) >= 13 then
    begin
    if storno_placilo then
      kstr := Str[12] + Str[13]
          else
      kstr := Str[13] + Str[14];
          if IsStrANumber(kstr) = True then
      result := StrToInt(kstr)
          else
      result := 100;
    end
    else
      result := 100;
  except
    result := 100;
    if DEBUG then
    begin
      try
	      writeLN(datoteka, 'NAPAKA v GETID :' + Str);
      except
      end;
    end;
  end;
end;

function tFrmIceVcl.getTRID(Str: string): string;
var
  kstr: string;

begin
  kstr := Str[15] + Str[16] + Str[17] + Str[18] + Str[19] + Str[20];
  try
    result := kstr;
  except
    if DEBUG then
    begin
      try
	      writeLN(datoteka, 'NAPAKA v getTRID :' + Str);
      except
      end;
    end;
  end;
end;

function tFrmIceVcl.getavtorizacija(Str: PChar): boolean;
var
  i, j, zacetek, konec: integer;
  naselz, naselk: boolean;

begin
  try
    naselz := false;
    naselk := false;
    i := 0;
    j := 0;
    while i < 15 do
    begin
      if Str[j] = chr(c_fs) then
    	i := i + 1;
      if (i = 10) and not naselz then
      begin
	     zacetek := j + 1;
       naselz := True;
      end;
      if (i = 11) and not naselk then
      begin
     	 konec := j;
       naselk := True;
      end;
      j := j + 1;
    end;

    if zacetek = konec then
      result := false
    else
      result := True;
  except
    result := false;
    if DEBUG then
    begin
      try
     	writeLN(datoteka, 'NAPAKA V getavtorizacija ' + Str);
      except
      end;
    end;
  end;
end;


function tFrmIceVcl.parsestring(Str: string): string;
var
  ID: integer;
  ResponseData: TEcrPosResponse;
  S: string;
  StxPos, EtxPos: Integer;
  PartIdx: Integer;      // Index for the 'Parts' array (0-based for Parts)
  Parts: TArray<string>;
begin

(*
00 : Error in the format of the
request message
01 : Transaction accepted
without authorization code
02 : Transaction accepted
with authorization
04 : Transaction refused
05:  Terminal ID
06 : Communicaation error
07:  Sleep mode
08:  Personal/Vehicle card data
09:  Mifare card approached to
reader
*)

  ID := getID(Str);
  POS_ID := IntToStr(ID);
  if length(Str) >= 13 then Begin//29.07.2025 tukaj gledamo rezultat èe je poln odgovor
    pPlacilo.Slip:=Str;
    ParseEcrPosResponse(pPlacilo,pPlacilo.slip, ResponseData);
//    pPlacilo.Slip_id:=getsqn(Str);
    pPlacilo.Slip_id:=ResponseData.TransactionNumber;
    if not IsNumeric(pPlacilo.Slip_id) then
      pPlacilo.Slip_id:='000000';
    result:=ResponseData.DisplayMessage;
    if (Pos('25000000', Str) > 0)  then Begin
      if result<>'' then
       delo.Caption:=result
      else Begin
        S:=str;
        if S.StartsWith(NAK) then
          Delete(S, 1, Length(NAK));

        StxPos := Pos(STX, S);
        EtxPos := Pos(ETX, S);
        if (StxPos = 0) or (EtxPos = 0) or (EtxPos < StxPos) then
          Exit; // Invalid framing
        S := Copy(S, StxPos + Length(STX), EtxPos - (StxPos + Length(STX)) );
        Parts := SplitString(S, FS);
        if Length(Parts) = 0 then
          Exit; // No data
        delo.Caption:=Parts[0].Replace('25000000','');
        exit;
      End;
    End;
    if (ResponseData.TransactionFlag='01') or (ResponseData.TransactionFlag='02')  then Begin// ok uspešno
//      result := 'TRANSACTION OK';   // Slip_id='000000' moral bi še AUTHORIZATION preverit ?e ni klical "ParseEcrPosResponse(pPlacilo,pPlacilo.slip, ResponseData);"
      pPlacilo.OdgOK:=Result;
      pPlacilo.NazivKartice:=getimekartice(Str);
      pPlacilo.ZnesekPos:=getZnesekPos(str);
      if (pPlacilo.TransType<>'05') and (pPlacilo.TransType<>'10') then
        pPlacilo.Napitnina:=pPlacilo.ZnesekPos-pPlacilo.Znesek;
      if (pPlacilo.Slip_id='000000') or (ResponseData.AuthorizationCode='000000') or (ResponseData.AuthorizationCode='')
         or str.Contains('Nedovoljno sre') or str.Contains('Pogresan pin') or str.Contains('Nepoznata') or (ResponseData.TransactionFlag='04')
      then begin
        result := 'Error '+ResponseData.TransactionFlag;
        pPlacilo.Znesek:=0;
        pPlacilo.ZnesekPos:=0;
        z_ok := False;
      end
      else
        z_ok := True;
        z_hold := false;
        holdtimer.Enabled := false;
        koncano := True;
    end
    else
     Begin
       if (ResponseData.TransactionFlag='04') or (ResponseData.TransactionFlag='00') or (ResponseData.TransactionFlag='06') then Begin// napaka
            pPlacilo.OdgFault:='Error '+ResponseData.TransactionFlag;
            z_nok := True;
            z_prekinitev := True;
            z_hold := false;
            holdtimer.Enabled := false;
            alltimer.Enabled := false;
            koncano := True;
       end
       else
        Begin
         If ((Pos('22000000', Str) > 0) or (Pos('26000000', Str) > 0)) then Begin
            pPlacilo.OdgFault:='Error '+ResponseData.TransactionFlag;
            z_nok := True;
            z_prekinitev := True;
            z_hold := false;
            holdtimer.Enabled := false;
            alltimer.Enabled := false;
            koncano := True;
         end;
        End;
    End;
  End;

  if DEBUG then
  begin
    try
      writeLN(datoteka, 'ZACETEK PARSANJA');
      writeLN(datoteka, 'ID: ' + POS_ID);
      writeLN(datoteka, 'IDTransactionFlag: ' + ResponseData.TransactionFlag);
      writeLN(datoteka, 'ODGOVOR: ' + Str);
    except
    end;
  end;

end;

//function tFrmIceVcl.parsestring(Str: string): string;
//var
//  ID: integer;
//var  ResponseData: TEcrPosResponse;
//begin
//
//  ID := getID(Str);
//  POS_ID := IntToStr(ID);
//
//  if DEBUG then
//  begin
//    try
//      writeLN(datoteka, 'ZAÈETEK PARSANJA');
//      writeLN(datoteka, 'ID: ' + POS_ID);
//      writeLN(datoteka, 'ODGOVOR: ' + Str);
//    except
//    end;
//  end;
//
//  if (Pos('VNESI ST. KARTICE', Str) > 0) and not z_stkartice then
//  begin
//    if storno_placilo then
//    begin
//      if tipposa = 'ICE5500' then
//	      result := 'VNESI ŠT. RAÈUNA!'
//      else
//	      result := 'IZVAJAM STORNO!';
//    end
//    else
//      result := 'VSTAVI/POTEGNI KARTICO!';
//    z_stkartice := True;
//    z_hold := True;
//  end;
//
//  if ((Pos('CAKAM PIN', Str) > 0) or (Pos('20000000', Str) > 0)) and not z_cakanje then
//  begin
//    if Str.Contains('PIN') then
//      result := 'VNESITE PIN...'
//    else
//      result := 'PRIBLIŽAJTE/VSTAVITE KRED.KARTICO';
//    z_cakanje := True;
//
//  end;
//
//  if (Pos('PROSIM POCAKAJ', Str) > 0) { and not z_cakanje } then
//  begin
//    result := 'PROSIM POÈAKAJ...' + #13 + 'POTEKA OBDELAVA.';
//    z_cakanje := True;
//  end;
//  if (Pos('AVTORIZACIJA POTEKA', Str) > 0) and not z_avtorizacija_poteka then
//  begin
//    result := 'AVTORIZACIJA POTEKA...';
//    z_avtorizacija_poteka := True;
//  end;
//  if ((Pos('PREKINITEV PLACILA', Str) > 0) or (Pos('PREKINJENO UPORABNIK', Str) > 0) or (Pos('PREKINJENO', Str) > 0)
//  or (Pos('PREKINIL UPORABNIK', Str) > 0) or (Pos('22000000', Str) > 0)) and not z_prekinitev
//  then
//  begin
//    result := 'PREKINITEV PLAÈILA.';
//    pPlacilo.OdgFault:=Result;
//    z_prekinitev := True;
//    z_hold := false;
//    holdtimer.Enabled := false;
//    alltimer.Enabled := false;
//    koncano := True;
//  end;
//
//  if ((Pos('ST. RACUNA NE OBSTAJA', Str) > 0)) and not z_prekinitev then
//  begin
//    result := 'PREKINITEV STORNO PLAÈILA.' + #13 + 'ŠT. RAÈUNA NE OBSTAJA!';
//    pPlacilo.OdgFault:=Result;
//    z_prekinitev := True;
//    z_hold := false;
//    holdtimer.Enabled := false;
//    alltimer.Enabled := false;
//    koncano := True;
//  end;
//
//  if (ID = 0) then
//  begin
//    result := 'NAPAKA V SPOROÈILU.';
//    pPlacilo.OdgFault:=Result;
//    z_nok := True;
//    z_hold := false;
//    holdtimer.Enabled := false;
//    koncano := True;
//  end;
//  if (ID = 1) then
//  begin
//    result := 'TRANSAKCIJA KONÈANA BREZ AVTORIZACIJE.';
//    pPlacilo.OdgOK:=Result;
//    pPlacilo.NazivKartice:=getimekartice(Str);
//    pPlacilo.ZnesekPos:=getZnesekPos(str);
//    if (pPlacilo.TransType<>'05') and (pPlacilo.TransType<>'10') then
//      pPlacilo.Napitnina:=pPlacilo.ZnesekPos-pPlacilo.Znesek;
//    pPlacilo.Slip_id:=getsqn(Str);
//    pPlacilo.Slip:=Str;
//    z_ok := True;
//    z_hold := false;
//    holdtimer.Enabled := false;
//    koncano := True;
//  end;
//  if (ID = 2) then
//  begin
//    result := 'TRANSAKCIJA KONÈANA Z AVTORIZACIJO.';
//    pPlacilo.OdgOK:=Result;
//    pPlacilo.NazivKartice:=getimekartice(Str);
//    pPlacilo.ZnesekPos:=getZnesekPos(str);
//    if (pPlacilo.TransType<>'05') and (pPlacilo.TransType<>'10') then
//      pPlacilo.Napitnina:=pPlacilo.ZnesekPos-pPlacilo.Znesek;
//    pPlacilo.Slip_id:=getsqn(Str);
//    pPlacilo.Slip:=Str;
//
//    z_ok := True;
//    z_hold := false;
//    holdtimer.Enabled := false;
//    koncano := True;
//  end;
//  if (ID = 3) then
//  begin
//    result := 'POTREBNA JE GLASOVNA KODA.';
//    pPlacilo.NazivKartice:=getimekartice(Str);
//    koncano := True;
//  end;
//  if (ID = 4) then
//  begin
//    result := 'TRANSAKCIJA ZAVRNJENA.';
//    pPlacilo.OdgFault:=Result;
//    pPlacilo.NazivKartice:=getimekartice(Str);
//    pPlacilo.ZnesekPos:=0;
//    pPlacilo.Slip_id:=getsqn(Str);
//    pPlacilo.Slip:=Str;
//
//    z_nok := True;
//    z_hold := false;
//    holdtimer.Enabled := false;
//    koncano := True;
//  end;
//
//  if (ID = 4) OR (Pos('ZAVRNJENO', Str) > 0) then
//  begin
//    result := 'TRANSAKCIJA ZAVRNJENA.';
//    pPlacilo.OdgFault:=Result;
//    pPlacilo.NazivKartice:=getimekartice(Str);
//    pPlacilo.ZnesekPos:=0;
//    pPlacilo.Slip_id:=getsqn(Str);
//    pPlacilo.Slip:=Str;
//    z_nok := True;
//    z_hold := false;
//    holdtimer.Enabled := false;
//    koncano := True;
//  end;
//  if (ID = 5) or (id=50) then    // 14.10.2024 to ni pravilno
//  begin
//    result := 'TRANSAKCIJA KONÈANA refund 5';
//    pPlacilo.OdgOK:=Result;
//    pPlacilo.NazivKartice:=getimekartice(Str);
//    pPlacilo.ZnesekPos:=getZnesekPos(str);
//    if (pPlacilo.TransType<>'05') and (pPlacilo.TransType<>'10') then
//        pPlacilo.Napitnina:=pPlacilo.ZnesekPos-pPlacilo.Znesek;
//    pPlacilo.Slip_id:=getsqn(Str);
//    pPlacilo.Slip:=Str;
//    z_ok := True;
//    z_hold := false;
//    holdtimer.Enabled := false;
//    koncano := True;
//// TO JE BILO PREJ
////    result := 'POTREBEN JE ROÈNI VNOS ŠT.KARTICE NA POS-TERMINALU.';
//  end;
//  if (ID = 6) OR (Pos('AVTORIZACIJA ZAVRNJENA', Str) > 0) then
//  begin
//    result := 'AVTORIZACIJA ZAVRNJENA.';
//    pPlacilo.OdgFault:=Result;
//    pPlacilo.NazivKartice:=getimekartice(Str);
//    z_nok := True;
//    z_hold := false;
//    holdtimer.Enabled := false;
//    koncano := True;
//  end;
//  if (ID = 10) then // 06.07.2025 novo
//  begin
//    result := 'TRANSAKCIJA ODOBRENA.';   // Slip_id='000000' moral bi še AUTHORIZATION preverit èe ni klical "ParseEcrPosResponse(pPlacilo,pPlacilo.slip, ResponseData);"
//    pPlacilo.OdgOK:=Result;
//    pPlacilo.NazivKartice:=getimekartice(Str);
//    pPlacilo.ZnesekPos:=getZnesekPos(str);
//    if (pPlacilo.TransType<>'05') and (pPlacilo.TransType<>'10') then
//      pPlacilo.Napitnina:=pPlacilo.ZnesekPos-pPlacilo.Znesek;
//    pPlacilo.Slip_id:=getsqn(Str);
//    pPlacilo.Slip:=Str;
//    ParseEcrPosResponse(pPlacilo,pPlacilo.slip, ResponseData);
//    pPlacilo.authorization:=ResponseData.AuthorizationCode;
//    if (pPlacilo.Slip_id='000000') or (ResponseData.AuthorizationCode='000000') or (ResponseData.AuthorizationCode='')
//       or str.Contains('Nedovoljno') or str.Contains('Pogresan') or str.Contains('Nepoznata') or (ResponseData.TransactionFlag='04')
//    then begin
////    if (pPlacilo.Slip_id='000000') or (ResponseData.AuthorizationCode='000000') or (ResponseData.AuthorizationCode='') then begin
//      result := 'TRANSAKCIJA ZAVRNJENA.';
//      pPlacilo.Znesek:=0;
//      pPlacilo.ZnesekPos:=0;
//      z_ok := False;
//    end
//    else
//      z_ok := True;
//    z_hold := false;
//    holdtimer.Enabled := false;
//    koncano := True;
//  end;
//
//  if (ID = 20) then
//  begin
//    result := 'PREDAVTORIZACIJA ODOBRENA.';
//    pPlacilo.OdgOK:=Result;
//    pPlacilo.NazivKartice:=getimekartice(Str);
//    pPlacilo.ZnesekPos:=getZnesekPos(str);
//    if (pPlacilo.TransType<>'05') and (pPlacilo.TransType<>'10') then
//      pPlacilo.Napitnina:=pPlacilo.ZnesekPos-pPlacilo.Znesek;
//    pPlacilo.Slip_id:=getsqn(Str);
//    pPlacilo.Slip:=Str;
//    z_ok := True;
//    z_hold := false;
//    holdtimer.Enabled := false;
//    koncano := True;
//  end;
//
//  if (Pos('NAREDI PRENOS', Str) > 0) and not z_nok then
//  begin
//    result := 'IZVAJAM STORNO!';
//    z_nok := True;
//  end;
//
////  if ((Pos('NEUSPESNO', Str) > 0)  or (Pos('NEDOVOLJ', Str) > 0) or (Str=#6)) and not z_nok then 04.11.2024 #6 ne sme biti pri napitnini
//  if ((Pos('NEUSPESNO', Str) > 0)  or (Pos('NEDOVOLJ', Str) > 0)) and not z_nok then
//  begin
//    result := 'NEUSPEŠNA TRANSAKCIJA';
//    pPlacilo.OdgFault:=Result;
//    z_nok := True;
//    z_hold := false;
//    holdtimer.Enabled := false;
//    koncano := True;
//  end;
//
//  if ((Pos('NAPAKA V KOMUNIKACIJE', Str) > 0) or (Pos('KOMUNIKACIJSKA NAPAKA', Str) > 0)) and not z_nok then
//  begin
//    result := 'NAPAKA V KOMUNIKACIJI! (PREVERITE LINIJO)';
//    pPlacilo.OdgFault:=Result;
//    z_nok := True;
//    z_hold := false;
//    holdtimer.Enabled := false;
//    koncano := True;
//  end;
//
//  if ((Pos('WRONG ECR MESSAGE', Str) > 0) or (Pos('WRONG REQUEST MESSAGE', Str) > 0) or (Pos('NAPACEN VNOS', Str) > 0)) and not z_nok then
//  begin
//    result := 'NAPACNO SPOROCILO POS TERMINALU!!!' + #10#13 + FlastString + #10#13 + Str;
//    pPlacilo.OdgFault:=Result;
//    z_nok := True;
//    z_hold := false;
//    holdtimer.Enabled := false;
//    koncano := True;
//  end;
//
//end;

function tFrmIceVcl.getimekartice(Str: string): string;
var
  i, j, zacetek, konec: integer;
  naselz, naselk: boolean;
begin
  naselz := false;
  naselk := false;
  i := 0;    // 22.12.2023
//  j := 0;
  j := low(Str);
  while i < 15 do
  begin
    try
    if Str[j] = chr(c_fs) then
      i := i + 1;
    except // 22.12.2023
    end;
    if (i = 13) and not naselz then
    begin
      zacetek := j + 1;
      naselz := True;
    end;
    if (i = 14) and not naselk then
    begin
      konec := j;
      naselk := True;
    end;
    j := j + 1;
  end;
  result := Trim(Copy(Str, zacetek, konec - zacetek));
  if length(result) = 0 then
    result := 'NEZNANA';

end;

function tFrmIceVcl.getsqn(data: string): string;
var
  kstr: string;

begin
  try

    if storno_placilo then begin
      if TIP_COM >= 2 then
      	kstr := data[16] + data[17] + data[18] + data[19] + data[20] + data[21]
      else
        kstr := data[15] + data[16] + data[17] + data[18] + data[19] + data[20]
    end
    else
    begin
      if TIP_COM >= 2 then
	kstr := data[16] + data[17] + data[18] + data[19] + data[20] + data[21]
      else
	kstr := data[15] + data[16] + data[17] + data[18] + data[19] + data[20];

    end;

    result := kstr;
  except
    result := '';
    if DEBUG then
    begin
      try
	writeLN(datoteka, 'NAPAKA v getsqn :' + data);
      except
      end;
    end;
  end;
end;





Function tFrmIceVcl.nastavicom:Boolean;
begin
    TIP_COM:=3;
    tipposa:= 'ICE5500';
//    IPADDR := '192.168.115.91';
//    IPADDR := '192.168.115.66';
//    PORT := 1500;

    if pPlacilo.pIPadress<>'' then
       tcp1.Host:=  pPlacilo.pIPadress
    else
      tcp1.Host:=  IPADDR;
    if pPlacilo.pPort<>0 then
       tcp1.Port:=  pPlacilo.pPort
    else
      tcp1.Port:=  port;

    if tcp1.Connected then
      TCP1.Disconnect;
    try
    tcp1.Connect;
    result:=True;
    while not tcp1.Connected and not DOKONCNOKONCANO do
        application.ProcessMessages;
    except
       Timer1.Enabled:=False;
       result:=False;
       self.Close;
       exit;
    end;
    c_ack := 6;
    c_nack := 15;
    c_stx := 2;
    c_etx := 3;
    c_fs := 28;
    ACKTIMEOUT := 3000;
    HOLDTIMEOUT := 30000;
    ALLTIMEOUT := 120000;
//    tiskanje := True;
    st_poskusov := 3;
    p.Max := trunc(ALLTIMEOUT / 1000);
    ACKTIMEOUT := 10000;
    HOLDTIMEOUT := 30000;
    ALLTIMEOUT := 120000;
    acktimer.Interval := ACKTIMEOUT;
    holdtimer.Interval := HOLDTIMEOUT;
    alltimer.Interval := ALLTIMEOUT;

end;

function tFrmIceVcl.getstatus(): string;
begin
  result := '';
  result := status;
end;

function tFrmIceVcl.getkonec(): boolean;
begin
  result := false;
  result := koncano;
end;

function tFrmIceVcl.getkartica(): string;
begin
  result := '';
  result := pPlacilo.NazivKartice;
end;

function tFrmIceVcl.get_slipid(): string;
begin
  result := '';
  result := pPlacilo.Slip_id;
end;

function tFrmIceVcl.getok(): boolean;
begin
  result := false;

  if z_nok then
    result := false;
  if z_ok then
    result := True;
end;


//function tFrmIceVcl.getlrc(data: string): Char;
//var
//  i: integer;
//var
//  a: byte;
//var
//  t: byte;
//begin
//  t := 0;
//  result := chr(t);
//  try
//    for i := low(data) to high(data) do // 21.12.2023 prej for i:=0 to
//    begin
//      a := ord(data[i]);
//      t := t xor a;
//    end;
//    result := chr(t);
//  except
//  end;
//end;

function tFrmIceVcl.getZnesekPos(Str: string): Currency;
var
  pomznesekstr:string;
  pomznesek:Currency;
begin
  pomznesekstr := Trim(Copy(Str, 40, 12));  // roèna analiza kje je znesek Ali vsebuje napitnino ?
  if length(pomznesekstr) = 0 then
    result := 0
  else Begin
    TryStrToCurr(pomznesekstr,pomznesek);
    Result:=pomznesek/100;
  End;

// napitnina Copy(Str, 298, 12)
end;




procedure TFrmIceVcl.Timer1Timer(Sender: TObject);
var
  Str, t: String;
begin
    try
      Str:='';
      T:='';
// Ala Remy 05.10.2024 Begin
      if tcp1.IOHandler.InputBufferIsEmpty then Begin
         if not tcp1.IOHandler.CheckForDataOnSource(250) then
            exit;
      End;
// Ala Remy 05.10.2024 end
//      btn_koncaj.Enabled:=False;
      Str := tcp1.IOHandler.InputBufferAsString;
//      Str := tcp1.Socket.InputBufferAsString;
      tcp1.IOHandler.WriteLn(chr(c_ack),IndyTextEncoding_8Bit);
//      tcp1.Socket.WriteLn(chr(c_ack));
      t := parsestring(PChar(Str));
      status := t;
      if DEBUG then
      begin
        try
          writeLN(datoteka, t);
        except
        end;
      end;
      if koncano then
      begin
        DOKONCNOKONCANO := True;
      end;
    except
       tcp1.Disconnect;
    end;

(*    tudi deluje dal ven 05.10.2024
      tcp1.Socket.CheckForDataOnSource(250);
      if not tcp1.Socket.InputBufferIsEmpty then
      begin
          btn_koncaj.Enabled:=False;
          Str := tcp1.Socket.InputBufferAsString;
          tcp1.Socket.WriteLn(chr(c_ack));
          t := parsestring(PChar(Str));
          status := t;
          if DEBUG then
          begin
            try
              writeLN(datoteka, t);
            except
            end;
          end;
          if koncano then
          begin
            DOKONCNOKONCANO := True;
          end;
      end;
    except
       tcp1.Disconnect;
    end;


*)

  if length(getstatus) > 0 then
  begin
    delo.Caption := getstatus;
  end;
end;




end.
