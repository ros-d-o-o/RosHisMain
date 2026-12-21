// ************************************************************************ //
// The types declared in this file were generated from data read from the
// WSDL File described below:
// WSDL     : C:\r10\delphap3_recepc\lib\service1.wsdl
//  >Import : C:\r10\delphap3_recepc\lib\service1.wsdl>0
//  >Import : C:\r10\delphap3_recepc\lib\service1.wsdl>1
//  >Import : C:\r10\delphap3_recepc\lib\service1.wsdl>2
//  >Import : C:\r10\delphap3_recepc\lib\service1.wsdl>3
//  >Import : C:\r10\delphap3_recepc\lib\service1.wsdl>4
// (14.04.2026 19:50:30 - - $Rev: 108085 $)
// ************************************************************************ //

unit service1;

interface

uses Soap.InvokeRegistry, Soap.SOAPHTTPClient, System.Types, Soap.XSBuiltIns;

const
  IS_OPTN = $0001;
  IS_UNBD = $0002;
  IS_NLBL = $0004;
  IS_REF  = $0080;


type

  // ************************************************************************ //
  // The following types, referred to in the WSDL document are not being represented
  // in this file. They are either aliases[@] of other types represented or were referred
  // to but never[!] declared in the document. The types from the latter category
  // typically map to predefined/known XML or Embarcadero types; however, they could also
  // indicate incorrect WSDL documents that failed to declare or import a schema type.
  // ************************************************************************ //
  // !:boolean         - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:string          - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:date            - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:decimal         - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:dateTime        - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:base64Binary    - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:int             - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:unsignedLong    - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:unsignedByte    - "http://www.w3.org/2001/XMLSchema"[Gbl]

  FacilitySiReservationRqTp = class;            { "http://ros.si/mh"[GblCplx] }
  gspot                = class;                 { "http://ros.si/mh"[GblCplx] }
  MonetaRsTp           = class;                 { "http://ros.si/mh"[GblCplx] }
  GetTransactionStatusRsTp = class;             { "http://ros.si/mh"[GblCplx] }
  ReservationTp        = class;                 { "http://ros.si/mh"[GblCplx] }
  BookingTraceTp       = class;                 { "http://ros.si/mh"[GblCplx] }
  RoomStatusTp         = class;                 { "http://ros.si/mh"[GblCplx] }
  ResponseType         = class;                 { "http://ros.si/mh"[GblCplx] }
  BoniGetReportRsTp    = class;                 { "http://ros.si/mh"[GblCplx] }
  BonKnjiziRsTp        = class;                 { "http://ros.si/mh"[GblCplx] }
  gspotUserTp          = class;                 { "http://ros.si/mh"[GblCplx] }
  IzdajaRsTp           = class;                 { "http://ros.si/mh"[GblCplx] }
  IzdajaRqTp           = class;                 { "http://ros.si/mh"[GblCplx] }
  RequestTp            = class;                 { "http://ros.si/mh"[GblCplx] }
  MbillsRefundRqTp     = class;                 { "http://ros.si/mh"[GblCplx] }
  MbillsFursRqTp       = class;                 { "http://ros.si/mh"[GblCplx] }
  MbillsSaleRqTp       = class;                 { "http://ros.si/mh"[GblCplx] }
  ResponseTp           = class;                 { "http://ros.si/mh"[GblCplx] }
  MbillsFursRsTp       = class;                 { "http://ros.si/mh"[GblCplx] }
  BonSaldoRsTp         = class;                 { "http://ros.si/mh"[GblCplx] }
  BoniIzdajaRsTp       = class;                 { "http://ros.si/mh"[GblCplx] }
  GetFileRsTp          = class;                 { "http://ros.si/mh"[GblCplx] }
  BonSaldoRqTp         = class;                 { "http://ros.si/mh"[GblCplx] }
  BonKnjiziRqTp        = class;                 { "http://ros.si/mh"[GblCplx] }
  BoniIzdajaRqTp       = class;                 { "http://ros.si/mh"[GblCplx] }
  BoniReportTp         = class;                 { "http://ros.si/mh"[GblCplx] }
  MbillsGetStatusRqTp  = class;                 { "http://ros.si/mh"[GblCplx] }
  MbillsGetStatusRsTp  = class;                 { "http://ros.si/mh"[GblCplx] }
  MbillsSaleRsTp       = class;                 { "http://ros.si/mh"[GblCplx] }
  GetTokenRsTp         = class;                 { "http://ros.si/mh"[GblCplx] }
  CancelTransactionRsTp = class;                { "http://ros.si/mh"[GblCplx] }
  MbillsRefundRsTp     = class;                 { "http://ros.si/mh"[GblCplx] }
  RefundDetailsType    = class;                 { "http://edavki.durs.si/Documents/Schemas/TB_Unovcitev_1.xsd"[GblCplx] }
  Bon21RefundDetailsType = class;               { "http://edavki.durs.si/Documents/Schemas/TB_Unovcitev_1.xsd"[GblCplx] }
  TransactionDetailsWs = class;                 { "http://www.mpay.si/mgw/ekanali/public/2007/03/29"[GblCplx] }
  dragonData           = class;                 { "http://ros.si/mh"[Cplx] }
  detail_pl            = class;                 { "http://ros.si/mh"[Cplx] }
  pricelist            = class;                 { "http://ros.si/mh"[Cplx] }
  detail_tt            = class;                 { "http://ros.si/mh"[Cplx] }
  timetable            = class;                 { "http://ros.si/mh"[Cplx] }
  CrppQueryDocumentsRsTp = class;               { "http://ros.si/mh"[GblCplx] }
  CrppQueryDocument    = class;                 { "http://ros.si/mh"[GblCplx] }
  dragonData2          = class;                 { "http://ros.si/mh"[Cplx] }
  DragonGetPricelistResult = class;             { "http://ros.si/mh"[Cplx] }
  detail_pl2           = class;                 { "http://ros.si/mh"[Cplx] }
  pricelist2           = class;                 { "http://ros.si/mh"[Cplx] }
  reservation_detail   = class;                 { "http://ros.si/mh"[Cplx] }
  reservation          = class;                 { "http://ros.si/mh"[Cplx] }
  DragonSetReservationResult = class;           { "http://ros.si/mh"[Cplx] }
  dragonData3          = class;                 { "http://ros.si/mh"[Cplx] }
  reservation2         = class;                 { "http://ros.si/mh"[Cplx] }
  DragonCancelReservationResult = class;        { "http://ros.si/mh"[Cplx] }
  reservation3         = class;                 { "http://ros.si/mh"[Cplx] }
  detail_tt2           = class;                 { "http://ros.si/mh"[Cplx] }
  timetable2           = class;                 { "http://ros.si/mh"[Cplx] }
  DragonGetTimeTableResult = class;             { "http://ros.si/mh"[Cplx] }
  NF_StornoRefDocument = class;                 { "http://edavki.durs.si/Documents/Schemas/NF_Storno_1.xsd"[GblCplx] }
  reservation_detail2  = class;                 { "http://ros.si/mh"[Cplx] }
  reservation4         = class;                 { "http://ros.si/mh"[Cplx] }
  dragonData4          = class;                 { "http://ros.si/mh"[Cplx] }
  PalisadaReservationTp = class;                { "http://ros.si/mh"[GblCplx] }
  OnityRsTp            = class;                 { "http://ros.si/mh"[GblCplx] }
  Person               = class;                 { "http://ros.si/mh"[GblCplx] }
  SetSlipEmaRqTp       = class;                 { "http://ros.si/mh"[GblCplx] }
  OpenedAgentEventsRsTp = class;                { "http://ros.si/mh"[GblCplx] }
  NapakaTp             = class;                 { "http://ros.si/mh"[GblCplx] }
  GetNapakeRqTp        = class;                 { "http://ros.si/mh"[GblCplx] }
  GetNapakeRsTp        = class;                 { "http://ros.si/mh"[GblCplx] }
  OnityCommonaccessarea = class;                { "http://ros.si/mh"[GblCplx] }
  OnityRequestType     = class;                 { "http://ros.si/mh"[GblCplx] }
  OnityResponseType    = class;                 { "http://ros.si/mh"[GblCplx] }
  ApiResponseType      = class;                 { "http://ros.si/mh"[GblCplx] }
  ByteArrayRsTp        = class;                 { "http://ros.si/mh"[GblCplx] }
  ApiSubType           = class;                 { "http://ros.si/mh"[GblCplx] }
  DepositStandardIIRsTp = class;                { "http://ros.si/mh"[GblCplx] }
  XsdNapakeZavObracunRsTp = class;              { "http://ros.si/mh"[GblCplx] }
  VisiRsTp             = class;                 { "http://ros.si/mh"[GblCplx] }
  OsebaTokenRsTp       = class;                 { "http://ros.si/mh"[GblCplx] }
  GetLastRsTp          = class;                 { "http://ros.si/mh"[GblCplx] }
  AttachmentTp         = class;                 { "http://ros.si/mh"[GblCplx] }
  UpnNalog             = class;                 { "http://ros.si/mh"[GblCplx] }
  UpnQrKodaIzNizaRsTp  = class;                 { "http://ros.si/mh"[GblCplx] }
  TensorReservationTp  = class;                 { "http://ros.si/mh"[GblCplx] }

  {$SCOPEDENUMS ON}
  { "http://edavki.durs.si/Documents/Schemas/TB_Unovcitev_1.xsd"[Smpl] }
  IdentificationType = (O, P, V, T);

  {$SCOPEDENUMS OFF}

  ArrayOfRoomStatusTp = array of RoomStatusTp;   { "http://ros.si/mh"[GblCplx] }
  ArrayOfRefundDetailsType = array of RefundDetailsType;   { "http://ros.si/mh"[GblCplx] }
  ArrayOfBon21RefundDetailsType = array of Bon21RefundDetailsType;   { "http://ros.si/mh"[GblCplx] }
  ArrayOfReservationTp = array of ReservationTp;   { "http://ros.si/mh"[GblCplx] }
  ArrayOfBookingTraceTp = array of BookingTraceTp;   { "http://ros.si/mh"[GblCplx] }


  // ************************************************************************ //
  // XML       : FacilitySiReservationRqTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  FacilitySiReservationRqTp = class(TRemotable)
  private
    Freservations: ArrayOfReservationTp;
    Freservations_Specified: boolean;
    FisInit: Boolean;
    procedure Setreservations(Index: Integer; const AArrayOfReservationTp: ArrayOfReservationTp);
    function  reservations_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property reservations: ArrayOfReservationTp  Index (IS_OPTN) read Freservations write Setreservations stored reservations_Specified;
    property isInit:       Boolean               read FisInit write FisInit;
  end;



  // ************************************************************************ //
  // XML       : gspot, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  gspot = class(TRemotable)
  private
    Ferror: string;
    Ferror_Specified: boolean;
    Ferrortxt: string;
    Ferrortxt_Specified: boolean;
    Fuser: gspotUserTp;
    Fuser_Specified: boolean;
    procedure Seterror(Index: Integer; const Astring: string);
    function  error_Specified(Index: Integer): boolean;
    procedure Seterrortxt(Index: Integer; const Astring: string);
    function  errortxt_Specified(Index: Integer): boolean;
    procedure Setuser(Index: Integer; const AgspotUserTp: gspotUserTp);
    function  user_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property error:    string       Index (IS_OPTN) read Ferror write Seterror stored error_Specified;
    property errortxt: string       Index (IS_OPTN) read Ferrortxt write Seterrortxt stored errortxt_Specified;
    property user:     gspotUserTp  Index (IS_OPTN) read Fuser write Setuser stored user_Specified;
  end;



  // ************************************************************************ //
  // XML       : MonetaRsTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  MonetaRsTp = class(TRemotable)
  private
    Ffault: string;
    Ffault_Specified: boolean;
    procedure Setfault(Index: Integer; const Astring: string);
    function  fault_Specified(Index: Integer): boolean;
  published
    property fault: string  Index (IS_OPTN) read Ffault write Setfault stored fault_Specified;
  end;



  // ************************************************************************ //
  // XML       : GetTransactionStatusRsTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  GetTransactionStatusRsTp = class(MonetaRsTp)
  private
    FTransactionDetails: TransactionDetailsWs;
    FTransactionDetails_Specified: boolean;
    procedure SetTransactionDetails(Index: Integer; const ATransactionDetailsWs: TransactionDetailsWs);
    function  TransactionDetails_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property TransactionDetails: TransactionDetailsWs  Index (IS_OPTN) read FTransactionDetails write SetTransactionDetails stored TransactionDetails_Specified;
  end;



  // ************************************************************************ //
  // XML       : ReservationTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  ReservationTp = class(TRemotable)
  private
    FObject_: string;
    FObject__Specified: boolean;
    FRoom: string;
    FRoom_Specified: boolean;
    FReservationId: string;
    FReservationId_Specified: boolean;
    FBookingId: string;
    FBookingId_Specified: boolean;
    FStatus: string;
    FStatus_Specified: boolean;
    FArrival: string;
    FArrival_Specified: boolean;
    FDeparture: string;
    FDeparture_Specified: boolean;
    FCheckIn: string;
    FCheckIn_Specified: boolean;
    FCheckOut: string;
    FCheckOut_Specified: boolean;
    FCountry: string;
    FCountry_Specified: boolean;
    FRequest: string;
    FRequest_Specified: boolean;
    FAdults: string;
    FAdults_Specified: boolean;
    FChildren: string;
    FChildren_Specified: boolean;
    FVip: string;
    FVip_Specified: boolean;
    FFirstName: string;
    FFirstName_Specified: boolean;
    FLastName: string;
    FLastName_Specified: boolean;
    FBirthDate: string;
    FBirthDate_Specified: boolean;
    FGuestId: string;
    FGuestId_Specified: boolean;
    FGroupId: string;
    FGroupId_Specified: boolean;
    FGroupName: string;
    FGroupName_Specified: boolean;
    FTravelAgentId: string;
    FTravelAgentId_Specified: boolean;
    FTravelAgentName: string;
    FTravelAgentName_Specified: boolean;
    FCompanyId: string;
    FCompanyId_Specified: boolean;
    FCompanyName: string;
    FCompanyName_Specified: boolean;
    FTraces: ArrayOfBookingTraceTp;
    FTraces_Specified: boolean;
    procedure SetObject_(Index: Integer; const Astring: string);
    function  Object__Specified(Index: Integer): boolean;
    procedure SetRoom(Index: Integer; const Astring: string);
    function  Room_Specified(Index: Integer): boolean;
    procedure SetReservationId(Index: Integer; const Astring: string);
    function  ReservationId_Specified(Index: Integer): boolean;
    procedure SetBookingId(Index: Integer; const Astring: string);
    function  BookingId_Specified(Index: Integer): boolean;
    procedure SetStatus(Index: Integer; const Astring: string);
    function  Status_Specified(Index: Integer): boolean;
    procedure SetArrival(Index: Integer; const Astring: string);
    function  Arrival_Specified(Index: Integer): boolean;
    procedure SetDeparture(Index: Integer; const Astring: string);
    function  Departure_Specified(Index: Integer): boolean;
    procedure SetCheckIn(Index: Integer; const Astring: string);
    function  CheckIn_Specified(Index: Integer): boolean;
    procedure SetCheckOut(Index: Integer; const Astring: string);
    function  CheckOut_Specified(Index: Integer): boolean;
    procedure SetCountry(Index: Integer; const Astring: string);
    function  Country_Specified(Index: Integer): boolean;
    procedure SetRequest(Index: Integer; const Astring: string);
    function  Request_Specified(Index: Integer): boolean;
    procedure SetAdults(Index: Integer; const Astring: string);
    function  Adults_Specified(Index: Integer): boolean;
    procedure SetChildren(Index: Integer; const Astring: string);
    function  Children_Specified(Index: Integer): boolean;
    procedure SetVip(Index: Integer; const Astring: string);
    function  Vip_Specified(Index: Integer): boolean;
    procedure SetFirstName(Index: Integer; const Astring: string);
    function  FirstName_Specified(Index: Integer): boolean;
    procedure SetLastName(Index: Integer; const Astring: string);
    function  LastName_Specified(Index: Integer): boolean;
    procedure SetBirthDate(Index: Integer; const Astring: string);
    function  BirthDate_Specified(Index: Integer): boolean;
    procedure SetGuestId(Index: Integer; const Astring: string);
    function  GuestId_Specified(Index: Integer): boolean;
    procedure SetGroupId(Index: Integer; const Astring: string);
    function  GroupId_Specified(Index: Integer): boolean;
    procedure SetGroupName(Index: Integer; const Astring: string);
    function  GroupName_Specified(Index: Integer): boolean;
    procedure SetTravelAgentId(Index: Integer; const Astring: string);
    function  TravelAgentId_Specified(Index: Integer): boolean;
    procedure SetTravelAgentName(Index: Integer; const Astring: string);
    function  TravelAgentName_Specified(Index: Integer): boolean;
    procedure SetCompanyId(Index: Integer; const Astring: string);
    function  CompanyId_Specified(Index: Integer): boolean;
    procedure SetCompanyName(Index: Integer; const Astring: string);
    function  CompanyName_Specified(Index: Integer): boolean;
    procedure SetTraces(Index: Integer; const AArrayOfBookingTraceTp: ArrayOfBookingTraceTp);
    function  Traces_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property Object_:         string                 Index (IS_OPTN) read FObject_ write SetObject_ stored Object__Specified;
    property Room:            string                 Index (IS_OPTN) read FRoom write SetRoom stored Room_Specified;
    property ReservationId:   string                 Index (IS_OPTN) read FReservationId write SetReservationId stored ReservationId_Specified;
    property BookingId:       string                 Index (IS_OPTN) read FBookingId write SetBookingId stored BookingId_Specified;
    property Status:          string                 Index (IS_OPTN) read FStatus write SetStatus stored Status_Specified;
    property Arrival:         string                 Index (IS_OPTN) read FArrival write SetArrival stored Arrival_Specified;
    property Departure:       string                 Index (IS_OPTN) read FDeparture write SetDeparture stored Departure_Specified;
    property CheckIn:         string                 Index (IS_OPTN) read FCheckIn write SetCheckIn stored CheckIn_Specified;
    property CheckOut:        string                 Index (IS_OPTN) read FCheckOut write SetCheckOut stored CheckOut_Specified;
    property Country:         string                 Index (IS_OPTN) read FCountry write SetCountry stored Country_Specified;
    property Request:         string                 Index (IS_OPTN) read FRequest write SetRequest stored Request_Specified;
    property Adults:          string                 Index (IS_OPTN) read FAdults write SetAdults stored Adults_Specified;
    property Children:        string                 Index (IS_OPTN) read FChildren write SetChildren stored Children_Specified;
    property Vip:             string                 Index (IS_OPTN) read FVip write SetVip stored Vip_Specified;
    property FirstName:       string                 Index (IS_OPTN) read FFirstName write SetFirstName stored FirstName_Specified;
    property LastName:        string                 Index (IS_OPTN) read FLastName write SetLastName stored LastName_Specified;
    property BirthDate:       string                 Index (IS_OPTN) read FBirthDate write SetBirthDate stored BirthDate_Specified;
    property GuestId:         string                 Index (IS_OPTN) read FGuestId write SetGuestId stored GuestId_Specified;
    property GroupId:         string                 Index (IS_OPTN) read FGroupId write SetGroupId stored GroupId_Specified;
    property GroupName:       string                 Index (IS_OPTN) read FGroupName write SetGroupName stored GroupName_Specified;
    property TravelAgentId:   string                 Index (IS_OPTN) read FTravelAgentId write SetTravelAgentId stored TravelAgentId_Specified;
    property TravelAgentName: string                 Index (IS_OPTN) read FTravelAgentName write SetTravelAgentName stored TravelAgentName_Specified;
    property CompanyId:       string                 Index (IS_OPTN) read FCompanyId write SetCompanyId stored CompanyId_Specified;
    property CompanyName:     string                 Index (IS_OPTN) read FCompanyName write SetCompanyName stored CompanyName_Specified;
    property Traces:          ArrayOfBookingTraceTp  Index (IS_OPTN) read FTraces write SetTraces stored Traces_Specified;
  end;



  // ************************************************************************ //
  // XML       : BookingTraceTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  BookingTraceTp = class(TRemotable)
  private
    FDepartmentId: string;
    FDepartmentId_Specified: boolean;
    FMessage_: string;
    FMessage__Specified: boolean;
    procedure SetDepartmentId(Index: Integer; const Astring: string);
    function  DepartmentId_Specified(Index: Integer): boolean;
    procedure SetMessage_(Index: Integer; const Astring: string);
    function  Message__Specified(Index: Integer): boolean;
  published
    property DepartmentId: string  Index (IS_OPTN) read FDepartmentId write SetDepartmentId stored DepartmentId_Specified;
    property Message_:     string  Index (IS_OPTN) read FMessage_ write SetMessage_ stored Message__Specified;
  end;



  // ************************************************************************ //
  // XML       : RoomStatusTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  RoomStatusTp = class(TRemotable)
  private
    FObject_: string;
    FObject__Specified: boolean;
    FRoom: string;
    FRoom_Specified: boolean;
    FRoomStatusId: string;
    FRoomStatusId_Specified: boolean;
    FBegin_: string;
    FBegin__Specified: boolean;
    FEnd_: string;
    FEnd__Specified: boolean;
    FCompleted: string;
    FCompleted_Specified: boolean;
    FStatus: string;
    FStatus_Specified: boolean;
    FReason: string;
    FReason_Specified: boolean;
    procedure SetObject_(Index: Integer; const Astring: string);
    function  Object__Specified(Index: Integer): boolean;
    procedure SetRoom(Index: Integer; const Astring: string);
    function  Room_Specified(Index: Integer): boolean;
    procedure SetRoomStatusId(Index: Integer; const Astring: string);
    function  RoomStatusId_Specified(Index: Integer): boolean;
    procedure SetBegin_(Index: Integer; const Astring: string);
    function  Begin__Specified(Index: Integer): boolean;
    procedure SetEnd_(Index: Integer; const Astring: string);
    function  End__Specified(Index: Integer): boolean;
    procedure SetCompleted(Index: Integer; const Astring: string);
    function  Completed_Specified(Index: Integer): boolean;
    procedure SetStatus(Index: Integer; const Astring: string);
    function  Status_Specified(Index: Integer): boolean;
    procedure SetReason(Index: Integer; const Astring: string);
    function  Reason_Specified(Index: Integer): boolean;
  published
    property Object_:      string  Index (IS_OPTN) read FObject_ write SetObject_ stored Object__Specified;
    property Room:         string  Index (IS_OPTN) read FRoom write SetRoom stored Room_Specified;
    property RoomStatusId: string  Index (IS_OPTN) read FRoomStatusId write SetRoomStatusId stored RoomStatusId_Specified;
    property Begin_:       string  Index (IS_OPTN) read FBegin_ write SetBegin_ stored Begin__Specified;
    property End_:         string  Index (IS_OPTN) read FEnd_ write SetEnd_ stored End__Specified;
    property Completed:    string  Index (IS_OPTN) read FCompleted write SetCompleted stored Completed_Specified;
    property Status:       string  Index (IS_OPTN) read FStatus write SetStatus stored Status_Specified;
    property Reason:       string  Index (IS_OPTN) read FReason write SetReason stored Reason_Specified;
  end;

  Array_Of_detail_pl = array of detail_pl2;     { "http://ros.si/mh"[Ubnd] }
  guid            =  type string;      { "http://microsoft.com/wsdl/types/"[GblSmpl] }
  ArrayOfString = array of string;              { "http://ros.si/mh"[GblCplx] }
  ArrayOfBoniReportTp = array of BoniReportTp;   { "http://ros.si/mh"[GblCplx] }


  // ************************************************************************ //
  // XML       : ResponseType, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  ResponseType = class(TRemotable)
  private
    Fdata1: string;
    Fdata1_Specified: boolean;
    Fdata2: string;
    Fdata2_Specified: boolean;
    Ffault: string;
    Ffault_Specified: boolean;
    Fstrings: ArrayOfString;
    Fstrings_Specified: boolean;
    procedure Setdata1(Index: Integer; const Astring: string);
    function  data1_Specified(Index: Integer): boolean;
    procedure Setdata2(Index: Integer; const Astring: string);
    function  data2_Specified(Index: Integer): boolean;
    procedure Setfault(Index: Integer; const Astring: string);
    function  fault_Specified(Index: Integer): boolean;
    procedure Setstrings(Index: Integer; const AArrayOfString: ArrayOfString);
    function  strings_Specified(Index: Integer): boolean;
  published
    property data1:   string         Index (IS_OPTN) read Fdata1 write Setdata1 stored data1_Specified;
    property data2:   string         Index (IS_OPTN) read Fdata2 write Setdata2 stored data2_Specified;
    property fault:   string         Index (IS_OPTN) read Ffault write Setfault stored fault_Specified;
    property strings: ArrayOfString  Index (IS_OPTN) read Fstrings write Setstrings stored strings_Specified;
  end;



  // ************************************************************************ //
  // XML       : BoniGetReportRsTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  BoniGetReportRsTp = class(ResponseType)
  private
    FReporti: ArrayOfBoniReportTp;
    FReporti_Specified: boolean;
    procedure SetReporti(Index: Integer; const AArrayOfBoniReportTp: ArrayOfBoniReportTp);
    function  Reporti_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property Reporti: ArrayOfBoniReportTp  Index (IS_OPTN) read FReporti write SetReporti stored Reporti_Specified;
  end;



  // ************************************************************************ //
  // XML       : BonKnjiziRsTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  BonKnjiziRsTp = class(ResponseType)
  private
  published
  end;



  // ************************************************************************ //
  // XML       : gspotUserTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  gspotUserTp = class(TRemotable)
  private
    Fusername: string;
    Fusername_Specified: boolean;
    Fpassword: string;
    Fpassword_Specified: boolean;
    Fduration: string;
    Fduration_Specified: boolean;
    procedure Setusername(Index: Integer; const Astring: string);
    function  username_Specified(Index: Integer): boolean;
    procedure Setpassword(Index: Integer; const Astring: string);
    function  password_Specified(Index: Integer): boolean;
    procedure Setduration(Index: Integer; const Astring: string);
    function  duration_Specified(Index: Integer): boolean;
  published
    property username: string  Index (IS_OPTN) read Fusername write Setusername stored username_Specified;
    property password: string  Index (IS_OPTN) read Fpassword write Setpassword stored password_Specified;
    property duration: string  Index (IS_OPTN) read Fduration write Setduration stored duration_Specified;
  end;



  // ************************************************************************ //
  // XML       : IzdajaRsTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  IzdajaRsTp = class(TRemotable)
  private
    Ffault: string;
    Ffault_Specified: boolean;
    FrqId: string;
    FrqId_Specified: boolean;
    FrqTimestamp: TXSDateTime;
    FrsTimestamp: TXSDateTime;
    FBonId: string;
    FBonId_Specified: boolean;
    FKoda: string;
    FKoda_Specified: boolean;
    FVKoda: string;
    FVKoda_Specified: boolean;
    FBarKoda: string;
    FBarKoda_Specified: boolean;
    FPredlogaZaBon: string;
    FPredlogaZaBon_Specified: boolean;
    procedure Setfault(Index: Integer; const Astring: string);
    function  fault_Specified(Index: Integer): boolean;
    procedure SetrqId(Index: Integer; const Astring: string);
    function  rqId_Specified(Index: Integer): boolean;
    procedure SetBonId(Index: Integer; const Astring: string);
    function  BonId_Specified(Index: Integer): boolean;
    procedure SetKoda(Index: Integer; const Astring: string);
    function  Koda_Specified(Index: Integer): boolean;
    procedure SetVKoda(Index: Integer; const Astring: string);
    function  VKoda_Specified(Index: Integer): boolean;
    procedure SetBarKoda(Index: Integer; const Astring: string);
    function  BarKoda_Specified(Index: Integer): boolean;
    procedure SetPredlogaZaBon(Index: Integer; const Astring: string);
    function  PredlogaZaBon_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property fault:         string       Index (IS_OPTN) read Ffault write Setfault stored fault_Specified;
    property rqId:          string       Index (IS_OPTN) read FrqId write SetrqId stored rqId_Specified;
    property rqTimestamp:   TXSDateTime  Index (IS_NLBL) read FrqTimestamp write FrqTimestamp;
    property rsTimestamp:   TXSDateTime  read FrsTimestamp write FrsTimestamp;
    property BonId:         string       Index (IS_OPTN) read FBonId write SetBonId stored BonId_Specified;
    property Koda:          string       Index (IS_OPTN) read FKoda write SetKoda stored Koda_Specified;
    property VKoda:         string       Index (IS_OPTN) read FVKoda write SetVKoda stored VKoda_Specified;
    property BarKoda:       string       Index (IS_OPTN) read FBarKoda write SetBarKoda stored BarKoda_Specified;
    property PredlogaZaBon: string       Index (IS_OPTN) read FPredlogaZaBon write SetPredlogaZaBon stored PredlogaZaBon_Specified;
  end;



  // ************************************************************************ //
  // XML       : IzdajaRqTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  IzdajaRqTp = class(TRemotable)
  private
    FrqId: string;
    FrqId_Specified: boolean;
    FrqTimestamp: TXSDateTime;
    FVrednost: TXSDecimal;
    FTekst: string;
    FTekst_Specified: boolean;
    FNazivZaKoga: string;
    FNazivZaKoga_Specified: boolean;
    FPrviDanVeljavnosti: TXSDateTime;
    FZadnjiDanVeljavnosti: TXSDateTime;
    procedure SetrqId(Index: Integer; const Astring: string);
    function  rqId_Specified(Index: Integer): boolean;
    procedure SetTekst(Index: Integer; const Astring: string);
    function  Tekst_Specified(Index: Integer): boolean;
    procedure SetNazivZaKoga(Index: Integer; const Astring: string);
    function  NazivZaKoga_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property rqId:                 string       Index (IS_OPTN) read FrqId write SetrqId stored rqId_Specified;
    property rqTimestamp:          TXSDateTime  Index (IS_NLBL) read FrqTimestamp write FrqTimestamp;
    property Vrednost:             TXSDecimal   read FVrednost write FVrednost;
    property Tekst:                string       Index (IS_OPTN) read FTekst write SetTekst stored Tekst_Specified;
    property NazivZaKoga:          string       Index (IS_OPTN) read FNazivZaKoga write SetNazivZaKoga stored NazivZaKoga_Specified;
    property PrviDanVeljavnosti:   TXSDateTime  read FPrviDanVeljavnosti write FPrviDanVeljavnosti;
    property ZadnjiDanVeljavnosti: TXSDateTime  read FZadnjiDanVeljavnosti write FZadnjiDanVeljavnosti;
  end;



  // ************************************************************************ //
  // XML       : RequestTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  RequestTp = class(TRemotable)
  private
    FrqId: string;
    FrqId_Specified: boolean;
    FrqTimestamp: TXSDateTime;
    FtxId: string;
    FtxId_Specified: boolean;
    procedure SetrqId(Index: Integer; const Astring: string);
    function  rqId_Specified(Index: Integer): boolean;
    procedure SettxId(Index: Integer; const Astring: string);
    function  txId_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property rqId:        string       Index (IS_OPTN) read FrqId write SetrqId stored rqId_Specified;
    property rqTimestamp: TXSDateTime  Index (IS_NLBL) read FrqTimestamp write FrqTimestamp;
    property txId:        string       Index (IS_OPTN) read FtxId write SettxId stored txId_Specified;
  end;



  // ************************************************************************ //
  // XML       : MbillsRefundRqTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  MbillsRefundRqTp = class(RequestTp)
  private
    FAmount: TXSDecimal;
    FPodrocje: string;
    FPodrocje_Specified: boolean;
    FRacunId: string;
    FRacunId_Specified: boolean;
    FTransactionId: string;
    FTransactionId_Specified: boolean;
    procedure SetPodrocje(Index: Integer; const Astring: string);
    function  Podrocje_Specified(Index: Integer): boolean;
    procedure SetRacunId(Index: Integer; const Astring: string);
    function  RacunId_Specified(Index: Integer): boolean;
    procedure SetTransactionId(Index: Integer; const Astring: string);
    function  TransactionId_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property Amount:        TXSDecimal  read FAmount write FAmount;
    property Podrocje:      string      Index (IS_OPTN) read FPodrocje write SetPodrocje stored Podrocje_Specified;
    property RacunId:       string      Index (IS_OPTN) read FRacunId write SetRacunId stored RacunId_Specified;
    property TransactionId: string      Index (IS_OPTN) read FTransactionId write SetTransactionId stored TransactionId_Specified;
  end;



  // ************************************************************************ //
  // XML       : MbillsFursRqTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  MbillsFursRqTp = class(RequestTp)
  private
    FPodrocje: string;
    FPodrocje_Specified: boolean;
    FRacunId: string;
    FRacunId_Specified: boolean;
    procedure SetPodrocje(Index: Integer; const Astring: string);
    function  Podrocje_Specified(Index: Integer): boolean;
    procedure SetRacunId(Index: Integer; const Astring: string);
    function  RacunId_Specified(Index: Integer): boolean;
  published
    property Podrocje: string  Index (IS_OPTN) read FPodrocje write SetPodrocje stored Podrocje_Specified;
    property RacunId:  string  Index (IS_OPTN) read FRacunId write SetRacunId stored RacunId_Specified;
  end;



  // ************************************************************************ //
  // XML       : MbillsSaleRqTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  MbillsSaleRqTp = class(RequestTp)
  private
    FAmount: TXSDecimal;
    FPodrocje: string;
    FPodrocje_Specified: boolean;
    FRacunId: string;
    FRacunId_Specified: boolean;
    procedure SetPodrocje(Index: Integer; const Astring: string);
    function  Podrocje_Specified(Index: Integer): boolean;
    procedure SetRacunId(Index: Integer; const Astring: string);
    function  RacunId_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property Amount:   TXSDecimal  read FAmount write FAmount;
    property Podrocje: string      Index (IS_OPTN) read FPodrocje write SetPodrocje stored Podrocje_Specified;
    property RacunId:  string      Index (IS_OPTN) read FRacunId write SetRacunId stored RacunId_Specified;
  end;



  // ************************************************************************ //
  // XML       : ResponseTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  ResponseTp = class(RequestTp)
  private
    Ffault: string;
    Ffault_Specified: boolean;
    FrsId: string;
    FrsId_Specified: boolean;
    FrsTimestamp: TXSDateTime;
    procedure Setfault(Index: Integer; const Astring: string);
    function  fault_Specified(Index: Integer): boolean;
    procedure SetrsId(Index: Integer; const Astring: string);
    function  rsId_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property fault:       string       Index (IS_OPTN) read Ffault write Setfault stored fault_Specified;
    property rsId:        string       Index (IS_OPTN) read FrsId write SetrsId stored rsId_Specified;
    property rsTimestamp: TXSDateTime  read FrsTimestamp write FrsTimestamp;
  end;



  // ************************************************************************ //
  // XML       : MbillsFursRsTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  MbillsFursRsTp = class(ResponseTp)
  private
    FTransactionId: string;
    FTransactionId_Specified: boolean;
    procedure SetTransactionId(Index: Integer; const Astring: string);
    function  TransactionId_Specified(Index: Integer): boolean;
  published
    property TransactionId: string  Index (IS_OPTN) read FTransactionId write SetTransactionId stored TransactionId_Specified;
  end;



  // ************************************************************************ //
  // XML       : BonSaldoRsTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  BonSaldoRsTp = class(ResponseType)
  private
    FSaldo: TXSDecimal;
  public
    destructor Destroy; override;
  published
    property Saldo: TXSDecimal  Index (IS_NLBL) read FSaldo write FSaldo;
  end;

  Array_Of_detail_tt = array of detail_tt;      { "http://ros.si/mh"[Ubnd] }


  // ************************************************************************ //
  // XML       : BoniIzdajaRsTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  BoniIzdajaRsTp = class(IzdajaRsTp)
  private
    FPdf: TByteSOAPArray;
    FPdf_Specified: boolean;
    procedure SetPdf(Index: Integer; const ATByteSOAPArray: TByteSOAPArray);
    function  Pdf_Specified(Index: Integer): boolean;
  published
    property Pdf: TByteSOAPArray  Index (IS_OPTN) read FPdf write SetPdf stored Pdf_Specified;
  end;



  // ************************************************************************ //
  // XML       : GetFileRsTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  GetFileRsTp = class(ResponseType)
  private
    FFileName: string;
    FFileName_Specified: boolean;
    FFile_: TByteSOAPArray;
    FFile__Specified: boolean;
    procedure SetFileName(Index: Integer; const Astring: string);
    function  FileName_Specified(Index: Integer): boolean;
    procedure SetFile_(Index: Integer; const ATByteSOAPArray: TByteSOAPArray);
    function  File__Specified(Index: Integer): boolean;
  published
    property FileName: string          Index (IS_OPTN) read FFileName write SetFileName stored FileName_Specified;
    property File_:    TByteSOAPArray  Index (IS_OPTN) read FFile_ write SetFile_ stored File__Specified;
  end;

  Array_Of_detail_pl2 = array of detail_pl;     { "http://ros.si/mh"[Ubnd] }
  Array_Of_detail_tt2 = array of detail_tt2;    { "http://ros.si/mh"[Ubnd] }
  Array_Of_reservation_detail = array of reservation_detail;   { "http://ros.si/mh"[Ubnd] }
  Array_Of_reservation_detail2 = array of reservation_detail2;   { "http://ros.si/mh"[Ubnd] }


  // ************************************************************************ //
  // XML       : BonSaldoRqTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  BonSaldoRqTp = class(TRemotable)
  private
    FBonAi: Integer;
    FKoda: string;
    FKoda_Specified: boolean;
    procedure SetKoda(Index: Integer; const Astring: string);
    function  Koda_Specified(Index: Integer): boolean;
  published
    property BonAi: Integer  read FBonAi write FBonAi;
    property Koda:  string   Index (IS_OPTN) read FKoda write SetKoda stored Koda_Specified;
  end;



  // ************************************************************************ //
  // XML       : BonKnjiziRqTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  BonKnjiziRqTp = class(TRemotable)
  private
    FBonAi: Integer;
    FKoda: string;
    FKoda_Specified: boolean;
    FZnesek: TXSDecimal;
    procedure SetKoda(Index: Integer; const Astring: string);
    function  Koda_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property BonAi:  Integer     read FBonAi write FBonAi;
    property Koda:   string      Index (IS_OPTN) read FKoda write SetKoda stored Koda_Specified;
    property Znesek: TXSDecimal  read FZnesek write FZnesek;
  end;



  // ************************************************************************ //
  // XML       : BoniIzdajaRqTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  BoniIzdajaRqTp = class(IzdajaRqTp)
  private
    FVrsta: Integer;
    FTip: Integer;
    FReportAi: Integer;
    FStrMestoId: Integer;
    FIzdajateljId: Integer;
    FPodrocje: string;
    FPodrocje_Specified: boolean;
    FRFID: string;
    FRFID_Specified: boolean;
    procedure SetPodrocje(Index: Integer; const Astring: string);
    function  Podrocje_Specified(Index: Integer): boolean;
    procedure SetRFID(Index: Integer; const Astring: string);
    function  RFID_Specified(Index: Integer): boolean;
  published
    property Vrsta:        Integer  read FVrsta write FVrsta;
    property Tip:          Integer  read FTip write FTip;
    property ReportAi:     Integer  Index (IS_NLBL) read FReportAi write FReportAi;
    property StrMestoId:   Integer  read FStrMestoId write FStrMestoId;
    property IzdajateljId: Integer  read FIzdajateljId write FIzdajateljId;
    property Podrocje:     string   Index (IS_OPTN) read FPodrocje write SetPodrocje stored Podrocje_Specified;
    property RFID:         string   Index (IS_OPTN) read FRFID write SetRFID stored RFID_Specified;
  end;



  // ************************************************************************ //
  // XML       : BoniReportTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  BoniReportTp = class(TRemotable)
  private
    FReportAi: Integer;
    FOpis: string;
    FOpis_Specified: boolean;
    procedure SetOpis(Index: Integer; const Astring: string);
    function  Opis_Specified(Index: Integer): boolean;
  published
    property ReportAi: Integer  read FReportAi write FReportAi;
    property Opis:     string   Index (IS_OPTN) read FOpis write SetOpis stored Opis_Specified;
  end;



  // ************************************************************************ //
  // XML       : MbillsGetStatusRqTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  MbillsGetStatusRqTp = class(RequestTp)
  private
    FCacheId: Integer;
  published
    property CacheId: Integer  read FCacheId write FCacheId;
  end;



  // ************************************************************************ //
  // XML       : MbillsGetStatusRsTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  MbillsGetStatusRsTp = class(ResponseTp)
  private
    FStatus: Integer;
  published
    property Status: Integer  read FStatus write FStatus;
  end;



  // ************************************************************************ //
  // XML       : MbillsSaleRsTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  MbillsSaleRsTp = class(ResponseTp)
  private
    FCacheId: Integer;
    FQrVsebina: string;
    FQrVsebina_Specified: boolean;
    FTransactionId: string;
    FTransactionId_Specified: boolean;
    procedure SetQrVsebina(Index: Integer; const Astring: string);
    function  QrVsebina_Specified(Index: Integer): boolean;
    procedure SetTransactionId(Index: Integer; const Astring: string);
    function  TransactionId_Specified(Index: Integer): boolean;
  published
    property CacheId:       Integer  read FCacheId write FCacheId;
    property QrVsebina:     string   Index (IS_OPTN) read FQrVsebina write SetQrVsebina stored QrVsebina_Specified;
    property TransactionId: string   Index (IS_OPTN) read FTransactionId write SetTransactionId stored TransactionId_Specified;
  end;



  // ************************************************************************ //
  // XML       : GetTokenRsTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  GetTokenRsTp = class(MonetaRsTp)
  private
    FToken: string;
    FToken_Specified: boolean;
    FTransactionId: string;
    FTransactionId_Specified: boolean;
    FValidMinutes: Integer;
    FValidUntil: TXSDateTime;
    procedure SetToken(Index: Integer; const Astring: string);
    function  Token_Specified(Index: Integer): boolean;
    procedure SetTransactionId(Index: Integer; const Astring: string);
    function  TransactionId_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property Token:         string       Index (IS_OPTN) read FToken write SetToken stored Token_Specified;
    property TransactionId: string       Index (IS_OPTN) read FTransactionId write SetTransactionId stored TransactionId_Specified;
    property ValidMinutes:  Integer      read FValidMinutes write FValidMinutes;
    property ValidUntil:    TXSDateTime  read FValidUntil write FValidUntil;
  end;



  // ************************************************************************ //
  // XML       : CancelTransactionRsTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  CancelTransactionRsTp = class(MonetaRsTp)
  private
    FStatus: Integer;
    FTransactionId: string;
    FTransactionId_Specified: boolean;
    FValidMinutes: Integer;
    FValidUntil: TXSDateTime;
    procedure SetTransactionId(Index: Integer; const Astring: string);
    function  TransactionId_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property Status:        Integer      read FStatus write FStatus;
    property TransactionId: string       Index (IS_OPTN) read FTransactionId write SetTransactionId stored TransactionId_Specified;
    property ValidMinutes:  Integer      read FValidMinutes write FValidMinutes;
    property ValidUntil:    TXSDateTime  read FValidUntil write FValidUntil;
  end;



  // ************************************************************************ //
  // XML       : MbillsRefundRsTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  MbillsRefundRsTp = class(ResponseTp)
  private
    FStatus: Integer;
  published
    property Status: Integer  read FStatus write FStatus;
  end;



  // ************************************************************************ //
  // XML       : RefundDetailsType, global, <complexType>
  // Namespace : http://edavki.durs.si/Documents/Schemas/TB_Unovcitev_1.xsd
  // ************************************************************************ //
  RefundDetailsType = class(TRemotable)
  private
    FId: Integer;
    FIsConfirmator: Boolean;
    FIsConfirmator_Specified: boolean;
    FFirstName: string;
    FFirstName_Specified: boolean;
    FLastName: string;
    FLastName_Specified: boolean;
    FEmso: string;
    FEmso_Specified: boolean;
    FIsDonor: Boolean;
    FIsDonor_Specified: boolean;
    FIdentificationType: IdentificationType;
    FIdentificationType_Specified: boolean;
    FIdentificationNumber: string;
    FIdentificationNumber_Specified: boolean;
    FAccommodationFrom: TXSDate;
    FAccommodationFrom_Specified: boolean;
    FAccommodationTo: TXSDate;
    FAccommodationTo_Specified: boolean;
    FAmount: TXSDecimal;
    FAmount_Specified: boolean;
    FRecipientId: string;
    FRecipientId_Specified: boolean;
    procedure SetIsConfirmator(Index: Integer; const ABoolean: Boolean);
    function  IsConfirmator_Specified(Index: Integer): boolean;
    procedure SetFirstName(Index: Integer; const Astring: string);
    function  FirstName_Specified(Index: Integer): boolean;
    procedure SetLastName(Index: Integer; const Astring: string);
    function  LastName_Specified(Index: Integer): boolean;
    procedure SetEmso(Index: Integer; const Astring: string);
    function  Emso_Specified(Index: Integer): boolean;
    procedure SetIsDonor(Index: Integer; const ABoolean: Boolean);
    function  IsDonor_Specified(Index: Integer): boolean;
    procedure SetIdentificationType(Index: Integer; const AIdentificationType: IdentificationType);
    function  IdentificationType_Specified(Index: Integer): boolean;
    procedure SetIdentificationNumber(Index: Integer; const Astring: string);
    function  IdentificationNumber_Specified(Index: Integer): boolean;
    procedure SetAccommodationFrom(Index: Integer; const ATXSDate: TXSDate);
    function  AccommodationFrom_Specified(Index: Integer): boolean;
    procedure SetAccommodationTo(Index: Integer; const ATXSDate: TXSDate);
    function  AccommodationTo_Specified(Index: Integer): boolean;
    procedure SetAmount(Index: Integer; const ATXSDecimal: TXSDecimal);
    function  Amount_Specified(Index: Integer): boolean;
    procedure SetRecipientId(Index: Integer; const Astring: string);
    function  RecipientId_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property Id:                   Integer             read FId write FId;
    property IsConfirmator:        Boolean             Index (IS_OPTN) read FIsConfirmator write SetIsConfirmator stored IsConfirmator_Specified;
    property FirstName:            string              Index (IS_OPTN) read FFirstName write SetFirstName stored FirstName_Specified;
    property LastName:             string              Index (IS_OPTN) read FLastName write SetLastName stored LastName_Specified;
    property Emso:                 string              Index (IS_OPTN) read FEmso write SetEmso stored Emso_Specified;
    property IsDonor:              Boolean             Index (IS_OPTN) read FIsDonor write SetIsDonor stored IsDonor_Specified;
    property IdentificationType:   IdentificationType  Index (IS_OPTN) read FIdentificationType write SetIdentificationType stored IdentificationType_Specified;
    property IdentificationNumber: string              Index (IS_OPTN) read FIdentificationNumber write SetIdentificationNumber stored IdentificationNumber_Specified;
    property AccommodationFrom:    TXSDate             Index (IS_OPTN) read FAccommodationFrom write SetAccommodationFrom stored AccommodationFrom_Specified;
    property AccommodationTo:      TXSDate             Index (IS_OPTN) read FAccommodationTo write SetAccommodationTo stored AccommodationTo_Specified;
    property Amount:               TXSDecimal          Index (IS_OPTN) read FAmount write SetAmount stored Amount_Specified;
    property RecipientId:          string              Index (IS_OPTN) read FRecipientId write SetRecipientId stored RecipientId_Specified;
  end;



  // ************************************************************************ //
  // XML       : Bon21RefundDetailsType, global, <complexType>
  // Namespace : http://edavki.durs.si/Documents/Schemas/TB_Unovcitev_1.xsd
  // ************************************************************************ //
  Bon21RefundDetailsType = class(TRemotable)
  private
    FId: Integer;
    FIsConfirmator: Boolean;
    FIsConfirmator_Specified: boolean;
    FFirstName: string;
    FFirstName_Specified: boolean;
    FLastName: string;
    FLastName_Specified: boolean;
    FEmso: string;
    FEmso_Specified: boolean;
    FIsDonor: Boolean;
    FIsDonor_Specified: boolean;
    FServiceDate: TXSDate;
    FServiceDate_Specified: boolean;
    FAmount: TXSDecimal;
    FAmount_Specified: boolean;
    FRecipientId: string;
    FRecipientId_Specified: boolean;
    procedure SetIsConfirmator(Index: Integer; const ABoolean: Boolean);
    function  IsConfirmator_Specified(Index: Integer): boolean;
    procedure SetFirstName(Index: Integer; const Astring: string);
    function  FirstName_Specified(Index: Integer): boolean;
    procedure SetLastName(Index: Integer; const Astring: string);
    function  LastName_Specified(Index: Integer): boolean;
    procedure SetEmso(Index: Integer; const Astring: string);
    function  Emso_Specified(Index: Integer): boolean;
    procedure SetIsDonor(Index: Integer; const ABoolean: Boolean);
    function  IsDonor_Specified(Index: Integer): boolean;
    procedure SetServiceDate(Index: Integer; const ATXSDate: TXSDate);
    function  ServiceDate_Specified(Index: Integer): boolean;
    procedure SetAmount(Index: Integer; const ATXSDecimal: TXSDecimal);
    function  Amount_Specified(Index: Integer): boolean;
    procedure SetRecipientId(Index: Integer; const Astring: string);
    function  RecipientId_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property Id:            Integer     read FId write FId;
    property IsConfirmator: Boolean     Index (IS_OPTN) read FIsConfirmator write SetIsConfirmator stored IsConfirmator_Specified;
    property FirstName:     string      Index (IS_OPTN) read FFirstName write SetFirstName stored FirstName_Specified;
    property LastName:      string      Index (IS_OPTN) read FLastName write SetLastName stored LastName_Specified;
    property Emso:          string      Index (IS_OPTN) read FEmso write SetEmso stored Emso_Specified;
    property IsDonor:       Boolean     Index (IS_OPTN) read FIsDonor write SetIsDonor stored IsDonor_Specified;
    property ServiceDate:   TXSDate     Index (IS_OPTN) read FServiceDate write SetServiceDate stored ServiceDate_Specified;
    property Amount:        TXSDecimal  Index (IS_OPTN) read FAmount write SetAmount stored Amount_Specified;
    property RecipientId:   string      Index (IS_OPTN) read FRecipientId write SetRecipientId stored RecipientId_Specified;
  end;



  // ************************************************************************ //
  // XML       : TransactionDetailsWs, global, <complexType>
  // Namespace : http://www.mpay.si/mgw/ekanali/public/2007/03/29
  // ************************************************************************ //
  TransactionDetailsWs = class(TRemotable)
  private
    FTransactionId: guid;
    FStatus: Integer;
    FReferenceId: string;
    FReferenceId_Specified: boolean;
    FExtReferenceId: string;
    FExtReferenceId_Specified: boolean;
    FAmount: string;
    FAmount_Specified: boolean;
    FErrorDescription: string;
    FErrorDescription_Specified: boolean;
    FErrorCode: Integer;
    FLastAccess: TXSDateTime;
    FVCN: string;
    FVCN_Specified: boolean;
    FMPCode: string;
    FMPCode_Specified: boolean;
    FCardType: string;
    FCardType_Specified: boolean;
    FSerialNumber: Integer;
    FIssuerName: string;
    FIssuerName_Specified: boolean;
    FAcquirerName: string;
    FAcquirerName_Specified: boolean;
    FTID: Integer;
    FTaxNumber: string;
    FTaxNumber_Specified: boolean;
    FLoyaltyMemberId: string;
    FLoyaltyMemberId_Specified: boolean;
    procedure SetReferenceId(Index: Integer; const Astring: string);
    function  ReferenceId_Specified(Index: Integer): boolean;
    procedure SetExtReferenceId(Index: Integer; const Astring: string);
    function  ExtReferenceId_Specified(Index: Integer): boolean;
    procedure SetAmount(Index: Integer; const Astring: string);
    function  Amount_Specified(Index: Integer): boolean;
    procedure SetErrorDescription(Index: Integer; const Astring: string);
    function  ErrorDescription_Specified(Index: Integer): boolean;
    procedure SetVCN(Index: Integer; const Astring: string);
    function  VCN_Specified(Index: Integer): boolean;
    procedure SetMPCode(Index: Integer; const Astring: string);
    function  MPCode_Specified(Index: Integer): boolean;
    procedure SetCardType(Index: Integer; const Astring: string);
    function  CardType_Specified(Index: Integer): boolean;
    procedure SetIssuerName(Index: Integer; const Astring: string);
    function  IssuerName_Specified(Index: Integer): boolean;
    procedure SetAcquirerName(Index: Integer; const Astring: string);
    function  AcquirerName_Specified(Index: Integer): boolean;
    procedure SetTaxNumber(Index: Integer; const Astring: string);
    function  TaxNumber_Specified(Index: Integer): boolean;
    procedure SetLoyaltyMemberId(Index: Integer; const Astring: string);
    function  LoyaltyMemberId_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property TransactionId:    guid         read FTransactionId write FTransactionId;
    property Status:           Integer      read FStatus write FStatus;
    property ReferenceId:      string       Index (IS_OPTN) read FReferenceId write SetReferenceId stored ReferenceId_Specified;
    property ExtReferenceId:   string       Index (IS_OPTN) read FExtReferenceId write SetExtReferenceId stored ExtReferenceId_Specified;
    property Amount:           string       Index (IS_OPTN) read FAmount write SetAmount stored Amount_Specified;
    property ErrorDescription: string       Index (IS_OPTN) read FErrorDescription write SetErrorDescription stored ErrorDescription_Specified;
    property ErrorCode:        Integer      read FErrorCode write FErrorCode;
    property LastAccess:       TXSDateTime  read FLastAccess write FLastAccess;
    property VCN:              string       Index (IS_OPTN) read FVCN write SetVCN stored VCN_Specified;
    property MPCode:           string       Index (IS_OPTN) read FMPCode write SetMPCode stored MPCode_Specified;
    property CardType:         string       Index (IS_OPTN) read FCardType write SetCardType stored CardType_Specified;
    property SerialNumber:     Integer      read FSerialNumber write FSerialNumber;
    property IssuerName:       string       Index (IS_OPTN) read FIssuerName write SetIssuerName stored IssuerName_Specified;
    property AcquirerName:     string       Index (IS_OPTN) read FAcquirerName write SetAcquirerName stored AcquirerName_Specified;
    property TID:              Integer      read FTID write FTID;
    property TaxNumber:        string       Index (IS_OPTN) read FTaxNumber write SetTaxNumber stored TaxNumber_Specified;
    property LoyaltyMemberId:  string       Index (IS_OPTN) read FLoyaltyMemberId write SetLoyaltyMemberId stored LoyaltyMemberId_Specified;
  end;



  // ************************************************************************ //
  // XML       : dragonData, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  dragonData = class(TRemotable)
  private
    Ftimetable: timetable;
    Ftimetable_Specified: boolean;
    procedure Settimetable(Index: Integer; const Atimetable: timetable);
    function  timetable_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property timetable: timetable  Index (IS_OPTN) read Ftimetable write Settimetable stored timetable_Specified;
  end;



  // ************************************************************************ //
  // XML       : detail_pl, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  detail_pl = class(TRemotable)
  private
    Fid_status: Integer;
    Fid_price: Integer;
    Fstatus_name: string;
    Fstatus_name_Specified: boolean;
    Fprice: TXSDecimal;
    Fid_tax_group: Integer;
    Ftax_percent: TXSDecimal;
    procedure Setstatus_name(Index: Integer; const Astring: string);
    function  status_name_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property id_status:    Integer     read Fid_status write Fid_status;
    property id_price:     Integer     read Fid_price write Fid_price;
    property status_name:  string      Index (IS_OPTN) read Fstatus_name write Setstatus_name stored status_name_Specified;
    property price:        TXSDecimal  read Fprice write Fprice;
    property id_tax_group: Integer     read Fid_tax_group write Fid_tax_group;
    property tax_percent:  TXSDecimal  read Ftax_percent write Ftax_percent;
  end;



  // ************************************************************************ //
  // XML       : pricelist, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  pricelist = class(TRemotable)
  private
    Fid_org: Integer;
    Fid_svc: Integer;
    Fdate_svc: string;
    Fdate_svc_Specified: boolean;
    Fresult: Integer;
    Fdetail_pl: Array_Of_detail_pl2;
    Fdetail_pl_Specified: boolean;
    procedure Setdate_svc(Index: Integer; const Astring: string);
    function  date_svc_Specified(Index: Integer): boolean;
    procedure Setdetail_pl(Index: Integer; const AArray_Of_detail_pl2: Array_Of_detail_pl2);
    function  detail_pl_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property id_org:    Integer              read Fid_org write Fid_org;
    property id_svc:    Integer              read Fid_svc write Fid_svc;
    property date_svc:  string               Index (IS_OPTN) read Fdate_svc write Setdate_svc stored date_svc_Specified;
    property result:    Integer              read Fresult write Fresult;
    property detail_pl: Array_Of_detail_pl2  Index (IS_OPTN or IS_UNBD) read Fdetail_pl write Setdetail_pl stored detail_pl_Specified;
  end;



  // ************************************************************************ //
  // XML       : detail_tt, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  detail_tt = class(TRemotable)
  private
    Fid_timetbl: Integer;
    Fhour: Int64;
    Finfo: string;
    Finfo_Specified: boolean;
    Ffree_qty: TXSDecimal;
    procedure Setinfo(Index: Integer; const Astring: string);
    function  info_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property id_timetbl: Integer     read Fid_timetbl write Fid_timetbl;
    property hour:       Int64       read Fhour write Fhour;
    property info:       string      Index (IS_OPTN) read Finfo write Setinfo stored info_Specified;
    property free_qty:   TXSDecimal  read Ffree_qty write Ffree_qty;
  end;



  // ************************************************************************ //
  // XML       : timetable, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  timetable = class(TRemotable)
  private
    Fid_org: Integer;
    Fid_svc: Integer;
    Fid_svcevent: Integer;
    Fdate_ttbl: string;
    Fdate_ttbl_Specified: boolean;
    Fresult: Byte;
    Fdetail_tt: Array_Of_detail_tt;
    Fdetail_tt_Specified: boolean;
    procedure Setdate_ttbl(Index: Integer; const Astring: string);
    function  date_ttbl_Specified(Index: Integer): boolean;
    procedure Setdetail_tt(Index: Integer; const AArray_Of_detail_tt: Array_Of_detail_tt);
    function  detail_tt_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property id_org:      Integer             read Fid_org write Fid_org;
    property id_svc:      Integer             read Fid_svc write Fid_svc;
    property id_svcevent: Integer             read Fid_svcevent write Fid_svcevent;
    property date_ttbl:   string              Index (IS_OPTN) read Fdate_ttbl write Setdate_ttbl stored date_ttbl_Specified;
    property result:      Byte                read Fresult write Fresult;
    property detail_tt:   Array_Of_detail_tt  Index (IS_OPTN or IS_UNBD) read Fdetail_tt write Setdetail_tt stored detail_tt_Specified;
  end;

  ArrayOfCrppQueryDocument = array of CrppQueryDocument;   { "http://ros.si/mh"[GblCplx] }


  // ************************************************************************ //
  // XML       : CrppQueryDocumentsRsTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  CrppQueryDocumentsRsTp = class(ResponseType)
  private
    FDocuments: ArrayOfCrppQueryDocument;
    FDocuments_Specified: boolean;
    procedure SetDocuments(Index: Integer; const AArrayOfCrppQueryDocument: ArrayOfCrppQueryDocument);
    function  Documents_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property Documents: ArrayOfCrppQueryDocument  Index (IS_OPTN) read FDocuments write SetDocuments stored Documents_Specified;
  end;



  // ************************************************************************ //
  // XML       : CrppQueryDocument, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  CrppQueryDocument = class(TRemotable)
  private
    Fid: string;
    Fid_Specified: boolean;
    FuniqueId: string;
    FuniqueId_Specified: boolean;
    FrepositoryUniqueId: string;
    FrepositoryUniqueId_Specified: boolean;
    FhomeCommunityId: string;
    FhomeCommunityId_Specified: boolean;
    FauthorInstitution: string;
    FauthorInstitution_Specified: boolean;
    FauthorPerson: string;
    FauthorPerson_Specified: boolean;
    Ftitle: string;
    Ftitle_Specified: boolean;
    Fmimetype: string;
    Fmimetype_Specified: boolean;
    procedure Setid(Index: Integer; const Astring: string);
    function  id_Specified(Index: Integer): boolean;
    procedure SetuniqueId(Index: Integer; const Astring: string);
    function  uniqueId_Specified(Index: Integer): boolean;
    procedure SetrepositoryUniqueId(Index: Integer; const Astring: string);
    function  repositoryUniqueId_Specified(Index: Integer): boolean;
    procedure SethomeCommunityId(Index: Integer; const Astring: string);
    function  homeCommunityId_Specified(Index: Integer): boolean;
    procedure SetauthorInstitution(Index: Integer; const Astring: string);
    function  authorInstitution_Specified(Index: Integer): boolean;
    procedure SetauthorPerson(Index: Integer; const Astring: string);
    function  authorPerson_Specified(Index: Integer): boolean;
    procedure Settitle(Index: Integer; const Astring: string);
    function  title_Specified(Index: Integer): boolean;
    procedure Setmimetype(Index: Integer; const Astring: string);
    function  mimetype_Specified(Index: Integer): boolean;
  published
    property id:                 string  Index (IS_OPTN) read Fid write Setid stored id_Specified;
    property uniqueId:           string  Index (IS_OPTN) read FuniqueId write SetuniqueId stored uniqueId_Specified;
    property repositoryUniqueId: string  Index (IS_OPTN) read FrepositoryUniqueId write SetrepositoryUniqueId stored repositoryUniqueId_Specified;
    property homeCommunityId:    string  Index (IS_OPTN) read FhomeCommunityId write SethomeCommunityId stored homeCommunityId_Specified;
    property authorInstitution:  string  Index (IS_OPTN) read FauthorInstitution write SetauthorInstitution stored authorInstitution_Specified;
    property authorPerson:       string  Index (IS_OPTN) read FauthorPerson write SetauthorPerson stored authorPerson_Specified;
    property title:              string  Index (IS_OPTN) read Ftitle write Settitle stored title_Specified;
    property mimetype:           string  Index (IS_OPTN) read Fmimetype write Setmimetype stored mimetype_Specified;
  end;



  // ************************************************************************ //
  // XML       : dragonData, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  dragonData2 = class(TRemotable)
  private
    Fpricelist: pricelist2;
    Fpricelist_Specified: boolean;
    procedure Setpricelist(Index: Integer; const Apricelist2: pricelist2);
    function  pricelist_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property pricelist: pricelist2  Index (IS_OPTN) read Fpricelist write Setpricelist stored pricelist_Specified;
  end;



  // ************************************************************************ //
  // XML       : DragonGetPricelistResult, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  DragonGetPricelistResult = class(TRemotable)
  private
    Fpricelist: pricelist;
    Fpricelist_Specified: boolean;
    procedure Setpricelist(Index: Integer; const Apricelist: pricelist);
    function  pricelist_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property pricelist: pricelist  Index (IS_OPTN) read Fpricelist write Setpricelist stored pricelist_Specified;
  end;



  // ************************************************************************ //
  // XML       : detail_pl, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  detail_pl2 = class(TRemotable)
  private
    Fid_status: Integer;
    Fid_price: Integer;
    Fstatus_name: string;
    Fstatus_name_Specified: boolean;
    Fprice: TXSDecimal;
    Fid_tax_group: Integer;
    Ftax_percent: TXSDecimal;
    procedure Setstatus_name(Index: Integer; const Astring: string);
    function  status_name_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property id_status:    Integer     read Fid_status write Fid_status;
    property id_price:     Integer     read Fid_price write Fid_price;
    property status_name:  string      Index (IS_OPTN) read Fstatus_name write Setstatus_name stored status_name_Specified;
    property price:        TXSDecimal  read Fprice write Fprice;
    property id_tax_group: Integer     read Fid_tax_group write Fid_tax_group;
    property tax_percent:  TXSDecimal  read Ftax_percent write Ftax_percent;
  end;



  // ************************************************************************ //
  // XML       : pricelist, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  pricelist2 = class(TRemotable)
  private
    Fid_org: Integer;
    Fid_svc: Integer;
    Fdate_svc: string;
    Fdate_svc_Specified: boolean;
    Fresult: Integer;
    Fdetail_pl: Array_Of_detail_pl;
    Fdetail_pl_Specified: boolean;
    procedure Setdate_svc(Index: Integer; const Astring: string);
    function  date_svc_Specified(Index: Integer): boolean;
    procedure Setdetail_pl(Index: Integer; const AArray_Of_detail_pl: Array_Of_detail_pl);
    function  detail_pl_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property id_org:    Integer             read Fid_org write Fid_org;
    property id_svc:    Integer             read Fid_svc write Fid_svc;
    property date_svc:  string              Index (IS_OPTN) read Fdate_svc write Setdate_svc stored date_svc_Specified;
    property result:    Integer             read Fresult write Fresult;
    property detail_pl: Array_Of_detail_pl  Index (IS_OPTN or IS_UNBD) read Fdetail_pl write Setdetail_pl stored detail_pl_Specified;
  end;



  // ************************************************************************ //
  // XML       : reservation_detail, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  reservation_detail = class(TRemotable)
  private
    Fid_svc: Integer;
    Fid_svcevent: Integer;
    Fid_timetable: Integer;
    Fid_price: Integer;
    Fdate_svc: string;
    Fdate_svc_Specified: boolean;
    Fqty: TXSDecimal;
    Fsurvey_text: string;
    Fsurvey_text_Specified: boolean;
    Fresult: Integer;
    procedure Setdate_svc(Index: Integer; const Astring: string);
    function  date_svc_Specified(Index: Integer): boolean;
    procedure Setsurvey_text(Index: Integer; const Astring: string);
    function  survey_text_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property id_svc:       Integer     read Fid_svc write Fid_svc;
    property id_svcevent:  Integer     read Fid_svcevent write Fid_svcevent;
    property id_timetable: Integer     read Fid_timetable write Fid_timetable;
    property id_price:     Integer     read Fid_price write Fid_price;
    property date_svc:     string      Index (IS_OPTN) read Fdate_svc write Setdate_svc stored date_svc_Specified;
    property qty:          TXSDecimal  read Fqty write Fqty;
    property survey_text:  string      Index (IS_OPTN) read Fsurvey_text write Setsurvey_text stored survey_text_Specified;
    property result:       Integer     read Fresult write Fresult;
  end;



  // ************************************************************************ //
  // XML       : reservation, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  reservation = class(TRemotable)
  private
    Fid_tran: Integer;
    Fid_org: Integer;
    Fdate: string;
    Fdate_Specified: boolean;
    Fid_client: Integer;
    Fresult: Integer;
    Fnote: string;
    Fnote_Specified: boolean;
    Freservation_detail: Array_Of_reservation_detail;
    Freservation_detail_Specified: boolean;
    procedure Setdate(Index: Integer; const Astring: string);
    function  date_Specified(Index: Integer): boolean;
    procedure Setnote(Index: Integer; const Astring: string);
    function  note_Specified(Index: Integer): boolean;
    procedure Setreservation_detail(Index: Integer; const AArray_Of_reservation_detail: Array_Of_reservation_detail);
    function  reservation_detail_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property id_tran:            Integer                      read Fid_tran write Fid_tran;
    property id_org:             Integer                      read Fid_org write Fid_org;
    property date:               string                       Index (IS_OPTN) read Fdate write Setdate stored date_Specified;
    property id_client:          Integer                      read Fid_client write Fid_client;
    property result:             Integer                      read Fresult write Fresult;
    property note:               string                       Index (IS_OPTN) read Fnote write Setnote stored note_Specified;
    property reservation_detail: Array_Of_reservation_detail  Index (IS_OPTN or IS_UNBD) read Freservation_detail write Setreservation_detail stored reservation_detail_Specified;
  end;



  // ************************************************************************ //
  // XML       : DragonSetReservationResult, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  DragonSetReservationResult = class(TRemotable)
  private
    Freservation: reservation;
    Freservation_Specified: boolean;
    procedure Setreservation(Index: Integer; const Areservation: reservation);
    function  reservation_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property reservation: reservation  Index (IS_OPTN) read Freservation write Setreservation stored reservation_Specified;
  end;



  // ************************************************************************ //
  // XML       : dragonData, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  dragonData3 = class(TRemotable)
  private
    Freservation: reservation3;
    Freservation_Specified: boolean;
    procedure Setreservation(Index: Integer; const Areservation3: reservation3);
    function  reservation_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property reservation: reservation3  Index (IS_OPTN) read Freservation write Setreservation stored reservation_Specified;
  end;



  // ************************************************************************ //
  // XML       : reservation, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  reservation2 = class(TRemotable)
  private
    Fid_tran: Integer;
    Fid_org: Integer;
    Fresult: Integer;
  published
    property id_tran: Integer  read Fid_tran write Fid_tran;
    property id_org:  Integer  read Fid_org write Fid_org;
    property result:  Integer  read Fresult write Fresult;
  end;



  // ************************************************************************ //
  // XML       : DragonCancelReservationResult, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  DragonCancelReservationResult = class(TRemotable)
  private
    Freservation: reservation2;
    Freservation_Specified: boolean;
    procedure Setreservation(Index: Integer; const Areservation2: reservation2);
    function  reservation_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property reservation: reservation2  Index (IS_OPTN) read Freservation write Setreservation stored reservation_Specified;
  end;



  // ************************************************************************ //
  // XML       : reservation, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  reservation3 = class(TRemotable)
  private
    Fid_tran: Integer;
    Fid_org: Integer;
    Fresult: Integer;
  published
    property id_tran: Integer  read Fid_tran write Fid_tran;
    property id_org:  Integer  read Fid_org write Fid_org;
    property result:  Integer  read Fresult write Fresult;
  end;



  // ************************************************************************ //
  // XML       : detail_tt, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  detail_tt2 = class(TRemotable)
  private
    Fid_timetbl: Integer;
    Fhour: Int64;
    Finfo: string;
    Finfo_Specified: boolean;
    Ffree_qty: TXSDecimal;
    procedure Setinfo(Index: Integer; const Astring: string);
    function  info_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property id_timetbl: Integer     read Fid_timetbl write Fid_timetbl;
    property hour:       Int64       read Fhour write Fhour;
    property info:       string      Index (IS_OPTN) read Finfo write Setinfo stored info_Specified;
    property free_qty:   TXSDecimal  read Ffree_qty write Ffree_qty;
  end;



  // ************************************************************************ //
  // XML       : timetable, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  timetable2 = class(TRemotable)
  private
    Fid_org: Integer;
    Fid_svc: Integer;
    Fid_svcevent: Integer;
    Fdate_ttbl: string;
    Fdate_ttbl_Specified: boolean;
    Fresult: Byte;
    Fdetail_tt: Array_Of_detail_tt2;
    Fdetail_tt_Specified: boolean;
    procedure Setdate_ttbl(Index: Integer; const Astring: string);
    function  date_ttbl_Specified(Index: Integer): boolean;
    procedure Setdetail_tt(Index: Integer; const AArray_Of_detail_tt2: Array_Of_detail_tt2);
    function  detail_tt_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property id_org:      Integer              read Fid_org write Fid_org;
    property id_svc:      Integer              read Fid_svc write Fid_svc;
    property id_svcevent: Integer              read Fid_svcevent write Fid_svcevent;
    property date_ttbl:   string               Index (IS_OPTN) read Fdate_ttbl write Setdate_ttbl stored date_ttbl_Specified;
    property result:      Byte                 read Fresult write Fresult;
    property detail_tt:   Array_Of_detail_tt2  Index (IS_OPTN or IS_UNBD) read Fdetail_tt write Setdetail_tt stored detail_tt_Specified;
  end;



  // ************************************************************************ //
  // XML       : DragonGetTimeTableResult, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  DragonGetTimeTableResult = class(TRemotable)
  private
    Ftimetable: timetable2;
    Ftimetable_Specified: boolean;
    procedure Settimetable(Index: Integer; const Atimetable2: timetable2);
    function  timetable_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property timetable: timetable2  Index (IS_OPTN) read Ftimetable write Settimetable stored timetable_Specified;
  end;



  // ************************************************************************ //
  // XML       : NF_StornoRefDocument, global, <complexType>
  // Namespace : http://edavki.durs.si/Documents/Schemas/NF_Storno_1.xsd
  // ************************************************************************ //
  NF_StornoRefDocument = class(TRemotable)
  private
    FDocumentNumber: string;
    FDocumentNumber_Specified: boolean;
    FDocumentNumberAdditional: string;
    FDocumentNumberAdditional_Specified: boolean;
    FDepositedDate: TXSDateTime;
    FDepositedDate_Specified: boolean;
    FDepositorName: string;
    FDepositorName_Specified: boolean;
    FFormCode: string;
    FFormCode_Specified: boolean;
    FReason: string;
    FReason_Specified: boolean;
    procedure SetDocumentNumber(Index: Integer; const Astring: string);
    function  DocumentNumber_Specified(Index: Integer): boolean;
    procedure SetDocumentNumberAdditional(Index: Integer; const Astring: string);
    function  DocumentNumberAdditional_Specified(Index: Integer): boolean;
    procedure SetDepositedDate(Index: Integer; const ATXSDateTime: TXSDateTime);
    function  DepositedDate_Specified(Index: Integer): boolean;
    procedure SetDepositorName(Index: Integer; const Astring: string);
    function  DepositorName_Specified(Index: Integer): boolean;
    procedure SetFormCode(Index: Integer; const Astring: string);
    function  FormCode_Specified(Index: Integer): boolean;
    procedure SetReason(Index: Integer; const Astring: string);
    function  Reason_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property DocumentNumber:           string       Index (IS_OPTN) read FDocumentNumber write SetDocumentNumber stored DocumentNumber_Specified;
    property DocumentNumberAdditional: string       Index (IS_OPTN) read FDocumentNumberAdditional write SetDocumentNumberAdditional stored DocumentNumberAdditional_Specified;
    property DepositedDate:            TXSDateTime  Index (IS_OPTN) read FDepositedDate write SetDepositedDate stored DepositedDate_Specified;
    property DepositorName:            string       Index (IS_OPTN) read FDepositorName write SetDepositorName stored DepositorName_Specified;
    property FormCode:                 string       Index (IS_OPTN) read FFormCode write SetFormCode stored FormCode_Specified;
    property Reason:                   string       Index (IS_OPTN) read FReason write SetReason stored Reason_Specified;
  end;



  // ************************************************************************ //
  // XML       : reservation_detail, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  reservation_detail2 = class(TRemotable)
  private
    Fid_svc: Integer;
    Fid_svcevent: Integer;
    Fid_timetable: Integer;
    Fid_price: Integer;
    Fdate_svc: string;
    Fdate_svc_Specified: boolean;
    Fqty: TXSDecimal;
    Fsurvey_text: string;
    Fsurvey_text_Specified: boolean;
    Fresult: Integer;
    procedure Setdate_svc(Index: Integer; const Astring: string);
    function  date_svc_Specified(Index: Integer): boolean;
    procedure Setsurvey_text(Index: Integer; const Astring: string);
    function  survey_text_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property id_svc:       Integer     read Fid_svc write Fid_svc;
    property id_svcevent:  Integer     read Fid_svcevent write Fid_svcevent;
    property id_timetable: Integer     read Fid_timetable write Fid_timetable;
    property id_price:     Integer     read Fid_price write Fid_price;
    property date_svc:     string      Index (IS_OPTN) read Fdate_svc write Setdate_svc stored date_svc_Specified;
    property qty:          TXSDecimal  read Fqty write Fqty;
    property survey_text:  string      Index (IS_OPTN) read Fsurvey_text write Setsurvey_text stored survey_text_Specified;
    property result:       Integer     read Fresult write Fresult;
  end;



  // ************************************************************************ //
  // XML       : reservation, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  reservation4 = class(TRemotable)
  private
    Fid_tran: Integer;
    Fid_org: Integer;
    Fdate: string;
    Fdate_Specified: boolean;
    Fid_client: Integer;
    Fresult: Integer;
    Fnote: string;
    Fnote_Specified: boolean;
    Freservation_detail: Array_Of_reservation_detail2;
    Freservation_detail_Specified: boolean;
    procedure Setdate(Index: Integer; const Astring: string);
    function  date_Specified(Index: Integer): boolean;
    procedure Setnote(Index: Integer; const Astring: string);
    function  note_Specified(Index: Integer): boolean;
    procedure Setreservation_detail(Index: Integer; const AArray_Of_reservation_detail2: Array_Of_reservation_detail2);
    function  reservation_detail_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property id_tran:            Integer                       read Fid_tran write Fid_tran;
    property id_org:             Integer                       read Fid_org write Fid_org;
    property date:               string                        Index (IS_OPTN) read Fdate write Setdate stored date_Specified;
    property id_client:          Integer                       read Fid_client write Fid_client;
    property result:             Integer                       read Fresult write Fresult;
    property note:               string                        Index (IS_OPTN) read Fnote write Setnote stored note_Specified;
    property reservation_detail: Array_Of_reservation_detail2  Index (IS_OPTN or IS_UNBD) read Freservation_detail write Setreservation_detail stored reservation_detail_Specified;
  end;



  // ************************************************************************ //
  // XML       : dragonData, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  dragonData4 = class(TRemotable)
  private
    Freservation: reservation4;
    Freservation_Specified: boolean;
    procedure Setreservation(Index: Integer; const Areservation4: reservation4);
    function  reservation_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property reservation: reservation4  Index (IS_OPTN) read Freservation write Setreservation stored reservation_Specified;
  end;



  // ************************************************************************ //
  // XML       : PalisadaReservationTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  PalisadaReservationTp = class(TRemotable)
  private
    Freservation: string;
    Freservation_Specified: boolean;
    Fparcel_number: string;
    Fparcel_number_Specified: boolean;
    Froom_number: string;
    Froom_number_Specified: boolean;
    Fregistration_numbers: ArrayOfString;
    Fregistration_numbers_Specified: boolean;
    Frestriction_start_time: string;
    Frestriction_start_time_Specified: boolean;
    Frestriction_end_time: string;
    Frestriction_end_time_Specified: boolean;
    Fproperty_id: string;
    Fproperty_id_Specified: boolean;
    Fspace_id: string;
    Fspace_id_Specified: boolean;
    procedure Setreservation(Index: Integer; const Astring: string);
    function  reservation_Specified(Index: Integer): boolean;
    procedure Setparcel_number(Index: Integer; const Astring: string);
    function  parcel_number_Specified(Index: Integer): boolean;
    procedure Setroom_number(Index: Integer; const Astring: string);
    function  room_number_Specified(Index: Integer): boolean;
    procedure Setregistration_numbers(Index: Integer; const AArrayOfString: ArrayOfString);
    function  registration_numbers_Specified(Index: Integer): boolean;
    procedure Setrestriction_start_time(Index: Integer; const Astring: string);
    function  restriction_start_time_Specified(Index: Integer): boolean;
    procedure Setrestriction_end_time(Index: Integer; const Astring: string);
    function  restriction_end_time_Specified(Index: Integer): boolean;
    procedure Setproperty_id(Index: Integer; const Astring: string);
    function  property_id_Specified(Index: Integer): boolean;
    procedure Setspace_id(Index: Integer; const Astring: string);
    function  space_id_Specified(Index: Integer): boolean;
  published
    property reservation:            string         Index (IS_OPTN) read Freservation write Setreservation stored reservation_Specified;
    property parcel_number:          string         Index (IS_OPTN) read Fparcel_number write Setparcel_number stored parcel_number_Specified;
    property room_number:            string         Index (IS_OPTN) read Froom_number write Setroom_number stored room_number_Specified;
    property registration_numbers:   ArrayOfString  Index (IS_OPTN) read Fregistration_numbers write Setregistration_numbers stored registration_numbers_Specified;
    property restriction_start_time: string         Index (IS_OPTN) read Frestriction_start_time write Setrestriction_start_time stored restriction_start_time_Specified;
    property restriction_end_time:   string         Index (IS_OPTN) read Frestriction_end_time write Setrestriction_end_time stored restriction_end_time_Specified;
    property property_id:            string         Index (IS_OPTN) read Fproperty_id write Setproperty_id stored property_id_Specified;
    property space_id:               string         Index (IS_OPTN) read Fspace_id write Setspace_id stored space_id_Specified;
  end;



  // ************************************************************************ //
  // XML       : OnityRsTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  OnityRsTp = class(ResponseType)
  private
    FOnity: OnityResponseType;
    FOnity_Specified: boolean;
    procedure SetOnity(Index: Integer; const AOnityResponseType: OnityResponseType);
    function  Onity_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property Onity: OnityResponseType  Index (IS_OPTN) read FOnity write SetOnity stored Onity_Specified;
  end;



  // ************************************************************************ //
  // XML       : Person, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  Person = class(TRemotable)
  private
    FrcgId: Integer;
    FshortDescription: string;
    FshortDescription_Specified: boolean;
    Farea: string;
    Farea_Specified: boolean;
    FserviceType: string;
    FserviceType_Specified: boolean;
    FrosNumbers: string;
    FrosNumbers_Specified: boolean;
    Flanguage: string;
    Flanguage_Specified: boolean;
    FcommunicationFrom: string;
    FcommunicationFrom_Specified: boolean;
    Fstatus: string;
    Fstatus_Specified: boolean;
    FrcgPersonId: Integer;
    FpersonCountry: string;
    FpersonCountry_Specified: boolean;
    FpersonAddress: string;
    FpersonAddress_Specified: boolean;
    FpersonEmail: string;
    FpersonEmail_Specified: boolean;
    FpersonFirstName: string;
    FpersonFirstName_Specified: boolean;
    FpersonLastName: string;
    FpersonLastName_Specified: boolean;
    FpersonPhoneNumber: string;
    FpersonPhoneNumber_Specified: boolean;
    FpersonHouseNumber: string;
    FpersonHouseNumber_Specified: boolean;
    FpersonExtraHouseNumber: string;
    FpersonExtraHouseNumber_Specified: boolean;
    FpersonMunicipality: string;
    FpersonMunicipality_Specified: boolean;
    FpersonPlace: string;
    FpersonPlace_Specified: boolean;
    FpersonPostalNumber: string;
    FpersonPostalNumber_Specified: boolean;
    FpersonPostalOffice: string;
    FpersonPostalOffice_Specified: boolean;
    FpersonSpokenLanguages: string;
    FpersonSpokenLanguages_Specified: boolean;
    procedure SetshortDescription(Index: Integer; const Astring: string);
    function  shortDescription_Specified(Index: Integer): boolean;
    procedure Setarea(Index: Integer; const Astring: string);
    function  area_Specified(Index: Integer): boolean;
    procedure SetserviceType(Index: Integer; const Astring: string);
    function  serviceType_Specified(Index: Integer): boolean;
    procedure SetrosNumbers(Index: Integer; const Astring: string);
    function  rosNumbers_Specified(Index: Integer): boolean;
    procedure Setlanguage(Index: Integer; const Astring: string);
    function  language_Specified(Index: Integer): boolean;
    procedure SetcommunicationFrom(Index: Integer; const Astring: string);
    function  communicationFrom_Specified(Index: Integer): boolean;
    procedure Setstatus(Index: Integer; const Astring: string);
    function  status_Specified(Index: Integer): boolean;
    procedure SetpersonCountry(Index: Integer; const Astring: string);
    function  personCountry_Specified(Index: Integer): boolean;
    procedure SetpersonAddress(Index: Integer; const Astring: string);
    function  personAddress_Specified(Index: Integer): boolean;
    procedure SetpersonEmail(Index: Integer; const Astring: string);
    function  personEmail_Specified(Index: Integer): boolean;
    procedure SetpersonFirstName(Index: Integer; const Astring: string);
    function  personFirstName_Specified(Index: Integer): boolean;
    procedure SetpersonLastName(Index: Integer; const Astring: string);
    function  personLastName_Specified(Index: Integer): boolean;
    procedure SetpersonPhoneNumber(Index: Integer; const Astring: string);
    function  personPhoneNumber_Specified(Index: Integer): boolean;
    procedure SetpersonHouseNumber(Index: Integer; const Astring: string);
    function  personHouseNumber_Specified(Index: Integer): boolean;
    procedure SetpersonExtraHouseNumber(Index: Integer; const Astring: string);
    function  personExtraHouseNumber_Specified(Index: Integer): boolean;
    procedure SetpersonMunicipality(Index: Integer; const Astring: string);
    function  personMunicipality_Specified(Index: Integer): boolean;
    procedure SetpersonPlace(Index: Integer; const Astring: string);
    function  personPlace_Specified(Index: Integer): boolean;
    procedure SetpersonPostalNumber(Index: Integer; const Astring: string);
    function  personPostalNumber_Specified(Index: Integer): boolean;
    procedure SetpersonPostalOffice(Index: Integer; const Astring: string);
    function  personPostalOffice_Specified(Index: Integer): boolean;
    procedure SetpersonSpokenLanguages(Index: Integer; const Astring: string);
    function  personSpokenLanguages_Specified(Index: Integer): boolean;
  published
    property rcgId:                  Integer  read FrcgId write FrcgId;
    property shortDescription:       string   Index (IS_OPTN) read FshortDescription write SetshortDescription stored shortDescription_Specified;
    property area:                   string   Index (IS_OPTN) read Farea write Setarea stored area_Specified;
    property serviceType:            string   Index (IS_OPTN) read FserviceType write SetserviceType stored serviceType_Specified;
    property rosNumbers:             string   Index (IS_OPTN) read FrosNumbers write SetrosNumbers stored rosNumbers_Specified;
    property language:               string   Index (IS_OPTN) read Flanguage write Setlanguage stored language_Specified;
    property communicationFrom:      string   Index (IS_OPTN) read FcommunicationFrom write SetcommunicationFrom stored communicationFrom_Specified;
    property status:                 string   Index (IS_OPTN) read Fstatus write Setstatus stored status_Specified;
    property rcgPersonId:            Integer  read FrcgPersonId write FrcgPersonId;
    property personCountry:          string   Index (IS_OPTN) read FpersonCountry write SetpersonCountry stored personCountry_Specified;
    property personAddress:          string   Index (IS_OPTN) read FpersonAddress write SetpersonAddress stored personAddress_Specified;
    property personEmail:            string   Index (IS_OPTN) read FpersonEmail write SetpersonEmail stored personEmail_Specified;
    property personFirstName:        string   Index (IS_OPTN) read FpersonFirstName write SetpersonFirstName stored personFirstName_Specified;
    property personLastName:         string   Index (IS_OPTN) read FpersonLastName write SetpersonLastName stored personLastName_Specified;
    property personPhoneNumber:      string   Index (IS_OPTN) read FpersonPhoneNumber write SetpersonPhoneNumber stored personPhoneNumber_Specified;
    property personHouseNumber:      string   Index (IS_OPTN) read FpersonHouseNumber write SetpersonHouseNumber stored personHouseNumber_Specified;
    property personExtraHouseNumber: string   Index (IS_OPTN) read FpersonExtraHouseNumber write SetpersonExtraHouseNumber stored personExtraHouseNumber_Specified;
    property personMunicipality:     string   Index (IS_OPTN) read FpersonMunicipality write SetpersonMunicipality stored personMunicipality_Specified;
    property personPlace:            string   Index (IS_OPTN) read FpersonPlace write SetpersonPlace stored personPlace_Specified;
    property personPostalNumber:     string   Index (IS_OPTN) read FpersonPostalNumber write SetpersonPostalNumber stored personPostalNumber_Specified;
    property personPostalOffice:     string   Index (IS_OPTN) read FpersonPostalOffice write SetpersonPostalOffice stored personPostalOffice_Specified;
    property personSpokenLanguages:  string   Index (IS_OPTN) read FpersonSpokenLanguages write SetpersonSpokenLanguages stored personSpokenLanguages_Specified;
  end;



  // ************************************************************************ //
  // XML       : SetSlipEmaRqTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  SetSlipEmaRqTp = class(TRemotable)
  private
    FSTEVILKA_RACUNA: Integer;
    FPOZICIJA_ID: Integer;
    FSTEVILKA_KARTICE: string;
    FSTEVILKA_KARTICE_Specified: boolean;
    FSLIP_PRINT: string;
    FSLIP_PRINT_Specified: boolean;
    FUSPELO: string;
    FUSPELO_Specified: boolean;
    FSLIP_PRINTS: string;
    FSLIP_PRINTS_Specified: boolean;
    FAVTORIZACIJA: string;
    FAVTORIZACIJA_Specified: boolean;
    FPROJEKT_ID: Integer;
    FACQTRANSREF: string;
    FACQTRANSREF_Specified: boolean;
    FSTTYPE: string;
    FSTTYPE_Specified: boolean;
    FAPPIDENTIFIER: string;
    FAPPIDENTIFIER_Specified: boolean;
    FAUTHREFERENCE: string;
    FAUTHREFERENCE_Specified: boolean;
    FAUTHNUMBER: string;
    FAUTHNUMBER_Specified: boolean;
    FCARDNUMBER: string;
    FCARDNUMBER_Specified: boolean;
    FACQREFERENCE: string;
    FACQREFERENCE_Specified: boolean;
    FSTRM_ID: Integer;
    FZNESEK_SLIP: TXSDecimal;
    FZNESEK: TXSDecimal;
    procedure SetSTEVILKA_KARTICE(Index: Integer; const Astring: string);
    function  STEVILKA_KARTICE_Specified(Index: Integer): boolean;
    procedure SetSLIP_PRINT(Index: Integer; const Astring: string);
    function  SLIP_PRINT_Specified(Index: Integer): boolean;
    procedure SetUSPELO(Index: Integer; const Astring: string);
    function  USPELO_Specified(Index: Integer): boolean;
    procedure SetSLIP_PRINTS(Index: Integer; const Astring: string);
    function  SLIP_PRINTS_Specified(Index: Integer): boolean;
    procedure SetAVTORIZACIJA(Index: Integer; const Astring: string);
    function  AVTORIZACIJA_Specified(Index: Integer): boolean;
    procedure SetACQTRANSREF(Index: Integer; const Astring: string);
    function  ACQTRANSREF_Specified(Index: Integer): boolean;
    procedure SetSTTYPE(Index: Integer; const Astring: string);
    function  STTYPE_Specified(Index: Integer): boolean;
    procedure SetAPPIDENTIFIER(Index: Integer; const Astring: string);
    function  APPIDENTIFIER_Specified(Index: Integer): boolean;
    procedure SetAUTHREFERENCE(Index: Integer; const Astring: string);
    function  AUTHREFERENCE_Specified(Index: Integer): boolean;
    procedure SetAUTHNUMBER(Index: Integer; const Astring: string);
    function  AUTHNUMBER_Specified(Index: Integer): boolean;
    procedure SetCARDNUMBER(Index: Integer; const Astring: string);
    function  CARDNUMBER_Specified(Index: Integer): boolean;
    procedure SetACQREFERENCE(Index: Integer; const Astring: string);
    function  ACQREFERENCE_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property STEVILKA_RACUNA:  Integer     read FSTEVILKA_RACUNA write FSTEVILKA_RACUNA;
    property POZICIJA_ID:      Integer     read FPOZICIJA_ID write FPOZICIJA_ID;
    property STEVILKA_KARTICE: string      Index (IS_OPTN) read FSTEVILKA_KARTICE write SetSTEVILKA_KARTICE stored STEVILKA_KARTICE_Specified;
    property SLIP_PRINT:       string      Index (IS_OPTN) read FSLIP_PRINT write SetSLIP_PRINT stored SLIP_PRINT_Specified;
    property USPELO:           string      Index (IS_OPTN) read FUSPELO write SetUSPELO stored USPELO_Specified;
    property SLIP_PRINTS:      string      Index (IS_OPTN) read FSLIP_PRINTS write SetSLIP_PRINTS stored SLIP_PRINTS_Specified;
    property AVTORIZACIJA:     string      Index (IS_OPTN) read FAVTORIZACIJA write SetAVTORIZACIJA stored AVTORIZACIJA_Specified;
    property PROJEKT_ID:       Integer     read FPROJEKT_ID write FPROJEKT_ID;
    property ACQTRANSREF:      string      Index (IS_OPTN) read FACQTRANSREF write SetACQTRANSREF stored ACQTRANSREF_Specified;
    property STTYPE:           string      Index (IS_OPTN) read FSTTYPE write SetSTTYPE stored STTYPE_Specified;
    property APPIDENTIFIER:    string      Index (IS_OPTN) read FAPPIDENTIFIER write SetAPPIDENTIFIER stored APPIDENTIFIER_Specified;
    property AUTHREFERENCE:    string      Index (IS_OPTN) read FAUTHREFERENCE write SetAUTHREFERENCE stored AUTHREFERENCE_Specified;
    property AUTHNUMBER:       string      Index (IS_OPTN) read FAUTHNUMBER write SetAUTHNUMBER stored AUTHNUMBER_Specified;
    property CARDNUMBER:       string      Index (IS_OPTN) read FCARDNUMBER write SetCARDNUMBER stored CARDNUMBER_Specified;
    property ACQREFERENCE:     string      Index (IS_OPTN) read FACQREFERENCE write SetACQREFERENCE stored ACQREFERENCE_Specified;
    property STRM_ID:          Integer     Index (IS_NLBL) read FSTRM_ID write FSTRM_ID;
    property ZNESEK_SLIP:      TXSDecimal  Index (IS_NLBL) read FZNESEK_SLIP write FZNESEK_SLIP;
    property ZNESEK:           TXSDecimal  Index (IS_NLBL) read FZNESEK write FZNESEK;
  end;

  ArrayOfPerson = array of Person;              { "http://ros.si/mh"[GblCplx] }


  // ************************************************************************ //
  // XML       : OpenedAgentEventsRsTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  OpenedAgentEventsRsTp = class(ResponseType)
  private
    FPersons: ArrayOfPerson;
    FPersons_Specified: boolean;
    procedure SetPersons(Index: Integer; const AArrayOfPerson: ArrayOfPerson);
    function  Persons_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property Persons: ArrayOfPerson  Index (IS_OPTN) read FPersons write SetPersons stored Persons_Specified;
  end;

  ArrayOfNapakaTp = array of NapakaTp;          { "http://ros.si/mh"[GblCplx] }


  // ************************************************************************ //
  // XML       : NapakaTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  NapakaTp = class(TRemotable)
  private
    FNapakaId: Integer;
    FVpisanoDanUra: TXSDateTime;
    FTip: string;
    FTip_Specified: boolean;
    FTekst: string;
    FTekst_Specified: boolean;
    FStrMestoId: Integer;
    FPrijavaId: Integer;
    procedure SetTip(Index: Integer; const Astring: string);
    function  Tip_Specified(Index: Integer): boolean;
    procedure SetTekst(Index: Integer; const Astring: string);
    function  Tekst_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property NapakaId:      Integer      read FNapakaId write FNapakaId;
    property VpisanoDanUra: TXSDateTime  read FVpisanoDanUra write FVpisanoDanUra;
    property Tip:           string       Index (IS_OPTN) read FTip write SetTip stored Tip_Specified;
    property Tekst:         string       Index (IS_OPTN) read FTekst write SetTekst stored Tekst_Specified;
    property StrMestoId:    Integer      Index (IS_NLBL) read FStrMestoId write FStrMestoId;
    property PrijavaId:     Integer      Index (IS_NLBL) read FPrijavaId write FPrijavaId;
  end;



  // ************************************************************************ //
  // XML       : GetNapakeRqTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  GetNapakeRqTp = class(TRemotable)
  private
    FTip: string;
    FTip_Specified: boolean;
    FStrMestoId: Integer;
    procedure SetTip(Index: Integer; const Astring: string);
    function  Tip_Specified(Index: Integer): boolean;
  published
    property Tip:        string   Index (IS_OPTN) read FTip write SetTip stored Tip_Specified;
    property StrMestoId: Integer  Index (IS_NLBL) read FStrMestoId write FStrMestoId;
  end;



  // ************************************************************************ //
  // XML       : GetNapakeRsTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  GetNapakeRsTp = class(ResponseType)
  private
    FNapake: ArrayOfNapakaTp;
    FNapake_Specified: boolean;
    procedure SetNapake(Index: Integer; const AArrayOfNapakaTp: ArrayOfNapakaTp);
    function  Napake_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property Napake: ArrayOfNapakaTp  Index (IS_OPTN) read FNapake write SetNapake stored Napake_Specified;
  end;



  // ************************************************************************ //
  // XML       : OnityCommonaccessarea, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  OnityCommonaccessarea = class(TRemotable)
  private
    FaccessAreaCode: string;
    FaccessAreaCode_Specified: boolean;
    FisEnabled: Boolean;
    FaccessAreaDescription: string;
    FaccessAreaDescription_Specified: boolean;
    F_default: Boolean;
    procedure SetaccessAreaCode(Index: Integer; const Astring: string);
    function  accessAreaCode_Specified(Index: Integer): boolean;
    procedure SetaccessAreaDescription(Index: Integer; const Astring: string);
    function  accessAreaDescription_Specified(Index: Integer): boolean;
  published
    property accessAreaCode:        string   Index (IS_OPTN) read FaccessAreaCode write SetaccessAreaCode stored accessAreaCode_Specified;
    property isEnabled:             Boolean  read FisEnabled write FisEnabled;
    property accessAreaDescription: string   Index (IS_OPTN) read FaccessAreaDescription write SetaccessAreaDescription stored accessAreaDescription_Specified;
    property _default:              Boolean  read F_default write F_default;
  end;

  ArrayOfOnityCommonaccessarea = array of OnityCommonaccessarea;   { "http://ros.si/mh"[GblCplx] }


  // ************************************************************************ //
  // XML       : OnityRequestType, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  OnityRequestType = class(TRemotable)
  private
    Fencoder: string;
    Fencoder_Specified: boolean;
    FkeyType: string;
    FkeyType_Specified: boolean;
    FnumberOfKeys: Integer;
    Fcard5erialNumbers: string;
    Fcard5erialNumbers_Specified: boolean;
    FkeyRequestor: string;
    FkeyRequestor_Specified: boolean;
    FkeyFormat: string;
    FkeyFormat_Specified: boolean;
    FcardType: string;
    FcardType_Specified: boolean;
    FroomNumber: string;
    FroomNumber_Specified: boolean;
    FroomType: string;
    FroomType_Specified: boolean;
    FadditionalRooms: ArrayOfString;
    FadditionalRooms_Specified: boolean;
    FcommonAccessAreas: ArrayOfOnityCommonaccessarea;
    FcommonAccessAreas_Specified: boolean;
    FaccountIdentifier: string;
    FaccountIdentifier_Specified: boolean;
    FkeyCreationTime: string;
    FkeyCreationTime_Specified: boolean;
    FkeyExpirationTime: string;
    FkeyExpirationTime_Specified: boolean;
    FkeyStartTime: string;
    FkeyStartTime_Specified: boolean;
    Ftrack1Data: string;
    Ftrack1Data_Specified: boolean;
    Ftrack2Data: string;
    Ftrack2Data_Specified: boolean;
    FhotelCode: string;
    FhotelCode_Specified: boolean;
    FconfirmationNumber: string;
    FconfirmationNumber_Specified: boolean;
    FencoderTimeOutValue: Integer;
    FdigitalKeyPayload: string;
    FdigitalKeyPayload_Specified: boolean;
    procedure Setencoder(Index: Integer; const Astring: string);
    function  encoder_Specified(Index: Integer): boolean;
    procedure SetkeyType(Index: Integer; const Astring: string);
    function  keyType_Specified(Index: Integer): boolean;
    procedure Setcard5erialNumbers(Index: Integer; const Astring: string);
    function  card5erialNumbers_Specified(Index: Integer): boolean;
    procedure SetkeyRequestor(Index: Integer; const Astring: string);
    function  keyRequestor_Specified(Index: Integer): boolean;
    procedure SetkeyFormat(Index: Integer; const Astring: string);
    function  keyFormat_Specified(Index: Integer): boolean;
    procedure SetcardType(Index: Integer; const Astring: string);
    function  cardType_Specified(Index: Integer): boolean;
    procedure SetroomNumber(Index: Integer; const Astring: string);
    function  roomNumber_Specified(Index: Integer): boolean;
    procedure SetroomType(Index: Integer; const Astring: string);
    function  roomType_Specified(Index: Integer): boolean;
    procedure SetadditionalRooms(Index: Integer; const AArrayOfString: ArrayOfString);
    function  additionalRooms_Specified(Index: Integer): boolean;
    procedure SetcommonAccessAreas(Index: Integer; const AArrayOfOnityCommonaccessarea: ArrayOfOnityCommonaccessarea);
    function  commonAccessAreas_Specified(Index: Integer): boolean;
    procedure SetaccountIdentifier(Index: Integer; const Astring: string);
    function  accountIdentifier_Specified(Index: Integer): boolean;
    procedure SetkeyCreationTime(Index: Integer; const Astring: string);
    function  keyCreationTime_Specified(Index: Integer): boolean;
    procedure SetkeyExpirationTime(Index: Integer; const Astring: string);
    function  keyExpirationTime_Specified(Index: Integer): boolean;
    procedure SetkeyStartTime(Index: Integer; const Astring: string);
    function  keyStartTime_Specified(Index: Integer): boolean;
    procedure Settrack1Data(Index: Integer; const Astring: string);
    function  track1Data_Specified(Index: Integer): boolean;
    procedure Settrack2Data(Index: Integer; const Astring: string);
    function  track2Data_Specified(Index: Integer): boolean;
    procedure SethotelCode(Index: Integer; const Astring: string);
    function  hotelCode_Specified(Index: Integer): boolean;
    procedure SetconfirmationNumber(Index: Integer; const Astring: string);
    function  confirmationNumber_Specified(Index: Integer): boolean;
    procedure SetdigitalKeyPayload(Index: Integer; const Astring: string);
    function  digitalKeyPayload_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property encoder:             string                        Index (IS_OPTN) read Fencoder write Setencoder stored encoder_Specified;
    property keyType:             string                        Index (IS_OPTN) read FkeyType write SetkeyType stored keyType_Specified;
    property numberOfKeys:        Integer                       read FnumberOfKeys write FnumberOfKeys;
    property card5erialNumbers:   string                        Index (IS_OPTN) read Fcard5erialNumbers write Setcard5erialNumbers stored card5erialNumbers_Specified;
    property keyRequestor:        string                        Index (IS_OPTN) read FkeyRequestor write SetkeyRequestor stored keyRequestor_Specified;
    property keyFormat:           string                        Index (IS_OPTN) read FkeyFormat write SetkeyFormat stored keyFormat_Specified;
    property cardType:            string                        Index (IS_OPTN) read FcardType write SetcardType stored cardType_Specified;
    property roomNumber:          string                        Index (IS_OPTN) read FroomNumber write SetroomNumber stored roomNumber_Specified;
    property roomType:            string                        Index (IS_OPTN) read FroomType write SetroomType stored roomType_Specified;
    property additionalRooms:     ArrayOfString                 Index (IS_OPTN) read FadditionalRooms write SetadditionalRooms stored additionalRooms_Specified;
    property commonAccessAreas:   ArrayOfOnityCommonaccessarea  Index (IS_OPTN) read FcommonAccessAreas write SetcommonAccessAreas stored commonAccessAreas_Specified;
    property accountIdentifier:   string                        Index (IS_OPTN) read FaccountIdentifier write SetaccountIdentifier stored accountIdentifier_Specified;
    property keyCreationTime:     string                        Index (IS_OPTN) read FkeyCreationTime write SetkeyCreationTime stored keyCreationTime_Specified;
    property keyExpirationTime:   string                        Index (IS_OPTN) read FkeyExpirationTime write SetkeyExpirationTime stored keyExpirationTime_Specified;
    property keyStartTime:        string                        Index (IS_OPTN) read FkeyStartTime write SetkeyStartTime stored keyStartTime_Specified;
    property track1Data:          string                        Index (IS_OPTN) read Ftrack1Data write Settrack1Data stored track1Data_Specified;
    property track2Data:          string                        Index (IS_OPTN) read Ftrack2Data write Settrack2Data stored track2Data_Specified;
    property hotelCode:           string                        Index (IS_OPTN) read FhotelCode write SethotelCode stored hotelCode_Specified;
    property confirmationNumber:  string                        Index (IS_OPTN) read FconfirmationNumber write SetconfirmationNumber stored confirmationNumber_Specified;
    property encoderTimeOutValue: Integer                       read FencoderTimeOutValue write FencoderTimeOutValue;
    property digitalKeyPayload:   string                        Index (IS_OPTN) read FdigitalKeyPayload write SetdigitalKeyPayload stored digitalKeyPayload_Specified;
  end;



  // ************************************************************************ //
  // XML       : OnityResponseType, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  OnityResponseType = class(OnityRequestType)
  private
  published
  end;

  ArrayOfApiSubType = array of ApiSubType;      { "http://ros.si/mh"[GblCplx] }


  // ************************************************************************ //
  // XML       : ApiResponseType, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  ApiResponseType = class(TRemotable)
  private
    Fcancelled: Boolean;
    FcardHolder: string;
    FcardHolder_Specified: boolean;
    Fcreated: string;
    Fcreated_Specified: boolean;
    Fdiscarded: Boolean;
    Fjoiners: ArrayOfString;
    Fjoiners_Specified: boolean;
    FdoorOperations: ArrayOfApiSubType;
    FdoorOperations_Specified: boolean;
    FexpireTime: string;
    FexpireTime_Specified: boolean;
    Fformat: string;
    Fformat_Specified: boolean;
    Fid: string;
    Fid_Specified: boolean;
    FnumberOfIssuedCards: Integer;
    FpendingAutoUpdate: Boolean;
    FserialNumbers: ArrayOfString;
    FserialNumbers_Specified: boolean;
    FstartTime: string;
    FstartTime_Specified: boolean;
    Ftrack2: string;
    Ftrack2_Specified: boolean;
    procedure SetcardHolder(Index: Integer; const Astring: string);
    function  cardHolder_Specified(Index: Integer): boolean;
    procedure Setcreated(Index: Integer; const Astring: string);
    function  created_Specified(Index: Integer): boolean;
    procedure Setjoiners(Index: Integer; const AArrayOfString: ArrayOfString);
    function  joiners_Specified(Index: Integer): boolean;
    procedure SetdoorOperations(Index: Integer; const AArrayOfApiSubType: ArrayOfApiSubType);
    function  doorOperations_Specified(Index: Integer): boolean;
    procedure SetexpireTime(Index: Integer; const Astring: string);
    function  expireTime_Specified(Index: Integer): boolean;
    procedure Setformat(Index: Integer; const Astring: string);
    function  format_Specified(Index: Integer): boolean;
    procedure Setid(Index: Integer; const Astring: string);
    function  id_Specified(Index: Integer): boolean;
    procedure SetserialNumbers(Index: Integer; const AArrayOfString: ArrayOfString);
    function  serialNumbers_Specified(Index: Integer): boolean;
    procedure SetstartTime(Index: Integer; const Astring: string);
    function  startTime_Specified(Index: Integer): boolean;
    procedure Settrack2(Index: Integer; const Astring: string);
    function  track2_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property cancelled:           Boolean            Index (IS_NLBL) read Fcancelled write Fcancelled;
    property cardHolder:          string             Index (IS_OPTN) read FcardHolder write SetcardHolder stored cardHolder_Specified;
    property created:             string             Index (IS_OPTN) read Fcreated write Setcreated stored created_Specified;
    property discarded:           Boolean            Index (IS_NLBL) read Fdiscarded write Fdiscarded;
    property joiners:             ArrayOfString      Index (IS_OPTN) read Fjoiners write Setjoiners stored joiners_Specified;
    property doorOperations:      ArrayOfApiSubType  Index (IS_OPTN) read FdoorOperations write SetdoorOperations stored doorOperations_Specified;
    property expireTime:          string             Index (IS_OPTN) read FexpireTime write SetexpireTime stored expireTime_Specified;
    property format:              string             Index (IS_OPTN) read Fformat write Setformat stored format_Specified;
    property id:                  string             Index (IS_OPTN) read Fid write Setid stored id_Specified;
    property numberOfIssuedCards: Integer            Index (IS_NLBL) read FnumberOfIssuedCards write FnumberOfIssuedCards;
    property pendingAutoUpdate:   Boolean            Index (IS_NLBL) read FpendingAutoUpdate write FpendingAutoUpdate;
    property serialNumbers:       ArrayOfString      Index (IS_OPTN) read FserialNumbers write SetserialNumbers stored serialNumbers_Specified;
    property startTime:           string             Index (IS_OPTN) read FstartTime write SetstartTime stored startTime_Specified;
    property track2:              string             Index (IS_OPTN) read Ftrack2 write Settrack2 stored track2_Specified;
  end;



  // ************************************************************************ //
  // XML       : ByteArrayRsTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  ByteArrayRsTp = class(ResponseType)
  private
    FBytes: TByteSOAPArray;
    FBytes_Specified: boolean;
    procedure SetBytes(Index: Integer; const ATByteSOAPArray: TByteSOAPArray);
    function  Bytes_Specified(Index: Integer): boolean;
  published
    property Bytes: TByteSOAPArray  Index (IS_OPTN) read FBytes write SetBytes stored Bytes_Specified;
  end;



  // ************************************************************************ //
  // XML       : ApiSubType, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  ApiSubType = class(TRemotable)
  private
    Foperation: string;
    Foperation_Specified: boolean;
    Fdoors: ArrayOfString;
    Fdoors_Specified: boolean;
    FdoorGroups: ArrayOfString;
    FdoorGroups_Specified: boolean;
    procedure Setoperation(Index: Integer; const Astring: string);
    function  operation_Specified(Index: Integer): boolean;
    procedure Setdoors(Index: Integer; const AArrayOfString: ArrayOfString);
    function  doors_Specified(Index: Integer): boolean;
    procedure SetdoorGroups(Index: Integer; const AArrayOfString: ArrayOfString);
    function  doorGroups_Specified(Index: Integer): boolean;
  published
    property operation:  string         Index (IS_OPTN) read Foperation write Setoperation stored operation_Specified;
    property doors:      ArrayOfString  Index (IS_OPTN) read Fdoors write Setdoors stored doors_Specified;
    property doorGroups: ArrayOfString  Index (IS_OPTN) read FdoorGroups write SetdoorGroups stored doorGroups_Specified;
  end;



  // ************************************************************************ //
  // XML       : DepositStandardIIRsTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  DepositStandardIIRsTp = class(ResponseType)
  private
    FStevilkaDokumenta: string;
    FStevilkaDokumenta_Specified: boolean;
    FNapake: ArrayOfString;
    FNapake_Specified: boolean;
    procedure SetStevilkaDokumenta(Index: Integer; const Astring: string);
    function  StevilkaDokumenta_Specified(Index: Integer): boolean;
    procedure SetNapake(Index: Integer; const AArrayOfString: ArrayOfString);
    function  Napake_Specified(Index: Integer): boolean;
  published
    property StevilkaDokumenta: string         Index (IS_OPTN) read FStevilkaDokumenta write SetStevilkaDokumenta stored StevilkaDokumenta_Specified;
    property Napake:            ArrayOfString  Index (IS_OPTN) read FNapake write SetNapake stored Napake_Specified;
  end;



  // ************************************************************************ //
  // XML       : XsdNapakeZavObracunRsTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  XsdNapakeZavObracunRsTp = class(ResponseType)
  private
    FNapake: ArrayOfString;
    FNapake_Specified: boolean;
    procedure SetNapake(Index: Integer; const AArrayOfString: ArrayOfString);
    function  Napake_Specified(Index: Integer): boolean;
  published
    property Napake: ArrayOfString  Index (IS_OPTN) read FNapake write SetNapake stored Napake_Specified;
  end;



  // ************************************************************************ //
  // XML       : VisiRsTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  VisiRsTp = class(ResponseType)
  private
    FApiResponse: ApiResponseType;
    FApiResponse_Specified: boolean;
    procedure SetApiResponse(Index: Integer; const AApiResponseType: ApiResponseType);
    function  ApiResponse_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property ApiResponse: ApiResponseType  Index (IS_OPTN) read FApiResponse write SetApiResponse stored ApiResponse_Specified;
  end;

  ArrayOfAttachmentTp = array of AttachmentTp;   { "http://ros.si/mh"[GblCplx] }


  // ************************************************************************ //
  // XML       : OsebaTokenRsTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  OsebaTokenRsTp = class(ResponseType)
  private
    Fmodel: string;
    Fmodel_Specified: boolean;
    Fnaziv: string;
    Fnaziv_Specified: boolean;
    FosebaId: Integer;
    Ftoken: string;
    Ftoken_Specified: boolean;
    Fpin: string;
    Fpin_Specified: boolean;
    FstrmId: Integer;
    Fopozorilo: string;
    Fopozorilo_Specified: boolean;
    procedure Setmodel(Index: Integer; const Astring: string);
    function  model_Specified(Index: Integer): boolean;
    procedure Setnaziv(Index: Integer; const Astring: string);
    function  naziv_Specified(Index: Integer): boolean;
    procedure Settoken(Index: Integer; const Astring: string);
    function  token_Specified(Index: Integer): boolean;
    procedure Setpin(Index: Integer; const Astring: string);
    function  pin_Specified(Index: Integer): boolean;
    procedure Setopozorilo(Index: Integer; const Astring: string);
    function  opozorilo_Specified(Index: Integer): boolean;
  published
    property model:     string   Index (IS_OPTN) read Fmodel write Setmodel stored model_Specified;
    property naziv:     string   Index (IS_OPTN) read Fnaziv write Setnaziv stored naziv_Specified;
    property osebaId:   Integer  Index (IS_NLBL) read FosebaId write FosebaId;
    property token:     string   Index (IS_OPTN) read Ftoken write Settoken stored token_Specified;
    property pin:       string   Index (IS_OPTN) read Fpin write Setpin stored pin_Specified;
    property strmId:    Integer  Index (IS_NLBL) read FstrmId write FstrmId;
    property opozorilo: string   Index (IS_OPTN) read Fopozorilo write Setopozorilo stored opozorilo_Specified;
  end;



  // ************************************************************************ //
  // XML       : GetLastRsTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  GetLastRsTp = class(ResponseType)
  private
    FSuccess: Boolean;
    FPhoneNumber: string;
    FPhoneNumber_Specified: boolean;
    FMessage_: string;
    FMessage__Specified: boolean;
    FLastCallDateTime: TXSDateTime;
    FROSGostId: string;
    FROSGostId_Specified: boolean;
    FSalesforceID: string;
    FSalesforceID_Specified: boolean;
    procedure SetPhoneNumber(Index: Integer; const Astring: string);
    function  PhoneNumber_Specified(Index: Integer): boolean;
    procedure SetMessage_(Index: Integer; const Astring: string);
    function  Message__Specified(Index: Integer): boolean;
    procedure SetROSGostId(Index: Integer; const Astring: string);
    function  ROSGostId_Specified(Index: Integer): boolean;
    procedure SetSalesforceID(Index: Integer; const Astring: string);
    function  SalesforceID_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property Success:          Boolean      Index (IS_NLBL) read FSuccess write FSuccess;
    property PhoneNumber:      string       Index (IS_OPTN) read FPhoneNumber write SetPhoneNumber stored PhoneNumber_Specified;
    property Message_:         string       Index (IS_OPTN) read FMessage_ write SetMessage_ stored Message__Specified;
    property LastCallDateTime: TXSDateTime  Index (IS_NLBL) read FLastCallDateTime write FLastCallDateTime;
    property ROSGostId:        string       Index (IS_OPTN) read FROSGostId write SetROSGostId stored ROSGostId_Specified;
    property SalesforceID:     string       Index (IS_OPTN) read FSalesforceID write SetSalesforceID stored SalesforceID_Specified;
  end;



  // ************************************************************************ //
  // XML       : AttachmentTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  AttachmentTp = class(TRemotable)
  private
    FName_: string;
    FName__Specified: boolean;
    FMediaType: string;
    FMediaType_Specified: boolean;
    FContent: TByteSOAPArray;
    FContent_Specified: boolean;
    procedure SetName_(Index: Integer; const Astring: string);
    function  Name__Specified(Index: Integer): boolean;
    procedure SetMediaType(Index: Integer; const Astring: string);
    function  MediaType_Specified(Index: Integer): boolean;
    procedure SetContent(Index: Integer; const ATByteSOAPArray: TByteSOAPArray);
    function  Content_Specified(Index: Integer): boolean;
  published
    property Name_:     string          Index (IS_OPTN) read FName_ write SetName_ stored Name__Specified;
    property MediaType: string          Index (IS_OPTN) read FMediaType write SetMediaType stored MediaType_Specified;
    property Content:   TByteSOAPArray  Index (IS_OPTN) read FContent write SetContent stored Content_Specified;
  end;



  // ************************************************************************ //
  // XML       : UpnNalog, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  UpnNalog = class(TRemotable)
  private
    FIbanPlacnika_A22: string;
    FIbanPlacnika_A22_Specified: boolean;
    FReferencaPlacnika_A26: string;
    FReferencaPlacnika_A26_Specified: boolean;
    FReferencaPlacnika_A27: string;
    FReferencaPlacnika_A27_Specified: boolean;
    FImePlacnika_A30: string;
    FImePlacnika_A30_Specified: boolean;
    FUlicaPlacnika_A31: string;
    FUlicaPlacnika_A31_Specified: boolean;
    FKrajPlacnika_A32: string;
    FKrajPlacnika_A32_Specified: boolean;
    FZnesek_A37: TXSDecimal;
    FDatumPlacila_A38: TXSDateTime;
    FKodaNamena_A43: string;
    FKodaNamena_A43_Specified: boolean;
    FNamenPlacila_A44: string;
    FNamenPlacila_A44_Specified: boolean;
    FRokPlacila_A45: TXSDateTime;
    FIbanPrejemnika_A47: string;
    FIbanPrejemnika_A47_Specified: boolean;
    FReferencaPrejemnika_A50: string;
    FReferencaPrejemnika_A50_Specified: boolean;
    FReferencaPrejemnika_A51: string;
    FReferencaPrejemnika_A51_Specified: boolean;
    FImePrejemnika_A54: string;
    FImePrejemnika_A54_Specified: boolean;
    FUlicaPrejemnika_A55: string;
    FUlicaPrejemnika_A55_Specified: boolean;
    FKrajPrejemnika_A56: string;
    FKrajPrejemnika_A56_Specified: boolean;
    procedure SetIbanPlacnika_A22(Index: Integer; const Astring: string);
    function  IbanPlacnika_A22_Specified(Index: Integer): boolean;
    procedure SetReferencaPlacnika_A26(Index: Integer; const Astring: string);
    function  ReferencaPlacnika_A26_Specified(Index: Integer): boolean;
    procedure SetReferencaPlacnika_A27(Index: Integer; const Astring: string);
    function  ReferencaPlacnika_A27_Specified(Index: Integer): boolean;
    procedure SetImePlacnika_A30(Index: Integer; const Astring: string);
    function  ImePlacnika_A30_Specified(Index: Integer): boolean;
    procedure SetUlicaPlacnika_A31(Index: Integer; const Astring: string);
    function  UlicaPlacnika_A31_Specified(Index: Integer): boolean;
    procedure SetKrajPlacnika_A32(Index: Integer; const Astring: string);
    function  KrajPlacnika_A32_Specified(Index: Integer): boolean;
    procedure SetKodaNamena_A43(Index: Integer; const Astring: string);
    function  KodaNamena_A43_Specified(Index: Integer): boolean;
    procedure SetNamenPlacila_A44(Index: Integer; const Astring: string);
    function  NamenPlacila_A44_Specified(Index: Integer): boolean;
    procedure SetIbanPrejemnika_A47(Index: Integer; const Astring: string);
    function  IbanPrejemnika_A47_Specified(Index: Integer): boolean;
    procedure SetReferencaPrejemnika_A50(Index: Integer; const Astring: string);
    function  ReferencaPrejemnika_A50_Specified(Index: Integer): boolean;
    procedure SetReferencaPrejemnika_A51(Index: Integer; const Astring: string);
    function  ReferencaPrejemnika_A51_Specified(Index: Integer): boolean;
    procedure SetImePrejemnika_A54(Index: Integer; const Astring: string);
    function  ImePrejemnika_A54_Specified(Index: Integer): boolean;
    procedure SetUlicaPrejemnika_A55(Index: Integer; const Astring: string);
    function  UlicaPrejemnika_A55_Specified(Index: Integer): boolean;
    procedure SetKrajPrejemnika_A56(Index: Integer; const Astring: string);
    function  KrajPrejemnika_A56_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property IbanPlacnika_A22:        string       Index (IS_OPTN) read FIbanPlacnika_A22 write SetIbanPlacnika_A22 stored IbanPlacnika_A22_Specified;
    property ReferencaPlacnika_A26:   string       Index (IS_OPTN) read FReferencaPlacnika_A26 write SetReferencaPlacnika_A26 stored ReferencaPlacnika_A26_Specified;
    property ReferencaPlacnika_A27:   string       Index (IS_OPTN) read FReferencaPlacnika_A27 write SetReferencaPlacnika_A27 stored ReferencaPlacnika_A27_Specified;
    property ImePlacnika_A30:         string       Index (IS_OPTN) read FImePlacnika_A30 write SetImePlacnika_A30 stored ImePlacnika_A30_Specified;
    property UlicaPlacnika_A31:       string       Index (IS_OPTN) read FUlicaPlacnika_A31 write SetUlicaPlacnika_A31 stored UlicaPlacnika_A31_Specified;
    property KrajPlacnika_A32:        string       Index (IS_OPTN) read FKrajPlacnika_A32 write SetKrajPlacnika_A32 stored KrajPlacnika_A32_Specified;
    property Znesek_A37:              TXSDecimal   Index (IS_NLBL) read FZnesek_A37 write FZnesek_A37;
    property DatumPlacila_A38:        TXSDateTime  Index (IS_NLBL) read FDatumPlacila_A38 write FDatumPlacila_A38;
    property KodaNamena_A43:          string       Index (IS_OPTN) read FKodaNamena_A43 write SetKodaNamena_A43 stored KodaNamena_A43_Specified;
    property NamenPlacila_A44:        string       Index (IS_OPTN) read FNamenPlacila_A44 write SetNamenPlacila_A44 stored NamenPlacila_A44_Specified;
    property RokPlacila_A45:          TXSDateTime  Index (IS_NLBL) read FRokPlacila_A45 write FRokPlacila_A45;
    property IbanPrejemnika_A47:      string       Index (IS_OPTN) read FIbanPrejemnika_A47 write SetIbanPrejemnika_A47 stored IbanPrejemnika_A47_Specified;
    property ReferencaPrejemnika_A50: string       Index (IS_OPTN) read FReferencaPrejemnika_A50 write SetReferencaPrejemnika_A50 stored ReferencaPrejemnika_A50_Specified;
    property ReferencaPrejemnika_A51: string       Index (IS_OPTN) read FReferencaPrejemnika_A51 write SetReferencaPrejemnika_A51 stored ReferencaPrejemnika_A51_Specified;
    property ImePrejemnika_A54:       string       Index (IS_OPTN) read FImePrejemnika_A54 write SetImePrejemnika_A54 stored ImePrejemnika_A54_Specified;
    property UlicaPrejemnika_A55:     string       Index (IS_OPTN) read FUlicaPrejemnika_A55 write SetUlicaPrejemnika_A55 stored UlicaPrejemnika_A55_Specified;
    property KrajPrejemnika_A56:      string       Index (IS_OPTN) read FKrajPrejemnika_A56 write SetKrajPrejemnika_A56 stored KrajPrejemnika_A56_Specified;
  end;



  // ************************************************************************ //
  // XML       : UpnQrKodaIzNizaRsTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  UpnQrKodaIzNizaRsTp = class(ResponseType)
  private
    FKoda: TByteSOAPArray;
    FKoda_Specified: boolean;
    procedure SetKoda(Index: Integer; const ATByteSOAPArray: TByteSOAPArray);
    function  Koda_Specified(Index: Integer): boolean;
  published
    property Koda: TByteSOAPArray  Index (IS_OPTN) read FKoda write SetKoda stored Koda_Specified;
  end;



  // ************************************************************************ //
  // XML       : TensorReservationTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  TensorReservationTp = class(TRemotable)
  private
    Freservation: string;
    Freservation_Specified: boolean;
    Fregistration_numbers: ArrayOfString;
    Fregistration_numbers_Specified: boolean;
    Frestriction_start_time: string;
    Frestriction_start_time_Specified: boolean;
    Frestriction_end_time: string;
    Frestriction_end_time_Specified: boolean;
    Flocation: string;
    Flocation_Specified: boolean;
    procedure Setreservation(Index: Integer; const Astring: string);
    function  reservation_Specified(Index: Integer): boolean;
    procedure Setregistration_numbers(Index: Integer; const AArrayOfString: ArrayOfString);
    function  registration_numbers_Specified(Index: Integer): boolean;
    procedure Setrestriction_start_time(Index: Integer; const Astring: string);
    function  restriction_start_time_Specified(Index: Integer): boolean;
    procedure Setrestriction_end_time(Index: Integer; const Astring: string);
    function  restriction_end_time_Specified(Index: Integer): boolean;
    procedure Setlocation(Index: Integer; const Astring: string);
    function  location_Specified(Index: Integer): boolean;
  published
    property reservation:            string         Index (IS_OPTN) read Freservation write Setreservation stored reservation_Specified;
    property registration_numbers:   ArrayOfString  Index (IS_OPTN) read Fregistration_numbers write Setregistration_numbers stored registration_numbers_Specified;
    property restriction_start_time: string         Index (IS_OPTN) read Frestriction_start_time write Setrestriction_start_time stored restriction_start_time_Specified;
    property restriction_end_time:   string         Index (IS_OPTN) read Frestriction_end_time write Setrestriction_end_time stored restriction_end_time_Specified;
    property location:               string         Index (IS_OPTN) read Flocation write Setlocation stored location_Specified;
  end;


  // ************************************************************************ //
  // Namespace : http://ros.si/mh
  // soapAction: http://ros.si/mh/%operationName%
  // transport : http://schemas.xmlsoap.org/soap/http
  // style     : document
  // use       : literal
  // binding   : Service1Soap
  // service   : Service1
  // port      : Service1Soap
  // URL       : https://web.ros.si/ora/r16s/ros/service1.asmx
  // ************************************************************************ //
  Service1Soap = interface(IInvokable)
  ['{7B9908C7-5CCE-A3EB-6C7C-4BD23F32D0D8}']
    function  AlternetCreate(const soba: string; const dan: TXSDateTime): gspot; stdcall;
    function  BoniIzdaja(const rq: BoniIzdajaRqTp): BoniIzdajaRsTp; stdcall;
    function  BoniGetReport(const firma: Integer): BoniGetReportRsTp; stdcall;
    function  BoniSaldo(const rq: BonSaldoRqTp): BonSaldoRsTp; stdcall;
    function  BoniKnjizi(const rq: BonKnjiziRqTp): BonKnjiziRsTp; stdcall;
    function  DsGetPdf(const dokumentId: Integer): GetFileRsTp; stdcall;
    function  DsSendMail(const dokumentId: Integer; const mailTo: string; const mailBcc: string): ResponseType; stdcall;
    function  DsSendBizbox(const dokumentId: Integer): ResponseType; stdcall;
    function  DsBizboxPovratniceF: ResponseType; stdcall;
    function  DsGetLive(const dsKey: string; const format: string): GetFileRsTp; stdcall;
    function  DragonGetPricelist(const dragonData: dragonData2): DragonGetPricelistResult; stdcall;
    function  DragonGetTimeTable(const dragonData: dragonData): DragonGetTimeTableResult; stdcall;
    function  DragonSetReservation(const dragonData: dragonData4): DragonSetReservationResult; stdcall;
    function  DragonCancelReservation(const dragonData: dragonData3): DragonCancelReservationResult; stdcall;
    function  FacilitySiReservation(const rq: FacilitySiReservationRqTp): ResponseType; stdcall;
    function  FacilitySiRoomStatus(const rq: ArrayOfRoomStatusTp): ResponseType; stdcall;
    function  HisTbBalance(const osebaId: Integer; const idNoAjpes: string; const emso: string; const name_: string; const surname: string; const C: string
                           ): ResponseType; stdcall;
    function  HisTbDocumentValidate(const osebaId: Integer; const idNoAjpes: string; const isReservation: Boolean; const refund: ArrayOfRefundDetailsType; const fRacunId: string; const correctionForDocument: string;
                                    const C: string): ResponseType; stdcall;
    function  HisTbDocumentDeposit(const osebaId: Integer; const idNoAjpes: string; const isReservation: Boolean; const refund: ArrayOfRefundDetailsType; const fRacunId: string; const correctionForDocument: string;
                                   const C: string): ResponseType; stdcall;
    function  HisTbDocumentStorno(const osebaId: Integer; const idNoAjpes: string; const doc: NF_StornoRefDocument; const C: string): ResponseType; stdcall;
    function  HisUvozPlacil(const Bytes: TByteSOAPArray): ResponseType; stdcall;
    function  HisEUvozPlacil2Nav: ResponseType; stdcall;
    function  HisTb21Balance(const osebaId: Integer; const idNoAjpes: string; const emso: string; const name_: string; const surname: string; const C: string
                             ): ResponseType; stdcall;
    function  HisTb21DocumentValidate(const osebaId: Integer; const idNoAjpes: string; const isReservation: Boolean; const refund: ArrayOfRefundDetailsType; const refund21: ArrayOfBon21RefundDetailsType; const fRacunId: string;
                                      const correctionForDocument: string; const C: string): ResponseType; stdcall;
    function  HisTb21DocumentDeposit(const osebaId: Integer; const idNoAjpes: string; const isReservation: Boolean; const refund: ArrayOfRefundDetailsType; const refund21: ArrayOfBon21RefundDetailsType; const fRacunId: string;
                                     const correctionForDocument: string; const C: string): ResponseType; stdcall;
    function  HisTb21DocumentStorno(const osebaId: Integer; const idNoAjpes: string; const doc: NF_StornoRefDocument; const C: string): ResponseType; stdcall;
    function  HisTb21DocumentDownload(const osebaId: Integer; const idNoAjpes: string; const edpDocumentNumber: string): ResponseType; stdcall;
    function  PosPrinterTestPrint(const posPrinterId: Integer): string; stdcall;
    function  KioskAkcija(const zaslon: string; const p1: string; const p2: string): string; stdcall;
    function  KioskLoadHtml(const zaslon: string; const htmlId: string; const opcije: ArrayOfString): string; stdcall;
    function  KioskGetFile(const guid: string): GetFileRsTp; stdcall;
    function  GetProCentricXml(const port: Integer; const authHeader: string): string; stdcall;
    function  NotifyTV(const obratId: Integer): string; stdcall;
    function  MbillsSale(const rq: MbillsSaleRqTp): MbillsSaleRsTp; stdcall;
    function  MbillsGetStatus(const rq: MbillsGetStatusRqTp): MbillsGetStatusRsTp; stdcall;
    function  MbillsFurs(const rq: MbillsFursRqTp): MbillsFursRsTp; stdcall;
    function  MbillsRefund(const rq: MbillsRefundRqTp): MbillsRefundRsTp; stdcall;
    function  MinLikUpdateDMSDocStatus(const DmsId: string; const RosStatus: string): ResponseType; stdcall;
    function  MonetaGetToken(const pin: string; const amount: string; const externalReferencceId: string; const delayedSale: Boolean; const delayTimeOut: Integer): GetTokenRsTp; stdcall;
    function  MonetaCancelTransaction(const pin: string; const transactionId: string): CancelTransactionRsTp; stdcall;
    function  MonetaGetTransactionStatus(const pin: string; const transactionId: string): GetTransactionStatusRsTp; stdcall;
    function  MonetaReverse(const pin: string; const referenceId: string): CancelTransactionRsTp; stdcall;
    function  MonitorWrite(const kljuc: string; const tekst: string; const tip: string; const minute: Integer): string; stdcall;
    function  MonitorGetNapake(const rq: GetNapakeRqTp; const osebaId: Integer): GetNapakeRsTp; stdcall;
    function  MonitorClrNapaka(const napakaId: Integer; const osebaId: Integer): ResponseType; stdcall;
    function  NarocGetXml(const leto: Integer; const narocId: Integer): ResponseType; stdcall;
    function  NarocGetPdf(const leto: Integer; const narocId: Integer): GetFileRsTp; stdcall;
    function  NarocSendMail2(const leto: Integer; const narocId: Integer; const emailTo: string; const emailBcc: string; const subject: string; const filename: string
                             ): ResponseType; stdcall;
    function  NarocSendMail(const leto: Integer; const narocId: Integer; const emailTo: string; const emailBcc: string; const subject: string; const filename: string;
                            const replyTo: string): ResponseType; stdcall;
    function  NarocSendBizbox(const leto: Integer; const narocId: Integer): ResponseType; stdcall;
    function  NarocGetXml_2(const leto: Integer; const narocId: Integer): ResponseType; stdcall;
    function  NarocGetPdf_2(const leto: Integer; const narocId: Integer): GetFileRsTp; stdcall;
    function  NarocSendMail2_2(const leto: Integer; const narocId: Integer; const emailTo: string; const emailBcc: string; const subject: string; const filename: string
                               ): ResponseType; stdcall;
    function  NarocSendMail_2(const leto: Integer; const narocId: Integer; const emailTo: string; const emailBcc: string; const subject: string; const filename: string;
                              const replyTo: string): ResponseType; stdcall;
    function  NarocSendBizbox_2(const leto: Integer; const narocId: Integer): ResponseType; stdcall;
    function  NarocPoberiPovratnice: ResponseType; stdcall;
    function  NarocPoberiPotrditve: ResponseType; stdcall;
    function  NarocObdelajPotrditev(const leto: Integer; const narocId: Integer): ResponseType; stdcall;
    function  OnityHealth: ResponseType; stdcall;
    function  OnityNew(const encoder: string; const keyExpirationTime: TXSDateTime; const roomNumber: string; const additionalRooms: ArrayOfString): OnityRsTp; stdcall;
    function  OnityRead(const encoder: string): OnityRsTp; stdcall;
    function  OnityCopy(const encoder: string; const keyExpirationTime: TXSDateTime; const roomNumber: string; const additionalRooms: ArrayOfString): OnityRsTp; stdcall;
    function  PalisadaReservation(const rq: PalisadaReservationTp): ResponseType; stdcall;
    function  PalisadaDelete(const reservation: string): ResponseType; stdcall;
    function  PayRRefund(const Uuid: string; const Znesek: TXSDecimal): ResponseType; stdcall;
    function  PushPopisByPopisId(const PopisId: Integer): ResponseType; stdcall;
    function  RcgOpenedAgentEvents(const email: string): OpenedAgentEventsRsTp; stdcall;
    function  RcgSetRosId(const rcgId: string; const rosId: string): ResponseType; stdcall;
    function  RcpShraniCert(const osebaId: Integer; const certifikat: TByteSOAPArray; const ime: string; const namen: string): ResponseType; stdcall;
    function  RcpSetSlipEma(const rq: SetSlipEmaRqTp): ResponseType; stdcall;
    function  SfGetLast(const username: string): GetLastRsTp; stdcall;
    function  Six2CreateTerminal(const terminalId: string; const posId: string): ResponseType; stdcall;
    function  Six2Connect(const terminalId: string; const posId: string): ResponseType; stdcall;
    function  Six2Disconnect(const terminalId: string; const posId: string): ResponseType; stdcall;
    function  Six2Login(const terminalId: string; const posId: string): ResponseType; stdcall;
    function  Six2Logout(const terminalId: string; const posId: string): ResponseType; stdcall;
    function  Six2Activate(const terminalId: string; const posId: string): ResponseType; stdcall;
    function  Six2Deactivate(const terminalId: string; const posId: string): ResponseType; stdcall;
    function  Six2Transaction(const obratId: Integer; const osebaId: Integer; const transType: string; const terminalId: string; const posId: string; const userId: Integer;
                              const amountEur: TXSDecimal; const transSeq: string; const acqTransRef: string; const racunId: string): ResponseType; stdcall;
    function  Six2Balance(const obratId: Integer; const osebaId: Integer; const terminalId: string; const posId: string; const userId: Integer): ResponseType; stdcall;
    function  Six2Cancel(const terminalId: string; const posId: string; const silent: Boolean; const retainCard: Boolean): ResponseType; stdcall;
    function  Six2DisposeTerminal(const terminalId: string; const posId: string): ResponseType; stdcall;
    function  Six2RebootTerminal(const terminalId: string; const posId: string): ResponseType; stdcall;
    function  Six2TerminalStatus(const terminalId: string; const posId: string): ResponseType; stdcall;
    function  Six2HardwareInformation(const terminalId: string; const posId: string): ResponseType; stdcall;
    function  Six2SystemInformation(const terminalId: string; const posId: string): ResponseType; stdcall;
    function  Six2ReceiptRequest(const terminalId: string; const posId: string): ResponseType; stdcall;
    function  SixTransaction(const obratId: Integer; const osebaId: Integer; const transType: string; const terminalId: string; const posId: string; const userId: Integer;
                             const amountEur: TXSDecimal; const transSeq: string; const acqTransRef: string; const racunId: string): ResponseType; stdcall;
    function  SixTerminalStatus(const terminalId: string; const posId: string): ResponseType; stdcall;
    function  SixReboot(const terminalId: string; const posId: string): ResponseType; stdcall;
    function  SixBalance(const obratId: Integer; const osebaId: Integer; const terminalId: string; const posId: string; const userId: Integer): ResponseType; stdcall;
    function  Echo(const stevilka: Integer): string; stdcall;
    function  GetOsebaToken(const uIme: string; const geslo: string; const danUraKlijenta: TXSDateTime; const userHostAddress: string; const podrocje: string): OsebaTokenRsTp; stdcall;
    function  DoSendMail(const fromDisplay: string; const replyAddr: string; const toAddr: string; const ccAddr: string; const bccAddr: string; const subject: string;
                         const body: string; const attachments: ArrayOfAttachmentTp): ResponseType; stdcall;
    function  InsertOrUpdateCache(const cacheId: Integer; const key: string; const expires: TXSDateTime; const A: string; const B: string; const C: string;
                                  const D: string): Integer; stdcall;
    function  TensorReservation(const rq: TensorReservationTp): ResponseType; stdcall;
    function  TensorDelete(const reservation: string): ResponseType; stdcall;
    function  TensorReservation2(const rq: TensorReservationTp; const apiUrl: string): ResponseType; stdcall;
    function  TensorDelete2(const reservation: string; const apiUrl: string): ResponseType; stdcall;
    function  TravelclickSend: ResponseType; stdcall;
    function  UpnQrKodaIzNiza(const Niz: string; const Pikslov: Integer): UpnQrKodaIzNizaRsTp; stdcall;
    function  UpnQrKoda(const nalog: UpnNalog; const Pikslov: Integer): UpnQrKodaIzNizaRsTp; stdcall;
    function  UtilKoda128(const vsebina: string; const width: Integer; const height: Integer; const margin: Integer; const noText: Boolean; const fontSize: Integer
                          ): ByteArrayRsTp; stdcall;
    function  VisiEncodeNewCard(const ApiId: string; const Encoder: string; const Door: Integer; const ExpireTime: TXSDateTime; const Format: string; const OverrideCard: Boolean;
                                const OverwriteValidCard: Boolean; const AutoJoin: Boolean): VisiRsTp; stdcall;
    function  VisiJoinCard(const ApiId: string; const Joiners: ArrayOfString; const Door: Integer; const ExpireTime: TXSDateTime; const Format: string): VisiRsTp; stdcall;
    function  VisiReadCard(const ApiId: string; const Encoder: string): VisiRsTp; stdcall;
    function  VisiEncodeNewCard2(const ApiId: string; const Encoder: string; const Doors: ArrayOfString; const ExpireTime: TXSDateTime; const Format: string; const OverrideCard: Boolean;
                                 const OverwriteValidCard: Boolean; const AutoJoin: Boolean): VisiRsTp; stdcall;
    function  VisiJoinCard2(const ApiId: string; const Joiners: ArrayOfString; const Doors: ArrayOfString; const ExpireTime: TXSDateTime; const Format: string): VisiRsTp; stdcall;
    function  VisiEncodeNewCard3(const ApiId: string; const Encoder: string; const Doors: ArrayOfString; const StartTime: TXSDateTime; const ExpireTime: TXSDateTime; const Format: string;
                                 const OverrideCard: Boolean; const OverwriteValidCard: Boolean; const AutoJoin: Boolean): VisiRsTp; stdcall;
    function  VisiJoinCard3(const ApiId: string; const Joiners: ArrayOfString; const Doors: ArrayOfString; const StartTime: TXSDateTime; const ExpireTime: TXSDateTime; const Format: string
                            ): VisiRsTp; stdcall;
    function  ZdrXsdNapakeZavObracun(const XmlZavObracun: string): XsdNapakeZavObracunRsTp; stdcall;
    function  ZdrDepositStandardII(const Cilj: string; const XmlZavObracun: string; const ClientDocumentNumber: string; const IgnoreWarnings: Boolean; const ValidateXmlZavObracun: Boolean; const osebaId: Integer;
                                   const geslo: string): DepositStandardIIRsTp; stdcall;
    function  CrppLogin(const b64cer: string; const idBpi: string; const token: string): ResponseType; stdcall;
    function  CrppQueryDocuments(const patientId: string; const token: string): CrppQueryDocumentsRsTp; stdcall;
    function  CrppRetrieveDocument(const patientId: string; const doc: CrppQueryDocument; const token: string): TByteSOAPArray; stdcall;
  end;

function GetService1Soap(UseWSDL: Boolean=System.False; Addr: string=''; HTTPRIO: THTTPRIO = nil): Service1Soap;


implementation
  uses System.SysUtils, Global_params;

function GetService1Soap(UseWSDL: Boolean; Addr: string; HTTPRIO: THTTPRIO): Service1Soap;
const
  defWSDL = 'C:\r10\delphap3_recepc\lib\service1.wsdl';
//  defURL  = 'https://web.ros.si/ora/r16s/ros/service1.asmx';
  defSvc  = 'Service1';
  defPrt  = 'Service1Soap';
var
  RIO: THTTPRIO;
begin
  Result := nil;
  if (Addr = '') then
  begin
    if UseWSDL then
      Addr := defWSDL
    else
      Addr := defURL;
  end;
  if HTTPRIO = nil then
    RIO := THTTPRIO.Create(nil)
  else
    RIO := HTTPRIO;
  try
    Result := (RIO as Service1Soap);
    if UseWSDL then
    begin
      RIO.WSDLLocation := Addr;
      RIO.Service := defSvc;
      RIO.Port := defPrt;
    end else
      RIO.URL := Addr;
  finally
    if (Result = nil) and (HTTPRIO = nil) then
      RIO.Free;
  end;
end;


destructor FacilitySiReservationRqTp.Destroy;
var
  I: Integer;
begin
  for I := 0 to System.Length(Freservations)-1 do
    System.SysUtils.FreeAndNil(Freservations[I]);
  System.SetLength(Freservations, 0);
  inherited Destroy;
end;

procedure FacilitySiReservationRqTp.Setreservations(Index: Integer; const AArrayOfReservationTp: ArrayOfReservationTp);
begin
  Freservations := AArrayOfReservationTp;
  Freservations_Specified := True;
end;

function FacilitySiReservationRqTp.reservations_Specified(Index: Integer): boolean;
begin
  Result := Freservations_Specified;
end;

destructor gspot.Destroy;
begin
  System.SysUtils.FreeAndNil(Fuser);
  inherited Destroy;
end;

procedure gspot.Seterror(Index: Integer; const Astring: string);
begin
  Ferror := Astring;
  Ferror_Specified := True;
end;

function gspot.error_Specified(Index: Integer): boolean;
begin
  Result := Ferror_Specified;
end;

procedure gspot.Seterrortxt(Index: Integer; const Astring: string);
begin
  Ferrortxt := Astring;
  Ferrortxt_Specified := True;
end;

function gspot.errortxt_Specified(Index: Integer): boolean;
begin
  Result := Ferrortxt_Specified;
end;

procedure gspot.Setuser(Index: Integer; const AgspotUserTp: gspotUserTp);
begin
  Fuser := AgspotUserTp;
  Fuser_Specified := True;
end;

function gspot.user_Specified(Index: Integer): boolean;
begin
  Result := Fuser_Specified;
end;

procedure MonetaRsTp.Setfault(Index: Integer; const Astring: string);
begin
  Ffault := Astring;
  Ffault_Specified := True;
end;

function MonetaRsTp.fault_Specified(Index: Integer): boolean;
begin
  Result := Ffault_Specified;
end;

destructor GetTransactionStatusRsTp.Destroy;
begin
  System.SysUtils.FreeAndNil(FTransactionDetails);
  inherited Destroy;
end;

procedure GetTransactionStatusRsTp.SetTransactionDetails(Index: Integer; const ATransactionDetailsWs: TransactionDetailsWs);
begin
  FTransactionDetails := ATransactionDetailsWs;
  FTransactionDetails_Specified := True;
end;

function GetTransactionStatusRsTp.TransactionDetails_Specified(Index: Integer): boolean;
begin
  Result := FTransactionDetails_Specified;
end;

destructor ReservationTp.Destroy;
var
  I: Integer;
begin
  for I := 0 to System.Length(FTraces)-1 do
    System.SysUtils.FreeAndNil(FTraces[I]);
  System.SetLength(FTraces, 0);
  inherited Destroy;
end;

procedure ReservationTp.SetObject_(Index: Integer; const Astring: string);
begin
  FObject_ := Astring;
  FObject__Specified := True;
end;

function ReservationTp.Object__Specified(Index: Integer): boolean;
begin
  Result := FObject__Specified;
end;

procedure ReservationTp.SetRoom(Index: Integer; const Astring: string);
begin
  FRoom := Astring;
  FRoom_Specified := True;
end;

function ReservationTp.Room_Specified(Index: Integer): boolean;
begin
  Result := FRoom_Specified;
end;

procedure ReservationTp.SetReservationId(Index: Integer; const Astring: string);
begin
  FReservationId := Astring;
  FReservationId_Specified := True;
end;

function ReservationTp.ReservationId_Specified(Index: Integer): boolean;
begin
  Result := FReservationId_Specified;
end;

procedure ReservationTp.SetBookingId(Index: Integer; const Astring: string);
begin
  FBookingId := Astring;
  FBookingId_Specified := True;
end;

function ReservationTp.BookingId_Specified(Index: Integer): boolean;
begin
  Result := FBookingId_Specified;
end;

procedure ReservationTp.SetStatus(Index: Integer; const Astring: string);
begin
  FStatus := Astring;
  FStatus_Specified := True;
end;

function ReservationTp.Status_Specified(Index: Integer): boolean;
begin
  Result := FStatus_Specified;
end;

procedure ReservationTp.SetArrival(Index: Integer; const Astring: string);
begin
  FArrival := Astring;
  FArrival_Specified := True;
end;

function ReservationTp.Arrival_Specified(Index: Integer): boolean;
begin
  Result := FArrival_Specified;
end;

procedure ReservationTp.SetDeparture(Index: Integer; const Astring: string);
begin
  FDeparture := Astring;
  FDeparture_Specified := True;
end;

function ReservationTp.Departure_Specified(Index: Integer): boolean;
begin
  Result := FDeparture_Specified;
end;

procedure ReservationTp.SetCheckIn(Index: Integer; const Astring: string);
begin
  FCheckIn := Astring;
  FCheckIn_Specified := True;
end;

function ReservationTp.CheckIn_Specified(Index: Integer): boolean;
begin
  Result := FCheckIn_Specified;
end;

procedure ReservationTp.SetCheckOut(Index: Integer; const Astring: string);
begin
  FCheckOut := Astring;
  FCheckOut_Specified := True;
end;

function ReservationTp.CheckOut_Specified(Index: Integer): boolean;
begin
  Result := FCheckOut_Specified;
end;

procedure ReservationTp.SetCountry(Index: Integer; const Astring: string);
begin
  FCountry := Astring;
  FCountry_Specified := True;
end;

function ReservationTp.Country_Specified(Index: Integer): boolean;
begin
  Result := FCountry_Specified;
end;

procedure ReservationTp.SetRequest(Index: Integer; const Astring: string);
begin
  FRequest := Astring;
  FRequest_Specified := True;
end;

function ReservationTp.Request_Specified(Index: Integer): boolean;
begin
  Result := FRequest_Specified;
end;

procedure ReservationTp.SetAdults(Index: Integer; const Astring: string);
begin
  FAdults := Astring;
  FAdults_Specified := True;
end;

function ReservationTp.Adults_Specified(Index: Integer): boolean;
begin
  Result := FAdults_Specified;
end;

procedure ReservationTp.SetChildren(Index: Integer; const Astring: string);
begin
  FChildren := Astring;
  FChildren_Specified := True;
end;

function ReservationTp.Children_Specified(Index: Integer): boolean;
begin
  Result := FChildren_Specified;
end;

procedure ReservationTp.SetVip(Index: Integer; const Astring: string);
begin
  FVip := Astring;
  FVip_Specified := True;
end;

function ReservationTp.Vip_Specified(Index: Integer): boolean;
begin
  Result := FVip_Specified;
end;

procedure ReservationTp.SetFirstName(Index: Integer; const Astring: string);
begin
  FFirstName := Astring;
  FFirstName_Specified := True;
end;

function ReservationTp.FirstName_Specified(Index: Integer): boolean;
begin
  Result := FFirstName_Specified;
end;

procedure ReservationTp.SetLastName(Index: Integer; const Astring: string);
begin
  FLastName := Astring;
  FLastName_Specified := True;
end;

function ReservationTp.LastName_Specified(Index: Integer): boolean;
begin
  Result := FLastName_Specified;
end;

procedure ReservationTp.SetBirthDate(Index: Integer; const Astring: string);
begin
  FBirthDate := Astring;
  FBirthDate_Specified := True;
end;

function ReservationTp.BirthDate_Specified(Index: Integer): boolean;
begin
  Result := FBirthDate_Specified;
end;

procedure ReservationTp.SetGuestId(Index: Integer; const Astring: string);
begin
  FGuestId := Astring;
  FGuestId_Specified := True;
end;

function ReservationTp.GuestId_Specified(Index: Integer): boolean;
begin
  Result := FGuestId_Specified;
end;

procedure ReservationTp.SetGroupId(Index: Integer; const Astring: string);
begin
  FGroupId := Astring;
  FGroupId_Specified := True;
end;

function ReservationTp.GroupId_Specified(Index: Integer): boolean;
begin
  Result := FGroupId_Specified;
end;

procedure ReservationTp.SetGroupName(Index: Integer; const Astring: string);
begin
  FGroupName := Astring;
  FGroupName_Specified := True;
end;

function ReservationTp.GroupName_Specified(Index: Integer): boolean;
begin
  Result := FGroupName_Specified;
end;

procedure ReservationTp.SetTravelAgentId(Index: Integer; const Astring: string);
begin
  FTravelAgentId := Astring;
  FTravelAgentId_Specified := True;
end;

function ReservationTp.TravelAgentId_Specified(Index: Integer): boolean;
begin
  Result := FTravelAgentId_Specified;
end;

procedure ReservationTp.SetTravelAgentName(Index: Integer; const Astring: string);
begin
  FTravelAgentName := Astring;
  FTravelAgentName_Specified := True;
end;

function ReservationTp.TravelAgentName_Specified(Index: Integer): boolean;
begin
  Result := FTravelAgentName_Specified;
end;

procedure ReservationTp.SetCompanyId(Index: Integer; const Astring: string);
begin
  FCompanyId := Astring;
  FCompanyId_Specified := True;
end;

function ReservationTp.CompanyId_Specified(Index: Integer): boolean;
begin
  Result := FCompanyId_Specified;
end;

procedure ReservationTp.SetCompanyName(Index: Integer; const Astring: string);
begin
  FCompanyName := Astring;
  FCompanyName_Specified := True;
end;

function ReservationTp.CompanyName_Specified(Index: Integer): boolean;
begin
  Result := FCompanyName_Specified;
end;

procedure ReservationTp.SetTraces(Index: Integer; const AArrayOfBookingTraceTp: ArrayOfBookingTraceTp);
begin
  FTraces := AArrayOfBookingTraceTp;
  FTraces_Specified := True;
end;

function ReservationTp.Traces_Specified(Index: Integer): boolean;
begin
  Result := FTraces_Specified;
end;

procedure BookingTraceTp.SetDepartmentId(Index: Integer; const Astring: string);
begin
  FDepartmentId := Astring;
  FDepartmentId_Specified := True;
end;

function BookingTraceTp.DepartmentId_Specified(Index: Integer): boolean;
begin
  Result := FDepartmentId_Specified;
end;

procedure BookingTraceTp.SetMessage_(Index: Integer; const Astring: string);
begin
  FMessage_ := Astring;
  FMessage__Specified := True;
end;

function BookingTraceTp.Message__Specified(Index: Integer): boolean;
begin
  Result := FMessage__Specified;
end;

procedure RoomStatusTp.SetObject_(Index: Integer; const Astring: string);
begin
  FObject_ := Astring;
  FObject__Specified := True;
end;

function RoomStatusTp.Object__Specified(Index: Integer): boolean;
begin
  Result := FObject__Specified;
end;

procedure RoomStatusTp.SetRoom(Index: Integer; const Astring: string);
begin
  FRoom := Astring;
  FRoom_Specified := True;
end;

function RoomStatusTp.Room_Specified(Index: Integer): boolean;
begin
  Result := FRoom_Specified;
end;

procedure RoomStatusTp.SetRoomStatusId(Index: Integer; const Astring: string);
begin
  FRoomStatusId := Astring;
  FRoomStatusId_Specified := True;
end;

function RoomStatusTp.RoomStatusId_Specified(Index: Integer): boolean;
begin
  Result := FRoomStatusId_Specified;
end;

procedure RoomStatusTp.SetBegin_(Index: Integer; const Astring: string);
begin
  FBegin_ := Astring;
  FBegin__Specified := True;
end;

function RoomStatusTp.Begin__Specified(Index: Integer): boolean;
begin
  Result := FBegin__Specified;
end;

procedure RoomStatusTp.SetEnd_(Index: Integer; const Astring: string);
begin
  FEnd_ := Astring;
  FEnd__Specified := True;
end;

function RoomStatusTp.End__Specified(Index: Integer): boolean;
begin
  Result := FEnd__Specified;
end;

procedure RoomStatusTp.SetCompleted(Index: Integer; const Astring: string);
begin
  FCompleted := Astring;
  FCompleted_Specified := True;
end;

function RoomStatusTp.Completed_Specified(Index: Integer): boolean;
begin
  Result := FCompleted_Specified;
end;

procedure RoomStatusTp.SetStatus(Index: Integer; const Astring: string);
begin
  FStatus := Astring;
  FStatus_Specified := True;
end;

function RoomStatusTp.Status_Specified(Index: Integer): boolean;
begin
  Result := FStatus_Specified;
end;

procedure RoomStatusTp.SetReason(Index: Integer; const Astring: string);
begin
  FReason := Astring;
  FReason_Specified := True;
end;

function RoomStatusTp.Reason_Specified(Index: Integer): boolean;
begin
  Result := FReason_Specified;
end;

procedure ResponseType.Setdata1(Index: Integer; const Astring: string);
begin
  Fdata1 := Astring;
  Fdata1_Specified := True;
end;

function ResponseType.data1_Specified(Index: Integer): boolean;
begin
  Result := Fdata1_Specified;
end;

procedure ResponseType.Setdata2(Index: Integer; const Astring: string);
begin
  Fdata2 := Astring;
  Fdata2_Specified := True;
end;

function ResponseType.data2_Specified(Index: Integer): boolean;
begin
  Result := Fdata2_Specified;
end;

procedure ResponseType.Setfault(Index: Integer; const Astring: string);
begin
  Ffault := Astring;
  Ffault_Specified := True;
end;

function ResponseType.fault_Specified(Index: Integer): boolean;
begin
  Result := Ffault_Specified;
end;

procedure ResponseType.Setstrings(Index: Integer; const AArrayOfString: ArrayOfString);
begin
  Fstrings := AArrayOfString;
  Fstrings_Specified := True;
end;

function ResponseType.strings_Specified(Index: Integer): boolean;
begin
  Result := Fstrings_Specified;
end;

destructor BoniGetReportRsTp.Destroy;
var
  I: Integer;
begin
  for I := 0 to System.Length(FReporti)-1 do
    System.SysUtils.FreeAndNil(FReporti[I]);
  System.SetLength(FReporti, 0);
  inherited Destroy;
end;

procedure BoniGetReportRsTp.SetReporti(Index: Integer; const AArrayOfBoniReportTp: ArrayOfBoniReportTp);
begin
  FReporti := AArrayOfBoniReportTp;
  FReporti_Specified := True;
end;

function BoniGetReportRsTp.Reporti_Specified(Index: Integer): boolean;
begin
  Result := FReporti_Specified;
end;

procedure gspotUserTp.Setusername(Index: Integer; const Astring: string);
begin
  Fusername := Astring;
  Fusername_Specified := True;
end;

function gspotUserTp.username_Specified(Index: Integer): boolean;
begin
  Result := Fusername_Specified;
end;

procedure gspotUserTp.Setpassword(Index: Integer; const Astring: string);
begin
  Fpassword := Astring;
  Fpassword_Specified := True;
end;

function gspotUserTp.password_Specified(Index: Integer): boolean;
begin
  Result := Fpassword_Specified;
end;

procedure gspotUserTp.Setduration(Index: Integer; const Astring: string);
begin
  Fduration := Astring;
  Fduration_Specified := True;
end;

function gspotUserTp.duration_Specified(Index: Integer): boolean;
begin
  Result := Fduration_Specified;
end;

destructor IzdajaRsTp.Destroy;
begin
  System.SysUtils.FreeAndNil(FrqTimestamp);
  System.SysUtils.FreeAndNil(FrsTimestamp);
  inherited Destroy;
end;

procedure IzdajaRsTp.Setfault(Index: Integer; const Astring: string);
begin
  Ffault := Astring;
  Ffault_Specified := True;
end;

function IzdajaRsTp.fault_Specified(Index: Integer): boolean;
begin
  Result := Ffault_Specified;
end;

procedure IzdajaRsTp.SetrqId(Index: Integer; const Astring: string);
begin
  FrqId := Astring;
  FrqId_Specified := True;
end;

function IzdajaRsTp.rqId_Specified(Index: Integer): boolean;
begin
  Result := FrqId_Specified;
end;

procedure IzdajaRsTp.SetBonId(Index: Integer; const Astring: string);
begin
  FBonId := Astring;
  FBonId_Specified := True;
end;

function IzdajaRsTp.BonId_Specified(Index: Integer): boolean;
begin
  Result := FBonId_Specified;
end;

procedure IzdajaRsTp.SetKoda(Index: Integer; const Astring: string);
begin
  FKoda := Astring;
  FKoda_Specified := True;
end;

function IzdajaRsTp.Koda_Specified(Index: Integer): boolean;
begin
  Result := FKoda_Specified;
end;

procedure IzdajaRsTp.SetVKoda(Index: Integer; const Astring: string);
begin
  FVKoda := Astring;
  FVKoda_Specified := True;
end;

function IzdajaRsTp.VKoda_Specified(Index: Integer): boolean;
begin
  Result := FVKoda_Specified;
end;

procedure IzdajaRsTp.SetBarKoda(Index: Integer; const Astring: string);
begin
  FBarKoda := Astring;
  FBarKoda_Specified := True;
end;

function IzdajaRsTp.BarKoda_Specified(Index: Integer): boolean;
begin
  Result := FBarKoda_Specified;
end;

procedure IzdajaRsTp.SetPredlogaZaBon(Index: Integer; const Astring: string);
begin
  FPredlogaZaBon := Astring;
  FPredlogaZaBon_Specified := True;
end;

function IzdajaRsTp.PredlogaZaBon_Specified(Index: Integer): boolean;
begin
  Result := FPredlogaZaBon_Specified;
end;

destructor IzdajaRqTp.Destroy;
begin
  System.SysUtils.FreeAndNil(FrqTimestamp);
  System.SysUtils.FreeAndNil(FVrednost);
  System.SysUtils.FreeAndNil(FPrviDanVeljavnosti);
  System.SysUtils.FreeAndNil(FZadnjiDanVeljavnosti);
  inherited Destroy;
end;

procedure IzdajaRqTp.SetrqId(Index: Integer; const Astring: string);
begin
  FrqId := Astring;
  FrqId_Specified := True;
end;

function IzdajaRqTp.rqId_Specified(Index: Integer): boolean;
begin
  Result := FrqId_Specified;
end;

procedure IzdajaRqTp.SetTekst(Index: Integer; const Astring: string);
begin
  FTekst := Astring;
  FTekst_Specified := True;
end;

function IzdajaRqTp.Tekst_Specified(Index: Integer): boolean;
begin
  Result := FTekst_Specified;
end;

procedure IzdajaRqTp.SetNazivZaKoga(Index: Integer; const Astring: string);
begin
  FNazivZaKoga := Astring;
  FNazivZaKoga_Specified := True;
end;

function IzdajaRqTp.NazivZaKoga_Specified(Index: Integer): boolean;
begin
  Result := FNazivZaKoga_Specified;
end;

destructor RequestTp.Destroy;
begin
  System.SysUtils.FreeAndNil(FrqTimestamp);
  inherited Destroy;
end;

procedure RequestTp.SetrqId(Index: Integer; const Astring: string);
begin
  FrqId := Astring;
  FrqId_Specified := True;
end;

function RequestTp.rqId_Specified(Index: Integer): boolean;
begin
  Result := FrqId_Specified;
end;

procedure RequestTp.SettxId(Index: Integer; const Astring: string);
begin
  FtxId := Astring;
  FtxId_Specified := True;
end;

function RequestTp.txId_Specified(Index: Integer): boolean;
begin
  Result := FtxId_Specified;
end;

destructor MbillsRefundRqTp.Destroy;
begin
  System.SysUtils.FreeAndNil(FAmount);
  inherited Destroy;
end;

procedure MbillsRefundRqTp.SetPodrocje(Index: Integer; const Astring: string);
begin
  FPodrocje := Astring;
  FPodrocje_Specified := True;
end;

function MbillsRefundRqTp.Podrocje_Specified(Index: Integer): boolean;
begin
  Result := FPodrocje_Specified;
end;

procedure MbillsRefundRqTp.SetRacunId(Index: Integer; const Astring: string);
begin
  FRacunId := Astring;
  FRacunId_Specified := True;
end;

function MbillsRefundRqTp.RacunId_Specified(Index: Integer): boolean;
begin
  Result := FRacunId_Specified;
end;

procedure MbillsRefundRqTp.SetTransactionId(Index: Integer; const Astring: string);
begin
  FTransactionId := Astring;
  FTransactionId_Specified := True;
end;

function MbillsRefundRqTp.TransactionId_Specified(Index: Integer): boolean;
begin
  Result := FTransactionId_Specified;
end;

procedure MbillsFursRqTp.SetPodrocje(Index: Integer; const Astring: string);
begin
  FPodrocje := Astring;
  FPodrocje_Specified := True;
end;

function MbillsFursRqTp.Podrocje_Specified(Index: Integer): boolean;
begin
  Result := FPodrocje_Specified;
end;

procedure MbillsFursRqTp.SetRacunId(Index: Integer; const Astring: string);
begin
  FRacunId := Astring;
  FRacunId_Specified := True;
end;

function MbillsFursRqTp.RacunId_Specified(Index: Integer): boolean;
begin
  Result := FRacunId_Specified;
end;

destructor MbillsSaleRqTp.Destroy;
begin
  System.SysUtils.FreeAndNil(FAmount);
  inherited Destroy;
end;

procedure MbillsSaleRqTp.SetPodrocje(Index: Integer; const Astring: string);
begin
  FPodrocje := Astring;
  FPodrocje_Specified := True;
end;

function MbillsSaleRqTp.Podrocje_Specified(Index: Integer): boolean;
begin
  Result := FPodrocje_Specified;
end;

procedure MbillsSaleRqTp.SetRacunId(Index: Integer; const Astring: string);
begin
  FRacunId := Astring;
  FRacunId_Specified := True;
end;

function MbillsSaleRqTp.RacunId_Specified(Index: Integer): boolean;
begin
  Result := FRacunId_Specified;
end;

destructor ResponseTp.Destroy;
begin
  System.SysUtils.FreeAndNil(FrsTimestamp);
  inherited Destroy;
end;

procedure ResponseTp.Setfault(Index: Integer; const Astring: string);
begin
  Ffault := Astring;
  Ffault_Specified := True;
end;

function ResponseTp.fault_Specified(Index: Integer): boolean;
begin
  Result := Ffault_Specified;
end;

procedure ResponseTp.SetrsId(Index: Integer; const Astring: string);
begin
  FrsId := Astring;
  FrsId_Specified := True;
end;

function ResponseTp.rsId_Specified(Index: Integer): boolean;
begin
  Result := FrsId_Specified;
end;

procedure MbillsFursRsTp.SetTransactionId(Index: Integer; const Astring: string);
begin
  FTransactionId := Astring;
  FTransactionId_Specified := True;
end;

function MbillsFursRsTp.TransactionId_Specified(Index: Integer): boolean;
begin
  Result := FTransactionId_Specified;
end;

destructor BonSaldoRsTp.Destroy;
begin
  System.SysUtils.FreeAndNil(FSaldo);
  inherited Destroy;
end;

procedure BoniIzdajaRsTp.SetPdf(Index: Integer; const ATByteSOAPArray: TByteSOAPArray);
begin
  FPdf := ATByteSOAPArray;
  FPdf_Specified := True;
end;

function BoniIzdajaRsTp.Pdf_Specified(Index: Integer): boolean;
begin
  Result := FPdf_Specified;
end;

procedure GetFileRsTp.SetFileName(Index: Integer; const Astring: string);
begin
  FFileName := Astring;
  FFileName_Specified := True;
end;

function GetFileRsTp.FileName_Specified(Index: Integer): boolean;
begin
  Result := FFileName_Specified;
end;

procedure GetFileRsTp.SetFile_(Index: Integer; const ATByteSOAPArray: TByteSOAPArray);
begin
  FFile_ := ATByteSOAPArray;
  FFile__Specified := True;
end;

function GetFileRsTp.File__Specified(Index: Integer): boolean;
begin
  Result := FFile__Specified;
end;

procedure BonSaldoRqTp.SetKoda(Index: Integer; const Astring: string);
begin
  FKoda := Astring;
  FKoda_Specified := True;
end;

function BonSaldoRqTp.Koda_Specified(Index: Integer): boolean;
begin
  Result := FKoda_Specified;
end;

destructor BonKnjiziRqTp.Destroy;
begin
  System.SysUtils.FreeAndNil(FZnesek);
  inherited Destroy;
end;

procedure BonKnjiziRqTp.SetKoda(Index: Integer; const Astring: string);
begin
  FKoda := Astring;
  FKoda_Specified := True;
end;

function BonKnjiziRqTp.Koda_Specified(Index: Integer): boolean;
begin
  Result := FKoda_Specified;
end;

procedure BoniIzdajaRqTp.SetPodrocje(Index: Integer; const Astring: string);
begin
  FPodrocje := Astring;
  FPodrocje_Specified := True;
end;

function BoniIzdajaRqTp.Podrocje_Specified(Index: Integer): boolean;
begin
  Result := FPodrocje_Specified;
end;

procedure BoniIzdajaRqTp.SetRFID(Index: Integer; const Astring: string);
begin
  FRFID := Astring;
  FRFID_Specified := True;
end;

function BoniIzdajaRqTp.RFID_Specified(Index: Integer): boolean;
begin
  Result := FRFID_Specified;
end;

procedure BoniReportTp.SetOpis(Index: Integer; const Astring: string);
begin
  FOpis := Astring;
  FOpis_Specified := True;
end;

function BoniReportTp.Opis_Specified(Index: Integer): boolean;
begin
  Result := FOpis_Specified;
end;

procedure MbillsSaleRsTp.SetQrVsebina(Index: Integer; const Astring: string);
begin
  FQrVsebina := Astring;
  FQrVsebina_Specified := True;
end;

function MbillsSaleRsTp.QrVsebina_Specified(Index: Integer): boolean;
begin
  Result := FQrVsebina_Specified;
end;

procedure MbillsSaleRsTp.SetTransactionId(Index: Integer; const Astring: string);
begin
  FTransactionId := Astring;
  FTransactionId_Specified := True;
end;

function MbillsSaleRsTp.TransactionId_Specified(Index: Integer): boolean;
begin
  Result := FTransactionId_Specified;
end;

destructor GetTokenRsTp.Destroy;
begin
  System.SysUtils.FreeAndNil(FValidUntil);
  inherited Destroy;
end;

procedure GetTokenRsTp.SetToken(Index: Integer; const Astring: string);
begin
  FToken := Astring;
  FToken_Specified := True;
end;

function GetTokenRsTp.Token_Specified(Index: Integer): boolean;
begin
  Result := FToken_Specified;
end;

procedure GetTokenRsTp.SetTransactionId(Index: Integer; const Astring: string);
begin
  FTransactionId := Astring;
  FTransactionId_Specified := True;
end;

function GetTokenRsTp.TransactionId_Specified(Index: Integer): boolean;
begin
  Result := FTransactionId_Specified;
end;

destructor CancelTransactionRsTp.Destroy;
begin
  System.SysUtils.FreeAndNil(FValidUntil);
  inherited Destroy;
end;

procedure CancelTransactionRsTp.SetTransactionId(Index: Integer; const Astring: string);
begin
  FTransactionId := Astring;
  FTransactionId_Specified := True;
end;

function CancelTransactionRsTp.TransactionId_Specified(Index: Integer): boolean;
begin
  Result := FTransactionId_Specified;
end;

destructor RefundDetailsType.Destroy;
begin
  System.SysUtils.FreeAndNil(FAccommodationFrom);
  System.SysUtils.FreeAndNil(FAccommodationTo);
  System.SysUtils.FreeAndNil(FAmount);
  inherited Destroy;
end;

procedure RefundDetailsType.SetIsConfirmator(Index: Integer; const ABoolean: Boolean);
begin
  FIsConfirmator := ABoolean;
  FIsConfirmator_Specified := True;
end;

function RefundDetailsType.IsConfirmator_Specified(Index: Integer): boolean;
begin
  Result := FIsConfirmator_Specified;
end;

procedure RefundDetailsType.SetFirstName(Index: Integer; const Astring: string);
begin
  FFirstName := Astring;
  FFirstName_Specified := True;
end;

function RefundDetailsType.FirstName_Specified(Index: Integer): boolean;
begin
  Result := FFirstName_Specified;
end;

procedure RefundDetailsType.SetLastName(Index: Integer; const Astring: string);
begin
  FLastName := Astring;
  FLastName_Specified := True;
end;

function RefundDetailsType.LastName_Specified(Index: Integer): boolean;
begin
  Result := FLastName_Specified;
end;

procedure RefundDetailsType.SetEmso(Index: Integer; const Astring: string);
begin
  FEmso := Astring;
  FEmso_Specified := True;
end;

function RefundDetailsType.Emso_Specified(Index: Integer): boolean;
begin
  Result := FEmso_Specified;
end;

procedure RefundDetailsType.SetIsDonor(Index: Integer; const ABoolean: Boolean);
begin
  FIsDonor := ABoolean;
  FIsDonor_Specified := True;
end;

function RefundDetailsType.IsDonor_Specified(Index: Integer): boolean;
begin
  Result := FIsDonor_Specified;
end;

procedure RefundDetailsType.SetIdentificationType(Index: Integer; const AIdentificationType: IdentificationType);
begin
  FIdentificationType := AIdentificationType;
  FIdentificationType_Specified := True;
end;

function RefundDetailsType.IdentificationType_Specified(Index: Integer): boolean;
begin
  Result := FIdentificationType_Specified;
end;

procedure RefundDetailsType.SetIdentificationNumber(Index: Integer; const Astring: string);
begin
  FIdentificationNumber := Astring;
  FIdentificationNumber_Specified := True;
end;

function RefundDetailsType.IdentificationNumber_Specified(Index: Integer): boolean;
begin
  Result := FIdentificationNumber_Specified;
end;

procedure RefundDetailsType.SetAccommodationFrom(Index: Integer; const ATXSDate: TXSDate);
begin
  FAccommodationFrom := ATXSDate;
  FAccommodationFrom_Specified := True;
end;

function RefundDetailsType.AccommodationFrom_Specified(Index: Integer): boolean;
begin
  Result := FAccommodationFrom_Specified;
end;

procedure RefundDetailsType.SetAccommodationTo(Index: Integer; const ATXSDate: TXSDate);
begin
  FAccommodationTo := ATXSDate;
  FAccommodationTo_Specified := True;
end;

function RefundDetailsType.AccommodationTo_Specified(Index: Integer): boolean;
begin
  Result := FAccommodationTo_Specified;
end;

procedure RefundDetailsType.SetAmount(Index: Integer; const ATXSDecimal: TXSDecimal);
begin
  FAmount := ATXSDecimal;
  FAmount_Specified := True;
end;

function RefundDetailsType.Amount_Specified(Index: Integer): boolean;
begin
  Result := FAmount_Specified;
end;

procedure RefundDetailsType.SetRecipientId(Index: Integer; const Astring: string);
begin
  FRecipientId := Astring;
  FRecipientId_Specified := True;
end;

function RefundDetailsType.RecipientId_Specified(Index: Integer): boolean;
begin
  Result := FRecipientId_Specified;
end;

destructor Bon21RefundDetailsType.Destroy;
begin
  System.SysUtils.FreeAndNil(FServiceDate);
  System.SysUtils.FreeAndNil(FAmount);
  inherited Destroy;
end;

procedure Bon21RefundDetailsType.SetIsConfirmator(Index: Integer; const ABoolean: Boolean);
begin
  FIsConfirmator := ABoolean;
  FIsConfirmator_Specified := True;
end;

function Bon21RefundDetailsType.IsConfirmator_Specified(Index: Integer): boolean;
begin
  Result := FIsConfirmator_Specified;
end;

procedure Bon21RefundDetailsType.SetFirstName(Index: Integer; const Astring: string);
begin
  FFirstName := Astring;
  FFirstName_Specified := True;
end;

function Bon21RefundDetailsType.FirstName_Specified(Index: Integer): boolean;
begin
  Result := FFirstName_Specified;
end;

procedure Bon21RefundDetailsType.SetLastName(Index: Integer; const Astring: string);
begin
  FLastName := Astring;
  FLastName_Specified := True;
end;

function Bon21RefundDetailsType.LastName_Specified(Index: Integer): boolean;
begin
  Result := FLastName_Specified;
end;

procedure Bon21RefundDetailsType.SetEmso(Index: Integer; const Astring: string);
begin
  FEmso := Astring;
  FEmso_Specified := True;
end;

function Bon21RefundDetailsType.Emso_Specified(Index: Integer): boolean;
begin
  Result := FEmso_Specified;
end;

procedure Bon21RefundDetailsType.SetIsDonor(Index: Integer; const ABoolean: Boolean);
begin
  FIsDonor := ABoolean;
  FIsDonor_Specified := True;
end;

function Bon21RefundDetailsType.IsDonor_Specified(Index: Integer): boolean;
begin
  Result := FIsDonor_Specified;
end;

procedure Bon21RefundDetailsType.SetServiceDate(Index: Integer; const ATXSDate: TXSDate);
begin
  FServiceDate := ATXSDate;
  FServiceDate_Specified := True;
end;

function Bon21RefundDetailsType.ServiceDate_Specified(Index: Integer): boolean;
begin
  Result := FServiceDate_Specified;
end;

procedure Bon21RefundDetailsType.SetAmount(Index: Integer; const ATXSDecimal: TXSDecimal);
begin
  FAmount := ATXSDecimal;
  FAmount_Specified := True;
end;

function Bon21RefundDetailsType.Amount_Specified(Index: Integer): boolean;
begin
  Result := FAmount_Specified;
end;

procedure Bon21RefundDetailsType.SetRecipientId(Index: Integer; const Astring: string);
begin
  FRecipientId := Astring;
  FRecipientId_Specified := True;
end;

function Bon21RefundDetailsType.RecipientId_Specified(Index: Integer): boolean;
begin
  Result := FRecipientId_Specified;
end;

destructor TransactionDetailsWs.Destroy;
begin
  System.SysUtils.FreeAndNil(FLastAccess);
  inherited Destroy;
end;

procedure TransactionDetailsWs.SetReferenceId(Index: Integer; const Astring: string);
begin
  FReferenceId := Astring;
  FReferenceId_Specified := True;
end;

function TransactionDetailsWs.ReferenceId_Specified(Index: Integer): boolean;
begin
  Result := FReferenceId_Specified;
end;

procedure TransactionDetailsWs.SetExtReferenceId(Index: Integer; const Astring: string);
begin
  FExtReferenceId := Astring;
  FExtReferenceId_Specified := True;
end;

function TransactionDetailsWs.ExtReferenceId_Specified(Index: Integer): boolean;
begin
  Result := FExtReferenceId_Specified;
end;

procedure TransactionDetailsWs.SetAmount(Index: Integer; const Astring: string);
begin
  FAmount := Astring;
  FAmount_Specified := True;
end;

function TransactionDetailsWs.Amount_Specified(Index: Integer): boolean;
begin
  Result := FAmount_Specified;
end;

procedure TransactionDetailsWs.SetErrorDescription(Index: Integer; const Astring: string);
begin
  FErrorDescription := Astring;
  FErrorDescription_Specified := True;
end;

function TransactionDetailsWs.ErrorDescription_Specified(Index: Integer): boolean;
begin
  Result := FErrorDescription_Specified;
end;

procedure TransactionDetailsWs.SetVCN(Index: Integer; const Astring: string);
begin
  FVCN := Astring;
  FVCN_Specified := True;
end;

function TransactionDetailsWs.VCN_Specified(Index: Integer): boolean;
begin
  Result := FVCN_Specified;
end;

procedure TransactionDetailsWs.SetMPCode(Index: Integer; const Astring: string);
begin
  FMPCode := Astring;
  FMPCode_Specified := True;
end;

function TransactionDetailsWs.MPCode_Specified(Index: Integer): boolean;
begin
  Result := FMPCode_Specified;
end;

procedure TransactionDetailsWs.SetCardType(Index: Integer; const Astring: string);
begin
  FCardType := Astring;
  FCardType_Specified := True;
end;

function TransactionDetailsWs.CardType_Specified(Index: Integer): boolean;
begin
  Result := FCardType_Specified;
end;

procedure TransactionDetailsWs.SetIssuerName(Index: Integer; const Astring: string);
begin
  FIssuerName := Astring;
  FIssuerName_Specified := True;
end;

function TransactionDetailsWs.IssuerName_Specified(Index: Integer): boolean;
begin
  Result := FIssuerName_Specified;
end;

procedure TransactionDetailsWs.SetAcquirerName(Index: Integer; const Astring: string);
begin
  FAcquirerName := Astring;
  FAcquirerName_Specified := True;
end;

function TransactionDetailsWs.AcquirerName_Specified(Index: Integer): boolean;
begin
  Result := FAcquirerName_Specified;
end;

procedure TransactionDetailsWs.SetTaxNumber(Index: Integer; const Astring: string);
begin
  FTaxNumber := Astring;
  FTaxNumber_Specified := True;
end;

function TransactionDetailsWs.TaxNumber_Specified(Index: Integer): boolean;
begin
  Result := FTaxNumber_Specified;
end;

procedure TransactionDetailsWs.SetLoyaltyMemberId(Index: Integer; const Astring: string);
begin
  FLoyaltyMemberId := Astring;
  FLoyaltyMemberId_Specified := True;
end;

function TransactionDetailsWs.LoyaltyMemberId_Specified(Index: Integer): boolean;
begin
  Result := FLoyaltyMemberId_Specified;
end;

destructor dragonData.Destroy;
begin
  System.SysUtils.FreeAndNil(Ftimetable);
  inherited Destroy;
end;

procedure dragonData.Settimetable(Index: Integer; const Atimetable: timetable);
begin
  Ftimetable := Atimetable;
  Ftimetable_Specified := True;
end;

function dragonData.timetable_Specified(Index: Integer): boolean;
begin
  Result := Ftimetable_Specified;
end;

destructor detail_pl.Destroy;
begin
  System.SysUtils.FreeAndNil(Fprice);
  System.SysUtils.FreeAndNil(Ftax_percent);
  inherited Destroy;
end;

procedure detail_pl.Setstatus_name(Index: Integer; const Astring: string);
begin
  Fstatus_name := Astring;
  Fstatus_name_Specified := True;
end;

function detail_pl.status_name_Specified(Index: Integer): boolean;
begin
  Result := Fstatus_name_Specified;
end;

destructor pricelist.Destroy;
var
  I: Integer;
begin
  for I := 0 to System.Length(Fdetail_pl)-1 do
    System.SysUtils.FreeAndNil(Fdetail_pl[I]);
  System.SetLength(Fdetail_pl, 0);
  inherited Destroy;
end;

procedure pricelist.Setdate_svc(Index: Integer; const Astring: string);
begin
  Fdate_svc := Astring;
  Fdate_svc_Specified := True;
end;

function pricelist.date_svc_Specified(Index: Integer): boolean;
begin
  Result := Fdate_svc_Specified;
end;

procedure pricelist.Setdetail_pl(Index: Integer; const AArray_Of_detail_pl2: Array_Of_detail_pl2);
begin
  Fdetail_pl := AArray_Of_detail_pl2;
  Fdetail_pl_Specified := True;
end;

function pricelist.detail_pl_Specified(Index: Integer): boolean;
begin
  Result := Fdetail_pl_Specified;
end;

destructor detail_tt.Destroy;
begin
  System.SysUtils.FreeAndNil(Ffree_qty);
  inherited Destroy;
end;

procedure detail_tt.Setinfo(Index: Integer; const Astring: string);
begin
  Finfo := Astring;
  Finfo_Specified := True;
end;

function detail_tt.info_Specified(Index: Integer): boolean;
begin
  Result := Finfo_Specified;
end;

destructor timetable.Destroy;
var
  I: Integer;
begin
  for I := 0 to System.Length(Fdetail_tt)-1 do
    System.SysUtils.FreeAndNil(Fdetail_tt[I]);
  System.SetLength(Fdetail_tt, 0);
  inherited Destroy;
end;

procedure timetable.Setdate_ttbl(Index: Integer; const Astring: string);
begin
  Fdate_ttbl := Astring;
  Fdate_ttbl_Specified := True;
end;

function timetable.date_ttbl_Specified(Index: Integer): boolean;
begin
  Result := Fdate_ttbl_Specified;
end;

procedure timetable.Setdetail_tt(Index: Integer; const AArray_Of_detail_tt: Array_Of_detail_tt);
begin
  Fdetail_tt := AArray_Of_detail_tt;
  Fdetail_tt_Specified := True;
end;

function timetable.detail_tt_Specified(Index: Integer): boolean;
begin
  Result := Fdetail_tt_Specified;
end;

destructor CrppQueryDocumentsRsTp.Destroy;
var
  I: Integer;
begin
  for I := 0 to System.Length(FDocuments)-1 do
    System.SysUtils.FreeAndNil(FDocuments[I]);
  System.SetLength(FDocuments, 0);
  inherited Destroy;
end;

procedure CrppQueryDocumentsRsTp.SetDocuments(Index: Integer; const AArrayOfCrppQueryDocument: ArrayOfCrppQueryDocument);
begin
  FDocuments := AArrayOfCrppQueryDocument;
  FDocuments_Specified := True;
end;

function CrppQueryDocumentsRsTp.Documents_Specified(Index: Integer): boolean;
begin
  Result := FDocuments_Specified;
end;

procedure CrppQueryDocument.Setid(Index: Integer; const Astring: string);
begin
  Fid := Astring;
  Fid_Specified := True;
end;

function CrppQueryDocument.id_Specified(Index: Integer): boolean;
begin
  Result := Fid_Specified;
end;

procedure CrppQueryDocument.SetuniqueId(Index: Integer; const Astring: string);
begin
  FuniqueId := Astring;
  FuniqueId_Specified := True;
end;

function CrppQueryDocument.uniqueId_Specified(Index: Integer): boolean;
begin
  Result := FuniqueId_Specified;
end;

procedure CrppQueryDocument.SetrepositoryUniqueId(Index: Integer; const Astring: string);
begin
  FrepositoryUniqueId := Astring;
  FrepositoryUniqueId_Specified := True;
end;

function CrppQueryDocument.repositoryUniqueId_Specified(Index: Integer): boolean;
begin
  Result := FrepositoryUniqueId_Specified;
end;

procedure CrppQueryDocument.SethomeCommunityId(Index: Integer; const Astring: string);
begin
  FhomeCommunityId := Astring;
  FhomeCommunityId_Specified := True;
end;

function CrppQueryDocument.homeCommunityId_Specified(Index: Integer): boolean;
begin
  Result := FhomeCommunityId_Specified;
end;

procedure CrppQueryDocument.SetauthorInstitution(Index: Integer; const Astring: string);
begin
  FauthorInstitution := Astring;
  FauthorInstitution_Specified := True;
end;

function CrppQueryDocument.authorInstitution_Specified(Index: Integer): boolean;
begin
  Result := FauthorInstitution_Specified;
end;

procedure CrppQueryDocument.SetauthorPerson(Index: Integer; const Astring: string);
begin
  FauthorPerson := Astring;
  FauthorPerson_Specified := True;
end;

function CrppQueryDocument.authorPerson_Specified(Index: Integer): boolean;
begin
  Result := FauthorPerson_Specified;
end;

procedure CrppQueryDocument.Settitle(Index: Integer; const Astring: string);
begin
  Ftitle := Astring;
  Ftitle_Specified := True;
end;

function CrppQueryDocument.title_Specified(Index: Integer): boolean;
begin
  Result := Ftitle_Specified;
end;

procedure CrppQueryDocument.Setmimetype(Index: Integer; const Astring: string);
begin
  Fmimetype := Astring;
  Fmimetype_Specified := True;
end;

function CrppQueryDocument.mimetype_Specified(Index: Integer): boolean;
begin
  Result := Fmimetype_Specified;
end;

destructor dragonData2.Destroy;
begin
  System.SysUtils.FreeAndNil(Fpricelist);
  inherited Destroy;
end;

procedure dragonData2.Setpricelist(Index: Integer; const Apricelist2: pricelist2);
begin
  Fpricelist := Apricelist2;
  Fpricelist_Specified := True;
end;

function dragonData2.pricelist_Specified(Index: Integer): boolean;
begin
  Result := Fpricelist_Specified;
end;

destructor DragonGetPricelistResult.Destroy;
begin
  System.SysUtils.FreeAndNil(Fpricelist);
  inherited Destroy;
end;

procedure DragonGetPricelistResult.Setpricelist(Index: Integer; const Apricelist: pricelist);
begin
  Fpricelist := Apricelist;
  Fpricelist_Specified := True;
end;

function DragonGetPricelistResult.pricelist_Specified(Index: Integer): boolean;
begin
  Result := Fpricelist_Specified;
end;

destructor detail_pl2.Destroy;
begin
  System.SysUtils.FreeAndNil(Fprice);
  System.SysUtils.FreeAndNil(Ftax_percent);
  inherited Destroy;
end;

procedure detail_pl2.Setstatus_name(Index: Integer; const Astring: string);
begin
  Fstatus_name := Astring;
  Fstatus_name_Specified := True;
end;

function detail_pl2.status_name_Specified(Index: Integer): boolean;
begin
  Result := Fstatus_name_Specified;
end;

destructor pricelist2.Destroy;
var
  I: Integer;
begin
  for I := 0 to System.Length(Fdetail_pl)-1 do
    System.SysUtils.FreeAndNil(Fdetail_pl[I]);
  System.SetLength(Fdetail_pl, 0);
  inherited Destroy;
end;

procedure pricelist2.Setdate_svc(Index: Integer; const Astring: string);
begin
  Fdate_svc := Astring;
  Fdate_svc_Specified := True;
end;

function pricelist2.date_svc_Specified(Index: Integer): boolean;
begin
  Result := Fdate_svc_Specified;
end;

procedure pricelist2.Setdetail_pl(Index: Integer; const AArray_Of_detail_pl: Array_Of_detail_pl);
begin
  Fdetail_pl := AArray_Of_detail_pl;
  Fdetail_pl_Specified := True;
end;

function pricelist2.detail_pl_Specified(Index: Integer): boolean;
begin
  Result := Fdetail_pl_Specified;
end;

destructor reservation_detail.Destroy;
begin
  System.SysUtils.FreeAndNil(Fqty);
  inherited Destroy;
end;

procedure reservation_detail.Setdate_svc(Index: Integer; const Astring: string);
begin
  Fdate_svc := Astring;
  Fdate_svc_Specified := True;
end;

function reservation_detail.date_svc_Specified(Index: Integer): boolean;
begin
  Result := Fdate_svc_Specified;
end;

procedure reservation_detail.Setsurvey_text(Index: Integer; const Astring: string);
begin
  Fsurvey_text := Astring;
  Fsurvey_text_Specified := True;
end;

function reservation_detail.survey_text_Specified(Index: Integer): boolean;
begin
  Result := Fsurvey_text_Specified;
end;

destructor reservation.Destroy;
var
  I: Integer;
begin
  for I := 0 to System.Length(Freservation_detail)-1 do
    System.SysUtils.FreeAndNil(Freservation_detail[I]);
  System.SetLength(Freservation_detail, 0);
  inherited Destroy;
end;

procedure reservation.Setdate(Index: Integer; const Astring: string);
begin
  Fdate := Astring;
  Fdate_Specified := True;
end;

function reservation.date_Specified(Index: Integer): boolean;
begin
  Result := Fdate_Specified;
end;

procedure reservation.Setnote(Index: Integer; const Astring: string);
begin
  Fnote := Astring;
  Fnote_Specified := True;
end;

function reservation.note_Specified(Index: Integer): boolean;
begin
  Result := Fnote_Specified;
end;

procedure reservation.Setreservation_detail(Index: Integer; const AArray_Of_reservation_detail: Array_Of_reservation_detail);
begin
  Freservation_detail := AArray_Of_reservation_detail;
  Freservation_detail_Specified := True;
end;

function reservation.reservation_detail_Specified(Index: Integer): boolean;
begin
  Result := Freservation_detail_Specified;
end;

destructor DragonSetReservationResult.Destroy;
begin
  System.SysUtils.FreeAndNil(Freservation);
  inherited Destroy;
end;

procedure DragonSetReservationResult.Setreservation(Index: Integer; const Areservation: reservation);
begin
  Freservation := Areservation;
  Freservation_Specified := True;
end;

function DragonSetReservationResult.reservation_Specified(Index: Integer): boolean;
begin
  Result := Freservation_Specified;
end;

destructor dragonData3.Destroy;
begin
  System.SysUtils.FreeAndNil(Freservation);
  inherited Destroy;
end;

procedure dragonData3.Setreservation(Index: Integer; const Areservation3: reservation3);
begin
  Freservation := Areservation3;
  Freservation_Specified := True;
end;

function dragonData3.reservation_Specified(Index: Integer): boolean;
begin
  Result := Freservation_Specified;
end;

destructor DragonCancelReservationResult.Destroy;
begin
  System.SysUtils.FreeAndNil(Freservation);
  inherited Destroy;
end;

procedure DragonCancelReservationResult.Setreservation(Index: Integer; const Areservation2: reservation2);
begin
  Freservation := Areservation2;
  Freservation_Specified := True;
end;

function DragonCancelReservationResult.reservation_Specified(Index: Integer): boolean;
begin
  Result := Freservation_Specified;
end;

destructor detail_tt2.Destroy;
begin
  System.SysUtils.FreeAndNil(Ffree_qty);
  inherited Destroy;
end;

procedure detail_tt2.Setinfo(Index: Integer; const Astring: string);
begin
  Finfo := Astring;
  Finfo_Specified := True;
end;

function detail_tt2.info_Specified(Index: Integer): boolean;
begin
  Result := Finfo_Specified;
end;

destructor timetable2.Destroy;
var
  I: Integer;
begin
  for I := 0 to System.Length(Fdetail_tt)-1 do
    System.SysUtils.FreeAndNil(Fdetail_tt[I]);
  System.SetLength(Fdetail_tt, 0);
  inherited Destroy;
end;

procedure timetable2.Setdate_ttbl(Index: Integer; const Astring: string);
begin
  Fdate_ttbl := Astring;
  Fdate_ttbl_Specified := True;
end;

function timetable2.date_ttbl_Specified(Index: Integer): boolean;
begin
  Result := Fdate_ttbl_Specified;
end;

procedure timetable2.Setdetail_tt(Index: Integer; const AArray_Of_detail_tt2: Array_Of_detail_tt2);
begin
  Fdetail_tt := AArray_Of_detail_tt2;
  Fdetail_tt_Specified := True;
end;

function timetable2.detail_tt_Specified(Index: Integer): boolean;
begin
  Result := Fdetail_tt_Specified;
end;

destructor DragonGetTimeTableResult.Destroy;
begin
  System.SysUtils.FreeAndNil(Ftimetable);
  inherited Destroy;
end;

procedure DragonGetTimeTableResult.Settimetable(Index: Integer; const Atimetable2: timetable2);
begin
  Ftimetable := Atimetable2;
  Ftimetable_Specified := True;
end;

function DragonGetTimeTableResult.timetable_Specified(Index: Integer): boolean;
begin
  Result := Ftimetable_Specified;
end;

destructor NF_StornoRefDocument.Destroy;
begin
  System.SysUtils.FreeAndNil(FDepositedDate);
  inherited Destroy;
end;

procedure NF_StornoRefDocument.SetDocumentNumber(Index: Integer; const Astring: string);
begin
  FDocumentNumber := Astring;
  FDocumentNumber_Specified := True;
end;

function NF_StornoRefDocument.DocumentNumber_Specified(Index: Integer): boolean;
begin
  Result := FDocumentNumber_Specified;
end;

procedure NF_StornoRefDocument.SetDocumentNumberAdditional(Index: Integer; const Astring: string);
begin
  FDocumentNumberAdditional := Astring;
  FDocumentNumberAdditional_Specified := True;
end;

function NF_StornoRefDocument.DocumentNumberAdditional_Specified(Index: Integer): boolean;
begin
  Result := FDocumentNumberAdditional_Specified;
end;

procedure NF_StornoRefDocument.SetDepositedDate(Index: Integer; const ATXSDateTime: TXSDateTime);
begin
  FDepositedDate := ATXSDateTime;
  FDepositedDate_Specified := True;
end;

function NF_StornoRefDocument.DepositedDate_Specified(Index: Integer): boolean;
begin
  Result := FDepositedDate_Specified;
end;

procedure NF_StornoRefDocument.SetDepositorName(Index: Integer; const Astring: string);
begin
  FDepositorName := Astring;
  FDepositorName_Specified := True;
end;

function NF_StornoRefDocument.DepositorName_Specified(Index: Integer): boolean;
begin
  Result := FDepositorName_Specified;
end;

procedure NF_StornoRefDocument.SetFormCode(Index: Integer; const Astring: string);
begin
  FFormCode := Astring;
  FFormCode_Specified := True;
end;

function NF_StornoRefDocument.FormCode_Specified(Index: Integer): boolean;
begin
  Result := FFormCode_Specified;
end;

procedure NF_StornoRefDocument.SetReason(Index: Integer; const Astring: string);
begin
  FReason := Astring;
  FReason_Specified := True;
end;

function NF_StornoRefDocument.Reason_Specified(Index: Integer): boolean;
begin
  Result := FReason_Specified;
end;

destructor reservation_detail2.Destroy;
begin
  System.SysUtils.FreeAndNil(Fqty);
  inherited Destroy;
end;

procedure reservation_detail2.Setdate_svc(Index: Integer; const Astring: string);
begin
  Fdate_svc := Astring;
  Fdate_svc_Specified := True;
end;

function reservation_detail2.date_svc_Specified(Index: Integer): boolean;
begin
  Result := Fdate_svc_Specified;
end;

procedure reservation_detail2.Setsurvey_text(Index: Integer; const Astring: string);
begin
  Fsurvey_text := Astring;
  Fsurvey_text_Specified := True;
end;

function reservation_detail2.survey_text_Specified(Index: Integer): boolean;
begin
  Result := Fsurvey_text_Specified;
end;

destructor reservation4.Destroy;
var
  I: Integer;
begin
  for I := 0 to System.Length(Freservation_detail)-1 do
    System.SysUtils.FreeAndNil(Freservation_detail[I]);
  System.SetLength(Freservation_detail, 0);
  inherited Destroy;
end;

procedure reservation4.Setdate(Index: Integer; const Astring: string);
begin
  Fdate := Astring;
  Fdate_Specified := True;
end;

function reservation4.date_Specified(Index: Integer): boolean;
begin
  Result := Fdate_Specified;
end;

procedure reservation4.Setnote(Index: Integer; const Astring: string);
begin
  Fnote := Astring;
  Fnote_Specified := True;
end;

function reservation4.note_Specified(Index: Integer): boolean;
begin
  Result := Fnote_Specified;
end;

procedure reservation4.Setreservation_detail(Index: Integer; const AArray_Of_reservation_detail2: Array_Of_reservation_detail2);
begin
  Freservation_detail := AArray_Of_reservation_detail2;
  Freservation_detail_Specified := True;
end;

function reservation4.reservation_detail_Specified(Index: Integer): boolean;
begin
  Result := Freservation_detail_Specified;
end;

destructor dragonData4.Destroy;
begin
  System.SysUtils.FreeAndNil(Freservation);
  inherited Destroy;
end;

procedure dragonData4.Setreservation(Index: Integer; const Areservation4: reservation4);
begin
  Freservation := Areservation4;
  Freservation_Specified := True;
end;

function dragonData4.reservation_Specified(Index: Integer): boolean;
begin
  Result := Freservation_Specified;
end;

procedure PalisadaReservationTp.Setreservation(Index: Integer; const Astring: string);
begin
  Freservation := Astring;
  Freservation_Specified := True;
end;

function PalisadaReservationTp.reservation_Specified(Index: Integer): boolean;
begin
  Result := Freservation_Specified;
end;

procedure PalisadaReservationTp.Setparcel_number(Index: Integer; const Astring: string);
begin
  Fparcel_number := Astring;
  Fparcel_number_Specified := True;
end;

function PalisadaReservationTp.parcel_number_Specified(Index: Integer): boolean;
begin
  Result := Fparcel_number_Specified;
end;

procedure PalisadaReservationTp.Setroom_number(Index: Integer; const Astring: string);
begin
  Froom_number := Astring;
  Froom_number_Specified := True;
end;

function PalisadaReservationTp.room_number_Specified(Index: Integer): boolean;
begin
  Result := Froom_number_Specified;
end;

procedure PalisadaReservationTp.Setregistration_numbers(Index: Integer; const AArrayOfString: ArrayOfString);
begin
  Fregistration_numbers := AArrayOfString;
  Fregistration_numbers_Specified := True;
end;

function PalisadaReservationTp.registration_numbers_Specified(Index: Integer): boolean;
begin
  Result := Fregistration_numbers_Specified;
end;

procedure PalisadaReservationTp.Setrestriction_start_time(Index: Integer; const Astring: string);
begin
  Frestriction_start_time := Astring;
  Frestriction_start_time_Specified := True;
end;

function PalisadaReservationTp.restriction_start_time_Specified(Index: Integer): boolean;
begin
  Result := Frestriction_start_time_Specified;
end;

procedure PalisadaReservationTp.Setrestriction_end_time(Index: Integer; const Astring: string);
begin
  Frestriction_end_time := Astring;
  Frestriction_end_time_Specified := True;
end;

function PalisadaReservationTp.restriction_end_time_Specified(Index: Integer): boolean;
begin
  Result := Frestriction_end_time_Specified;
end;

procedure PalisadaReservationTp.Setproperty_id(Index: Integer; const Astring: string);
begin
  Fproperty_id := Astring;
  Fproperty_id_Specified := True;
end;

function PalisadaReservationTp.property_id_Specified(Index: Integer): boolean;
begin
  Result := Fproperty_id_Specified;
end;

procedure PalisadaReservationTp.Setspace_id(Index: Integer; const Astring: string);
begin
  Fspace_id := Astring;
  Fspace_id_Specified := True;
end;

function PalisadaReservationTp.space_id_Specified(Index: Integer): boolean;
begin
  Result := Fspace_id_Specified;
end;

destructor OnityRsTp.Destroy;
begin
  System.SysUtils.FreeAndNil(FOnity);
  inherited Destroy;
end;

procedure OnityRsTp.SetOnity(Index: Integer; const AOnityResponseType: OnityResponseType);
begin
  FOnity := AOnityResponseType;
  FOnity_Specified := True;
end;

function OnityRsTp.Onity_Specified(Index: Integer): boolean;
begin
  Result := FOnity_Specified;
end;

procedure Person.SetshortDescription(Index: Integer; const Astring: string);
begin
  FshortDescription := Astring;
  FshortDescription_Specified := True;
end;

function Person.shortDescription_Specified(Index: Integer): boolean;
begin
  Result := FshortDescription_Specified;
end;

procedure Person.Setarea(Index: Integer; const Astring: string);
begin
  Farea := Astring;
  Farea_Specified := True;
end;

function Person.area_Specified(Index: Integer): boolean;
begin
  Result := Farea_Specified;
end;

procedure Person.SetserviceType(Index: Integer; const Astring: string);
begin
  FserviceType := Astring;
  FserviceType_Specified := True;
end;

function Person.serviceType_Specified(Index: Integer): boolean;
begin
  Result := FserviceType_Specified;
end;

procedure Person.SetrosNumbers(Index: Integer; const Astring: string);
begin
  FrosNumbers := Astring;
  FrosNumbers_Specified := True;
end;

function Person.rosNumbers_Specified(Index: Integer): boolean;
begin
  Result := FrosNumbers_Specified;
end;

procedure Person.Setlanguage(Index: Integer; const Astring: string);
begin
  Flanguage := Astring;
  Flanguage_Specified := True;
end;

function Person.language_Specified(Index: Integer): boolean;
begin
  Result := Flanguage_Specified;
end;

procedure Person.SetcommunicationFrom(Index: Integer; const Astring: string);
begin
  FcommunicationFrom := Astring;
  FcommunicationFrom_Specified := True;
end;

function Person.communicationFrom_Specified(Index: Integer): boolean;
begin
  Result := FcommunicationFrom_Specified;
end;

procedure Person.Setstatus(Index: Integer; const Astring: string);
begin
  Fstatus := Astring;
  Fstatus_Specified := True;
end;

function Person.status_Specified(Index: Integer): boolean;
begin
  Result := Fstatus_Specified;
end;

procedure Person.SetpersonCountry(Index: Integer; const Astring: string);
begin
  FpersonCountry := Astring;
  FpersonCountry_Specified := True;
end;

function Person.personCountry_Specified(Index: Integer): boolean;
begin
  Result := FpersonCountry_Specified;
end;

procedure Person.SetpersonAddress(Index: Integer; const Astring: string);
begin
  FpersonAddress := Astring;
  FpersonAddress_Specified := True;
end;

function Person.personAddress_Specified(Index: Integer): boolean;
begin
  Result := FpersonAddress_Specified;
end;

procedure Person.SetpersonEmail(Index: Integer; const Astring: string);
begin
  FpersonEmail := Astring;
  FpersonEmail_Specified := True;
end;

function Person.personEmail_Specified(Index: Integer): boolean;
begin
  Result := FpersonEmail_Specified;
end;

procedure Person.SetpersonFirstName(Index: Integer; const Astring: string);
begin
  FpersonFirstName := Astring;
  FpersonFirstName_Specified := True;
end;

function Person.personFirstName_Specified(Index: Integer): boolean;
begin
  Result := FpersonFirstName_Specified;
end;

procedure Person.SetpersonLastName(Index: Integer; const Astring: string);
begin
  FpersonLastName := Astring;
  FpersonLastName_Specified := True;
end;

function Person.personLastName_Specified(Index: Integer): boolean;
begin
  Result := FpersonLastName_Specified;
end;

procedure Person.SetpersonPhoneNumber(Index: Integer; const Astring: string);
begin
  FpersonPhoneNumber := Astring;
  FpersonPhoneNumber_Specified := True;
end;

function Person.personPhoneNumber_Specified(Index: Integer): boolean;
begin
  Result := FpersonPhoneNumber_Specified;
end;

procedure Person.SetpersonHouseNumber(Index: Integer; const Astring: string);
begin
  FpersonHouseNumber := Astring;
  FpersonHouseNumber_Specified := True;
end;

function Person.personHouseNumber_Specified(Index: Integer): boolean;
begin
  Result := FpersonHouseNumber_Specified;
end;

procedure Person.SetpersonExtraHouseNumber(Index: Integer; const Astring: string);
begin
  FpersonExtraHouseNumber := Astring;
  FpersonExtraHouseNumber_Specified := True;
end;

function Person.personExtraHouseNumber_Specified(Index: Integer): boolean;
begin
  Result := FpersonExtraHouseNumber_Specified;
end;

procedure Person.SetpersonMunicipality(Index: Integer; const Astring: string);
begin
  FpersonMunicipality := Astring;
  FpersonMunicipality_Specified := True;
end;

function Person.personMunicipality_Specified(Index: Integer): boolean;
begin
  Result := FpersonMunicipality_Specified;
end;

procedure Person.SetpersonPlace(Index: Integer; const Astring: string);
begin
  FpersonPlace := Astring;
  FpersonPlace_Specified := True;
end;

function Person.personPlace_Specified(Index: Integer): boolean;
begin
  Result := FpersonPlace_Specified;
end;

procedure Person.SetpersonPostalNumber(Index: Integer; const Astring: string);
begin
  FpersonPostalNumber := Astring;
  FpersonPostalNumber_Specified := True;
end;

function Person.personPostalNumber_Specified(Index: Integer): boolean;
begin
  Result := FpersonPostalNumber_Specified;
end;

procedure Person.SetpersonPostalOffice(Index: Integer; const Astring: string);
begin
  FpersonPostalOffice := Astring;
  FpersonPostalOffice_Specified := True;
end;

function Person.personPostalOffice_Specified(Index: Integer): boolean;
begin
  Result := FpersonPostalOffice_Specified;
end;

procedure Person.SetpersonSpokenLanguages(Index: Integer; const Astring: string);
begin
  FpersonSpokenLanguages := Astring;
  FpersonSpokenLanguages_Specified := True;
end;

function Person.personSpokenLanguages_Specified(Index: Integer): boolean;
begin
  Result := FpersonSpokenLanguages_Specified;
end;

destructor SetSlipEmaRqTp.Destroy;
begin
  System.SysUtils.FreeAndNil(FZNESEK_SLIP);
  System.SysUtils.FreeAndNil(FZNESEK);
  inherited Destroy;
end;

procedure SetSlipEmaRqTp.SetSTEVILKA_KARTICE(Index: Integer; const Astring: string);
begin
  FSTEVILKA_KARTICE := Astring;
  FSTEVILKA_KARTICE_Specified := True;
end;

function SetSlipEmaRqTp.STEVILKA_KARTICE_Specified(Index: Integer): boolean;
begin
  Result := FSTEVILKA_KARTICE_Specified;
end;

procedure SetSlipEmaRqTp.SetSLIP_PRINT(Index: Integer; const Astring: string);
begin
  FSLIP_PRINT := Astring;
  FSLIP_PRINT_Specified := True;
end;

function SetSlipEmaRqTp.SLIP_PRINT_Specified(Index: Integer): boolean;
begin
  Result := FSLIP_PRINT_Specified;
end;

procedure SetSlipEmaRqTp.SetUSPELO(Index: Integer; const Astring: string);
begin
  FUSPELO := Astring;
  FUSPELO_Specified := True;
end;

function SetSlipEmaRqTp.USPELO_Specified(Index: Integer): boolean;
begin
  Result := FUSPELO_Specified;
end;

procedure SetSlipEmaRqTp.SetSLIP_PRINTS(Index: Integer; const Astring: string);
begin
  FSLIP_PRINTS := Astring;
  FSLIP_PRINTS_Specified := True;
end;

function SetSlipEmaRqTp.SLIP_PRINTS_Specified(Index: Integer): boolean;
begin
  Result := FSLIP_PRINTS_Specified;
end;

procedure SetSlipEmaRqTp.SetAVTORIZACIJA(Index: Integer; const Astring: string);
begin
  FAVTORIZACIJA := Astring;
  FAVTORIZACIJA_Specified := True;
end;

function SetSlipEmaRqTp.AVTORIZACIJA_Specified(Index: Integer): boolean;
begin
  Result := FAVTORIZACIJA_Specified;
end;

procedure SetSlipEmaRqTp.SetACQTRANSREF(Index: Integer; const Astring: string);
begin
  FACQTRANSREF := Astring;
  FACQTRANSREF_Specified := True;
end;

function SetSlipEmaRqTp.ACQTRANSREF_Specified(Index: Integer): boolean;
begin
  Result := FACQTRANSREF_Specified;
end;

procedure SetSlipEmaRqTp.SetSTTYPE(Index: Integer; const Astring: string);
begin
  FSTTYPE := Astring;
  FSTTYPE_Specified := True;
end;

function SetSlipEmaRqTp.STTYPE_Specified(Index: Integer): boolean;
begin
  Result := FSTTYPE_Specified;
end;

procedure SetSlipEmaRqTp.SetAPPIDENTIFIER(Index: Integer; const Astring: string);
begin
  FAPPIDENTIFIER := Astring;
  FAPPIDENTIFIER_Specified := True;
end;

function SetSlipEmaRqTp.APPIDENTIFIER_Specified(Index: Integer): boolean;
begin
  Result := FAPPIDENTIFIER_Specified;
end;

procedure SetSlipEmaRqTp.SetAUTHREFERENCE(Index: Integer; const Astring: string);
begin
  FAUTHREFERENCE := Astring;
  FAUTHREFERENCE_Specified := True;
end;

function SetSlipEmaRqTp.AUTHREFERENCE_Specified(Index: Integer): boolean;
begin
  Result := FAUTHREFERENCE_Specified;
end;

procedure SetSlipEmaRqTp.SetAUTHNUMBER(Index: Integer; const Astring: string);
begin
  FAUTHNUMBER := Astring;
  FAUTHNUMBER_Specified := True;
end;

function SetSlipEmaRqTp.AUTHNUMBER_Specified(Index: Integer): boolean;
begin
  Result := FAUTHNUMBER_Specified;
end;

procedure SetSlipEmaRqTp.SetCARDNUMBER(Index: Integer; const Astring: string);
begin
  FCARDNUMBER := Astring;
  FCARDNUMBER_Specified := True;
end;

function SetSlipEmaRqTp.CARDNUMBER_Specified(Index: Integer): boolean;
begin
  Result := FCARDNUMBER_Specified;
end;

procedure SetSlipEmaRqTp.SetACQREFERENCE(Index: Integer; const Astring: string);
begin
  FACQREFERENCE := Astring;
  FACQREFERENCE_Specified := True;
end;

function SetSlipEmaRqTp.ACQREFERENCE_Specified(Index: Integer): boolean;
begin
  Result := FACQREFERENCE_Specified;
end;

destructor OpenedAgentEventsRsTp.Destroy;
var
  I: Integer;
begin
  for I := 0 to System.Length(FPersons)-1 do
    System.SysUtils.FreeAndNil(FPersons[I]);
  System.SetLength(FPersons, 0);
  inherited Destroy;
end;

procedure OpenedAgentEventsRsTp.SetPersons(Index: Integer; const AArrayOfPerson: ArrayOfPerson);
begin
  FPersons := AArrayOfPerson;
  FPersons_Specified := True;
end;

function OpenedAgentEventsRsTp.Persons_Specified(Index: Integer): boolean;
begin
  Result := FPersons_Specified;
end;

destructor NapakaTp.Destroy;
begin
  System.SysUtils.FreeAndNil(FVpisanoDanUra);
  inherited Destroy;
end;

procedure NapakaTp.SetTip(Index: Integer; const Astring: string);
begin
  FTip := Astring;
  FTip_Specified := True;
end;

function NapakaTp.Tip_Specified(Index: Integer): boolean;
begin
  Result := FTip_Specified;
end;

procedure NapakaTp.SetTekst(Index: Integer; const Astring: string);
begin
  FTekst := Astring;
  FTekst_Specified := True;
end;

function NapakaTp.Tekst_Specified(Index: Integer): boolean;
begin
  Result := FTekst_Specified;
end;

procedure GetNapakeRqTp.SetTip(Index: Integer; const Astring: string);
begin
  FTip := Astring;
  FTip_Specified := True;
end;

function GetNapakeRqTp.Tip_Specified(Index: Integer): boolean;
begin
  Result := FTip_Specified;
end;

destructor GetNapakeRsTp.Destroy;
var
  I: Integer;
begin
  for I := 0 to System.Length(FNapake)-1 do
    System.SysUtils.FreeAndNil(FNapake[I]);
  System.SetLength(FNapake, 0);
  inherited Destroy;
end;

procedure GetNapakeRsTp.SetNapake(Index: Integer; const AArrayOfNapakaTp: ArrayOfNapakaTp);
begin
  FNapake := AArrayOfNapakaTp;
  FNapake_Specified := True;
end;

function GetNapakeRsTp.Napake_Specified(Index: Integer): boolean;
begin
  Result := FNapake_Specified;
end;

procedure OnityCommonaccessarea.SetaccessAreaCode(Index: Integer; const Astring: string);
begin
  FaccessAreaCode := Astring;
  FaccessAreaCode_Specified := True;
end;

function OnityCommonaccessarea.accessAreaCode_Specified(Index: Integer): boolean;
begin
  Result := FaccessAreaCode_Specified;
end;

procedure OnityCommonaccessarea.SetaccessAreaDescription(Index: Integer; const Astring: string);
begin
  FaccessAreaDescription := Astring;
  FaccessAreaDescription_Specified := True;
end;

function OnityCommonaccessarea.accessAreaDescription_Specified(Index: Integer): boolean;
begin
  Result := FaccessAreaDescription_Specified;
end;

destructor OnityRequestType.Destroy;
var
  I: Integer;
begin
  for I := 0 to System.Length(FcommonAccessAreas)-1 do
    System.SysUtils.FreeAndNil(FcommonAccessAreas[I]);
  System.SetLength(FcommonAccessAreas, 0);
  inherited Destroy;
end;

procedure OnityRequestType.Setencoder(Index: Integer; const Astring: string);
begin
  Fencoder := Astring;
  Fencoder_Specified := True;
end;

function OnityRequestType.encoder_Specified(Index: Integer): boolean;
begin
  Result := Fencoder_Specified;
end;

procedure OnityRequestType.SetkeyType(Index: Integer; const Astring: string);
begin
  FkeyType := Astring;
  FkeyType_Specified := True;
end;

function OnityRequestType.keyType_Specified(Index: Integer): boolean;
begin
  Result := FkeyType_Specified;
end;

procedure OnityRequestType.Setcard5erialNumbers(Index: Integer; const Astring: string);
begin
  Fcard5erialNumbers := Astring;
  Fcard5erialNumbers_Specified := True;
end;

function OnityRequestType.card5erialNumbers_Specified(Index: Integer): boolean;
begin
  Result := Fcard5erialNumbers_Specified;
end;

procedure OnityRequestType.SetkeyRequestor(Index: Integer; const Astring: string);
begin
  FkeyRequestor := Astring;
  FkeyRequestor_Specified := True;
end;

function OnityRequestType.keyRequestor_Specified(Index: Integer): boolean;
begin
  Result := FkeyRequestor_Specified;
end;

procedure OnityRequestType.SetkeyFormat(Index: Integer; const Astring: string);
begin
  FkeyFormat := Astring;
  FkeyFormat_Specified := True;
end;

function OnityRequestType.keyFormat_Specified(Index: Integer): boolean;
begin
  Result := FkeyFormat_Specified;
end;

procedure OnityRequestType.SetcardType(Index: Integer; const Astring: string);
begin
  FcardType := Astring;
  FcardType_Specified := True;
end;

function OnityRequestType.cardType_Specified(Index: Integer): boolean;
begin
  Result := FcardType_Specified;
end;

procedure OnityRequestType.SetroomNumber(Index: Integer; const Astring: string);
begin
  FroomNumber := Astring;
  FroomNumber_Specified := True;
end;

function OnityRequestType.roomNumber_Specified(Index: Integer): boolean;
begin
  Result := FroomNumber_Specified;
end;

procedure OnityRequestType.SetroomType(Index: Integer; const Astring: string);
begin
  FroomType := Astring;
  FroomType_Specified := True;
end;

function OnityRequestType.roomType_Specified(Index: Integer): boolean;
begin
  Result := FroomType_Specified;
end;

procedure OnityRequestType.SetadditionalRooms(Index: Integer; const AArrayOfString: ArrayOfString);
begin
  FadditionalRooms := AArrayOfString;
  FadditionalRooms_Specified := True;
end;

function OnityRequestType.additionalRooms_Specified(Index: Integer): boolean;
begin
  Result := FadditionalRooms_Specified;
end;

procedure OnityRequestType.SetcommonAccessAreas(Index: Integer; const AArrayOfOnityCommonaccessarea: ArrayOfOnityCommonaccessarea);
begin
  FcommonAccessAreas := AArrayOfOnityCommonaccessarea;
  FcommonAccessAreas_Specified := True;
end;

function OnityRequestType.commonAccessAreas_Specified(Index: Integer): boolean;
begin
  Result := FcommonAccessAreas_Specified;
end;

procedure OnityRequestType.SetaccountIdentifier(Index: Integer; const Astring: string);
begin
  FaccountIdentifier := Astring;
  FaccountIdentifier_Specified := True;
end;

function OnityRequestType.accountIdentifier_Specified(Index: Integer): boolean;
begin
  Result := FaccountIdentifier_Specified;
end;

procedure OnityRequestType.SetkeyCreationTime(Index: Integer; const Astring: string);
begin
  FkeyCreationTime := Astring;
  FkeyCreationTime_Specified := True;
end;

function OnityRequestType.keyCreationTime_Specified(Index: Integer): boolean;
begin
  Result := FkeyCreationTime_Specified;
end;

procedure OnityRequestType.SetkeyExpirationTime(Index: Integer; const Astring: string);
begin
  FkeyExpirationTime := Astring;
  FkeyExpirationTime_Specified := True;
end;

function OnityRequestType.keyExpirationTime_Specified(Index: Integer): boolean;
begin
  Result := FkeyExpirationTime_Specified;
end;

procedure OnityRequestType.SetkeyStartTime(Index: Integer; const Astring: string);
begin
  FkeyStartTime := Astring;
  FkeyStartTime_Specified := True;
end;

function OnityRequestType.keyStartTime_Specified(Index: Integer): boolean;
begin
  Result := FkeyStartTime_Specified;
end;

procedure OnityRequestType.Settrack1Data(Index: Integer; const Astring: string);
begin
  Ftrack1Data := Astring;
  Ftrack1Data_Specified := True;
end;

function OnityRequestType.track1Data_Specified(Index: Integer): boolean;
begin
  Result := Ftrack1Data_Specified;
end;

procedure OnityRequestType.Settrack2Data(Index: Integer; const Astring: string);
begin
  Ftrack2Data := Astring;
  Ftrack2Data_Specified := True;
end;

function OnityRequestType.track2Data_Specified(Index: Integer): boolean;
begin
  Result := Ftrack2Data_Specified;
end;

procedure OnityRequestType.SethotelCode(Index: Integer; const Astring: string);
begin
  FhotelCode := Astring;
  FhotelCode_Specified := True;
end;

function OnityRequestType.hotelCode_Specified(Index: Integer): boolean;
begin
  Result := FhotelCode_Specified;
end;

procedure OnityRequestType.SetconfirmationNumber(Index: Integer; const Astring: string);
begin
  FconfirmationNumber := Astring;
  FconfirmationNumber_Specified := True;
end;

function OnityRequestType.confirmationNumber_Specified(Index: Integer): boolean;
begin
  Result := FconfirmationNumber_Specified;
end;

procedure OnityRequestType.SetdigitalKeyPayload(Index: Integer; const Astring: string);
begin
  FdigitalKeyPayload := Astring;
  FdigitalKeyPayload_Specified := True;
end;

function OnityRequestType.digitalKeyPayload_Specified(Index: Integer): boolean;
begin
  Result := FdigitalKeyPayload_Specified;
end;

destructor ApiResponseType.Destroy;
var
  I: Integer;
begin
  for I := 0 to System.Length(FdoorOperations)-1 do
    System.SysUtils.FreeAndNil(FdoorOperations[I]);
  System.SetLength(FdoorOperations, 0);
  inherited Destroy;
end;

procedure ApiResponseType.SetcardHolder(Index: Integer; const Astring: string);
begin
  FcardHolder := Astring;
  FcardHolder_Specified := True;
end;

function ApiResponseType.cardHolder_Specified(Index: Integer): boolean;
begin
  Result := FcardHolder_Specified;
end;

procedure ApiResponseType.Setcreated(Index: Integer; const Astring: string);
begin
  Fcreated := Astring;
  Fcreated_Specified := True;
end;

function ApiResponseType.created_Specified(Index: Integer): boolean;
begin
  Result := Fcreated_Specified;
end;

procedure ApiResponseType.Setjoiners(Index: Integer; const AArrayOfString: ArrayOfString);
begin
  Fjoiners := AArrayOfString;
  Fjoiners_Specified := True;
end;

function ApiResponseType.joiners_Specified(Index: Integer): boolean;
begin
  Result := Fjoiners_Specified;
end;

procedure ApiResponseType.SetdoorOperations(Index: Integer; const AArrayOfApiSubType: ArrayOfApiSubType);
begin
  FdoorOperations := AArrayOfApiSubType;
  FdoorOperations_Specified := True;
end;

function ApiResponseType.doorOperations_Specified(Index: Integer): boolean;
begin
  Result := FdoorOperations_Specified;
end;

procedure ApiResponseType.SetexpireTime(Index: Integer; const Astring: string);
begin
  FexpireTime := Astring;
  FexpireTime_Specified := True;
end;

function ApiResponseType.expireTime_Specified(Index: Integer): boolean;
begin
  Result := FexpireTime_Specified;
end;

procedure ApiResponseType.Setformat(Index: Integer; const Astring: string);
begin
  Fformat := Astring;
  Fformat_Specified := True;
end;

function ApiResponseType.format_Specified(Index: Integer): boolean;
begin
  Result := Fformat_Specified;
end;

procedure ApiResponseType.Setid(Index: Integer; const Astring: string);
begin
  Fid := Astring;
  Fid_Specified := True;
end;

function ApiResponseType.id_Specified(Index: Integer): boolean;
begin
  Result := Fid_Specified;
end;

procedure ApiResponseType.SetserialNumbers(Index: Integer; const AArrayOfString: ArrayOfString);
begin
  FserialNumbers := AArrayOfString;
  FserialNumbers_Specified := True;
end;

function ApiResponseType.serialNumbers_Specified(Index: Integer): boolean;
begin
  Result := FserialNumbers_Specified;
end;

procedure ApiResponseType.SetstartTime(Index: Integer; const Astring: string);
begin
  FstartTime := Astring;
  FstartTime_Specified := True;
end;

function ApiResponseType.startTime_Specified(Index: Integer): boolean;
begin
  Result := FstartTime_Specified;
end;

procedure ApiResponseType.Settrack2(Index: Integer; const Astring: string);
begin
  Ftrack2 := Astring;
  Ftrack2_Specified := True;
end;

function ApiResponseType.track2_Specified(Index: Integer): boolean;
begin
  Result := Ftrack2_Specified;
end;

procedure ByteArrayRsTp.SetBytes(Index: Integer; const ATByteSOAPArray: TByteSOAPArray);
begin
  FBytes := ATByteSOAPArray;
  FBytes_Specified := True;
end;

function ByteArrayRsTp.Bytes_Specified(Index: Integer): boolean;
begin
  Result := FBytes_Specified;
end;

procedure ApiSubType.Setoperation(Index: Integer; const Astring: string);
begin
  Foperation := Astring;
  Foperation_Specified := True;
end;

function ApiSubType.operation_Specified(Index: Integer): boolean;
begin
  Result := Foperation_Specified;
end;

procedure ApiSubType.Setdoors(Index: Integer; const AArrayOfString: ArrayOfString);
begin
  Fdoors := AArrayOfString;
  Fdoors_Specified := True;
end;

function ApiSubType.doors_Specified(Index: Integer): boolean;
begin
  Result := Fdoors_Specified;
end;

procedure ApiSubType.SetdoorGroups(Index: Integer; const AArrayOfString: ArrayOfString);
begin
  FdoorGroups := AArrayOfString;
  FdoorGroups_Specified := True;
end;

function ApiSubType.doorGroups_Specified(Index: Integer): boolean;
begin
  Result := FdoorGroups_Specified;
end;

procedure DepositStandardIIRsTp.SetStevilkaDokumenta(Index: Integer; const Astring: string);
begin
  FStevilkaDokumenta := Astring;
  FStevilkaDokumenta_Specified := True;
end;

function DepositStandardIIRsTp.StevilkaDokumenta_Specified(Index: Integer): boolean;
begin
  Result := FStevilkaDokumenta_Specified;
end;

procedure DepositStandardIIRsTp.SetNapake(Index: Integer; const AArrayOfString: ArrayOfString);
begin
  FNapake := AArrayOfString;
  FNapake_Specified := True;
end;

function DepositStandardIIRsTp.Napake_Specified(Index: Integer): boolean;
begin
  Result := FNapake_Specified;
end;

procedure XsdNapakeZavObracunRsTp.SetNapake(Index: Integer; const AArrayOfString: ArrayOfString);
begin
  FNapake := AArrayOfString;
  FNapake_Specified := True;
end;

function XsdNapakeZavObracunRsTp.Napake_Specified(Index: Integer): boolean;
begin
  Result := FNapake_Specified;
end;

destructor VisiRsTp.Destroy;
begin
  System.SysUtils.FreeAndNil(FApiResponse);
  inherited Destroy;
end;

procedure VisiRsTp.SetApiResponse(Index: Integer; const AApiResponseType: ApiResponseType);
begin
  FApiResponse := AApiResponseType;
  FApiResponse_Specified := True;
end;

function VisiRsTp.ApiResponse_Specified(Index: Integer): boolean;
begin
  Result := FApiResponse_Specified;
end;

procedure OsebaTokenRsTp.Setmodel(Index: Integer; const Astring: string);
begin
  Fmodel := Astring;
  Fmodel_Specified := True;
end;

function OsebaTokenRsTp.model_Specified(Index: Integer): boolean;
begin
  Result := Fmodel_Specified;
end;

procedure OsebaTokenRsTp.Setnaziv(Index: Integer; const Astring: string);
begin
  Fnaziv := Astring;
  Fnaziv_Specified := True;
end;

function OsebaTokenRsTp.naziv_Specified(Index: Integer): boolean;
begin
  Result := Fnaziv_Specified;
end;

procedure OsebaTokenRsTp.Settoken(Index: Integer; const Astring: string);
begin
  Ftoken := Astring;
  Ftoken_Specified := True;
end;

function OsebaTokenRsTp.token_Specified(Index: Integer): boolean;
begin
  Result := Ftoken_Specified;
end;

procedure OsebaTokenRsTp.Setpin(Index: Integer; const Astring: string);
begin
  Fpin := Astring;
  Fpin_Specified := True;
end;

function OsebaTokenRsTp.pin_Specified(Index: Integer): boolean;
begin
  Result := Fpin_Specified;
end;

procedure OsebaTokenRsTp.Setopozorilo(Index: Integer; const Astring: string);
begin
  Fopozorilo := Astring;
  Fopozorilo_Specified := True;
end;

function OsebaTokenRsTp.opozorilo_Specified(Index: Integer): boolean;
begin
  Result := Fopozorilo_Specified;
end;

destructor GetLastRsTp.Destroy;
begin
  System.SysUtils.FreeAndNil(FLastCallDateTime);
  inherited Destroy;
end;

procedure GetLastRsTp.SetPhoneNumber(Index: Integer; const Astring: string);
begin
  FPhoneNumber := Astring;
  FPhoneNumber_Specified := True;
end;

function GetLastRsTp.PhoneNumber_Specified(Index: Integer): boolean;
begin
  Result := FPhoneNumber_Specified;
end;

procedure GetLastRsTp.SetMessage_(Index: Integer; const Astring: string);
begin
  FMessage_ := Astring;
  FMessage__Specified := True;
end;

function GetLastRsTp.Message__Specified(Index: Integer): boolean;
begin
  Result := FMessage__Specified;
end;

procedure GetLastRsTp.SetROSGostId(Index: Integer; const Astring: string);
begin
  FROSGostId := Astring;
  FROSGostId_Specified := True;
end;

function GetLastRsTp.ROSGostId_Specified(Index: Integer): boolean;
begin
  Result := FROSGostId_Specified;
end;

procedure GetLastRsTp.SetSalesforceID(Index: Integer; const Astring: string);
begin
  FSalesforceID := Astring;
  FSalesforceID_Specified := True;
end;

function GetLastRsTp.SalesforceID_Specified(Index: Integer): boolean;
begin
  Result := FSalesforceID_Specified;
end;

procedure AttachmentTp.SetName_(Index: Integer; const Astring: string);
begin
  FName_ := Astring;
  FName__Specified := True;
end;

function AttachmentTp.Name__Specified(Index: Integer): boolean;
begin
  Result := FName__Specified;
end;

procedure AttachmentTp.SetMediaType(Index: Integer; const Astring: string);
begin
  FMediaType := Astring;
  FMediaType_Specified := True;
end;

function AttachmentTp.MediaType_Specified(Index: Integer): boolean;
begin
  Result := FMediaType_Specified;
end;

procedure AttachmentTp.SetContent(Index: Integer; const ATByteSOAPArray: TByteSOAPArray);
begin
  FContent := ATByteSOAPArray;
  FContent_Specified := True;
end;

function AttachmentTp.Content_Specified(Index: Integer): boolean;
begin
  Result := FContent_Specified;
end;

destructor UpnNalog.Destroy;
begin
  System.SysUtils.FreeAndNil(FZnesek_A37);
  System.SysUtils.FreeAndNil(FDatumPlacila_A38);
  System.SysUtils.FreeAndNil(FRokPlacila_A45);
  inherited Destroy;
end;

procedure UpnNalog.SetIbanPlacnika_A22(Index: Integer; const Astring: string);
begin
  FIbanPlacnika_A22 := Astring;
  FIbanPlacnika_A22_Specified := True;
end;

function UpnNalog.IbanPlacnika_A22_Specified(Index: Integer): boolean;
begin
  Result := FIbanPlacnika_A22_Specified;
end;

procedure UpnNalog.SetReferencaPlacnika_A26(Index: Integer; const Astring: string);
begin
  FReferencaPlacnika_A26 := Astring;
  FReferencaPlacnika_A26_Specified := True;
end;

function UpnNalog.ReferencaPlacnika_A26_Specified(Index: Integer): boolean;
begin
  Result := FReferencaPlacnika_A26_Specified;
end;

procedure UpnNalog.SetReferencaPlacnika_A27(Index: Integer; const Astring: string);
begin
  FReferencaPlacnika_A27 := Astring;
  FReferencaPlacnika_A27_Specified := True;
end;

function UpnNalog.ReferencaPlacnika_A27_Specified(Index: Integer): boolean;
begin
  Result := FReferencaPlacnika_A27_Specified;
end;

procedure UpnNalog.SetImePlacnika_A30(Index: Integer; const Astring: string);
begin
  FImePlacnika_A30 := Astring;
  FImePlacnika_A30_Specified := True;
end;

function UpnNalog.ImePlacnika_A30_Specified(Index: Integer): boolean;
begin
  Result := FImePlacnika_A30_Specified;
end;

procedure UpnNalog.SetUlicaPlacnika_A31(Index: Integer; const Astring: string);
begin
  FUlicaPlacnika_A31 := Astring;
  FUlicaPlacnika_A31_Specified := True;
end;

function UpnNalog.UlicaPlacnika_A31_Specified(Index: Integer): boolean;
begin
  Result := FUlicaPlacnika_A31_Specified;
end;

procedure UpnNalog.SetKrajPlacnika_A32(Index: Integer; const Astring: string);
begin
  FKrajPlacnika_A32 := Astring;
  FKrajPlacnika_A32_Specified := True;
end;

function UpnNalog.KrajPlacnika_A32_Specified(Index: Integer): boolean;
begin
  Result := FKrajPlacnika_A32_Specified;
end;

procedure UpnNalog.SetKodaNamena_A43(Index: Integer; const Astring: string);
begin
  FKodaNamena_A43 := Astring;
  FKodaNamena_A43_Specified := True;
end;

function UpnNalog.KodaNamena_A43_Specified(Index: Integer): boolean;
begin
  Result := FKodaNamena_A43_Specified;
end;

procedure UpnNalog.SetNamenPlacila_A44(Index: Integer; const Astring: string);
begin
  FNamenPlacila_A44 := Astring;
  FNamenPlacila_A44_Specified := True;
end;

function UpnNalog.NamenPlacila_A44_Specified(Index: Integer): boolean;
begin
  Result := FNamenPlacila_A44_Specified;
end;

procedure UpnNalog.SetIbanPrejemnika_A47(Index: Integer; const Astring: string);
begin
  FIbanPrejemnika_A47 := Astring;
  FIbanPrejemnika_A47_Specified := True;
end;

function UpnNalog.IbanPrejemnika_A47_Specified(Index: Integer): boolean;
begin
  Result := FIbanPrejemnika_A47_Specified;
end;

procedure UpnNalog.SetReferencaPrejemnika_A50(Index: Integer; const Astring: string);
begin
  FReferencaPrejemnika_A50 := Astring;
  FReferencaPrejemnika_A50_Specified := True;
end;

function UpnNalog.ReferencaPrejemnika_A50_Specified(Index: Integer): boolean;
begin
  Result := FReferencaPrejemnika_A50_Specified;
end;

procedure UpnNalog.SetReferencaPrejemnika_A51(Index: Integer; const Astring: string);
begin
  FReferencaPrejemnika_A51 := Astring;
  FReferencaPrejemnika_A51_Specified := True;
end;

function UpnNalog.ReferencaPrejemnika_A51_Specified(Index: Integer): boolean;
begin
  Result := FReferencaPrejemnika_A51_Specified;
end;

procedure UpnNalog.SetImePrejemnika_A54(Index: Integer; const Astring: string);
begin
  FImePrejemnika_A54 := Astring;
  FImePrejemnika_A54_Specified := True;
end;

function UpnNalog.ImePrejemnika_A54_Specified(Index: Integer): boolean;
begin
  Result := FImePrejemnika_A54_Specified;
end;

procedure UpnNalog.SetUlicaPrejemnika_A55(Index: Integer; const Astring: string);
begin
  FUlicaPrejemnika_A55 := Astring;
  FUlicaPrejemnika_A55_Specified := True;
end;

function UpnNalog.UlicaPrejemnika_A55_Specified(Index: Integer): boolean;
begin
  Result := FUlicaPrejemnika_A55_Specified;
end;

procedure UpnNalog.SetKrajPrejemnika_A56(Index: Integer; const Astring: string);
begin
  FKrajPrejemnika_A56 := Astring;
  FKrajPrejemnika_A56_Specified := True;
end;

function UpnNalog.KrajPrejemnika_A56_Specified(Index: Integer): boolean;
begin
  Result := FKrajPrejemnika_A56_Specified;
end;

procedure UpnQrKodaIzNizaRsTp.SetKoda(Index: Integer; const ATByteSOAPArray: TByteSOAPArray);
begin
  FKoda := ATByteSOAPArray;
  FKoda_Specified := True;
end;

function UpnQrKodaIzNizaRsTp.Koda_Specified(Index: Integer): boolean;
begin
  Result := FKoda_Specified;
end;

procedure TensorReservationTp.Setreservation(Index: Integer; const Astring: string);
begin
  Freservation := Astring;
  Freservation_Specified := True;
end;

function TensorReservationTp.reservation_Specified(Index: Integer): boolean;
begin
  Result := Freservation_Specified;
end;

procedure TensorReservationTp.Setregistration_numbers(Index: Integer; const AArrayOfString: ArrayOfString);
begin
  Fregistration_numbers := AArrayOfString;
  Fregistration_numbers_Specified := True;
end;

function TensorReservationTp.registration_numbers_Specified(Index: Integer): boolean;
begin
  Result := Fregistration_numbers_Specified;
end;

procedure TensorReservationTp.Setrestriction_start_time(Index: Integer; const Astring: string);
begin
  Frestriction_start_time := Astring;
  Frestriction_start_time_Specified := True;
end;

function TensorReservationTp.restriction_start_time_Specified(Index: Integer): boolean;
begin
  Result := Frestriction_start_time_Specified;
end;

procedure TensorReservationTp.Setrestriction_end_time(Index: Integer; const Astring: string);
begin
  Frestriction_end_time := Astring;
  Frestriction_end_time_Specified := True;
end;

function TensorReservationTp.restriction_end_time_Specified(Index: Integer): boolean;
begin
  Result := Frestriction_end_time_Specified;
end;

procedure TensorReservationTp.Setlocation(Index: Integer; const Astring: string);
begin
  Flocation := Astring;
  Flocation_Specified := True;
end;

function TensorReservationTp.location_Specified(Index: Integer): boolean;
begin
  Result := Flocation_Specified;
end;

initialization
  { Service1Soap }
  InvRegistry.RegisterInterface(TypeInfo(Service1Soap), 'http://ros.si/mh', '');
  InvRegistry.RegisterDefaultSOAPAction(TypeInfo(Service1Soap), 'http://ros.si/mh/%operationName%');
  InvRegistry.RegisterInvokeOptions(TypeInfo(Service1Soap), ioDocument);
  { Service1Soap.AlternetCreate }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'AlternetCreate', '',
                                 '[ReturnName="AlternetCreateResult"]', IS_OPTN);
  { Service1Soap.BoniIzdaja }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'BoniIzdaja', '',
                                 '[ReturnName="BoniIzdajaResult"]', IS_OPTN);
  { Service1Soap.BoniGetReport }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'BoniGetReport', '',
                                 '[ReturnName="BoniGetReportResult"]', IS_OPTN);
  { Service1Soap.BoniSaldo }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'BoniSaldo', '',
                                 '[ReturnName="BoniSaldoResult"]', IS_OPTN);
  { Service1Soap.BoniKnjizi }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'BoniKnjizi', '',
                                 '[ReturnName="BoniKnjiziResult"]', IS_OPTN);
  { Service1Soap.DsGetPdf }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'DsGetPdf', '',
                                 '[ReturnName="DsGetPdfResult"]', IS_OPTN);
  { Service1Soap.DsSendMail }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'DsSendMail', '',
                                 '[ReturnName="DsSendMailResult"]', IS_OPTN);
  { Service1Soap.DsSendBizbox }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'DsSendBizbox', '',
                                 '[ReturnName="DsSendBizboxResult"]', IS_OPTN);
  { Service1Soap.DsBizboxPovratniceF }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'DsBizboxPovratniceF', '',
                                 '[ReturnName="DsBizboxPovratniceFResult"]', IS_OPTN);
  { Service1Soap.DsGetLive }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'DsGetLive', '',
                                 '[ReturnName="DsGetLiveResult"]', IS_OPTN);
  { Service1Soap.DragonGetPricelist }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'DragonGetPricelist', '',
                                 '[ReturnName="DragonGetPricelistResult"]', IS_OPTN);
  { Service1Soap.DragonGetTimeTable }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'DragonGetTimeTable', '',
                                 '[ReturnName="DragonGetTimeTableResult"]', IS_OPTN);
  { Service1Soap.DragonSetReservation }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'DragonSetReservation', '',
                                 '[ReturnName="DragonSetReservationResult"]', IS_OPTN);
  { Service1Soap.DragonCancelReservation }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'DragonCancelReservation', '',
                                 '[ReturnName="DragonCancelReservationResult"]', IS_OPTN);
  { Service1Soap.FacilitySiReservation }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'FacilitySiReservation', '',
                                 '[ReturnName="FacilitySiReservationResult"]', IS_OPTN);
  { Service1Soap.FacilitySiRoomStatus }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'FacilitySiRoomStatus', '',
                                 '[ReturnName="FacilitySiRoomStatusResult"]', IS_OPTN);
  InvRegistry.RegisterParamInfo(TypeInfo(Service1Soap), 'FacilitySiRoomStatus', 'rq', '',
                                '[ArrayItemName="RoomStatusTp"]');
  { Service1Soap.HisTbBalance }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'HisTbBalance', '',
                                 '[ReturnName="HisTbBalanceResult"]', IS_OPTN);
  InvRegistry.RegisterParamInfo(TypeInfo(Service1Soap), 'HisTbBalance', 'name_', 'name', '');
  { Service1Soap.HisTbDocumentValidate }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'HisTbDocumentValidate', '',
                                 '[ReturnName="HisTbDocumentValidateResult"]', IS_OPTN);
  InvRegistry.RegisterParamInfo(TypeInfo(Service1Soap), 'HisTbDocumentValidate', 'refund', '',
                                '[ArrayItemName="RefundDetailsType"]');
  { Service1Soap.HisTbDocumentDeposit }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'HisTbDocumentDeposit', '',
                                 '[ReturnName="HisTbDocumentDepositResult"]', IS_OPTN);
  InvRegistry.RegisterParamInfo(TypeInfo(Service1Soap), 'HisTbDocumentDeposit', 'refund', '',
                                '[ArrayItemName="RefundDetailsType"]');
  { Service1Soap.HisTbDocumentStorno }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'HisTbDocumentStorno', '',
                                 '[ReturnName="HisTbDocumentStornoResult"]', IS_OPTN);
  InvRegistry.RegisterParamInfo(TypeInfo(Service1Soap), 'HisTbDocumentStorno', 'doc', '',
                                '[Namespace="http://edavki.durs.si/Documents/Schemas/NF_Storno_1.xsd"]');
  { Service1Soap.HisUvozPlacil }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'HisUvozPlacil', '',
                                 '[ReturnName="HisUvozPlacilResult"]', IS_OPTN);
  { Service1Soap.HisEUvozPlacil2Nav }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'HisEUvozPlacil2Nav', '',
                                 '[ReturnName="HisEUvozPlacil2NavResult"]', IS_OPTN);
  { Service1Soap.HisTb21Balance }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'HisTb21Balance', '',
                                 '[ReturnName="HisTb21BalanceResult"]', IS_OPTN);
  InvRegistry.RegisterParamInfo(TypeInfo(Service1Soap), 'HisTb21Balance', 'name_', 'name', '');
  { Service1Soap.HisTb21DocumentValidate }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'HisTb21DocumentValidate', '',
                                 '[ReturnName="HisTb21DocumentValidateResult"]', IS_OPTN);
  InvRegistry.RegisterParamInfo(TypeInfo(Service1Soap), 'HisTb21DocumentValidate', 'refund', '',
                                '[ArrayItemName="RefundDetailsType"]');
  InvRegistry.RegisterParamInfo(TypeInfo(Service1Soap), 'HisTb21DocumentValidate', 'refund21', '',
                                '[ArrayItemName="Bon21RefundDetailsType"]');
  { Service1Soap.HisTb21DocumentDeposit }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'HisTb21DocumentDeposit', '',
                                 '[ReturnName="HisTb21DocumentDepositResult"]', IS_OPTN);
  InvRegistry.RegisterParamInfo(TypeInfo(Service1Soap), 'HisTb21DocumentDeposit', 'refund', '',
                                '[ArrayItemName="RefundDetailsType"]');
  InvRegistry.RegisterParamInfo(TypeInfo(Service1Soap), 'HisTb21DocumentDeposit', 'refund21', '',
                                '[ArrayItemName="Bon21RefundDetailsType"]');
  { Service1Soap.HisTb21DocumentStorno }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'HisTb21DocumentStorno', '',
                                 '[ReturnName="HisTb21DocumentStornoResult"]', IS_OPTN);
  InvRegistry.RegisterParamInfo(TypeInfo(Service1Soap), 'HisTb21DocumentStorno', 'doc', '',
                                '[Namespace="http://edavki.durs.si/Documents/Schemas/NF_Storno_1.xsd"]');
  { Service1Soap.HisTb21DocumentDownload }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'HisTb21DocumentDownload', '',
                                 '[ReturnName="HisTb21DocumentDownloadResult"]', IS_OPTN);
  { Service1Soap.PosPrinterTestPrint }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'PosPrinterTestPrint', '',
                                 '[ReturnName="PosPrinterTestPrintResult"]', IS_OPTN);
  { Service1Soap.KioskAkcija }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'KioskAkcija', '',
                                 '[ReturnName="KioskAkcijaResult"]', IS_OPTN);
  { Service1Soap.KioskLoadHtml }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'KioskLoadHtml', '',
                                 '[ReturnName="KioskLoadHtmlResult"]', IS_OPTN);
  InvRegistry.RegisterParamInfo(TypeInfo(Service1Soap), 'KioskLoadHtml', 'opcije', '',
                                '[ArrayItemName="string"]');
  { Service1Soap.KioskGetFile }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'KioskGetFile', '',
                                 '[ReturnName="KioskGetFileResult"]', IS_OPTN);
  { Service1Soap.GetProCentricXml }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'GetProCentricXml', '',
                                 '[ReturnName="GetProCentricXmlResult"]', IS_OPTN);
  { Service1Soap.NotifyTV }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'NotifyTV', '',
                                 '[ReturnName="NotifyTVResult"]', IS_OPTN);
  { Service1Soap.MbillsSale }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'MbillsSale', '',
                                 '[ReturnName="MbillsSaleResult"]', IS_OPTN);
  { Service1Soap.MbillsGetStatus }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'MbillsGetStatus', '',
                                 '[ReturnName="MbillsGetStatusResult"]', IS_OPTN);
  { Service1Soap.MbillsFurs }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'MbillsFurs', '',
                                 '[ReturnName="MbillsFursResult"]', IS_OPTN);
  { Service1Soap.MbillsRefund }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'MbillsRefund', '',
                                 '[ReturnName="MbillsRefundResult"]', IS_OPTN);
  { Service1Soap.MinLikUpdateDMSDocStatus }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'MinLikUpdateDMSDocStatus', '',
                                 '[ReturnName="MinLikUpdateDMSDocStatusResult"]', IS_OPTN);
  { Service1Soap.MonetaGetToken }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'MonetaGetToken', '',
                                 '[ReturnName="MonetaGetTokenResult"]', IS_OPTN);
  { Service1Soap.MonetaCancelTransaction }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'MonetaCancelTransaction', '',
                                 '[ReturnName="MonetaCancelTransactionResult"]', IS_OPTN);
  { Service1Soap.MonetaGetTransactionStatus }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'MonetaGetTransactionStatus', '',
                                 '[ReturnName="MonetaGetTransactionStatusResult"]', IS_OPTN);
  { Service1Soap.MonetaReverse }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'MonetaReverse', '',
                                 '[ReturnName="MonetaReverseResult"]', IS_OPTN);
  { Service1Soap.MonitorWrite }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'MonitorWrite', '',
                                 '[ReturnName="MonitorWriteResult"]', IS_OPTN);
  { Service1Soap.MonitorGetNapake }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'MonitorGetNapake', '',
                                 '[ReturnName="MonitorGetNapakeResult"]', IS_OPTN);
  { Service1Soap.MonitorClrNapaka }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'MonitorClrNapaka', '',
                                 '[ReturnName="MonitorClrNapakaResult"]', IS_OPTN);
  { Service1Soap.NarocGetXml }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'NarocGetXml', '',
                                 '[ReturnName="NarocGetXmlResult"]', IS_OPTN);
  { Service1Soap.NarocGetPdf }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'NarocGetPdf', '',
                                 '[ReturnName="NarocGetPdfResult"]', IS_OPTN);
  { Service1Soap.NarocSendMail2 }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'NarocSendMail2', '',
                                 '[ReturnName="NarocSendMail2Result"]', IS_OPTN);
  { Service1Soap.NarocSendMail }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'NarocSendMail', '',
                                 '[ReturnName="NarocSendMailResult"]', IS_OPTN);
  { Service1Soap.NarocSendBizbox }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'NarocSendBizbox', '',
                                 '[ReturnName="NarocSendBizboxResult"]', IS_OPTN);
  { Service1Soap.NarocGetXml_2 }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'NarocGetXml_2', '',
                                 '[ReturnName="NarocGetXml_2Result"]', IS_OPTN);
  { Service1Soap.NarocGetPdf_2 }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'NarocGetPdf_2', '',
                                 '[ReturnName="NarocGetPdf_2Result"]', IS_OPTN);
  { Service1Soap.NarocSendMail2_2 }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'NarocSendMail2_2', '',
                                 '[ReturnName="NarocSendMail2_2Result"]', IS_OPTN);
  { Service1Soap.NarocSendMail_2 }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'NarocSendMail_2', '',
                                 '[ReturnName="NarocSendMail_2Result"]', IS_OPTN);
  { Service1Soap.NarocSendBizbox_2 }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'NarocSendBizbox_2', '',
                                 '[ReturnName="NarocSendBizbox_2Result"]', IS_OPTN);
  { Service1Soap.NarocPoberiPovratnice }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'NarocPoberiPovratnice', '',
                                 '[ReturnName="NarocPoberiPovratniceResult"]', IS_OPTN);
  { Service1Soap.NarocPoberiPotrditve }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'NarocPoberiPotrditve', '',
                                 '[ReturnName="NarocPoberiPotrditveResult"]', IS_OPTN);
  { Service1Soap.NarocObdelajPotrditev }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'NarocObdelajPotrditev', '',
                                 '[ReturnName="NarocObdelajPotrditevResult"]', IS_OPTN);
  { Service1Soap.OnityHealth }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'OnityHealth', '',
                                 '[ReturnName="OnityHealthResult"]', IS_OPTN);
  { Service1Soap.OnityNew }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'OnityNew', '',
                                 '[ReturnName="OnityNewResult"]', IS_OPTN);
  InvRegistry.RegisterParamInfo(TypeInfo(Service1Soap), 'OnityNew', 'additionalRooms', '',
                                '[ArrayItemName="string"]');
  { Service1Soap.OnityRead }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'OnityRead', '',
                                 '[ReturnName="OnityReadResult"]', IS_OPTN);
  { Service1Soap.OnityCopy }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'OnityCopy', '',
                                 '[ReturnName="OnityCopyResult"]', IS_OPTN);
  InvRegistry.RegisterParamInfo(TypeInfo(Service1Soap), 'OnityCopy', 'additionalRooms', '',
                                '[ArrayItemName="string"]');
  { Service1Soap.PalisadaReservation }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'PalisadaReservation', '',
                                 '[ReturnName="PalisadaReservationResult"]', IS_OPTN);
  { Service1Soap.PalisadaDelete }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'PalisadaDelete', '',
                                 '[ReturnName="PalisadaDeleteResult"]', IS_OPTN);
  { Service1Soap.PayRRefund }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'PayRRefund', '',
                                 '[ReturnName="PayRRefundResult"]', IS_OPTN);
  { Service1Soap.PushPopisByPopisId }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'PushPopisByPopisId', '',
                                 '[ReturnName="PushPopisByPopisIdResult"]', IS_OPTN);
  { Service1Soap.RcgOpenedAgentEvents }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'RcgOpenedAgentEvents', '',
                                 '[ReturnName="RcgOpenedAgentEventsResult"]', IS_OPTN);
  { Service1Soap.RcgSetRosId }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'RcgSetRosId', '',
                                 '[ReturnName="RcgSetRosIdResult"]', IS_OPTN);
  { Service1Soap.RcpShraniCert }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'RcpShraniCert', '',
                                 '[ReturnName="RcpShraniCertResult"]', IS_OPTN);
  { Service1Soap.RcpSetSlipEma }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'RcpSetSlipEma', '',
                                 '[ReturnName="RcpSetSlipEmaResult"]', IS_OPTN);
  { Service1Soap.SfGetLast }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'SfGetLast', '',
                                 '[ReturnName="SfGetLastResult"]', IS_OPTN);
  { Service1Soap.Six2CreateTerminal }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'Six2CreateTerminal', '',
                                 '[ReturnName="Six2CreateTerminalResult"]', IS_OPTN);
  { Service1Soap.Six2Connect }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'Six2Connect', '',
                                 '[ReturnName="Six2ConnectResult"]', IS_OPTN);
  { Service1Soap.Six2Disconnect }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'Six2Disconnect', '',
                                 '[ReturnName="Six2DisconnectResult"]', IS_OPTN);
  { Service1Soap.Six2Login }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'Six2Login', '',
                                 '[ReturnName="Six2LoginResult"]', IS_OPTN);
  { Service1Soap.Six2Logout }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'Six2Logout', '',
                                 '[ReturnName="Six2LogoutResult"]', IS_OPTN);
  { Service1Soap.Six2Activate }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'Six2Activate', '',
                                 '[ReturnName="Six2ActivateResult"]', IS_OPTN);
  { Service1Soap.Six2Deactivate }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'Six2Deactivate', '',
                                 '[ReturnName="Six2DeactivateResult"]', IS_OPTN);
  { Service1Soap.Six2Transaction }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'Six2Transaction', '',
                                 '[ReturnName="Six2TransactionResult"]', IS_OPTN);
  { Service1Soap.Six2Balance }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'Six2Balance', '',
                                 '[ReturnName="Six2BalanceResult"]', IS_OPTN);
  { Service1Soap.Six2Cancel }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'Six2Cancel', '',
                                 '[ReturnName="Six2CancelResult"]', IS_OPTN);
  { Service1Soap.Six2DisposeTerminal }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'Six2DisposeTerminal', '',
                                 '[ReturnName="Six2DisposeTerminalResult"]', IS_OPTN);
  { Service1Soap.Six2RebootTerminal }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'Six2RebootTerminal', '',
                                 '[ReturnName="Six2RebootTerminalResult"]', IS_OPTN);
  { Service1Soap.Six2TerminalStatus }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'Six2TerminalStatus', '',
                                 '[ReturnName="Six2TerminalStatusResult"]', IS_OPTN);
  { Service1Soap.Six2HardwareInformation }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'Six2HardwareInformation', '',
                                 '[ReturnName="Six2HardwareInformationResult"]', IS_OPTN);
  { Service1Soap.Six2SystemInformation }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'Six2SystemInformation', '',
                                 '[ReturnName="Six2SystemInformationResult"]', IS_OPTN);
  { Service1Soap.Six2ReceiptRequest }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'Six2ReceiptRequest', '',
                                 '[ReturnName="Six2ReceiptRequestResult"]', IS_OPTN);
  { Service1Soap.SixTransaction }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'SixTransaction', '',
                                 '[ReturnName="SixTransactionResult"]', IS_OPTN);
  { Service1Soap.SixTerminalStatus }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'SixTerminalStatus', '',
                                 '[ReturnName="SixTerminalStatusResult"]', IS_OPTN);
  { Service1Soap.SixReboot }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'SixReboot', '',
                                 '[ReturnName="SixRebootResult"]', IS_OPTN);
  { Service1Soap.SixBalance }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'SixBalance', '',
                                 '[ReturnName="SixBalanceResult"]', IS_OPTN);
  { Service1Soap.Echo }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'Echo', '',
                                 '[ReturnName="EchoResult"]', IS_OPTN);
  { Service1Soap.GetOsebaToken }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'GetOsebaToken', '',
                                 '[ReturnName="GetOsebaTokenResult"]', IS_OPTN);
  { Service1Soap.DoSendMail }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'DoSendMail', '',
                                 '[ReturnName="DoSendMailResult"]', IS_OPTN);
  InvRegistry.RegisterParamInfo(TypeInfo(Service1Soap), 'DoSendMail', 'attachments', '',
                                '[ArrayItemName="AttachmentTp"]');
  { Service1Soap.InsertOrUpdateCache }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'InsertOrUpdateCache', '',
                                 '[ReturnName="InsertOrUpdateCacheResult"]');
  { Service1Soap.TensorReservation }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'TensorReservation', '',
                                 '[ReturnName="TensorReservationResult"]', IS_OPTN);
  { Service1Soap.TensorDelete }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'TensorDelete', '',
                                 '[ReturnName="TensorDeleteResult"]', IS_OPTN);
  { Service1Soap.TensorReservation2 }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'TensorReservation2', '',
                                 '[ReturnName="TensorReservation2Result"]', IS_OPTN);
  { Service1Soap.TensorDelete2 }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'TensorDelete2', '',
                                 '[ReturnName="TensorDelete2Result"]', IS_OPTN);
  { Service1Soap.TravelclickSend }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'TravelclickSend', '',
                                 '[ReturnName="TravelclickSendResult"]', IS_OPTN);
  { Service1Soap.UpnQrKodaIzNiza }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'UpnQrKodaIzNiza', '',
                                 '[ReturnName="UpnQrKodaIzNizaResult"]', IS_OPTN);
  { Service1Soap.UpnQrKoda }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'UpnQrKoda', '',
                                 '[ReturnName="UpnQrKodaResult"]', IS_OPTN);
  { Service1Soap.UtilKoda128 }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'UtilKoda128', '',
                                 '[ReturnName="UtilKoda128Result"]', IS_OPTN);
  { Service1Soap.VisiEncodeNewCard }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'VisiEncodeNewCard', '',
                                 '[ReturnName="VisiEncodeNewCardResult"]', IS_OPTN);
  { Service1Soap.VisiJoinCard }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'VisiJoinCard', '',
                                 '[ReturnName="VisiJoinCardResult"]', IS_OPTN);
  InvRegistry.RegisterParamInfo(TypeInfo(Service1Soap), 'VisiJoinCard', 'Joiners', '',
                                '[ArrayItemName="string"]');
  { Service1Soap.VisiReadCard }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'VisiReadCard', '',
                                 '[ReturnName="VisiReadCardResult"]', IS_OPTN);
  { Service1Soap.VisiEncodeNewCard2 }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'VisiEncodeNewCard2', '',
                                 '[ReturnName="VisiEncodeNewCard2Result"]', IS_OPTN);
  InvRegistry.RegisterParamInfo(TypeInfo(Service1Soap), 'VisiEncodeNewCard2', 'Doors', '',
                                '[ArrayItemName="string"]');
  { Service1Soap.VisiJoinCard2 }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'VisiJoinCard2', '',
                                 '[ReturnName="VisiJoinCard2Result"]', IS_OPTN);
  InvRegistry.RegisterParamInfo(TypeInfo(Service1Soap), 'VisiJoinCard2', 'Joiners', '',
                                '[ArrayItemName="string"]');
  InvRegistry.RegisterParamInfo(TypeInfo(Service1Soap), 'VisiJoinCard2', 'Doors', '',
                                '[ArrayItemName="string"]');
  { Service1Soap.VisiEncodeNewCard3 }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'VisiEncodeNewCard3', '',
                                 '[ReturnName="VisiEncodeNewCard3Result"]', IS_OPTN);
  InvRegistry.RegisterParamInfo(TypeInfo(Service1Soap), 'VisiEncodeNewCard3', 'Doors', '',
                                '[ArrayItemName="string"]');
  { Service1Soap.VisiJoinCard3 }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'VisiJoinCard3', '',
                                 '[ReturnName="VisiJoinCard3Result"]', IS_OPTN);
  InvRegistry.RegisterParamInfo(TypeInfo(Service1Soap), 'VisiJoinCard3', 'Joiners', '',
                                '[ArrayItemName="string"]');
  InvRegistry.RegisterParamInfo(TypeInfo(Service1Soap), 'VisiJoinCard3', 'Doors', '',
                                '[ArrayItemName="string"]');
  { Service1Soap.ZdrXsdNapakeZavObracun }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'ZdrXsdNapakeZavObracun', '',
                                 '[ReturnName="ZdrXsdNapakeZavObracunResult"]', IS_OPTN);
  { Service1Soap.ZdrDepositStandardII }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'ZdrDepositStandardII', '',
                                 '[ReturnName="ZdrDepositStandardIIResult"]', IS_OPTN);
  { Service1Soap.CrppLogin }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'CrppLogin', '',
                                 '[ReturnName="CrppLoginResult"]', IS_OPTN);
  { Service1Soap.CrppQueryDocuments }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'CrppQueryDocuments', '',
                                 '[ReturnName="CrppQueryDocumentsResult"]', IS_OPTN);
  { Service1Soap.CrppRetrieveDocument }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'CrppRetrieveDocument', '',
                                 '[ReturnName="CrppRetrieveDocumentResult"]', IS_OPTN);
  RemClassRegistry.RegisterXSInfo(TypeInfo(ArrayOfRoomStatusTp), 'http://ros.si/mh', 'ArrayOfRoomStatusTp');
  RemClassRegistry.RegisterXSInfo(TypeInfo(ArrayOfRefundDetailsType), 'http://ros.si/mh', 'ArrayOfRefundDetailsType');
  RemClassRegistry.RegisterXSInfo(TypeInfo(ArrayOfBon21RefundDetailsType), 'http://ros.si/mh', 'ArrayOfBon21RefundDetailsType');
  RemClassRegistry.RegisterXSInfo(TypeInfo(ArrayOfReservationTp), 'http://ros.si/mh', 'ArrayOfReservationTp');
  RemClassRegistry.RegisterXSInfo(TypeInfo(ArrayOfBookingTraceTp), 'http://ros.si/mh', 'ArrayOfBookingTraceTp');
  RemClassRegistry.RegisterXSClass(FacilitySiReservationRqTp, 'http://ros.si/mh', 'FacilitySiReservationRqTp');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(FacilitySiReservationRqTp), 'reservations', '[ArrayItemName="ReservationTp"]');
  RemClassRegistry.RegisterXSInfo(TypeInfo(IdentificationType), 'http://edavki.durs.si/Documents/Schemas/TB_Unovcitev_1.xsd', 'IdentificationType');
  RemClassRegistry.RegisterXSClass(gspot, 'http://ros.si/mh', 'gspot');
  RemClassRegistry.RegisterXSClass(MonetaRsTp, 'http://ros.si/mh', 'MonetaRsTp');
  RemClassRegistry.RegisterXSClass(GetTransactionStatusRsTp, 'http://ros.si/mh', 'GetTransactionStatusRsTp');
  RemClassRegistry.RegisterXSClass(ReservationTp, 'http://ros.si/mh', 'ReservationTp');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(ReservationTp), 'Object_', '[ExtName="Object"]');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(ReservationTp), 'Traces', '[ArrayItemName="BookingTraceTp"]');
  RemClassRegistry.RegisterXSClass(BookingTraceTp, 'http://ros.si/mh', 'BookingTraceTp');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(BookingTraceTp), 'Message_', '[ExtName="Message"]');
  RemClassRegistry.RegisterXSClass(RoomStatusTp, 'http://ros.si/mh', 'RoomStatusTp');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(RoomStatusTp), 'Object_', '[ExtName="Object"]');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(RoomStatusTp), 'Begin_', '[ExtName="Begin"]');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(RoomStatusTp), 'End_', '[ExtName="End"]');
  RemClassRegistry.RegisterXSInfo(TypeInfo(Array_Of_detail_pl), 'http://ros.si/mh', 'Array_Of_detail_pl');
  RemClassRegistry.RegisterXSInfo(TypeInfo(guid), 'http://microsoft.com/wsdl/types/', 'guid');
  RemClassRegistry.RegisterXSInfo(TypeInfo(ArrayOfString), 'http://ros.si/mh', 'ArrayOfString');
  RemClassRegistry.RegisterXSInfo(TypeInfo(ArrayOfBoniReportTp), 'http://ros.si/mh', 'ArrayOfBoniReportTp');
  RemClassRegistry.RegisterXSClass(ResponseType, 'http://ros.si/mh', 'ResponseType');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(ResponseType), 'strings', '[ArrayItemName="string"]');
  RemClassRegistry.RegisterXSClass(BoniGetReportRsTp, 'http://ros.si/mh', 'BoniGetReportRsTp');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(BoniGetReportRsTp), 'Reporti', '[ArrayItemName="BoniReportTp"]');
  RemClassRegistry.RegisterXSClass(BonKnjiziRsTp, 'http://ros.si/mh', 'BonKnjiziRsTp');
  RemClassRegistry.RegisterXSClass(gspotUserTp, 'http://ros.si/mh', 'gspotUserTp');
  RemClassRegistry.RegisterXSClass(IzdajaRsTp, 'http://ros.si/mh', 'IzdajaRsTp');
  RemClassRegistry.RegisterXSClass(IzdajaRqTp, 'http://ros.si/mh', 'IzdajaRqTp');
  RemClassRegistry.RegisterXSClass(RequestTp, 'http://ros.si/mh', 'RequestTp');
  RemClassRegistry.RegisterXSClass(MbillsRefundRqTp, 'http://ros.si/mh', 'MbillsRefundRqTp');
  RemClassRegistry.RegisterXSClass(MbillsFursRqTp, 'http://ros.si/mh', 'MbillsFursRqTp');
  RemClassRegistry.RegisterXSClass(MbillsSaleRqTp, 'http://ros.si/mh', 'MbillsSaleRqTp');
  RemClassRegistry.RegisterXSClass(ResponseTp, 'http://ros.si/mh', 'ResponseTp');
  RemClassRegistry.RegisterXSClass(MbillsFursRsTp, 'http://ros.si/mh', 'MbillsFursRsTp');
  RemClassRegistry.RegisterXSClass(BonSaldoRsTp, 'http://ros.si/mh', 'BonSaldoRsTp');
  RemClassRegistry.RegisterXSInfo(TypeInfo(Array_Of_detail_tt), 'http://ros.si/mh', 'Array_Of_detail_tt');
  RemClassRegistry.RegisterXSClass(BoniIzdajaRsTp, 'http://ros.si/mh', 'BoniIzdajaRsTp');
  RemClassRegistry.RegisterXSClass(GetFileRsTp, 'http://ros.si/mh', 'GetFileRsTp');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(GetFileRsTp), 'File_', '[ExtName="File"]');
  RemClassRegistry.RegisterXSInfo(TypeInfo(Array_Of_detail_pl2), 'http://ros.si/mh', 'Array_Of_detail_pl2', 'Array_Of_detail_pl');
  RemClassRegistry.RegisterXSInfo(TypeInfo(Array_Of_detail_tt2), 'http://ros.si/mh', 'Array_Of_detail_tt2', 'Array_Of_detail_tt');
  RemClassRegistry.RegisterXSInfo(TypeInfo(Array_Of_reservation_detail), 'http://ros.si/mh', 'Array_Of_reservation_detail');
  RemClassRegistry.RegisterXSInfo(TypeInfo(Array_Of_reservation_detail2), 'http://ros.si/mh', 'Array_Of_reservation_detail2', 'Array_Of_reservation_detail');
  RemClassRegistry.RegisterXSClass(BonSaldoRqTp, 'http://ros.si/mh', 'BonSaldoRqTp');
  RemClassRegistry.RegisterXSClass(BonKnjiziRqTp, 'http://ros.si/mh', 'BonKnjiziRqTp');
  RemClassRegistry.RegisterXSClass(BoniIzdajaRqTp, 'http://ros.si/mh', 'BoniIzdajaRqTp');
  RemClassRegistry.RegisterXSClass(BoniReportTp, 'http://ros.si/mh', 'BoniReportTp');
  RemClassRegistry.RegisterXSClass(MbillsGetStatusRqTp, 'http://ros.si/mh', 'MbillsGetStatusRqTp');
  RemClassRegistry.RegisterXSClass(MbillsGetStatusRsTp, 'http://ros.si/mh', 'MbillsGetStatusRsTp');
  RemClassRegistry.RegisterXSClass(MbillsSaleRsTp, 'http://ros.si/mh', 'MbillsSaleRsTp');
  RemClassRegistry.RegisterXSClass(GetTokenRsTp, 'http://ros.si/mh', 'GetTokenRsTp');
  RemClassRegistry.RegisterXSClass(CancelTransactionRsTp, 'http://ros.si/mh', 'CancelTransactionRsTp');
  RemClassRegistry.RegisterXSClass(MbillsRefundRsTp, 'http://ros.si/mh', 'MbillsRefundRsTp');
  RemClassRegistry.RegisterXSClass(RefundDetailsType, 'http://edavki.durs.si/Documents/Schemas/TB_Unovcitev_1.xsd', 'RefundDetailsType');
  RemClassRegistry.RegisterXSClass(Bon21RefundDetailsType, 'http://edavki.durs.si/Documents/Schemas/TB_Unovcitev_1.xsd', 'Bon21RefundDetailsType');
  RemClassRegistry.RegisterXSClass(TransactionDetailsWs, 'http://www.mpay.si/mgw/ekanali/public/2007/03/29', 'TransactionDetailsWs');
  RemClassRegistry.RegisterXSClass(dragonData, 'http://ros.si/mh', 'dragonData');
  RemClassRegistry.RegisterXSClass(detail_pl, 'http://ros.si/mh', 'detail_pl');
  RemClassRegistry.RegisterXSClass(pricelist, 'http://ros.si/mh', 'pricelist');
  RemClassRegistry.RegisterXSClass(detail_tt, 'http://ros.si/mh', 'detail_tt');
  RemClassRegistry.RegisterXSClass(timetable, 'http://ros.si/mh', 'timetable');
  RemClassRegistry.RegisterXSInfo(TypeInfo(ArrayOfCrppQueryDocument), 'http://ros.si/mh', 'ArrayOfCrppQueryDocument');
  RemClassRegistry.RegisterXSClass(CrppQueryDocumentsRsTp, 'http://ros.si/mh', 'CrppQueryDocumentsRsTp');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(CrppQueryDocumentsRsTp), 'Documents', '[ArrayItemName="CrppQueryDocument"]');
  RemClassRegistry.RegisterXSClass(CrppQueryDocument, 'http://ros.si/mh', 'CrppQueryDocument');
  RemClassRegistry.RegisterXSClass(dragonData2, 'http://ros.si/mh', 'dragonData2', 'dragonData');
  RemClassRegistry.RegisterXSClass(DragonGetPricelistResult, 'http://ros.si/mh', 'DragonGetPricelistResult');
  RemClassRegistry.RegisterXSClass(detail_pl2, 'http://ros.si/mh', 'detail_pl2', 'detail_pl');
  RemClassRegistry.RegisterXSClass(pricelist2, 'http://ros.si/mh', 'pricelist2', 'pricelist');
  RemClassRegistry.RegisterXSClass(reservation_detail, 'http://ros.si/mh', 'reservation_detail');
  RemClassRegistry.RegisterXSClass(reservation, 'http://ros.si/mh', 'reservation');
  RemClassRegistry.RegisterXSClass(DragonSetReservationResult, 'http://ros.si/mh', 'DragonSetReservationResult');
  RemClassRegistry.RegisterXSClass(dragonData3, 'http://ros.si/mh', 'dragonData3', 'dragonData');
  RemClassRegistry.RegisterXSClass(reservation2, 'http://ros.si/mh', 'reservation2', 'reservation');
  RemClassRegistry.RegisterXSClass(DragonCancelReservationResult, 'http://ros.si/mh', 'DragonCancelReservationResult');
  RemClassRegistry.RegisterXSClass(reservation3, 'http://ros.si/mh', 'reservation3', 'reservation');
  RemClassRegistry.RegisterXSClass(detail_tt2, 'http://ros.si/mh', 'detail_tt2', 'detail_tt');
  RemClassRegistry.RegisterXSClass(timetable2, 'http://ros.si/mh', 'timetable2', 'timetable');
  RemClassRegistry.RegisterXSClass(DragonGetTimeTableResult, 'http://ros.si/mh', 'DragonGetTimeTableResult');
  RemClassRegistry.RegisterXSClass(NF_StornoRefDocument, 'http://edavki.durs.si/Documents/Schemas/NF_Storno_1.xsd', 'NF_StornoRefDocument');
  RemClassRegistry.RegisterXSClass(reservation_detail2, 'http://ros.si/mh', 'reservation_detail2', 'reservation_detail');
  RemClassRegistry.RegisterXSClass(reservation4, 'http://ros.si/mh', 'reservation4', 'reservation');
  RemClassRegistry.RegisterXSClass(dragonData4, 'http://ros.si/mh', 'dragonData4', 'dragonData');
  RemClassRegistry.RegisterXSClass(PalisadaReservationTp, 'http://ros.si/mh', 'PalisadaReservationTp');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(PalisadaReservationTp), 'registration_numbers', '[ArrayItemName="string"]');
  RemClassRegistry.RegisterXSClass(OnityRsTp, 'http://ros.si/mh', 'OnityRsTp');
  RemClassRegistry.RegisterXSClass(Person, 'http://ros.si/mh', 'Person');
  RemClassRegistry.RegisterXSClass(SetSlipEmaRqTp, 'http://ros.si/mh', 'SetSlipEmaRqTp');
  RemClassRegistry.RegisterXSInfo(TypeInfo(ArrayOfPerson), 'http://ros.si/mh', 'ArrayOfPerson');
  RemClassRegistry.RegisterXSClass(OpenedAgentEventsRsTp, 'http://ros.si/mh', 'OpenedAgentEventsRsTp');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(OpenedAgentEventsRsTp), 'Persons', '[ArrayItemName="Person"]');
  RemClassRegistry.RegisterXSInfo(TypeInfo(ArrayOfNapakaTp), 'http://ros.si/mh', 'ArrayOfNapakaTp');
  RemClassRegistry.RegisterXSClass(NapakaTp, 'http://ros.si/mh', 'NapakaTp');
  RemClassRegistry.RegisterXSClass(GetNapakeRqTp, 'http://ros.si/mh', 'GetNapakeRqTp');
  RemClassRegistry.RegisterXSClass(GetNapakeRsTp, 'http://ros.si/mh', 'GetNapakeRsTp');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(GetNapakeRsTp), 'Napake', '[ArrayItemName="NapakaTp"]');
  RemClassRegistry.RegisterXSClass(OnityCommonaccessarea, 'http://ros.si/mh', 'OnityCommonaccessarea');
  RemClassRegistry.RegisterXSInfo(TypeInfo(ArrayOfOnityCommonaccessarea), 'http://ros.si/mh', 'ArrayOfOnityCommonaccessarea');
  RemClassRegistry.RegisterXSClass(OnityRequestType, 'http://ros.si/mh', 'OnityRequestType');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(OnityRequestType), 'additionalRooms', '[ArrayItemName="string"]');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(OnityRequestType), 'commonAccessAreas', '[ArrayItemName="OnityCommonaccessarea"]');
  RemClassRegistry.RegisterXSClass(OnityResponseType, 'http://ros.si/mh', 'OnityResponseType');
  RemClassRegistry.RegisterXSInfo(TypeInfo(ArrayOfApiSubType), 'http://ros.si/mh', 'ArrayOfApiSubType');
  RemClassRegistry.RegisterXSClass(ApiResponseType, 'http://ros.si/mh', 'ApiResponseType');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(ApiResponseType), 'joiners', '[ArrayItemName="string"]');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(ApiResponseType), 'doorOperations', '[ArrayItemName="ApiSubType"]');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(ApiResponseType), 'serialNumbers', '[ArrayItemName="string"]');
  RemClassRegistry.RegisterXSClass(ByteArrayRsTp, 'http://ros.si/mh', 'ByteArrayRsTp');
  RemClassRegistry.RegisterXSClass(ApiSubType, 'http://ros.si/mh', 'ApiSubType');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(ApiSubType), 'doors', '[ArrayItemName="string"]');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(ApiSubType), 'doorGroups', '[ArrayItemName="string"]');
  RemClassRegistry.RegisterXSClass(DepositStandardIIRsTp, 'http://ros.si/mh', 'DepositStandardIIRsTp');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(DepositStandardIIRsTp), 'Napake', '[ArrayItemName="string"]');
  RemClassRegistry.RegisterXSClass(XsdNapakeZavObracunRsTp, 'http://ros.si/mh', 'XsdNapakeZavObracunRsTp');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(XsdNapakeZavObracunRsTp), 'Napake', '[ArrayItemName="string"]');
  RemClassRegistry.RegisterXSClass(VisiRsTp, 'http://ros.si/mh', 'VisiRsTp');
  RemClassRegistry.RegisterXSInfo(TypeInfo(ArrayOfAttachmentTp), 'http://ros.si/mh', 'ArrayOfAttachmentTp');
  RemClassRegistry.RegisterXSClass(OsebaTokenRsTp, 'http://ros.si/mh', 'OsebaTokenRsTp');
  RemClassRegistry.RegisterXSClass(GetLastRsTp, 'http://ros.si/mh', 'GetLastRsTp');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(GetLastRsTp), 'Message_', '[ExtName="Message"]');
  RemClassRegistry.RegisterXSClass(AttachmentTp, 'http://ros.si/mh', 'AttachmentTp');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(AttachmentTp), 'Name_', '[ExtName="Name"]');
  RemClassRegistry.RegisterXSClass(UpnNalog, 'http://ros.si/mh', 'UpnNalog');
  RemClassRegistry.RegisterXSClass(UpnQrKodaIzNizaRsTp, 'http://ros.si/mh', 'UpnQrKodaIzNizaRsTp');
  RemClassRegistry.RegisterXSClass(TensorReservationTp, 'http://ros.si/mh', 'TensorReservationTp');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(TensorReservationTp), 'registration_numbers', '[ArrayItemName="string"]');

end.
