unit SerijskaKomunikacija;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FDPort, OoMisc;

const
  STX = #2;
  ETX = #3;
  EOT = #4;
  ENQ = #5;
  ACK = #6;
  NCK = #$15;
  DLE = #$10;
  RS  = #$1E;
  CR  = #13;
  LF  = #10;

type
  TSK = class(TDataModule)
    ComPort: TApdComPort;
  private
    { Private declarations }
  public
    { Public declarations }
    function Inicializacija(ComNum,Hitrost,DataBitov,StopBitov,Pariteta:Integer):Integer;
    function Finalizacija:Integer;
    function PrecitajZnak(var Znak:Char):Integer;
    function PosljiNiz(const Niz:string):Integer;
  end;

var
  SK: TSK;

implementation

{$R *.DFM}

function TSK.Inicializacija(ComNum,Hitrost,DataBitov,StopBitov,Pariteta:Integer):Integer;
begin
  ComPort.ComNumber := ComNum;
  ComPort.Baud := Hitrost;
  ComPort.Parity := TParity(Pariteta);
  ComPort.DataBits := DataBitov;
  ComPort.StopBits := StopBitov;
  ComPort.Open := True;
  Result := ComPort.LineError;
end;

function TSK.Finalizacija:Integer;
begin
  ComPort.Open := False;
  Result := ComPort.LineError;
end;

function TSK.PrecitajZnak(var Znak:Char):Integer;
begin
  if ComPort.CharReady then
    begin
      Znak := ComPort.GetChar;
      Result := ComPort.LineError;
    end
  else
    Result := -1;
end;

function TSK.PosljiNiz(const Niz:string):Integer;
begin
  Result := ComPort.LineError;
  while (Result=0) and (ComPort.OutBuffFree < Length(Niz)) do
    Result := ComPort.LineError;
  if Result=0 then
    ComPort.PutString(Niz);
end;

end.
