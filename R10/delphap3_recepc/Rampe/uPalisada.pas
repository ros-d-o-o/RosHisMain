unit uPalisada;

interface
uses
  System.SysUtils, System.Variants, System.Classes, Service1,uServiceProvider,Soap.XSBuiltIns;

var
    ws: Service1Soap;
    odgovorWS: ResponseType;
    requestWS:PalisadaReservationTp;

Function  RosPalisadaReservation(mojrq:PalisadaReservationTp):Boolean;
Function  RosPalisadaDelete(const pReservation:String):Boolean;

Function  RosTensorReservation(mojrq:TensorReservationTp; url:string):Boolean;
Function  RosTensorDelete(const pReservation:String; obrat,storitev:integer):Boolean;


implementation

uses
  DataSQL, StrFunc;


Function  RosPalisadaReservation(mojrq:PalisadaReservationTp):Boolean;
Begin
  try
//   if ws=nil then
//     ws:=GetService1Soap;
   odgovorWS:=uServiceProvider.ClientSvc.Service.PalisadaReservation(mojrq);
   if (odgovorWS.fault='') and (odgovorWS.data1='200') then
      Result:=true
   else
      Result:=false
  finally
  end;


End;

Function RosPalisadaDelete(const pReservation:String):Boolean;
Begin
  try
//   if ws=nil then
//     ws:=GetService1Soap;
   odgovorWS:=uServiceProvider.ClientSvc.Service.PalisadaDelete(pReservation);
   if (odgovorWS.fault='') and (odgovorWS.data1='204') then
      Result:=true
   else
      Result:=false
  finally
  end;
End;


(*
PalisadaReservationTp

  published
    property reservation:            string         Index (IS_OPTN) read Freservation write Setreservation stored reservation_Specified;
    property parcel_number:          string         Index (IS_OPTN) read Fparcel_number write Setparcel_number stored parcel_number_Specified;
    property room_number:            string         Index (IS_OPTN) read Froom_number write Setroom_number stored room_number_Specified;
    property registration_numbers:   ArrayOfString  Index (IS_OPTN) read Fregistration_numbers write Setregistration_numbers stored registration_numbers_Specified;
    property restriction_start_time: string         Index (IS_OPTN) read Frestriction_start_time write Setrestriction_start_time stored restriction_start_time_Specified;
    property restriction_end_time:   string         Index (IS_OPTN) read Frestriction_end_time write Setrestriction_end_time stored restriction_end_time_Specified;
    property property_id:            string         Index (IS_OPTN) read Fproperty_id write Setproperty_id stored property_id_Specified;
  end;

    function  PalisadaReservation(const rq: PalisadaReservationTp): ResponseType; stdcall;
    function  PalisadaDelete(const reservation: string): ResponseType; stdcall;


  published
    property data1:   string         Index (IS_OPTN) read Fdata1 write Setdata1 stored data1_Specified;
    property data2:   string         Index (IS_OPTN) read Fdata2 write Setdata2 stored data2_Specified;
    property fault:   string         Index (IS_OPTN) read Ffault write Setfault stored fault_Specified;
    property strings: ArrayOfString  Index (IS_OPTN) read Fstrings write Setstrings stored strings_Specified;
  end;

*)


Function  RosTensorReservation(mojrq:TensorReservationTp; url:string):Boolean;
Begin
  try
//   if ws=nil then
//     ws:=GetService1Soap;
   if url='' then
     odgovorWS:=uServiceProvider.ClientSvc.Service.TensorReservation(mojrq)
   else
     odgovorWS:=uServiceProvider.ClientSvc.Service.TensorReservation2(mojrq, url);
   if (odgovorWS.fault='') and (odgovorWS.data1='200') then
      Result:=true
   else
      Result:=false
  finally
  end;


End;

Function RosTensorDelete(const pReservation:String; obrat,storitev:integer):Boolean;
var
  url : string;
Begin
  try
//   if ws=nil then
//     ws:=GetService1Soap;

    url := '';
    dmsql.query('select OBRAT_ID, LOKACIJA_ID, URL from OBRAT_RAMPE where OBRAT_ID='+IntToStr(Obrat)+' and STORITEV_ID='+IntToStr(storitev),'DBRECEPC');
    if not dmsql.Prazno then begin
      if dmsql.sql.fieldbyname('URL').AsString<>'' then
        url := dmsql.sql.fieldbyname('URL').AsString;
    end;

   if url='' then
     odgovorWS:=uServiceProvider.ClientSvc.Service.TensorDelete(pReservation)
   else
     odgovorWS:=uServiceProvider.ClientSvc.Service.TensorDelete2(pReservation, url);
   if (odgovorWS.fault='') and (odgovorWS.data1='204') then
      Result:=true
   else
      Result:=false
  finally
  end;
End;




end.
