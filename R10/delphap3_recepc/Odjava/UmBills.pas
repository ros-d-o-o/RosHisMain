unit UmBills;

interface
uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, Dialogs,System.Variants, System.Classes, Soap.XSBuiltIns,Service1,uServiceProvider,Data.FmtBcd;

var
    ws:Service1Soap;
    placiloid:integer;
    mBillsQrInit:string;
//    pCacheID:Integer;
//    mBillsPlacano: Boolean;
//    TransactionID:string;

function mBillsPripravi(placiloznesek:Currency;StevilkaRacuna:Integer;Podrocje:string; var TransactionID:string; var pCacheID:Integer): String;
function mBillsPreveriPlacilo(pCacheID:Integer): String;
Function mBillsNaFurs(const mBillsRacunId:Integer; podrocje:string):string;
Function mBillsStorno(const mBillsRacunId:Integer;pZnesek:Currency;pM_ref:string;Podrocje:string):String;

implementation

Function mBillsStorno(const mBillsRacunId:Integer;pZnesek:Currency;pM_ref:string;Podrocje:string):String;
// brisanje plaèila, storno raèuna
// pM_ref : GIS racplaci.m_ref ; HIS : racuni_PLACILA.STEVILKA
var
  MbillsStornoRequest:MbillsRefundRqTp;
  MbillsStornoOdgovor: MbillsRefundRsTp;
Begin
  if mBillsRacunId>0 then begin
     MbillsStornoRequest:=MbillsRefundRqTp.Create;
     MbillsStornoOdgovor:=MbillsRefundRsTp.Create;
     MbillsStornoRequest.Podrocje:=Podrocje;
//     MbillsStornoRequest.Podrocje:='G';
     MbillsStornoRequest.RacunId:=mBillsRacunId.ToString;
     MbillsStornoRequest.Amount := TXSDecimal.Create;
     MbillsStornoRequest.Amount.AsBcd:=CurrencyToBcd(pZnesek);
     MbillsStornoRequest.TransactionId:=pM_ref;
     MbillsStornoOdgovor:=ws.mbillsRefund(MbillsStornoRequest);
     if MbillsStornoOdgovor.Status<>3 then
        Result:='Napaèen status: '+MbillsStornoOdgovor.fault
     else
     if MbillsStornoOdgovor.fault<>'' then
        Result:=MbillsStornoOdgovor.fault;

  end;
End;

Function mBillsNaFurs(const mBillsRacunId:Integer; podrocje:string):string;
// klièemo pri zakljuèku/izpisu raèuna
var
  MbillsFursRequest:MbillsFursRqTp;
  MbillsFursOdgovor: MbillsFursRsTp;
Begin
  if mBillsRacunId>0 then begin
     MbillsFursRequest:=MbillsFursRqTp.Create;
     MbillsFursOdgovor:=MbillsFursRsTp.Create;
     MbillsFursRequest.Podrocje:=podrocje;
//     MbillsFursRequest.Podrocje:='G';
     MbillsFursRequest.RacunId:=IntToStr(mBillsRacunId);
     MbillsFursOdgovor:=ws.mbillsFurs(MbillsFursRequest);
     result:=MbillsFursOdgovor.fault;
  end;
End;


function mBillsPripravi(placiloznesek:Currency;StevilkaRacuna:Integer;Podrocje:string; var TransactionID:string; var pCacheID:Integer): String;
// TransactionID - vpišemo v bazo, da lahko storniramo etc.
// pCacheId - s tem klièem preveri plaèilo za transakcijo
// podrocje 'H' - his, 'G' - gis
var
 Mbillsodgovor:MbillsSaleRsTp;
 mBillsParam:MbillsSaleRqTp;
Begin
//  ws:=GetService1Soap;
//  pCacheID:=0;
//  TransactionID:='';
  Mbillsodgovor:=MbillsSaleRsTp.Create;
  mBillsParam:=MbillsSaleRqTp.Create;
  mBillsParam.Podrocje:=Podrocje;
  mBillsParam.RacunId:=IntToStr(StevilkaRacuna);
  mBillsParam.Amount := TXSDecimal.Create;
  mBillsParam.Amount.AsBcd:=CurrencyToBcd(placiloznesek);
  Mbillsodgovor:=uServiceProvider.ClientSvc.Service.mbillsSale(mBillsParam);
  if Mbillsodgovor.fault='' then Begin
     mBillsQrInit:=Mbillsodgovor.QrVsebina;
     TransactionID:=Mbillsodgovor.TransactionId;
     pCacheID:=Mbillsodgovor.CacheId;
  end;
  Result:=Mbillsodgovor.fault;
End;

function mBillsPreveriPlacilo(pCacheID:Integer): String;
var
mojstatus: MbillsGetStatusRsTp;
mojrequest: MbillsGetStatusRqTp;
Begin
mojrequest:=MbillsGetStatusRqTp.Create;
mojrequest.CacheId:=pCacheID;
mojstatus:=MbillsGetStatusRsTp.create;
mojstatus:=ws.mbillsGetStatus(mojrequest);
if mojstatus.fault='' then Begin
  if mojstatus.Status<>3 then begin
    Result:='Napaèen status plaèila: '+IntToStr(mojstatus.Status);
  end
  else
    Result:='OK';
End
else
  Result:=mojstatus.fault;
End;


end.
