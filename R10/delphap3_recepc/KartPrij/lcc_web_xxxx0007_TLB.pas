unit lcc_web_xxxx0007_TLB;

{ This file contains pascal declarations imported from a type library.
  This file will be written during each import or refresh of the type
  library editor.  Changes to this file will be discarded during the
  refresh process. }

{ lcc_web_xxxx0007 Library }
{ Version 1.0 }

interface

uses Windows,Variants, ActiveX, Classes, Graphics, OleCtrls, StdVCL;

const
  LIBID_lcc_web_xxxx0007: TGUID = '{4CE39495-913E-4368-8226-F8941385F49F}';

const

{ Component class GUIDs }
  Class_LCCxxxx0007: TGUID = '{978BC233-0F0B-4552-B44A-582D900AFEF1}';

type

{ Forward declarations: Interfaces }
  ILCCxxxx0007 = interface;
  ILCCxxxx0007Disp = dispinterface;

{ Forward declarations: CoClasses }
  LCCxxxx0007 = ILCCxxxx0007;

{ Dispatch interface for LCCxxxx0007 Object }

  ILCCxxxx0007 = interface(IDispatch)
    ['{751BA8B8-01FC-44DB-ACC5-22E7063A36AF}']
    function Get_Server: WideString; safecall;
    procedure Set_Server(const Value: WideString); safecall;
    function Insert(Card: Integer): WordBool; safecall;
    function Delete(Card: Integer): WordBool; safecall;
    function Query: WordBool; safecall;
    function Get_Count: Integer; safecall;
    function Item(Index: Integer; out Card: Integer; out DateTime: TDateTime): WordBool; safecall;
    procedure Login(ParentWindow: Integer); safecall;
    property Server: WideString read Get_Server write Set_Server;
    property Count: Integer read Get_Count;
  end;

{ DispInterface declaration for Dual Interface ILCCxxxx0007 }

  ILCCxxxx0007Disp = dispinterface
    ['{751BA8B8-01FC-44DB-ACC5-22E7063A36AF}']
    property Server: WideString dispid 201;
    function Insert(Card: Integer): WordBool; dispid 202;
    function Delete(Card: Integer): WordBool; dispid 203;
    function Query: WordBool; dispid 204;
    property Count: Integer readonly dispid 205;
    function Item(Index: Integer; out Card: Integer; out DateTime: TDateTime): WordBool; dispid 206;
    procedure Login(ParentWindow: Integer); dispid 207;
  end;

{ LCCxxxx0007 Object }

  CoLCCxxxx0007 = class
    class function Create: ILCCxxxx0007;
    class function CreateRemote(const MachineName: string): ILCCxxxx0007;
  end;



implementation

uses ComObj;

class function CoLCCxxxx0007.Create: ILCCxxxx0007;
begin
  Result := CreateComObject(Class_LCCxxxx0007) as ILCCxxxx0007;
end;

class function CoLCCxxxx0007.CreateRemote(const MachineName: string): ILCCxxxx0007;
begin
  Result := CreateRemoteComObject(MachineName, Class_LCCxxxx0007) as ILCCxxxx0007;
end;


end.
