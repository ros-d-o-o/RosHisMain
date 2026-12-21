unit AUtoVingCard;

interface

uses
  ComObj, ActiveX, VingCardAuto_TLB;

type
  TAutoVingCard = class(TAutoObject, IAutoVingCard)
  protected
    function ObdelajGosta(Komanda: Integer; Prispeli: WordBool; Soba, NewSoba,
      Prij: Integer; const ImeGosta: WideString; DatumOd, DatumDo: Double;
      StCard: Integer): Integer; safecall;
    function CitajRezultat(BackData: WordBool; var Ime1, Ime2,
      Room: WideString; var DatumOd, DatumDo: Double): Integer; safecall;
  end;

implementation

uses ComServ,VingCard;

function TAutoVingCard.ObdelajGosta(Komanda: Integer; Prispeli: WordBool;
  Soba, NewSoba, Prij: Integer; const ImeGosta: WideString; DatumOd,
  DatumDo: Double; StCard: Integer): Integer;
begin
  Result := ObdelajGostaPMS_VCS(Komanda,Prispeli,Soba,NewSoba,Prij,ImeGosta,
                              DatumOd,DatumDo,StCard);
end;

function TAutoVingCard.CitajRezultat(BackData: WordBool; var Ime1, Ime2,
  Room: WideString; var DatumOd, DatumDo: Double): Integer;
var
  I1,I2,R : string;
  DOd,DDo : TDateTime;
begin
  Result := VingCard.CitajRezultat(Backdata,I1,I2,R,DOd,DDo);
  Ime1 := I1;
  Ime2 := I2;
  Room := R;
  DatumOd := DOd;
  DatumDo := DDo;
end;

initialization
  TAutoObjectFactory.Create(ComServer, TAutoVingCard, Class_AutoVingCard, ciMultiInstance);
end.
