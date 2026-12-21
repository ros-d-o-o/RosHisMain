unit CaracasA;

interface

uses
  ComObj, ActiveX, Caracas_TLB;

type
  TCaracasAuto = class(TAutoObject, ICaracasAuto)
  protected
    function SwitchWakeUp(Ekstenzija: Integer; SwitchOn: WordBool): WordBool;
      safecall;
    procedure Close; safecall;
  end;

implementation

uses ComServ,CaracasUtils,Main;

function TCaracasAuto.SwitchWakeUp(Ekstenzija: Integer;
  SwitchOn: WordBool): WordBool;
begin
  Result := Caracas.SwitchWakeUp(Ekstenzija,SwitchOn);
end;

procedure TCaracasAuto.Close;
begin
  Form1.Close;
end;

initialization
  TAutoObjectFactory.Create(ComServer, TCaracasAuto, Class_CaracasAuto, ciMultiInstance);
end.
