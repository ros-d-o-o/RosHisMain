// ************************************************************************ //
// The types declared in this file were generated from data read from the
// WSDL File described below:
// WSDL     : http://192.168.2.150:8081/Lock?singleWsdl
//  >Import : http://192.168.2.150:8081/Lock?singleWsdl:0
//  >Import : http://192.168.2.150:8081/Lock?singleWsdl:1
// Encoding : utf-8
// Version  : 1.0
// (20.6.2016 12:06:47 - - $Rev: 10138 $)
// ************************************************************************ //

unit Lock;

interface

uses InvokeRegistry, SOAPHTTPClient, Types, XSBuiltIns;

const
  IS_OPTN = $0001;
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
  // !:string          - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:short           - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:int             - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:dateTime        - "http://www.w3.org/2001/XMLSchema"[Gbl]
  // !:boolean         - "http://www.w3.org/2001/XMLSchema"[Gbl]

  TestMethod           = class;                 { "http://tempuri.org/"[Lit][GblElm] }
  TestMethodResponse   = class;                 { "http://tempuri.org/"[Lit][GblElm] }
  Connect              = class;                 { "http://tempuri.org/"[Lit][GblElm] }
  ConnectResponse      = class;                 { "http://tempuri.org/"[Lit][GblElm] }
  Disconnect           = class;                 { "http://tempuri.org/"[Lit][GblElm] }
  DisconnectResponse   = class;                 { "http://tempuri.org/"[Lit][GblElm] }
  Initialize           = class;                 { "http://tempuri.org/"[Lit][GblElm] }
  InitializeResponse   = class;                 { "http://tempuri.org/"[Lit][GblElm] }
  CheckCardType        = class;                 { "http://tempuri.org/"[Lit][GblElm] }
  CheckCardTypeResponse = class;                { "http://tempuri.org/"[Lit][GblElm] }
  GetCardNumber        = class;                 { "http://tempuri.org/"[Lit][GblElm] }
  GetCardNumberResponse = class;                { "http://tempuri.org/"[Lit][GblElm] }
  GetAuthenticationCode = class;                { "http://tempuri.org/"[Lit][GblElm] }
  GetAuthenticationCodeResponse = class;        { "http://tempuri.org/"[Lit][GblElm] }
  ReadCard             = class;                 { "http://tempuri.org/"[Lit][GblElm] }
  ReadCardResponse     = class;                 { "http://tempuri.org/"[Lit][GblElm] }
  WriteCard            = class;                 { "http://tempuri.org/"[Lit][GblElm] }
  WriteCardResponse    = class;                 { "http://tempuri.org/"[Lit][GblElm] }
  DeleteCard           = class;                 { "http://tempuri.org/"[Lit][GblElm] }
  DeleteCardResponse   = class;                 { "http://tempuri.org/"[Lit][GblElm] }
  GetErrorDescription  = class;                 { "http://tempuri.org/"[Lit][GblElm] }
  GetErrorDescriptionResponse = class;          { "http://tempuri.org/"[Lit][GblElm] }



  // ************************************************************************ //
  // XML       : TestMethod, global, <element>
  // Namespace : http://tempuri.org/
  // Serializtn: [xoLiteralParam]
  // Info      : Wrapper
  // ************************************************************************ //
  TestMethod = class(TRemotable)
  private
    FtestString: WideString;
    FtestString_Specified: boolean;
    procedure SettestString(Index: Integer; const AWideString: WideString);
    function  testString_Specified(Index: Integer): boolean;
  public
    constructor Create; override;
  published
    property testString: WideString  Index (IS_OPTN or IS_NLBL) read FtestString write SettestString stored testString_Specified;
  end;



  // ************************************************************************ //
  // XML       : TestMethodResponse, global, <element>
  // Namespace : http://tempuri.org/
  // Serializtn: [xoLiteralParam]
  // Info      : Wrapper
  // ************************************************************************ //
  TestMethodResponse = class(TRemotable)
  private
    FTestMethodResult: WideString;
    FTestMethodResult_Specified: boolean;
    procedure SetTestMethodResult(Index: Integer; const AWideString: WideString);
    function  TestMethodResult_Specified(Index: Integer): boolean;
  public
    constructor Create; override;
  published
    property TestMethodResult: WideString  Index (IS_OPTN or IS_NLBL) read FTestMethodResult write SetTestMethodResult stored TestMethodResult_Specified;
  end;



  // ************************************************************************ //
  // XML       : Connect, global, <element>
  // Namespace : http://tempuri.org/
  // Serializtn: [xoLiteralParam]
  // Info      : Wrapper
  // ************************************************************************ //
  Connect = class(TRemotable)
  private
  public
    constructor Create; override;
  published
  end;



  // ************************************************************************ //
  // XML       : ConnectResponse, global, <element>
  // Namespace : http://tempuri.org/
  // Serializtn: [xoLiteralParam]
  // Info      : Wrapper
  // ************************************************************************ //
  ConnectResponse = class(TRemotable)
  private
    FConnectResult: Smallint;
    FConnectResult_Specified: boolean;
    procedure SetConnectResult(Index: Integer; const ASmallint: Smallint);
    function  ConnectResult_Specified(Index: Integer): boolean;
  public
    constructor Create; override;
  published
    property ConnectResult: Smallint  Index (IS_OPTN) read FConnectResult write SetConnectResult stored ConnectResult_Specified;
  end;



  // ************************************************************************ //
  // XML       : Disconnect, global, <element>
  // Namespace : http://tempuri.org/
  // Serializtn: [xoLiteralParam]
  // Info      : Wrapper
  // ************************************************************************ //
  Disconnect = class(TRemotable)
  private
  public
    constructor Create; override;
  published
  end;



  // ************************************************************************ //
  // XML       : DisconnectResponse, global, <element>
  // Namespace : http://tempuri.org/
  // Serializtn: [xoLiteralParam]
  // Info      : Wrapper
  // ************************************************************************ //
  DisconnectResponse = class(TRemotable)
  private
    FDisconnectResult: Smallint;
    FDisconnectResult_Specified: boolean;
    procedure SetDisconnectResult(Index: Integer; const ASmallint: Smallint);
    function  DisconnectResult_Specified(Index: Integer): boolean;
  public
    constructor Create; override;
  published
    property DisconnectResult: Smallint  Index (IS_OPTN) read FDisconnectResult write SetDisconnectResult stored DisconnectResult_Specified;
  end;



  // ************************************************************************ //
  // XML       : Initialize, global, <element>
  // Namespace : http://tempuri.org/
  // Serializtn: [xoLiteralParam]
  // Info      : Wrapper
  // ************************************************************************ //
  Initialize = class(TRemotable)
  private
    FauthCode: WideString;
    FauthCode_Specified: boolean;
    procedure SetauthCode(Index: Integer; const AWideString: WideString);
    function  authCode_Specified(Index: Integer): boolean;
  public
    constructor Create; override;
  published
    property authCode: WideString  Index (IS_OPTN or IS_NLBL) read FauthCode write SetauthCode stored authCode_Specified;
  end;



  // ************************************************************************ //
  // XML       : InitializeResponse, global, <element>
  // Namespace : http://tempuri.org/
  // Serializtn: [xoLiteralParam]
  // Info      : Wrapper
  // ************************************************************************ //
  InitializeResponse = class(TRemotable)
  private
    FInitializeResult: Smallint;
    FInitializeResult_Specified: boolean;
    procedure SetInitializeResult(Index: Integer; const ASmallint: Smallint);
    function  InitializeResult_Specified(Index: Integer): boolean;
  public
    constructor Create; override;
  published
    property InitializeResult: Smallint  Index (IS_OPTN) read FInitializeResult write SetInitializeResult stored InitializeResult_Specified;
  end;



  // ************************************************************************ //
  // XML       : CheckCardType, global, <element>
  // Namespace : http://tempuri.org/
  // Serializtn: [xoLiteralParam]
  // Info      : Wrapper
  // ************************************************************************ //
  CheckCardType = class(TRemotable)
  private
  public
    constructor Create; override;
  published
  end;



  // ************************************************************************ //
  // XML       : CheckCardTypeResponse, global, <element>
  // Namespace : http://tempuri.org/
  // Serializtn: [xoLiteralParam]
  // Info      : Wrapper
  // ************************************************************************ //
  CheckCardTypeResponse = class(TRemotable)
  private
    FCheckCardTypeResult: Smallint;
    FCheckCardTypeResult_Specified: boolean;
    FcardType: Integer;
    FcardType_Specified: boolean;
    procedure SetCheckCardTypeResult(Index: Integer; const ASmallint: Smallint);
    function  CheckCardTypeResult_Specified(Index: Integer): boolean;
    procedure SetcardType(Index: Integer; const AInteger: Integer);
    function  cardType_Specified(Index: Integer): boolean;
  public
    constructor Create; override;
  published
    property CheckCardTypeResult: Smallint  Index (IS_OPTN) read FCheckCardTypeResult write SetCheckCardTypeResult stored CheckCardTypeResult_Specified;
    property cardType:            Integer   Index (IS_OPTN) read FcardType write SetcardType stored cardType_Specified;
  end;



  // ************************************************************************ //
  // XML       : GetCardNumber, global, <element>
  // Namespace : http://tempuri.org/
  // Serializtn: [xoLiteralParam]
  // Info      : Wrapper
  // ************************************************************************ //
  GetCardNumber = class(TRemotable)
  private
    Fnumber: WideString;
    Fnumber_Specified: boolean;
    procedure Setnumber(Index: Integer; const AWideString: WideString);
    function  number_Specified(Index: Integer): boolean;
  public
    constructor Create; override;
  published
    property number: WideString  Index (IS_OPTN or IS_NLBL) read Fnumber write Setnumber stored number_Specified;
  end;



  // ************************************************************************ //
  // XML       : GetCardNumberResponse, global, <element>
  // Namespace : http://tempuri.org/
  // Serializtn: [xoLiteralParam]
  // Info      : Wrapper
  // ************************************************************************ //
  GetCardNumberResponse = class(TRemotable)
  private
    FGetCardNumberResult: Smallint;
    FGetCardNumberResult_Specified: boolean;
    Fnumber: WideString;
    Fnumber_Specified: boolean;
    procedure SetGetCardNumberResult(Index: Integer; const ASmallint: Smallint);
    function  GetCardNumberResult_Specified(Index: Integer): boolean;
    procedure Setnumber(Index: Integer; const AWideString: WideString);
    function  number_Specified(Index: Integer): boolean;
  public
    constructor Create; override;
  published
    property GetCardNumberResult: Smallint    Index (IS_OPTN) read FGetCardNumberResult write SetGetCardNumberResult stored GetCardNumberResult_Specified;
    property number:              WideString  Index (IS_OPTN or IS_NLBL) read Fnumber write Setnumber stored number_Specified;
  end;



  // ************************************************************************ //
  // XML       : GetAuthenticationCode, global, <element>
  // Namespace : http://tempuri.org/
  // Serializtn: [xoLiteralParam]
  // Info      : Wrapper
  // ************************************************************************ //
  GetAuthenticationCode = class(TRemotable)
  private
    FauthCode: WideString;
    FauthCode_Specified: boolean;
    procedure SetauthCode(Index: Integer; const AWideString: WideString);
    function  authCode_Specified(Index: Integer): boolean;
  public
    constructor Create; override;
  published
    property authCode: WideString  Index (IS_OPTN or IS_NLBL) read FauthCode write SetauthCode stored authCode_Specified;
  end;



  // ************************************************************************ //
  // XML       : GetAuthenticationCodeResponse, global, <element>
  // Namespace : http://tempuri.org/
  // Serializtn: [xoLiteralParam]
  // Info      : Wrapper
  // ************************************************************************ //
  GetAuthenticationCodeResponse = class(TRemotable)
  private
    FGetAuthenticationCodeResult: Smallint;
    FGetAuthenticationCodeResult_Specified: boolean;
    FauthCode: WideString;
    FauthCode_Specified: boolean;
    procedure SetGetAuthenticationCodeResult(Index: Integer; const ASmallint: Smallint);
    function  GetAuthenticationCodeResult_Specified(Index: Integer): boolean;
    procedure SetauthCode(Index: Integer; const AWideString: WideString);
    function  authCode_Specified(Index: Integer): boolean;
  public
    constructor Create; override;
  published
    property GetAuthenticationCodeResult: Smallint    Index (IS_OPTN) read FGetAuthenticationCodeResult write SetGetAuthenticationCodeResult stored GetAuthenticationCodeResult_Specified;
    property authCode:                    WideString  Index (IS_OPTN or IS_NLBL) read FauthCode write SetauthCode stored authCode_Specified;
  end;



  // ************************************************************************ //
  // XML       : ReadCard, global, <element>
  // Namespace : http://tempuri.org/
  // Serializtn: [xoLiteralParam]
  // Info      : Wrapper
  // ************************************************************************ //
  ReadCard = class(TRemotable)
  private
    FcardType: WideString;
    FcardType_Specified: boolean;
    FcardNumber: WideString;
    FcardNumber_Specified: boolean;
    Fbuilding: WideString;
    Fbuilding_Specified: boolean;
    Froom: WideString;
    Froom_Specified: boolean;
    FcommonDoors: WideString;
    FcommonDoors_Specified: boolean;
    FarrivalDate: TXSDateTime;
    FarrivalDate_Specified: boolean;
    FdepartureDate: TXSDateTime;
    FdepartureDate_Specified: boolean;
    FguestName: WideString;
    FguestName_Specified: boolean;
    procedure SetcardType(Index: Integer; const AWideString: WideString);
    function  cardType_Specified(Index: Integer): boolean;
    procedure SetcardNumber(Index: Integer; const AWideString: WideString);
    function  cardNumber_Specified(Index: Integer): boolean;
    procedure Setbuilding(Index: Integer; const AWideString: WideString);
    function  building_Specified(Index: Integer): boolean;
    procedure Setroom(Index: Integer; const AWideString: WideString);
    function  room_Specified(Index: Integer): boolean;
    procedure SetcommonDoors(Index: Integer; const AWideString: WideString);
    function  commonDoors_Specified(Index: Integer): boolean;
    procedure SetarrivalDate(Index: Integer; const ATXSDateTime: TXSDateTime);
    function  arrivalDate_Specified(Index: Integer): boolean;
    procedure SetdepartureDate(Index: Integer; const ATXSDateTime: TXSDateTime);
    function  departureDate_Specified(Index: Integer): boolean;
    procedure SetguestName(Index: Integer; const AWideString: WideString);
    function  guestName_Specified(Index: Integer): boolean;
  public
    constructor Create; override;
    destructor Destroy; override;
  published
    property cardType:      WideString   Index (IS_OPTN or IS_NLBL) read FcardType write SetcardType stored cardType_Specified;
    property cardNumber:    WideString   Index (IS_OPTN or IS_NLBL) read FcardNumber write SetcardNumber stored cardNumber_Specified;
    property building:      WideString   Index (IS_OPTN or IS_NLBL) read Fbuilding write Setbuilding stored building_Specified;
    property room:          WideString   Index (IS_OPTN or IS_NLBL) read Froom write Setroom stored room_Specified;
    property commonDoors:   WideString   Index (IS_OPTN or IS_NLBL) read FcommonDoors write SetcommonDoors stored commonDoors_Specified;
    property arrivalDate:   TXSDateTime  Index (IS_OPTN) read FarrivalDate write SetarrivalDate stored arrivalDate_Specified;
    property departureDate: TXSDateTime  Index (IS_OPTN) read FdepartureDate write SetdepartureDate stored departureDate_Specified;
    property guestName:     WideString   Index (IS_OPTN or IS_NLBL) read FguestName write SetguestName stored guestName_Specified;
  end;



  // ************************************************************************ //
  // XML       : ReadCardResponse, global, <element>
  // Namespace : http://tempuri.org/
  // Serializtn: [xoLiteralParam]
  // Info      : Wrapper
  // ************************************************************************ //
  ReadCardResponse = class(TRemotable)
  private
    FReadCardResult: Smallint;
    FReadCardResult_Specified: boolean;
    FcardType: WideString;
    FcardType_Specified: boolean;
    FcardNumber: WideString;
    FcardNumber_Specified: boolean;
    Fbuilding: WideString;
    Fbuilding_Specified: boolean;
    Froom: WideString;
    Froom_Specified: boolean;
    FcommonDoors: WideString;
    FcommonDoors_Specified: boolean;
    FarrivalDate: TXSDateTime;
    FarrivalDate_Specified: boolean;
    FdepartureDate: TXSDateTime;
    FdepartureDate_Specified: boolean;
    FguestName: WideString;
    FguestName_Specified: boolean;
    procedure SetReadCardResult(Index: Integer; const ASmallint: Smallint);
    function  ReadCardResult_Specified(Index: Integer): boolean;
    procedure SetcardType(Index: Integer; const AWideString: WideString);
    function  cardType_Specified(Index: Integer): boolean;
    procedure SetcardNumber(Index: Integer; const AWideString: WideString);
    function  cardNumber_Specified(Index: Integer): boolean;
    procedure Setbuilding(Index: Integer; const AWideString: WideString);
    function  building_Specified(Index: Integer): boolean;
    procedure Setroom(Index: Integer; const AWideString: WideString);
    function  room_Specified(Index: Integer): boolean;
    procedure SetcommonDoors(Index: Integer; const AWideString: WideString);
    function  commonDoors_Specified(Index: Integer): boolean;
    procedure SetarrivalDate(Index: Integer; const ATXSDateTime: TXSDateTime);
    function  arrivalDate_Specified(Index: Integer): boolean;
    procedure SetdepartureDate(Index: Integer; const ATXSDateTime: TXSDateTime);
    function  departureDate_Specified(Index: Integer): boolean;
    procedure SetguestName(Index: Integer; const AWideString: WideString);
    function  guestName_Specified(Index: Integer): boolean;
  public
    constructor Create; override;
    destructor Destroy; override;
  published
    property ReadCardResult: Smallint     Index (IS_OPTN) read FReadCardResult write SetReadCardResult stored ReadCardResult_Specified;
    property cardType:       WideString   Index (IS_OPTN or IS_NLBL) read FcardType write SetcardType stored cardType_Specified;
    property cardNumber:     WideString   Index (IS_OPTN or IS_NLBL) read FcardNumber write SetcardNumber stored cardNumber_Specified;
    property building:       WideString   Index (IS_OPTN or IS_NLBL) read Fbuilding write Setbuilding stored building_Specified;
    property room:           WideString   Index (IS_OPTN or IS_NLBL) read Froom write Setroom stored room_Specified;
    property commonDoors:    WideString   Index (IS_OPTN or IS_NLBL) read FcommonDoors write SetcommonDoors stored commonDoors_Specified;
    property arrivalDate:    TXSDateTime  Index (IS_OPTN) read FarrivalDate write SetarrivalDate stored arrivalDate_Specified;
    property departureDate:  TXSDateTime  Index (IS_OPTN) read FdepartureDate write SetdepartureDate stored departureDate_Specified;
    property guestName:      WideString   Index (IS_OPTN or IS_NLBL) read FguestName write SetguestName stored guestName_Specified;
  end;



  // ************************************************************************ //
  // XML       : WriteCard, global, <element>
  // Namespace : http://tempuri.org/
  // Serializtn: [xoLiteralParam]
  // Info      : Wrapper
  // ************************************************************************ //
  WriteCard = class(TRemotable)
  private
    FroomNumber: WideString;
    FroomNumber_Specified: boolean;
    FarrivalDate: TXSDateTime;
    FarrivalDate_Specified: boolean;
    FdepartureDate: TXSDateTime;
    FdepartureDate_Specified: boolean;
    FguestName: WideString;
    FguestName_Specified: boolean;
    FoperatorId: WideString;
    FoperatorId_Specified: boolean;
    FcommonDoors: WideString;
    FcommonDoors_Specified: boolean;
    FcreateCardDuplicate: Boolean;
    FcreateCardDuplicate_Specified: boolean;
    procedure SetroomNumber(Index: Integer; const AWideString: WideString);
    function  roomNumber_Specified(Index: Integer): boolean;
    procedure SetarrivalDate(Index: Integer; const ATXSDateTime: TXSDateTime);
    function  arrivalDate_Specified(Index: Integer): boolean;
    procedure SetdepartureDate(Index: Integer; const ATXSDateTime: TXSDateTime);
    function  departureDate_Specified(Index: Integer): boolean;
    procedure SetguestName(Index: Integer; const AWideString: WideString);
    function  guestName_Specified(Index: Integer): boolean;
    procedure SetoperatorId(Index: Integer; const AWideString: WideString);
    function  operatorId_Specified(Index: Integer): boolean;
    procedure SetcommonDoors(Index: Integer; const AWideString: WideString);
    function  commonDoors_Specified(Index: Integer): boolean;
    procedure SetcreateCardDuplicate(Index: Integer; const ABoolean: Boolean);
    function  createCardDuplicate_Specified(Index: Integer): boolean;
  public
    constructor Create; override;
    destructor Destroy; override;
  published
    property roomNumber:          WideString   Index (IS_OPTN or IS_NLBL) read FroomNumber write SetroomNumber stored roomNumber_Specified;
    property arrivalDate:         TXSDateTime  Index (IS_OPTN) read FarrivalDate write SetarrivalDate stored arrivalDate_Specified;
    property departureDate:       TXSDateTime  Index (IS_OPTN) read FdepartureDate write SetdepartureDate stored departureDate_Specified;
    property guestName:           WideString   Index (IS_OPTN or IS_NLBL) read FguestName write SetguestName stored guestName_Specified;
    property operatorId:          WideString   Index (IS_OPTN or IS_NLBL) read FoperatorId write SetoperatorId stored operatorId_Specified;
    property commonDoors:         WideString   Index (IS_OPTN or IS_NLBL) read FcommonDoors write SetcommonDoors stored commonDoors_Specified;
    property createCardDuplicate: Boolean      Index (IS_OPTN) read FcreateCardDuplicate write SetcreateCardDuplicate stored createCardDuplicate_Specified;
  end;



  // ************************************************************************ //
  // XML       : WriteCardResponse, global, <element>
  // Namespace : http://tempuri.org/
  // Serializtn: [xoLiteralParam]
  // Info      : Wrapper
  // ************************************************************************ //
  WriteCardResponse = class(TRemotable)
  private
    FWriteCardResult: Smallint;
    FWriteCardResult_Specified: boolean;
    procedure SetWriteCardResult(Index: Integer; const ASmallint: Smallint);
    function  WriteCardResult_Specified(Index: Integer): boolean;
  public
    constructor Create; override;
  published
    property WriteCardResult: Smallint  Index (IS_OPTN) read FWriteCardResult write SetWriteCardResult stored WriteCardResult_Specified;
  end;



  // ************************************************************************ //
  // XML       : DeleteCard, global, <element>
  // Namespace : http://tempuri.org/
  // Serializtn: [xoLiteralParam]
  // Info      : Wrapper
  // ************************************************************************ //
  DeleteCard = class(TRemotable)
  private
    FroomNumber: WideString;
    FroomNumber_Specified: boolean;
    procedure SetroomNumber(Index: Integer; const AWideString: WideString);
    function  roomNumber_Specified(Index: Integer): boolean;
  public
    constructor Create; override;
  published
    property roomNumber: WideString  Index (IS_OPTN or IS_NLBL) read FroomNumber write SetroomNumber stored roomNumber_Specified;
  end;



  // ************************************************************************ //
  // XML       : DeleteCardResponse, global, <element>
  // Namespace : http://tempuri.org/
  // Serializtn: [xoLiteralParam]
  // Info      : Wrapper
  // ************************************************************************ //
  DeleteCardResponse = class(TRemotable)
  private
    FDeleteCardResult: Smallint;
    FDeleteCardResult_Specified: boolean;
    procedure SetDeleteCardResult(Index: Integer; const ASmallint: Smallint);
    function  DeleteCardResult_Specified(Index: Integer): boolean;
  public
    constructor Create; override;
  published
    property DeleteCardResult: Smallint  Index (IS_OPTN) read FDeleteCardResult write SetDeleteCardResult stored DeleteCardResult_Specified;
  end;



  // ************************************************************************ //
  // XML       : GetErrorDescription, global, <element>
  // Namespace : http://tempuri.org/
  // Serializtn: [xoLiteralParam]
  // Info      : Wrapper
  // ************************************************************************ //
  GetErrorDescription = class(TRemotable)
  private
    FerrorCode: Smallint;
    FerrorCode_Specified: boolean;
    procedure SeterrorCode(Index: Integer; const ASmallint: Smallint);
    function  errorCode_Specified(Index: Integer): boolean;
  public
    constructor Create; override;
  published
    property errorCode: Smallint  Index (IS_OPTN) read FerrorCode write SeterrorCode stored errorCode_Specified;
  end;



  // ************************************************************************ //
  // XML       : GetErrorDescriptionResponse, global, <element>
  // Namespace : http://tempuri.org/
  // Serializtn: [xoLiteralParam]
  // Info      : Wrapper
  // ************************************************************************ //
  GetErrorDescriptionResponse = class(TRemotable)
  private
    FGetErrorDescriptionResult: WideString;
    FGetErrorDescriptionResult_Specified: boolean;
    procedure SetGetErrorDescriptionResult(Index: Integer; const AWideString: WideString);
    function  GetErrorDescriptionResult_Specified(Index: Integer): boolean;
  public
    constructor Create; override;
  published
    property GetErrorDescriptionResult: WideString  Index (IS_OPTN or IS_NLBL) read FGetErrorDescriptionResult write SetGetErrorDescriptionResult stored GetErrorDescriptionResult_Specified;
  end;


  // ************************************************************************ //
  // Namespace : http://tempuri.org/
  // soapAction: http://tempuri.org/IOrbitaSdkWrapper/%operationName%
  // transport : http://schemas.xmlsoap.org/soap/http
  // style     : document
  // binding   : BasicHttpBinding_IOrbitaSdkWrapper
  // service   : OrbitaSdkWrapper
  // port      : BasicHttpBinding_IOrbitaSdkWrapper
  // URL       : http://localhost:8081/Lock
  // ************************************************************************ //
  IOrbitaSdkWrapper = interface(IInvokable)
  ['{25430CE9-5AF3-3E26-EBEC-B0DD7A68F90F}']
    function  TestMethod(const parameters: TestMethod): TestMethodResponse; stdcall;
    function  Connect(const parameters: Connect): ConnectResponse; stdcall;
    function  Disconnect(const parameters: Disconnect): DisconnectResponse; stdcall;
    function  Initialize(const parameters: Initialize): InitializeResponse; stdcall;

    // Cannot unwrap: 
    //     - More than one strictly out element was found
    function  CheckCardType(const parameters: CheckCardType): CheckCardTypeResponse; stdcall;
    function  GetCardNumber(const parameters: GetCardNumber): GetCardNumberResponse; stdcall;
    function  GetAuthenticationCode(const parameters: GetAuthenticationCode): GetAuthenticationCodeResponse; stdcall;
    function  ReadCard(const parameters: ReadCard): ReadCardResponse; stdcall;
    function  WriteCard(const parameters: WriteCard): WriteCardResponse; stdcall;
    function  DeleteCard(const parameters: DeleteCard): DeleteCardResponse; stdcall;
    function  GetErrorDescription(const parameters: GetErrorDescription): GetErrorDescriptionResponse; stdcall;
  end;

function GetIOrbitaSdkWrapper(UseWSDL: Boolean=System.False; Addr: string=''; HTTPRIO: THTTPRIO = nil): IOrbitaSdkWrapper;


implementation
  uses SysUtils;

function GetIOrbitaSdkWrapper(UseWSDL: Boolean; Addr: string; HTTPRIO: THTTPRIO): IOrbitaSdkWrapper;
const
  defWSDL = 'http://192.168.2.150:8081/Lock?singleWsdl';
  defURL  = 'http://localhost:8081/Lock';
  defSvc  = 'OrbitaSdkWrapper';
  defPrt  = 'BasicHttpBinding_IOrbitaSdkWrapper';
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
    Result := (RIO as IOrbitaSdkWrapper);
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


constructor TestMethod.Create;
begin
  inherited Create;
  FSerializationOptions := [xoLiteralParam];
end;

procedure TestMethod.SettestString(Index: Integer; const AWideString: WideString);
begin
  FtestString := AWideString;
  FtestString_Specified := True;
end;

function TestMethod.testString_Specified(Index: Integer): boolean;
begin
  Result := FtestString_Specified;
end;

constructor TestMethodResponse.Create;
begin
  inherited Create;
  FSerializationOptions := [xoLiteralParam];
end;

procedure TestMethodResponse.SetTestMethodResult(Index: Integer; const AWideString: WideString);
begin
  FTestMethodResult := AWideString;
  FTestMethodResult_Specified := True;
end;

function TestMethodResponse.TestMethodResult_Specified(Index: Integer): boolean;
begin
  Result := FTestMethodResult_Specified;
end;

constructor Connect.Create;
begin
  inherited Create;
  FSerializationOptions := [xoLiteralParam];
end;

constructor ConnectResponse.Create;
begin
  inherited Create;
  FSerializationOptions := [xoLiteralParam];
end;

procedure ConnectResponse.SetConnectResult(Index: Integer; const ASmallint: Smallint);
begin
  FConnectResult := ASmallint;
  FConnectResult_Specified := True;
end;

function ConnectResponse.ConnectResult_Specified(Index: Integer): boolean;
begin
  Result := FConnectResult_Specified;
end;

constructor Disconnect.Create;
begin
  inherited Create;
  FSerializationOptions := [xoLiteralParam];
end;

constructor DisconnectResponse.Create;
begin
  inherited Create;
  FSerializationOptions := [xoLiteralParam];
end;

procedure DisconnectResponse.SetDisconnectResult(Index: Integer; const ASmallint: Smallint);
begin
  FDisconnectResult := ASmallint;
  FDisconnectResult_Specified := True;
end;

function DisconnectResponse.DisconnectResult_Specified(Index: Integer): boolean;
begin
  Result := FDisconnectResult_Specified;
end;

constructor Initialize.Create;
begin
  inherited Create;
  FSerializationOptions := [xoLiteralParam];
end;

procedure Initialize.SetauthCode(Index: Integer; const AWideString: WideString);
begin
  FauthCode := AWideString;
  FauthCode_Specified := True;
end;

function Initialize.authCode_Specified(Index: Integer): boolean;
begin
  Result := FauthCode_Specified;
end;

constructor InitializeResponse.Create;
begin
  inherited Create;
  FSerializationOptions := [xoLiteralParam];
end;

procedure InitializeResponse.SetInitializeResult(Index: Integer; const ASmallint: Smallint);
begin
  FInitializeResult := ASmallint;
  FInitializeResult_Specified := True;
end;

function InitializeResponse.InitializeResult_Specified(Index: Integer): boolean;
begin
  Result := FInitializeResult_Specified;
end;

constructor CheckCardType.Create;
begin
  inherited Create;
  FSerializationOptions := [xoLiteralParam];
end;

constructor CheckCardTypeResponse.Create;
begin
  inherited Create;
  FSerializationOptions := [xoLiteralParam];
end;

procedure CheckCardTypeResponse.SetCheckCardTypeResult(Index: Integer; const ASmallint: Smallint);
begin
  FCheckCardTypeResult := ASmallint;
  FCheckCardTypeResult_Specified := True;
end;

function CheckCardTypeResponse.CheckCardTypeResult_Specified(Index: Integer): boolean;
begin
  Result := FCheckCardTypeResult_Specified;
end;

procedure CheckCardTypeResponse.SetcardType(Index: Integer; const AInteger: Integer);
begin
  FcardType := AInteger;
  FcardType_Specified := True;
end;

function CheckCardTypeResponse.cardType_Specified(Index: Integer): boolean;
begin
  Result := FcardType_Specified;
end;

constructor GetCardNumber.Create;
begin
  inherited Create;
  FSerializationOptions := [xoLiteralParam];
end;

procedure GetCardNumber.Setnumber(Index: Integer; const AWideString: WideString);
begin
  Fnumber := AWideString;
  Fnumber_Specified := True;
end;

function GetCardNumber.number_Specified(Index: Integer): boolean;
begin
  Result := Fnumber_Specified;
end;

constructor GetCardNumberResponse.Create;
begin
  inherited Create;
  FSerializationOptions := [xoLiteralParam];
end;

procedure GetCardNumberResponse.SetGetCardNumberResult(Index: Integer; const ASmallint: Smallint);
begin
  FGetCardNumberResult := ASmallint;
  FGetCardNumberResult_Specified := True;
end;

function GetCardNumberResponse.GetCardNumberResult_Specified(Index: Integer): boolean;
begin
  Result := FGetCardNumberResult_Specified;
end;

procedure GetCardNumberResponse.Setnumber(Index: Integer; const AWideString: WideString);
begin
  Fnumber := AWideString;
  Fnumber_Specified := True;
end;

function GetCardNumberResponse.number_Specified(Index: Integer): boolean;
begin
  Result := Fnumber_Specified;
end;

constructor GetAuthenticationCode.Create;
begin
  inherited Create;
  FSerializationOptions := [xoLiteralParam];
end;

procedure GetAuthenticationCode.SetauthCode(Index: Integer; const AWideString: WideString);
begin
  FauthCode := AWideString;
  FauthCode_Specified := True;
end;

function GetAuthenticationCode.authCode_Specified(Index: Integer): boolean;
begin
  Result := FauthCode_Specified;
end;

constructor GetAuthenticationCodeResponse.Create;
begin
  inherited Create;
  FSerializationOptions := [xoLiteralParam];
end;

procedure GetAuthenticationCodeResponse.SetGetAuthenticationCodeResult(Index: Integer; const ASmallint: Smallint);
begin
  FGetAuthenticationCodeResult := ASmallint;
  FGetAuthenticationCodeResult_Specified := True;
end;

function GetAuthenticationCodeResponse.GetAuthenticationCodeResult_Specified(Index: Integer): boolean;
begin
  Result := FGetAuthenticationCodeResult_Specified;
end;

procedure GetAuthenticationCodeResponse.SetauthCode(Index: Integer; const AWideString: WideString);
begin
  FauthCode := AWideString;
  FauthCode_Specified := True;
end;

function GetAuthenticationCodeResponse.authCode_Specified(Index: Integer): boolean;
begin
  Result := FauthCode_Specified;
end;

constructor ReadCard.Create;
begin
  inherited Create;
  FSerializationOptions := [xoLiteralParam];
end;

destructor ReadCard.Destroy;
begin
  FreeAndNil(FarrivalDate);
  FreeAndNil(FdepartureDate);
  inherited Destroy;
end;

procedure ReadCard.SetcardType(Index: Integer; const AWideString: WideString);
begin
  FcardType := AWideString;
  FcardType_Specified := True;
end;

function ReadCard.cardType_Specified(Index: Integer): boolean;
begin
  Result := FcardType_Specified;
end;

procedure ReadCard.SetcardNumber(Index: Integer; const AWideString: WideString);
begin
  FcardNumber := AWideString;
  FcardNumber_Specified := True;
end;

function ReadCard.cardNumber_Specified(Index: Integer): boolean;
begin
  Result := FcardNumber_Specified;
end;

procedure ReadCard.Setbuilding(Index: Integer; const AWideString: WideString);
begin
  Fbuilding := AWideString;
  Fbuilding_Specified := True;
end;

function ReadCard.building_Specified(Index: Integer): boolean;
begin
  Result := Fbuilding_Specified;
end;

procedure ReadCard.Setroom(Index: Integer; const AWideString: WideString);
begin
  Froom := AWideString;
  Froom_Specified := True;
end;

function ReadCard.room_Specified(Index: Integer): boolean;
begin
  Result := Froom_Specified;
end;

procedure ReadCard.SetcommonDoors(Index: Integer; const AWideString: WideString);
begin
  FcommonDoors := AWideString;
  FcommonDoors_Specified := True;
end;

function ReadCard.commonDoors_Specified(Index: Integer): boolean;
begin
  Result := FcommonDoors_Specified;
end;

procedure ReadCard.SetarrivalDate(Index: Integer; const ATXSDateTime: TXSDateTime);
begin
  FarrivalDate := ATXSDateTime;
  FarrivalDate_Specified := True;
end;

function ReadCard.arrivalDate_Specified(Index: Integer): boolean;
begin
  Result := FarrivalDate_Specified;
end;

procedure ReadCard.SetdepartureDate(Index: Integer; const ATXSDateTime: TXSDateTime);
begin
  FdepartureDate := ATXSDateTime;
  FdepartureDate_Specified := True;
end;

function ReadCard.departureDate_Specified(Index: Integer): boolean;
begin
  Result := FdepartureDate_Specified;
end;

procedure ReadCard.SetguestName(Index: Integer; const AWideString: WideString);
begin
  FguestName := AWideString;
  FguestName_Specified := True;
end;

function ReadCard.guestName_Specified(Index: Integer): boolean;
begin
  Result := FguestName_Specified;
end;

constructor ReadCardResponse.Create;
begin
  inherited Create;
  FSerializationOptions := [xoLiteralParam];
end;

destructor ReadCardResponse.Destroy;
begin
  FreeAndNil(FarrivalDate);
  FreeAndNil(FdepartureDate);
  inherited Destroy;
end;

procedure ReadCardResponse.SetReadCardResult(Index: Integer; const ASmallint: Smallint);
begin
  FReadCardResult := ASmallint;
  FReadCardResult_Specified := True;
end;

function ReadCardResponse.ReadCardResult_Specified(Index: Integer): boolean;
begin
  Result := FReadCardResult_Specified;
end;

procedure ReadCardResponse.SetcardType(Index: Integer; const AWideString: WideString);
begin
  FcardType := AWideString;
  FcardType_Specified := True;
end;

function ReadCardResponse.cardType_Specified(Index: Integer): boolean;
begin
  Result := FcardType_Specified;
end;

procedure ReadCardResponse.SetcardNumber(Index: Integer; const AWideString: WideString);
begin
  FcardNumber := AWideString;
  FcardNumber_Specified := True;
end;

function ReadCardResponse.cardNumber_Specified(Index: Integer): boolean;
begin
  Result := FcardNumber_Specified;
end;

procedure ReadCardResponse.Setbuilding(Index: Integer; const AWideString: WideString);
begin
  Fbuilding := AWideString;
  Fbuilding_Specified := True;
end;

function ReadCardResponse.building_Specified(Index: Integer): boolean;
begin
  Result := Fbuilding_Specified;
end;

procedure ReadCardResponse.Setroom(Index: Integer; const AWideString: WideString);
begin
  Froom := AWideString;
  Froom_Specified := True;
end;

function ReadCardResponse.room_Specified(Index: Integer): boolean;
begin
  Result := Froom_Specified;
end;

procedure ReadCardResponse.SetcommonDoors(Index: Integer; const AWideString: WideString);
begin
  FcommonDoors := AWideString;
  FcommonDoors_Specified := True;
end;

function ReadCardResponse.commonDoors_Specified(Index: Integer): boolean;
begin
  Result := FcommonDoors_Specified;
end;

procedure ReadCardResponse.SetarrivalDate(Index: Integer; const ATXSDateTime: TXSDateTime);
begin
  FarrivalDate := ATXSDateTime;
  FarrivalDate_Specified := True;
end;

function ReadCardResponse.arrivalDate_Specified(Index: Integer): boolean;
begin
  Result := FarrivalDate_Specified;
end;

procedure ReadCardResponse.SetdepartureDate(Index: Integer; const ATXSDateTime: TXSDateTime);
begin
  FdepartureDate := ATXSDateTime;
  FdepartureDate_Specified := True;
end;

function ReadCardResponse.departureDate_Specified(Index: Integer): boolean;
begin
  Result := FdepartureDate_Specified;
end;

procedure ReadCardResponse.SetguestName(Index: Integer; const AWideString: WideString);
begin
  FguestName := AWideString;
  FguestName_Specified := True;
end;

function ReadCardResponse.guestName_Specified(Index: Integer): boolean;
begin
  Result := FguestName_Specified;
end;

constructor WriteCard.Create;
begin
  inherited Create;
  FSerializationOptions := [xoLiteralParam];
end;

destructor WriteCard.Destroy;
begin
  FreeAndNil(FarrivalDate);
  FreeAndNil(FdepartureDate);
  inherited Destroy;
end;

procedure WriteCard.SetroomNumber(Index: Integer; const AWideString: WideString);
begin
  FroomNumber := AWideString;
  FroomNumber_Specified := True;
end;

function WriteCard.roomNumber_Specified(Index: Integer): boolean;
begin
  Result := FroomNumber_Specified;
end;

procedure WriteCard.SetarrivalDate(Index: Integer; const ATXSDateTime: TXSDateTime);
begin
  FarrivalDate := ATXSDateTime;
  FarrivalDate_Specified := True;
end;

function WriteCard.arrivalDate_Specified(Index: Integer): boolean;
begin
  Result := FarrivalDate_Specified;
end;

procedure WriteCard.SetdepartureDate(Index: Integer; const ATXSDateTime: TXSDateTime);
begin
  FdepartureDate := ATXSDateTime;
  FdepartureDate_Specified := True;
end;

function WriteCard.departureDate_Specified(Index: Integer): boolean;
begin
  Result := FdepartureDate_Specified;
end;

procedure WriteCard.SetguestName(Index: Integer; const AWideString: WideString);
begin
  FguestName := AWideString;
  FguestName_Specified := True;
end;

function WriteCard.guestName_Specified(Index: Integer): boolean;
begin
  Result := FguestName_Specified;
end;

procedure WriteCard.SetoperatorId(Index: Integer; const AWideString: WideString);
begin
  FoperatorId := AWideString;
  FoperatorId_Specified := True;
end;

function WriteCard.operatorId_Specified(Index: Integer): boolean;
begin
  Result := FoperatorId_Specified;
end;

procedure WriteCard.SetcommonDoors(Index: Integer; const AWideString: WideString);
begin
  FcommonDoors := AWideString;
  FcommonDoors_Specified := True;
end;

function WriteCard.commonDoors_Specified(Index: Integer): boolean;
begin
  Result := FcommonDoors_Specified;
end;

procedure WriteCard.SetcreateCardDuplicate(Index: Integer; const ABoolean: Boolean);
begin
  FcreateCardDuplicate := ABoolean;
  FcreateCardDuplicate_Specified := True;
end;

function WriteCard.createCardDuplicate_Specified(Index: Integer): boolean;
begin
  Result := FcreateCardDuplicate_Specified;
end;

constructor WriteCardResponse.Create;
begin
  inherited Create;
  FSerializationOptions := [xoLiteralParam];
end;

procedure WriteCardResponse.SetWriteCardResult(Index: Integer; const ASmallint: Smallint);
begin
  FWriteCardResult := ASmallint;
  FWriteCardResult_Specified := True;
end;

function WriteCardResponse.WriteCardResult_Specified(Index: Integer): boolean;
begin
  Result := FWriteCardResult_Specified;
end;

constructor DeleteCard.Create;
begin
  inherited Create;
  FSerializationOptions := [xoLiteralParam];
end;

procedure DeleteCard.SetroomNumber(Index: Integer; const AWideString: WideString);
begin
  FroomNumber := AWideString;
  FroomNumber_Specified := True;
end;

function DeleteCard.roomNumber_Specified(Index: Integer): boolean;
begin
  Result := FroomNumber_Specified;
end;

constructor DeleteCardResponse.Create;
begin
  inherited Create;
  FSerializationOptions := [xoLiteralParam];
end;

procedure DeleteCardResponse.SetDeleteCardResult(Index: Integer; const ASmallint: Smallint);
begin
  FDeleteCardResult := ASmallint;
  FDeleteCardResult_Specified := True;
end;

function DeleteCardResponse.DeleteCardResult_Specified(Index: Integer): boolean;
begin
  Result := FDeleteCardResult_Specified;
end;

constructor GetErrorDescription.Create;
begin
  inherited Create;
  FSerializationOptions := [xoLiteralParam];
end;

procedure GetErrorDescription.SeterrorCode(Index: Integer; const ASmallint: Smallint);
begin
  FerrorCode := ASmallint;
  FerrorCode_Specified := True;
end;

function GetErrorDescription.errorCode_Specified(Index: Integer): boolean;
begin
  Result := FerrorCode_Specified;
end;

constructor GetErrorDescriptionResponse.Create;
begin
  inherited Create;
  FSerializationOptions := [xoLiteralParam];
end;

procedure GetErrorDescriptionResponse.SetGetErrorDescriptionResult(Index: Integer; const AWideString: WideString);
begin
  FGetErrorDescriptionResult := AWideString;
  FGetErrorDescriptionResult_Specified := True;
end;

function GetErrorDescriptionResponse.GetErrorDescriptionResult_Specified(Index: Integer): boolean;
begin
  Result := FGetErrorDescriptionResult_Specified;
end;

initialization
  InvRegistry.RegisterInterface(TypeInfo(IOrbitaSdkWrapper), 'http://tempuri.org/', 'utf-8');
  InvRegistry.RegisterDefaultSOAPAction(TypeInfo(IOrbitaSdkWrapper), 'http://tempuri.org/IOrbitaSdkWrapper/%operationName%');
  InvRegistry.RegisterInvokeOptions(TypeInfo(IOrbitaSdkWrapper), ioDocument);
  InvRegistry.RegisterInvokeOptions(TypeInfo(IOrbitaSdkWrapper), ioLiteral);
  InvRegistry.RegisterExternalParamName(TypeInfo(IOrbitaSdkWrapper), 'TestMethod', 'parameters1', 'parameters');
  InvRegistry.RegisterExternalParamName(TypeInfo(IOrbitaSdkWrapper), 'Connect', 'parameters1', 'parameters');
  InvRegistry.RegisterExternalParamName(TypeInfo(IOrbitaSdkWrapper), 'Disconnect', 'parameters1', 'parameters');
  InvRegistry.RegisterExternalParamName(TypeInfo(IOrbitaSdkWrapper), 'Initialize', 'parameters1', 'parameters');
  InvRegistry.RegisterExternalParamName(TypeInfo(IOrbitaSdkWrapper), 'CheckCardType', 'parameters1', 'parameters');
  InvRegistry.RegisterExternalParamName(TypeInfo(IOrbitaSdkWrapper), 'GetCardNumber', 'parameters1', 'parameters');
  InvRegistry.RegisterExternalParamName(TypeInfo(IOrbitaSdkWrapper), 'GetAuthenticationCode', 'parameters1', 'parameters');
  InvRegistry.RegisterExternalParamName(TypeInfo(IOrbitaSdkWrapper), 'ReadCard', 'parameters1', 'parameters');
  InvRegistry.RegisterExternalParamName(TypeInfo(IOrbitaSdkWrapper), 'WriteCard', 'parameters1', 'parameters');
  InvRegistry.RegisterExternalParamName(TypeInfo(IOrbitaSdkWrapper), 'DeleteCard', 'parameters1', 'parameters');
  InvRegistry.RegisterExternalParamName(TypeInfo(IOrbitaSdkWrapper), 'GetErrorDescription', 'parameters1', 'parameters');
  RemClassRegistry.RegisterXSClass(TestMethod, 'http://tempuri.org/', 'TestMethod');
  RemClassRegistry.RegisterSerializeOptions(TestMethod, [xoLiteralParam]);
  RemClassRegistry.RegisterXSClass(TestMethodResponse, 'http://tempuri.org/', 'TestMethodResponse');
  RemClassRegistry.RegisterSerializeOptions(TestMethodResponse, [xoLiteralParam]);
  RemClassRegistry.RegisterXSClass(Connect, 'http://tempuri.org/', 'Connect');
  RemClassRegistry.RegisterSerializeOptions(Connect, [xoLiteralParam]);
  RemClassRegistry.RegisterXSClass(ConnectResponse, 'http://tempuri.org/', 'ConnectResponse');
  RemClassRegistry.RegisterSerializeOptions(ConnectResponse, [xoLiteralParam]);
  RemClassRegistry.RegisterXSClass(Disconnect, 'http://tempuri.org/', 'Disconnect');
  RemClassRegistry.RegisterSerializeOptions(Disconnect, [xoLiteralParam]);
  RemClassRegistry.RegisterXSClass(DisconnectResponse, 'http://tempuri.org/', 'DisconnectResponse');
  RemClassRegistry.RegisterSerializeOptions(DisconnectResponse, [xoLiteralParam]);
  RemClassRegistry.RegisterXSClass(Initialize, 'http://tempuri.org/', 'Initialize');
  RemClassRegistry.RegisterSerializeOptions(Initialize, [xoLiteralParam]);
  RemClassRegistry.RegisterXSClass(InitializeResponse, 'http://tempuri.org/', 'InitializeResponse');
  RemClassRegistry.RegisterSerializeOptions(InitializeResponse, [xoLiteralParam]);
  RemClassRegistry.RegisterXSClass(CheckCardType, 'http://tempuri.org/', 'CheckCardType');
  RemClassRegistry.RegisterSerializeOptions(CheckCardType, [xoLiteralParam]);
  RemClassRegistry.RegisterXSClass(CheckCardTypeResponse, 'http://tempuri.org/', 'CheckCardTypeResponse');
  RemClassRegistry.RegisterSerializeOptions(CheckCardTypeResponse, [xoLiteralParam]);
  RemClassRegistry.RegisterXSClass(GetCardNumber, 'http://tempuri.org/', 'GetCardNumber');
  RemClassRegistry.RegisterSerializeOptions(GetCardNumber, [xoLiteralParam]);
  RemClassRegistry.RegisterXSClass(GetCardNumberResponse, 'http://tempuri.org/', 'GetCardNumberResponse');
  RemClassRegistry.RegisterSerializeOptions(GetCardNumberResponse, [xoLiteralParam]);
  RemClassRegistry.RegisterXSClass(GetAuthenticationCode, 'http://tempuri.org/', 'GetAuthenticationCode');
  RemClassRegistry.RegisterSerializeOptions(GetAuthenticationCode, [xoLiteralParam]);
  RemClassRegistry.RegisterXSClass(GetAuthenticationCodeResponse, 'http://tempuri.org/', 'GetAuthenticationCodeResponse');
  RemClassRegistry.RegisterSerializeOptions(GetAuthenticationCodeResponse, [xoLiteralParam]);
  RemClassRegistry.RegisterXSClass(ReadCard, 'http://tempuri.org/', 'ReadCard');
  RemClassRegistry.RegisterSerializeOptions(ReadCard, [xoLiteralParam]);
  RemClassRegistry.RegisterXSClass(ReadCardResponse, 'http://tempuri.org/', 'ReadCardResponse');
  RemClassRegistry.RegisterSerializeOptions(ReadCardResponse, [xoLiteralParam]);
  RemClassRegistry.RegisterXSClass(WriteCard, 'http://tempuri.org/', 'WriteCard');
  RemClassRegistry.RegisterSerializeOptions(WriteCard, [xoLiteralParam]);
  RemClassRegistry.RegisterXSClass(WriteCardResponse, 'http://tempuri.org/', 'WriteCardResponse');
  RemClassRegistry.RegisterSerializeOptions(WriteCardResponse, [xoLiteralParam]);
  RemClassRegistry.RegisterXSClass(DeleteCard, 'http://tempuri.org/', 'DeleteCard');
  RemClassRegistry.RegisterSerializeOptions(DeleteCard, [xoLiteralParam]);
  RemClassRegistry.RegisterXSClass(DeleteCardResponse, 'http://tempuri.org/', 'DeleteCardResponse');
  RemClassRegistry.RegisterSerializeOptions(DeleteCardResponse, [xoLiteralParam]);
  RemClassRegistry.RegisterXSClass(GetErrorDescription, 'http://tempuri.org/', 'GetErrorDescription');
  RemClassRegistry.RegisterSerializeOptions(GetErrorDescription, [xoLiteralParam]);
  RemClassRegistry.RegisterXSClass(GetErrorDescriptionResponse, 'http://tempuri.org/', 'GetErrorDescriptionResponse');
  RemClassRegistry.RegisterSerializeOptions(GetErrorDescriptionResponse, [xoLiteralParam]);

end.