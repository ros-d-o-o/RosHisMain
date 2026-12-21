unit PTT_TLB;

{ This file contains pascal declarations imported from a type library.
  This file will be written during each import or refresh of the type
  library editor.  Changes to this file will be discarded during the
  refresh process. }

{ PTT Library }
{ Version 1.0 }

interface

uses Windows, ActiveX, Classes, Graphics, OleCtrls, StdVCL;

const
  LIBID_PTT: TGUID = '{BFA40B10-F4B7-11D1-85DE-008048E694E2}';

const

{ Component class GUIDs }
  Class_PTTAuto: TGUID = '{BFA40B12-F4B7-11D1-85DE-008048E694E2}';

type

{ Forward declarations: Interfaces }
  IPTTAuto = interface;
  IPTTAutoDisp = dispinterface;

{ Forward declarations: CoClasses }
  PTTAuto = IPTTAuto;

{ Dispatch interface for PTTAuto Object }

  IPTTAuto = interface(IDispatch)
    ['{BFA40B11-F4B7-11D1-85DE-008048E694E2}']
    function CheckIn(Ekstenzija, COS, CountryID: Integer; const GuestName: WideString): WordBool; safecall;
    function CheckOut(Ekstenzija, COS, CountryID: Integer; const GuestName: WideString): WordBool; safecall;
  end;

{ DispInterface declaration for Dual Interface IPTTAuto }

  IPTTAutoDisp = dispinterface
    ['{BFA40B11-F4B7-11D1-85DE-008048E694E2}']
    function CheckIn(Ekstenzija, COS, CountryID: Integer; const GuestName: WideString): WordBool; dispid 1;
    function CheckOut(Ekstenzija, COS, CountryID: Integer; const GuestName: WideString): WordBool; dispid 2;
  end;

{ PTTAutoObject }

  CoPTTAuto = class
    class function Create: IPTTAuto;
    class function CreateRemote(const MachineName: string): IPTTAuto;
  end;



implementation

uses ComObj;

class function CoPTTAuto.Create: IPTTAuto;
begin
  Result := CreateComObject(Class_PTTAuto) as IPTTAuto;
end;

class function CoPTTAuto.CreateRemote(const MachineName: string): IPTTAuto;
begin
  Result := CreateRemoteComObject(MachineName, Class_PTTAuto) as IPTTAuto;
end;


end.
