unit uIrooms2API;

interface

uses
  System.SysUtils, System.Classes, System.JSON,
  REST.Client, REST.Types, REST.Json;

(*

uses uIrooms2API, System.JSON,

procedure TfrmAdriaEmain.btnCreateKeyClick(Sender: TObject);
var
  mojkey:TIrooms2API;
  ResponseContent: string;
  LJSONValue: TJSONValue;
    CardUID, Description: string;
  AnswerStatus: Integer;
  LJSONObject: TJSONObject;
begin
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
    defUrl:=edUrl.Text;
  if edApiKey.Text<>'' then
    pApiKey:=edApiKey.Text;
  memo1.Lines.Add(mojkey.BuildRoomKeyJSON(podatki));
  mojkey:=TIrooms2API.Create(pApiKey);
  ResponseContent:=mojkey.NewRoomKey(podatki);
  memo2.Lines.Add(ResponseContent);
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
type
  TRoomKeyInfo = record
    HotelId:string;
    WorkstationID: string;
    KeyCoderID: Integer;
    KeyType: string;
    RoomNumber: string;
    OldRoomNumber: string;
    ReservationNumber: Int64;
    GuestArrivalDate: string;
    GuestDepartureDate: string;
    GuestName: string;
    KeyOptions: string;
    DeleteExistingCardOnNewKeyRequest: Boolean;
    UsingAdriaCard: Boolean;
    UsingAdriaEncoder: Boolean;
    ExternalCardUid: string;
    RoomSpecificUid: Boolean;
  end;

  TIrooms2API = class
  private
    RESTClient: TRESTClient;
    RESTRequest: TRESTRequest;
    RESTResponse: TRESTResponse;
  public
    pUrl:string;
    constructor Create(const APIKey: string);
    destructor Destroy; override;
    function BuildRoomKeyJSON(const RoomKeyInfo: TRoomKeyInfo): string;
    function NewRoomKey(const RoomKeyInfo: TRoomKeyInfo): string;
    function DeleteRoomKey(const RoomKeyInfo: TRoomKeyInfo): string;
    function AddKeyToRoom(const RoomKeyInfo: TRoomKeyInfo): string;
    function ModifyRoomKey(const RoomKeyInfo: TRoomKeyInfo): string;
  end;

implementation

uses Globals;

constructor TIrooms2API.Create(const APIKey: string);
begin
  inherited Create;

  RESTClient:= TRESTClient.Create(nil);
  RESTClient.BaseURL:=pUrl;

  RESTRequest:= TRESTRequest.Create(nil);
  RESTRequest.Client:= RESTClient;
  RESTRequest.Method:= rmPOST;
  RESTRequest.AddParameter('X-API-KEY', APIKey, TRESTRequestParameterKind.pkHTTPHEADER);   // je to pravilno ?
  RESTRequest.AddParameter('Content-Type', 'application/json', TRESTRequestParameterKind.pkHTTPHEADER); // je to pravilno ?

  RESTResponse:= TRESTResponse.Create(nil);
end;

destructor TIrooms2API.Destroy;
begin
  RESTResponse.Free;
  RESTRequest.Free;
  RESTClient.Free;

  inherited Destroy;
end;

function TIrooms2API.BuildRoomKeyJSON(const RoomKeyInfo: TRoomKeyInfo): string;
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

function TIrooms2API.NewRoomKey(const RoomKeyInfo: TRoomKeyInfo): string;
begin
  RESTRequest.Resource:= '/fias/kr';
  RESTRequest.AddBody(BuildRoomKeyJSON(RoomKeyInfo), ctAPPLICATION_JSON);

  RESTRequest.Execute;

  if RESTResponse.StatusCode = 200 then
    Result:= RESTResponse.Content
  else
    Result:= RESTResponse.StatusText;
end;

function TIrooms2API.DeleteRoomKey(const RoomKeyInfo: TRoomKeyInfo): string;
begin
  RESTRequest.Resource:= '/fias/kd';
  RESTRequest.AddBody(BuildRoomKeyJSON(RoomKeyInfo), ctAPPLICATION_JSON);

  RESTRequest.Execute;

  if RESTResponse.StatusCode = 200 then
    Result:= RESTResponse.Content
  else
    Result:= RESTResponse.StatusText;
end;

function TIrooms2API.AddKeyToRoom(const RoomKeyInfo: TRoomKeyInfo): string;
begin
  Result:= NewRoomKey(RoomKeyInfo);
end;

function TIrooms2API.ModifyRoomKey(const RoomKeyInfo: TRoomKeyInfo): string;
begin
  RESTRequest.Resource:= '/fias/km';
  RESTRequest.AddBody(BuildRoomKeyJSON(RoomKeyInfo), ctAPPLICATION_JSON);

  RESTRequest.Execute;

  if RESTResponse.StatusCode = 200 then
    Result:= RESTResponse.Content
  else
    Result:= RESTResponse.StatusText;
end;

end.
