unit Caracas_TLB;

{ This file contains pascal declarations imported from a type library.
  This file will be written during each import or refresh of the type
  library editor.  Changes to this file will be discarded during the
  refresh process. }

{ Caracas Library }
{ Version 1.0 }

interface

uses Windows, ActiveX, Classes, Graphics, OleCtrls, StdVCL;

const
  LIBID_Caracas: TGUID = '{F167DCC0-F3F3-11D1-85DB-008048E694E2}';

const

{ Component class GUIDs }
  Class_CaracasAuto: TGUID = '{F167DCC2-F3F3-11D1-85DB-008048E694E2}';

type

{ Forward declarations: Interfaces }
  ICaracasAuto = interface;
  ICaracasAutoDisp = dispinterface;

{ Forward declarations: CoClasses }
  CaracasAuto = ICaracasAuto;

{ Dispatch interface for CaracasAuto Object }

  ICaracasAuto = interface(IDispatch)
    ['{F167DCC1-F3F3-11D1-85DB-008048E694E2}']
    function SwitchWakeUp(Ekstenzija: Integer; SwitchOn: WordBool): WordBool; safecall;
    procedure Close; safecall;
  end;

{ DispInterface declaration for Dual Interface ICaracasAuto }

  ICaracasAutoDisp = dispinterface
    ['{F167DCC1-F3F3-11D1-85DB-008048E694E2}']
    function SwitchWakeUp(Ekstenzija: Integer; SwitchOn: WordBool): WordBool; dispid 1;
    procedure Close; dispid 2;
  end;

{ CaracasAutoObject }

  CoCaracasAuto = class
    class function Create: ICaracasAuto;
    class function CreateRemote(const MachineName: string): ICaracasAuto;
  end;



implementation

uses ComObj;

class function CoCaracasAuto.Create: ICaracasAuto;
begin
  Result := CreateComObject(Class_CaracasAuto) as ICaracasAuto;
end;

class function CoCaracasAuto.CreateRemote(const MachineName: string): ICaracasAuto;
begin
  Result := CreateRemoteComObject(MachineName, Class_CaracasAuto) as ICaracasAuto;
end;


end.
