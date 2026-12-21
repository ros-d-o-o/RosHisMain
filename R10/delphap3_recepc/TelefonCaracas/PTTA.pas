unit PTTA;

interface

uses
  ComObj, ActiveX, PTT_TLB;

type
  TPTTAuto = class(TAutoObject, IPTTAuto)
  protected
    function CheckIn(Ekstenzija, COS, CountryID: Integer;
      const GuestName: WideString): WordBool; safecall;
    function CheckOut(Ekstenzija, COS, CountryID: Integer;
      const GuestName: WideString): WordBool; safecall;
  end;

implementation

uses ComServ,CaracasUtils,SysUtils;

function TPTTAuto.CheckIn(Ekstenzija, COS, CountryID: Integer;
  const GuestName: WideString): WordBool;
begin
  Result := Caracas.CheckIn(Ekstenzija,COS,CountryID,'Soba '+IntToStr(Ekstenzija));
  Result := Caracas.CheckIn(Ekstenzija,29,CountryID,'Alarm soba '+IntToStr(Ekstenzija));;
end;

function TPTTAuto.CheckOut(Ekstenzija, COS, CountryID: Integer;
  const GuestName: WideString): WordBool;
begin
  Result := Caracas.CheckOut(Ekstenzija,COS,CountryID,'Soba '+IntToStr(Ekstenzija));
  Result := Caracas.CheckOut(Ekstenzija,49,CountryID,'Alarm soba '+IntToStr(Ekstenzija));;
end;

initialization
  TAutoObjectFactory.Create(ComServer, TPTTAuto, Class_PTTAuto, ciMultiInstance);
end.
