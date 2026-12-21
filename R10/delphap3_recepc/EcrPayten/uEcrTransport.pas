unit uEcrTransport;

interface

uses
  Classes, SysUtils, IdTCPClient, IdGlobal;

type
  // Abstract Transport Interface
  IEcrTransport = interface
    ['{8A721062-811C-4660-9188-1234567890AB}']
    procedure Connect;
    procedure Disconnect;
    function Connected: Boolean;
    procedure SendData(const AData: TBytes);
    function ReceiveData(ATimeout: Integer): TBytes;
    procedure PurgeBuffer;
  end;

  // TCP Implementation using Indy
  TTcpTransport = class(TInterfacedObject, IEcrTransport)
  private
    FClient: TIdTCPClient;
    FHost: string;
    FPort: Integer;
  public
    constructor Create(AHost: string; APort: Integer);
    destructor Destroy; override;
    procedure Connect;
    procedure Disconnect;
    function Connected: Boolean;
    procedure SendData(const AData: TBytes);
    function ReceiveData(ATimeout: Integer): TBytes;
    procedure PurgeBuffer;
  end;

  // RS232 Implementation (Skeleton - requires TComPort or similar)
  TRs232Transport = class(TInterfacedObject, IEcrTransport)
  private
    FPortName: string;
    FBaudRate: Integer;
    // FComPort: TComPort; // Unwrap this if you have TComPort installed
  public
    constructor Create(APortName: string; ABaudRate: Integer);
    destructor Destroy; override;
    procedure Connect;
    procedure Disconnect;
    function Connected: Boolean;
    procedure SendData(const AData: TBytes);
    function ReceiveData(ATimeout: Integer): TBytes;
    procedure PurgeBuffer;
  end;

implementation

{ TTcpTransport }

constructor TTcpTransport.Create(AHost: string; APort: Integer);
begin
  FClient := TIdTCPClient.Create(nil);
  FHost := AHost;
  FPort := APort;
  FClient.Host := FHost;
  FClient.Port := FPort;
  FClient.ReadTimeout := 5000;
end;

destructor TTcpTransport.Destroy;
begin
  FClient.Free;
  inherited;
end;

procedure TTcpTransport.Connect;
begin
  if not FClient.Connected then
    FClient.Connect;
end;

function TTcpTransport.Connected: Boolean;
begin
  Result := FClient.Connected;
end;

procedure TTcpTransport.Disconnect;
begin
  if FClient.Connected then
    FClient.Disconnect;
end;

procedure TTcpTransport.PurgeBuffer;
begin
  if FClient.Connected then
    FClient.IOHandler.InputBuffer.Clear;
end;

function TTcpTransport.ReceiveData(ATimeout: Integer): TBytes;
begin
  Result := nil;
  if not FClient.Connected then Exit;

  // Read whatever is available
  FClient.ReadTimeout := ATimeout;
  if FClient.IOHandler.InputBufferIsEmpty then
  begin
    FClient.IOHandler.CheckForDataOnSource(ATimeout);
    if FClient.IOHandler.InputBufferIsEmpty then Exit;
  end;

  TIdBytes(Result) := nil;
  FClient.IOHandler.ReadBytes(TIdBytes(Result), -1, False);
end;

procedure TTcpTransport.SendData(const AData: TBytes);
begin
  if not FClient.Connected then Connect;
  FClient.IOHandler.Write(TIdBytes(AData));
end;

{ TRs232Transport }

constructor TRs232Transport.Create(APortName: string; ABaudRate: Integer);
begin
  FPortName := APortName;
  FBaudRate := ABaudRate;
  // Initialize component here
end;

destructor TRs232Transport.Destroy;
begin
  // Free component
  inherited;
end;

procedure TRs232Transport.Connect;
begin
  // FComPort.Open;
end;

function TRs232Transport.Connected: Boolean;
begin
  Result := False; // FComPort.Connected;
end;

procedure TRs232Transport.Disconnect;
begin
  // FComPort.Close;
end;

procedure TRs232Transport.PurgeBuffer;
begin
  // FComPort.ClearBuffer(True, True);
end;

function TRs232Transport.ReceiveData(ATimeout: Integer): TBytes;
begin
  // Implement reading bytes from ComPort with timeout
  SetLength(Result, 0);
end;

procedure TRs232Transport.SendData(const AData: TBytes);
begin
  // Implement writing bytes to ComPort
end;

end.
