                                    // ************************************************************************ //
// The types declared in this file were generated from data read from the
// WSDL File described below:
// WSDL     : http://web.ros.si/ora/r16s/ros/service1.asmx?WSDL
//  >Import : http://web.ros.si/ora/r16s/ros/service1.asmx?WSDL>0
//  >Import : http://web.ros.si/ora/r16s/ros/service1.asmx?WSDL>1
//  >Import : http://web.ros.si/ora/r16s/ros/service1.asmx?WSDL>2
// Encoding : utf-8
// Version  : 1.0
// (20. 01. 2020 09:07:31 - - $Rev: 90173 $)
// ************************************************************************ //

unit Facility1_wsdl;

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
  // !:int             - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:dateTime        - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:decimal         - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:base64Binary    - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:string          - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:boolean         - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:unsignedByte    - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:unsignedLong    - "http://www.w3.org/2001/XMLSchema"[Gbl]

  dragonData           = class;                 { "http://ros.si/mh"[Cplx] }
  DragonCancelReservationResult = class;        { "http://ros.si/mh"[Cplx] }
  reservation          = class;                 { "http://ros.si/mh"[Cplx] }
  reservation2         = class;                 { "http://ros.si/mh"[Cplx] }
  ResponseType         = class;                 { "http://ros.si/mh"[GblCplx] }
  RequestTp            = class;                 { "http://ros.si/mh"[GblCplx] }
  MbillsGetStatusRqTp  = class;                 { "http://ros.si/mh"[GblCplx] }
  MonetaRsTp           = class;                 { "http://ros.si/mh"[GblCplx] }
  GetTransactionStatusRsTp = class;             { "http://ros.si/mh"[GblCplx] }
  MbillsRefundRqTp     = class;                 { "http://ros.si/mh"[GblCplx] }
  GetTokenRsTp         = class;                 { "http://ros.si/mh"[GblCplx] }
  CancelTransactionRsTp = class;                { "http://ros.si/mh"[GblCplx] }
  ResponseTp           = class;                 { "http://ros.si/mh"[GblCplx] }
  MbillsRefundRsTp     = class;                 { "http://ros.si/mh"[GblCplx] }
  MbillsFursRsTp       = class;                 { "http://ros.si/mh"[GblCplx] }
  MbillsGetStatusRsTp  = class;                 { "http://ros.si/mh"[GblCplx] }
  MbillsSaleRsTp       = class;                 { "http://ros.si/mh"[GblCplx] }
  MbillsFursRqTp       = class;                 { "http://ros.si/mh"[GblCplx] }
  TransactionDetailsWs = class;                 { "http://www.mpay.si/mgw/ekanali/public/2007/03/29"[GblCplx] }
  reservation_detail   = class;                 { "http://ros.si/mh"[Cplx] }
  reservation3         = class;                 { "http://ros.si/mh"[Cplx] }
  gspot                = class;                 { "http://ros.si/mh"[GblCplx] }
  GetFileRsTp          = class;                 { "http://ros.si/mh"[GblCplx] }
  gspotUserTp          = class;                 { "http://ros.si/mh"[GblCplx] }
  BookingTraceTp       = class;                 { "http://ros.si/mh"[GblCplx] }
  MbillsSaleRqTp       = class;                 { "http://ros.si/mh"[GblCplx] }
  RoomStatusTp         = class;                 { "http://ros.si/mh"[GblCplx] }
  FacilitySiReservationRqTp = class;            { "http://ros.si/mh"[GblCplx] }
  ReservationTp        = class;                 { "http://ros.si/mh"[GblCplx] }
  GetNapakeRqTp        = class;                 { "http://ros.si/mh"[GblCplx] }
  dragonData2          = class;                 { "http://ros.si/mh"[Cplx] }
  timetable            = class;                 { "http://ros.si/mh"[Cplx] }
  DragonGetPricelistResult = class;             { "http://ros.si/mh"[Cplx] }
  detail_pl            = class;                 { "http://ros.si/mh"[Cplx] }
  detail_pl2           = class;                 { "http://ros.si/mh"[Cplx] }
  pricelist            = class;                 { "http://ros.si/mh"[Cplx] }
  reservation4         = class;                 { "http://ros.si/mh"[Cplx] }
  dragonData3          = class;                 { "http://ros.si/mh"[Cplx] }
  DragonSetReservationResult = class;           { "http://ros.si/mh"[Cplx] }
  reservation_detail2  = class;                 { "http://ros.si/mh"[Cplx] }
  DragonGetTimeTableResult = class;             { "http://ros.si/mh"[Cplx] }
  detail_tt            = class;                 { "http://ros.si/mh"[Cplx] }
  detail_tt2           = class;                 { "http://ros.si/mh"[Cplx] }
  timetable2           = class;                 { "http://ros.si/mh"[Cplx] }
  pricelist2           = class;                 { "http://ros.si/mh"[Cplx] }
  OpenedAgentEventsRsTp = class;                { "http://ros.si/mh"[GblCplx] }
  XsdNapakeZavObracunRsTp = class;              { "http://ros.si/mh"[GblCplx] }
  GetLastRsTp          = class;                 { "http://ros.si/mh"[GblCplx] }
  NapakaTp             = class;                 { "http://ros.si/mh"[GblCplx] }
  Person               = class;                 { "http://ros.si/mh"[GblCplx] }
  GetNapakeRsTp        = class;                 { "http://ros.si/mh"[GblCplx] }
  UpnQrKodaIzNizaRsTp  = class;                 { "http://ros.si/mh"[GblCplx] }
  DepositStandardIIRsTp = class;                { "http://ros.si/mh"[GblCplx] }
  dragonData4          = class;                 { "http://ros.si/mh"[Cplx] }
  UpnNalog             = class;                 { "http://ros.si/mh"[GblCplx] }
  ExtensionDataObject  = class;                 { "http://ros.si/mh"[GblCplx] }
  DocumentError        = class;                 { "http://ros.si/mh"[GblCplx] }
  DepositInvoiceRsTp   = class;                 { "http://ros.si/mh"[GblCplx] }

  Array_Of_reservation_detail = array of reservation_detail2;   { "http://ros.si/mh"[Ubnd] }


  // ************************************************************************ //
  // XML       : dragonData, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  dragonData = class(TRemotable)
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

  Array_Of_detail_tt = array of detail_tt2;     { "http://ros.si/mh"[Ubnd] }
  Array_Of_reservation_detail2 = array of reservation_detail;   { "http://ros.si/mh"[Ubnd] }
  Array_Of_detail_pl = array of detail_pl;      { "http://ros.si/mh"[Ubnd] }
  Array_Of_detail_tt2 = array of detail_tt;     { "http://ros.si/mh"[Ubnd] }


  // ************************************************************************ //
  // XML       : DragonCancelReservationResult, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  DragonCancelReservationResult = class(TRemotable)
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

  Array_Of_detail_pl2 = array of detail_pl2;    { "http://ros.si/mh"[Ubnd] }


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

  ArrayOfString = array of string;              { "http://ros.si/mh"[GblCplx] }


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

  guid            =  type string;      { "http://microsoft.com/wsdl/types/"[GblSmpl] }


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
  reservation3 = class(TRemotable)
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
  // XML       : GetFileRsTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  GetFileRsTp = class(ResponseType)
  private
    FFileName: string;
    FFileName_Specified: boolean;
    FFile_: TByteDynArray;
    FFile__Specified: boolean;
    procedure SetFileName(Index: Integer; const Astring: string);
    function  FileName_Specified(Index: Integer): boolean;
    procedure SetFile_(Index: Integer; const ATByteDynArray: TByteDynArray);
    function  File__Specified(Index: Integer): boolean;
  published
    property FileName: string         Index (IS_OPTN) read FFileName write SetFileName stored FileName_Specified;
    property File_:    TByteDynArray  Index (IS_OPTN) read FFile_ write SetFile_ stored File__Specified;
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

  ArrayOfRoomStatusTp = array of RoomStatusTp;   { "http://ros.si/mh"[GblCplx] }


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
  // XML       : dragonData, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  dragonData3 = class(TRemotable)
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
  // XML       : DragonSetReservationResult, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  DragonSetReservationResult = class(TRemotable)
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
  // XML       : UpnQrKodaIzNizaRsTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  UpnQrKodaIzNizaRsTp = class(ResponseType)
  private
    FKoda: TByteDynArray;
    FKoda_Specified: boolean;
    procedure SetKoda(Index: Integer; const ATByteDynArray: TByteDynArray);
    function  Koda_Specified(Index: Integer): boolean;
  published
    property Koda: TByteDynArray  Index (IS_OPTN) read FKoda write SetKoda stored Koda_Specified;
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
  // XML       : dragonData, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  dragonData4 = class(TRemotable)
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
  // XML       : ExtensionDataObject, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  ExtensionDataObject = class(TRemotable)
  private
  published
  end;



  // ************************************************************************ //
  // XML       : DocumentError, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  DocumentError = class(TRemotable)
  private
    FExtensionData: ExtensionDataObject;
    FExtensionData_Specified: boolean;
    FSection: string;
    FSection_Specified: boolean;
    FIsWarning: Boolean;
    FUserMessage: string;
    FUserMessage_Specified: boolean;
    procedure SetExtensionData(Index: Integer; const AExtensionDataObject: ExtensionDataObject);
    function  ExtensionData_Specified(Index: Integer): boolean;
    procedure SetSection(Index: Integer; const Astring: string);
    function  Section_Specified(Index: Integer): boolean;
    procedure SetUserMessage(Index: Integer; const Astring: string);
    function  UserMessage_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property ExtensionData: ExtensionDataObject  Index (IS_OPTN) read FExtensionData write SetExtensionData stored ExtensionData_Specified;
    property Section:       string               Index (IS_OPTN) read FSection write SetSection stored Section_Specified;
    property IsWarning:     Boolean              read FIsWarning write FIsWarning;
    property UserMessage:   string               Index (IS_OPTN) read FUserMessage write SetUserMessage stored UserMessage_Specified;
  end;

  ArrayOfDocumentError = array of DocumentError;   { "http://ros.si/mh"[GblCplx] }


  // ************************************************************************ //
  // XML       : DepositInvoiceRsTp, global, <complexType>
  // Namespace : http://ros.si/mh
  // ************************************************************************ //
  DepositInvoiceRsTp = class(ResponseType)
  private
    FStevilkaDokumenta: string;
    FStevilkaDokumenta_Specified: boolean;
    FNapake: ArrayOfDocumentError;
    FNapake_Specified: boolean;
    procedure SetStevilkaDokumenta(Index: Integer; const Astring: string);
    function  StevilkaDokumenta_Specified(Index: Integer): boolean;
    procedure SetNapake(Index: Integer; const AArrayOfDocumentError: ArrayOfDocumentError);
    function  Napake_Specified(Index: Integer): boolean;
  public
    destructor Destroy; override;
  published
    property StevilkaDokumenta: string                Index (IS_OPTN) read FStevilkaDokumenta write SetStevilkaDokumenta stored StevilkaDokumenta_Specified;
    property Napake:            ArrayOfDocumentError  Index (IS_OPTN) read FNapake write SetNapake stored Napake_Specified;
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
  // URL       : http://web.ros.si/ora/r16s/ros/service1.asmx
  // ************************************************************************ //
  Service1Soap = interface(IInvokable)
  ['{7B9908C7-5CCE-A3EB-6C7C-4BD23F32D0D8}']
    function  Echo(const stevilka: Integer): string; stdcall;
    function  AlternetCreate(const soba: string; const dan: TXSDateTime): gspot; stdcall;
    function  DsGetPdf(const dokumentId: Integer): GetFileRsTp; stdcall;
    function  DsSendMail(const dokumentId: Integer; const mailTo: string; const mailBcc: string): ResponseType; stdcall;
    function  DragonGetPricelist(const dragonData: dragonData4): DragonGetPricelistResult; stdcall;
    function  DragonGetTimeTable(const dragonData: dragonData2): DragonGetTimeTableResult; stdcall;
    function  DragonSetReservation(const dragonData: dragonData3): DragonSetReservationResult; stdcall;
    function  DragonCancelReservation(const dragonData: dragonData): DragonCancelReservationResult; stdcall;
    function  FacilitySiReservation(const rq: FacilitySiReservationRqTp): ResponseType; stdcall;
    function  FacilitySiRoomStatus(const rq: ArrayOfRoomStatusTp): ResponseType; stdcall;
    function  PosPrinterTestPrint(const posPrinterId: Integer): string; stdcall;
    function  GetProCentricXml(const port: Integer; const authHeader: string): string; stdcall;
    function  NotifyTV(const obratId: Integer): string; stdcall;
    function  MbillsSale(const rq: MbillsSaleRqTp): MbillsSaleRsTp; stdcall;
    function  MbillsGetStatus(const rq: MbillsGetStatusRqTp): MbillsGetStatusRsTp; stdcall;
    function  MbillsFurs(const rq: MbillsFursRqTp): MbillsFursRsTp; stdcall;
    function  MbillsRefund(const rq: MbillsRefundRqTp): MbillsRefundRsTp; stdcall;
    function  MonetaGetToken(const pin: string; const amount: string; const externalReferencceId: string; const delayedSale: Boolean; const delayTimeOut: Integer): GetTokenRsTp; stdcall;
    function  MonetaCancelTransaction(const pin: string; const transactionId: string): CancelTransactionRsTp; stdcall;
    function  MonetaGetTransactionStatus(const pin: string; const transactionId: string): GetTransactionStatusRsTp; stdcall;
    function  MonetaReverse(const pin: string; const referenceId: string): CancelTransactionRsTp; stdcall;
    function  MonitorWrite(const kljuc: string; const tekst: string; const tip: string; const minute: Integer): string; stdcall;
    function  MonitorGetNapake(const rq: GetNapakeRqTp; const osebaId: Integer): GetNapakeRsTp; stdcall;
    function  MonitorClrNapaka(const napakaId: Integer; const osebaId: Integer): ResponseType; stdcall;
    function  RcgOpenedAgentEvents(const email: string): OpenedAgentEventsRsTp; stdcall;
    function  RcgSetRosId(const rcgId: string; const rosId: string): ResponseType; stdcall;
    function  RcpShraniCert(const osebaId: Integer; const certifikat: TByteDynArray; const ime: string; const namen: string): ResponseType; stdcall;
    function  SfGetLast(const username: string): GetLastRsTp; stdcall;
    function  ZdrXsdNapakeZavObracun(const XmlZavObracun: string): XsdNapakeZavObracunRsTp; stdcall;
    function  ZdrDepositInvoice(const XmlZavObracun: string; const ClientDocumentNumber: string; const IgnoreWarnings: Boolean; const ValidateXmlZavObracun: Boolean; const osebaId: Integer; const geslo: string
                                ): DepositInvoiceRsTp; stdcall;
    function  ZdrDepositStandardII(const Cilj: string; const XmlZavObracun: string; const ClientDocumentNumber: string; const IgnoreWarnings: Boolean; const ValidateXmlZavObracun: Boolean; const osebaId: Integer;
                                   const geslo: string): DepositStandardIIRsTp; stdcall;
    function  UpnQrKodaIzNiza(const Niz: string; const Pikslov: Integer): UpnQrKodaIzNizaRsTp; stdcall;
    function  UpnQrKoda(const nalog: UpnNalog; const Pikslov: Integer): UpnQrKodaIzNizaRsTp; stdcall;
    function  TravelclickSend: ResponseType; stdcall;
  end;

function GetService1Soap(UseWSDL: Boolean=System.False; Addr: string=''; HTTPRIO: THTTPRIO = nil): Service1Soap;


implementation
  uses System.SysUtils, Global_params;

function GetService1Soap(UseWSDL: Boolean; Addr: string; HTTPRIO: THTTPRIO): Service1Soap;
const
  defWSDL = 'http://web.ros.si/ora/r16s/ros/service1.asmx?WSDL';
//  defURL  = 'http://web.ros.si/ora/r16s/ros/service1.asmx';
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


destructor dragonData.Destroy;
begin
  System.SysUtils.FreeAndNil(Freservation);
  inherited Destroy;
end;

procedure dragonData.Setreservation(Index: Integer; const Areservation2: reservation2);
begin
  Freservation := Areservation2;
  Freservation_Specified := True;
end;

function dragonData.reservation_Specified(Index: Integer): boolean;
begin
  Result := Freservation_Specified;
end;

destructor DragonCancelReservationResult.Destroy;
begin
  System.SysUtils.FreeAndNil(Freservation);
  inherited Destroy;
end;

procedure DragonCancelReservationResult.Setreservation(Index: Integer; const Areservation: reservation);
begin
  Freservation := Areservation;
  Freservation_Specified := True;
end;

function DragonCancelReservationResult.reservation_Specified(Index: Integer): boolean;
begin
  Result := Freservation_Specified;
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

destructor reservation3.Destroy;
var
  I: Integer;
begin
  for I := 0 to System.Length(Freservation_detail)-1 do
    System.SysUtils.FreeAndNil(Freservation_detail[I]);
  System.SetLength(Freservation_detail, 0);
  inherited Destroy;
end;

procedure reservation3.Setdate(Index: Integer; const Astring: string);
begin
  Fdate := Astring;
  Fdate_Specified := True;
end;

function reservation3.date_Specified(Index: Integer): boolean;
begin
  Result := Fdate_Specified;
end;

procedure reservation3.Setnote(Index: Integer; const Astring: string);
begin
  Fnote := Astring;
  Fnote_Specified := True;
end;

function reservation3.note_Specified(Index: Integer): boolean;
begin
  Result := Fnote_Specified;
end;

procedure reservation3.Setreservation_detail(Index: Integer; const AArray_Of_reservation_detail2: Array_Of_reservation_detail2);
begin
  Freservation_detail := AArray_Of_reservation_detail2;
  Freservation_detail_Specified := True;
end;

function reservation3.reservation_detail_Specified(Index: Integer): boolean;
begin
  Result := Freservation_detail_Specified;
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

procedure GetFileRsTp.SetFileName(Index: Integer; const Astring: string);
begin
  FFileName := Astring;
  FFileName_Specified := True;
end;

function GetFileRsTp.FileName_Specified(Index: Integer): boolean;
begin
  Result := FFileName_Specified;
end;

procedure GetFileRsTp.SetFile_(Index: Integer; const ATByteDynArray: TByteDynArray);
begin
  FFile_ := ATByteDynArray;
  FFile__Specified := True;
end;

function GetFileRsTp.File__Specified(Index: Integer): boolean;
begin
  Result := FFile__Specified;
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

procedure GetNapakeRqTp.SetTip(Index: Integer; const Astring: string);
begin
  FTip := Astring;
  FTip_Specified := True;
end;

function GetNapakeRqTp.Tip_Specified(Index: Integer): boolean;
begin
  Result := FTip_Specified;
end;

destructor dragonData2.Destroy;
begin
  System.SysUtils.FreeAndNil(Ftimetable);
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

procedure timetable.Setdetail_tt(Index: Integer; const AArray_Of_detail_tt2: Array_Of_detail_tt2);
begin
  Fdetail_tt := AArray_Of_detail_tt2;
  Fdetail_tt_Specified := True;
end;

function timetable.detail_tt_Specified(Index: Integer): boolean;
begin
  Result := Fdetail_tt_Specified;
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

procedure reservation4.Setreservation_detail(Index: Integer; const AArray_Of_reservation_detail: Array_Of_reservation_detail);
begin
  Freservation_detail := AArray_Of_reservation_detail;
  Freservation_detail_Specified := True;
end;

function reservation4.reservation_detail_Specified(Index: Integer): boolean;
begin
  Result := Freservation_detail_Specified;
end;

destructor dragonData3.Destroy;
begin
  System.SysUtils.FreeAndNil(Freservation);
  inherited Destroy;
end;

procedure dragonData3.Setreservation(Index: Integer; const Areservation4: reservation4);
begin
  Freservation := Areservation4;
  Freservation_Specified := True;
end;

function dragonData3.reservation_Specified(Index: Integer): boolean;
begin
  Result := Freservation_Specified;
end;

destructor DragonSetReservationResult.Destroy;
begin
  System.SysUtils.FreeAndNil(Freservation);
  inherited Destroy;
end;

procedure DragonSetReservationResult.Setreservation(Index: Integer; const Areservation3: reservation3);
begin
  Freservation := Areservation3;
  Freservation_Specified := True;
end;

function DragonSetReservationResult.reservation_Specified(Index: Integer): boolean;
begin
  Result := Freservation_Specified;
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

procedure timetable2.Setdetail_tt(Index: Integer; const AArray_Of_detail_tt: Array_Of_detail_tt);
begin
  Fdetail_tt := AArray_Of_detail_tt;
  Fdetail_tt_Specified := True;
end;

function timetable2.detail_tt_Specified(Index: Integer): boolean;
begin
  Result := Fdetail_tt_Specified;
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

procedure XsdNapakeZavObracunRsTp.SetNapake(Index: Integer; const AArrayOfString: ArrayOfString);
begin
  FNapake := AArrayOfString;
  FNapake_Specified := True;
end;

function XsdNapakeZavObracunRsTp.Napake_Specified(Index: Integer): boolean;
begin
  Result := FNapake_Specified;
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

procedure UpnQrKodaIzNizaRsTp.SetKoda(Index: Integer; const ATByteDynArray: TByteDynArray);
begin
  FKoda := ATByteDynArray;
  FKoda_Specified := True;
end;

function UpnQrKodaIzNizaRsTp.Koda_Specified(Index: Integer): boolean;
begin
  Result := FKoda_Specified;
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

destructor dragonData4.Destroy;
begin
  System.SysUtils.FreeAndNil(Fpricelist);
  inherited Destroy;
end;

procedure dragonData4.Setpricelist(Index: Integer; const Apricelist2: pricelist2);
begin
  Fpricelist := Apricelist2;
  Fpricelist_Specified := True;
end;

function dragonData4.pricelist_Specified(Index: Integer): boolean;
begin
  Result := Fpricelist_Specified;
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

destructor DocumentError.Destroy;
begin
  System.SysUtils.FreeAndNil(FExtensionData);
  inherited Destroy;
end;

procedure DocumentError.SetExtensionData(Index: Integer; const AExtensionDataObject: ExtensionDataObject);
begin
  FExtensionData := AExtensionDataObject;
  FExtensionData_Specified := True;
end;

function DocumentError.ExtensionData_Specified(Index: Integer): boolean;
begin
  Result := FExtensionData_Specified;
end;

procedure DocumentError.SetSection(Index: Integer; const Astring: string);
begin
  FSection := Astring;
  FSection_Specified := True;
end;

function DocumentError.Section_Specified(Index: Integer): boolean;
begin
  Result := FSection_Specified;
end;

procedure DocumentError.SetUserMessage(Index: Integer; const Astring: string);
begin
  FUserMessage := Astring;
  FUserMessage_Specified := True;
end;

function DocumentError.UserMessage_Specified(Index: Integer): boolean;
begin
  Result := FUserMessage_Specified;
end;

destructor DepositInvoiceRsTp.Destroy;
var
  I: Integer;
begin
  for I := 0 to System.Length(FNapake)-1 do
    System.SysUtils.FreeAndNil(FNapake[I]);
  System.SetLength(FNapake, 0);
  inherited Destroy;
end;

procedure DepositInvoiceRsTp.SetStevilkaDokumenta(Index: Integer; const Astring: string);
begin
  FStevilkaDokumenta := Astring;
  FStevilkaDokumenta_Specified := True;
end;

function DepositInvoiceRsTp.StevilkaDokumenta_Specified(Index: Integer): boolean;
begin
  Result := FStevilkaDokumenta_Specified;
end;

procedure DepositInvoiceRsTp.SetNapake(Index: Integer; const AArrayOfDocumentError: ArrayOfDocumentError);
begin
  FNapake := AArrayOfDocumentError;
  FNapake_Specified := True;
end;

function DepositInvoiceRsTp.Napake_Specified(Index: Integer): boolean;
begin
  Result := FNapake_Specified;
end;

initialization
  { Service1Soap }
  InvRegistry.RegisterInterface(TypeInfo(Service1Soap), 'http://ros.si/mh', 'utf-8');
  InvRegistry.RegisterDefaultSOAPAction(TypeInfo(Service1Soap), 'http://ros.si/mh/%operationName%');
  InvRegistry.RegisterInvokeOptions(TypeInfo(Service1Soap), ioDocument);
  { Service1Soap.Echo }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'Echo', '',
                                 '[ReturnName="EchoResult"]', IS_OPTN);
  { Service1Soap.AlternetCreate }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'AlternetCreate', '',
                                 '[ReturnName="AlternetCreateResult"]', IS_OPTN);
  { Service1Soap.DsGetPdf }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'DsGetPdf', '',
                                 '[ReturnName="DsGetPdfResult"]', IS_OPTN);
  { Service1Soap.DsSendMail }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'DsSendMail', '',
                                 '[ReturnName="DsSendMailResult"]', IS_OPTN);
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
  { Service1Soap.PosPrinterTestPrint }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'PosPrinterTestPrint', '',
                                 '[ReturnName="PosPrinterTestPrintResult"]', IS_OPTN);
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
  { Service1Soap.RcgOpenedAgentEvents }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'RcgOpenedAgentEvents', '',
                                 '[ReturnName="RcgOpenedAgentEventsResult"]', IS_OPTN);
  { Service1Soap.RcgSetRosId }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'RcgSetRosId', '',
                                 '[ReturnName="RcgSetRosIdResult"]', IS_OPTN);
  { Service1Soap.RcpShraniCert }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'RcpShraniCert', '',
                                 '[ReturnName="RcpShraniCertResult"]', IS_OPTN);
  { Service1Soap.SfGetLast }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'SfGetLast', '',
                                 '[ReturnName="SfGetLastResult"]', IS_OPTN);
  { Service1Soap.ZdrXsdNapakeZavObracun }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'ZdrXsdNapakeZavObracun', '',
                                 '[ReturnName="ZdrXsdNapakeZavObracunResult"]', IS_OPTN);
  { Service1Soap.ZdrDepositInvoice }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'ZdrDepositInvoice', '',
                                 '[ReturnName="ZdrDepositInvoiceResult"]', IS_OPTN);
  { Service1Soap.ZdrDepositStandardII }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'ZdrDepositStandardII', '',
                                 '[ReturnName="ZdrDepositStandardIIResult"]', IS_OPTN);
  { Service1Soap.UpnQrKodaIzNiza }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'UpnQrKodaIzNiza', '',
                                 '[ReturnName="UpnQrKodaIzNizaResult"]', IS_OPTN);
  { Service1Soap.UpnQrKoda }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'UpnQrKoda', '',
                                 '[ReturnName="UpnQrKodaResult"]', IS_OPTN);
  { Service1Soap.TravelclickSend }
  InvRegistry.RegisterMethodInfo(TypeInfo(Service1Soap), 'TravelclickSend', '',
                                 '[ReturnName="TravelclickSendResult"]', IS_OPTN);
  RemClassRegistry.RegisterXSInfo(TypeInfo(Array_Of_reservation_detail), 'http://ros.si/mh', 'Array_Of_reservation_detail');
  RemClassRegistry.RegisterXSClass(dragonData, 'http://ros.si/mh', 'dragonData');
  RemClassRegistry.RegisterXSInfo(TypeInfo(Array_Of_detail_tt), 'http://ros.si/mh', 'Array_Of_detail_tt');
  RemClassRegistry.RegisterXSInfo(TypeInfo(Array_Of_reservation_detail2), 'http://ros.si/mh', 'Array_Of_reservation_detail2', 'Array_Of_reservation_detail');
  RemClassRegistry.RegisterXSInfo(TypeInfo(Array_Of_detail_pl), 'http://ros.si/mh', 'Array_Of_detail_pl');
  RemClassRegistry.RegisterXSInfo(TypeInfo(Array_Of_detail_tt2), 'http://ros.si/mh', 'Array_Of_detail_tt2', 'Array_Of_detail_tt');
  RemClassRegistry.RegisterXSClass(DragonCancelReservationResult, 'http://ros.si/mh', 'DragonCancelReservationResult');
  RemClassRegistry.RegisterXSInfo(TypeInfo(Array_Of_detail_pl2), 'http://ros.si/mh', 'Array_Of_detail_pl2', 'Array_Of_detail_pl');
  RemClassRegistry.RegisterXSClass(reservation, 'http://ros.si/mh', 'reservation');
  RemClassRegistry.RegisterXSClass(reservation2, 'http://ros.si/mh', 'reservation2', 'reservation');
  RemClassRegistry.RegisterXSInfo(TypeInfo(ArrayOfString), 'http://ros.si/mh', 'ArrayOfString');
  RemClassRegistry.RegisterXSClass(ResponseType, 'http://ros.si/mh', 'ResponseType');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(ResponseType), 'strings', '[ArrayItemName="string"]');
  RemClassRegistry.RegisterXSClass(RequestTp, 'http://ros.si/mh', 'RequestTp');
  RemClassRegistry.RegisterXSClass(MbillsGetStatusRqTp, 'http://ros.si/mh', 'MbillsGetStatusRqTp');
  RemClassRegistry.RegisterXSClass(MonetaRsTp, 'http://ros.si/mh', 'MonetaRsTp');
  RemClassRegistry.RegisterXSClass(GetTransactionStatusRsTp, 'http://ros.si/mh', 'GetTransactionStatusRsTp');
  RemClassRegistry.RegisterXSClass(MbillsRefundRqTp, 'http://ros.si/mh', 'MbillsRefundRqTp');
  RemClassRegistry.RegisterXSClass(GetTokenRsTp, 'http://ros.si/mh', 'GetTokenRsTp');
  RemClassRegistry.RegisterXSClass(CancelTransactionRsTp, 'http://ros.si/mh', 'CancelTransactionRsTp');
  RemClassRegistry.RegisterXSClass(ResponseTp, 'http://ros.si/mh', 'ResponseTp');
  RemClassRegistry.RegisterXSClass(MbillsRefundRsTp, 'http://ros.si/mh', 'MbillsRefundRsTp');
  RemClassRegistry.RegisterXSClass(MbillsFursRsTp, 'http://ros.si/mh', 'MbillsFursRsTp');
  RemClassRegistry.RegisterXSClass(MbillsGetStatusRsTp, 'http://ros.si/mh', 'MbillsGetStatusRsTp');
  RemClassRegistry.RegisterXSClass(MbillsSaleRsTp, 'http://ros.si/mh', 'MbillsSaleRsTp');
  RemClassRegistry.RegisterXSClass(MbillsFursRqTp, 'http://ros.si/mh', 'MbillsFursRqTp');
  RemClassRegistry.RegisterXSInfo(TypeInfo(guid), 'http://microsoft.com/wsdl/types/', 'guid');
  RemClassRegistry.RegisterXSClass(TransactionDetailsWs, 'http://www.mpay.si/mgw/ekanali/public/2007/03/29', 'TransactionDetailsWs');
  RemClassRegistry.RegisterXSClass(reservation_detail, 'http://ros.si/mh', 'reservation_detail');
  RemClassRegistry.RegisterXSClass(reservation3, 'http://ros.si/mh', 'reservation3', 'reservation');
  RemClassRegistry.RegisterXSClass(gspot, 'http://ros.si/mh', 'gspot');
  RemClassRegistry.RegisterXSClass(GetFileRsTp, 'http://ros.si/mh', 'GetFileRsTp');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(GetFileRsTp), 'File_', '[ExtName="File"]');
  RemClassRegistry.RegisterXSClass(gspotUserTp, 'http://ros.si/mh', 'gspotUserTp');
  RemClassRegistry.RegisterXSInfo(TypeInfo(ArrayOfRoomStatusTp), 'http://ros.si/mh', 'ArrayOfRoomStatusTp');
  RemClassRegistry.RegisterXSClass(BookingTraceTp, 'http://ros.si/mh', 'BookingTraceTp');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(BookingTraceTp), 'Message_', '[ExtName="Message"]');
  RemClassRegistry.RegisterXSClass(MbillsSaleRqTp, 'http://ros.si/mh', 'MbillsSaleRqTp');
  RemClassRegistry.RegisterXSClass(RoomStatusTp, 'http://ros.si/mh', 'RoomStatusTp');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(RoomStatusTp), 'Object_', '[ExtName="Object"]');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(RoomStatusTp), 'Begin_', '[ExtName="Begin"]');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(RoomStatusTp), 'End_', '[ExtName="End"]');
  RemClassRegistry.RegisterXSInfo(TypeInfo(ArrayOfReservationTp), 'http://ros.si/mh', 'ArrayOfReservationTp');
  RemClassRegistry.RegisterXSClass(FacilitySiReservationRqTp, 'http://ros.si/mh', 'FacilitySiReservationRqTp');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(FacilitySiReservationRqTp), 'reservations', '[ArrayItemName="ReservationTp"]');
  RemClassRegistry.RegisterXSInfo(TypeInfo(ArrayOfBookingTraceTp), 'http://ros.si/mh', 'ArrayOfBookingTraceTp');
  RemClassRegistry.RegisterXSClass(ReservationTp, 'http://ros.si/mh', 'ReservationTp');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(ReservationTp), 'Object_', '[ExtName="Object"]');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(ReservationTp), 'Traces', '[ArrayItemName="BookingTraceTp"]');
  RemClassRegistry.RegisterXSClass(GetNapakeRqTp, 'http://ros.si/mh', 'GetNapakeRqTp');
  RemClassRegistry.RegisterXSClass(dragonData2, 'http://ros.si/mh', 'dragonData2', 'dragonData');
  RemClassRegistry.RegisterXSClass(timetable, 'http://ros.si/mh', 'timetable');
  RemClassRegistry.RegisterXSClass(DragonGetPricelistResult, 'http://ros.si/mh', 'DragonGetPricelistResult');
  RemClassRegistry.RegisterXSClass(detail_pl, 'http://ros.si/mh', 'detail_pl');
  RemClassRegistry.RegisterXSClass(detail_pl2, 'http://ros.si/mh', 'detail_pl2', 'detail_pl');
  RemClassRegistry.RegisterXSClass(pricelist, 'http://ros.si/mh', 'pricelist');
  RemClassRegistry.RegisterXSClass(reservation4, 'http://ros.si/mh', 'reservation4', 'reservation');
  RemClassRegistry.RegisterXSClass(dragonData3, 'http://ros.si/mh', 'dragonData3', 'dragonData');
  RemClassRegistry.RegisterXSClass(DragonSetReservationResult, 'http://ros.si/mh', 'DragonSetReservationResult');
  RemClassRegistry.RegisterXSClass(reservation_detail2, 'http://ros.si/mh', 'reservation_detail2', 'reservation_detail');
  RemClassRegistry.RegisterXSClass(DragonGetTimeTableResult, 'http://ros.si/mh', 'DragonGetTimeTableResult');
  RemClassRegistry.RegisterXSClass(detail_tt, 'http://ros.si/mh', 'detail_tt');
  RemClassRegistry.RegisterXSClass(detail_tt2, 'http://ros.si/mh', 'detail_tt2', 'detail_tt');
  RemClassRegistry.RegisterXSClass(timetable2, 'http://ros.si/mh', 'timetable2', 'timetable');
  RemClassRegistry.RegisterXSClass(pricelist2, 'http://ros.si/mh', 'pricelist2', 'pricelist');
  RemClassRegistry.RegisterXSInfo(TypeInfo(ArrayOfPerson), 'http://ros.si/mh', 'ArrayOfPerson');
  RemClassRegistry.RegisterXSClass(OpenedAgentEventsRsTp, 'http://ros.si/mh', 'OpenedAgentEventsRsTp');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(OpenedAgentEventsRsTp), 'Persons', '[ArrayItemName="Person"]');
  RemClassRegistry.RegisterXSClass(XsdNapakeZavObracunRsTp, 'http://ros.si/mh', 'XsdNapakeZavObracunRsTp');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(XsdNapakeZavObracunRsTp), 'Napake', '[ArrayItemName="string"]');
  RemClassRegistry.RegisterXSClass(GetLastRsTp, 'http://ros.si/mh', 'GetLastRsTp');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(GetLastRsTp), 'Message_', '[ExtName="Message"]');
  RemClassRegistry.RegisterXSInfo(TypeInfo(ArrayOfNapakaTp), 'http://ros.si/mh', 'ArrayOfNapakaTp');
  RemClassRegistry.RegisterXSClass(NapakaTp, 'http://ros.si/mh', 'NapakaTp');
  RemClassRegistry.RegisterXSClass(Person, 'http://ros.si/mh', 'Person');
  RemClassRegistry.RegisterXSClass(GetNapakeRsTp, 'http://ros.si/mh', 'GetNapakeRsTp');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(GetNapakeRsTp), 'Napake', '[ArrayItemName="NapakaTp"]');
  RemClassRegistry.RegisterXSClass(UpnQrKodaIzNizaRsTp, 'http://ros.si/mh', 'UpnQrKodaIzNizaRsTp');
  RemClassRegistry.RegisterXSClass(DepositStandardIIRsTp, 'http://ros.si/mh', 'DepositStandardIIRsTp');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(DepositStandardIIRsTp), 'Napake', '[ArrayItemName="string"]');
  RemClassRegistry.RegisterXSClass(dragonData4, 'http://ros.si/mh', 'dragonData4', 'dragonData');
  RemClassRegistry.RegisterXSClass(UpnNalog, 'http://ros.si/mh', 'UpnNalog');
  RemClassRegistry.RegisterXSClass(ExtensionDataObject, 'http://ros.si/mh', 'ExtensionDataObject');
  RemClassRegistry.RegisterXSClass(DocumentError, 'http://ros.si/mh', 'DocumentError');
  RemClassRegistry.RegisterXSInfo(TypeInfo(ArrayOfDocumentError), 'http://ros.si/mh', 'ArrayOfDocumentError');
  RemClassRegistry.RegisterXSClass(DepositInvoiceRsTp, 'http://ros.si/mh', 'DepositInvoiceRsTp');
  RemClassRegistry.RegisterExternalPropName(TypeInfo(DepositInvoiceRsTp), 'Napake', '[ArrayItemName="DocumentError"]');

end.
