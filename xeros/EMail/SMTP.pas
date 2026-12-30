{*
  !!!!
  - Za pošiljanje preko SSL morata biti v enaki mapi libeay32.dll in  ssleay32.dll
  - STMP ne zna shraniti maila med poslane
  !!!!
*}

unit SMTP;
interface

uses
  Forms, idattachment, IdMessageParts, IdAttachmentFile, IdAttachmentMemory,
  IdComponent, IdTCPConnection, IdTCPClient, IdExplicitTLSClientServerBase,
  IdMessageClient, IdSMTPBase, IdSMTP, IdBaseComponent, IdMessage, Classes,
  IdEMailAddress, IdText, SysUtils, StrUtils,
  IdIOHandler, IdIOHandlerSocket, IdIOHandlerStack, IdSSL, IdSSLOpenSSL, IdSASLLogin, IdUserPassProvider, IdSASL, IdSASLPlain,
  IdSASLOTP, IdSASLUserPass, System.NetEncoding, jpeg, StrFunc, Generics.Collections;

type TPriponkaObject = class
  private
    FNazivDatoteke: string;
    FPriponkaMemoryStream: TStream;
  public
    constructor Create(const pNazivDatoteke: String; const pPriponkaMemoryStream: TStream);
    destructor Destroy(); override;
  end;

var
  MailMessage: TIdMessage;
  Conn: TIdSMTP;
  sslc: TIdSSLIOHandlerSocketOpenSSL;
  IdSASLLogin1: TIdSASLLogin;
  IdSASLPlain: TIdSASLPlain;
  IdUserPassProv1: TIdUserPassProvider;
  PriponkeList: Tstringlist;
  PriponkeStreamList:  TObjectList<TPriponkaObject>;
  PrejemnikiList: Tstringlist;
  PrejemnikiBccList: Tstringlist;
  Prejemniki_text: string;
  ReplyToPrejemnikiList: Tstringlist;
  ReplyToPrejemniki_text: string;
  telo: Tstringlist;

function PocistiPrejemnike(): boolean;
function DodajPrejemnika(email: String; text: boolean): boolean;
function DodajReplyToPrejemnika(email: String; text: boolean): boolean;
function PocistiPriponke: Boolean;
function DodajPriponko(pot: String): boolean;
function DodajPriponkoStream(nazivDatoteke: string; datotekaStream: TStream): boolean;
function dodaj_vrstico_k_telesu(text: String): boolean;
//function posljimail(SMTP_host: String; SMTP_port: Integer; SMTP_user, SMTP_pass: String; AUTHm: Integer; MAIL_from, Subject: String; var Napaka: String): boolean;
function posljimail_inline(SMTP_host: String; SMTP_port: Integer; SMTP_user, SMTP_pass: String; AUTHm: Integer; MAIL_from, Subject: String; var Napaka: String): boolean;

function posljimail(SMTP_host: String; SMTP_port: Integer; SMTP_user, SMTP_pass: String; UseSSL: Boolean; SSLMethod: string; AUTHm: Integer; MAIL_from, MAIL_from_opis, Subject: String; Body: WideString; Charset: string; SendHiddenCopyToSender: boolean; SendHiddenCopyToEmail: string; var Napaka: String): boolean;
procedure Split(Delimiter: Char; Str: string; ListOfStrings: TStrings);

implementation

uses
  Globals;

constructor TPriponkaObject.Create(const pNazivDatoteke: String; const pPriponkaMemoryStream: TStream);
begin
  FNazivDatoteke := pNazivDatoteke;
  FPriponkaMemoryStream := pPriponkaMemoryStream;
end;

destructor TPriponkaObject.Destroy;
begin
  { Show a message whenever an object is destroyed. }
//  writeln('Object "' + FNazivDatoteke + '" was destroyed!');
  inherited;
end;

function DodajPrejemnika(email: String; text: boolean): boolean;
begin
  if email <> '' then
  begin
    if text then
    begin
      if Prejemniki_text = '' then
        Prejemniki_text := email
      else
        Prejemniki_text := Prejemniki_text + ';' + email;
    end
    else
    begin
      try
        if PrejemnikiList = nil then PrejemnikiList := Tstringlist.Create;
        PrejemnikiList.Add(email);
        result := True;
      except
        result := False;
      end;
    end;
  end;
end;

function DodajReplyToPrejemnika(email: String; text: boolean): boolean;
begin
  if email <> '' then
  begin
    if text then
    begin
      if ReplyToPrejemniki_text = '' then
        ReplyToPrejemniki_text := email
      else
        ReplyToPrejemniki_text := ReplyToPrejemniki_text + ';' + email;

    end
    else
    begin
      try
        if ReplyToPrejemnikiList = nil then ReplyToPrejemnikiList := Tstringlist.Create;
        ReplyToPrejemnikiList.Add(email);
        result := True;
      except
        result := False;
      end;
    end;
  end;
end;

function PocistiPrejemnike(): boolean;
begin
  try
    Prejemniki_text := '';
    if PrejemnikiList <> nil then FreeAndNil(PrejemnikiList);
    ReplyToPrejemniki_text := '';
    if ReplyToPrejemnikiList <> nil then FreeAndNil(ReplyToPrejemnikiList);
    result := True;
  except
    result := False;
  end;
end;

function DodajPriponko(pot: String): boolean;
begin
  try
    if PriponkeList = nil then
      PriponkeList := Tstringlist.Create;

    PriponkeList.Add(pot);
    result := True;
  except
    result := False;
  end;
end;

function DodajPriponkoStream(nazivDatoteke: string; datotekaStream: TStream): boolean;
var priponkaObject: TPriponkaObject;
begin
  try
    if PriponkeStreamList = nil
      then PriponkeStreamList := TObjectList<TPriponkaObject>.Create;

//    priponkaObject := TPriponkaObject.Create;
//    priponkaObject.NazivDatoteke := nazivDatoteke;
//    priponkaObject.PriponkaMemoryStream := datotekaStream;
//    PriponkeStreamList.Add(priponkaObject);
    PriponkeStreamList.Add(TPriponkaObject.Create(nazivDatoteke, datotekaStream));
    result := True;
  except
    result := False;
  end;
end;

function PocistiPriponke: Boolean;
var i: Integer;
begin
  try
    if PriponkeList = nil
      then PriponkeList := Tstringlist.Create
      else PriponkeList.Clear;

    if PriponkeStreamList = nil
      then PriponkeStreamList := TObjectList<TPriponkaObject>.Create
      else
        while PriponkeStreamList.Count > 0 do
        PriponkeStreamList.Delete(0);
    result := True;
  except
    result := False;
  end;
end;

function dodaj_vrstico_k_telesu(text: String): boolean;
var
  str: String;
begin
  try
    if telo = nil then
      telo := Tstringlist.Create;
    str := system.AnsiToUtf8(text);
    telo.Add(str);
    result := True;
  except
    result := False;
  end;
end;

//{
//  AUTHm:
//  1 - NONE
//  2 - Default (plain)
//  3 - SASL
//}
//function posljimail(SMTP_host: String; SMTP_port: Integer; SMTP_user, SMTP_pass: String; AUTHm: Integer; MAIL_from, Subject: String; var Napaka: String): boolean;
//var
//  Att: TIdAttachmentfile;
//  Nas: TIdEMailAddressItem;
//  IdText1: TIdText;
//  IdText2: TIdText;
//  i: Integer;
//begin
//  Conn := TIdSMTP.Create(Application);
//  sslc := TIdSSLIOHandlerSocketOpenSSL.Create(Application);
//  IdSASLLogin1 := TIdSASLLogin.Create(Application);
//  IdSASLPlain := TIdSASLPlain.Create(Application);
//
//  if SMTPTLS then
//  begin
//
//    sslc.SSLOptions.Method := sslvTLSv1_2;
//    sslc.SSLOptions.Mode := sslmUnassigned;
//    Conn.ReadTimeout := 30000;
//    Conn.Host := SMTP_host;
//    Conn.Port := 587;
//    sslc.SSLOptions.VerifyMode := [];
//    sslc.SSLOptions.VerifyDepth := 0;
//    Conn.IOHandler := sslc;
//    Conn.UseTLS := utUseExplicitTLS;
//    Conn.Username := SMTP_user;
//    Conn.Password := SMTP_pass;
//  end
//  else
//  begin
//    Conn.ReadTimeout := 30000;
//    Conn.Host := SMTP_host;
//    Conn.Port := SMTP_port;
//    Conn.Username := SMTP_user;
//    Conn.Password := SMTP_pass;
//  end;
//
//  case AUTHm of
//    1:
//      Conn.AuthType := satNone;
//    2:
//      Conn.AuthType := satDefault;
//    3:
//	Conn.AuthType := satSASL;
//  end;
//
//  if SMTP_port = 587 then
//  begin
//    sslc.SSLOptions.Method := sslvTLSv1;
//    sslc.SSLOptions.Mode := sslmClient;
//    Conn.IOHandler := sslc;
//    Conn.UseTLS := utUseExplicitTLS;
//  end;
//
//
//
//  MailMessage := TIdMessage.Create(Application);
//  MailMessage.From.Address := MAIL_from;
//  MailMessage.ReplyTo.EMailAddresses := MailMessage.From.Address;
//  MailMessage.Encoding := meDefault;
//  MailMessage.CharSet := 'UTF-8';
//  if prejemniki <> nil then
//  begin
//    for i := 0 to prejemniki.Count - 1 do
//    begin
//      Nas := MailMessage.Recipients.Add;
//      Nas.Address := prejemniki.Strings[i];
//    end;
//  end;
//
//  if (Prejemniki_text <> '') then
//    if MailMessage.Recipients.EMailAddresses = '' then
//      MailMessage.Recipients.EMailAddresses := ReplaceStr(Prejemniki_text, ';', ',')
//    else
//      MailMessage.Recipients.EMailAddresses := MailMessage.Recipients.EMailAddresses + ',' + ReplaceStr(Prejemniki_text, ';', ',');
//
//  MailMessage.Subject := Subject;
//
//  if telo.Count > 0 then
//  begin
//    MailMessage.Body.text := telo.text;
//  end;
//
//  if priponke <> nil then
//  begin
//
//    for i := 0 to priponke.Count - 1 do
//      if FileExists(priponke.Strings[i]) and not(priponke.Strings[i].Contains('.WMF')) then // 04.04.2019 marjan
//	if FileExists(priponke.Strings[i]) then
//	begin
//	  Att := TIdAttachmentfile.Create(MailMessage.MessageParts, priponke.Strings[i]);
//	end;
//  end;
//
//  try
//    try
//      Conn.Connect;
//
//      if AUTHm > 1 then
//      begin
//	if Conn.Authenticate then
//	begin
//	  Conn.Send(MailMessage);
//	  result := True;
//	end
//	else
//	begin
//	  result := False;
//	  Napaka := 'Neuspešna prijava v SMTP!';
//	end;
//
//      end
//      else
//      begin
//	Conn.Send(MailMessage);
//	result := True;
//      end;
//
//    except
//      on E: Exception do
//      begin
//	result := False;
//	Napaka := E.Message;
//      end;
//    end;
//  finally
//    if Conn.Connected then
//      Conn.Disconnect;
//    Prejemniki_text := '';
//    if prejemniki <> nil then
//    begin
//      prejemniki.Clear;
//      // prejemniki.Free;
//    end;
//
//    if priponke <> nil then
//    begin
//      priponke.Clear;
//      // priponke.Free;
//    end;
//
//    if telo <> nil then
//    begin
//      telo.Clear;
//    end;
//    // UnLoadOpenSSLLibrary;
//    MailMessage.Free;
//
//    Conn.Free;
//
//    sslc.Free;
//
//  end;
//
//end;

{
  AUTHm:
  1 - NONE
  2 - Default (plain)
  3 - SASL
}

function posljimail(SMTP_host: String;
                    SMTP_port: Integer;
                    SMTP_user, SMTP_pass: String;
                    UseSSL: Boolean;
                    SSLMethod:string;
                    AUTHm: Integer;
                    MAIL_from, MAIL_from_opis, Subject: String;
                    Body: WideString;
                    Charset: string;
                    SendHiddenCopyToSender: boolean;
                    SendHiddenCopyToEmail: string;
                    var Napaka: String): boolean;
var
  Att: TIdAttachmentfile;
  AttMem: TIdAttachmentMemory;
  Nas, RNas, CCnas: TIdEMailAddressItem;
  IdText1: TIdText;
  IdText2: TIdText;
  i, p: Integer;
  replyToAddress: string;
  MailMessageTextPart: TIdText;
  MailMessageImagePart: TIdAttachment;
  CCList: TIdEMailAddressList;
  qr_pos: Integer;
  sl: TStringList;
  TLSMethod: TIdSSLVersion;
  TempStream, TempStreamImg : TMemoryStream;
  b: TBytes;
  imgQRcode: TJPEGImage;
  stemp: WideString;
  str, bodyStr: string;
  priponkaObj: TPriponkaObject;
const
  qrCodeJS = '<img src="data:image/jpeg;base64,';
begin
  Conn := TIdSMTP.Create(Application);
  sslc := TIdSSLIOHandlerSocketOpenSSL.Create(Application);
  IdSASLLogin1 := TIdSASLLogin.Create(Application);
  IdSASLPlain := TIdSASLPlain.Create(Application);

  if Charset = '' then Charset := 'UTF-8';

  if SSLMethod = '1' then TLSMethod := sslvTLSv1
  else if SSLMethod = '1_1' then TLSMethod := sslvTLSv1_1
  else if SSLMethod = '1_2' then TLSMethod := sslvTLSv1_2
  else if SSLMethod = '2' then TLSMethod := sslvSSLv2
  else if SSLMethod = '2_3' then TLSMethod := sslvSSLv23
  else if SSLMethod = '3' then TLSMethod := sslvSSLv3
  else TLSMethod := sslvTLSv1;

  if UseSSL then
  begin

//    sslc.SSLOptions.Method := sslvTLSv1;
    sslc.SSLOptions.Method := TLSMethod;
    sslc.SSLOptions.Mode := sslmUnassigned;
    Conn.ReadTimeout := 30000;
    Conn.Host := SMTP_host;
    Conn.Port := 587;
    sslc.SSLOptions.VerifyMode := [];
    sslc.SSLOptions.VerifyDepth := 0;
    Conn.IOHandler := sslc;
    Conn.UseTLS := utUseExplicitTLS;
    Conn.Username := SMTP_user;
    Conn.Password := SMTP_pass;
  end
  else
  begin
    Conn.ReadTimeout := 30000;
    Conn.Host := SMTP_host;
    Conn.Port := SMTP_port;
    Conn.Username := SMTP_user;
    Conn.Password := SMTP_pass;
  end;

  case AUTHm of
    1:
      Conn.AuthType := satNone;
    2:
      Conn.AuthType := satDefault;
    3:
	Conn.AuthType := satSASL;
  end;

  if SMTP_port = 587 then
  begin
//    sslc.SSLOptions.Method := sslvTLSv1;
    sslc.SSLOptions.Method := TLSMethod;
    sslc.SSLOptions.Mode := sslmClient;
    Conn.IOHandler := sslc;
    Conn.UseTLS := utUseExplicitTLS;
  end;

  MailMessage := TIdMessage.Create(Application);
  MailMessage.From.Address := MAIL_from;
  MailMessage.From.Name := MAIL_from_opis;

  // ReplyTo naslov
  if ReplyToPrejemnikiList <> nil then
  begin
    for i := 0 to ReplyToPrejemnikiList.Count - 1 do
    begin
      RNas := MailMessage.ReplyTo.Add;
      RNas.Address := ReplyToPrejemnikiList.Strings[i];
    end;
  end;
  if (ReplyToPrejemniki_text <> '') then
    if MailMessage.ReplyTo.EMailAddresses = '' then
      MailMessage.ReplyTo.EMailAddresses := ReplaceStr(ReplyToPrejemniki_text, ';', ',')
    else
      MailMessage.ReplyTo.EMailAddresses := MailMessage.ReplyTo.EMailAddresses + ',' + ReplaceStr(ReplyToPrejemniki_text, ';', ',');
  if MailMessage.ReplyTo.EMailAddresses = ''
    then MailMessage.ReplyTo.EMailAddresses := MailMessage.From.Address;

  MailMessage.Encoding := meDefault;
  MailMessage.CharSet := Charset;

  // Pošlji sebi skrito kopijo maila
  PrejemnikiBccList := Tstringlist.Create;
  // Vnešeni bcc naslovi v listo
  if SendHiddenCopyToEmail <> ''
    then Split(';', SendHiddenCopyToEmail, PrejemnikiBccList);
  // Dodaj pošpiljatelja v bcc èe še ne obstaja
  if SendHiddenCopyToSender and (not ContainsText(SendHiddenCopyToEmail, MAIL_from))
    then PrejemnikiBccList.Add(MAIL_from);

  if PrejemnikiBccList.Count > 0 then
  begin
    for i := 0 to PrejemnikiBccList.Count - 1 do
    begin
      CCnas  := MailMessage.BccList.Add;
      CCnas.Address := PrejemnikiBccList[i];
    end;
  end;

//  if SendHiddenCopyToSender then
//  begin
//    CCnas  := MailMessage.BccList.Add;
//    CCnas.Address := MAIL_from;
//  end;
//  if SendHiddenCopyToEmail <> '' then
//  begin
//    CCnas  := MailMessage.BccList.Add;
//    CCnas.Address := SendHiddenCopyToEmail;
//  end;

  // Prejemniki maila
  if PrejemnikiList <> nil then
  begin
    for i := 0 to PrejemnikiList.Count - 1 do
    begin
      Nas := MailMessage.Recipients.Add;
      Nas.Address := PrejemnikiList.Strings[i];
    end;
  end;
  if (Prejemniki_text <> '') then
    if MailMessage.Recipients.EMailAddresses = '' then
      MailMessage.Recipients.EMailAddresses := ReplaceStr(Prejemniki_text, ';', ',')
    else
      MailMessage.Recipients.EMailAddresses := MailMessage.Recipients.EMailAddresses + ',' + ReplaceStr(Prejemniki_text, ';', ',');

  MailMessage.Subject := Subject;

  MailMessageTextPart := TIdText.Create(MailMessage.MessageParts);
  MailMessageTextPart.ContentType := 'text/html';
//  MailMessageTextPart.ContentType := 'multipart/mixed';
  MailMessageTextPart.CharSet := Charset;

  // Preišèemo Body èe se uporablja koda za QR kodo
  bodyStr := Body;
//  bodyStr := StringReplace(StringReplace(bodyStr, #10, '', [rfReplaceAll]), #13, '', [rfReplaceAll]);
  try
    qr_pos := System.Pos(qrCodeJS, bodyStr); // Body.IndexOf('<img src="data:image/jpeg;base64,');
    if qr_pos > 0 then
    begin
      i := 0;
      while qr_pos > 0 do
      begin
        // Poišèemo konec QR kode
        p := PosEx('"', bodyStr, qr_pos + Length(qrCodeJS));
        // Izlušèimo QR kodo
        str := bodyStr.Substring(qr_pos + Length(qrCodeJS) - 1, p - qr_pos - Length(qrCodeJS));
        // img tag z QR kodo zamenjamo z cid sklicom na attachment vsepovsod kjer se pojavi
        Replace(bodyStr, qrCodeJS + str, '<img src="cid:QR' + IntToStr(i) + '.jpg', False);
        // Poèistimo QR kodo os vseh delphi/HTML linefeedov preden zapišemo v message part
        Replace(str, ''#$D'', '', False);
        Replace(str, '&#xA;', '', False);
        b := TNetEncoding.Base64.DecodeStringToBytes(str);
        MailMessageImagePart := TIdAttachmentFile.Create(MailMessage.MessageParts);
        MailMessageImagePart.ContentType := 'image/jpg';
        MailMessageImagePart.Headers.Add('Content-ID: <QR' + IntToStr(i) + '.jpg>');

        TempStream := TMemoryStream.Create;
        TempStream.WriteBuffer(b, Length(b));
        TempStream.Position:= 0;

        try
          imgQRcode := TJPEGImage.Create;
//          if imgQRcode.CanLoadFromStream(TempStream)
//            then
          imgQRcode.LoadFromStream(TempStream);

          TempStreamImg := TMemoryStream.Create;
          imgQRcode.SaveToStream(TempStreamImg);
          MailMessageImagePart.LoadFromStream(TempStreamImg);
        except

        end;

        // poišèemo naslednjo QR kodo
        qr_pos := System.Pos(qrCodeJS, bodyStr) ;
        Inc(i);
      end;
    end;
  except

  end;

  MailMessageTextPart.Body.text := bodyStr;

  // Priponke s potjo iz FS
  if PriponkeList <> nil then
  begin
    for i := 0 to PriponkeList.Count - 1 do
      if FileExists(PriponkeList.Strings[i]) and not(PriponkeList.Strings[i].Contains('.WMF')) then // 04.04.2019 marjan
        if FileExists(PriponkeList.Strings[i]) then
        begin
          Att := TIdAttachmentfile.Create(MailMessage.MessageParts, PriponkeList.Strings[i]);
        end;
  end;

  // Priponke kot Stream
  if PriponkeStreamList <> nil then
  begin
    for i := 0 to PriponkeStreamList.Count - 1 do
    begin
//      priponkaObj := TPriponkaObject.Create;
//      priponkaObj := PriponkeStreamList[i];
//      if (priponkaObj.NazivDatoteke <> '') and (priponkaObj.PriponkaMemoryStream <> nil) then
      if (PriponkeStreamList[i].FNazivDatoteke <> '') and (PriponkeStreamList[i].FPriponkaMemoryStream <> nil) then
      begin
        AttMem := TIdAttachmentMemory.Create(MailMessage.MessageParts, nil);   // <- nastavimo nil, in stream loèeno naložimo, ker drugaèe ga ne prepozna kot pdf
//        AttMem.LoadFromStream(priponkaObj.PriponkaMemoryStream);
//        AttMem.FileName := priponkaObj.NazivDatoteke;
        AttMem.LoadFromStream(PriponkeStreamList[i].FPriponkaMemoryStream);
        AttMem.FileName := PriponkeStreamList[i].FNazivDatoteke;
      end;
//      priponkaObj.Free;
    end;
  end;

  try
    try
      Conn.Connect;

      if AUTHm > 1 then
      begin
        if Conn.Authenticate then
        begin
          Conn.Send(MailMessage);
          result := True;
        end
        else
        begin
          result := False;
          Napaka := 'Neuspešna prijava v SMTP!';
        end;

      end else
      begin
        Conn.Send(MailMessage);
        result := True;
      end;

    except
      on E: Exception do
      begin
        result := False;
        Napaka := E.Message;
      end;
    end;
  finally
    if Conn.Connected then
      Conn.Disconnect;
    Prejemniki_text := '';
    if PrejemnikiList <> nil then
    begin
      PrejemnikiList.Clear;
      // prejemniki.Free;
    end;

    if PriponkeList <> nil then
    begin
      PriponkeList.Clear;
    end;

    if PriponkeStreamList <> nil then
    begin
      while PriponkeStreamList.Count > 0 do
        PriponkeStreamList.Delete(0);
    end;

    if telo <> nil then
    begin
      telo.Clear;
    end;
//     UnLoadOpenSSLLibrary;

    try
      MailMessage.Free;

      Conn.Free;

      sslc.Free;
    except

    end;

  end;

end;

function posljimail_inline(SMTP_host: String; SMTP_port: Integer; SMTP_user, SMTP_pass: String; AUTHm: Integer; MAIL_from, Subject: String; var Napaka: String): boolean;
var
  Att: TIdAttachmentfile;
  Nas: TIdEMailAddressItem;
  IdText1: TIdText;
  IdText2: TIdText;
  i: Integer;
  pr: string;
begin
  Conn := TIdSMTP.Create(Application);
  Conn.ReadTimeout := 30000;
  Conn.Host := SMTP_host;
  Conn.Port := SMTP_port;
  Conn.Username := SMTP_user;
  Conn.Password := SMTP_pass;

  case AUTHm of
    1:
      Conn.AuthType := satNone;
    2:
      Conn.AuthType := satDefault;
    3:
      Conn.AuthType := satSASL;
  end;

  MailMessage := TIdMessage.Create(Application);
  MailMessage.From.Address := MAIL_from;

  if PrejemnikiList <> nil then
  begin
    for i := 0 to PrejemnikiList.Count - 1 do
    begin
      Nas := MailMessage.Recipients.Add;
      Nas.Address := PrejemnikiList.Strings[i];
    end;
  end;

  if (Prejemniki_text <> '') then
    if MailMessage.Recipients.EMailAddresses = '' then
      MailMessage.Recipients.EMailAddresses := ReplaceStr(Prejemniki_text, ';', ',')
    else
      MailMessage.Recipients.EMailAddresses := MailMessage.Recipients.EMailAddresses + ',' + ReplaceStr(Prejemniki_text, ';', ',');

  MailMessage.Subject := Subject;

  MailMessage.ContentType := 'multipart/mixed';

  IdText1 := TIdText.Create(MailMessage.MessageParts, MailMessage.Body);
  IdText1.ContentType := 'text/html';
  // IdText1.Body.Text:=telo.Text;

  if PriponkeList <> nil then
  begin

    for i := 0 to PriponkeList.Count - 1 do
      if FileExists(PriponkeList.Strings[i]) and not(PriponkeList.Strings[i].Contains('.WMF')) then // MARJAN 04.04.2019
      begin
	Att := TIdAttachmentfile.Create(MailMessage.MessageParts, PriponkeList.Strings[i]);
	Att.ContentDisposition := 'inline';
	Att.ContentID := ExtractFileName(PriponkeList.Strings[i]);
	Att.DisplayName := ExtractFileName(PriponkeList.Strings[i]);
	pr := ExtractFileExt(PriponkeList.Strings[i]);
	// marjan 04.04.2019
	// if (LowerCase(pr) = '.wmf') and (TIPPRIPONKE = 'WMF') then  // MARJAN 03.04.2019 dodal TIPPRIPONKE
	// begin
	// Att.ContentType := 'image/wmf';
	// IdText1.Body.Add('<img width="750" height="1100" src="cid:' +
	// ExtractFileName(priponke.Strings[i]) + '" />');
	// end;
	if LowerCase(pr) = '.jpeg' then
	begin
	  Att.ContentType := 'image/jpeg';
	  IdText1.Body.Add('<img width="750" height="1100" src="cid:' + ExtractFileName(PriponkeList.Strings[i]) + '" />');
	end;
	if LowerCase(pr) = '.jpg' then
	begin
	  Att.ContentType := 'image/jpg';
	  IdText1.Body.Add('<img width="750" height="1100" src="cid:' + ExtractFileName(PriponkeList.Strings[i]) + '" />');
	end;
	if LowerCase(pr) = '.tiff' then
	begin
	  Att.ContentType := 'image/tiff';
	  IdText1.Body.Add('<embed width="750" height="1100" src="cid:' + ExtractFileName(PriponkeList.Strings[i]) + '" />');
	end;
	if LowerCase(pr) = '.doc' then
	begin
	  Att.ContentType := 'application/msword';
	  IdText1.Body.Add('<embed  src="' + ExtractFileName(PriponkeList.Strings[i]) + '" />');
	end;
	if LowerCase(pr) = '.xls' then
	begin
	  Att.ContentType := 'application/ms-excel';
	  IdText1.Body.Add('<embed  src="' + ExtractFileName(PriponkeList.Strings[i]) + '" />');
	end;
	if LowerCase(pr) = '.pdf' then
	begin
	  Att.ContentType := 'application/pdf';
	  IdText1.Body.Add('<embed src="' + ExtractFileName(PriponkeList.Strings[i]) + '" />');
	end;
	IdText1.Body.Add('<br>');

      end;
  end;

  try
    try
      Conn.Connect;
      if AUTHm > 1 then
      begin
        if Conn.Authenticate then
        begin
          Conn.Send(MailMessage);
          result := True;
        end
        else
        begin
          result := False;
          Napaka := 'Neuspešna prijava v SMTP!';
        end;
      end else
      begin
        Conn.Send(MailMessage);
        result := True;
      end;
    except
      on E: Exception do
      begin
        result := False;
        Napaka := E.Message;
      end;
    end;
  finally
    if Conn.Connected then
      Conn.Disconnect;
    Prejemniki_text := '';
    if PrejemnikiList <> nil then
    begin
      PrejemnikiList.Clear;
      // prejemniki.Free;
    end;

    if PriponkeList <> nil then
    begin
      PriponkeList.Clear;
      // priponke.Free;
    end;

    MailMessage.Free;
    Conn.Free;
  end;

end;

procedure Split(Delimiter: Char; Str: string; ListOfStrings: TStrings);
begin
   ListOfStrings.Clear;
   ListOfStrings.Delimiter       := Delimiter;
   ListOfStrings.StrictDelimiter := True; // Requires D2006 or newer.
   ListOfStrings.DelimitedText   := Str;
end;

end.
