unit lcc_enc_TLB;

{ This file contains pascal declarations imported from a type library.
  This file will be written during each import or refresh of the type
  library editor.  Changes to this file will be discarded during the
  refresh process. }

{ LCC Encoder Library }
{ Version 1.0 }

interface

uses Windows, ActiveX, Classes, Graphics, OleCtrls, StdVCL;

const
  LIBID_lcc_enc: TGUID = '{4B38F5BD-2F7D-4FAA-A32F-A47D51E2C79C}';

const

{ Component class GUIDs }
  Class_LCCEncoder: TGUID = '{E6F6C2A0-0C1B-4DBA-9779-3C0915F5BECB}';

type

{ Forward declarations: Interfaces }
  ILCCEncoder = interface;
  ILCCEncoderDisp = dispinterface;

{ Forward declarations: CoClasses }
  LCCEncoder = ILCCEncoder;

{ Dispatch interface for LCCEncoder Object }

  ILCCEncoder = interface(IDispatch)
    ['{05880577-31CF-4E20-992C-7CD97462634C}']
    function SystemSetup(ParentHWND: Integer): Integer; safecall;
    procedure Login(ParentHWND: Integer); safecall;
    procedure RefreshTables; safecall;
    function Get_IssueTicket: Integer; safecall;
    procedure Set_IssueTicket(Value: Integer); safecall;
    function Get_IssueTicketDateFrom: TDateTime; safecall;
    procedure Set_IssueTicketDateFrom(Value: TDateTime); safecall;
    function Get_IssueTicketDateTo: TDateTime; safecall;
    procedure Set_IssueTicketDateTo(Value: TDateTime); safecall;
    procedure IssueClear; safecall;
    function Get_IssueTicketValue: Double; safecall;
    function Get_IssueValue: Double; safecall;
    function IssueCheck: Integer; safecall;
    function Get_IssueTicketDescription: WideString; safecall;
    function Issue(ParentHWND, Mode: Integer): Integer; safecall;
    function Get_IssueTokenValue: Double; safecall;
    function Get_IssueDepositValue: Double; safecall;
    function Get_IssueName: WideString; safecall;
    procedure Set_IssueName(const Value: WideString); safecall;
    function Get_IssueHotel: Integer; safecall;
    procedure Set_IssueHotel(Value: Integer); safecall;
    function Get_IssueHotelRoom: Integer; safecall;
    procedure Set_IssueHotelRoom(Value: Integer); safecall;
    function Get_IssueHotelDuplicate: WordBool; safecall;
    procedure Set_IssueHotelDuplicate(Value: WordBool); safecall;
    function Get_IssueTicketLocker: Integer; safecall;
    procedure Set_IssueTicketLocker(Value: Integer); safecall;
    function Get_IssueHotelDescription: WideString; safecall;
    function Get_IssueNumber: Integer; safecall;
    function Get_IssueHotelDateFrom: TDateTime; safecall;
    procedure Set_IssueHotelDateFrom(Value: TDateTime); safecall;
    function Get_IssueHotelDateTo: TDateTime; safecall;
    procedure Set_IssueHotelDateTo(Value: TDateTime); safecall;
    function Read(ParentHWND, Mode: Integer): Integer; safecall;
    function Get_ReadTicket: Integer; safecall;
    function Get_ReadNumber: Integer; safecall;
    function Get_ReadHotel: WordBool; safecall;
    function Get_ReadDeposit: WordBool; safecall;
    function Get_ReadName: WideString; safecall;
    function Get_ReadToken: WordBool; safecall;
    function Get_ReadValid: WordBool; safecall;
    function Get_ReadUsed: WordBool; safecall;
    function Get_ReadTokenBalance: Integer; safecall;
    function Get_ReadTokenLimit: Integer; safecall;
    function Get_ReadDepositValue: Double; safecall;
    function Get_ReturnAvailable: WordBool; safecall;
    function Get_ReversalAvailable: WordBool; safecall;
    function Get_ReversalTicketValue: Double; safecall;
    function Get_ReversalTokenValue: Double; safecall;
    function Get_ReversalDepositValue: Double; safecall;
    function Get_ReadTokenDonReturn: Integer; safecall;
    function Get_ReturnTokenRefund: Integer; safecall;
    function Get_ReturnTokenCharge: Integer; safecall;
    function Get_ReturnTokenRefundValue: Double; safecall;
    function Get_ReturnTokenChargeValue: Double; safecall;
    function Get_ReturnDeposit: WordBool; safecall;
    function Get_ReturnDepositValue: Double; safecall;
    function Return(ParentHWND, Mode: Integer): Integer; safecall;
    function Reversal(ParentHWND, Mode: Integer): Integer; safecall;
    function Get_ReadProcedureExitRefundChargeFree: WordBool; safecall;
    function Get_ProcedureExitAvailable: WordBool; safecall;
    function ProcedureExit(ParentHWND, Mode: Integer): Integer; safecall;
    function Get_ProcedureExitRefundChargeFree: WordBool; safecall;
    procedure Set_ProcedureExitRefundChargeFree(Value: WordBool); safecall;
    function Get_ReadProcedureExitRefundChargeCharge: WordBool; safecall;
    function Get_PeocedureExirRefundChargeCharge: WordBool; safecall;
    procedure Set_PeocedureExirRefundChargeCharge(Value: WordBool); safecall;
    function Get_ReadProcedureExitRefundChargeChargeEx: WordBool; safecall;
    function Get_ProcedureExitRefundChargeChargeEx: WordBool; safecall;
    procedure Set_ProcedureExitRefundChargeChargeEx(Value: WordBool); safecall;
    function Get_ReadProcedureExitRefundChargeRefund: WordBool; safecall;
    function Get_ProcedureExitRefundChargeRefund: WordBool; safecall;
    procedure Set_ProcedureExitRefundChargeRefund(Value: WordBool); safecall;
    function Get_ReadProcedureExitRefundChargeChargeMinutes: Integer; safecall;
    function Get_ReadProcedureExitRefundChargeChargeValue: Double; safecall;
    function Get_ReadProcedureExitRefundChargeChargeExMinutes: Integer; safecall;
    function Get_ReadProcedureExitRefundChargeChargeExValue: Double; safecall;
    function Get_ReadProcedureExitRefundRefundMinutes: Integer; safecall;
    function Get_ReadProcedureExitRefundRefundValue: Double; safecall;
    function Get_ProcedureEnterAvailable: WordBool; safecall;
    function ProcedureEnter(ParentHWND, Mode: Integer): Integer; safecall;
    function Get_ProcedureExitTokenChargeAvailable: WordBool; safecall;
    function Get_ProcedureExitTokenChargeFlag: WordBool; safecall;
    procedure Set_ProcedureExitTokenChargeFlag(Value: WordBool); safecall;
    function Get_ProcedureExitAccount2Available: WordBool; safecall;
    function Get_ProcedureExitAccount2Flag: WordBool; safecall;
    procedure Set_ProcedureExitAccount2Flag(Value: WordBool); safecall;
    function Get_ProcedureExitTokenCharge: Integer; safecall;
    function Get_ProcedureExitTokenChargeValue: Double; safecall;
    function Get_IssueTicketPlaceLimit(Index: Integer): Integer; safecall;
    procedure Set_IssueTicketPlaceLimit(Index: Integer; Value: Integer); safecall;
    property IssueTicket: Integer read Get_IssueTicket write Set_IssueTicket;
    property IssueTicketDateFrom: TDateTime read Get_IssueTicketDateFrom write Set_IssueTicketDateFrom;
    property IssueTicketDateTo: TDateTime read Get_IssueTicketDateTo write Set_IssueTicketDateTo;
    property IssueTicketValue: Double read Get_IssueTicketValue;
    property IssueValue: Double read Get_IssueValue;
    property IssueTicketDescription: WideString read Get_IssueTicketDescription;
    property IssueTokenValue: Double read Get_IssueTokenValue;
    property IssueDepositValue: Double read Get_IssueDepositValue;
    property IssueName: WideString read Get_IssueName write Set_IssueName;
    property IssueHotel: Integer read Get_IssueHotel write Set_IssueHotel;
    property IssueHotelRoom: Integer read Get_IssueHotelRoom write Set_IssueHotelRoom;
    property IssueHotelDuplicate: WordBool read Get_IssueHotelDuplicate write Set_IssueHotelDuplicate;
    property IssueTicketLocker: Integer read Get_IssueTicketLocker write Set_IssueTicketLocker;
    property IssueHotelDescription: WideString read Get_IssueHotelDescription;
    property IssueNumber: Integer read Get_IssueNumber;
    property IssueHotelDateFrom: TDateTime read Get_IssueHotelDateFrom write Set_IssueHotelDateFrom;
    property IssueHotelDateTo: TDateTime read Get_IssueHotelDateTo write Set_IssueHotelDateTo;
    property ReadTicket: Integer read Get_ReadTicket;
    property ReadNumber: Integer read Get_ReadNumber;
    property ReadHotel: WordBool read Get_ReadHotel;
    property ReadDeposit: WordBool read Get_ReadDeposit;
    property ReadName: WideString read Get_ReadName;
    property ReadToken: WordBool read Get_ReadToken;
    property ReadValid: WordBool read Get_ReadValid;
    property ReadUsed: WordBool read Get_ReadUsed;
    property ReadTokenBalance: Integer read Get_ReadTokenBalance;
    property ReadTokenLimit: Integer read Get_ReadTokenLimit;
    property ReadDepositValue: Double read Get_ReadDepositValue;
    property ReturnAvailable: WordBool read Get_ReturnAvailable;
    property ReversalAvailable: WordBool read Get_ReversalAvailable;
    property ReversalTicketValue: Double read Get_ReversalTicketValue;
    property ReversalTokenValue: Double read Get_ReversalTokenValue;
    property ReversalDepositValue: Double read Get_ReversalDepositValue;
    property ReadTokenDonReturn: Integer read Get_ReadTokenDonReturn;
    property ReturnTokenRefund: Integer read Get_ReturnTokenRefund;
    property ReturnTokenCharge: Integer read Get_ReturnTokenCharge;
    property ReturnTokenRefundValue: Double read Get_ReturnTokenRefundValue;
    property ReturnTokenChargeValue: Double read Get_ReturnTokenChargeValue;
    property ReturnDeposit: WordBool read Get_ReturnDeposit;
    property ReturnDepositValue: Double read Get_ReturnDepositValue;
    property ReadProcedureExitRefundChargeFree: WordBool read Get_ReadProcedureExitRefundChargeFree;
    property ProcedureExitAvailable: WordBool read Get_ProcedureExitAvailable;
    property ProcedureExitRefundChargeFree: WordBool read Get_ProcedureExitRefundChargeFree write Set_ProcedureExitRefundChargeFree;
    property ReadProcedureExitRefundChargeCharge: WordBool read Get_ReadProcedureExitRefundChargeCharge;
    property PeocedureExirRefundChargeCharge: WordBool read Get_PeocedureExirRefundChargeCharge write Set_PeocedureExirRefundChargeCharge;
    property ReadProcedureExitRefundChargeChargeEx: WordBool read Get_ReadProcedureExitRefundChargeChargeEx;
    property ProcedureExitRefundChargeChargeEx: WordBool read Get_ProcedureExitRefundChargeChargeEx write Set_ProcedureExitRefundChargeChargeEx;
    property ReadProcedureExitRefundChargeRefund: WordBool read Get_ReadProcedureExitRefundChargeRefund;
    property ProcedureExitRefundChargeRefund: WordBool read Get_ProcedureExitRefundChargeRefund write Set_ProcedureExitRefundChargeRefund;
    property ReadProcedureExitRefundChargeChargeMinutes: Integer read Get_ReadProcedureExitRefundChargeChargeMinutes;
    property ReadProcedureExitRefundChargeChargeValue: Double read Get_ReadProcedureExitRefundChargeChargeValue;
    property ReadProcedureExitRefundChargeChargeExMinutes: Integer read Get_ReadProcedureExitRefundChargeChargeExMinutes;
    property ReadProcedureExitRefundChargeChargeExValue: Double read Get_ReadProcedureExitRefundChargeChargeExValue;
    property ReadProcedureExitRefundRefundMinutes: Integer read Get_ReadProcedureExitRefundRefundMinutes;
    property ReadProcedureExitRefundRefundValue: Double read Get_ReadProcedureExitRefundRefundValue;
    property ProcedureEnterAvailable: WordBool read Get_ProcedureEnterAvailable;
    property ProcedureExitTokenChargeAvailable: WordBool read Get_ProcedureExitTokenChargeAvailable;
    property ProcedureExitTokenChargeFlag: WordBool read Get_ProcedureExitTokenChargeFlag write Set_ProcedureExitTokenChargeFlag;
    property ProcedureExitAccount2Available: WordBool read Get_ProcedureExitAccount2Available;
    property ProcedureExitAccount2Flag: WordBool read Get_ProcedureExitAccount2Flag write Set_ProcedureExitAccount2Flag;
    property ProcedureExitTokenCharge: Integer read Get_ProcedureExitTokenCharge;
    property ProcedureExitTokenChargeValue: Double read Get_ProcedureExitTokenChargeValue;
    property IssueTicketPlaceLimit[Index: Integer]: Integer read Get_IssueTicketPlaceLimit write Set_IssueTicketPlaceLimit;
  end;

{ DispInterface declaration for Dual Interface ILCCEncoder }

  ILCCEncoderDisp = dispinterface
    ['{05880577-31CF-4E20-992C-7CD97462634C}']
    function SystemSetup(ParentHWND: Integer): Integer; dispid 201;
    procedure Login(ParentHWND: Integer); dispid 202;
    procedure RefreshTables; dispid 203;
    property IssueTicket: Integer dispid 205;
    property IssueTicketDateFrom: TDateTime dispid 206;
    property IssueTicketDateTo: TDateTime dispid 207;
    procedure IssueClear; dispid 208;
    property IssueTicketValue: Double readonly dispid 209;
    property IssueValue: Double readonly dispid 210;
    function IssueCheck: Integer; dispid 211;
    property IssueTicketDescription: WideString readonly dispid 212;
    function Issue(ParentHWND, Mode: Integer): Integer; dispid 213;
    property IssueTokenValue: Double readonly dispid 215;
    property IssueDepositValue: Double readonly dispid 216;
    property IssueName: WideString dispid 204;
    property IssueHotel: Integer dispid 214;
    property IssueHotelRoom: Integer dispid 217;
    property IssueHotelDuplicate: WordBool dispid 218;
    property IssueTicketLocker: Integer dispid 219;
    property IssueHotelDescription: WideString readonly dispid 220;
    property IssueNumber: Integer readonly dispid 221;
    property IssueHotelDateFrom: TDateTime dispid 222;
    property IssueHotelDateTo: TDateTime dispid 223;
    function Read(ParentHWND, Mode: Integer): Integer; dispid 224;
    property ReadTicket: Integer readonly dispid 225;
    property ReadNumber: Integer readonly dispid 226;
    property ReadHotel: WordBool readonly dispid 227;
    property ReadDeposit: WordBool readonly dispid 228;
    property ReadName: WideString readonly dispid 229;
    property ReadToken: WordBool readonly dispid 230;
    property ReadValid: WordBool readonly dispid 231;
    property ReadUsed: WordBool readonly dispid 232;
    property ReadTokenBalance: Integer readonly dispid 233;
    property ReadTokenLimit: Integer readonly dispid 234;
    property ReadDepositValue: Double readonly dispid 235;
    property ReturnAvailable: WordBool readonly dispid 236;
    property ReversalAvailable: WordBool readonly dispid 237;
    property ReversalTicketValue: Double readonly dispid 238;
    property ReversalTokenValue: Double readonly dispid 239;
    property ReversalDepositValue: Double readonly dispid 240;
    property ReadTokenDonReturn: Integer readonly dispid 241;
    property ReturnTokenRefund: Integer readonly dispid 242;
    property ReturnTokenCharge: Integer readonly dispid 243;
    property ReturnTokenRefundValue: Double readonly dispid 244;
    property ReturnTokenChargeValue: Double readonly dispid 245;
    property ReturnDeposit: WordBool readonly dispid 246;
    property ReturnDepositValue: Double readonly dispid 247;
    function Return(ParentHWND, Mode: Integer): Integer; dispid 248;
    function Reversal(ParentHWND, Mode: Integer): Integer; dispid 249;
    property ReadProcedureExitRefundChargeFree: WordBool readonly dispid 250;
    property ProcedureExitAvailable: WordBool readonly dispid 251;
    function ProcedureExit(ParentHWND, Mode: Integer): Integer; dispid 252;
    property ProcedureExitRefundChargeFree: WordBool dispid 253;
    property ReadProcedureExitRefundChargeCharge: WordBool readonly dispid 254;
    property PeocedureExirRefundChargeCharge: WordBool dispid 255;
    property ReadProcedureExitRefundChargeChargeEx: WordBool readonly dispid 256;
    property ProcedureExitRefundChargeChargeEx: WordBool dispid 257;
    property ReadProcedureExitRefundChargeRefund: WordBool readonly dispid 258;
    property ProcedureExitRefundChargeRefund: WordBool dispid 259;
    property ReadProcedureExitRefundChargeChargeMinutes: Integer readonly dispid 260;
    property ReadProcedureExitRefundChargeChargeValue: Double readonly dispid 261;
    property ReadProcedureExitRefundChargeChargeExMinutes: Integer readonly dispid 262;
    property ReadProcedureExitRefundChargeChargeExValue: Double readonly dispid 263;
    property ReadProcedureExitRefundRefundMinutes: Integer readonly dispid 264;
    property ReadProcedureExitRefundRefundValue: Double readonly dispid 265;
    property ProcedureEnterAvailable: WordBool readonly dispid 266;
    function ProcedureEnter(ParentHWND, Mode: Integer): Integer; dispid 267;
    property ProcedureExitTokenChargeAvailable: WordBool readonly dispid 268;
    property ProcedureExitTokenChargeFlag: WordBool dispid 269;
    property ProcedureExitAccount2Available: WordBool readonly dispid 270;
    property ProcedureExitAccount2Flag: WordBool dispid 271;
    property ProcedureExitTokenCharge: Integer readonly dispid 272;
    property ProcedureExitTokenChargeValue: Double readonly dispid 273;
    property IssueTicketPlaceLimit[Index: Integer]: Integer dispid 274;
  end;

{ LCCEncoder Object }

  CoLCCEncoder = class
    class function Create: ILCCEncoder;
    class function CreateRemote(const MachineName: string): ILCCEncoder;
  end;



implementation

uses ComObj;

class function CoLCCEncoder.Create: ILCCEncoder;
begin
  Result := CreateComObject(Class_LCCEncoder) as ILCCEncoder;
end;

class function CoLCCEncoder.CreateRemote(const MachineName: string): ILCCEncoder;
begin
  Result := CreateRemoteComObject(MachineName, Class_LCCEncoder) as ILCCEncoder;
end;


end.
