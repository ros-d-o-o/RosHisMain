unit AutoKDE_TLB;

{ This file contains pascal declarations imported from a type library.
  This file will be written during each import or refresh of the type
  library editor.  Changes to this file will be discarded during the
  refresh process. }

{ AutoKDE Library }
{ Version 1.0 }

interface

uses Windows, ActiveX, Classes, Graphics, OleCtrls, StdVCL;

const
  LIBID_AutoKDE: TGUID = '{82807A41-E9B7-11D1-9723-008048EC2944}';

const

{ Component class GUIDs }
  Class_KarticaKDE: TGUID = '{82807A43-E9B7-11D1-9723-008048EC2944}';

type

{ Forward declarations: Interfaces }
  IKarticaKDE = interface;
  IKarticaKDEDisp = dispinterface;

{ Forward declarations: CoClasses }
  KarticaKDE = IKarticaKDE;

{ Dispatch interface for KarticaKDE Object }

  IKarticaKDE = interface(IDispatch)
    ['{82807A42-E9B7-11D1-9723-008048EC2944}']
    function InicializacijaKomunikacije(ComNum, Hitrost, DataBitov, StopBitov, Pariteta: Integer): WordBool; safecall;
    function PrecitajKartico(var SifraOsebja, StKartice: Integer): WordBool; safecall;
    function ZapisiKartico(SifraOsebja, StKartice: Integer): WordBool; safecall;
    function IzvrziKartico: WordBool; safecall;
    function ZadrziKartico: WordBool; safecall;
    function KarticaPrisotna: WordBool; safecall;
    function SetRetry(RetrCount: Integer): WordBool; safecall;
  end;

{ DispInterface declaration for Dual Interface IKarticaKDE }

  IKarticaKDEDisp = dispinterface
    ['{82807A42-E9B7-11D1-9723-008048EC2944}']
    function InicializacijaKomunikacije(ComNum, Hitrost, DataBitov, StopBitov, Pariteta: Integer): WordBool; dispid 1;
    function PrecitajKartico(var SifraOsebja, StKartice: Integer): WordBool; dispid 2;
    function ZapisiKartico(SifraOsebja, StKartice: Integer): WordBool; dispid 3;
    function IzvrziKartico: WordBool; dispid 4;
    function ZadrziKartico: WordBool; dispid 5;
    function KarticaPrisotna: WordBool; dispid 6;
    function SetRetry(RetrCount: Integer): WordBool; dispid 7;
  end;

{ KarticaKDEObject }

  CoKarticaKDE = class
    class function Create: IKarticaKDE;
    class function CreateRemote(const MachineName: string): IKarticaKDE;
  end;



implementation

uses ComObj;

class function CoKarticaKDE.Create: IKarticaKDE;
begin
  Result := CreateComObject(Class_KarticaKDE) as IKarticaKDE;
end;

class function CoKarticaKDE.CreateRemote(const MachineName: string): IKarticaKDE;
begin
  Result := CreateRemoteComObject(MachineName, Class_KarticaKDE) as IKarticaKDE;
end;


end.
