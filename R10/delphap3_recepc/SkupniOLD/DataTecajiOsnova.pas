unit DataTecajiOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, DB, Wwtable, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TdmTecajiOsnova = class(TdmOsnova)
    sqlTecaji: TFDQuery;
    sqlTecajiNAKUPNI: TFloatField;
    sqlTecajiNAKUPNICEK: TFloatField;
    sqlTecajiSREDNJIBS: TFloatField;
    sqlTecajiPRODAJNI: TFloatField;
    sqlTecajiPRODAJNICEK: TFloatField;
    tblTecaji: TwwTable;
    tblTecajiTECAJNICA_ID: TFloatField;
    tblTecajiVALUTA_ID: TFloatField;
    tblTecajiEM: TFloatField;
    tblTecajiNAK_TEC_EFE: TFloatField;
    tblTecajiNAK_TEC_CEK: TFloatField;
    tblTecajiSRE_TEC: TFloatField;
    tblTecajiPRO_TEC_EFE: TFloatField;
    tblTecajiPRO_TEC_CEK: TFloatField;
    procedure tblTecajiPostError(DataSet: TDataSet; E: EDatabaseError;
      var Action: TDataAction);
    procedure tblTecajiAfterPost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  Function Vrni_tecajTBL(Pomvaluta:Integer;tip:Integer): double;
  function Vrni_tecaj(Pomvaluta:Integer;tip:Integer): double;
  function Vrni_Razmerje(Val1:Integer;Val2:Integer): double;
  function CheckTecaji(Tecajnica : Integer) : Boolean;
  end;

var
  dmTecajiOsnova: TdmTecajiOsnova;

implementation

uses
  DataTecajnicaOsnova, DataValuteOsnova;

{$R *.DFM}

Function TdmTecajiOsnova.vrni_tecaj(Pomvaluta:Integer;tip:Integer): double;
{Funkcija vrne aktualne teèaj v obdobju za posamezno valuto}
var
  StTecajnice : Integer;
begin
  with dmTecajiOsnova do begin
     dmTecajnicaosnova.MaxT.Close;
     dmTecajnicaosnova.MaxT.Open;
     if dmTecajnicaosnova.MaxTMaxt.AsInteger = 0 then
       Result := 0
       { sporocilo }
     else begin
        StTecajnice := dmTecajnicaosnova.MaxTMaxt.AsInteger;
        sqltecaji.Close;
        sqltecaji.params[0].Value:=Sttecajnice;
        sqltecaji.params[1].Value:=pomvaluta;
        sqltecaji.Open;
        case tip of
            1 : Result := sqlTecajiNakupni.AsFloat;
            2 : Result := sqlTecajiNakupniCek.AsFloat;
            3 : Result := sqlTecajiSrednjiBS.AsFloat;
            4 : Result := sqlTecajiProdajni.AsFloat;
            5 : Result := sqlTecajiProdajniCek.AsFloat;
          else  Result:=0
       end
  end;
  end;
end;

Function TdmTecajiOsnova.vrni_razmerje(Val1:Integer;Val2:Integer): double;
{Funkcija vrne aktualne teèaj v obdobju za posamezno valuto}
var
  StTecajnice : Integer;
  Tecaj1, Tecaj2 : Double;
begin
  if Val1 = Val2 then Begin
    Result:=1;
    exit;
  end;
  with dmTecajiOsnova do begin
     dmTecajnicaosnova.MaxT.Close;
     dmTecajnicaosnova.MaxT.Open;
     if dmTecajnicaosnova.MaxTMaxt.AsInteger = 0 then
       Result := 0
     else begin
        StTecajnice := dmTecajnicaosnova.MaxTMaxt.AsInteger;
        sqltecaji.Close;
        sqltecaji.params[0].Value:=Sttecajnice;
        sqltecaji.params[1].Value:=Val1;
        sqltecaji.Open;
        Tecaj1:=sqlTecajiSrednjiBS.AsFloat;
        sqltecaji.Close;
        sqltecaji.params[0].Value:=Sttecajnice;
        sqltecaji.params[1].Value:=Val2;
        sqltecaji.Open;
        Tecaj2:=sqlTecajiSrednjiBS.AsFloat;
        if tecaj2 > 0 then
           Result := tecaj1/tecaj2
        else Result:=1
     End
  end;
end;

Function TdmTecajiOsnova.vrni_tecajTBL(Pomvaluta:Integer;tip:Integer): double;
{Funkcija vrne aktualne teèaj v obdobju za posamezno valuto}
var
  StTecajnice : Integer;
begin
  with dmTecajiOsnova do begin
     dmTecajnicaOsnova.tblTecajnica.cancelrange;
     dmTecajnicaosnova.tblTecajnica.Last;
     if dmTecajnicaosnova.tblTecajnica.BOF then
       Result := 0
       { sporocilo }
     else begin
        StTecajnice := dmTecajnicaosnova.tblTecajnicaTECAJNICA_ID.AsInteger;
        tblTecaji.SetRange([StTecajnice,pomvaluta],[StTecajnice,pomvaluta]);
        if (not tblTecaji.EOF)  then BEGIN
          case tip of
            1 : Result := tblTecajiNAK_TEC_EFE.AsFloat / tblTecajiEM.AsFloat;
            2 : Result := tblTecajiNAK_TEC_CEK.AsFloat / tblTecajiEM.AsFloat;
            3 : Result := tblTecajiSRE_TEC.AsFloat / tblTecajiEM.AsFloat;
            4 : Result := tblTecajiPRO_TEC_EFE.AsFloat / tblTecajiEM.AsFloat;
            5 : Result := tblTecajiPRO_TEC_CEK.AsFloat / tblTecajiEM.AsFloat;
            else Result:=0;
        END;
        end
        else
           Result := 0
        end;
  end;
end;

procedure TdmTecajiOsnova.tblTecajiPostError(DataSet: TDataSet;
  E: EDatabaseError; var Action: TDataAction);
begin
  inherited;
  if (E is EFDDBEngineException) then
     if (E as EFDDBEngineException).Errors[0].ErrorCode = 9729 then  DataSet.Cancel
     else DataSet.Cancel
end;

procedure TdmTecajiOsnova.tblTecajiAfterPost(DataSet: TDataSet);
begin
  inherited;
  {}
end;

function TdmTecajiOsnova.CheckTecaji(Tecajnica : Integer) : Boolean;
{primerja listo valut in vnešenih teèajev ==> izpiše tiste valute, kjer ni vnešenega teèaja}
Begin
if (Tecajnica=0) or (Tecajnica=Null) then Begin
  dmTecajnicaOsnova.tblTecajnica.last;
  Tecajnica:=dmTecajnicaOsnova.tblTecajnicaTecajnica_id.AsInteger;
end;
Result:=True;
with dmValuteOsnova do begin
  tblValute.first;
  while not tblValute.eof do begin
    if not tblTecaji.Locate('TECAJNICA_ID;VALUTA_ID',VarArrayOf([Tecajnica,tblValuteValuta_id.AsInteger]),[]) then
        ShowMessage(tblValuteValuta_id.AsString+' - manjka za teèajnico '+IntToStr(Tecajnica))
    else Result:=False;
    tblValute.next;
  end;    //while
end;    //with
end;    //function
end.
