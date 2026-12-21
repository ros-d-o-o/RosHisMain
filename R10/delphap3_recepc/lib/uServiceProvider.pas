unit uServiceProvider;

interface

uses
  System.SysUtils, uSOAPManager, Service1, Soap.SOAPHTTPClient,Soap.XSBuiltIns,Global_params;// Globals;

type
  TServiceProvider = class
  private
    FService: Service1Soap;
    FRIO: THTTPRIO;
    function GetService: Service1Soap;
  public
    destructor Destroy; override;
    procedure ResetConnection; // klièe se za SOAPManager.Logout da vzpostavimo novo povezavo
    property Service: Service1Soap read GetService;
  end;

var
  ClientSvc: TServiceProvider;

implementation

function TServiceProvider.GetService: Service1Soap;
var
  NewToken: string;
  danura:txsdatetime;
  odg:OsebaTokenRsTp;
begin
  if not Assigned(FService) then
  begin
    FRIO := THTTPRIO.Create(nil);
    SOAPManager.BaseURL := Defurl;
    SOAPManager.SetupRIO(FRIO);
    FService := GetService1Soap(False, '', FRIO);
  end;

  if SOAPManager.BaseURL.ToLower.Contains('https') and (not SOAPManager.IsLoggedIn) and WSToken then
  begin
    try
      danura:=txsdatetime.create;
      danura.asdatetime:=now;
      odg := FService.GetOsebaToken(
        global_upime,
        global_upgeslo,
        danura,
        '',
        'R');
      if odg.fault='' then
        NewToken:=odg.token;
      if NewToken <> '' then Begin
        SOAPManager.AuthToken := NewToken;
        global_token:=NewToken;
      end
      else begin
        global_token:='';
        raise Exception.Create('Prijava neuspešna: prazen token.');
      end;
    except
      on E: Exception do
        raise Exception.Create('Error: ' + E.Message);
    end;
  end;

  Result := FService;
end;

procedure TServiceProvider.ResetConnection;
begin
  FService := nil;
  FRIO := nil;
end;

destructor TServiceProvider.Destroy;
begin
  ResetConnection;
  inherited;
end;

initialization
  ClientSvc := TServiceProvider.Create;
finalization
  if Assigned(ClientSvc) then FreeAndNil(ClientSvc);


(*

Priprava :

if ClientSvc=nil then
   ClientSvc.Create;

Inicializacija:
  SOAPManager.BaseURL := EdUrl.Text;
  SOAPManager.AuthToken := '';


 var odg:OsebaTokenRsTp;
  odg:=ClientSvc.Service.GetOsebaToken(upime,geslo,danura,edurl.Text,'HIS');


  testecho:=ClientSvc.Service.Echo(1234);
  if testecho<>'1234' then
     exit;




dokumentacija:

Login Phase:

Set SOAPManager.BaseURL.
  SOAPManager.BaseURL := EdUrl.Text;
  SOAPManager.AuthToken := ''; // Ensure token is empty for login call


Call ClientSvc.Service.GetOsebaToken. (No header sent).

On success: SOAPManager.AuthToken := Result;.

Delovanje:

Klicanje metod v obliki : ClientSvc.Service.??????

InternalBeforePost preveri IsLoggedIn = True, injects x-rostoken.

Logout :

SOAPManager.Logout; (Wipes the token).

ClientSvc.ResetConnection; (Optional: Closes the active TCP/SSL socket).




*)
end.
