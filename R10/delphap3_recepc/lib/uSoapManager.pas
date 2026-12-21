unit uSOAPManager;

interface

uses
  System.SysUtils, System.Net.HttpClient, Soap.SOAPHTTPClient, Soap.SOAPHTTPTrans;

type
  TSOAPManager = class
  private
    FAuthToken: string;
    FBaseURL: string;
    procedure InternalBeforePost(const HTTPReqResp: THTTPReqResp; Client: THTTPClient);
    function GetIsLoggedIn: Boolean;
  public
    constructor Create;
    procedure SetupRIO(const ARIO: THTTPRIO);

    procedure Logout;

    property AuthToken: string read FAuthToken write FAuthToken;
    property BaseURL: string read FBaseURL write FBaseURL;
    property IsLoggedIn: Boolean read GetIsLoggedIn;
  end;

var
  SOAPManager: TSOAPManager;

implementation

constructor TSOAPManager.Create;
begin
  FAuthToken := '';
  FBaseURL := '';
end;

function TSOAPManager.GetIsLoggedIn: Boolean;
begin
  Result := (FAuthToken <> '');
end;

procedure TSOAPManager.Logout;
begin
  FAuthToken := '';
end;

procedure TSOAPManager.SetupRIO(const ARIO: THTTPRIO);
begin
  if Assigned(ARIO) then
  begin
    ARIO.URL := FBaseURL;
    ARIO.HTTPWebNode.OnBeforePost := InternalBeforePost;
  end;
end;

procedure TSOAPManager.InternalBeforePost(const HTTPReqResp: THTTPReqResp; Client: THTTPClient);
begin
  if IsLoggedIn then
    Client.CustomHeaders['x-rostoken'] := FAuthToken;
end;

initialization
  SOAPManager := TSOAPManager.Create;
finalization
  if Assigned(SOAPManager) then FreeAndNil(SOAPManager);
end.
