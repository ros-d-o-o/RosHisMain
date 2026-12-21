// ************************************************************************ //
// The types declared in this file were generated from data read from the
// WSDL File described below:
// WSDL     : http://web.ros.si/ms/r16s/ros/service1.asmx?WSDL
//  >Import : http://web.ros.si/ms/r16s/ros/service1.asmx?WSDL:0
// Encoding : utf-8
// Version  : 1.0
// (18.7.2017 11:58:50 - - $Rev: 10138 $)
// ************************************************************************ //

unit Facility1_wsdl;

interface

uses InvokeRegistry, SOAPHTTPClient, Types, XSBuiltIns;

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
  // typically map to predefined/known XML or Borland types; however, they could also 
  // indicate incorrect WSDL documents that failed to declare or import a schema type.
  // ************************************************************************ //
  // !:boolean         - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:string          - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:int             - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:decimal         - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:unsignedByte    - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:unsignedLong    - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:dateTime        - "http://www.w3.org/2001/XMLSchema"[Gbl]

  FacilitySiReservationRqTp = class;            { "http://ros.si/mh"[GblCplx] }
  ReservationTp        = class;                 { "http://ros.si/mh"[GblCplx] }
  BookingTraceTp       = class;                 { "http://ros.si/mh"[GblCplx] }
  ResponseType         = class;                 { "http://ros.si/mh"[GblCplx] }
  RoomStatusTp         = class;                 { "http://ros.si/mh"[GblCplx] }
  gspot                = class;                 { "http://ros.si/mh"[GblCplx] }
  gspotUserTp          = class;                 { "http://ros.si/mh"[GblCplx] }
  dragonData           = class;                 { "http://ros.si/mh"[Cplx] }
  detail_pl            = class;                 { "http://ros.si/mh"[Cplx] }
  DragonGetPricelistResult = class;             { "http://ros.si/mh"[Cplx] }
  detail_pl2           = class;                 { "http://ros.si/mh"[Cplx] }
  dragonData2          = class;                 { "http://ros.si/mh"[Cplx] }
  detail_tt            = class;                 { "http://ros.si/mh"[Cplx] }
  DragonGetTimeTableResult = class;             { "http://ros.si/mh"[Cplx] }
  detail_tt2           = class;                 { "http://ros.si/mh"[Cplx] }
  dragonData3          = class;                 { "http://ros.si/mh"[Cplx] }
  reservation_detail   = class;                 { "http://ros.si/mh"[Cplx] }
  DragonSetReservationResult = class;           { "http://ros.si/mh"[Cplx] }
  reservation_detail2  = class;                 { "http://ros.si/mh"[Cplx] }
  dragonData4          = class;                 { "http://ros.si/mh"[Cplx] }
  reservation          = class;                 { "http://ros.si/mh"[Cplx] }
  DragonCancelReservationResult = class;        { "http://ros.si/mh"[Cplx] }
  reservation2         = class;                 { "http://ros.si/mh"[Cplx] }
  pricelist            = class;                 { "http://ros.si/mh"[Cplx] }
  pricelist2           = class;                 { "http://ros.si/mh"[Cplx] }
  timetable            = class;                 { "http://ros.si/mh"[Cplx] }
  timetable2           = class;                 { "http://ros.si/mh"[Cplx] }
  reservation3         = class;                 { "http://ros.si/mh"[Cplx] }
  reservation4         = class;                 { "http://ros.si/mh"[Cplx] }

  ArrayOfReservationTp = array of ReservationTp;   { "http://ros.si/mh"[GblCplx] }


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

  ArrayOfBookingTraceTp = array of BookingTraceTp;   { "http://ros.si/mh"[GblCplx] }


  // ************************************************************************ //
  // XML       : ReservationTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  ReservationTp = class(TRemotable)
  private
    FObject_: WideString;
    FObject__Specified: boolean;
    FRoom: WideString;
    FRoom_Specified: boolean;
    FReservationId: WideString;
    FReservationId_Specified: boolean;
    FBookingId: WideString;
    FBookingId_Specified: boolean;
    FStatus: WideString;
    FStatus_Specified: boolean;
    FArrival: WideString;
    FArrival_Specified: boolean;
    FDeparture: WideString;
    FDeparture_Specified: boolean;
    FCheckIn: WideString;
    FCheckIn_Specified: boolean;
    FCheckOut: WideString;
    FCheckOut_Specified: boolean;
    FCountry: WideString;
    FCountry_Specified: boolean;
    FRequest: WideString;
    FRequest_Specified: boolean;
    FAdults: WideString;
    FAdults_Specified: boolean;
    FChildren: WideString;
    FChildren_Specified: boolean;
    FVip: WideString;
    FVip_Specified: boolean;
    FFirstName: WideString;
    FFirstName_Specified: boolean;
    FLastName: WideString;
    FLastName_Specified: boolean;
    FBirthDate: WideString;
    FBirthDate_Specified: boolean;
    FGuestId: WideString;
    FGuestId_Specified: boolean;
    FGroupId: WideString;
    FGroupId_Specified: boolean;
    FGroupName: WideString;
    FGroupName_Specified: boolean;
    FTravelAgentId: WideString;
    FTravelAgentId_Specified: boolean;
    FTravelAgentName: WideString;
    FTravelAgentName_Specified: boolean;
    FCompanyId: WideString;
    FCompanyId_Specified: boolean;
    FCompanyName: WideString;
    FCompanyName_Specified: boolean;
    FTraces: ArrayOfBookingTraceTp;
    FTraces_Specified: boolean;
    procedure SetObject_(Index: Integer; const AWideString: WideString);
    function  Object__Specified(Index: Integer): boolean;
    procedure SetRoom(Index: Integer; const AWideString: WideString);
    function  Room_Specified(Index: Integer): boolean;
    procedure SetReservationId(Index: Integer; const AWideString: WideString);
    function  ReservationId_Specified(Index: Integer): boolean;
    procedure SetBookingId(Index: Integer; const AWideString: WideString);
    function  BookingId_Specified(Index: Integer): boolean;
    procedure SetStatus(Index: Integer; const AWideString: WideString);
    function  Status_Specified(Index: Integer): boolean;
    procedure SetArrival(Index: Integer; const AWideString: WideString);
    function  Arrival_Specified(Index: Integer): boolean;
    procedure SetDeparture(Index: Integer; const AWideString: WideString);
    function  Departure_Specified(Index: Integer): boolean;
    procedure SetCheckIn(Index: Integer; const AWideString: WideString);
    function  CheckIn_Specified(Index: Integer): boolean;
    procedure SetCheckOut(Index: Integer; const AWideString: WideString);
    function  CheckOut_Specified(Index: Integer): boolean;
    procedure SetCountry(Index: Integer; const AWideString: WideString);
    function  Country_Specified(Index: Integer): boolean;
    procedure SetRequest(Index: Integer; const AWideString: WideString);
    function  Request_Specified(Index: Integer): boolean;
    procedure SetAdults(Index: Integer; const AWideString: WideString);
    function  Adults_Specified(Index: Integer): boolean;
    procedure SetChildren(Index: Integer; const AWideString: WideString);
    function  Children_Specified(Index: Integer): boolean;
    procedure SetVip(Index: Integer; const AWideString: WideString);
    function  Vip_Specified(Index: Integer): boolean;
    procedure SetFirstName(Index: Integer; const AWideString: WideString);
    function  FirstName_Specified(Index: Integer): boolean;
    procedure SetLastName(Index: Integer; const AWideString: WideString);
    function  LastName_Specified(Index: Integer): boolean;
    procedure SetBirthDate(Index: Integer; const AWideString: WideString);
    function  BirthDate_Specified(Index: Integer): boolean;
    procedure SetGuestId(Index: Integer; const AWideString: WideString);
    function  GuestId_Specified(Index: Integer): boolean;
    procedure SetGroupId(Index: Integer; const AWideString: WideString);
    function  GroupId_Specified(Index: Integer): boolean;
    procedure SetGroupName(Index: Integer; const AWideString: WideString);
    function  GroupName_Specified(Index: Integer): boolean;
    procedure SetTravelAgentId(Index: Integer; const AWideString: WideString);
    function  TravelAgentId_Specified(Index: Integer): boolean;
    procedure SetTravelAgentName(Index: Integer; const AWideString: WideString);
    function  TravelAgentName_Specified(Index: Integer): boolean;
    procedure SetCompanyId(Index: Integer; const AWideString: WideString);
    function  CompanyId_Specified(Index: Integer): boolean;
    procedure SetCompanyName(Index: Integer; const AWideString: WideString);
    function  CompanyName_Specified(Index: Integer): boolean;
    procedure SetTraces(Index: Integer; const AArrayOfBookingTraceTp: ArrayOfBookingTraceTp);
    function  Traces_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property Object_:         WideString             Index (IS_OPTN) read FObject_ write SetObject_ stored Object__Specified;
    property Room:            WideString             Index (IS_OPTN) read FRoom write SetRoom stored Room_Specified;
    property ReservationId:   WideString             Index (IS_OPTN) read FReservationId write SetReservationId stored ReservationId_Specified;
    property BookingId:       WideString             Index (IS_OPTN) read FBookingId write SetBookingId stored BookingId_Specified;
    property Status:          WideString             Index (IS_OPTN) read FStatus write SetStatus stored Status_Specified;
    property Arrival:         WideString             Index (IS_OPTN) read FArrival write SetArrival stored Arrival_Specified;
    property Departure:       WideString             Index (IS_OPTN) read FDeparture write SetDeparture stored Departure_Specified;
    property CheckIn:         WideString             Index (IS_OPTN) read FCheckIn write SetCheckIn stored CheckIn_Specified;
    property CheckOut:        WideString             Index (IS_OPTN) read FCheckOut write SetCheckOut stored CheckOut_Specified;
    property Country:         WideString             Index (IS_OPTN) read FCountry write SetCountry stored Country_Specified;
    property Request:         WideString             Index (IS_OPTN) read FRequest write SetRequest stored Request_Specified;
    property Adults:          WideString             Index (IS_OPTN) read FAdults write SetAdults stored Adults_Specified;
    property Children:        WideString             Index (IS_OPTN) read FChildren write SetChildren stored Children_Specified;
    property Vip:             WideString             Index (IS_OPTN) read FVip write SetVip stored Vip_Specified;
    property FirstName:       WideString             Index (IS_OPTN) read FFirstName write SetFirstName stored FirstName_Specified;
    property LastName:        WideString             Index (IS_OPTN) read FLastName write SetLastName stored LastName_Specified;
    property BirthDate:       WideString             Index (IS_OPTN) read FBirthDate write SetBirthDate stored BirthDate_Specified;
    property GuestId:         WideString             Index (IS_OPTN) read FGuestId write SetGuestId stored GuestId_Specified;
    property GroupId:         WideString             Index (IS_OPTN) read FGroupId write SetGroupId stored GroupId_Specified;
    property GroupName:       WideString             Index (IS_OPTN) read FGroupName write SetGroupName stored GroupName_Specified;
    property TravelAgentId:   WideString             Index (IS_OPTN) read FTravelAgentId write SetTravelAgentId stored TravelAgentId_Specified;
    property TravelAgentName: WideString             Index (IS_OPTN) read FTravelAgentName write SetTravelAgentName stored TravelAgentName_Specified;
    property CompanyId:       WideString             Index (IS_OPTN) read FCompanyId write SetCompanyId stored CompanyId_Specified;
    property CompanyName:     WideString             Index (IS_OPTN) read FCompanyName write SetCompanyName stored CompanyName_Specified;
    property Traces:          ArrayOfBookingTraceTp  Index (IS_OPTN) read FTraces write SetTraces stored Traces_Specified;
  end;



  // ************************************************************************ //
  // XML       : BookingTraceTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  BookingTraceTp = class(TRemotable)
  private
    FDepartmentId: WideString;
    FDepartmentId_Specified: boolean;
    FMessage_: WideString;
    FMessage__Specified: boolean;
    procedure SetDepartmentId(Index: Integer; const AWideString: WideString);
    function  DepartmentId_Specified(Index: Integer): boolean;
    procedure SetMessage_(Index: Integer; const AWideString: WideString);
    function  Message__Specified(Index: Integer): boolean;
  published
    property DepartmentId: WideString  Index (IS_OPTN) read FDepartmentId write SetDepartmentId stored DepartmentId_Specified;
    property Message_:     WideString  Index (IS_OPTN) read FMessage_ write SetMessage_ stored Message__Specified;
  end;



  // ************************************************************************ //
  // XML       : ResponseType, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  ResponseType = class(TRemotable)
  private
    Ffault: WideString;
    Ffault_Specified: boolean;
    Fdata1: WideString;
    Fdata1_Specified: boolean;
    Fdata2: WideString;
    Fdata2_Specified: boolean;
    procedure Setfault(Index: Integer; const AWideString: WideString);
    function  fault_Specified(Index: Integer): boolean;
    procedure Setdata1(Index: Integer; const AWideString: WideString);
    function  data1_Specified(Index: Integer): boolean;
    procedure Setdata2(Index: Integer; const AWideString: WideString);
    function  data2_Specified(Index: Integer): boolean;
  published
    property fault: WideString  Index (IS_OPTN) read Ffault write Setfault stored fault_Specified;
    property data1: WideString  Index (IS_OPTN) read Fdata1 write Setdata1 stored data1_Specified;
    property data2: WideString  Index (IS_OPTN) read Fdata2 write Setdata2 stored data2_Specified;
  end;

  ArrayOfRoomStatusTp = array of RoomStatusTp;   { "http://ros.si/mh"[GblCplx] }


  // ************************************************************************ //
  // XML       : RoomStatusTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  RoomStatusTp = class(TRemotable)
  private
    FObject_: WideString;
    FObject__Specified: boolean;
    FRoom: WideString;
    FRoom_Specified: boolean;
    FRoomStatusId: WideString;
    FRoomStatusId_Specified: boolean;
    FBegin_: WideString;
    FBegin__Specified: boolean;
    FEnd_: WideString;
    FEnd__Specified: boolean;
    FCompleted: WideString;
    FCompleted_Specified: boolean;
    FStatus: WideString;
    FStatus_Specified: boolean;
    FReason: WideString;
    FReason_Specified: boolean;
    procedure SetObject_(Index: Integer; const AWideString: WideString);
    function  Object__Specified(Index: Integer): boolean;
    procedure SetRoom(Index: Integer; const AWideString: WideString);
    function  Room_Specified(Index: Integer): boolean;
    procedure SetRoomStatusId(Index: Integer; const AWideString: WideString);
    function  RoomStatusId_Specified(Index: Integer): boolean;
    procedure SetBegin_(Index: Integer; const AWideString: WideString);
    function  Begin__Specified(Index: Integer): boolean;
    procedure SetEnd_(Index: Integer; const AWideString: WideString);
    function  End__Specified(Index: Integer): boolean;
    procedure SetCompleted(Index: Integer; const AWideString: WideString);
    function  Completed_Specified(Index: Integer): boolean;
    procedure SetStatus(Index: Integer; const AWideString: WideString);
    function  Status_Specified(Index: Integer): boolean;
    procedure SetReason(Index: Integer; const AWideString: WideString);
    function  Reason_Specified(Index: Integer): boolean;
  published
    property Object_:      WideString  Index (IS_OPTN) read FObject_ write SetObject_ stored Object__Specified;
    property Room:         WideString  Index (IS_OPTN) read FRoom write SetRoom stored Room_Specified;
    property RoomStatusId: WideString  Index (IS_OPTN) read FRoomStatusId write SetRoomStatusId stored RoomStatusId_Specified;
    property Begin_:       WideString  Index (IS_OPTN) read FBegin_ write SetBegin_ stored Begin__Specified;
    property End_:         WideString  Index (IS_OPTN) read FEnd_ write SetEnd_ stored End__Specified;
    property Completed:    WideString  Index (IS_OPTN) read FCompleted write SetCompleted stored Completed_Specified;
    property Status:       WideString  Index (IS_OPTN) read FStatus write SetStatus stored Status_Specified;
    property Reason:       WideString  Index (IS_OPTN) read FReason write SetReason stored Reason_Specified;
  end;



  // ************************************************************************ //
  // XML       : gspot, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  gspot = class(TRemotable)
  private
    Ferror: WideString;
    Ferror_Specified: boolean;
    Ferrortxt: WideString;
    Ferrortxt_Specified: boolean;
    Fuser: gspotUserTp;
    Fuser_Specified: boolean;
    procedure Seterror(Index: Integer; const AWideString: WideString);
    function  error_Specified(Index: Integer): boolean;
    procedure Seterrortxt(Index: Integer; const AWideString: WideString);
    function  errortxt_Specified(Index: Integer): boolean;
    procedure Setuser(Index: Integer; const AgspotUserTp: gspotUserTp);
    function  user_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property error:    WideString   Index (IS_OPTN) read Ferror write Seterror stored error_Specified;
    property errortxt: WideString   Index (IS_OPTN) read Ferrortxt write Seterrortxt stored errortxt_Specified;
    property user:     gspotUserTp  Index (IS_OPTN) read Fuser write Setuser stored user_Specified;
  end;



  // ************************************************************************ //
  // XML       : gspotUserTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  gspotUserTp = class(TRemotable)
  private
    Fusername: WideString;
    Fusername_Specified: boolean;
    Fpassword: WideString;
    Fpassword_Specified: boolean;
    Fduration: WideString;
    Fduration_Specified: boolean;
    procedure Setusername(Index: Integer; const AWideString: WideString);
    function  username_Specified(Index: Integer): boolean;
    procedure Setpassword(Index: Integer; const AWideString: WideString);
    function  password_Specified(Index: Integer): boolean;
    procedure Setduration(Index: Integer; const AWideString: WideString);
    function  duration_Specified(Index: Integer): boolean;
  published
    property username: WideString  Index (IS_OPTN) read Fusername write Setusername stored username_Specified;
    property password: WideString  Index (IS_OPTN) read Fpassword write Setpassword stored password_Specified;
    property duration: WideString  Index (IS_OPTN) read Fduration write Setduration stored duration_Specified;
  end;



  // ************************************************************************ //
  // XML       : dragonData, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  dragonData = class(TRemotable)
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
  detail_pl = class(TRemotable)
  private
    Fid_status: Integer;
    Fid_price: Integer;
    Fstatus_name: WideString;
    Fstatus_name_Specified: boolean;
    Fprice: TXSDecimal;
    Fid_tax_group: Integer;
    Ftax_percent: TXSDecimal;
    procedure Setstatus_name(Index: Integer; const AWideString: WideString);
    function  status_name_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property id_status:    Integer     read Fid_status write Fid_status;
    property id_price:     Integer     read Fid_price write Fid_price;
    property status_name:  WideString  Index (IS_OPTN) read Fstatus_name write Setstatus_name stored status_name_Specified;
    property price:        TXSDecimal  read Fprice write Fprice;
    property id_tax_group: Integer     read Fid_tax_group write Fid_tax_group;
    property tax_percent:  TXSDecimal  read Ftax_percent write Ftax_percent;
  end;



  // ************************************************************************ //
  // XML       : DragonGetPricelistResult, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  DragonGetPricelistResult = class(TRemotable)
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
  // XML       : detail_pl, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  detail_pl2 = class(TRemotable)
  private
    Fid_status: Integer;
    Fid_price: Integer;
    Fstatus_name: WideString;
    Fstatus_name_Specified: boolean;
    Fprice: TXSDecimal;
    Fid_tax_group: Integer;
    Ftax_percent: TXSDecimal;
    procedure Setstatus_name(Index: Integer; const AWideString: WideString);
    function  status_name_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property id_status:    Integer     read Fid_status write Fid_status;
    property id_price:     Integer     read Fid_price write Fid_price;
    property status_name:  WideString  Index (IS_OPTN) read Fstatus_name write Setstatus_name stored status_name_Specified;
    property price:        TXSDecimal  read Fprice write Fprice;
    property id_tax_group: Integer     read Fid_tax_group write Fid_tax_group;
    property tax_percent:  TXSDecimal  read Ftax_percent write Ftax_percent;
  end;



  // ************************************************************************ //
  // XML       : dragonData, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  dragonData2 = class(TRemotable)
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
  // XML       : detail_tt, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  detail_tt = class(TRemotable)
  private
    Fid_timetbl: Integer;
    Fhour: Int64;
    Finfo: WideString;
    Finfo_Specified: boolean;
    Ffree_qty: TXSDecimal;
    procedure Setinfo(Index: Integer; const AWideString: WideString);
    function  info_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property id_timetbl: Integer     read Fid_timetbl write Fid_timetbl;
    property hour:       Int64       read Fhour write Fhour;
    property info:       WideString  Index (IS_OPTN) read Finfo write Setinfo stored info_Specified;
    property free_qty:   TXSDecimal  read Ffree_qty write Ffree_qty;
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
  // XML       : detail_tt, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  detail_tt2 = class(TRemotable)
  private
    Fid_timetbl: Integer;
    Fhour: Int64;
    Finfo: WideString;
    Finfo_Specified: boolean;
    Ffree_qty: TXSDecimal;
    procedure Setinfo(Index: Integer; const AWideString: WideString);
    function  info_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property id_timetbl: Integer     read Fid_timetbl write Fid_timetbl;
    property hour:       Int64       read Fhour write Fhour;
    property info:       WideString  Index (IS_OPTN) read Finfo write Setinfo stored info_Specified;
    property free_qty:   TXSDecimal  read Ffree_qty write Ffree_qty;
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
  // XML       : reservation_detail, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  reservation_detail = class(TRemotable)
  private
    Fid_svc: Integer;
    Fid_svcevent: Integer;
    Fid_timetable: Integer;
    Fid_price: Integer;
    Fdate_svc: WideString;
    Fdate_svc_Specified: boolean;
    Fqty: TXSDecimal;
    Fsurvey_text: WideString;
    Fsurvey_text_Specified: boolean;
    Fresult: Integer;
    procedure Setdate_svc(Index: Integer; const AWideString: WideString);
    function  date_svc_Specified(Index: Integer): boolean;
    procedure Setsurvey_text(Index: Integer; const AWideString: WideString);
    function  survey_text_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property id_svc:       Integer     read Fid_svc write Fid_svc;
    property id_svcevent:  Integer     read Fid_svcevent write Fid_svcevent;
    property id_timetable: Integer     read Fid_timetable write Fid_timetable;
    property id_price:     Integer     read Fid_price write Fid_price;
    property date_svc:     WideString  Index (IS_OPTN) read Fdate_svc write Setdate_svc stored date_svc_Specified;
    property qty:          TXSDecimal  read Fqty write Fqty;
    property survey_text:  WideString  Index (IS_OPTN) read Fsurvey_text write Setsurvey_text stored survey_text_Specified;
    property result:       Integer     read Fresult write Fresult;
  end;



  // ************************************************************************ //
  // XML       : DragonSetReservationResult, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  DragonSetReservationResult = class(TRemotable)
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
  // XML       : reservation_detail, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  reservation_detail2 = class(TRemotable)
  private
    Fid_svc: Integer;
    Fid_svcevent: Integer;
    Fid_timetable: Integer;
    Fid_price: Integer;
    Fdate_svc: WideString;
    Fdate_svc_Specified: boolean;
    Fqty: TXSDecimal;
    Fsurvey_text: WideString;
    Fsurvey_text_Specified: boolean;
    Fresult: Integer;
    procedure Setdate_svc(Index: Integer; const AWideString: WideString);
    function  date_svc_Specified(Index: Integer): boolean;
    procedure Setsurvey_text(Index: Integer; const AWideString: WideString);
    function  survey_text_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property id_svc:       Integer     read Fid_svc write Fid_svc;
    property id_svcevent:  Integer     read Fid_svcevent write Fid_svcevent;
    property id_timetable: Integer     read Fid_timetable write Fid_timetable;
    property id_price:     Integer     read Fid_price write Fid_price;
    property date_svc:     WideString  Index (IS_OPTN) read Fdate_svc write Setdate_svc stored date_svc_Specified;
    property qty:          TXSDecimal  read Fqty write Fqty;
    property survey_text:  WideString  Index (IS_OPTN) read Fsurvey_text write Setsurvey_text stored survey_text_Specified;
    property result:       Integer     read Fresult write Fresult;
  end;



  // ************************************************************************ //
  // XML       : dragonData, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  dragonData4 = class(TRemotable)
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
  // XML       : reservation, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  reservation = class(TRemotable)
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

  Array_Of_detail_pl = array of detail_pl;      { "http://ros.si/mh"[Ubnd] }


  // ************************************************************************ //
  // XML       : pricelist, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  pricelist = class(TRemotable)
  private
    Fid_org: Integer;
    Fid_svc: Integer;
    Fdate_svc: WideString;
    Fdate_svc_Specified: boolean;
    Fresult: Integer;
    Fdetail_pl: Array_Of_detail_pl;
    Fdetail_pl_Specified: boolean;
    procedure Setdate_svc(Index: Integer; const AWideString: WideString);
    function  date_svc_Specified(Index: Integer): boolean;
    procedure Setdetail_pl(Index: Integer; const AArray_Of_detail_pl: Array_Of_detail_pl);
    function  detail_pl_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property id_org:    Integer             read Fid_org write Fid_org;
    property id_svc:    Integer             read Fid_svc write Fid_svc;
    property date_svc:  WideString          Index (IS_OPTN) read Fdate_svc write Setdate_svc stored date_svc_Specified;
    property result:    Integer             read Fresult write Fresult;
    property detail_pl: Array_Of_detail_pl  Index (IS_OPTN or IS_UNBD) read Fdetail_pl write Setdetail_pl stored detail_pl_Specified;
  end;

  Array_Of_detail_pl2 = array of detail_pl2;    { "http://ros.si/mh"[Ubnd] }


  // ************************************************************************ //
  // XML       : pricelist, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  pricelist2 = class(TRemotable)
  private
    Fid_org: Integer;
    Fid_svc: Integer;
    Fdate_svc: WideString;
    Fdate_svc_Specified: boolean;
    Fresult: Integer;
    Fdetail_pl: Array_Of_detail_pl2;
    Fdetail_pl_Specified: boolean;
    procedure Setdate_svc(Index: Integer; const AWideString: WideString);
    function  date_svc_Specified(Index: Integer): boolean;
    procedure Setdetail_pl(Index: Integer; const AArray_Of_detail_pl2: Array_Of_detail_pl2);
    function  detail_pl_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property id_org:    Integer              read Fid_org write Fid_org;
    property id_svc:    Integer              read Fid_svc write Fid_svc;
    property date_svc:  WideString           Index (IS_OPTN) read Fdate_svc write Setdate_svc stored date_svc_Specified;
    property result:    Integer              read Fresult write Fresult;
    property detail_pl: Array_Of_detail_pl2  Index (IS_OPTN or IS_UNBD) read Fdetail_pl write Setdetail_pl stored detail_pl_Specified;
  end;

  Array_Of_detail_tt = array of detail_tt;      { "http://ros.si/mh"[Ubnd] }


  // ************************************************************************ //
  // XML       : timetable, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  timetable = class(TRemotable)
  private
    Fid_org: Integer;
    Fid_svc: Integer;
    Fid_svcevent: Integer;
    Fdate_ttbl: WideString;
    Fdate_ttbl_Specified: boolean;
    Fresult: Byte;
    Fdetail_tt: Array_Of_detail_tt;
    Fdetail_tt_Specified: boolean;
    procedure Setdate_ttbl(Index: Integer; const AWideString: WideString);
    function  date_ttbl_Specified(Index: Integer): boolean;
    procedure Setdetail_tt(Index: Integer; const AArray_Of_detail_tt: Array_Of_detail_tt);
    function  detail_tt_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property id_org:      Integer             read Fid_org write Fid_org;
    property id_svc:      Integer             read Fid_svc write Fid_svc;
    property id_svcevent: Integer             read Fid_svcevent write Fid_svcevent;
    property date_ttbl:   WideString          Index (IS_OPTN) read Fdate_ttbl write Setdate_ttbl stored date_ttbl_Specified;
    property result:      Byte                read Fresult write Fresult;
    property detail_tt:   Array_Of_detail_tt  Index (IS_OPTN or IS_UNBD) read Fdetail_tt write Setdetail_tt stored detail_tt_Specified;
  end;

  Array_Of_detail_tt2 = array of detail_tt2;    { "http://ros.si/mh"[Ubnd] }


  // ************************************************************************ //
  // XML       : timetable, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  timetable2 = class(TRemotable)
  private
    Fid_org: Integer;
    Fid_svc: Integer;
    Fid_svcevent: Integer;
    Fdate_ttbl: WideString;
    Fdate_ttbl_Specified: boolean;
    Fresult: Byte;
    Fdetail_tt: Array_Of_detail_tt2;
    Fdetail_tt_Specified: boolean;
    procedure Setdate_ttbl(Index: Integer; const AWideString: WideString);
    function  date_ttbl_Specified(Index: Integer): boolean;
    procedure Setdetail_tt(Index: Integer; const AArray_Of_detail_tt2: Array_Of_detail_tt2);
    function  detail_tt_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property id_org:      Integer              read Fid_org write Fid_org;
    property id_svc:      Integer              read Fid_svc write Fid_svc;
    property id_svcevent: Integer              read Fid_svcevent write Fid_svcevent;
    property date_ttbl:   WideString           Index (IS_OPTN) read Fdate_ttbl write Setdate_ttbl stored date_ttbl_Specified;
    property result:      Byte                 read Fresult write Fresult;
    property detail_tt:   Array_Of_detail_tt2  Index (IS_OPTN or IS_UNBD) read Fdetail_tt write Setdetail_tt stored detail_tt_Specified;
  end;

  Array_Of_reservation_detail = array of reservation_detail;   { "http://ros.si/mh"[Ubnd] }


  // ************************************************************************ //
  // XML       : reservation, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  reservation3 = class(TRemotable)
  private
    Fid_tran: Integer;
    Fid_org: Integer;
    Fdate: WideString;
    Fdate_Specified: boolean;
    Fid_client: Integer;
    Fresult: Integer;
    Fnote: WideString;
    Fnote_Specified: boolean;
    Freservation_detail: Array_Of_reservation_detail;
    Freservation_detail_Specified: boolean;
    procedure Setdate(Index: Integer; const AWideString: WideString);
    function  date_Specified(Index: Integer): boolean;
    procedure Setnote(Index: Integer; const AWideString: WideString);
    function  note_Specified(Index: Integer): boolean;
    procedure Setreservation_detail(Index: Integer; const AArray_Of_reservation_detail: Array_Of_reservation_detail);
    function  reservation_detail_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property id_tran:            Integer                      read Fid_tran write Fid_tran;
    property id_org:             Integer                      read Fid_org write Fid_org;
    property date:               WideString                   Index (IS_OPTN) read Fdate write Setdate stored date_Specified;
    property id_client:          Integer                      read Fid_client write Fid_client;
    property result:             Integer                      read Fresult write Fresult;
    property note:               WideString                   Index (IS_OPTN) read Fnote write Setnote stored note_Specified;
    property reservation_detail: Array_Of_reservation_detail  Index (IS_OPTN or IS_UNBD) read Freservation_detail write Setreservation_detail stored reservation_detail_Specified;
  end;

  Array_Of_reservation_detail2 = array of reservation_detail2;   { "http://ros.si/mh"[Ubnd] }


  // ************************************************************************ //
  // XML       : reservation, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  reservation4 = class(TRemotable)
  private
    Fid_tran: Integer;
    Fid_org: Integer;
    Fdate: WideString;
    Fdate_Specified: boolean;
    Fid_client: Integer;
    Fresult: Integer;
    Fnote: WideString;
    Fnote_Specified: boolean;
    Freservation_detail: Array_Of_reservation_detail2;
    Freservation_detail_Specified: boolean;
    procedure Setdate(Index: Integer; const AWideString: WideString);
    function  date_Specified(Index: Integer): boolean;
    procedure Setnote(Index: Integer; const AWideString: WideString);
    function  note_Specified(Index: Integer): boolean;
    procedure Setreservation_detail(Index: Integer; const AArray_Of_reservation_detail2: Array_Of_reservation_detail2);
    function  reservation_detail_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property id_tran:            Integer                       read Fid_tran write Fid_tran;
    property id_org:             Integer                       read Fid_org write Fid_org;
    property date:               WideString                    Index (IS_OPTN) read Fdate write Setdate stored date_Specified;
    property id_client:          Integer                       read Fid_client write Fid_client;
    property result:             Integer                       read Fresult write Fresult;
    property note:               WideString                    Index (IS_OPTN) read Fnote write Setnote stored note_Specified;
    property reservation_detail: Array_Of_reservation_detail2  Index (IS_OPTN or IS_UNBD) read Freservation_detail write Setreservation_detail stored reservation_detail_Specified;
  end;


  // ************************************************************************ //
  // Namespace : http://ros.si/mh
  // soapAction: http://ros.si/mh/%operationName%
  // transport : http://schemas.xmlsoap.org/soap/http
  // style     : document
  // binding   : Service1Soap
  // service   : Service1
  // port      : Service1Soap
  // URL       : http://web.ros.si/ms/r16s/ros/service1.asmx
  // ************************************************************************ //
  Service1Soap = interface(IInvokable)
  ['{7B9908C7-5CCE-A3EB-6C7C-4BD23F32D0D8}']
    function  Echo(const stevilka: Integer): WideString; stdcall;
    function  MonitorWrite(const kljuc: WideString; const tekst: WideString; const tip: WideString; const minute: Integer): WideString; stdcall;
    function  FacilitySiReservation(const rq: FacilitySiReservationRqTp): ResponseType; stdcall;
    function  FacilitySiRoomStatus(const rq: ArrayOfRoomStatusTp): ResponseType; stdcall;
    function  GetProCentricXml(const port: Integer; const authHeader: WideString): WideString; stdcall;
    function  NotifyTV(const obratId: Integer): WideString; stdcall;
    function  PosPrinterTestPrint(const posPrinterId: Integer): WideString; stdcall;
    function  DragonGetPricelist(const dragonData: dragonData): DragonGetPricelistResult; stdcall;
    function  DragonGetTimeTable(const dragonData: dragonData2): DragonGetTimeTableResult; stdcall;
    function  DragonSetReservation(const dragonData: dragonData3): DragonSetReservationResult; stdcall;
    function  DragonCancelReservation(const dragonData: dragonData4): DragonCancelReservationResult; stdcall;
    function  AlternetCreate(const soba: WideString; const dan: TXSDateTime): gspot; stdcall;
  end;

function GetService1Soap(UseWSDL: Boolean=System.False; Addr: string=''; HTTPRIO: THTTPRIO = nil): Service1Soap;


implementation
  uses SysUtils, Global_params;

function GetService1Soap(UseWSDL: Boolean; Addr: string; HTTPRIO: THTTPRIO): Service1Soap;
const
  defWSDL = 'http://web.ros.si/ms/r16s/ros/service1.asmx?WSDL';
//  defURL  = 'http://web.ros.si/ms/r16s/ros/service1.asmx';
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
  for I := 0 to Length(Freservations)-1 do
    FreeAndNil(Freservations[I]);
  SetLength(Freservations, 0);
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

destructor ReservationTp.Destroy;
var
  I: Integer;
begin
  for I := 0 to Length(FTraces)-1 do
    FreeAndNil(FTraces[I]);
  SetLength(FTraces, 0);
  inherited Destroy;
end;

procedure ReservationTp.SetObject_(Index: Integer; const AWideString: WideString);
begin
  FObject_ := AWideString;
  FObject__Specified := True;
end;

function ReservationTp.Object__Specified(Index: Integer): boolean;
begin
  Result := FObject__Specified;
end;

procedure ReservationTp.SetRoom(Index: Integer; const AWideString: WideString);
begin
  FRoom := AWideString;
  FRoom_Specified := True;
end;

function ReservationTp.Room_Specified(Index: Integer): boolean;
begin
  Result := FRoom_Specified;
end;

procedure ReservationTp.SetReservationId(Index: Integer; const AWideString: WideString);
begin
  FReservationId := AWideString;
  FReservationId_Specified := True;
end;

function ReservationTp.ReservationId_Specified(Index: Integer): boolean;
begin
  Result := FReservationId_Specified;
end;

procedure ReservationTp.SetBookingId(Index: Integer; const AWideString: WideString);
begin
  FBookingId := AWideString;
  FBookingId_Specified := True;
end;

function ReservationTp.BookingId_Specified(Index: Integer): boolean;
begin
  Result := FBookingId_Specified;
end;

procedure ReservationTp.SetStatus(Index: Integer; const AWideString: WideString);
begin
  FStatus := AWideString;
  FStatus_Specified := True;
end;

function ReservationTp.Status_Specified(Index: Integer): boolean;
begin
  Result := FStatus_Specified;
end;

procedure ReservationTp.SetArrival(Index: Integer; const AWideString: WideString);
begin
  FArrival := AWideString;
  FArrival_Specified := True;
end;

function ReservationTp.Arrival_Specified(Index: Integer): boolean;
begin
  Result := FArrival_Specified;
end;

procedure ReservationTp.SetDeparture(Index: Integer; const AWideString: WideString);
begin
  FDeparture := AWideString;
  FDeparture_Specified := True;
end;

function ReservationTp.Departure_Specified(Index: Integer): boolean;
begin
  Result := FDeparture_Specified;
end;

procedure ReservationTp.SetCheckIn(Index: Integer; const AWideString: WideString);
begin
  FCheckIn := AWideString;
  FCheckIn_Specified := True;
end;

function ReservationTp.CheckIn_Specified(Index: Integer): boolean;
begin
  Result := FCheckIn_Specified;
end;

procedure ReservationTp.SetCheckOut(Index: Integer; const AWideString: WideString);
begin
  FCheckOut := AWideString;
  FCheckOut_Specified := True;
end;

function ReservationTp.CheckOut_Specified(Index: Integer): boolean;
begin
  Result := FCheckOut_Specified;
end;

procedure ReservationTp.SetCountry(Index: Integer; const AWideString: WideString);
begin
  FCountry := AWideString;
  FCountry_Specified := True;
end;

function ReservationTp.Country_Specified(Index: Integer): boolean;
begin
  Result := FCountry_Specified;
end;

procedure ReservationTp.SetRequest(Index: Integer; const AWideString: WideString);
begin
  FRequest := AWideString;
  FRequest_Specified := True;
end;

function ReservationTp.Request_Specified(Index: Integer): boolean;
begin
  Result := FRequest_Specified;
end;

procedure ReservationTp.SetAdults(Index: Integer; const AWideString: WideString);
begin
  FAdults := AWideString;
  FAdults_Specified := True;
end;

function ReservationTp.Adults_Specified(Index: Integer): boolean;
begin
  Result := FAdults_Specified;
end;

procedure ReservationTp.SetChildren(Index: Integer; const AWideString: WideString);
begin
  FChildren := AWideString;
  FChildren_Specified := True;
end;

function ReservationTp.Children_Specified(Index: Integer): boolean;
begin
  Result := FChildren_Specified;
end;

procedure ReservationTp.SetVip(Index: Integer; const AWideString: WideString);
begin
  FVip := AWideString;
  FVip_Specified := True;
end;

function ReservationTp.Vip_Specified(Index: Integer): boolean;
begin
  Result := FVip_Specified;
end;

procedure ReservationTp.SetFirstName(Index: Integer; const AWideString: WideString);
begin
  FFirstName := AWideString;
  FFirstName_Specified := True;
end;

function ReservationTp.FirstName_Specified(Index: Integer): boolean;
begin
  Result := FFirstName_Specified;
end;

procedure ReservationTp.SetLastName(Index: Integer; const AWideString: WideString);
begin
  FLastName := AWideString;
  FLastName_Specified := True;
end;

function ReservationTp.LastName_Specified(Index: Integer): boolean;
begin
  Result := FLastName_Specified;
end;

procedure ReservationTp.SetBirthDate(Index: Integer; const AWideString: WideString);
begin
  FBirthDate := AWideString;
  FBirthDate_Specified := True;
end;

function ReservationTp.BirthDate_Specified(Index: Integer): boolean;
begin
  Result := FBirthDate_Specified;
end;

procedure ReservationTp.SetGuestId(Index: Integer; const AWideString: WideString);
begin
  FGuestId := AWideString;
  FGuestId_Specified := True;
end;

function ReservationTp.GuestId_Specified(Index: Integer): boolean;
begin
  Result := FGuestId_Specified;
end;

procedure ReservationTp.SetGroupId(Index: Integer; const AWideString: WideString);
begin
  FGroupId := AWideString;
  FGroupId_Specified := True;
end;

function ReservationTp.GroupId_Specified(Index: Integer): boolean;
begin
  Result := FGroupId_Specified;
end;

procedure ReservationTp.SetGroupName(Index: Integer; const AWideString: WideString);
begin
  FGroupName := AWideString;
  FGroupName_Specified := True;
end;

function ReservationTp.GroupName_Specified(Index: Integer): boolean;
begin
  Result := FGroupName_Specified;
end;

procedure ReservationTp.SetTravelAgentId(Index: Integer; const AWideString: WideString);
begin
  FTravelAgentId := AWideString;
  FTravelAgentId_Specified := True;
end;

function ReservationTp.TravelAgentId_Specified(Index: Integer): boolean;
begin
  Result := FTravelAgentId_Specified;
end;

procedure ReservationTp.SetTravelAgentName(Index: Integer; const AWideString: WideString);
begin
  FTravelAgentName := AWideString;
  FTravelAgentName_Specified := True;
end;

function ReservationTp.TravelAgentName_Specified(Index: Integer): boolean;
begin
  Result := FTravelAgentName_Specified;
end;

procedure ReservationTp.SetCompanyId(Index: Integer; const AWideString: WideString);
begin
  FCompanyId := AWideString;
  FCompanyId_Specified := True;
end;

function ReservationTp.CompanyId_Specified(Index: Integer): boolean;
begin
  Result := FCompanyId_Specified;
end;

procedure ReservationTp.SetCompanyName(Index: Integer; const AWideString: WideString);
begin
  FCompanyName := AWideString;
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

procedure BookingTraceTp.SetDepartmentId(Index: Integer; const AWideString: WideString);
begin
  FDepartmentId := AWideString;
  FDepartmentId_Specified := True;
end;

function BookingTraceTp.DepartmentId_Specified(Index: Integer): boolean;
begin
  Result := FDepartmentId_Specified;
end;

procedure BookingTraceTp.SetMessage_(Index: Integer; const AWideString: WideString);
begin
  FMessage_ := AWideString;
  FMessage__Specified := True;
end;

function BookingTraceTp.Message__Specified(Index: Integer): boolean;
begin
  Result := FMessage__Specified;
end;

procedure ResponseType.Setfault(Index: Integer; const AWideString: WideString);
begin
  Ffault := AWideString;
  Ffault_Specified := True;
end;

function ResponseType.fault_Specified(Index: Integer): boolean;
begin
  Result := Ffault_Specified;
end;

procedure ResponseType.Setdata1(Index: Integer; const AWideString: WideString);
begin
  Fdata1 := AWideString;
  Fdata1_Specified := True;
end;

function ResponseType.data1_Specified(Index: Integer): boolean;
begin
  Result := Fdata1_Specified;
end;

procedure ResponseType.Setdata2(Index: Integer; const AWideString: WideString);
begin
  Fdata2 := AWideString;
  Fdata2_Specified := True;
end;

function ResponseType.data2_Specified(Index: Integer): boolean;
begin
  Result := Fdata2_Specified;
end;

procedure RoomStatusTp.SetObject_(Index: Integer; const AWideString: WideString);
begin
  FObject_ := AWideString;
  FObject__Specified := True;
end;

function RoomStatusTp.Object__Specified(Index: Integer): boolean;
begin
  Result := FObject__Specified;
end;

procedure RoomStatusTp.SetRoom(Index: Integer; const AWideString: WideString);
begin
  FRoom := AWideString;
  FRoom_Specified := True;
end;

function RoomStatusTp.Room_Specified(Index: Integer): boolean;
begin
  Result := FRoom_Specified;
end;

procedure RoomStatusTp.SetRoomStatusId(Index: Integer; const AWideString: WideString);
begin
  FRoomStatusId := AWideString;
  FRoomStatusId_Specified := True;
end;

function RoomStatusTp.RoomStatusId_Specified(Index: Integer): boolean;
begin
  Result := FRoomStatusId_Specified;
end;

procedure RoomStatusTp.SetBegin_(Index: Integer; const AWideString: WideString);
begin
  FBegin_ := AWideString;
  FBegin__Specified := True;
end;

function RoomStatusTp.Begin__Specified(Index: Integer): boolean;
begin
  Result := FBegin__Specified;
end;

procedure RoomStatusTp.SetEnd_(Index: Integer; const AWideString: WideString);
begin
  FEnd_ := AWideString;
  FEnd__Specified := True;
end;

function RoomStatusTp.End__Specified(Index: Integer): boolean;
begin
  Result := FEnd__Specified;
end;

procedure RoomStatusTp.SetCompleted(Index: Integer; const AWideString: WideString);
begin
  FCompleted := AWideString;
  FCompleted_Specified := True;
end;

function RoomStatusTp.Completed_Specified(Index: Integer): boolean;
begin
  Result := FCompleted_Specified;
end;

procedure RoomStatusTp.SetStatus(Index: Integer; const AWideString: WideString);
begin
  FStatus := AWideString;
  FStatus_Specified := True;
end;

function RoomStatusTp.Status_Specified(Index: Integer): boolean;
begin
  Result := FStatus_Specified;
end;

procedure RoomStatusTp.SetReason(Index: Integer; const AWideString: WideString);
begin
  FReason := AWideString;
  FReason_Specified := True;
end;

function RoomStatusTp.Reason_Specified(Index: Integer): boolean;
begin
  Result := FReason_Specified;
end;

destructor gspot.Destroy;
begin
  FreeAndNil(Fuser);
  inherited Destroy;
end;

procedure gspot.Seterror(Index: Integer; const AWideString: WideString);
begin
  Ferror := AWideString;
  Ferror_Specified := True;
end;

function gspot.error_Specified(Index: Integer): boolean;
begin
  Result := Ferror_Specified;
end;

procedure gspot.Seterrortxt(Index: Integer; const AWideString: WideString);
begin
  Ferrortxt := AWideString;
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

procedure gspotUserTp.Setusername(Index: Integer; const AWideString: WideString);
begin
  Fusername := AWideString;
  Fusername_Specified := True;
end;

function gspotUserTp.username_Specified(Index: Integer): boolean;
begin
  Result := Fusername_Specified;
end;

procedure gspotUserTp.Setpassword(Index: Integer; const AWideString: WideString);
begin
  Fpassword := AWideString;
  Fpassword_Specified := True;
end;

function gspotUserTp.password_Specified(Index: Integer): boolean;
begin
  Result := Fpassword_Specified;
end;

procedure gspotUserTp.Setduration(Index: Integer; const AWideString: WideString);
begin
  Fduration := AWideString;
  Fduration_Specified := True;
end;

function gspotUserTp.duration_Specified(Index: Integer): boolean;
begin
  Result := Fduration_Specified;
end;

destructor dragonData.Destroy;
begin
  FreeAndNil(Fpricelist);
  inherited Destroy;
end;

procedure dragonData.Setpricelist(Index: Integer; const Apricelist: pricelist);
begin
  Fpricelist := Apricelist;
  Fpricelist_Specified := True;
end;

function dragonData.pricelist_Specified(Index: Integer): boolean;
begin
  Result := Fpricelist_Specified;
end;

destructor detail_pl.Destroy;
begin
  FreeAndNil(Fprice);
  FreeAndNil(Ftax_percent);
  inherited Destroy;
end;

procedure detail_pl.Setstatus_name(Index: Integer; const AWideString: WideString);
begin
  Fstatus_name := AWideString;
  Fstatus_name_Specified := True;
end;

function detail_pl.status_name_Specified(Index: Integer): boolean;
begin
  Result := Fstatus_name_Specified;
end;

destructor DragonGetPricelistResult.Destroy;
begin
  FreeAndNil(Fpricelist);
  inherited Destroy;
end;

procedure DragonGetPricelistResult.Setpricelist(Index: Integer; const Apricelist2: pricelist2);
begin
  Fpricelist := Apricelist2;
  Fpricelist_Specified := True;
end;

function DragonGetPricelistResult.pricelist_Specified(Index: Integer): boolean;
begin
  Result := Fpricelist_Specified;
end;

destructor detail_pl2.Destroy;
begin
  FreeAndNil(Fprice);
  FreeAndNil(Ftax_percent);
  inherited Destroy;
end;

procedure detail_pl2.Setstatus_name(Index: Integer; const AWideString: WideString);
begin
  Fstatus_name := AWideString;
  Fstatus_name_Specified := True;
end;

function detail_pl2.status_name_Specified(Index: Integer): boolean;
begin
  Result := Fstatus_name_Specified;
end;

destructor dragonData2.Destroy;
begin
  FreeAndNil(Ftimetable);
  inherited Destroy;
end;

procedure dragonData2.Settimetable(Index: Integer; const Atimetable: timetable);
begin
  Ftimetable := Atimetable;
  Ftimetable_Specified := True;
end;

function dragonData2.timetable_Specified(Index: Integer): boolean;
begin
  Result := Ftimetable_Specified;
end;

destructor detail_tt.Destroy;
begin
  FreeAndNil(Ffree_qty);
  inherited Destroy;
end;

procedure detail_tt.Setinfo(Index: Integer; const AWideString: WideString);
begin
  Finfo := AWideString;
  Finfo_Specified := True;
end;

function detail_tt.info_Specified(Index: Integer): boolean;
begin
  Result := Finfo_Specified;
end;

destructor DragonGetTimeTableResult.Destroy;
begin
  FreeAndNil(Ftimetable);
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

destructor detail_tt2.Destroy;
begin
  FreeAndNil(Ffree_qty);
  inherited Destroy;
end;

procedure detail_tt2.Setinfo(Index: Integer; const AWideString: WideString);
begin
  Finfo := AWideString;
  Finfo_Specified := True;
end;

function detail_tt2.info_Specified(Index: Integer): boolean;
begin
  Result := Finfo_Specified;
end;

destructor dragonData3.Destroy;
begin
  FreeAndNil(Freservation);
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

destructor reservation_detail.Destroy;
begin
  FreeAndNil(Fqty);
  inherited Destroy;
end;

procedure reservation_detail.Setdate_svc(Index: Integer; const AWideString: WideString);
begin
  Fdate_svc := AWideString;
  Fdate_svc_Specified := True;
end;

function reservation_detail.date_svc_Specified(Index: Integer): boolean;
begin
  Result := Fdate_svc_Specified;
end;

procedure reservation_detail.Setsurvey_text(Index: Integer; const AWideString: WideString);
begin
  Fsurvey_text := AWideString;
  Fsurvey_text_Specified := True;
end;

function reservation_detail.survey_text_Specified(Index: Integer): boolean;
begin
  Result := Fsurvey_text_Specified;
end;

destructor DragonSetReservationResult.Destroy;
begin
  FreeAndNil(Freservation);
  inherited Destroy;
end;

procedure DragonSetReservationResult.Setreservation(Index: Integer; const Areservation4: reservation4);
begin
  Freservation := Areservation4;
  Freservation_Specified := True;
end;

function DragonSetReservationResult.reservation_Specified(Index: Integer): boolean;
begin
  Result := Freservation_Specified;
end;

destructor reservation_detail2.Destroy;
begin
  FreeAndNil(Fqty);
  inherited Destroy;
end;

procedure reservation_detail2.Setdate_svc(Index: Integer; const AWideString: WideString);
begin
  Fdate_svc := AWideString;
  Fdate_svc_Specified := True;
end;

function reservation_detail2.date_svc_Specified(Index: Integer): boolean;
begin
  Result := Fdate_svc_Specified;
end;

procedure reservation_detail2.Setsurvey_text(Index: Integer; const AWideString: WideString);
begin
  Fsurvey_text := AWideString;
  Fsurvey_text_Specified := True;
end;

function reservation_detail2.survey_text_Specified(Index: Integer): boolean;
begin
  Result := Fsurvey_text_Specified;
end;

destructor dragonData4.Destroy;
begin
  FreeAndNil(Freservation);
  inherited Destroy;
end;

procedure dragonData4.Setreservation(Index: Integer; const Areservation: reservation);
begin
  Freservation := Areservation;
  Freservation_Specified := True;
end;

function dragonData4.reservation_Specified(Index: Integer): boolean;
begin
  Result := Freservation_Specified;
end;

destructor DragonCancelReservationResult.Destroy;
begin
  FreeAndNil(Freservation);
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

destructor pricelist.Destroy;
var
  I: Integer;
begin
  for I := 0 to Length(Fdetail_pl)-1 do
    FreeAndNil(Fdetail_pl[I]);
  SetLength(Fdetail_pl, 0);
  inherited Destroy;
end;

procedure pricelist.Setdate_svc(Index: Integer; const AWideString: WideString);
begin
  Fdate_svc := AWideString;
  Fdate_svc_Specified := True;
end;

function pricelist.date_svc_Specified(Index: Integer): boolean;
begin
  Result := Fdate_svc_Specified;
end;

procedure pricelist.Setdetail_pl(Index: Integer; const AArray_Of_detail_pl: Array_Of_detail_pl);
begin
  Fdetail_pl := AArray_Of_detail_pl;
  Fdetail_pl_Specified := True;
end;

function pricelist.detail_pl_Specified(Index: Integer): boolean;
begin
  Result := Fdetail_pl_Specified;
end;

destructor pricelist2.Destroy;
var
  I: Integer;
begin
  for I := 0 to Length(Fdetail_pl)-1 do
    FreeAndNil(Fdetail_pl[I]);
  SetLength(Fdetail_pl, 0);
  inherited Destroy;
end;

procedure pricelist2.Setdate_svc(Index: Integer; const AWideString: WideString);
begin
  Fdate_svc := AWideString;
  Fdate_svc_Specified := True;
end;

function pricelist2.date_svc_Specified(Index: Integer): boolean;
begin
  Result := Fdate_svc_Specified;
end;

procedure pricelist2.Setdetail_pl(Index: Integer; const AArray_Of_detail_pl2: Array_Of_detail_pl2);
begin
  Fdetail_pl := AArray_Of_detail_pl2;
  Fdetail_pl_Specified := True;
end;

function pricelist2.detail_pl_Specified(Index: Integer): boolean;
begin
  Result := Fdetail_pl_Specified;
end;

destructor timetable.Destroy;
var
  I: Integer;
begin
  for I := 0 to Length(Fdetail_tt)-1 do
    FreeAndNil(Fdetail_tt[I]);
  SetLength(Fdetail_tt, 0);
  inherited Destroy;
end;

procedure timetable.Setdate_ttbl(Index: Integer; const AWideString: WideString);
begin
  Fdate_ttbl := AWideString;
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

destructor timetable2.Destroy;
var
  I: Integer;
begin
  for I := 0 to Length(Fdetail_tt)-1 do
    FreeAndNil(Fdetail_tt[I]);
  SetLength(Fdetail_tt, 0);
  inherited Destroy;
end;

procedure timetable2.Setdate_ttbl(Index: Integer; const AWideString: WideString);
begin
  Fdate_ttbl := AWideString;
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

destructor reservation3.Destroy;
var
  I: Integer;
begin
  for I := 0 to Length(Freservation_detail)-1 do
    FreeAndNil(Freservation_detail[I]);
  SetLength(Freservation_detail, 0);
  inherited Destroy;
end;

procedure reservation3.Setdate(Index: Integer; const AWideString: WideString);
begin
  Fdate := AWideString;
  Fdate_Specified := True;
end;

function reservation3.date_Specified(Index: Integer): boolean;
begin
  Result := Fdate_Specified;
end;

procedure reservation3.Setnote(Index: Integer; const AWideString: WideString);
begin
  Fnote := AWideString;
  Fnote_Specified := True;
end;

function reservation3.note_Specified(Index: Integer): boolean;
begin
  Result := Fnote_Specified;
end;

procedure reservation3.Setreservation_detail(Index: Integer; const AArray_Of_reservation_detail: Array_Of_reservation_detail);
begin
  Freservation_detail := AArray_Of_reservation_detail;
  Freservation_detail_Specified := True;
end;

function reservation3.reservation_detail_Specified(Index: Integer): boolean;
begin
  Result := Freservation_detail_Specified;
end;

destructor reservation4.Destroy;
var
  I: Integer;
begin
  for I := 0 to Length(Freservation_detail)-1 do
    FreeAndNil(Freservation_detail[I]);
  SetLength(Freservation_detail, 0);
  inherited Destroy;
end;

procedure reservation4.Setdate(Index: Integer; const AWideString: WideString);
begin
  Fdate := AWideString;
  Fdate_Specified := True;
end;

function reservation4.date_Specified(Index: Integer): boolean;
begin
  Result := Fdate_Specified;
end;

procedure reservation4.Setnote(Index: Integer; const AWideString: WideString);
begin
  Fnote := AWideString;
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

initialization
  InvRegistry.RegisterInterface(TypeInfo(Service1Soap), 'http://ros.si/mh', 'utf-8');
  InvRegistry.RegisterDefaultSOAPAction(TypeInfo(Service1Soap), 'http://ros.si/mh/%operationName%');
  InvRegistry.RegisterInvokeOptions(TypeInfo(Service1Soap), ioDocument);
  RemClassRegistry.RegisterXSInfo(TypeInfo(ArrayOfReservationTp), 'http://ros.si/mh', 'ArrayOfReservationTp');
  RemClassRegistry.RegisterXSClass(FacilitySiReservationRqTp, 'http://ros.si/mh', 'FacilitySiReservationRqTp');
  RemClassRegistry.RegisterXSInfo(TypeInfo(ArrayOfBookingTraceTp), 'http://ros.si/mh', 'ArrayOfBookingTraceTp');
  RemClassRegistry.RegisterXSClass(ReservationTp, 'http://ros.si/mh', 'ReservationTp');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(ReservationTp), 'Object_', 'Object');
  RemClassRegistry.RegisterXSClass(BookingTraceTp, 'http://ros.si/mh', 'BookingTraceTp');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(BookingTraceTp), 'Message_', 'Message');
  RemClassRegistry.RegisterXSClass(ResponseType, 'http://ros.si/mh', 'ResponseType');
  RemClassRegistry.RegisterXSInfo(TypeInfo(ArrayOfRoomStatusTp), 'http://ros.si/mh', 'ArrayOfRoomStatusTp');
  RemClassRegistry.RegisterXSClass(RoomStatusTp, 'http://ros.si/mh', 'RoomStatusTp');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(RoomStatusTp), 'Object_', 'Object');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(RoomStatusTp), 'Begin_', 'Begin');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(RoomStatusTp), 'End_', 'End');
  RemClassRegistry.RegisterXSClass(gspot, 'http://ros.si/mh', 'gspot');
  RemClassRegistry.RegisterXSClass(gspotUserTp, 'http://ros.si/mh', 'gspotUserTp');
  RemClassRegistry.RegisterXSClass(dragonData, 'http://ros.si/mh', 'dragonData');
  RemClassRegistry.RegisterXSClass(detail_pl, 'http://ros.si/mh', 'detail_pl');
  RemClassRegistry.RegisterXSClass(DragonGetPricelistResult, 'http://ros.si/mh', 'DragonGetPricelistResult');
  RemClassRegistry.RegisterXSClass(detail_pl2, 'http://ros.si/mh', 'detail_pl2', 'detail_pl');
  RemClassRegistry.RegisterXSClass(dragonData2, 'http://ros.si/mh', 'dragonData2', 'dragonData');
  RemClassRegistry.RegisterXSClass(detail_tt, 'http://ros.si/mh', 'detail_tt');
  RemClassRegistry.RegisterXSClass(DragonGetTimeTableResult, 'http://ros.si/mh', 'DragonGetTimeTableResult');
  RemClassRegistry.RegisterXSClass(detail_tt2, 'http://ros.si/mh', 'detail_tt2', 'detail_tt');
  RemClassRegistry.RegisterXSClass(dragonData3, 'http://ros.si/mh', 'dragonData3', 'dragonData');
  RemClassRegistry.RegisterXSClass(reservation_detail, 'http://ros.si/mh', 'reservation_detail');
  RemClassRegistry.RegisterXSClass(DragonSetReservationResult, 'http://ros.si/mh', 'DragonSetReservationResult');
  RemClassRegistry.RegisterXSClass(reservation_detail2, 'http://ros.si/mh', 'reservation_detail2', 'reservation_detail');
  RemClassRegistry.RegisterXSClass(dragonData4, 'http://ros.si/mh', 'dragonData4', 'dragonData');
  RemClassRegistry.RegisterXSClass(reservation, 'http://ros.si/mh', 'reservation');
  RemClassRegistry.RegisterXSClass(DragonCancelReservationResult, 'http://ros.si/mh', 'DragonCancelReservationResult');
  RemClassRegistry.RegisterXSClass(reservation2, 'http://ros.si/mh', 'reservation2', 'reservation');
  RemClassRegistry.RegisterXSInfo(TypeInfo(Array_Of_detail_pl), 'http://ros.si/mh', 'Array_Of_detail_pl');
  RemClassRegistry.RegisterXSClass(pricelist, 'http://ros.si/mh', 'pricelist');
  RemClassRegistry.RegisterXSInfo(TypeInfo(Array_Of_detail_pl2), 'http://ros.si/mh', 'Array_Of_detail_pl2', 'Array_Of_detail_pl');
  RemClassRegistry.RegisterXSClass(pricelist2, 'http://ros.si/mh', 'pricelist2', 'pricelist');
  RemClassRegistry.RegisterXSInfo(TypeInfo(Array_Of_detail_tt), 'http://ros.si/mh', 'Array_Of_detail_tt');
  RemClassRegistry.RegisterXSClass(timetable, 'http://ros.si/mh', 'timetable');
  RemClassRegistry.RegisterXSInfo(TypeInfo(Array_Of_detail_tt2), 'http://ros.si/mh', 'Array_Of_detail_tt2', 'Array_Of_detail_tt');
  RemClassRegistry.RegisterXSClass(timetable2, 'http://ros.si/mh', 'timetable2', 'timetable');
  RemClassRegistry.RegisterXSInfo(TypeInfo(Array_Of_reservation_detail), 'http://ros.si/mh', 'Array_Of_reservation_detail');
  RemClassRegistry.RegisterXSClass(reservation3, 'http://ros.si/mh', 'reservation3', 'reservation');
  RemClassRegistry.RegisterXSInfo(TypeInfo(Array_Of_reservation_detail2), 'http://ros.si/mh', 'Array_Of_reservation_detail2', 'Array_Of_reservation_detail');
  RemClassRegistry.RegisterXSClass(reservation4, 'http://ros.si/mh', 'reservation4', 'reservation');

end.
