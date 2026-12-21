unit RFISK;

interface

uses
  Windows, SysUtils, Classes, INIFILES, StrUtils, Dialogs, Forms,
  // XML Units (Standard Delphi)
  XMLDoc, XMLIntf,
  // Indy Units (Standard Delphi)
  IdHTTP, IdSSLOpenSSL, IdComponent, IdException;

procedure GetJIR(POS_ID, PP, RACUN, racunzap, STRACUNA, DATUM, URA, ZNESEK: ShortString; var JIR, ZKI: ShortString; var napake: WideString);

implementation

uses
//  Globals; // Assumed to contain F_LINK1, F_LINK2, F_POT_DLL, INI_V_DB, Zapisi_V_Ini, Zapisi_V_Ini_DB
Global_params;

procedure GetJIR(POS_ID, PP, RACUN, racunzap, STRACUNA, DATUM, URA, ZNESEK: ShortString; var JIR, ZKI: ShortString; var napake: WideString);
var
  IdHTTP: TIdHTTP;
  IdSSL: TIdSSLIOHandlerSocketOpenSSL;
  ResponseStr: string;
  datum_m: string;
  Success: Boolean;

  // Variables for Config Loading
  IniPath: string;

  // --- Helper: Perform HTTP GET ---
  function TryDownload(const ALink: string; out AResultData: string): Boolean;
  var
    FullURL: string;
  begin
    Result := False;
    AResultData := '';
    if (ALink = '') or (Pos('NEZNANO', ALink) > 0) then Exit;
    if AnsiContainsText(ALink, 'https') then
    begin
      // Assign the SSL Handler configured in the main body
      IdHTTP.IOHandler := IdSSL;
      if global_token<>'' then
        IdHTTP.Request.CustomHeaders.Values['x-rostoken'] := global_token;
    end
    else
    begin
      // Remove SSL Handler for standard HTTP
      IdHTTP.IOHandler := nil;
    end;
    // Construct URL
    FullURL := ALink + '?pos=' + string(POS_ID) +
               '&poslovniprostor=' + string(PP) +
               '&racun=' + string(RACUN) +
               '&racunzap=' + string(racunzap) +
               '&stracuna=' + string(STRACUNA) +
               '&datum=' + datum_m +
               '&znesek=' + string(ZNESEK);

    try
      try
        AResultData := IdHTTP.Get(FullURL);

        // Basic check if response looks like XML
        if Pos('<', AResultData) > 0 then
          Result := True
        else
          Result := False;
      except
        on E: EIdHTTPProtocolException do
        begin
          napake := napake + #13 + 'HTTP Error: ' + ALink + ' ' + IntToStr(E.ErrorCode) + ' ' + E.Message;
          Result := False;
        end;
        on E: Exception do
        begin
          napake := napake + #13 + 'Connection Error: ' + ALink + ' ' + E.Message;
          Result := False;
        end;
      end;
    finally
      if IdHTTP.Connected then IdHTTP.Disconnect;
      if global_token<>'' then
         IdHTTP.Request.CustomHeaders.Clear;
    end;
  end;

  // --- Helper: Manual XML Parsing ---
  procedure ParseXML(const XMLString: string);
  var
    Doc: IXMLDocument;
    Root, Node, NapakeNode, ErrorNode: IXMLNode;
    i: Integer;
  begin
    try
      Doc := LoadXMLData(XMLString);
      Doc.Active := True;

      Root := Doc.DocumentElement; // <Odgovor>
      if Root = nil then Exit;

      // 1. Read JIR
      Node := Root.ChildNodes.FindNode('JIR');
      if Node <> nil then JIR := ShortString(Node.Text) else JIR := '';

      // 2. Read ZKI
      Node := Root.ChildNodes.FindNode('ZKI');
      if Node <> nil then ZKI := ShortString(Node.Text) else ZKI := '';

      // 3. Read Errors
      NapakeNode := Root.ChildNodes.FindNode('Napake');
      if NapakeNode <> nil then
      begin
        for i := 0 to NapakeNode.ChildNodes.Count - 1 do
        begin
          ErrorNode := NapakeNode.ChildNodes[i];
          if SameText(ErrorNode.NodeName, 'Napaka') then
          begin
            if ErrorNode.ChildNodes.FindNode('Opis') <> nil then
              napake := napake + #13 + ErrorNode.ChildNodes['Opis'].Text;
          end;
        end;
      end;

    except
      on E: Exception do
      begin
        napake := napake + #13 + 'XML PARSING ERROR:' + #13 + E.Message;
        JIR := '';
        ZKI := '';
        Success := False;
      end;
    end;
  end;

begin
  // Init Outputs
  JIR := '';
  ZKI := '';

  // ---------------------------------------------------------
  // 1. CONFIGURATION CHECK (Inserted Logic)
  // ---------------------------------------------------------
  if Pos('NEZNANO', F_LINK1) > 0 then
  begin
    if Length(F_POT_DLL) > 0 then
      IniPath := ExtractFilePath(F_POT_DLL) + 'RFISK.INI'
    else
      IniPath := ExtractFilePath(Application.ExeName) + 'RFISK.INI';

    with TIniFile.Create(IniPath) do
    try
      F_LINK1 := ReadString('POVEZAVA', 'LINK', 'NEZNANO');
      F_LINK2 := ReadString('POVEZAVA', 'LINK1', 'NEZNANO');
    finally
      Free;
    end;

  end;

  // Final check before attempting connection
  if Pos('NEZNANO', F_LINK1) > 0 then
  begin
    ShowMessage('MANJKA POVEZAVA DO FISKALNEGA SERVISA');
    Exit;
  end;
  // ---------------------------------------------------------

  // Prepare Data
  ZNESEK := ReplaceStr(ZNESEK, '.', '');
  ZNESEK := ReplaceStr(ZNESEK, ',', '.');
  datum_m := string(DATUM) + 'T' + string(URA);

  // Setup Indy
  IdHTTP := TIdHTTP.Create(nil);
  IdSSL := TIdSSLIOHandlerSocketOpenSSL.Create(nil);
  try
    IdHTTP.IOHandler := IdSSL;

    // SSL Settings (TLS 1.2)
    IdSSL.SSLOptions.Method := sslvTLSv1_2;
    IdSSL.SSLOptions.Mode := sslmClient;

    // Timeouts
    IdHTTP.ReadTimeout := 10000;
    IdHTTP.ConnectTimeout := 10000;
    IdHTTP.HandleRedirects := True;

    // --- ATTEMPT 1 ---
    Success := TryDownload(F_LINK1, ResponseStr);

    if Success then begin
      ParseXML(ResponseStr);
    end
    else begin
      // --- ATTEMPT 2 (Failover) ---
      if (Length(F_LINK2) > 0) and (F_LINK1<>F_LINK2) and (Pos('NEZNANO', F_LINK2) = 0) and
         ((not Success) or (JIR = '') or (ZKI = '')) then
      begin
        Success := TryDownload(F_LINK2, ResponseStr);
        if Success then
          ParseXML(ResponseStr);
      end;
    end;

  finally
    IdSSL.Free;
    IdHTTP.Free;
  end;
end;

end.
