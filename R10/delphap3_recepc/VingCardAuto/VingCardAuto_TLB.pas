unit VingCardAuto_TLB;

{ This file contains pascal declarations imported from a type library.
  This file will be written during each import or refresh of the type
  library editor.  Changes to this file will be discarded during the
  refresh process. }

{ VingCardAuto Library }
{ Version 1.0 }

interface

uses Windows, ActiveX, Classes, Graphics, OleCtrls, StdVCL;

const
  LIBID_VingCardAuto: TGUID = '{6ECE7A21-EE43-11D1-9723-008048EBE01A}';

const

{ Component class GUIDs }
  Class_AutoVingCard: TGUID = '{6ECE7A23-EE43-11D1-9723-008048EBE01A}';

type

{ Forward declarations: Interfaces }
  IAutoVingCard = interface;
  IAutoVingCardDisp = dispinterface;

{ Forward declarations: CoClasses }
  AutoVingCard = IAutoVingCard;

{ Dispatch interface for AutoVingCard Object }

  IAutoVingCard = interface(IDispatch)
    ['{6ECE7A22-EE43-11D1-9723-008048EBE01A}']
    function ObdelajGosta(Komanda: Integer; Prispeli: WordBool; Soba, NewSoba, Prij: Integer; const ImeGosta: WideString; DatumOd, DatumDo: Double; StCard: Integer): Integer; safecall;
    function CitajRezultat(BackData: WordBool; var Ime1, Ime2, Room: WideString; var DatumOd, DatumDo: Double): Integer; safecall;
  end;

{ DispInterface declaration for Dual Interface IAutoVingCard }

  IAutoVingCardDisp = dispinterface
    ['{6ECE7A22-EE43-11D1-9723-008048EBE01A}']
    function ObdelajGosta(Komanda: Integer; Prispeli: WordBool; Soba, NewSoba, Prij: Integer; const ImeGosta: WideString; DatumOd, DatumDo: Double; StCard: Integer): Integer; dispid 1;
    function CitajRezultat(BackData: WordBool; var Ime1, Ime2, Room: WideString; var DatumOd, DatumDo: Double): Integer; dispid 2;
  end;

{ AutoVingCardObject }

  CoAutoVingCard = class
    class function Create: IAutoVingCard;
    class function CreateRemote(const MachineName: string): IAutoVingCard;
  end;



implementation

uses ComObj;

class function CoAutoVingCard.Create: IAutoVingCard;
begin
  Result := CreateComObject(Class_AutoVingCard) as IAutoVingCard;
end;

class function CoAutoVingCard.CreateRemote(const MachineName: string): IAutoVingCard;
begin
  Result := CreateRemoteComObject(MachineName, Class_AutoVingCard) as IAutoVingCard;
end;


end.
