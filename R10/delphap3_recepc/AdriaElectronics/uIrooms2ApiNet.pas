unit uIrooms2ApiNet; // Corrected unit name if desired

interface

uses
  System.SysUtils, System.Classes, System.JSON, System.NetEncoding,
  System.Net.HttpClient,       // For IHTTPResponse, TNetHeaders (used as param type)
  System.Net.HttpClientComponent; // For TNetHTTPClient, TNetHTTPRequest

type
  TRoomKeyInfo = record
    HotelId:string;
    WorkstationID: string; // parameter 1 pomembno mora biti enako kot v Adria Electronics in vidno iz serverja
    KeyCoderID: Integer; // parameter 2 pomembno - vezano na workstationid
    KeyType: string;
    RoomNumber: string; // pomembno
    OldRoomNumber: string;
    ReservationNumber: Int64; // to je kljuè za vse transakcije ! modify, delete PRIJAVA_ID
    GuestArrivalDate: string;
    GuestDepartureDate: string;
    GuestName: string;
    KeyOptions: string;  // parameter 3
    DeleteExistingCardOnNewKeyRequest: Boolean;
    UsingAdriaCard: Boolean;
    UsingAdriaEncoder: Boolean;
    ExternalCardUid: string;
    RoomSpecificUid: Boolean;
  end;

  TIrooms2ApiNetSimple = class // Keep class name for consistency with previous discussion
  private
    FHTTPClient: TNetHTTPClient; // The main client component instance
    FBaseURL: string;
    FAPIKey: string;

    function BuildRoomKeyJSON(const RoomKeyInfo: TRoomKeyInfo): string;
    function ExecuteRequest(const AHTTPMethod: string; // 'POST', 'PUT', 'DELETE', 'GET'
                            const AEndpointURL: string;
                            ARequestBodyStream: TStream // Can be nil for GET or DELETE without body
                           ): string;
  public
    pLog:Tstringlist;
    constructor Create(const ABaseURL: string; const AAPIKey: string);
    destructor Destroy; override;
    function NewRoomKey(const ARoomKeyInfo: TRoomKeyInfo): string;
    function DeleteRoomKey(const ARoomKeyInfo: TRoomKeyInfo): string;
    function AddKeyToRoom(const ARoomKeyInfo: TRoomKeyInfo): string;
    function ModifyRoomKey(const ARoomKeyInfo: TRoomKeyInfo): string;
  end;

implementation

uses
  System.Net.Mime,  // For SApplicationJson constant ('application/json')
  System.IOUtils;   // For TStreamReader

{ TIrooms2ApiNetSimple }

constructor TIrooms2ApiNetSimple.Create(const ABaseURL: string; const AAPIKey: string);
const
  DEFAULT_TIMEOUT_MS = 40000;
begin
  inherited Create;
  try
  FBaseURL := ABaseURL;
  FAPIKey := AAPIKey;
  FHTTPClient := TNetHTTPClient.Create(nil);
  FHTTPClient.ConnectionTimeout := DEFAULT_TIMEOUT_MS;
  FHTTPClient.ResponseTimeout := DEFAULT_TIMEOUT_MS;
  FHTTPClient.SendTimeout := DEFAULT_TIMEOUT_MS;

  plog:=TstringList.Create;
  plog.Add('HTTPClient '+FBaseURL+' '+FAPIKey);
  except
    plog.Add('EXCEPTION HTTPClient '+FBaseURL+' '+FAPIKey);
  end;
end;

destructor TIrooms2ApiNetSimple.Destroy;
begin
  FHTTPClient.Free;
  inherited Destroy;
end;

function TIrooms2ApiNetSimple.BuildRoomKeyJSON(const RoomKeyInfo: TRoomKeyInfo): string;
var
  JSONObject: TJSONObject;
begin
  JSONObject:= TJSONObject.Create;
  try
    JSONObject.AddPair('HotelID', RoomKeyInfo.HotelId);
    JSONObject.AddPair('WorkstationID', RoomKeyInfo.WorkstationID);
    JSONObject.AddPair('KeyCoderID', RoomKeyInfo.KeyCoderID);
    JSONObject.AddPair('KeyType', RoomKeyInfo.KeyType);
    JSONObject.AddPair('RoomNumber', RoomKeyInfo.RoomNumber);
    JSONObject.AddPair('OldRoomNumber', RoomKeyInfo.OldRoomNumber);
    JSONObject.AddPair('ReservationNumber', RoomKeyInfo.ReservationNumber);
    JSONObject.AddPair('GuestArrivalDate', RoomKeyInfo.GuestArrivalDate);
    JSONObject.AddPair('GuestDepartureDate', RoomKeyInfo.GuestDepartureDate);
    JSONObject.AddPair('GuestName', RoomKeyInfo.GuestName);
    JSONObject.AddPair('KeyOptions', RoomKeyInfo.KeyOptions);
    JSONObject.AddPair('DeleteExistingCardOnNewKeyRequest', RoomKeyInfo.DeleteExistingCardOnNewKeyRequest);
    JSONObject.AddPair('UsingAdriaCard', RoomKeyInfo.UsingAdriaCard);
    JSONObject.AddPair('UsingAdriaEncoder', RoomKeyInfo.UsingAdriaEncoder);
    JSONObject.AddPair('ExternalCardUid', RoomKeyInfo.ExternalCardUid);
    JSONObject.AddPair('RoomSpecificUid', RoomKeyInfo.RoomSpecificUid);

    Result:= JSONObject.ToString;
  finally
    JSONObject.Free;
  end;
end;

function TIrooms2ApiNetSimple.ExecuteRequest(const AHTTPMethod: string;
                                           const AEndpointURL: string;
                                           ARequestBodyStream: TStream): string;
var
  LHttpRequest: TNetHTTPRequest;
  LResponse: IHTTPResponse;
  LResponseStream: TStringStream;
  LStreamReader: TStreamReader; // For reading stream content
begin
TRY
  LHttpRequest := TNetHTTPRequest.Create(nil);
  LResponseStream := TStringStream.Create('', TEncoding.UTF8);
  try
    LHttpRequest.Client := FHTTPClient;
    LHttpRequest.URL := AEndpointURL;
    LHttpRequest.MethodString := AHTTPMethod;

    LHttpRequest.CustomHeaders['X-API-KEY'] := FAPIKey;
    // LHttpRequest.Accept := SApplicationJson; // Optional

    if ARequestBodyStream <> nil then
    begin
      LHttpRequest.SourceStream := ARequestBodyStream;
      LHttpRequest.CustomHeaders['Content-Type'] := 'application/json';
    end;

    if ((LHttpRequest.MethodString = 'POST') or (LHttpRequest.MethodString = 'PUT')) and
       (ARequestBodyStream = nil) then
      raise Exception.CreateFmt('HTTP method %s requires a request body.', [AHTTPMethod]);

    LHttpRequest.ContentStream := LResponseStream;
    LHttpRequest.ContentStream.Position := 0;

    LResponse := LHttpRequest.Execute;
    if (LResponse.StatusCode >= 200) and (LResponse.StatusCode <= 299) then
    begin
      Result := LResponseStream.DataString;
    end
    else
    begin
      var LErrorBody: string;
      LErrorBody := LResponseStream.DataString; // Primary source of error body

      // Fallback if our LResponseStream is empty but IHTTPResponse.ContentStream has data
      if LErrorBody.IsEmpty and (LResponse.ContentStream <> nil) and (LResponse.ContentStream.Size > 0) then
      begin
         // This implies TNetHTTPRequest used a different stream or LResponseStream wasn't filled.
         // We read directly from LResponse.ContentStream.
         // It's possible LResponse.ContentStream IS LResponseStream, but checking its Size is key.
         LResponse.ContentStream.Position := 0; // Reset position
         LStreamReader := TStreamReader.Create(LResponse.ContentStream, TEncoding.UTF8, True);
         try
           LErrorBody := LStreamReader.ReadToEnd;
         finally
           LStreamReader.Free;
         end;
      end;

      raise Exception.CreateFmt('HTTP Error %d: %s. Response: %s',
        [LResponse.StatusCode, LResponse.StatusText, LErrorBody]);
    end;
    pLog.Add('LResponse: '+LResponse.StatusCode.ToString+' '+LResponse.StatusText+' DataString: '+LResponseStream.DataString);
  finally
    LResponseStream.Free;
    LHttpRequest.Free;
  end;
EXCEPT
    pLog.Add('EXCEPTION LResponse');
END;
end;


function TIrooms2ApiNetSimple.NewRoomKey(const ARoomKeyInfo: TRoomKeyInfo): string;
var
  LJsonPayload: string;
  LRequestBodyStream: TStringStream;
begin
  LJsonPayload := BuildRoomKeyJSON(ARoomKeyInfo);
  LRequestBodyStream := TStringStream.Create(LJsonPayload, TEncoding.UTF8);
  pLog.Add('Payload Json: '+LJsonPayload);
  try
    Result := ExecuteRequest('POST', FBaseURL, LRequestBodyStream);
    pLog.Add('Rezultat NewRoomKey: '+Result);
  finally
    LRequestBodyStream.Free;
  end;
end;

function TIrooms2ApiNetSimple.DeleteRoomKey(const ARoomKeyInfo: TRoomKeyInfo): string;
var
  LJsonPayload: string;
  LRequestBodyStream: TStringStream;
begin
  LJsonPayload := BuildRoomKeyJSON(ARoomKeyInfo);
  LRequestBodyStream := TStringStream.Create(LJsonPayload, TEncoding.UTF8);
  try
    Result := ExecuteRequest('POST', FBaseURL, LRequestBodyStream);
//    Result := ExecuteRequest('DELETE', FBaseURL, LRequestBodyStream);
  finally
    LRequestBodyStream.Free;
  end;
end;

function TIrooms2ApiNetSimple.AddKeyToRoom(const ARoomKeyInfo: TRoomKeyInfo): string;
begin
  Result := NewRoomKey(ARoomKeyInfo);
end;

function TIrooms2ApiNetSimple.ModifyRoomKey(const ARoomKeyInfo: TRoomKeyInfo): string;
var
  LJsonPayload: string;
  LRequestBodyStream: TStringStream;
begin
  LJsonPayload := BuildRoomKeyJSON(ARoomKeyInfo);
  LRequestBodyStream := TStringStream.Create(LJsonPayload, TEncoding.UTF8);
  try
    Result := ExecuteRequest('POST', FBaseURL, LRequestBodyStream);
//    Result := ExecuteRequest('PUT', FBaseURL, LRequestBodyStream);
  finally
    LRequestBodyStream.Free;
  end;
end;

(*
procedure TfrmAdriaEmain.btnAddKeyClick(Sender: TObject);
var
  mojkey:TIrooms2ApiNetSimple;
  ResponseContent: string;
  LJSONValue: TJSONValue;
    CardUID, Description: string;
  AnswerStatus: Integer;
  LJSONObject: TJSONObject;
begin
  memo1.Lines.Clear;
  Podatki.HotelId:=edHotelId.Text;
  Podatki.WorkstationID:=edWorkstationId.Text;
  Podatki.KeyCoderID:=StrToInt(edKeyCoderId.Text);
  Podatki.RoomNumber:=edRoom.Text;
  if edReservationId.Text<>'' then
    Podatki.ReservationNumber:=StrToInt(edReservationId.Text);
  Podatki.KeyOptions:=edKeyOptions.Text;
  Podatki.GuestName:=edGuestname.Text;
  Podatki.UsingAdriaCard:=True;
  Podatki.UsingAdriaEncoder:=True;
  Podatki.GuestArrivalDate:=FormatDateTime('yyyy-mm-dd"T"hh:nn:ss', dtod.DateTime);
  Podatki.GuestDepartureDate:=FormatDateTime('yyyy-mm-dd"T"hh:nn:ss', dtdo.DateTime);
  Podatki.KeyType:='N';
  if edUrl.Text<>'' then
    pomUrl:=edUrl.Text;
  if edApiKey.Text<>'' then
    iRoomApiKey:=edApiKey.Text;
  mojkey:=TIrooms2ApiNetSimple.Create(pomUrl,iRoomApiKey);
  ResponseContent:=mojkey.AddKeyToRoom(podatki);

  memo2.Lines.Add(ResponseContent);
  memo2.Lines.Add(mojkey.pLog.Text);

  LJSONValue := TJSONObject.ParseJSONValue(ResponseContent);
  if LJSONValue = nil then
  begin
    memo2.Lines.Add('napaka !');
    Exit;
  end;
  if LJSONValue is TJSONObject then
  begin
    LJSONObject := LJSONValue as TJSONObject;
    try
      CardUID := LJSONObject.GetValue<string>('CardUID', '');
      Description := LJSONObject.GetValue<string>('Description', 'No description');
      AnswerStatus := LJSONObject.GetValue<Integer>('AnswerStatus', -1);
    finally
      LJSONValue.Free;
    end;
  end;

end;
*)
end.
