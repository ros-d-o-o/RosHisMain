unit uSixPayment;

interface
uses
  Classes,System.SysUtils, System.StrUtils,System.Types, Soap.XSBuiltIns,Data.FmtBcd,Service1,uServiceProvider,Globals, Global_params,System.JSON;

//   TekociObrat         : Integer=1;
//   TekocaOseba         : Integer=0;

Type
 TsixResponse = record
  Amount : string;
  AmountTip : string;
  TransRef : string;
  TransSeq : string;
  AcqId : string;
  TrmTransRef : string;
  AcqTransRef : string;
  SixTrxRefNum : string;
  CardNumberPrintable : string;
  BrandName : string;
  TenderName : string;
  Aid : string;
  MerchantReceipt : string;
  CardholderReceipt : string;
end;


type
  TkkPlacilo = record
    TerminalId: String;
    PosId: string;
    UserID: integer;
    Znesek: Currency;
    Napitinina :Currency;
    Slip:String; // za output
    Balance:string; // za output
    OdgOK: String;
    OdgOKfull:string;
    OdgFault: String;
    TransType: String; // Purchase, Reversal, Credit, Reservation, AdjustReservation, CancelReservation, PurchaseReservation
    transSeq: String;  // referenca za reversal
    NazivKartice:String;
    StKartice:String;
    Racun_id:Integer;
    Pozicija_id:Integer;
    Kupec_id:Integer;
    AcqTransRef:String;
    applicationIdentifier:String;
    acqreference:String;
    AcqId_AUTHNUMBER:STRING;
    cardnumber:string;
    jsonOdg:String;
  end;

var
 TekocePlacilo:TkkPlacilo;
 ws:Service1Soap;


Procedure InitPlacilo(pData:TkkPlacilo);
Function OdjaviTerminal(var pData:TkkPlacilo):Boolean;
Function IzvediLogin(var pData:TkkPlacilo):Boolean;
Function StatusTerminal(var pData:TkkPlacilo):String;
function IzvediTransakcijo(var pData:TkkPlacilo):Boolean;
function IzvediPlacilo(var pData:TkkPlacilo):Boolean;
function IzvediObracun(var pData:TkkPlacilo):Boolean;
//function IzvediPlaciloSA(var pData:TkkPlacilo):Boolean;
//function IzvediObracunSA(var pData:TkkPlacilo):Boolean;
function IzvediLogout(var pData:TkkPlacilo):Boolean;
function IzvediDeActivate(var pData:TkkPlacilo):Boolean;
function IzvediActivate(var pData:TkkPlacilo):Boolean;


Function IzvediTerminalConnect(var pData:TkkPlacilo):Boolean;
Function IzvediTerminalDisConnect(var pData:TkkPlacilo):Boolean;
Function IzvediTerminalCreate(var pData:TkkPlacilo):Boolean;

Function PripraviDelovniDan(var pData:TkkPlacilo):Boolean;
Function ZakljuciDelovniDan(var pData:TkkPlacilo):Boolean;

function TransactionStatus(const pSixTerminalIdIP,pSixPosId:string):String;
Procedure InitSixResponse(var pData:TsixResponse);
function JsonTo(pJson:string):TsixResponse;



implementation


function IzvediLogout(var pData:TkkPlacilo):Boolean;
var
 odg:ResponseType;
begin
  Result:=False;
//  odg:=ws.SixLogout(pData.TerminalId,pData.PosId);
  if odg.fault<>'' then Begin
    pData.OdgFault:=pData.OdgFault+'/SixLogout: '+odg.fault;
    Result:=False;
  End
  else
    Result:=True;
end;

function IzvediActivate(var pData:TkkPlacilo):Boolean;
var
 odg:ResponseType;
begin
  Result:=False;
//  odg:=ws.SixActivate(pData.TerminalId,pData.PosId);
  if odg.fault<>'' then Begin
    pData.OdgFault:=pData.OdgFault+'/SixAtivate: '+odg.fault;
    Result:=False;
  End
  else
    Result:=True;
end;


function IzvediDeActivate(var pData:TkkPlacilo):Boolean;
var
 odg:ResponseType;
begin
  Result:=False;
//  odg:=ws.SixDeactivate(pData.TerminalId,pData.PosId);
  if odg.fault<>'' then Begin
    pData.OdgFault:=pData.OdgFault+'/SixDeactivate: '+odg.fault;
    Result:=False;
  End
  else
    Result:=True;
end;

Function ZakljuciDelovniDan(var pData:TkkPlacilo):Boolean;
Begin
 Result:=False;
 if IzvediLogout(pData) then
    if IzvediDeActivate(pData) then
     if IzvediTerminalDisConnect(pData) then
        Result:=True;
End;

Function PripraviDelovniDan(var pData:TkkPlacilo):Boolean;
Begin
 Result:=False;
 if IzvediTerminalCreate(pData) then Begin
   if IzvediTerminalConnect(pData) then begin // connect
     if IzvediLogin(pData) then begin //TerminalConnect
       Result:=True;
     end; // pripraviterminal = login
   end; //TerminalConnect
 End;

End;

Function OdjaviTerminal(var pData:TkkPlacilo):Boolean;
var
 odg:ResponseType;
Begin
  Result:=True;
  if ws<>nil then begin
      if (StatusTerminal(pData)<>'') or (StatusTerminal(pData)='ERROR') then begin
//      odg:=ws.SixDispose(pData.terminalId, pData.posId);
      if odg.fault<>'' then
        Result:=False
      else
        pData.OdgFault:=pData.OdgFault+'/SixDispose: '+odg.fault;
    end;
  end;

End;

Function IzvediTerminalCreate(var pData:TkkPlacilo):Boolean;
var
 odg:ResponseType;
begin
 result:=False;
// odg:=ws.SixDispose(pData.terminalId, pData.posId);
 if odg.fault='' then
//    result:=True
 else
   pData.OdgFault:=pData.OdgFault+'/Dispose: '+odg.fault;
// odg:=ws.SixCreate(pData.terminalId, pData.posId);
 if odg.fault='' then
    result:=True
 else
   pData.OdgFault:=pData.OdgFault+'/Login: '+odg.fault;
end;

Function IzvediTerminalDisConnect(var pData:TkkPlacilo):Boolean;
 var
 odg:ResponseType;
begin
 result:=False;
// odg:=ws.SixDisconnect(pData.terminalId, pData.posId);
 if odg.fault='' then
    result:=True
 else
  pData.OdgFault:=pData.OdgFault+'/SixDisconnect: '+odg.fault;
end;

Function IzvediTerminalConnect(var pData:TkkPlacilo):Boolean;
var
 odg:ResponseType;
begin
 result:=False;
// if ws=nil then
//    ws:=GetService1Soap;
// odg:=ws.SixCreate(pData.terminalId, pData.posId);
// if odg.fault='' then
//    result:=True
// else
//   pData.OdgFault:=pData.OdgFault+'/Login: '+odg.fault;
// odg:=ws.SixConnect(pData.terminalId, pData.posId);
 if odg.fault='' then
    result:=True
 else
  pData.OdgFault:=pData.OdgFault+'/SixConnect: '+odg.fault;
end;


function IzvediLogin(var pData:TkkPlacilo):Boolean;
var
 odg:ResponseType;
begin
 result:=False;
// odg:=ws.SixLogin(pData.terminalId, pData.posId);
 if odg.fault='' then
    result:=True
 else
  pData.OdgFault:=pData.OdgFault+'/SixLogin: '+odg.fault;
end;

function StatusTerminal(var pData:TkkPlacilo):String;
var
 odg:ResponseType;
 i:Integer;
 poms:string;
begin
 result:='';
// odg:=ws.SixTerminalStatus(pData.terminalId, pData.posId);
 if odg.fault='' then begin
   for I := Low(odg.strings) to High(odg.strings) do
     poms:=poms+odg.strings[i];
   if poms.contains('ConnectionStatus=LoggedIn') then
      result:='LOGIN';
   if poms.contains('ConnectionStatus=LoggedOut') then
      result:='LOGOUT';
 end
 else begin
    Result:='ERROR';
    pData.OdgFault:=pData.OdgFault+'/Status: '+odg.fault;
 end;
end;


function IzvediObracun(var pData:TkkPlacilo):Boolean;
var
 odg:ResponseType;
 i:Integer;
begin
 odg:=uServiceProvider.ClientSvc.Service.SixBalance(TekociObrat,TekocaOseba,pData.terminalId, pData.posId,pdata.UserID);
 if odg.fault='' then begin
 for I := Low(odg.strings) to High(odg.strings) do  Begin
    pData.OdgOK:=pData.OdgOK+odg.strings[i];
    Result:=true;
 End;
 end
 else Begin
  pData.OdgFault:=pData.OdgFault+'/'+odg.fault;
  Result:=False;
 End;
end;

//function IzvediObracunSA(var pData:TkkPlacilo):Boolean;
//var
// odg:ResponseType;
// i:Integer;
//begin
// if ws=nil then
//   ws:=GetService1Soap;
// odg:=ws.SixBalance(TekociObrat,TekocaOseba,pData.terminalId, pData.posId,pdata.UserID);
//// odg:=ws.SixBalanceSA(pData.terminalId, pData.posId,pdata.UserID);
// if odg.fault='' then begin
// for I := Low(odg.strings) to High(odg.strings) do  Begin
//    pData.OdgOK:=pData.OdgOK+odg.strings[i];
//    Result:=true;
// End;
// end
// else Begin
//  pData.OdgFault:=pData.OdgFault+'/'+odg.fault;
//  Result:=False;
// End;
//end;

//function IzvediPlaciloSA(var pData:TkkPlacilo):Boolean;
//var
// odg:ResponseType;
// i:integer;
// znesekT:TXSdecimal;
// pomarrays: TStringDynArray;
//begin
// if ws=nil then
//    ws:=GetService1Soap;
//  result:=False;
//
//// dodana kontrola
// if (pData. TerminalId='')  or (pData. PosId='') or (pData. UserID=0) then
//   exit;
//
//
//  try
//     znesekT:=TXSdecimal.create;
//     znesekT.AsBcd:=Currencytobcd(pData.Znesek);
//     odg:=ws.SixTransactionSA(pData.TransType, pData.terminalId,pData.PosId,pData.UserID,znesekT,pdata.transSeq,pdata.AcqTransRef);
//     if odg.fault='' then begin
//       result:=True;
//       result:=True;
//       try
//       if odg.data2<>'' then begin
//       pomarrays:=SplitString(odg.data2, '; '); //odg.data2='104;XXXXXXXXXXXX5240;VISA'
//       pData.transSeq:=pomarrays[0];  // za reverse storno (zadnja transakcija)
//       pData.StKartice:=pomarrays[1]; // za izpis št kartice
//       pData.NazivKartice:=pomarrays[2]; // za iskanje partnerja
//       pData.AcqTransRef:=pomarrays[3]; // referenca za rezervacijo
//       for I := Low(odg.strings) to High(odg.strings) do begin
//         pData.OdgOKfull:=pData.OdgOKfull+odg.strings[i];
//       end;
//       if Length(odg.strings[1])>0 then
//         pData.OdgOK:=odg.strings[1];  // to je za stranko
//       end;
//       except
//         pData.OdgFault:='Exception odg2';
//       end;
//     end
//     else
//       pData.OdgFault:=pData.OdgFault+'/'+odg.fault;
//  except
//  end;
//
//end;

function ExtractText(const Str: string; const Delim1, Delim2: string): string;
var
  pos1, pos2: integer;
begin
// 13 mest
  result := '';
  pos1 := Pos(Delim1, Str);
  if pos1 > 0 then begin
//    pos2 := PosEx(Delim2, Str, pos1+1);
    pos2 := PosEx(Delim2, Str, pos1+1);
    if pos2 > 0 then
      result := Copy(Str, pos1 + 13, pos2 - pos1 - 13);
//      result := Copy(Str, pos1 + 1, pos2 - pos1 - 1);
  end;
end;

(*
Purchase
Credit
Reversal
*)
function IzvediTransakcijo(var pData:TkkPlacilo):Boolean;
var
 odg:ResponseType;
 i,pomi:integer;
 znesekT:TXSdecimal;
 poms:string;
 pomarrays: TStringDynArray;
// ReqEma: SetSlipEmaRqTp;
 OdgEma:ResponseType;
 odgCheck:ResponseType;
 pomOdgResult:String;
 SixJson:TsixResponse;
begin
  result:=False;
  try
     pData.OdgFault:='';
     pData.OdgOKfull:='';
     znesekT:=TXSdecimal.create;
     znesekT.AsBcd:=Currencytobcd(pData.Znesek);
     if not Six2Active_prm then begin
     odg:=uServiceProvider.ClientSvc.Service.SixTransaction(TekociObrat,TekocaOseba,pData.TransType, pData.terminalId,pData.PosId,pData.UserID,znesekT,pdata.transSeq,pdata.AcqTransRef,pdata.Racun_id.ToString);
     pomOdgResult:=odg.fault;
     if odg.fault='' then begin
       if odg.data1='ok' then
         result:=True;
       pData.kupec_id:=9999;
       try
       if odg.data2<>'' then begin
       pomarrays:=SplitString(odg.data2, '; '); //odg.data2='104;XXXXXXXXXXXX5240;VISA'
       pData.transSeq:=pomarrays[0];  // za reverse storno (zadnja transakcija)
       pData.StKartice:=pomarrays[1]; // za izpis št kartice
       pData.NazivKartice:=pomarrays[2]; // za iskanje partnerja
       pData.AcqTransRef:=pomarrays[3]; // referenca za rezervacijo
//       if (pData.NazivKartice<>'') or (pdata.AcqTransRef<>'') then
//          pData.kupec_id:=9999
//       else
//          pData.kupec_id:=0;
       for I := Low(odg.strings) to High(odg.strings) do begin
         pData.OdgOKfull:=pData.OdgOKfull+odg.strings[i];
       end;
       if Length(odg.strings[1])>0 then
         pData.OdgOK:=odg.strings[1];  // to je za stranko
       end;
       except
         pData.OdgFault:='Exception odg2';
       end;
     end
     else
       pData.OdgFault:=pData.OdgFault+'/'+odg.fault;
     end
     else begin // Six2Active_prm
        odg:=uServiceProvider.ClientSvc.Service.Six2Transaction(TekociObrat,TekocaOseba,pData.TransType, pData.terminalId,pData.PosId,pData.UserID,znesekT,pdata.transSeq,pdata.AcqTransRef,pdata.Racun_id.ToString);
        pomOdgResult:=odg.fault;
        if odg.fault<>'' then begin
          pomOdgResult:=' Napaka '+odg.fault;
          if odg.fault.Contains('terminal lost') or odg.fault.Contains('No common')  or odg.fault.Contains('terminal failed') or odg.fault.Contains('ApiConnectFailTerminal')
          or odg.fault.Contains('Communication failure') or odg.fault.Contains('ApiConnectionLostTerminal')   or odg.fault.Contains('CommunicationFailure')
           or odg.fault.Contains('failure') or odg.fault.Contains('Failure') or odg.fault.Contains('Busy')
          then Begin
             odgCheck:=uServiceProvider.ClientSvc.Service.Six2Cancel(SixTerminalIdIP,SixPosId,true,true); // trenutno ven 12.11.2024
             odgCheck:=uServiceProvider.ClientSvc.Service.Six2DisposeTerminal(SixTerminalIdIP,SixPosId); // trenutno ven 12.11.2024
          end;
        end;
       if pomOdgResult='' then begin
       if odg.data1='ok' then
         result:=True
       else Begin
         pData.OdgFault:='Napaka Data1';
       End;
//       pData.kupec_id:=0;
       try
         if Six2Active_prm then Begin
            if odg.data2<>'' then Begin
              pData.jsonOdg:=odg.data2; // json odgovor ki vsebuje vse podatke ...
              InitSixResponse(SixJson);
              SixJson:=JsonTo(pData.jsonOdg);  // prehodno za test 26.09.2024
              pData.transSeq:=SixJson.TransSeq;  // za reverse storno (zadnja transakcija)
              pData.StKartice:=SixJson.CardNumberPrintable; // za izpis št kartice
              pData.NazivKartice:=SixJson.BrandName; // za iskanje partnerja
              pData.AcqTransRef:=SixJson.AcqTransRef; // referenca za rezervacijo
              pData.OdgOK:=SixJson.CardholderReceipt;
              pData.OdgOKfull:=SixJson.MerchantReceipt;
              TryStrToCurr(SixJson.AmountTip,pData.Napitinina);
              if (pData.TransType<>'Reversal')  and (pData.TransType<>'Credit') then
                pData.Napitinina:=pData.Napitinina/100;
              TryStrToCurr(SixJson.Amount,pData.Znesek);
              pData.Znesek:=pData.Znesek/100;
//              pData.Napitinina:=StrToCurr(SixJson.AmountTip)/100;
//              pData.Znesek:=StrToCurr(SixJson.Amount)/100;
            end
            else begin
              pData.OdgFault:='Napaka Data2 prazno !';
            end;
         end;

       except
         pData.OdgFault:='Exception odg2';
       end;

     end;
     end;
//
  except
  end;;
end;


function IzvediPlacilo(var pData:TkkPlacilo):Boolean;
var
 odg:ResponseType;
 i:integer;
 znesekT:TXSdecimal;
 Dalje:Boolean;
begin
 Dalje:=True;
  result:=False;
//  if StatusTerminal(pData)<>'LOGIN' then
//     if PripraviTerminal(pData) then
//        Dalje:=True
//     else
//        Dalje:=False;
  if Dalje then begin
  try
//   odg:=ws.SixActivate(pData.terminalId, pData.posId);
//   if odg.fault='' then begin

    if IzvediActivate(pData) then Begin
     znesekT:=TXSdecimal.create;
     znesekT.AsBcd:=Currencytobcd(pData.Znesek);
//     odg:=ws.SixTransaction(pData.TransType, pData.terminalId,pData.PosId,pData.UserID,znesekT,pdata.transSeq,pdata.AcqTransRef);
     if odg.fault='' then begin
       result:=True;
//       for I := Low(odg.strings) to High(odg.strings) do begin
       for I := Low(odg.strings) to low(odg.strings) do begin
         pData.OdgOK:=pData.OdgOK+odg.strings[i];
//         pData.OdgOK:=pData.OdgOK+'/'+odg.strings[i];
       end;
     end
     else
       pData.OdgFault:=pData.OdgFault+'/'+odg.fault;
//     odg:=ws.SixDeactivate(pData.terminalId,pData.PosId);
     if odg.fault<>'' then
       pData.OdgFault:=pData.OdgFault+'/'+odg.fault;
   end
   else
     pData.OdgFault:=pData.OdgFault+'/'+odg.fault;
  except
  end;
  end
  else
    Result:=False;

end;

Procedure InitPlacilo(pData:TkkPlacilo);
Begin
//    TerminalId: String;
//    PosId: string;
//    UserID: integer;
    pData.TerminalId:=SixTerminalIdIP; // Globals
    pData.PosId:=SixPosId;// Globals
    if SIXUSERID<>0 then
       pData.UserID:=SixUserId
    else
       pData.UserID:=TekocaOseba;


    pData.Znesek:=0;
    pData.Napitinina:=0;
    pData.Slip:=''; // za output
    pData.Balance:=''; // za output
    pData.OdgOK:= '';
    pData.OdgOKfull:='';
    pData.OdgFault:= '';
    pData.TransType:= ''; // Purchase, Reversal, Credit, Reservation, AdjustReservation, CancelReservation, PurchaseReservation
    pData.transSeq:= '';  // referenca za reversal
    pData.NazivKartice:='';
    pData.StKartice:='';
    pData.Racun_id:=0;
    pData.Pozicija_id:=0;
    pData.Kupec_id:=-1;
    pData.AcqTransRef:='';
    pData.cardnumber:='';
    pData.jsonOdg:='';

End;

Procedure InitSixResponse(var pData:TsixResponse);
Begin
  pData.Amount:='';
  pData.AmountTip:='';
  pData.TransRef:='';
  pData.TransSeq:='';
  pData.AcqId:='';
  pData.TrmTransRef:='';
  pData.AcqTransRef:='';
  pData.SixTrxRefNum:='';
  pData.CardNumberPrintable:='';
  pData.BrandName:='';
  pData.TenderName:='';
  pData.Aid:='';
  pData.MerchantReceipt:='';
  pData.CardholderReceipt:='';
End;
function JsonTo(pJson:string):TsixResponse;
var
 JsonObject: TJSONObject;
 testnull:string;
Begin
if pJson='' then
   exit;

try
  JsonObject := TJSONObject.ParseJSONValue(pJson) as TJSONObject;
  if JsonObject.GetValue('Amount')<>nil then
    Result.Amount:=JsonObject.GetValue('Amount').GetValue<string>('Value');
  if (JsonObject.GetValue('AmountTip')<>nil) then
     if (JsonObject.GetValue('AmountTip').Value<>'null') then
      Result.AmountTip:=JsonObject.GetValue('AmountTip').GetValue<string>('Value');

  if (JsonObject.GetValue('TransactionInformation')<>nil) then begin
    if (JsonObject.GetValue('TransactionInformation').Value<>'null') then  Begin
      Result.TransRef:=JsonObject.GetValue('TransactionInformation').GetValue<string>('TransRef');
      Result.TransSeq:=JsonObject.GetValue('TransactionInformation').GetValue<string>('TransSeq');
      Result.AcqId:=JsonObject.GetValue('TransactionInformation').GetValue<string>('AcqId');
      Result.TrmTransRef:=JsonObject.GetValue('TransactionInformation').GetValue<string>('TrmTransRef');
      Result.AcqTransRef:=JsonObject.GetValue('TransactionInformation').GetValue<string>('AcqTransRef');
      Result.SixTrxRefNum:=JsonObject.GetValue('TransactionInformation').GetValue<string>('SixTrxRefNum');
      testnull:=JsonObject.GetValue('TransactionInformation').GetValue<string>('OmnichannelPaymentId');
    End;
  end;

  if (JsonObject.GetValue('CardData')<>nil) then Begin
    if (JsonObject.GetValue('CardData').Value<>'null') then  Begin
      Result.CardNumberPrintable:=JsonObject.GetValue('CardData').GetValue<string>('CardNumberPrintable');
      Result.BrandName:=JsonObject.GetValue('CardData').GetValue<string>('BrandName');
      Result.TenderName:=JsonObject.GetValue('CardData').GetValue<string>('TenderName');
      Result.Aid:=JsonObject.GetValue('CardData').GetValue<string>('Aid');
    End;
  End;


  if (JsonObject.GetValue('PrintData')<>nil) then Begin
    if (JsonObject.GetValue('CardData').Value<>'null') then  Begin
      Result.MerchantReceipt:=JsonObject.GetValue('PrintData').GetValue<string>('MerchantReceipt');
      Result.CardholderReceipt:=JsonObject.GetValue('PrintData').GetValue<string>('CardholderReceipt');
    End;
  End;

finally
    JsonObject.Free;
end;
End;

Function TransactionStatus(const pSixTerminalIdIP,pSixPosId:string):String;
var
  odg:ResponseType;
  JsonObject: TJSONObject;
  pomint:integer;
Begin
try
   if not Six2Active_prm then begin
      Result:='IDLE';
      exit;
   end;
   odg:=uServiceProvider.ClientSvc.Service.Six2TerminalStatus(pSixTerminalIdIP,pSixPosId);
   if odg.fault='' then begin
      if odg.data2<>'' then begin
        try
          JsonObject := TJSONObject.ParseJSONValue(odg.data2) as TJSONObject;
          if JsonObject.GetValue('TransactionStatus')<>nil then Begin
            Result:=JsonObject.GetValue('TransactionStatus').ToString;
            TryStrToInt(Result,pomint);
            CASE pomint OF
//             1: Result:='BUSY';
             2: Result:='IDLE';
             ELSE
               Result:=Result + ' Napaka ' +JsonObject.GetValue('DisplayContent').ToString;       // DisplayContent
            end;
          end;
        finally
            JsonObject.Free;
        end;
      end;
   end
   else
     Result:=odg.fault;
except
  Result:='Napaka exception ';
end;
(*
  public enum TransactionStatus {
    Unknown = 0,
    Busy = 1,
    Idle = 2,
    WaitForCard = 3,
    ReadingCard = 4,
    ApplicationSelection = 5,
    WaitForProceed = 6,
    DccSelection = 7,
    EnterTip = 8,
    PinEntry = 9,
    SignatureCapture = 10,
    Processing = 11,
    WaitForCommit = 12,
    AccountSelection = 13
  }

*)
End;

end.
