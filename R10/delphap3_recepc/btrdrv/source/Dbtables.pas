
{*******************************************************}
{                                                       }
{       Delphi Visual Component Library                 }
{       BDE Data Access                                 }
{                                                       }
{       Copyright (c) 1995,97 Borland International     }
{                                                       }
{*******************************************************}

unit DBTables;

{$R-}

interface

uses
  Windows, SysUtils, Graphics, Classes, Controls, Db, DBCommon, SMIntf, StdVCL, 
  FireDAC.Stan.Option, FireDAC.Phys.Intf, FireDAC.Stan.Intf, 
  FireDAC.Comp.DataMove, FireDAC.Comp.Client, FireDAC.Stan.Error, 
  FireDAC.UI.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, 
  FireDAC.Phys, FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, 
  FireDAC.DApt, FireDAC.Comp.DataSet;

const

{ SQL Trace buffer size }

  smTraceBufSize = 32767 + SizeOf(TraceDesc);

{ TFDRDBMSDataSet flags }

  dbfOpened     = 0;
  dbfPrepared   = 1;
  dbfExecSQL    = 2;
  dbfTable      = 3;
  dbfFieldList  = 4;
  dbfIndexList  = 5;
  dbfStoredProc = 6;
  dbfExecProc   = 7;
  dbfProcDesc   = 8;

type

{ Forward declarations }

  TDBError = class;
  TFDManager = class;
  TFDConnection = class;
  TFDRDBMSDataSet = class;
  TFDRDBMSDataSet = class;
  TFDTable = class;

{ Generic types }

  PFieldDescList = ^TFieldDescList;
  TFieldDescList = array[0..1023] of FLDDesc;

  PIndexDescList = ^TIndexDescList;
  TIndexDescList = array[0..63] of IDXDesc;

  PSPParamDescList = ^TSPParamDescList;
  TSPParamDescList = array[0..1023] of SPParamDesc;

{ Exception classes }

  EFDDBEngineException = class(EDatabaseError)
  private
    FErrors: TList;
    function GetError(Index: Integer): TDBError;
    function GetErrorCount: Integer;
  public
    constructor Create(ErrorCode: DBIResult);
    destructor Destroy; override;
    property ErrorCount: Integer read GetErrorCount;
    property Errors[Index: Integer]: TDBError read GetError;
  end;

  ENoResultSet = class(EDatabaseError);

{ BDE error information type }

  TDBError = class
  private
    FErrorCode: DBIResult;
    FNativeError: Longint;
    FMessage: string;
    function GetCategory: Byte;
    function GetSubCode: Byte;
  public
    constructor Create(Owner: EFDDBEngineException; ErrorCode: DBIResult;
      NativeError: Longint; Message: PChar);
    property Category: Byte read GetCategory;
    property ErrorCode: DBIResult read FErrorCode;
    property SubCode: Byte read GetSubCode;
    property Message: string read FMessage;
    property NativeError: Longint read FNativeError;
  end;

{ TLocale }

  TLocale = Pointer;

{ TBDECallback }

  TBDECallbackEvent = function(CBInfo: Pointer): CBRType of Object;

  TBDECallback = class
  private
    FHandle: hDBICur;
    FOwner: TObject;
    FCBType: CBType;
    FOldCBData: Longint;
    FOldCBBuf: Pointer;
    FOldCBBufLen: Word;
    FOldCBFunc: pfDBICallBack;
    FInstalled: Boolean;
    FCallbackEvent: TBDECallbackEvent;
  protected
    function Invoke(CallType: CBType; CBInfo: Pointer): CBRType;
  public
    constructor Create(AOwner: TObject; Handle: hDBICur; CBType: CBType;
      CBBuf: Pointer; CBBufSize: Integer; CallbackEvent: TBDECallbackEvent;
      Chain: Boolean);
    destructor Destroy; override;
  end;

{ TSessionList }

  TSessionList = class(TObject)
  private
    FSessions: TList;
    FSessionNumbers: TBits;
    procedure AddSession(ASession: TFDManager);
    procedure CloseAll;
    function GetCount: Integer;
    function GetSession(Index: Integer): TFDManager;
    function GetCurrentSession: TFDManager;
;
    procedure SetCurrentSession(Value: TFDManager);
  public
    constructor Create;
    destructor Destroy; override;
    property CurrentSession: TFDManager read GetCurrentSession write SetCurrentSession;
;
    procedure GetSessionNames(List: TStrings);
;
    property Count: Integer read GetCount;
    property Sessions[Index: Integer]: TFDManager read GetSession; default;
;
  end;

{ TFDManager }

  TConfigModes = (cfmVirtual, cfmPersistent, cfmSession);
  TConfigMode = set of TConfigModes;

  TPasswordEvent = procedure(Sender: TObject; var Continue: Boolean) of Object;

  TDatabaseEvent = (dbOpen, dbClose, dbAdd, dbRemove, dbAddAlias, dbDeleteAlias,
    dbAddDriver, dbDeleteDriver);

  TDatabaseNotifyEvent = procedure(DBEvent: TDatabaseEvent; const Param) of object;

  TBDEInitProc = procedure(Session: TFDManager);

  TTraceFlag = (tfQPrepare, tfQExecute, tfError, tfStmt, tfConnect,
    tfTransact, tfBlob, tfMisc, tfVendor, tfDataIn, tfDataOut);

  TTraceFlags = set of TTraceFlag;

  TFDManager = class(TComponent)
  private
    FHandle: HDBISes;
    FDatabases: TList;
    FCallbacks: TList;
    FLocale: TLocale;
    FSMClient: ISMClient;
    FSMBuffer: PTraceDesc;
    FTraceFlags: TTraceFlags;
    FSMLoadFailed: Boolean;
    FStreamedActive: Boolean;
    FKeepConnections: Boolean;
    FDefault: Boolean;
    FSQLHourGlass: Boolean;
    FAutoSessionName: Boolean;
    FUpdatingAutoSessionName: Boolean;
    FDLLDetach: Boolean;
    FBDEOwnsLoginCbDb: Boolean;
    FSessionName: string;
    FSessionNumber: Integer;
    FNetFileDir: string;
    FPrivateDir: string;
    FCBSCType: CBSCType;
    FLockCount: Integer;
    FReserved: Integer;
    FCBDBLogin: TCBDBLogin;
    FOnPassword: TPasswordEvent;
    FOnStartup: TNotifyEvent;
    FOnDBNotify: TDatabaseNotifyEvent;
    procedure AddDatabase(Value: TFDConnection);
    procedure CallBDEInitProcs;
    procedure CheckInactive;
    procedure CheckConfigMode(CfgMode: TConfigMode);
    procedure CloseDatabaseHandle(Database: TFDConnection);
    function DBLoginCallback(CBInfo: Pointer): CBRType;
    procedure DBNotification(DBEvent: TDatabaseEvent; const Param);
    procedure DeleteConfigPath(const Path, Node: string);
    function DoFindDatabase(const ConnectionName: string; AOwner: TComponent): TFDConnection;
    function DoOpenDatabase(const ConnectionName: string; AOwner: TComponent): TFDConnection;
    function FindDatabaseHandle(const ConnectionName: string): HDBIDB;
    function GetActive: Boolean;
    function GetConfigMode: TConfigMode;
    function GetDatabase(Index: Integer): TFDConnection;
    function GetDatabaseCount: Integer;
    function GetHandle: HDBISes;
    function GetNetFileDir: string;
    function GetPrivateDir: string;
    procedure InitializeBDE;
    procedure InternalAddAlias(const Name, Driver: string; List: TStrings;
      CfgMode: TConfigMode; RestoreMode: Boolean);
    procedure InternalDeleteAlias(const Name: string; CfgMode: TConfigMode;
      RestoreMode: Boolean);
    function SessionNameStored: Boolean;
    procedure LoadSMClient(DesignTime: Boolean);
    procedure LockSession;
    procedure MakeCurrent;
    procedure RegisterCallbacks(Value: Boolean);
    procedure RemoveDatabase(Value: TFDConnection);
    function ServerCallback(CBInfo: Pointer): CBRType;
    procedure SetActive(Value: Boolean);
    procedure SetAutoSessionName(Value: Boolean);
    procedure SetConfigMode(Value: TConfigMode);
    procedure SetConfigParams(const Path, Node: string; List: TStrings);
    procedure SetNetFileDir(const Value: string);
    procedure SetPrivateDir(const Value: string);
    procedure SetSessionName(const Value: string);
    procedure SetSessionNames;
    procedure SetTraceFlags(Value: TTraceFlags);
    procedure SMClientSignal(Sender: TObject; Data: Integer);
    function SqlTraceCallback(CBInfo: Pointer): CBRType;
    procedure StartSession(Value: Boolean);
    procedure UnlockSession;
    procedure UpdateAutoSessionName;
    procedure ValidateAutoSession(AOwner: TComponent; AllSessions: Boolean);
  protected
    procedure Loaded; override;
    procedure ModifyConfigParams(const Path, Node: string; List: TStrings);
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    property OnDBNotify: TDatabaseNotifyEvent read FOnDBNotify write FOnDBNotify;
    property BDEOwnsLoginCbDb: Boolean read FBDEOwnsLoginCbDb write FBDEOwnsLoginCbDb;
    procedure SetName(const NewName: TComponentName); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure AddConnectionDef(const Name, Driver: string; List: TStrings);
    procedure AddDriver(const Name: string; List: TStrings);
    procedure AddStandardAlias(const Name, Path, DefaultDriver: string);
    property ConfigMode: TConfigMode read GetConfigMode write SetConfigMode;
    procedure AddPassword(const Password: string);
    procedure Close;
    procedure CloseConnection(Database: TFDConnection);
    procedure DeleteConnectionDef(const Name: string);
    procedure DeleteDriver(const Name: string);
    procedure DropConnections;
    function FindConnection(const ConnectionName: string): TFDConnection;
    procedure GetConnectionDefNames(List: TStrings);
    procedure GetConnectionDefParams(const ConnectionDefName: string; List: TStrings);
    function GetAliasDriverName(const ConnectionDefName: string): string;
    procedure GetConfigParams(const Path, Section: string; List: TStrings);
    procedure GetConnectionNames(List: TStrings);
    procedure GetDriverNames(List: TStrings);
    procedure GetDriverParams(const DriverName: string; List: TStrings);
    function GetPassword: Boolean;
    procedure GetTableNames(const ConnectionName, Pattern: string;
      Extensions, SystemTables: Boolean; List: TStrings);
    procedure GetStoredProcNames(const ConnectionName: string; List: TStrings);
    function IsConnectionDef(const Name: string): Boolean;
    procedure ModifyConnectionDef(Name: string; List: TStrings);
    procedure ModifyDriver(Name: string; List: TStrings);
    procedure Open;
    function OpenConnection(const ConnectionName: string): TFDConnection;
    procedure RemoveAllPasswords;
    procedure RemovePassword(const Password: string);
    procedure SaveConfigFile;
    property DatabaseCount: Integer read GetDatabaseCount;
    property Databases[Index: Integer]: TFDConnection read GetDatabase;
    property Handle: HDBISES read GetHandle;
    property Locale: TLocale read FLocale;
    property TraceFlags: TTraceFlags read FTraceFlags write SetTraceFlags;
  published
    property Active: Boolean read GetActive write SetActive default False;
    property AutoSessionName: Boolean read FAutoSessionName write SetAutoSessionName default False;
    property KeepConnections: Boolean read FKeepConnections write FKeepConnections default True;
    property NetFileDir: string read GetNetFileDir write SetNetFileDir;
;
;
    property SQLHourGlass: Boolean read FSQLHourGlass write FSQLHourGlass default True;
    property OnPassword: TPasswordEvent read FOnPassword write FOnPassword;
    property OnStartup: TNotifyEvent read FOnStartup write FOnStartup;
  end;

{ TParamList }

  TParamList = class(TObject)
  private
    FFieldCount: Integer;
    FBufSize: Word;
    FFieldDescs: PFieldDescList;
    FBuffer: PChar;
  public
    constructor Create(Params: TStrings);
    destructor Destroy; override;
    property Buffer: PChar read FBuffer;
    property FieldCount: Integer read FFieldCount;
    property FieldDescs: PFieldDescList read FFieldDescs;
  end;

{ TFDConnection }

  TFDTxIsolation = (xiDirtyRead, xiReadCommitted, xiRepeatableRead);

  TLoginEvent = procedure(Database: TFDConnection;
    LoginParams: TStrings) of object;

  TFDConnection = class(TComponent)
  private
    FDataSets: TList;
    FTransIsolation: TFDTxIsolation;
    FLoginPrompt: Boolean;
    FKeepConnection: Boolean;
    FTemporary: Boolean;
    FSessionAlias: Boolean;
    FStreamedConnected: Boolean;
    FLocaleLoaded: Boolean;
    FAliased: Boolean;
    FSQLBased: Boolean;
    FAcquiredHandle: Boolean;
    FPseudoIndexes: Boolean;
    FHandleShared: Boolean;
    FRefCount: Integer;
    FHandle: HDBIDB;
    FLocale: TLocale;
    FSession: TFDManager;
    FParams: TStrings;
    FSessionName: string;
    FDatabaseName: string;
    FDatabaseType: string;
    FOnLogin: TLoginEvent;
    procedure CheckActive;
    procedure CheckInactive;
    procedure CheckDatabaseName;
    procedure CheckDatabaseAlias(var Password: string);
    procedure CheckSessionName(Required: Boolean);
    procedure EndTransaction(TransEnd: EXEnd);
    function GetAliasName: string;
    function GetConnected: Boolean;
    function GetDataSet(Index: Integer): TFDRDBMSDataSet;
    function GetDataSetCount: Integer;
    function GetDirectory: string;
    function GetDriverName: string;
    function GetInTransaction: Boolean;
    function GetTraceFlags: TTraceFlags;
    procedure LoadLocale;
    procedure Login(LoginParams: TStrings);
    function OpenFromExistingDB: Boolean;
    procedure ParamsChanging(Sender: TObject);
    procedure SetAliasName(const Value: string);
    procedure SetConnected(Value: Boolean);
    procedure SetDatabaseFlags;
    procedure SetDatabaseName(const Value: string);
    procedure SetDatabaseType(const Value: string; Aliased: Boolean);
    procedure SetDirectory(const Value: string);
    procedure SetDriverName(const Value: string);
    procedure SetHandle(Value: HDBIDB);
    procedure SetKeepConnection(Value: Boolean);
    procedure SetParams(Value: TStrings);
    procedure SetTraceFlags(Value: TTraceFlags);
    procedure SetSessionName(const Value: string);
  protected
    procedure Loaded; override;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure ApplyUpdates(const DataSets: array of TFDRDBMSDataSet);
    procedure Close;
    procedure CloseDataSets;
    procedure Commit;
    procedure FlushSchemaCache(const TableName: string);
    procedure Open;
    procedure Rollback;
    procedure StartTransaction;
    procedure ValidateName(const Name: string);
    property DataSetCount: Integer read GetDataSetCount;
    property DataSets[Index: Integer]: TFDRDBMSDataSet read GetDataSet;
    property Directory: string read GetDirectory write SetDirectory;
    property Handle: HDBIDB read FHandle write SetHandle;
    property IsSQLBased: Boolean read FSQLBased;
    property InTransaction: Boolean read GetInTransaction;
    property Locale: TLocale read FLocale;
    property Session: TFDManager read FSession;
    property Temporary: Boolean read FTemporary write FTemporary;
    property SessionAlias: Boolean read FSessionAlias;
    property TraceFlags: TTraceFlags read GetTraceFlags write SetTraceFlags;
  published
    property ConnectionDefName: string read GetAliasName write SetAliasName;
    property Connected: Boolean read GetConnected write SetConnected default False;
    property ConnectionName: string read FDatabaseName write SetDatabaseName;
    property DriverName: string read GetDriverName write SetDriverName;
    property HandleShared: Boolean read FHandleShared write FHandleShared default False;
    property KeepConnection: Boolean read FKeepConnection write SetKeepConnection default True;
    property LoginPrompt: Boolean read FLoginPrompt write FLoginPrompt default True;
    property Params: TStrings read FParams write SetParams;
;
    property TxOptions.Isolation: TFDTxIsolation read FTransIsolation write FTransIsolation default xiReadCommitted;
    property OnLogin: TLoginEvent read FOnLogin write FOnLogin;
  end;

{ TFDRDBMSDataSet }

  TRecNoStatus = (rnDbase, rnParadox, rnNotSupported);
  TFDErrorAction = (eaFail, eaExitFailure, eaSkip, eaRetry, eaApplied);
  TUpdateRecordTypes = set of (rtModified, rtInserted, rtDeleted, rtUnmodified);
  TUpdateErrorEvent = procedure(DataSet: TDataSet; E: EDatabaseError;
    UpdateKind: TFDUpdateRequest; var UpdateAction: TFDErrorAction) of object;
  TUpdateRecordEvent = procedure(DataSet: TDataSet; UpdateKind: TFDUpdateRequest;
    var UpdateAction: TFDErrorAction) of object;
  TOnServerYieldEvent = procedure(DataSet: TDataSet; var AbortQuery: Boolean) of object;
  TDataSetUpdateObject = class(TComponent)
  protected
    function GetDataSet: TFDRDBMSDataSet; virtual; abstract;
    procedure SetDataSet(ADataSet: TFDRDBMSDataSet); virtual; abstract;
    procedure Apply(UpdateKind: TFDUpdateRequest); virtual; abstract;
    property DataSet: TFDRDBMSDataSet read GetDataSet write SetDataSet;
  end;

  TKeyIndex = (kiLookup, kiRangeStart, kiRangeEnd, kiCurRangeStart,
    kiCurRangeEnd, kiSave);

  PKeyBuffer = ^TKeyBuffer;
  TKeyBuffer = record
    Modified: Boolean;
    Exclusive: Boolean;
    FieldCount: Integer;
    Data: record end;
  end;

  PRecInfo = ^TRecInfo;
  TRecInfo = record
    RecordNumber: Longint;
    UpdateStatus: TUpdateStatus;
    BookmarkFlag: TBookmarkFlag;
  end;

  TBlobData = string;
  TBlobDataArray = array[0..0] of TBlobData;
  PBlobDataArray = ^TBlobDataArray;

  TFDRDBMSDataSet = class(TDataSet)
  private
    FHandle: HDBICur;
    FRecProps: RecProps;
    FLocale: TLocale;
    FExprFilter: HDBIFilter;
    FFuncFilter: HDBIFilter;
    FFilterBuffer: PChar;
    FIndexFieldMap: DBIKey;
    FExpIndex: Boolean;
    FCaseInsIndex: Boolean;
    FCachedUpdates: Boolean;
    FInUpdateCallback: Boolean;
    FCanModify: Boolean;
    FCacheBlobs: Boolean;
    FKeySize: Word;
    FUpdateCBBuf: PDELAYUPDCbDesc;
    FUpdateCallback: TBDECallback;
    FAsyncCallback: TBDECallback;
    FCBYieldStep: CBYieldStep;
    FKeyBuffers: array[TKeyIndex] of PKeyBuffer;
    FKeyBuffer: PKeyBuffer;
    FRecNoStatus: TRecNoStatus;
    FIndexFieldCount: Integer;
    FConstDisableCount: Integer;
    FRecordSize: Word;
    FBookmarkOfs: Word;
    FRecInfoOfs: Word;
    FBlobCacheOfs: Word;
    FRecBufSize: Word;
    FConstraintLayer: Boolean;
    FProvIntf: IProvider;
    FOnServerYield: TOnServerYieldEvent;
    FUpdateObject: TDataSetUpdateObject;
    FOnUpdateError: TUpdateErrorEvent;
    FOnUpdateRecord: TUpdateRecordEvent;
    procedure ClearBlobCache(Buffer: PChar);
    function GetActiveRecBuf(var RecBuf: PChar): Boolean;
    function GetBlobData(Field: TField; Buffer: PChar): TBlobData;
    function GetOldRecord: PChar;
    procedure InitBufferPointers(GetProps: Boolean);
    function RecordFilter(RecBuf: Pointer; RecNo: Integer): Smallint; stdcall;
    procedure SetBlobData(Field: TField; Buffer: PChar; Value: TBlobData);
    function HasConstraints: Boolean;
  protected
    procedure ActivateFilters;
    procedure AddFieldDesc(FieldDesc: FLDDesc; Required: Boolean; FieldNo: Word);
    procedure AllocCachedUpdateBuffers(Allocate: Boolean);
    procedure AllocKeyBuffers;
    function AllocRecordBuffer: PChar; override;
    function BCDToCurr(BCD: Pointer; var Curr: Currency): Boolean; override;
    function CurrToBCD(const Curr: Currency; BCD: Pointer; Precision,
      Decimals: Integer): Boolean; override;
    function CachedUpdateCallBack(CBInfo: Pointer): CBRType;
    procedure CheckCachedUpdateMode;
    procedure CheckSetKeyMode;
    procedure ClearCalcFields(Buffer: PChar); override;
    procedure CloseCursor; override;
    procedure CloseBlob(Field: TField); override;
    function CreateExprFilter(const Expr: string;
      Options: TFilterOptions; Priority: Integer): HDBIFilter;
    function CreateFuncFilter(FilterFunc: Pointer;
      Priority: Integer): HDBIFilter;
    function CreateHandle: HDBICur; virtual;
    function CreateLookupFilter(Fields: TList; const Values: Variant;
      Options: TLocateOptions; Priority: Integer): HDBIFilter;
    procedure DeactivateFilters;
    procedure DestroyHandle; virtual;
    procedure DestroyLookupCursor; virtual;
    function FindRecord(Restart, GoForward: Boolean): Boolean; override;
    function ForceUpdateCallback: Boolean;
    procedure FreeKeyBuffers;
    procedure FreeRecordBuffer(var Buffer: PChar); override;
    procedure GetBookmarkData(Buffer: PChar; Data: Pointer); override;
    function GetBookmarkFlag(Buffer: PChar): TBookmarkFlag; override;
    function GetCanModify: Boolean; override;
    function GetFieldData(Field: TField; Buffer: Pointer): Boolean; override;
    function GetIndexField(Index: Integer): TField;
    function GetIndexFieldCount: Integer;
    function GetIsIndexField(Field: TField): Boolean; override;
    function GetKeyBuffer(KeyIndex: TKeyIndex): PKeyBuffer;
    function GetKeyExclusive: Boolean;
    function GetKeyFieldCount: Integer;
    function GetLookupCursor(const KeyFields: string;
      CaseInsensitive: Boolean): HDBICur; virtual;
    function GetRecord(Buffer: PChar; GetMode: TGetMode; DoCheck: Boolean): TGetResult; override;
    function GetRecordCount: Integer; override;
    function GetRecNo: Integer; override;
    function GetRecordSize: Word; override;
    function GetStateFieldValue(State: TDataSetState; Field: TField): Variant; override;
    function GetUpdatesPending: Boolean;
    function GetUpdateRecordSet: TUpdateRecordTypes;
    function InitKeyBuffer(Buffer: PKeyBuffer): PKeyBuffer;
    procedure InitRecord(Buffer: PChar); override;
    procedure InternalAddRecord(Buffer: Pointer; Append: Boolean); override;
    procedure InternalCancel; override;
    procedure InternalClose; override;
    procedure InternalDelete; override;
    procedure InternalEdit; override;
    procedure InternalFirst; override;
    procedure InternalGotoBookmark(Bookmark: TBookmark); override;
    procedure InternalHandleException; override;
    procedure InternalInitFieldDefs; override;
    procedure InternalInitRecord(Buffer: PChar); override;
    procedure InternalLast; override;
    procedure InternalOpen; override;
    procedure InternalPost; override;
    procedure InternalRefresh; override;
    procedure InternalSetToRecord(Buffer: PChar); override;
    function IsCursorOpen: Boolean; override;
    function LocateRecord(const KeyFields: string; const KeyValues: Variant;
      Options: TLocateOptions; SyncCursor: Boolean): Boolean;
    function MapsToIndex(Fields: TList; CaseInsensitive: Boolean): Boolean;
    procedure OpenCursor(InfoQuery: Boolean); override;
    procedure PostKeyBuffer(Commit: Boolean);
    procedure PrepareCursor; virtual;
    function ProcessUpdates(UpdCmd: DBIDelayedUpdCmd): DBIResult;
    function ResetCursorRange: Boolean;
    procedure SetBookmarkData(Buffer: PChar; Data: Pointer); override;
    procedure SetBookmarkFlag(Buffer: PChar; Value: TBookmarkFlag); override;
    procedure SetCachedUpdates(Value: Boolean);
    function SetCursorRange: Boolean;
    procedure SetFieldData(Field: TField; Buffer: Pointer); override;
    procedure SetFilterData(const Text: string; Options: TFilterOptions);
    procedure SetFilterHandle(var Filter: HDBIFilter; Value: HDBIFilter);
    procedure SetFiltered(Value: Boolean); override;
    procedure SetFilterOptions(Value: TFilterOptions); override;
    procedure SetFilterText(const Value: string); override;
    procedure SetIndexField(Index: Integer; Value: TField);
    procedure SetKeyBuffer(KeyIndex: TKeyIndex; Clear: Boolean);
    procedure SetKeyExclusive(Value: Boolean);
    procedure SetKeyFieldCount(Value: Integer);
    procedure SetKeyFields(KeyIndex: TKeyIndex; const Values: array of const);
    procedure SetLinkRanges(MasterFields: TList);
    procedure SetLocale(Value: TLocale);
    procedure SetStateFieldValue(State: TDataSetState; Field: TField; Value: Variant); override;
    procedure SetOnFilterRecord(const Value: TFilterRecordEvent); override;
    procedure SetOnUpdateError(UpdateEvent: TUpdateErrorEvent);
    procedure SetRecNo(Value: Integer); override;
    procedure SetupCallBack(Value: Boolean);
    procedure SetUpdateRecordSet(RecordTypes: TUpdateRecordTypes);
    procedure SetUpdateObject(Value: TDataSetUpdateObject);
    procedure SwitchToIndex(const IndexName, TagName: string);
    function UpdateCallbackRequired: Boolean;
    function YieldCallBack(CBInfo: Pointer): CBRType;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure ApplyUpdates;
    function BookmarkValid(Bookmark: TBookmark): Boolean; override;
    procedure Cancel; override;
    procedure CancelUpdates;
    property CacheBlobs: Boolean read FCacheBlobs write FCacheBlobs default True;
    function CompareBookmarks(Bookmark1, Bookmark2: TBookmark): Integer; override;
    procedure CommitUpdates;
    function ConstraintCallBack(Req: DsInfoReq; var ADataSources: DataSources): DBIResult; stdcall;
    function ConstraintsDisabled: Boolean;
    function CreateBlobStream(Field: TField; Mode: TBlobStreamMode): TStream; override;
    procedure DisableConstraints;
    procedure EnableConstraints;
    procedure FetchAll;
    procedure FlushBuffers;
    function GetCurrentRecord(Buffer: PChar): Boolean; override;
    procedure GetIndexInfo;
    function Locate(const KeyFields: string; const KeyValues: Variant;
      Options: TLocateOptions): Boolean; override;
    function Lookup(const KeyFields: string; const KeyValues: Variant;
      const ResultFields: string): Variant; override;
    function IsSequenced: Boolean; override;
    procedure Post; override;
    procedure RevertRecord;
    function UpdateStatus: TUpdateStatus;
    procedure Translate(Src, Dest: PChar; ToOem: Boolean);  override;

    property ExpIndex: Boolean read FExpIndex;
    property Handle: HDBICur read FHandle;
    property KeySize: Word read FKeySize;
    property Locale: TLocale read FLocale;
    property UpdateObject: TDataSetUpdateObject read FUpdateObject write SetUpdateObject;
    property UpdatesPending: Boolean read GetUpdatesPending;
    property FilterChanges: TUpdateRecordTypes read GetUpdateRecordSet write SetUpdateRecordSet;
  published
    property Active;
    property AutoCalcFields;
    property CachedUpdates: Boolean read FCachedUpdates write SetCachedUpdates default False;
    property Filter;
    property Filtered;
    property FilterOptions;
    property BeforeOpen;
    property AfterOpen;
    property BeforeClose;
    property AfterClose;
    property BeforeInsert;
    property AfterInsert;
    property BeforeEdit;
    property AfterEdit;
    property BeforePost;
    property AfterPost;
    property BeforeCancel;
    property AfterCancel;
    property BeforeDelete;
    property AfterDelete;
    property BeforeScroll;
    property AfterScroll;
    property OnCalcFields;
    property OnDeleteError;
    property OnEditError;
    property OnFilterRecord;
    property OnNewRecord;
    property OnPostError;
    property OnServerYield: TOnServerYieldEvent read FOnServerYield write FOnServerYield;
    property OnUpdateError: TUpdateErrorEvent read FOnUpdateError write SetOnUpdateError;
    property OnUpdateRecord: TUpdateRecordEvent read FOnUpdateRecord write FOnUpdateRecord;
  end;

{ TFDRDBMSDataSet }

  TUpdateMode = (upWhereAll, upWhereChanged, upWhereKeyOnly);
  TDBFlags = set of 0..15;

  TFDRDBMSDataSet = class(TFDRDBMSDataSet)
  private
    FDBFlags: TDBFlags;
    FUpdateMode: TUpdateMode;
    FDatabase: TFDConnection;
    FDatabaseName: string;
    FSessionName: string;
    procedure CheckDBSessionName;
    function GetDBHandle: HDBIDB;
    function GetDBLocale: TLocale;
    function GetDBSession: TFDManager;
    procedure SetDatabaseName(const Value: string);
    procedure SetSessionName(const Value: string);
    procedure SetUpdateMode(const Value: TUpdateMode);
  protected
    procedure CloseCursor; override;
    function ConstraintsStored: Boolean;
    procedure Disconnect; virtual;
    function GetProvider: IProvider; virtual;
    procedure OpenCursor(InfoQuery: Boolean); override;
    procedure SetDBFlag(Flag: Integer; Value: Boolean); virtual;
    property DBFlags: TDBFlags read FDBFlags;
    property UpdateOptions.UpdateMode: TUpdateMode read FUpdateMode write SetUpdateMode default upWhereAll;
  public
    function CheckOpen(Status: DBIResult): Boolean;
    procedure CloseConnection(Database: TFDConnection);
    function OpenConnection: TFDConnection;
    property Database: TFDConnection read FDatabase;
    property DBHandle: HDBIDB read GetDBHandle;
    property DBLocale: TLocale read GetDBLocale;
    property DBSession: TFDManager read GetDBSession;
    property Provider: IProvider read GetProvider;
  published
    property ConnectionName: string read FDatabaseName write SetDatabaseName;
;
  end;

{ TFDTable }

  TFDDataMoveMode = (dmAppend, dmUpdate, dmAppendUpdate, dmDelete, dmAlwaysInsert);
  TTableType = (ttDefault, ttParadox, ttDBase, ttASCII);
  TLockType = (ltReadLock, ltWriteLock);
  TIndexName = type string;

  TIndexFiles = class(TStringList)
  private
    FOwner: TFDTable;
  public
    constructor Create(AOwner: TFDTable);
    function Add(const S: string): Integer; override;
    procedure Clear; override;
    procedure Delete(Index: Integer); override;
    procedure Insert(Index: Integer; const S: string); override;
  end;

  TFDTable = class(TFDRDBMSDataSet)
  private
    FIndexDefs: TIndexDefs;
    FMasterLink: TMasterDataLink;
    FExclusive: Boolean;
    FReadOnly: Boolean;
    FTableType: TTableType;
    FFieldsIndex: Boolean;
    FTableName: TFileName;
    FIndexName: TIndexName;
    FIndexFiles: TStrings;
    FLookupHandle: HDBICur;
    FLookupKeyFields: string;
    FTableLevel: Integer;
    FLookupCaseIns: Boolean;
    procedure CheckMasterRange;
    procedure DecodeIndexDesc(const IndexDesc: IDXDesc;
      var Source, Name, Fields: string; var Options: TIndexOptions);
    function GetDriverTypeName(Buffer: PChar): PChar;
    function GetIndexFieldNames: string;
    function GetIndexName: string;
    procedure GetIndexParams(const IndexName: string; FieldsIndex: Boolean;
      var IndexedName, IndexTag: string);
    function GetMasterFields: string;
    function GetTableTypeName: PChar;
    function GetTableLevel: Integer;
    function IsDBaseTable: Boolean;
    procedure MasterChanged(Sender: TObject);
    procedure MasterDisabled(Sender: TObject);
    procedure SetDataSource(Value: TDataSource);
    procedure SetExclusive(Value: Boolean);
    procedure SetIndex(const Value: string; FieldsIndex: Boolean);
    procedure SetIndexFieldNames(const Value: string);
    procedure SetIndexFiles(Value: TStrings);
    procedure SetIndexName(const Value: string);
    procedure SetMasterFields(const Value: string);
    procedure SetReadOnly(Value: Boolean);
    procedure SetTableLock(LockType: TLockType; Lock: Boolean);
    procedure SetTableName(const Value: TFileName);
    procedure SetTableType(Value: TTableType);
    function SetTempLocale(ActiveCheck: Boolean): TLocale;
    procedure RestoreLocale(LocaleSave: TLocale);
    procedure UpdateRange;
  protected
    function CreateHandle: HDBICur; override;
    procedure DataEvent(Event: TDataEvent; Info: Longint); override;
    procedure DestroyHandle; override;
    procedure DestroyLookupCursor; override;
    procedure DoOnNewRecord; override;
    procedure EncodeFieldDesc(var FieldDesc: FLDDesc;
      const Name: string; DataType: TFieldType; Size: Word);
    procedure EncodeIndexDesc(var IndexDesc: IDXDesc;
      const Name, Fields: string; Options: TIndexOptions);
    function GetCanModify: Boolean; override;
    function GetDataSource: TDataSource; override;
    function GetHandle(const IndexName, IndexTag: string): HDBICur;
    function GetLanguageDriverName: string;
    function GetLookupCursor(const KeyFields: string;
      CaseInsensitive: Boolean): HDBICur; override;
    procedure InitFieldDefs; override;
    function IsProductionIndex(const IndexName: string): Boolean;
    procedure PrepareCursor; override;
    procedure UpdateIndexDefs; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function BatchMove(ASource: TFDRDBMSDataSet; AMode: TFDDataMoveMode): Longint;
    procedure AddIndex(const Name, Fields: string; Options: TIndexOptions);
    procedure ApplyRange;
    procedure CancelRange;
    procedure CloseIndexFile(const IndexFileName: string);
    procedure CreateTable;
    procedure DeleteIndex(const Name: string);
    procedure DeleteTable;
    procedure EditKey;
    procedure EditRangeEnd;
    procedure EditRangeStart;
    procedure EmptyTable;
    function FindKey(const KeyValues: array of const): Boolean;
    procedure FindNearest(const KeyValues: array of const);
    procedure GetIndexNames(List: TStrings);
    procedure GotoCurrent(Table: TFDTable);
    function GotoKey: Boolean;
    procedure GotoNearest;
    procedure LockTable(LockType: TLockType);
    procedure OpenIndexFile(const IndexName: string);
    procedure RenameTable(const NewTableName: string);
    procedure SetKey;
    procedure SetRange(const StartValues, EndValues: array of const);
    procedure SetRangeEnd;
    procedure SetRangeStart;
    procedure UnlockTable(LockType: TLockType);
    property IndexDefs: TIndexDefs read FIndexDefs;
    property IndexFieldCount: Integer read GetIndexFieldCount;
    property IndexFields[Index: Integer]: TField read GetIndexField write SetIndexField;
    property KeyExclusive: Boolean read GetKeyExclusive write SetKeyExclusive;
    property KeyFieldCount: Integer read GetKeyFieldCount write SetKeyFieldCount;
    property TableLevel: Integer read GetTableLevel write FTableLevel;
  published
    property Constraints stored ConstraintsStored;
    property Exclusive: Boolean read FExclusive write SetExclusive default False;
    property IndexFieldNames: string read GetIndexFieldNames write SetIndexFieldNames;
    property IndexFiles: TStrings read FIndexFiles write SetIndexFiles;
    property IndexName: string read GetIndexName write SetIndexName;
    property MasterFields: string read GetMasterFields write SetMasterFields;
    property MasterSource: TDataSource read GetDataSource write SetDataSource;
    property ReadOnly: Boolean read FReadOnly write SetReadOnly default False;
    property TableName: TFileName read FTableName write SetTableName;
    property TableType: TTableType read FTableType write SetTableType default ttDefault;
    property UpdateOptions.UpdateMode;
    property UpdateObject;
  end;

{ TFDDataMove }

  TFDDataMove = class(TComponent)
  private
    FDestination: TFDTable;
    FSource: TFDRDBMSDataSet;
    FMode: TFDDataMoveMode;
    FAbortOnKeyViol: Boolean;
    FAbortOnProblem: Boolean;
    FTransliterate: Boolean;
    FRecordCount: Longint;
    FMovedCount: Longint;
    FKeyViolCount: Longint;
    FProblemCount: Longint;
    FChangedCount: Longint;
    FMappings: TStrings;
    FKeyViolTableName: TFileName;
    FProblemTableName: TFileName;
    FChangedTableName: TFileName;
    FCommitCount: Integer;
    function ConvertName(const Name: string; Buffer: PChar): PChar;
    procedure SetMappings(Value: TStrings);
    procedure SetSource(Value: TFDRDBMSDataSet);
  protected
    procedure Notification(AComponent: TComponent;
      Operation: TOperation); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Execute;
  public
    property ChangedCount: Longint read FChangedCount;
    property KeyViolCount: Longint read FKeyViolCount;
    property MovedCount: Longint read FMovedCount;
    property ProblemCount: Longint read FProblemCount;
  published
    property AbortOnKeyViol: Boolean read FAbortOnKeyViol write FAbortOnKeyViol default True;
    property AbortOnProblem: Boolean read FAbortOnProblem write FAbortOnProblem default True;
    property CommitCount: Integer read FCommitCount write FCommitCount default 0;
    property ChangedTableName: TFileName read FChangedTableName write FChangedTableName;
    property Destination: TFDTable read FDestination write FDestination;
    property KeyViolTableName: TFileName read FKeyViolTableName write FKeyViolTableName;
    property Mappings: TStrings read FMappings write SetMappings;
    property Mode: TFDDataMoveMode read FMode write FMode default dmAppend;
    property ProblemTableName: TFileName read FProblemTableName write FProblemTableName;
    property RecordCount: Longint read FRecordCount write FRecordCount default 0;
    property Source: TFDRDBMSDataSet read FSource write SetSource;
    property Transliterate: Boolean read FTransliterate write FTransliterate default True;
  end;

{ TFDParam }

  TFDQuery = class;
  TFDParams = class;

  TParamType = (ptUnknown, ptInput, ptOutput, ptInputOutput, ptResult);

  TFDParam = class(TPersistent)
  private
    FParamList: TFDParams;
    FData: Variant;
    FNativeStr: string;
    FName: string;
    FDataType: TFieldType;
    FNull: Boolean;
    FBound: Boolean;
    FParamType: TParamType;
    procedure InitValue;
  protected
    procedure AssignParam(Param: TFDParam);
    procedure AssignTo(Dest: TPersistent); override;
    function GetAsBCD: Currency;
    function GetAsBoolean: Boolean;
    function GetAsDateTime: TDateTime;
    function GetAsFloat: Double;
    function GetAsInteger: Longint;
    function GetAsMemo: string;
    function GetAsString: string;
    function GetAsVariant: Variant;
    function IsEqual(Value: TFDParam): Boolean;
    function RecBufDataSize: Integer;
    procedure RecBufGetData(Buffer: Pointer; Locale: TLocale);
    procedure SetAsBCD(Value: Currency);
    procedure SetAsBlob(Value: TBlobData);
    procedure SetAsBoolean(Value: Boolean);
    procedure SetAsCurrency(Value: Double);
    procedure SetAsDate(Value: TDateTime);
    procedure SetAsDateTime(Value: TDateTime);
    procedure SetAsFloat(Value: Double);
    procedure SetAsInteger(Value: Longint);
    procedure SetAsMemo(const Value: string);
    procedure SetAsString(const Value: string);
    procedure SetAsSmallInt(Value: LongInt);
    procedure SetAsTime(Value: TDateTime);
    procedure SetAsVariant(Value: Variant);
    procedure SetAsWord(Value: LongInt);
    procedure SetDataType(Value: TFieldType);
    procedure SetText(const Value: string);
  public
    constructor Create(AParamList: TFDParams; AParamType: TParamType);
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    procedure AssignField(Field: TField);
    procedure AssignFieldValue(Field: TField; const Value: Variant);
    procedure Clear;
    procedure GetData(Buffer: Pointer);
    function GetDataSize: Integer;
    procedure LoadFromFile(const FileName: string; BlobType: TBlobType);
    procedure LoadFromStream(Stream: TStream; BlobType: TBlobType);
    procedure SetBlobData(Buffer: Pointer; Size: Integer);
    procedure SetData(Buffer: Pointer);
    property AsBCD: Currency read GetAsBCD write SetAsBCD;
    property AsBlob: TBlobData read GetAsString write SetAsBlob;
    property AsBoolean: Boolean read GetAsBoolean write SetAsBoolean;
    property AsCurrency: Double read GetAsFloat write SetAsCurrency;
    property AsDate: TDateTime read GetAsDateTime write SetAsDate;
    property AsDateTime: TDateTime read GetAsDateTime write SetAsDateTime;
    property AsFloat: Double read GetAsFloat write SetAsFloat;
    property AsInteger: LongInt read GetAsInteger write SetAsInteger;
    property AsSmallInt: LongInt read GetAsInteger write SetAsSmallInt;
    property AsMemo: string read GetAsMemo write SetAsMemo;
    property AsString: string read GetAsString write SetAsString;
    property AsTime: TDateTime read GetAsDateTime write SetAsTime;
    property AsWord: LongInt read GetAsInteger write SetAsWord;
    property Bound: Boolean read FBound write FBound;
    property DataType: TFieldType read FDataType write SetDataType;
    property IsNull: Boolean read FNull;
    property Name: string read FName write FName;
    property ParamType: TParamType read FParamType write FParamType;
    property Text: string read GetAsString write SetText;
    property Value: Variant read GetAsVariant write SetAsVariant;
  end;

{ TFDParams }

  TFDParams = class(TPersistent)
  private
    FItems: TList;
    function GetParam(Index: Word): TFDParam;
    function GetParamValue(const ParamName: string): Variant;
    function GetVersion: Word;
    procedure ReadBinaryData(Stream: TStream);
    procedure SetParamValue(const ParamName: string;
      const Value: Variant);
    procedure WriteBinaryData(Stream: TStream);
  protected
    procedure AssignTo(Dest: TPersistent); override;
    procedure DefineProperties(Filer: TFiler); override;
  public
    constructor Create; virtual;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    procedure AssignValues(Value: TFDParams);
    procedure AddParam(Value: TFDParam);
    procedure RemoveParam(Value: TFDParam);
    function CreateParam(FldType: TFieldType; const ParamName: string;
      ParamType: TParamType): TFDParam;
    function Count: Integer;
    procedure Clear;
    procedure GetParamList(List: TList; const ParamNames: string);
    function IsEqual(Value: TFDParams): Boolean;
    function ParamByName(const Value: string): TFDParam;
    property Items[Index: Word]: TFDParam read GetParam; default;
    property ParamValues[const ParamName: string]: Variant read GetParamValue write SetParamValue;
  end;

{ TFDStoredProc }

  PServerDesc = ^TServerDesc;
  TServerDesc = record
    ParamName: string[DBIMAXSPNAMELEN];
    BindType: TFieldType;
  end;

  TParamBindMode = (pbByName, pbByNumber);

  TFDStoredProc = class(TFDRDBMSDataSet)
  private
    FStmtHandle: HDBIStmt;
    FProcName: string;
    FParams: TFDParams;
    FParamDesc: PChar;
    FRecordBuffer: PChar;
    FOverLoad: Word;
    FPrepared: Boolean;
    FQueryMode: Boolean;
    FServerDescs: PChar;
    FBindMode: TParamBindMode;
    procedure BindParams;
    function CheckServerParams: Boolean;
    function CreateCursor(GenHandle: Boolean): HDBICur;
    procedure CreateParamDesc;
    procedure FreeStatement;
    function GetCursor(GenHandle: Boolean): HDBICur;
    procedure PrepareProc;
    procedure SetParamsList(Value: TFDParams);
    procedure SetServerParams;
  protected
    function CreateHandle: HDBICur; override;
    procedure Disconnect; override;
    function GetParamsCount: Word;
    procedure SetDBFlag(Flag: Integer; Value: Boolean); override;
    procedure SetOverLoad(Value: Word);
    procedure SetProcName(const Value: string);
    procedure SetPrepared(Value: Boolean);
    procedure SetPrepare(Value: Boolean);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure CopyParams(Value: TFDParams);
    function DescriptionsAvailable: Boolean;
    procedure ExecProc;
    function ParamByName(const Value: string): TFDParam;
    procedure Prepare;
    procedure GetResults;
    procedure UnPrepare;
    property ParamCount: Word read GetParamsCount;
    property StmtHandle: HDBIStmt read FStmtHandle;
    property Prepared: Boolean read FPrepared write SetPrepare;
  published
    property StoredProcName: string read FProcName write SetProcName;
    property Overload: Word read FOverload write SetOverload default 0;
    property Params: TFDParams read FParams write SetParamsList;
    property ParamBindMode: TParamBindMode read FBindMode write FBindMode default pbByName;
    property UpdateObject;
  end;

{ TFDQuery }

  TFDQuery = class(TFDRDBMSDataSet)
  private
    FStmtHandle: HDBIStmt;
    FSQL: TStrings;
    FPrepared: Boolean;
    FParams: TFDParams;
    FText: string;
    FDataLink: TDataLink;
    FLocal: Boolean;
    FRowsAffected: Integer;
    FUniDirectional: Boolean;
    FRequestLive: Boolean;
    FSQLBinary: PChar;
    FConstrained: Boolean;
    FParamCheck: Boolean;
    FCheckRowsAffected: Boolean;
    function CreateCursor(GenHandle: Boolean): HDBICur;
    procedure CreateParams(List: TFDParams; const Value: PChar);
    procedure DefineProperties(Filer: TFiler); override;
    procedure FreeStatement;
    function GetQueryCursor(GenHandle: Boolean): HDBICur;
    procedure GetStatementHandle(SQLText: PChar);
    function GetRowsAffected: Integer;
    procedure PrepareSQL(Value: PChar);
    procedure QueryChanged(Sender: TObject);
    procedure ReadBinaryData(Stream: TStream);
    procedure RefreshParams;
    procedure SetDataSource(Value: TDataSource);
    procedure SetQuery(Value: TStrings);
    procedure SetParamsList(Value: TFDParams);
    procedure SetParams;
    procedure SetParamsFromCursor;
    procedure SetPrepared(Value: Boolean);
    procedure SetPrepare(Value: Boolean);
    procedure WriteBinaryData(Stream: TStream);
  protected
    function CreateHandle: HDBICur; override;
    procedure Disconnect; override;
    function GetDataSource: TDataSource; override;
    function GetParamsCount: Word;
    procedure SetDBFlag(Flag: Integer; Value: Boolean); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure ExecSQL;
    function ParamByName(const Value: string): TFDParam;
    procedure Prepare;
    procedure UnPrepare;
    property Prepared: Boolean read FPrepared write SetPrepare;
    property ParamCount: Word read GetParamsCount;
    property Local: Boolean read FLocal;
    property StmtHandle: HDBIStmt read FStmtHandle;
    property Text: string read FText;
    property RowsAffected: Integer read GetRowsAffected;
    property SQLBinary: PChar read FSQLBinary write FSQLBinary;
  published
    property Constrained: Boolean read FConstrained write FConstrained default False;
    property Constraints stored ConstraintsStored;
    property DataSource: TDataSource read GetDataSource write SetDataSource;
    property ParamCheck: Boolean read FParamCheck write FParamCheck default True;
    property UpdateOptions.RequestLive: Boolean read FRequestLive write FRequestLive default False;
    property SQL: TStrings read FSQL write SetQuery;
    { This property must be listed after the SQL property for Delphi 1.0 compatibility }
    property Params: TFDParams read FParams write SetParamsList;
    property FetchOptions.Unidirectional: Boolean read FUniDirectional write FUniDirectional default False;
    property UpdateOptions.UpdateMode;
    property UpdateObject;
end;

{ TFDUpdateSQL }

  TFDUpdateSQL = class(TDataSetUpdateObject)
  private
    FDataSet: TFDRDBMSDataSet;
    FQueries: array[TFDUpdateRequest] of TFDQuery;
    FSQLText: array[TFDUpdateRequest] of TStrings;
    function GetQuery(UpdateKind: TFDUpdateRequest): TFDQuery;
    function GetSQL(UpdateKind: TFDUpdateRequest): TStrings;
    function GetSQLIndex(Index: Integer): TStrings;
    procedure SetSQL(UpdateKind: TFDUpdateRequest; Value: TStrings);
    procedure SetSQLIndex(Index: Integer; Value: TStrings);
  protected
    function GetDataSet: TFDRDBMSDataSet; override;
    procedure SetDataSet(ADataSet: TFDRDBMSDataSet); override;
    procedure SQLChanged(Sender: TObject);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Apply(UpdateKind: TFDUpdateRequest); override;
    procedure ExecSQL(UpdateKind: TFDUpdateRequest);
    procedure SetParams(UpdateKind: TFDUpdateRequest);
    property DataSet;
    property Query[UpdateKind: TFDUpdateRequest]: TFDQuery read GetQuery;
    property SQL[UpdateKind: TFDUpdateRequest]: TStrings read GetSQL write SetSQL;
  published
    property ModifySQL: TStrings index 0 read GetSQLIndex write SetSQLIndex;
    property InsertSQL: TStrings index 1 read GetSQLIndex write SetSQLIndex;
    property DeleteSQL: TStrings index 2 read GetSQLIndex write SetSQLIndex;
  end;

{ TFDBlobStream }

  TFDBlobStream = class(TStream)
  private
    FField: TBlobField;
    FDataSet: TFDRDBMSDataSet;
    FBuffer: PChar;
    FMode: TBlobStreamMode;
    FFieldNo: Integer;
    FOpened: Boolean;
    FModified: Boolean;
    FPosition: Longint;
    FBlobData: TBlobData;
    FCached: Boolean;
    FCacheSize: Longint;
    function GetBlobSize: Longint;
  public
    constructor Create(Field: TBlobField; Mode: TBlobStreamMode);
    destructor Destroy; override;
    function Read(var Buffer; Count: Longint): Longint; override;
    function Write(const Buffer; Count: Longint): Longint; override;
; override;
    procedure Truncate;
  end;

function AnsiToNative(Locale: TLocale; const AnsiStr: string;
  NativeStr: PChar; MaxLen: Integer): PChar;
procedure NativeToAnsi(Locale: TLocale; NativeStr: PChar;
  var AnsiStr: string);
procedure AnsiToNativeBuf(Locale: TLocale; Source, Dest: PChar; Len: Integer);
procedure NativeToAnsiBuf(Locale: TLocale; Source, Dest: PChar; Len: Integer);

function NativeCompareStr(Locale: TLocale; const S1, S2: string; Len: Integer): Integer;
function NativeCompareStrBuf(Locale: TLocale; const S1, S2: PChar; Len: Integer): Integer;
function NativeCompareText(Locale: TLocale; const S1, S2: string; Len: Integer): Integer;
function NativeCompareTextBuf(Locale: TLocale; const S1, S2: PChar; Len: Integer): Integer;

procedure DbiError(ErrorCode: DBIResult);
procedure Check(Status: DBIResult);
procedure RegisterBDEInitProc(const InitProc: TBDEInitProc);

const
  { Backward compatibility for TConfigMode }
  cmVirtual = [cfmVirtual];
  cmPersistent = [cfmPersistent];
  cmSession = [cfmSession];
  cmAll = [cfmVirtual, cfmPersistent, cfmSession];

var
  Session: TFDManager;
  Sessions: TSessionList;
  CreateProviderProc: function(DataSet: TFDRDBMSDataSet): IProvider = nil;

implementation

uses
  Forms, DBPWDlg, DBLogDlg, DBConsts, ActiveX, BtrAlias, BtrDDF, BtrErr, 
  BtrConst, BtrCursor, BtrFDesc, BtrTableCursor, BtrSQLCursor;

var
  FCSect: TRTLCriticalSection;
  StartTime: LongInt = 0;
  TimerID: Word;
  BDEInitProcs: TList;

{ TQueryDataLink }

type
  TQueryDataLink = class(TDataLink)
  private
    FQuery: TFDQuery;
  protected
    procedure ActiveChanged; override;
    procedure RecordChanged(Field: TField); override;
    procedure CheckBrowseMode; override;
  public
    constructor Create(AQuery: TFDQuery);
  end;

{ Utility routines }

function DefaultSession: TFDManager;
begin
  Result := DBTables.Session;
end;

procedure RegisterBDEInitProc(const InitProc: TBDEInitProc);
begin
  if not Assigned(BDEInitProcs) then
    BDEInitProcs := TList.Create;
  BDEInitProcs.Add(@InitProc);
end;

procedure CheckIndexOpen(Status: DBIResult);
begin
  if (Status <> 0) and (Status <> DBIERR_INDEXOPEN) then
    DbiError(Status);
end;

{ Timer callback function }

procedure FreeTimer;
begin
  if TimerID <> 0 then
  begin
    KillTimer(0, TimerID);
    TimerID := 0;
    StartTime := 0;
    Screen.Cursor := crDefault;
  end;
end;

procedure TimerCallBack(hWnd: HWND; Message: Word; TimerID: Word;
  SysTime: LongInt); stdcall;
begin
  FreeTimer;
end;

{ BdeCallbacks }

function BdeCallBack(CallType: CBType; Data: Longint;
  CBInfo: Pointer): CBRType; stdcall;
begin
  if (Data <> 0) then
    Result := TBDECallback(Data).Invoke(CallType, CBInfo) else
    Result := cbrUSEDEF;
end;

function DLLDetachCallBack(CallType: CBType; Data: Longint;
  CBInfo: Pointer): CBRType; stdcall;
begin
  FDManager.FDLLDetach := True;
  Sessions.CloseAll;
  Result := cbrUSEDEF
end;

constructor TBDECallback.Create(AOwner: TObject; Handle: hDBICur; CBType: CBType;
  CBBuf: Pointer; CBBufSize: Integer; CallbackEvent: TBDECallbackEvent;
  Chain: Boolean);
begin
  FOwner := AOwner;
  FHandle := Handle;
  FCBType := CBType;
  FCallbackEvent := CallbackEvent;
  DbiGetCallBack(Handle, FCBType, @FOldCBData, @FOldCBBufLen, @FOldCBBuf, FOldCBFunc);
  if not Assigned(FOldCBFunc) or Chain then
  begin
    Check(DbiRegisterCallback(FHandle, FCBType, Longint(Self), CBBufSize,
      CBBuf, BdeCallBack));
    FInstalled := True;
  end;
end;

destructor TBDECallback.Destroy;
begin
  if FInstalled then
  begin
    if Assigned(FOldCBFunc) then
    try
      DbiRegisterCallback(FHandle, FCBType, FOldCBData, FOldCBBufLen,
        FOldCBBuf, FOldCBFunc);
    except
    end
    else
      DbiRegisterCallback(FHandle, FCBType, 0, 0, nil, nil);
  end;
end;

function TBDECallback.Invoke(CallType: CBType; CBInfo: Pointer): CBRType;
begin
  if CallType = FCBType then
    Result := FCallbackEvent(CBInfo) else
    Result := cbrUSEDEF;
  if Assigned(FOldCBFunc)
    then Result := FOldCBFunc(CallType, FOldCBData, CBInfo);
end;

{ Utility routines }

function StrToOem(const AnsiStr: string): string;
begin
  SetLength(Result, Length(AnsiStr));
  if Length(Result) > 0 then
    CharToOem(PChar(AnsiStr), PChar(Result));
end;

function AnsiToNative(Locale: TLocale; const AnsiStr: string;
  NativeStr: PChar; MaxLen: Integer): PChar;
var
  Len: Integer;
begin
  Len := Length(AnsiStr);
  if Len > MaxLen then
  begin
    Len := MaxLen;
    if SysLocale.FarEast and (ByteType(AnsiStr, Len) = mbLeadByte) then
      Dec(Len);
  end;
  NativeStr[Len] := #0;
  if Len > 0 then AnsiToNativeBuf(Locale, Pointer(AnsiStr), NativeStr, Len);
  Result := NativeStr;
end;

procedure NativeToAnsi(Locale: TLocale; NativeStr: PChar;
  var AnsiStr: string);
var
  Len: Integer;
begin
  Len := StrLen(NativeStr);
  SetString(AnsiStr, nil, Len);
  if Len > 0 then NativeToAnsiBuf(Locale, NativeStr, Pointer(AnsiStr), Len);
end;

procedure AnsiToNativeBuf(Locale: TLocale; Source, Dest: PChar; Len: Integer);
var
  DataLoss: LongBool;
begin
  if Len > 0 then
    if Locale <> nil then
      DbiAnsiToNative(Locale, Dest, Source, Len, DataLoss) else
      CharToOemBuff(Source, Dest, Len);
end;

procedure NativeToAnsiBuf(Locale: TLocale; Source, Dest: PChar; Len: Integer);
var
  DataLoss: LongBool;
begin
  if Len > 0 then
    if Locale <> nil then
      DbiNativeToAnsi(Locale, Dest, Source, Len, DataLoss) else
      OemToCharBuff(Source, Dest, Len)
end;

function NativeCompareStr(Locale: TLocale; const S1, S2: string; Len: Integer): Integer;
begin
  Result := NativeCompareStrBuf(Locale, PChar(S1), PChar(S2), Len);
end;

function NativeCompareStrBuf(Locale: TLocale; const S1, S2: PChar; Len: Integer): Integer;
begin
  if Len > 0 then
    Result := OsLdStrnCmp(Locale, S1, S2, Len) else
    Result := OsLdStrCmp(Locale, S1, S2);
end;

function NativeCompareText(Locale: TLocale; const S1, S2: string; Len: Integer): Integer;
begin
  Result := NativeCompareTextBuf(Locale, PChar(S1), PChar(S2), Len);
end;

function NativeCompareTextBuf(Locale: TLocale; const S1, S2: PChar; Len: Integer): Integer;
begin
  if Len > 0 then
    Result := OsLdStrnCmpi(Locale, S1, S2, Len) else
    Result := OsLdStrCmpi(Locale, S1, S2);
end;

function IsDirectory(const ConnectionName: string): Boolean;
var
  I: Integer;
begin
  Result := True;
  if (ConnectionName = '') then Exit;
  I := 1;
  while I <= Length(ConnectionName) do
  begin
    if ConnectionName[I] in LeadBytes then Inc(I)
    else if ConnectionName[I] in [':','\'] then Exit;
    Inc(I);
  end;
  Result := False;
end;

function GetIntProp(const Handle: Pointer; PropName: Integer): Integer;
var
  Length: Word;
  Value: Integer;
begin
  Value := 0;
  Check(DbiGetProp(HDBIObj(Handle), propName, @Value, SizeOf(Value), Length));
  Result := Value;
end;

function StringListToParams(List: TStrings): string;
var
  S: String;
  P, I: Integer;
begin
  for I := 0 to List.Count - 1 do
  begin
    S := List[I];
    P := Pos('=', S);
    if (P >= 0) and (P < Length(S)) then
      Result := Format('%s%s:"%s";', [Result, Copy(S, 1, P-1), Copy(S, P+1, 255)]);
  end;
  Result := StrToOem(Result);
  SetLength(Result, Length(Result) - 1);
end;

procedure DbiError(ErrorCode: DBIResult);
begin
  raise EFDDBEngineException.Create(ErrorCode);
end;

procedure Check(Status: DBIResult);
begin
  if Status <> 0 then DbiError(Status);
end;

{ TDBError }

constructor TDBError.Create(Owner: EFDDBEngineException; ErrorCode: DBIResult;
  NativeError: Longint; Message: PChar);
begin
  Owner.FErrors.Add(Self);
  FErrorCode := ErrorCode;
  FNativeError := NativeError;
  FMessage := Message;
end;

function TDBError.GetCategory: Byte;
begin
  Result := Hi(FErrorCode);
end;

function TDBError.GetSubCode: Byte;
begin
  Result := Lo(FErrorCode);
end;

{ EFDDBEngineException }

constructor EFDDBEngineException.Create(ErrorCode: DBIResult);
var
  ErrorIndex: Integer;
  EntryCode: DBIResult;
  NativeError: Longint;
  ContextBuf: DBIMSG;
  Messages: TStrings;

  procedure AddMessage(const Msg: string);
  begin
    if (Msg <> '') and (Messages.IndexOf(Msg) = -1) then
      Messages.Add(Msg);
  end;

  function GetErrorString(Code: DBIResult): string;
  var
    Msg: DBIMSG;
  begin
    DbiGetErrorString(Code, Msg);
    Result := Msg;
    Trim(Result);
  end;

begin
  FreeTimer;
  FErrors := TList.Create;
  if not DefaultSession.Active and (ErrorCode <> DBIERR_INTERFACEVER) then
  begin
    Message := Format(SInitError, [ErrorCode]);
    TDBError.Create(Self, ErrorCode, 0, PChar(Message));
  end else
  begin
    TDBError.Create(Self, ErrorCode, 0, PChar(GetErrorString(ErrorCode)));
    Messages := TStringList.Create;
    try
      if ErrorCode <> DBIERR_USERCONSTRERR then
        AddMessage(Errors[0].Message);
      ErrorIndex := 1;
      while True do
      begin
        EntryCode := DbiGetErrorEntry(ErrorIndex, NativeError, ContextBuf);
        if (EntryCode = DBIERR_NONE) or (EntryCode = DBIERR_NOTINITIALIZED) then
          Break;
        TDBError.Create(Self, EntryCode, NativeError, ContextBuf);
        if (NativeError = 0) and (ErrorCode <> DBIERR_USERCONSTRERR) then
          AddMessage(GetErrorString(EntryCode));
        AddMessage(Trim(ContextBuf));
        Inc(ErrorIndex);
      end;
      Message := Messages.Text;
      if Message <> '' then
        Message := Copy(Message, 1, Length(Message)-2) else
        Message := Format(SBDEError, [ErrorCode]);
    finally
      Messages.Free;
    end;
 end;
end;

destructor EFDDBEngineException.Destroy;
var
  I: Integer;
begin
  if FErrors <> nil then
  begin
    for I := FErrors.Count - 1 downto 0 do TDBError(FErrors[I]).Free;
    FErrors.Free;
  end;
  inherited Destroy;
end;

function EFDDBEngineException.GetError(Index: Integer): TDBError;
begin
  Result := FErrors[Index];
end;

function EFDDBEngineException.GetErrorCount: Integer;
begin
  Result := FErrors.Count;
end;

{ TSessionList }

constructor TSessionList.Create;
begin
  inherited Create;
  FSessions := TList.Create;
  FSessionNumbers := TBits.Create;
  InitializeCriticalSection(FCSect);
end;

destructor TSessionList.Destroy;
begin
  CloseAll;
  DeleteCriticalSection(FCSect);
  FSessionNumbers.Free;
  FSessions.Free;
  inherited Destroy;
end;

procedure TSessionList.AddSession(ASession: TFDManager);
begin
  if FSessions.Count = 0 then ASession.FDefault := True;
  FSessions.Add(ASession);
end;

procedure TSessionList.CloseAll;
var
  I: Integer;
begin
  for I := FSessions.Count-1 downto 0 do
    TFDManager(FSessions[I]).Free;
end;

function TSessionList.GetCount: Integer;
begin
  Result := FSessions.Count;
end;

function TSessionList.GetCurrentSession: TFDManager;
var
  Handle: HDBISes;
  I: Integer;
begin
  Check(DbiGetCurrSession(Handle));
  for I := 0 to FSessions.Count - 1 do
    if TFDManager(FSessions[I]).Handle = Handle then
    begin
      Result := TFDManager(FSessions[I]);
      Exit;
    end;
  Result := nil;
end;

function TSessionList.GetSession(Index: Integer): TFDManager;
begin
  Result := TFDManager(FSessions[Index]);
end;

;
begin
;
  if Result = nil then
;
end;

;
var
  I: Integer;
begin
;
;
    end;
    Result := nil;
  end;
end;

procedure TSessionList.GetSessionNames(List: TStrings);
var
  I: Integer;
begin
  List.BeginUpdate;
  try
    List.Clear;
    for I := 0 to FSessions.Count - 1 do
      with TFDManager(FSessions[I]) do
;
  finally
    List.EndUpdate;
  end;
end;

;
begin
;
  if Result = nil then
  begin
    Result := TFDManager.Create(nil);
;
  end;
  Result.SetActive(True);
end;

procedure TSessionList.SetCurrentSession(Value: TFDManager);
begin
  Check(DbiSetCurrSession(Value.FHandle))
end;

{ TFDManager }

constructor TFDManager.Create(AOwner: TComponent);
begin
  ValidateAutoSession(AOwner, False);
  inherited Create(AOwner);
  FDatabases := TList.Create;
  FCallbacks := TList.Create;
  FKeepConnections := True;
  FSQLHourGlass := True;
  Sessions.AddSession(Self);
  FReserved := 0;
  FHandle := nil;
end;

destructor TFDManager.Destroy;
begin
  SetActive(False);
  Sessions.FSessions.Remove(Self);
  FDatabases.Free;
  FCallbacks.Free;
  inherited Destroy;
end;

procedure TFDManager.AddConnectionDef(const Name, Driver: string; List: TStrings);
begin
  InternalAddAlias(Name, Driver, List, ConfigMode, True);
end;

procedure TFDManager.AddDriver(const Name: string; List: TStrings);
var
  Params: string;
  CfgModeSave: TConfigMode;
begin
  Params := StringListToParams(List);
  LockSession;
  try
    CfgModeSave := ConfigMode;
    try
      CheckConfigMode(ConfigMode);
      Check(DbiAddDriver(nil, PChar(StrToOem(Name)), PChar(Params), Bool(-1)));
    finally
      ConfigMode := cfgModeSave;
    end;
  finally
    UnlockSession;
  end;
  DBNotification(dbAddDriver, Pointer(Name));
end;

procedure TFDManager.AddDatabase(Value: TFDConnection);
begin
  FDatabases.Add(Value);
  DBNotification(dbAdd, Value);
end;

procedure TFDManager.AddStandardAlias(const Name, Path, DefaultDriver: string);
var
  AliasParams: TStringList;
begin
  AliasParams := TStringList.Create;
  try
    AliasParams.Add(Format('%s=%s', [szCFGDBPATH, Path]));
    AliasParams.Add(Format('%s=%s', [szCFGDBDEFAULTDRIVER, DefaultDriver]));
    AddConnectionDef(Name, szCFGDBSTANDARD, AliasParams);
  finally
    AliasParams.Free;
  end;
end;

procedure TFDManager.AddPassword(const Password: string);
var
  Buffer: array[0..255] of Char;
begin
  LockSession;
  try
    if Password <> '' then
      Check(DbiAddPassword(AnsiToNative(Locale, Password, Buffer,
        SizeOf(Buffer) - 1)));
  finally
    UnlockSession;
  end;
end;

procedure TFDManager.CallBDEInitProcs;
var
  I: Integer;
begin
  if Assigned(BDEInitProcs) then
    for I := 0 to BDEInitProcs.Count - 1 do
      TBDEInitProc(BDEInitProcs[I])(Self);
end;

procedure TFDManager.CheckInactive;
begin
  if Active then
    DatabaseError(SSessionActive);
end;

procedure TFDManager.CheckConfigMode(CfgMode: TConfigMode);
begin
  if CfgMode = cmAll then CfgMode := cmPersistent;
  ConfigMode := CfgMode;
end;

procedure TFDManager.Close;
begin
  SetActive(False);
end;

procedure TFDManager.CloseConnection(Database: TFDConnection);
begin
  with Database do
  begin
    if FRefCount <> 0 then Dec(FRefCount);
    if (FRefCount = 0) and not KeepConnection then
      if not Temporary then Close else
         if not (csDestroying in ComponentState) then Free;
  end;
end;

procedure TFDManager.CloseDatabaseHandle(Database: TFDConnection);
var
  I: Integer;
  DB: TFDConnection;
begin
  for I := 0 to FDatabases.Count - 1 do
  begin
    DB := FDatabases[I];
    if (DB <> Database) and (DB.Handle <> nil) and
       (AnsiCompareText(DB.ConnectionName, Database.ConnectionName) = 0) then
      Exit;
  end;
  if TObject(Database.FHandle) is TBtrDDF then
    TBtrDDF(Database.FHandle).Free  { zapremo in unicimo DDF }
  else
    DbiCloseDatabase(Database.FHandle);
end;

function TFDManager.DBLoginCallback(CBInfo: Pointer): CBRType;
var
  Database: TFDConnection;
  UserName, Password: string;
  AliasParams: TStringList;
begin
  Result := cbrYES;
  with PCBDBLogin(CBInfo)^ do
  try
    if hDB = nil then
    begin
      if not FBDEOwnsLoginCbDb then
      begin
        Database := OpenConnection(szDbName);
        if not Database.HandleShared then
        begin
          hDb := Database.Handle;
          bCallbackToClose := True;
        end else
        begin
          CloseConnection(Database);
          Result := cbrAbort;
        end;
      end else
      begin
        AliasParams := TStringList.Create;
        try
          GetConnectionDefParams(szDbName, AliasParams);
          UserName := AliasParams.Values[szUSERNAME];
        finally
          AliasParams.Free;
        end;
        Password := '';
        if LoginDialogEx(szDbName, UserName, Password, True) then
        begin
          AnsiToNative(Locale, Password, szPassword, SizeOf(szPassword) - 1);
          bCallbackToClose := False;
        end
        else
          Result :=cbrAbort;
      end
    end else
    begin
      Database := FindConnection(szDbName);
      if Assigned(Database) and (hDB = Database.Handle) then
        CloseConnection(Database);
    end;
  except
    Result := cbrAbort;
  end;
end;

procedure TFDManager.DBNotification(DBEvent: TDatabaseEvent; const Param);
begin
  if Assigned(FOnDBNotify) then FOnDBNotify(DBEvent, Param);
end;

procedure TFDManager.DeleteConnectionDef(const Name: string);
begin
  InternalDeleteAlias(Name, ConfigMode, True);
end;

procedure TFDManager.DeleteDriver(const Name: string);
begin
  DBNotification(dbDeleteDriver, Pointer(Name));
  LockSession;
  try
    DbiDeleteDriver(nil, PChar(StrToOem(Name)), False);
  finally
    UnlockSession;
  end;
end;

procedure TFDManager.DeleteConfigPath(const Path, Node: string);
var
  CfgPath: string;
begin
  CfgPath := Format(Path, [Node]);
  if DbiCfgPosition(nil, PChar(CfgPath)) = 0 then
    Check(DbiCfgDropRecord(nil, PChar(CfgPath)));
end;

procedure TFDManager.DropConnections;
var
  I: Integer;
begin
  for I := FDatabases.Count - 1 downto 0 do
    with TFDConnection(FDatabases[I]) do
      if Temporary and (FRefCount = 0) then Free;
end;

function TFDManager.FindConnection(const ConnectionName: string): TFDConnection;
var
  I: Integer;
begin
  for I := 0 to FDatabases.Count - 1 do
  begin
    Result := FDatabases[I];
    if ((Result.ConnectionName <> '') or Result.Temporary) and
      (AnsiCompareText(Result.ConnectionName, ConnectionName) = 0) then Exit;
  end;
  Result := nil;
end;

function TFDManager.DoFindDatabase(const ConnectionName: string;
  AOwner: TComponent): TFDConnection;
var
  I: Integer;
begin
  if AOwner <> nil then
    for I := 0 to FDatabases.Count - 1 do
    begin
      Result := FDatabases[I];
      if (Result.Owner = AOwner) and (Result.HandleShared) and
        (AnsiCompareText(Result.ConnectionName, ConnectionName) = 0) then Exit;
    end;
  Result := FindConnection(ConnectionName);
end;

function TFDManager.FindDatabaseHandle(const ConnectionName: string): HDBIDB;
var
  I: Integer;
  DB: TFDConnection;
begin
  for I := 0 to FDatabases.Count - 1 do
  begin
    DB := FDatabases[I];
    if (DB.Handle <> nil) and
       (AnsiCompareText(DB.ConnectionName, ConnectionName) = 0) and
       DB.HandleShared then
    begin
      Result := DB.Handle;
      Exit;
    end;
  end;
  Result := nil;
end;

function TFDManager.GetActive: Boolean;
begin
  Result := FHandle <> nil;
end;

function TFDManager.GetAliasDriverName(const ConnectionDefName: string): string;
var
  Desc: DBDesc;
begin
  if BtrAliasList.IsBtrieveAlias(ConnectionDefName) then
    begin
      Result := 'BTRIEVE';
      Exit;
    end;
  LockSession;
  try
    if DbiGetDatabaseDesc(PChar(StrToOem(ConnectionDefName)), @Desc) <> 0 then
      DatabaseErrorFmt(SInvalidAliasName, [ConnectionDefName]);
  finally
    UnlockSession;
  end;
  if Desc.szDBType[sizeOf(Desc.szDBType) - 1] <> #0 then
    Desc.szDBType[sizeOf(Desc.szDBType) - 1] := #0;
  OemToChar(Desc.szDBType, Desc.szDBType);
  Result := Desc.szDBType;
end;

procedure TFDManager.GetConnectionDefNames(List: TStrings);
var
  Cursor: HDBICur;
  Desc: DBDesc;
begin
  List.BeginUpdate;
  try
    List.Clear;
    LockSession;
    try
      Check(DbiOpenDatabaseList(Cursor));
    finally
      UnlockSession;
    end;
    try
      while DbiGetNextRecord(Cursor, dbiNOLOCK, @Desc, nil) = 0 do
      begin
        OemToChar(Desc.szName, Desc.szName);
        List.Add(Desc.szName);
      end;
    finally
      DbiCloseCursor(Cursor);
    end;
    BtrAliasList.DodajImena(List);
  finally
    List.EndUpdate;
  end;
end;

procedure TFDManager.GetConnectionDefParams(const ConnectionDefName: string; List: TStrings);
var
  SAlias: DBIName;
  Desc: DBDesc;
  { za BTR }
  DDFPath : string;
begin
  List.BeginUpdate;
  try
    List.Clear;
    if BtrAliasList.GetBtrieveAliasPath(ConnectionDefName,DDFPath) then
      begin
        List.Add('DDFPATH='+DDFPath);
      end
    else
      begin
        StrPLCopy(SAlias, ConnectionDefName, SizeOf(SAlias) - 1);
        CharToOEM(SAlias, SAlias);
        LockSession;
        try
          Check(DbiGetDatabaseDesc(SAlias, @Desc));
        finally
          UnlockSession;
        end;
        if Desc.szDBType[sizeOf(Desc.szDBType) - 1] <> #0 then
          Desc.szDBType[sizeOf(Desc.szDBType) - 1] := #0;
        if StrIComp(Desc.szDbType, szCFGDBSTANDARD) = 0 then
        begin
          GetConfigParams('\DATABASES\%s\DB INFO', SAlias, List);
          List.Values[szCFGDBTYPE] := '';
        end
        else
          GetConfigParams('\DATABASES\%s\DB OPEN', SAlias, List);
      end;
  finally
    List.EndUpdate;
  end;
end;

procedure TFDManager.GetConfigParams(const Path, Section: string; List: TStrings);
var
  Cursor: HDBICur;
  ConfigDesc: CFGDesc;
begin
  LockSession;
  try
    Check(DbiOpenCfgInfoList(nil, dbiREADONLY, cfgPERSISTENT, PChar(Format(Path,
      [Section])), Cursor));
  finally
    UnlockSession;
  end;
  try
    while DbiGetNextRecord(Cursor, dbiNOLOCK, @ConfigDesc, nil) = 0 do
      with ConfigDesc do
      begin
        OemToChar(szValue, szValue);
        List.Add(Format('%s=%s', [szNodeName, szValue]));
      end;
  finally
    DbiCloseCursor(Cursor);
  end;
end;

function TFDManager.GetDatabase(Index: Integer): TFDConnection;
begin
  Result := FDatabases[Index];
end;

function TFDManager.GetDatabaseCount: Integer;
begin
  Result := FDatabases.Count;
end;

procedure TFDManager.GetConnectionNames(List: TStrings);
var
  I: Integer;
  Names: TStringList;
begin
  Names := TStringList.Create;
  try
    Names.Sorted := True;
    GetConnectionDefNames(Names);
    for I := 0 to FDatabases.Count - 1 do
      with TFDConnection(FDatabases[I]) do
        if not IsDirectory(ConnectionName) then Names.Add(ConnectionName);
    List.Assign(Names);
  finally
    Names.Free;
  end;
end;

procedure TFDManager.GetDriverNames(List: TStrings);
var
  Cursor: HDBICur;
  Name: array[0..255] of Char;
begin
  List.BeginUpdate;
  try
    List.Clear;
    List.Add(szCFGDBSTANDARD);
    LockSession;
    try
      Check(DbiOpenDriverList(Cursor));
    finally
      UnlockSession;
    end;
    try
      while DbiGetNextRecord(Cursor, dbiNOLOCK, @Name, nil) = 0 do
        if (StrIComp(Name, szPARADOX) <> 0) and
          (StrIComp(Name, szDBASE) <> 0) then
        begin
          OemToChar(Name, Name);
          List.Add(Name);
        end;
      List.Add('BTRIEVE');
    finally
      DbiCloseCursor(Cursor);
    end;
  finally
    List.EndUpdate;
  end;
end;

procedure TFDManager.GetDriverParams(const DriverName: string;
  List: TStrings);
begin
  List.BeginUpdate;
  try
    List.Clear;
    if DriverName='BTRIEVE' then
    begin
      List.Add('DDFPATH=');
    end
    else if CompareText(DriverName, szCFGDBSTANDARD) = 0 then
    begin
      List.Add(Format('%s=', [szCFGDBPATH]));
      List.Add(Format('%s=%s', [szCFGDBDEFAULTDRIVER, szPARADOX]));
      List.Add(Format('%s=%s', [szCFGDBENABLEBCD, szCFGFALSE]));
    end
    else
      GetConfigParams('\DRIVERS\%s\DB OPEN', StrToOem(DriverName), List);
  finally
    List.EndUpdate;
  end;
end;

function TFDManager.GetHandle: HDBISes;
begin
  if FHandle <> nil then
    Check(DbiSetCurrSession(FHandle))
  else
    SetActive(True);
  Result := FHandle;
end;

function TFDManager.GetNetFileDir: string;
var
  Length: Word;
  Buffer: array[0..255] of Char;
begin
  if Active and not (csWriting in ComponentState) then
  begin
    LockSession;
    try
      Check(DbiGetProp(HDBIOBJ(FHandle), sesNETFILE, @Buffer, SizeOf(Buffer),
        Length));
    finally
      UnLockSession;
    end;
    NativeToAnsi(nil, Buffer, Result);
  end else
    Result := FNetFileDir;
    Result := FNetFileDir;
  Result := AnsiUpperCaseFileName(Result);
end;

function TFDManager.GetPrivateDir: string;
var
  SessionInfo: SESInfo;
begin
  if Active and not (csWriting in ComponentState) then
  begin
    LockSession;
    try
      Check(DbiGetSesInfo(SessionInfo));
    finally
      UnlockSession;
    end;
    NativeToAnsi(nil, SessionInfo.szPrivDir, Result);
  end else
    Result := FPrivateDir;
  Result := AnsiUpperCaseFileName(Result);
end;

function TFDManager.GetPassword: Boolean;
begin
  if Assigned(FOnPassword) then
  begin
    Result := False;
    FOnPassword(Self, Result)
  end else
    Result := PasswordDialog(Self);
end;

procedure TFDManager.GetTableNames(const ConnectionName, Pattern: string;
  Extensions, SystemTables: Boolean; List: TStrings);
var
  Database: TFDConnection;
  Cursor: HDBICur;
  WildCard: PChar;
  Name: string;
  SPattern: array[0..127] of Char;
  Desc: TBLBaseDesc;
begin
  List.BeginUpdate;
  try
    List.Clear;
    Database := OpenConnection(ConnectionName);
    if TObject(Database.Handle) is TBtrDDF then
      try
       (* WildCard := nil; { uporaba WildCard ne dela !!! }
        if Pattern <> '' then
          WildCard := AnsiToNative(Database.Locale, Pattern, SPattern,
            SizeOf(SPattern) - 1)*);
        TBtrDDF(Database.FHandle).BeginTableList(SystemTables{,WildCard});
        try
          while TBtrDDF(Database.FHandle).NextTableList(Desc) do
            with Desc do
            begin
              NativeToAnsi(Database.Locale, szName, Name);
              List.Add(Name);
            end;
        finally
          TBtrDDF(Database.FHandle).EndTableList;
        end;
      finally
        CloseConnection(Database);
      end
    else
      try
        WildCard := nil;
        if Pattern <> '' then
          WildCard := AnsiToNative(Database.Locale, Pattern, SPattern,
            SizeOf(SPattern) - 1);
        Check(DbiOpenTableList(Database.Handle, False, SystemTables,
          WildCard, Cursor));
        try
          while DbiGetNextRecord(Cursor, dbiNOLOCK, @Desc, nil) = 0 do
            with Desc do
            begin
              if Extensions and (szExt[0] <> #0) then
                StrCat(StrCat(szName, '.'), szExt);
              NativeToAnsi(Database.Locale, szName, Name);
              List.Add(Name);
            end;
        finally
          DbiCloseCursor(Cursor);
        end;
      finally
        CloseConnection(Database);
      end;
  finally
    List.EndUpdate;
  end;
end;

procedure TFDManager.GetStoredProcNames(const ConnectionName: string; List: TStrings);
var
  Database: TFDConnection;
  Cursor: HDBICur;
  Name: string;
  Desc: SPDesc;
begin
  List.BeginUpdate;
  try
    List.Clear;
    Database := OpenConnection(ConnectionName);
    if TObject(Database.Handle) is TBtrDDF then
      try
        { zaenkrat brez }
      finally
        CloseConnection(Database);
      end
    else
      try
        Check(DbiOpenSPList(Database.Handle, False, True, nil, Cursor));
        try
          while DbiGetNextRecord(Cursor, dbiNOLOCK, @Desc, nil) = 0 do
            with Desc do
            begin
              NativeToAnsi(Database.Locale, szName, Name);
              List.Add(Name);
            end;
        finally
          DbiCloseCursor(Cursor);
        end;
      finally
        CloseConnection(Database);
      end;
  finally
    List.EndUpdate;
  end;
end;

procedure TFDManager.InitializeBDE;
var
  Status: DBIResult;
  Env: DbiEnv;
  ClientHandle: hDBIObj;
  SetCursor: Boolean;
begin
  SetCursor := GetCurrentThreadID = MainThreadID;
  if SetCursor then
    Screen.Cursor := crHourGlass;
  try
    FillChar(Env, SizeOf(Env), 0);
    StrPLCopy(Env.szLang, SIDAPILangID, SizeOf(Env.szLang) - 1);
    Status := DbiInit(@Env);
    if (Status <> DBIERR_NONE) and (Status <> DBIERR_MULTIPLEINIT) then
      Check(Status);
    Check(DbiGetCurrSession(FHandle));
    if DbiGetObjFromName(objCLIENT, nil, ClientHandle) = 0 then
      DbiSetProp(ClientHandle, clSQLRESTRICT, GDAL);
    if IsLibrary then
      DbiRegisterCallback(nil, cbDETACHNOTIFY, 0, 0, nil, DLLDetachCallBack);
  finally
    if SetCursor then
      Screen.Cursor := crDefault;
  end;
end;

procedure TFDManager.InternalAddAlias(const Name, Driver: string; List: TStrings;
  CfgMode: TConfigMode; RestoreMode: Boolean);
var
  Params: string;
  DrvName: string;
  CfgModeSave: TConfigMode;
begin
  Params := StringListToParams(List);
  DrvName := List.Values[szCFGDBDEFAULTDRIVER];
  if (DrvName = '') then
  begin
    if (CompareText(Driver, szCFGDBSTANDARD) = 0) then
      DrvName := szPARADOX else
      DrvName := Driver;
  end;
  LockSession;
  try
    CfgModeSave := ConfigMode;
    try
      CheckConfigMode(CfgMode);
      Check(DbiAddAlias(nil, PChar(StrToOem(Name)), PChar(StrToOem(DrvName)), PChar(Params), Bool(-1)));
    finally
      if RestoreMode then ConfigMode := CfgModeSave;
    end;
  finally
    UnlockSession;
  end;
  DBNotification(dbAddAlias, Pointer(Name));
end;

procedure TFDManager.InternalDeleteAlias(const Name: string;
  CfgMode: TConfigMode; RestoreMode: Boolean);
var
  CfgModeSave: TConfigMode;
begin
  DBNotification(dbDeleteAlias, Pointer(Name));
  LockSession;
  try
    CfgModeSave := ConfigMode;
    try
      CheckConfigMode(CfgMode);
      DeleteConfigPath('\DATABASES\%s', StrToOem(Name));
    finally
      if RestoreMode then ConfigMode := cfgModeSave;
    end;
  finally
    UnlockSession;
  end;
end;

function TFDManager.IsConnectionDef(const Name: string): Boolean;
begin
  MakeCurrent;
  Result := BtrAliasList.IsBtrieveAlias(Name);
  if not Result then
    Result := DbiCfgPosition(nil, PChar(Format('\DATABASES\%s', [StrToOem(Name)]))) = 0;
end;

procedure TFDManager.Loaded;
begin
  inherited Loaded;
  try
    if AutoSessionName then SetSessionNames;
    if FStreamedActive then SetActive(True);
  except
    if csDesigning in ComponentState then
      Application.HandleException(Self)
    else
      raise;
  end;
end;

procedure TFDManager.LockSession;
begin
  if FLockCount = 0 then
  begin
    EnterCriticalSection(FCSect);
    Inc(FLockCount);
    MakeCurrent;
  end
  else
    Inc(FLockCount);
end;

procedure TFDManager.UnLockSession;
begin
  Dec(FLockCount);
  if FLockCount = 0 then
    LeaveCriticalSection(FCSect);
end;

procedure TFDManager.MakeCurrent;
begin
  if FHandle <> nil then
    Check(DbiSetCurrSession(FHandle))
  else
    SetActive(True);
end;

procedure TFDManager.ModifyConnectionDef(Name: string; List: TStrings);
var
  DriverName: string;
  OemName: string;
  CfgModeSave: TConfigMode;
  { za BTR }
  DDFPath : string;
begin
  LockSession;
  try
    CfgModeSave := ConfigMode;
    try
      CheckConfigMode(ConfigMode);
      DriverName := GetAliasDriverName(Name);
      OemName := StrToOem(Name);
      if OemName = 'BTRIEVE' then
        begin
          DDFPath := List.Values['DDFPATH'];
          if DDFPath<>'' then
            BtrALiasList.SetBtrieveAliasPath(Name,DDFPath);
        end
      else
        begin
          ModifyConfigParams('\DATABASES\%s\DB INFO', OemName, List);
          if CompareText(DriverName, szCFGDBSTANDARD) <> 0 then
            ModifyConfigParams('\DATABASES\%s\DB OPEN', OemName, List);
        end
    finally
      ConfigMode := CfgModeSave;
    end;
  finally
    UnLockSession;
  end;
end;

procedure TFDManager.ModifyDriver(Name: string; List: TStrings);
var
  CfgModeSave: TConfigMode;
  OemName: string;
begin
  LockSession;
  try
    CfgModeSave := ConfigMode;
    try
      CheckConfigMode(ConfigMode);
      OemName := StrToOem(Name);
      ModifyConfigParams('\DRIVERS\%s\INIT', OemName, List);
      if (StrIComp(PChar(Name), szPARADOX) = 0) or
         (StrIComp(PChar(Name), szDBASE) = 0) then
        ModifyConfigParams('\DRIVERS\%s\TABLE CREATE', OemName, List) else
        ModifyConfigParams('\DRIVERS\%s\DB OPEN', OemName, List);
    finally
      ConfigMode := CfgModeSave;
    end;
  finally
    UnLockSession;
  end;
end;

procedure TFDManager.ModifyConfigParams(const Path, Node: string; List: TStrings);
var
  I, J, C: Integer;
  Params: TStrings;
begin
  Params := TStringList.Create;
  try
    GetConfigParams(Path, Node, Params);
    C := 0;
    for I := 0 to Params.Count - 1 do
    begin
      J := List.IndexOfName(Params.Names[I]);
      if J >= 0 then
      begin
        Params[I] := List[J];
        Inc(C);
      end;
    end;
    if C > 0 then SetConfigParams(Path, Node, Params);
  finally
    Params.Free;
  end;
end;

procedure TFDManager.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if AutoSessionName and (Operation = opInsert) then
    if AComponent is TFDRDBMSDataSet then
;
end;

procedure TFDManager.Open;
begin
  SetActive(True);
end;

function TFDManager.DoOpenDatabase(const ConnectionName: string; AOwner: TComponent): TFDConnection;
var
  TempDatabase: TFDConnection;
begin
  MakeCurrent;
  TempDatabase := nil;
  try
    Result := DoFindDatabase(ConnectionName, AOwner);
    if Result = nil then
    begin
      TempDatabase := TFDConnection.Create(Self);
      TempDatabase.ConnectionName := ConnectionName;
      TempDatabase.KeepConnection := FKeepConnections;
      TempDatabase.Temporary := True;
      Result := TempDatabase;
    end;
    Result.Open;
    Inc(Result.FRefCount);
  except
    TempDatabase.Free;
    raise;
  end;
end;

function TFDManager.OpenConnection(const ConnectionName: string): TFDConnection;
begin
  Result := DoOpenDatabase(ConnectionName, nil);
end;

function TFDManager.SessionNameStored: Boolean;
begin
  Result := not FAutoSessionName;
end;

procedure TFDManager.LoadSMClient(DesignTime: Boolean);
var
  FM: THandle;
  ClientName: string;
  FOldCBFunc: pfDBICallBack;
begin
  try
    if Assigned(FSMClient) or (DbiGetCallBack(nil, cbTrace, nil, nil, nil,
      FOldCBFunc) = DBIERR_NONE) or FSMLoadFailed then Exit;
    if not DesignTime then
    begin
      FM := OpenFileMapping(FILE_MAP_READ, False, 'SMBuffer'); { Do not localize }
      if FM = 0 then Exit;
      CloseHandle(FM);
    end;
    if FDefault then
      CoCreateInstance(Class_SMClient, nil, CLSCTX_INPROC_SERVER, ISMClient,
      FSMClient) else FSMClient := DefaultSession.FSMClient;
    if Assigned(FSMClient) then
    begin
      ClientName := Application.Title;
      if ClientName = '' then  ClientName := SUntitled;
      if not FDefault then
;
      if FSMClient.RegisterClient(Integer(FHandle), PChar(ClientName), Self,
         @TFDManager.SMClientSignal) then
      begin
        GetMem(FSMBuffer, smTraceBufSize);
        FCallbacks.Add(TBDECallback.Create(Self, nil, cbTRACE,
          FSMBuffer, smTraceBufSize, SqlTraceCallBack, False));
      end else
        FSMClient := nil;
      FSMLoadFailed := FSMClient = nil;;
    end;
  except
    FSMLoadFailed := True;
  end;
end;

procedure TFDManager.RegisterCallbacks(Value: Boolean);
var
  I: Integer;
begin
  if Value then
  begin
    if FSQLHourGlass then
      FCallbacks.Add(TBDECallback.Create(Self, nil, cbSERVERCALL,
        @FCBSCType, SizeOf(CBSCType), ServerCallBack, False));

    FCallbacks.Add(TBDECallback.Create(Self, nil, cbDBLOGIN,
      @FCBDBLogin, SizeOf(TCBDBLogin), DBLoginCallBack, False));
  end else
  begin
    for I := FCallbacks.Count - 1 downto 0 do
      TBDECallback(FCallbacks[I]).Free;
    FCallbacks.Clear;
    if Assigned(FSMClient) then
    try
      FreeMem(FSMBuffer, smTraceBufSize);
      FSMClient := nil;
    except
    end;
  end;
end;

procedure TFDManager.RemoveDatabase(Value: TFDConnection);
begin
  FDatabases.Remove(Value);
  DBNotification(dbRemove, Value);
end;

procedure TFDManager.RemoveAllPasswords;
begin
  LockSession;
  try
    DbiDropPassword(nil);
  finally
    UnlockSession;
  end;
end;

procedure TFDManager.RemovePassword(const Password: string);
var
  Buffer: array[0..255] of Char;
begin
  LockSession;
  try
    if Password <> '' then
      DbiDropPassword(AnsiToNative(Locale, Password, Buffer,
        SizeOf(Buffer) - 1));
  finally
    UnlockSession;
  end;
end;

procedure TFDManager.SaveConfigFile;
var
  CfgModeSave: TConfigMode;
begin
  CfgModeSave := ConfigMode;
  try
    ConfigMode := cmPersistent;
    Check(DbiCfgSave(nil, nil, Bool(-1)));
  finally
    ConfigMode := CfgModeSave;
  end;
end;

function TFDManager.ServerCallBack(CBInfo: Pointer): CBRType;
const
  MinWait = 500;
begin
  Result := cbrUSEDEF;
  if (FCBSCType = cbscSQL) and (GetCurrentThreadID = MainThreadID) then
  begin
    if StartTime = 0 then
    begin
      TimerID := SetTimer(0, 0, 1000, @TimerCallBack);
      StartTime := GetTickCount;
    end
    else if (TimerID <> 0) and (GetTickCount - StartTime > MinWait) then
      Screen.Cursor := crSQLWait;
  end;
end;

procedure TFDManager.SetActive(Value: Boolean);
begin
  if csReading in ComponentState then
    FStreamedActive := Value
  else
    if Active <> Value then
      StartSession(Value);
end;

procedure TFDManager.SetAutoSessionName(Value: Boolean);
begin
  if Value <> FAutoSessionName then
  begin
    if Value then
    begin
      CheckInActive;
      ValidateAutoSession(Owner, True);
      FSessionNumber := -1;
      EnterCriticalSection(FCSect);
      try
        with Sessions do
        begin
          FSessionNumber := FSessionNumbers.OpenBit;
          FSessionNumbers[FSessionNumber] := True;
        end;
      finally
        LeaveCriticalSection(FCSect);
      end;
      UpdateAutoSessionName;
    end
    else
    begin
      if FSessionNumber > -1 then
      begin
        EnterCriticalSection(FCSect);
        try
          Sessions.FSessionNumbers[FSessionNumber] := False;
        finally
          LeaveCriticalSection(FCSect);
        end;
      end;
    end;
    FAutoSessionName := Value;
  end;
end;

function TFDManager.GetConfigMode: TConfigMode;
begin
  LockSession;
  try
    Result := TConfigMode(Byte(GetIntProp(FHandle, sesCFGMODE2)));
  finally
    UnlockSession;
  end;
end;

procedure TFDManager.SetConfigMode(Value: TConfigMode);
begin
  LockSession;
  try
    Check(DbiSetProp(hDBIObj(FHandle), sesCFGMODE2, Longint(Byte(Value))));
  finally
    UnlockSession;
  end;
end;

procedure TFDManager.SetConfigParams(const Path, Node: string; List: TStrings);
var
  ParamList: TParamList;
begin
  ParamList := TParamList.Create(List);
  try
    with ParamList do
      Check(DbiCfgModifyRecord(nil, PChar(Format(Path, [Node])), FieldCount,
        PFLDDesc(FieldDescs), Buffer));
  finally
    ParamList.Free;
  end;
end;

procedure TFDManager.SetName(const NewName: TComponentName);
begin
  inherited SetName(NewName);
  if FAutoSessionName then UpdateAutoSessionName;
end;

procedure TFDManager.SetNetFileDir(const Value: string);
var
  Buffer: array[0..255] of Char;
begin
  if Active then
  begin
    LockSession;
    try
      Check(DbiSetProp(HDBIOBJ(Handle), sesNETFILE, Longint(AnsiToNative(nil,
        Value, Buffer, SizeOf(Buffer) - 1))));
    finally
      UnLockSession;
    end;
  end;
  FNetFileDir := Value;
end;

procedure TFDManager.SetPrivateDir(const Value: string);
var
  Buffer: array[0..255] of Char;
begin
  if Active then
  begin
    LockSession;
    try
      Check(DbiSetPrivateDir(AnsiToNative(nil, Value, Buffer,
        SizeOf(Buffer) - 1)));
    finally
      UnlockSession;
    end;
  end;
  FPrivateDir := Value;
end;

procedure TFDManager.SetSessionName(const Value: string);
var
  Ses: TFDManager;
begin
  if FAutoSessionName and not FUpdatingAutoSessionName then DatabaseError(SAutoSessionActive);
  CheckInActive;
  if Value <> '' then
  begin
    Ses := Sessions.FindSession(Value);
    if not ((Ses = nil) or (Ses = Self)) then
      DatabaseErrorFmt(SDuplicateSessionName, [Value]);
  end;
  FSessionName := Value
end;

procedure TFDManager.SetSessionNames;
var
  I: Integer;
  Component: TComponent;
begin
  if Owner <> nil then
    for I := 0 to Owner.ComponentCount - 1 do
    begin
      Component := Owner.Components[I];
      if (Component is TFDRDBMSDataSet) and
;
end;

procedure TFDManager.SetTraceFlags(Value: TTraceFlags);
var
  I: Integer;
begin
  FTraceFlags := Value;
  for I := FDatabases.Count - 1 downto 0 do
    with TFDConnection(FDatabases[I]) do
      TraceFlags := FTraceFlags;
end;

procedure TFDManager.SMClientSignal(Sender: TObject; Data: Integer);
begin
  SetTraceFlags(TTraceFlags(Word(Data)));
end;

function TFDManager.SqlTraceCallBack(CBInfo: Pointer): CBRType;
var
  Data: Pointer;
begin
  try
    Data := @PTraceDesc(CBInfo).pszTrace;
    FSMClient.AddStatement(Data, StrLen(Data));
  except
    SetTraceFlags([]);
  end;
  Result := cbrUSEDEF;
end;

procedure TFDManager.StartSession(Value: Boolean);
var
  I: Integer;
begin
  EnterCriticalSection(FCSect);
  try
    if Value then
    begin
      if Assigned(FOnStartup) then FOnStartup(Self);
      if FSessionName = '' then DatabaseError(SSessionNameMissing);
      if (DefaultSession <> Self) then DefaultSession.Active := True;
      if FDefault then
        InitializeBDE
      else
        Check(DbiStartSession(nil, FHandle, nil));
      try
        RegisterCallbacks(True);
        if FNetFileDir <> '' then SetNetFileDir(FNetFileDir);
        if FPrivateDir <> '' then SetPrivateDir(FPrivateDir);
        ConfigMode := cmAll;
        CallBDEInitProcs;
      except
        StartSession(False);
        raise;
      end;
    end else
    begin
      DbiSetCurrSession(FHandle);
      for I := FDatabases.Count - 1 downto 0 do
        with TFDConnection(FDatabases[I]) do
          if Temporary then Free else Close;
      RegisterCallbacks(False);
      if FDefault then
      begin
        if not FDLLDetach then
        begin
          if IsLibrary then
          begin
            DbiRegisterCallback(nil, cbDETACHNOTIFY, 0, 0, @DLLDetachCallBack, nil);
            DbiDLLExit;
          end;
          DbiExit;
        end;
      end
      else
      begin
        Check(DbiCloseSession(FHandle));
        DbiSetCurrSession(DefaultSession.FHandle);
      end;
      FHandle := nil;
    end;
  finally
    LeaveCriticalSection(FCSect);
  end;
end;

procedure TFDManager.UpdateAutoSessionName;
begin
  FUpdatingAutoSessionName := True;
  try
;
  finally
    FUpdatingAutoSessionName := False;
  end;
  SetSessionNames;
end;

procedure TFDManager.ValidateAutoSession(AOwner: TComponent; AllSessions: Boolean);
var
  I: Integer;
  Component: TComponent;
begin
  if AOwner <> nil then
    for I := 0 to AOwner.ComponentCount - 1 do
    begin
      Component := AOwner.Components[I];
      if (Component <> Self) and (Component is TFDManager) then
        if AllSessions then DatabaseError(SAutoSessionExclusive)
        else if TFDManager(Component).AutoSessionName then
          DatabaseErrorFmt(SAutoSessionExists, [Component.Name]);
    end;
end;

{ TParamList }

constructor TParamList.Create(Params: TStrings);
var
  I, P, FieldNo: Integer;
  BufPtr: PChar;
  S: string;
begin
  for I := 0 to Params.Count - 1 do
  begin
    S := Params[I];
    P := Pos('=', S);
    if P <> 0 then
    begin
      Inc(FFieldCount);
      Inc(FBufSize, Length(S) - P + 1);
    end;
  end;
  if FFieldCount > 0 then
  begin
    FFieldDescs := AllocMem(FFieldCount * SizeOf(FLDDesc));
    FBuffer := AllocMem(FBufSize);
    FieldNo := 0;
    BufPtr := FBuffer;
    for I := 0 to Params.Count - 1 do
    begin
      S := Params[I];
      P := Pos('=', S);
      if P <> 0 then
        with FFieldDescs^[FieldNo] do
        begin
          Inc(FieldNo);
          iFldNum := FieldNo;
          StrPLCopy(szName, Copy(S, 1, P - 1), SizeOf(szName) - 1);
          iFldType := fldZSTRING;
          iOffset := BufPtr - FBuffer;
          iLen := Length(S) - P + 1;
          StrCopy(BufPtr, PChar(Copy(S, P + 1, 255)));
          CharToOem(BufPtr, BufPtr);
          Inc(BufPtr, iLen);
        end;
    end;
  end;
end;

destructor TParamList.Destroy;
begin
  DisposeMem(FFieldDescs, FFieldCount * SizeOf(FLDDesc));
  DisposeMem(FBuffer, FBufSize);
end;

{ TFDConnection }

constructor TFDConnection.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  if FSession = nil then
    if AOwner is TFDManager then
      FSession := TFDManager(AOwner) else
      FSession := DefaultSession;
;
  FSession.AddDatabase(Self);
  FDataSets := TList.Create;
  FParams := TStringList.Create;
  TStringList(FParams).OnChanging := ParamsChanging;
  FLoginPrompt := True;
  FKeepConnection := True;
  FLocale := FSession.Locale;
  FTransIsolation := xiReadCommitted;
end;

destructor TFDConnection.Destroy;
begin
  Destroying;
  Close;
  FParams.Free;
  FDataSets.Free;
  if FSession <> nil then
    FSession.RemoveDatabase(Self);
  inherited Destroy;
end;

procedure TFDConnection.ApplyUpdates(const DataSets: array of TFDRDBMSDataSet);
var
  I: Integer;
  DS: TFDRDBMSDataSet;
begin
  StartTransaction;
  try
    for I := 0 to High(DataSets) do
    begin
      DS := DataSets[I];
      if DS.Database <> Self then
        DatabaseError(Format(SUpdateWrongDB, [DS.Name, Name]));
      DataSets[I].ApplyUpdates;
    end;
    Commit;
  except
    Rollback;
    raise;
  end;
  for I := 0 to High(DataSets) do
    DataSets[I].CommitUpdates;
end;

procedure TFDConnection.CheckActive;
begin
  if FHandle = nil then DatabaseError(SDatabaseClosed);
end;

procedure TFDConnection.CheckInactive;
begin
  if FHandle <> nil then DatabaseError(SDatabaseOpen);
end;

procedure TFDConnection.CheckDatabaseName;
begin
  if (FDatabaseName = '') and not Temporary then
    DatabaseError(SDatabaseNameMissing);
end;

procedure TFDConnection.CheckSessionName(Required: Boolean);
var
  NewSession: TFDManager;
begin
  if Required then
    NewSession := Sessions.List[FSessionName]
  else
    NewSession := Sessions.FindSession(FSessionName);
  if (NewSession <> nil) and (NewSession <> FSession) then
  begin
    if (FSession <> nil) then FSession.RemoveDatabase(Self);
    FSession := NewSession;
    FSession.AddDatabase(Self);
    try
      ValidateName(FDatabaseName);
    except
      FDatabaseName := '';
      raise;
    end;
  end;
  if Required then FSession.Active := True;
end;

procedure TFDConnection.Close;
begin
  if FHandle <> nil then
  begin
    FDManager.DBNotification(dbClose, Self);
    CloseDataSets;
    if FLocaleLoaded then OsLdUnloadObj(FLocale);
    FLocaleLoaded := False;
    FLocale := DefaultSession.Locale;
    if not FAcquiredHandle then
      FSession.CloseDatabaseHandle(Self) else
      FAcquiredHandle := False;
    FSQLBased := False;
    FHandle := nil;
    FRefCount := 0;
    if FSessionAlias then
    begin
      FSession.InternalDeleteAlias(FDatabaseName, cmSession, True);
      FSessionAlias := False;
    end;
  end;
end;

procedure TFDConnection.CloseDataSets;
begin
  while FDataSets.Count <> 0 do TFDRDBMSDataSet(FDataSets.Last).Disconnect;
end;

procedure TFDConnection.Commit;
begin
  CheckActive;
  EndTransaction(xendCOMMIT);
end;

procedure TFDConnection.EndTransaction(TransEnd: EXEnd);
begin
  if TObject(FHandle) is TBtrDDF then
    begin
      case TransEnd of
        xendCOMMIT: BtrCheck(TBtrDDF(FHandle).EndTransaction);
        xendABORT : BtrCheck(TBtrDDF(FHandle).AbortTransaction);
      end;
    end
  else
    Check(DbiEndTran(FHandle, nil, TransEnd));
end;

function TFDConnection.GetAliasName: string;
begin
  if FAliased then Result := FDatabaseType else Result := '';
end;

function TFDConnection.GetConnected: Boolean;
begin
  Result := FHandle <> nil;
end;

function TFDConnection.GetDataSet(Index: Integer): TFDRDBMSDataSet;
begin
  Result := FDataSets[Index];
end;

function TFDConnection.GetDataSetCount: Integer;
begin
  Result := FDataSets.Count;
end;

function TFDConnection.GetDirectory: string;
var
  SDirectory: DBIPATH;
begin
  if Handle <> nil then
  begin
    if TObject(Handle) is TBtrDDF then
      begin
        Result := TBtrDDF(Handle).DDFPath;
        OemToChar(PChar(Result), PChar(Result));
      end
    else
      begin
        Check(DbiGetDirectory(Handle, False, SDirectory));
        SetLength(Result, StrLen(SDirectory));
        OemToChar(SDirectory, PChar(Result));
      end
  end else
    Result := '';
end;

function TFDConnection.GetDriverName: string;
begin
  if FAliased then Result := '' else Result := FDatabaseType;
end;

procedure TFDConnection.SetDatabaseFlags;
var
  Length: Word;
  Buffer: array[0..63] of Char;
  SupportsPseudoIndexes: Bool;
begin
  if TObject(FHandle) is TBtrDDF then
    begin
      FSQLBased := False;
      FPseudoIndexes := False;
    end
  else
    begin
      Check(DbiGetProp(HDBIOBJ(FHandle), dbDATABASETYPE, @Buffer,
        SizeOf(Buffer), Length));
      FSQLBased := StrIComp(Buffer, szCFGDBSTANDARD) <> 0;
      FPseudoIndexes := (DbiGetProp(HDBIOBJ(FHandle), drvPSEUDOINDEX,
        @SupportsPseudoIndexes, SizeOf(SupportsPseudoIndexes),
        Length) = DBIERR_NONE) and SupportsPseudoIndexes;
    end;
end;

function TFDConnection.GetTraceFlags: TTraceFlags;
begin
  if Connected and IsSQLBased then
    Result := TTraceFlags(Word(GetIntProp(FHandle, dbTraceMode)))
  else
    Result := [];
end;

function TFDConnection.GetInTransaction: Boolean;
var
  X: XInfo;
  { za Btrieve }
  Status : Integer;
begin
  Result := (Handle <> nil);
  if Result then
    if TObject(Handle) is TBtrDDF then
    begin
      Status := TBtrDDF(Handle).BeginTransaction(blNoLock);
      if Status=37 then { smo ze v transakciji }
        Result := True
      else
        begin
          Result := False;
          if Status=0 then
            TBtrDDF(Handle).AbortTransaction;
        end;
    end
  else
    Result := (DbiGetTranInfo(Handle, nil, @X) = DBIERR_NONE) and
              (X.exState = xsActive);
end;

procedure TFDConnection.Loaded;
begin
  inherited Loaded;
  try
    if FStreamedConnected then Open
    else CheckSessionName(False);
  except
    if csDesigning in ComponentState then
      Application.HandleException(Self)
    else
      raise;
  end;
end;

procedure TFDConnection.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) and (AComponent = FSession) and
    (FSession <> DefaultSession) then
    FSession := nil;
end;

procedure TFDConnection.LoadLocale;
var
  LName: DBIName;
  DBLocale: TLocale;
begin
  if TObject(Handle) is TBtrDDF then
    begin
      FLocale := nil;
      FLocaleLoaded := False;
    end
  else if IsSQLBased and (DbiGetLdNameFromDB(FHandle, nil, LName) = 0) and
    (OsLdLoadBySymbName(LName, DBLocale) = 0) then
  begin
    FLocale := DBLocale;
    FLocaleLoaded := True;
  end;
end;

procedure TFDConnection.Login(LoginParams: TStrings);
var
  UserName, Password: string;
begin
  if Assigned(FOnLogin) then FOnLogin(Self, LoginParams) else
  begin
    UserName := LoginParams.Values[szUSERNAME];
    if not LoginDialogEx(ConnectionName, UserName, Password, False) then
      DatabaseErrorFmt(SLoginError, [ConnectionName]);
    LoginParams.Values[szUSERNAME] := UserName;
    LoginParams.Values[szPASSWORD] := Password;
  end;
end;

procedure TFDConnection.CheckDatabaseAlias(var Password: string);
var
  Desc: DBDesc;
  Aliased: Boolean;
  DBName: string;
  DriverType: string;
  AliasParams: TStringList;
  LoginParams: TStringList;

  function NeedsDBAlias: Boolean;
  var
    I: Integer;
    PName: String;
  begin
    Result := not Aliased or ((FDatabaseType <> '') and
      (FDatabaseName <> FDatabaseType));
    for I := 0 to FParams.Count - 1 do
    begin
      if AliasParams.IndexOf(FParams[I]) > -1 then continue;
      PName := FParams.Names[I];
      if (CompareText(PName, szPASSWORD) = 0) then continue;
      if AliasParams.IndexOfName(PName) > -1 then
      begin
        Result := True;
        AliasParams.Values[PName] := FParams.Values[PName];
      end;
    end;
  end;

begin
  Password := '';
  FSessionAlias := False;

  if FAliased then
    if BtrAliasList.IsBtrieveAlias(FDatabaseType) then
      Exit; { ni BDE ALIAS }
  if not FAliased then
    if BtrAliasList.IsBtrieveAlias(FDatabaseName) or IsBtrieveDDF(FDatabaseName) then
      Exit;{ ni BDE ALIAS }

  AliasParams := TStringList.Create;
  try
    begin
      if FDatabaseType <> '' then
      begin
        DBName := FDatabaseType;
        Aliased := FAliased;
      end else
      begin
        DBName := FDatabaseName;
        Aliased := True;
      end;
      if Aliased then
      begin
        if DbiGetDatabaseDesc(PChar(StrToOem(DBName)), @Desc) <> 0 then Exit;
        if Desc.szDBType[sizeOf(Desc.szDBType) - 1] <> #0 then
          Desc.szDBType[sizeOf(Desc.szDBType) - 1] := #0;
        OemToChar(Desc.szDbType, Desc.szDbType);
        DriverType := Desc.szDbType;
        FSession.GetConnectionDefParams(DBName, AliasParams);
      end else
      begin
        FSession.GetDriverParams(DBName, AliasParams);
        DriverType := FDatabaseType;
      end;
      if AliasParams.IndexOfName(szUSERNAME) <> -1 then
      begin
        if LoginPrompt then
        begin
          LoginParams := TStringList.Create;
          try
            if FParams.Values[szUSERNAME] = '' then
              FParams.Values[szUSERNAME] := AliasParams.Values[szUSERNAME];
            LoginParams.Values[szUSERNAME] := FParams.Values[szUSERNAME];
            Login(LoginParams);
            Password := LoginParams.Values[szPASSWORD];
            FParams.Values[szUSERNAME] := LoginParams.Values[szUSERNAME];
          finally
            LoginParams.Free;
          end;
        end else
          Password := FParams.Values[szPASSWORD];
      end;
    end;
    if NeedsDBAlias then
    begin
      FSession.InternalAddAlias(FDatabaseName, DriverType, AliasParams,
        cmSession, False);
      FSessionAlias := True;
    end;
  finally
    AliasParams.Free;
  end;
end;

function TFDConnection.OpenFromExistingDB: Boolean;
begin
  Handle := FSession.FindDatabaseHandle(ConnectionName);
  FAcquiredHandle := False;
  Result := (Handle <> nil);
end;

procedure TFDConnection.Open;
var
  DBName: string;
  DBPassword: string;
  CfgModeSave: TConfigMode;
begin
  if FHandle = nil then
  begin
    CheckDatabaseName;
    CheckSessionName(True);
    if not (HandleShared and OpenFromExistingDB) then
    begin
      FSession.LockSession;
      try
        CfgModeSave := FSession.ConfigMode;
        try
          CheckDatabaseAlias(DBPassword);
          try
            DBName := FDatabaseName;
            if (FAliased and BtrAliasList.GetBtrieveAliasPath(FDatabaseType,DBName)) or
               (not FAliased and
                 IsBtrieveDDF(DBName) or BtrAliasList.GetBtrieveAliasPath(DBName,DBName)) then
              begin
                FHandle := HDBIDB(TBtrDDF.Create(Self));
                TBtrDDF(FHandle).Path := DBName;
                TBtrDDF(FHandle).Open;
              end
            else
              begin
                if (FDatabaseType = '') and IsDirectory(FDatabaseName) then
                  DBName := '' else
                  DBName := StrToOem(FDatabaseName);
                Check(DbiOpenDatabase(Pointer(DBName), nil, dbiREADWRITE, dbiOPENSHARED,
                  Pointer(StrToOem(DBPassword)), 0, nil, nil, FHandle));
                if DBName = '' then SetDirectory(FDatabaseName);
                DbiSetProp(HDBIOBJ(FHandle), dbUSESCHEMAFILE, Longint(True));
                DbiSetProp(HDBIOBJ(FHandle), dbPARAMFMTQMARK, Longint(True));
              end;
            SetDatabaseFlags;
            LoadLocale;
            if IsSQLBased then FSession.LoadSMClient(csDesigning in ComponentState);
            TraceFlags := FSession.FTraceFlags;
            FDManager.DBNotification(dbOpen, Self);
          except
            if FSessionAlias then
              FSession.InternalDeleteAlias(FDatabaseName, cmSession, False);
            raise;
          end;
        finally
          FSession.ConfigMode := CfgModeSave;
        end;
      finally
        FSession.UnlockSession;
      end;
    end;
  end;
end;

procedure TFDConnection.ParamsChanging(Sender: TObject);
begin
  CheckInactive;
end;

procedure TFDConnection.Rollback;
begin
  CheckActive;
  EndTransaction(xendABORT);
end;

procedure TFDConnection.SetAliasName(const Value: string);
begin
  SetDatabaseType(Value, True);
end;

procedure TFDConnection.SetConnected(Value: Boolean);
begin
  if csReading in ComponentState then
    FStreamedConnected := Value
  else
    if Value then Open else Close;
end;

procedure TFDConnection.SetDatabaseName(const Value: string);
begin
  if csReading in ComponentState then
    FDatabaseName := Value else
  if FDatabaseName <> Value then
  begin
    CheckInactive;
    ValidateName(Value);
    FDatabaseName := Value;
  end;
end;

procedure TFDConnection.SetDatabaseType(const Value: string;
  Aliased: Boolean);
begin
  CheckInactive;
  FDatabaseType := Value;
  FAliased := Aliased;
end;

procedure TFDConnection.SetDirectory(const Value: string);
begin
  if TObject(Handle) is TBtrDDF then
    TBtrDDF(Handle).DDFPath := Value
  else if Handle <> nil then
    Check(DbiSetDirectory(Handle, Pointer(StrToOem(Value))));
end;

procedure TFDConnection.SetDriverName(const Value: string);
begin
  SetDatabaseType(Value, False);
end;

procedure TFDConnection.SetHandle(Value: HDBIDB);
var
  DBSession: HDBISes;
begin
  if Connected then Close;
  if Value <> nil then
  begin
    if TObject(Handle) is TBtrDDF then
      {}
    else
      Check(DbiGetObjFromObj(HDBIObj(Value), objSESSION, HDBIObj(DBSession)));
    CheckDatabaseName;
    CheckSessionName(True);
    if FSession.Handle <> DBSession then DatabaseError(SDatabaseHandleSet);
    FHandle := Value;
    SetDatabaseFlags;
    LoadLocale;
    FDManager.DBNotification(dbOpen, Self);
    FAcquiredHandle := True;
  end;
end;

procedure TFDConnection.SetKeepConnection(Value: Boolean);
begin
  if FKeepConnection <> Value then
  begin
    FKeepConnection := Value;
    if not Value and (FRefCount = 0) then Close;
  end;
end;

procedure TFDConnection.SetParams(Value: TStrings);
begin
  CheckInactive;
  FParams.Assign(Value);
end;

procedure TFDConnection.SetSessionName(const Value: string);
begin
  if csReading in ComponentState then
    FSessionName := Value
  else
  begin
    CheckInactive;
    if FSessionName <> Value then
    begin
      FSessionName := Value;
      CheckSessionName(False);
    end;
  end;
end;

procedure TFDConnection.SetTraceFlags(Value: TTraceFlags);
begin
  if Connected and IsSQLBased then
    DbiSetProp(hDBIObj(FHandle), dbTraceMode, Integer(Word(Value)));
end;

procedure TFDConnection.StartTransaction;
var
  TransHandle:  HDBIXAct;
begin
  CheckActive;
  if TObject(Handle) is TBtrDDF then
    begin
      { razlicne moznosti transakcij ?! }
      if FTransIsolation = xiRepeatableRead THEN  { nekonkurencna transakcija }
        BtrCheck(TBtrDDF(Handle).BeginTransaction(blNoLock))
      else { konkurencna transakcija }
        BtrCheck(TBtrDDF(Handle).BeginTransaction(blNoLock+bbCCurrTBias));
    end
  else
    begin
      if not IsSQLBased and (TxOptions.Isolation <> xiDirtyRead) then
        DatabaseError(SLocalTransDirty);
      Check(DbiBeginTran(FHandle, EXILType(FTransIsolation), TransHandle));
    end;
end;

procedure TFDConnection.ValidateName(const Name: string);
var
  Database: TFDConnection;
begin
  if (Name <> '') and (FSession <> nil) then
  begin
    Database := FSession.FindConnection(Name);
    if (Database <> nil) and (Database <> Self) and
      not (Database.HandleShared and HandleShared) then
    begin
      if not Database.Temporary or (Database.FRefCount <> 0) then
        DatabaseErrorFmt(SDuplicateDatabaseName, [Name]);
      Database.Free;
    end;
  end;
end;

procedure TFDConnection.FlushSchemaCache(const TableName: string);
begin
  if Connected and IsSQLBased then
    Check(DbiSchemaCacheFlush(FHandle, PChar(TableName)));
end;

{ TFDRDBMSDataSet }

constructor TFDRDBMSDataSet.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  SetLocale(DefaultSession.Locale);
  FCacheBlobs := True;
end;

destructor TFDRDBMSDataSet.Destroy;
begin
  inherited Destroy;
  FAsyncCallback.Free;
  SetUpdateObject(nil);
end;

procedure TFDRDBMSDataSet.OpenCursor(InfoQuery: Boolean);
var
  CursorLocale: TLocale;
begin
  if not InfoQuery and (FAsyncCallback = nil) then
    FAsyncCallback := TBDECallback.Create(Self, nil, cbYIELDCLIENT,
      @FCBYieldStep, SizeOf(CBYieldStep), YieldCallBack, False);
  FHandle := CreateHandle;
  if FHandle = nil then
  begin
    FreeTimer;
    raise ENoResultSet.Create(SHandleError);
  end;
  if not (TObject(FHandle) is TBtrCursor) then
    if DbiGetLdObj(FHandle, CursorLocale) = 0 then SetLocale(CursorLocale);
  inherited OpenCursor(InfoQuery);
end;

procedure TFDRDBMSDataSet.CloseCursor;
begin
  inherited CloseCursor;
  SetLocale(DefaultSession.Locale);
  FAsyncCallback.Free;
  FAsyncCallback := nil;
  if FHandle <> nil then
  begin
    DestroyHandle;
    FHandle := nil;
  end;
end;

function TFDRDBMSDataSet.CreateHandle: HDBICur;
begin
  Result := nil;
end;

procedure TFDRDBMSDataSet.DestroyHandle;
begin
  if TObject(FHandle) is TBtrCursor then
    begin
//      TBtrCursor(FHandle).Free;
    end
  else
    begin
      DbiRelRecordLock(FHandle, False);
      DbiCloseCursor(FHandle);
    end;
end;

procedure TFDRDBMSDataSet.InternalInitFieldDefs;
var
  I: Integer;
  FieldDescs: PFieldDescList;
  ValCheckDesc: VCHKDesc;
  RequiredFields: set of 0..255;
  CursorProps: CurProps;
  { za Btrieve }
  FieldD : FLDDesc;
begin
  if TObject(FHandle) is TBtrCursor then
    begin
      { Potrebujemo opise polj }
      RequiredFields := [];  { Required polja zaenkrat niso podprta !!! }
      try
        FieldDefs.Clear;
        with TBtrCursor(FHandle) do
          for I := 0 to FileDesc.NoOfFields-1 do
            begin
              BtrFDesc2DelphFDesc(FileDesc.FieldDesc[I],I+1,FieldD);
              { indeksi tecejo od 0..n-1, stevilke od 1..n ! }
              AddFieldDesc(FieldD, I in RequiredFields, I+1 );
            end;
      finally
        { nic }
      end;
    end
  else
    begin
      DbiGetCursorProps(FHandle, CursorProps);
      RequiredFields := [];
      for I := 1 to CursorProps.iValChecks do
      begin
        DbiGetVChkDesc(FHandle, I, @ValCheckDesc);
        if ValCheckDesc.bRequired and not ValCheckDesc.bHasDefVal then
          Include(RequiredFields, ValCheckDesc.iFldNum - 1);
      end;
      FieldDescs := AllocMem(CursorProps.iFields * SizeOf(FLDDesc));
      try
        DbiGetFieldDescs(FHandle, PFLDDesc(FieldDescs));
        FieldDefs.Clear;
        for I := 0 to CursorProps.iFields - 1 do
          AddFieldDesc(FieldDescs^[I], I in RequiredFields, I + 1);
      finally
        FreeMem(FieldDescs, CursorProps.iFields * SizeOf(FLDDesc));
      end;
    end;
end;

procedure TFDRDBMSDataSet.InternalOpen;
var
  CursorProps: CurProps;
begin
  if TObject(FHandle) is TBtrCursor then
    begin
      FCachedUpdates := False; { !!! }
      FConstraintLayer := HasConstraints;
      with TBtrCursor(FHandle) do
        begin
          FRecordSize := FileDesc.RecLen;
          BookmarkSize := FileDesc.BookmarkSize;
          FCanModify := FileDesc.CanModify;
          FRecNoStatus := rnNotSupported;
        end;
    end
  else
    begin
      if CachedUpdates then Check(DbiBeginDelayedUpdates(FHandle));
      FConstraintLayer := HasConstraints;
      if FConstraintLayer then
        Check(DbiBeginConstraintLayer(nil, FHandle, @TFDRDBMSDataSet.ConstraintCallBack,
          Integer(Pointer(Self))));
      DbiGetCursorProps(FHandle, CursorProps);
      FRecordSize := CursorProps.iRecBufSize;
      BookmarkSize := CursorProps.iBookmarkSize;
      FCanModify := (CursorProps.eOpenMode = dbiReadWrite)
        and not CursorProps.bTempTable;
      FRecNoStatus := TRecNoStatus(CursorProps.ISeqNums);
    end;
  InternalInitFieldDefs;
  GetIndexInfo;
  if DefaultFields then CreateFields;
  BindFields(True);
  InitBufferPointers(False);
  if CachedUpdates then
  begin
    AllocCachedUpdateBuffers(True);
    SetupCallBack(UpdateCallBackRequired);
  end;
  AllocKeyBuffers;
  if TObject(FHandle) is TBtrCursor then
    TBtrCursor(FHandle).SetToBegin
  else
    DbiSetToBegin(FHandle);
  PrepareCursor;
  if Filter <> '' then
    FExprFilter := CreateExprFilter(Filter, FilterOptions, 0);
  if Assigned(OnFilterRecord) then
    FFuncFilter := CreateFuncFilter(@TFDRDBMSDataSet.RecordFilter, 1);
  if Filtered then ActivateFilters;
end;

procedure TFDRDBMSDataSet.InternalClose;
begin
  FFuncFilter := nil;
  FExprFilter := nil;
  FreeKeyBuffers;
  if CachedUpdates then
  begin
    SetupCallBack(False);
    AllocCachedUpdateBuffers(False);
    if FConstraintLayer then DbiEndConstraintLayer(FHandle);
    if FHandle <> nil then
      DbiEndDelayedUpdates(FHandle);
  end;
  BindFields(False);
  if DefaultFields then DestroyFields;
  FIndexFieldCount := 0;
  FKeySize := 0;
  FExpIndex := False;
  FCaseInsIndex := False;
  FCanModify := False;
end;

procedure TFDRDBMSDataSet.PrepareCursor;
begin
end;

function TFDRDBMSDataSet.IsCursorOpen: Boolean;
begin
  Result := Handle <> nil;
end;

procedure TFDRDBMSDataSet.InternalHandleException;
begin
  Application.HandleException(Self)
end;

procedure TFDRDBMSDataSet.SetLocale(Value: TLocale);
begin
  FLocale := Value;
end;

{ Record Functions }

procedure TFDRDBMSDataSet.InitBufferPointers(GetProps: Boolean);
var
  CursorProps: CurProps;
begin
  if GetProps then
  begin
    if TObject(FHandle) is TBtrCursor then
      with TBtrCursor(FHandle) do
        begin
          BookmarkSize := FileDesc.BookmarkSize;
          FRecordSize := FileDesc.RecLen;
        end
    else
      begin
        Check(DbiGetCursorProps(FHandle, CursorProps));
        BookmarkSize := CursorProps.iBookmarkSize;
        FRecordSize := CursorProps.iRecBufSize;
      end;
  end;
  FBlobCacheOfs := FRecordSize + CalcFieldsSize;
  FRecInfoOfs := FBlobCacheOfs + BlobFieldCount * SizeOf(Pointer);
  FBookmarkOfs := FRecInfoOfs + SizeOf(TRecInfo);
  FRecBufSize := FBookmarkOfs + BookmarkSize;
end;

function TFDRDBMSDataSet.AllocRecordBuffer: PChar;
begin
  Result := StrAlloc(FRecBufSize);
  if BlobFieldCount > 0 then
    Initialize(PBlobDataArray(Result + FBlobCacheOfs)[0], BlobFieldCount);
end;

procedure TFDRDBMSDataSet.FreeRecordBuffer(var Buffer: PChar);
begin
  if BlobFieldCount > 0 then
    Finalize(PBlobDataArray(Buffer + FBlobCacheOfs)[0], BlobFieldCount);
  StrDispose(Buffer);
end;

procedure TFDRDBMSDataSet.InternalInitRecord(Buffer: PChar);
begin
  if TObject(FHandle) is TBtrCursor then
    TBtrCursor(FHandle).InitRecord(Buffer)
  else
    DbiInitRecord(FHandle, Buffer);
end;

procedure TFDRDBMSDataSet.ClearBlobCache(Buffer: PChar);
var
  I: Integer;
begin
  if FCacheBlobs then
    for I := 0 to BlobFieldCount - 1 do
      PBlobDataArray(Buffer + FBlobCacheOfs)[I] := '';
end;

procedure TFDRDBMSDataSet.ClearCalcFields(Buffer: PChar);
begin
  FillChar(Buffer[RecordSize], CalcFieldsSize, 0);
end;

procedure TFDRDBMSDataSet.InitRecord(Buffer: PChar);
begin
  inherited InitRecord(Buffer);
  ClearBlobCache(Buffer);
  with PRecInfo(Buffer + FRecInfoOfs)^ do
  begin
    UpdateStatus := TUpdateStatus(usInserted);
    BookMarkFlag := bfInserted;
    RecordNumber := -1;
  end;
end;

function TFDRDBMSDataSet.GetRecord(Buffer: PChar; GetMode: TGetMode;
  DoCheck: Boolean): TGetResult;
var
  Status: DBIResult;
begin
  if TObject(FHandle) is TBtrCursor then
    begin
      case GetMode of
        gmCurrent:
          Status := TBtrCursor(FHandle).GetCurrentRecord(Buffer);
        gmNext:
          Status := TBtrCursor(FHandle).GetNextRecord(Buffer);
        gmPrior:
          Status := TBtrCursor(FHandle).GetPriorRecord(Buffer);
      else
        Status := 0;
      end;
      case Status of
        0:begin
            with PRecInfo(Buffer + FRecInfoOfs)^ do
            begin
              UpdateStatus := usUnmodified;
              BookmarkFlag := bfCurrent;
              RecordNumber := -1;
            end;
            ClearBlobCache(Buffer);
            GetCalcFields(Buffer);
            Status := TBtrCursor(FHandle).GetBookmark(Buffer + FBookmarkOfs);
            if Status = 0 then
              Result := grOK
            else if Status=8 then
              Result := grError
            else if DoCheck then
              begin
                Result := grError;
                BtrCheck(Status);
              end;
          end;
        9:if GetMode=gmPrior then
            Result := grBOF
          else
            Result := grEOF;
      else
        Result := grError;
        if DoCheck then BtrCheck(Status);
      end;
    end
  else
    begin
      case GetMode of
        gmCurrent:
          Status := DbiGetRecord(FHandle, dbiNoLock, Buffer, @FRecProps);
        gmNext:
          Status := DbiGetNextRecord(FHandle, dbiNoLock, Buffer, @FRecProps);
        gmPrior:
          Status := DbiGetPriorRecord(FHandle, dbiNoLock, Buffer, @FRecProps);
      else
        Status := DBIERR_NONE;
      end;
      case Status of
        DBIERR_NONE:
          begin
            with PRecInfo(Buffer + FRecInfoOfs)^ do
            begin
              UpdateStatus := TUpdateStatus(FRecProps.iRecStatus);
              BookmarkFlag := bfCurrent;
              case FRecNoStatus of
                rnParadox: RecordNumber := FRecProps.iSeqNum;
                rnDBase: RecordNumber := FRecProps.iPhyRecNum;
              else
                RecordNumber := -1;
              end;
            end;
            ClearBlobCache(Buffer);
            GetCalcFields(Buffer);
            Check(DbiGetBookmark(FHandle, Buffer + FBookmarkOfs));
            Result := grOK;
          end;
        DBIERR_BOF: Result := grBOF;
        DBIERR_EOF: Result := grEOF;
      else
        Result := grError;
        if DoCheck then Check(Status);
      end;
    end;

end;

function TFDRDBMSDataSet.GetCurrentRecord(Buffer: PChar): Boolean;
begin
  if not IsEmpty and (GetBookmarkFlag(ActiveBuffer) = bfCurrent) then
  begin
    UpdateCursorPos;
    if TObject(FHandle) is TBtrCursor then
      Result := TBtrCursor(FHandle).GetCurrentRecord(Buffer) = 0
    else
      Result := (DbiGetRecord(FHandle, dbiNoLock, Buffer, nil) = DBIERR_NONE);
  end else
    Result := False;
end;

function TFDRDBMSDataSet.GetOldRecord: PChar;
begin
  UpdateCursorPos;
  Check(DbiSetProp(hDbiObj(Handle), curDELAYUPDGETOLDRECORD, Longint(True)));
  try
    Check(DbiGetRecord(FHandle, dbiNoLock, FUpdateCBBuf.pOldRecBuf, nil));
  finally
    DbiSetProp(hDbiObj(Handle), curDELAYUPDGETOLDRECORD, Longint(False));
  end;
  Result := FUpdateCBBuf.pOldRecBuf;
end;

procedure TFDRDBMSDataSet.FetchAll;
begin
  if not EOF then
  begin
    CheckBrowseMode;
    if TObject(FHandle) is TBtrCursor then
      with TBtrCursor(FHandle) do
        begin
          SetToEnd;
          BtrCheck(GetPriorRecord(nil));
        end
    else
      begin
        Check(DbiSetToEnd(Handle));
        Check(DbiGetPriorRecord(FHandle, dbiNoLock, nil, nil));
      end;
    UpdateCursorPos;
  end;
end;

procedure TFDRDBMSDataSet.FlushBuffers;
begin
  CheckBrowseMode;
  if TObject(FHandle) is TBtrCursor then
    {}
  else
    Check(DbiSaveChanges(Handle));
end;

function TFDRDBMSDataSet.GetRecordCount: Integer;
begin
  CheckActive;
  if TObject(FHandle) is TBtrCursor then
    begin
      if TBtrCursor(FHandle).GetExactRecordCount(Result)<>0 then
        Result := -1
    end
  else
    begin
      if DbiGetExactRecordCount(FHandle, Result) <> DBIERR_NONE then
        Result := -1;
    end;
end;

function TFDRDBMSDataSet.GetRecNo: Integer;
var
  BufPtr: PChar;
begin
  CheckActive;
  if State = dsCalcFields then
    BufPtr := CalcBuffer else
    BufPtr := ActiveBuffer;
  Result := PRecInfo(BufPtr + FRecInfoOfs).RecordNumber;
end;

procedure TFDRDBMSDataSet.SetRecNo(Value: Integer);
begin
  CheckBrowseMode;
  if (FRecNoStatus = rnParadox) and (Value <> RecNo) then
  begin
    DoBeforeScroll;
    if DbiSetToSeqNo(Handle, Value) = DBIERR_NONE then
    begin
      Resync([rmCenter]);
      DoAfterScroll;
    end;
  end;
end;

function TFDRDBMSDataSet.GetRecordSize: Word;
begin
  Result := FRecordSize;
end;

function TFDRDBMSDataSet.GetActiveRecBuf(var RecBuf: PChar): Boolean;
begin
  case State of
    dsBrowse: if IsEmpty then RecBuf := nil else RecBuf := ActiveBuffer;
    dsEdit, dsInsert: RecBuf := ActiveBuffer;
    dsSetKey: RecBuf := PChar(FKeyBuffer) + SizeOf(TKeyBuffer);
    dsCalcFields: RecBuf := CalcBuffer;
    dsFilter: RecBuf := FFilterBuffer;
    dsNewValue: if FInUpdateCallback then
                  RecBuf := FUpdateCBBuf.pNewRecBuf else
                  RecBuf := ActiveBuffer;
    dsOldValue: if FInUpdateCallback then
                  RecBuf := FUpdateCBBuf.pOldRecBuf else
                  RecBuf := GetOldRecord;
  else
    RecBuf := nil;
  end;
  Result := RecBuf <> nil;
end;

{ Field Related }

procedure TFDRDBMSDataSet.AddFieldDesc(FieldDesc: FLDDesc; Required: Boolean;
  FieldNo: Word);
var
  DataType: TFieldType;
  Size: Word;
  I: Integer;
  FieldName, Name: string;
begin
  with FieldDesc do
  begin
    NativeToAnsi(Locale, szName, FieldName);
    I := 0;
    Name := FieldName;
    while FieldDefs.IndexOf(Name) >= 0 do
    begin
      Inc(I);
      Name := Format('%s_%d', [FieldName, I]);
    end;
    if iFldType < MAXLOGFLDTYPES then
      DataType := DataTypeMap[iFldType] else
      DataType := ftUnknown;
    Size := 0;
    case iFldType of
      fldZSTRING:
        if iUnits1 = 0 then { Ignore MLSLABEL field type on Oracle }
          DataType := ftUnknown else
          Size := iUnits1;
      fldINT16, fldUINT16:
        if iLen <> 2 then DataType := ftUnknown;
      fldINT32:
        if iSubType = fldstAUTOINC then
        begin
          DataType := ftAutoInc;
          Required := False;
        end;
      fldFLOAT:
        if iSubType = fldstMONEY then DataType := ftCurrency;
      fldBCD:
        Size := Abs(iUnits2);
      fldBYTES, fldVARBYTES:
        Size := iUnits1;
      fldBLOB:
        begin
          Size := iUnits1;
          if (iSubType >= fldstMEMO) and (iSubType <= fldstTYPEDBINARY) then
            DataType := BlobTypeMap[iSubType];
        end;
    end;
    if DataType <> ftUnknown then
      with TFieldDef.Create(FieldDefs, Name, DataType, Size, Required, FieldNo) do
      begin
        InternalCalcField := bCalcField;
        if DataType = ftBCD then Precision := iUnits1;
      end;
  end;
end;

function TFDRDBMSDataSet.GetFieldData(Field: TField; Buffer: Pointer): Boolean;
var
  IsBlank: LongBool;
  RecBuf: PChar;
begin
  Result := False;
  if not GetActiveRecBuf(RecBuf) then Exit;
  with Field do
    if FieldNo > 0 then
    begin
      if TObject(FHandle) is TBtrCursor then
        BtrCheck(TBtrCursor(FHandle).FileDesc.GetField(FieldNo-1, RecBuf, Buffer, IsBlank))
      else
        Check(DbiGetField(FHandle, FieldNo, RecBuf, Buffer, IsBlank));
      Result := not IsBlank;
    end
    else
      if State in [dsBrowse, dsEdit, dsInsert, dsCalcFields] then
      begin
        Inc(RecBuf, FRecordSize + Offset);
        Result := Boolean(RecBuf[0]);
        if Result and (Buffer <> nil) then
          Move(RecBuf[1], Buffer^, DataSize);
      end;
end;

procedure TFDRDBMSDataSet.SetFieldData(Field: TField; Buffer: Pointer);
var
  RecBuf: PChar;
  Blank: LongBool;
begin
  with Field do
  begin
    if not (State in dsWriteModes) then DatabaseError(SNotEditing);
    if (State = dsSetKey) and ((FieldNo < 0) or (FIndexFieldCount > 0) and
      not IsIndexField) then DatabaseErrorFmt(SNotIndexField, [DisplayName]);
    GetActiveRecBuf(RecBuf);
    if FieldNo > 0 then
    begin
      if State = dsCalcFields then DatabaseError(SNotEditing);
      if ReadOnly and not (State in [dsSetKey, dsFilter]) then
        DatabaseErrorFmt(SFieldReadOnly, [DisplayName]);
      Validate(Buffer);
      if FieldKind <> fkInternalCalc then
      begin
        if TObject(FHandle) is TBtrCursor then
          begin
            BtrCheck(TBtrCursor(FHandle).FileDesc.PutField(FieldNo-1, RecBuf, Buffer));
          end
        else
          begin
            if FConstraintLayer and Field.HasConstraints and (State in [dsEdit, dsInsert]) then
              Check(DbiVerifyField(FHandle, FieldNo, Buffer, Blank));
            Check(DbiPutField(FHandle, FieldNo, RecBuf, Buffer));
          end;
      end;
    end else {fkCalculated, fkLookup}
    begin
      Inc(RecBuf, FRecordSize + Offset);
      Boolean(RecBuf[0]) := LongBool(Buffer);
      if Boolean(RecBuf[0]) then Move(Buffer^, RecBuf[1], DataSize);
    end;
    if not (State in [dsCalcFields, dsFilter, dsNewValue]) then
      DataEvent(deFieldChange, Longint(Field));
  end;
end;

function TFDRDBMSDataSet.GetBlobData(Field: TField; Buffer: PChar): TBlobData;
begin
  Result := PBlobDataArray(Buffer + FBlobCacheOfs)[Field.Offset];
end;

procedure TFDRDBMSDataSet.SetBlobData(Field: TField; Buffer: PChar; Value: TBlobData);
begin
  if Buffer = ActiveBuffer then
    PBlobDataArray(Buffer + FBlobCacheOfs)[Field.Offset] := Value;
end;

function TFDRDBMSDataSet.CreateBlobStream(Field: TField; Mode: TBlobStreamMode): TStream;
begin
  Result := TFDBlobStream.Create(Field as TBlobField, Mode);
end;

procedure TFDRDBMSDataSet.CloseBlob(Field: TField);
begin
  if TObject(FHandle) is TBtrCursor then
    TBtrCursor(FHandle).FreeBlob
  else
    DbiFreeBlob(Handle, ActiveBuffer, Field.FieldNo);
end;

function TFDRDBMSDataSet.BCDToCurr(BCD: Pointer; var Curr: Currency): Boolean;
begin
  Result := FMTBCDToCurr(FMTBCD(BCD^), Curr);
end;

function TFDRDBMSDataSet.CurrToBCD(const Curr: Currency; BCD: Pointer; Precision,
  Decimals: Integer): Boolean;
begin
  Result := CurrToFMTBCD(Curr, FMTBCD(BCD^), 32, Decimals);
end;

function TFDRDBMSDataSet.GetStateFieldValue(State: TDataSetState; Field: TField): Variant;
begin
  CheckCachedUpdateMode;
  Result := inherited GetStateFieldValue(State, Field);
end;

procedure TFDRDBMSDataSet.SetStateFieldValue(State: TDataSetState; Field: TField; Value: Variant);
begin
  CheckCachedUpdateMode;
  inherited SetStateFieldValue(State, Field, Value);
end;

procedure TFDRDBMSDataSet.Translate(Src, Dest: PChar; ToOem: Boolean);
var
  Len: Integer;
begin
  if TObject(FHandle) is TBtrCursor then
    begin
      if (Src <> nil) and (Src <> Dest) then
        StrCopy(Dest, Src);
    end
  else
    begin
      Len := StrLen(Src);
      if ToOem then
        AnsiToNativeBuf(Locale, Src, Dest, Len) else
        NativeToAnsiBuf(Locale, Src, Dest, Len);
      if Src <> Dest then Dest[Len] := #0;
    end;
end;

{ Navigation / Editing }

procedure TFDRDBMSDataSet.InternalFirst;
begin
  if TObject(FHandle) is TBtrCursor then
    BtrCheck(TBtrCursor(FHandle).SetToBegin)
  else
    Check(DbiSetToBegin(FHandle));
end;

procedure TFDRDBMSDataSet.InternalLast;
begin
  if TObject(FHandle) is TBtrCursor then
    BtrCheck(TBtrCursor(FHandle).SetToEnd)
  else
    Check(DbiSetToEnd(FHandle));
end;

procedure TFDRDBMSDataSet.InternalEdit;
begin
  if TObject(FHandle) is TBtrCursor then
    BtrCheck(TBtrCursor(FHandle).GetCurrentRecordWLock(ActiveBuffer))
  else
    Check(DbiGetRecord(FHandle, dbiWriteLock, ActiveBuffer, nil));
  ClearBlobCache(ActiveBuffer);
end;

procedure TFDRDBMSDataSet.InternalPost;
begin
  if TObject(FHandle) is TBtrCursor then
    if State = dsEdit then
    BtrCheck(TBtrCursor(FHandle).ModifyRecord(ActiveBuffer)) else
    BtrCheck(TBtrCursor(FHandle).InsertRecord(ActiveBuffer))
  else
    if State = dsEdit then
    Check(DbiModifyRecord(FHandle, ActiveBuffer, True)) else
    Check(DbiInsertRecord(FHandle, dbiNoLock, ActiveBuffer));
end;

procedure TFDRDBMSDataSet.InternalDelete;
var
  Result: DBIResult;
begin
  if TObject(FHandle) is TBtrCursor then
    begin
      BtrCheck(TBtrCursor(FHandle).DeleteRecord)
    end
  else
    begin
      Result := DbiDeleteRecord(FHandle, nil);
      if (Result <> DBIERR_NONE) and (ErrCat(Result) <> ERRCAT_NOTFOUND) then
        Check(Result);
    end;
end;

function TFDRDBMSDataSet.IsSequenced: Boolean;
begin
  Result := (FRecNoStatus = rnParadox) and (not Filtered);
end;

function TFDRDBMSDataSet.GetCanModify: Boolean;
begin
  Result := FCanModify or ForceUpdateCallback;
end;

procedure TFDRDBMSDataSet.InternalRefresh;
begin
  if TObject(FHandle) is TBtrCursor then
    {}
  else
    Check(DbiForceReread(FHandle));
end;

procedure TFDRDBMSDataSet.Post;
begin
  inherited Post;
  if State = dsSetKey then
    PostKeyBuffer(True);
end;

procedure TFDRDBMSDataSet.Cancel;
begin
  inherited Cancel;
  if State = dsSetKey then
    PostKeyBuffer(False);
end;

procedure TFDRDBMSDataSet.InternalCancel;
begin
  if TObject(FHandle) is TBtrCursor then
    TBtrCursor(FHandle).UnlockRecord
  else
    DbiRelRecordLock(FHandle, False);
end;

procedure TFDRDBMSDataSet.InternalAddRecord(Buffer: Pointer; Append: Boolean);
begin
  if TObject(FHandle) is TBtrCursor then
    if Append then
    BtrCheck(TBtrCursor(FHandle).InsertRecord(Buffer)) else
    BtrCheck(TBtrCursor(FHandle).InsertRecord(Buffer))
  else if Append then
    Check(DbiAppendRecord(FHandle, Buffer)) else
    Check(DbiInsertRecord(FHandle, dbiNoLock, Buffer));
end;

procedure TFDRDBMSDataSet.InternalGotoBookmark(Bookmark: TBookmark);
begin
  if TObject(FHandle) is TBtrCursor then
    BtrCheck(TBtrCursor(FHandle).SetToBookmark(Bookmark))
  else
    Check(DbiSetToBookmark(FHandle, Bookmark));
end;

procedure TFDRDBMSDataSet.InternalSetToRecord(Buffer: PChar);
begin
  InternalGotoBookmark(Buffer + FBookmarkOfs);
end;

function TFDRDBMSDataSet.GetBookmarkFlag(Buffer: PChar): TBookmarkFlag;
begin
  Result := PRecInfo(Buffer + FRecInfoOfs).BookmarkFlag;
end;

procedure TFDRDBMSDataSet.SetBookmarkFlag(Buffer: PChar; Value: TBookmarkFlag);
begin
  PRecInfo(Buffer + FRecInfoOfs).BookmarkFlag := Value;
end;

procedure TFDRDBMSDataSet.GetBookmarkData(Buffer: PChar; Data: Pointer);
begin
  Move(Buffer[FBookmarkOfs], Data^, BookmarkSize);
end;

procedure TFDRDBMSDataSet.SetBookmarkData(Buffer: PChar; Data: Pointer);
begin
  Move(Data^, Buffer[FBookmarkOfs], BookmarkSize);
end;

function TFDRDBMSDataSet.CompareBookmarks(Bookmark1, Bookmark2: TBookmark): Integer;
const
  RetCodes: array[Boolean, Boolean] of ShortInt = ((2,CMPLess),(CMPGtr,CMPEql));
begin
  { Check for uninitialized bookmarks }
  Result := RetCodes[Bookmark1 = nil, Bookmark2 = nil];
  if Result = 2 then
  begin
    if Handle <> nil then
      if TObject(FHandle) is TBtrCursor then
        TBtrCursor(FHandle).CompareBookmarks(Bookmark1, Bookmark2, Result)
      else
        DbiCompareBookmarks(Handle, Bookmark1, Bookmark2, Result);
    if Result = CMPKeyEql then Result := CMPEql;
  end;
end;

function TFDRDBMSDataSet.BookmarkValid(Bookmark: TBookmark): Boolean;
begin
  Result := Handle <> nil;
  if Result then
  begin
    CursorPosChanged;
    if TObject(FHandle) is TBtrCursor then
      Result := (TBtrCursor(FHandle).SetToBookmark(Bookmark)=0) and
                (TBtrCursor(FHandle).GetCurrentRecord(nil)=0)
    else
      Result := (DbiSetToBookmark(FHandle, Bookmark) = DBIERR_NONE) and
        (DbiGetRecord(FHandle, dbiNOLOCK, nil, nil) = DBIERR_NONE)
  end;
end;

{ Index / Ranges }

procedure TFDRDBMSDataSet.GetIndexInfo;
var
  IndexDesc: IDXDesc;
begin
  if TObject(FHandle) is TBtrCursor then
    begin
      FExpIndex := False;
      TBtrCursor(FHandle).GetIndexInfo(FIndexFieldCount,FIndexFieldMap,
                                       FCaseInsIndex,FKeySize);
    end
  else
    begin
      if DbiGetIndexDesc(FHandle, 0, IndexDesc) = DBIERR_NONE then
      begin
        FExpIndex := IndexDesc.bExpIdx;
        FCaseInsIndex := IndexDesc.bCaseInsensitive;
        if not ExpIndex then
        begin
          FIndexFieldCount := IndexDesc.iFldsInKey;
          FIndexFieldMap := IndexDesc.aiKeyFld;
        end;
        FKeySize := IndexDesc.iKeyLen;
      end;
    end;
end;

procedure TFDRDBMSDataSet.SwitchToIndex(const IndexName, TagName: string);
var
  Status: DBIResult;
begin
  ResetCursorRange;
  UpdateCursorPos;
  if TObject(FHandle) is TBtrCursor then
    begin
      BtrCheck(TBtrCursor(FHandle).SwitchToIndex(IndexName));
    end
  else
    begin
      Status := DbiSwitchToIndex(FHandle, PChar(IndexName),
        PChar(TagName), 0, True);
      if Status = DBIERR_NOCURRREC then
        Status := DbiSwitchToIndex(FHandle, PChar(IndexName),
        PChar(TagName), 0, False);
      Check(Status);
    end;
  FKeySize := 0;
  FExpIndex := False;
  FCaseInsIndex := False;
  FIndexFieldCount := 0;
  SetBufListSize(0);
  InitBufferPointers(True);
  try
    SetBufListSize(BufferCount + 1);
  except
    SetState(dsInactive);
    CloseCursor;
    raise;
  end;
  GetIndexInfo;
end;

function TFDRDBMSDataSet.GetIndexField(Index: Integer): TField;
var
  FieldNo: Integer;
begin
  if (Index < 0) or (Index >= FIndexFieldCount) then
    DatabaseError(SFieldIndexError);
  FieldNo := FIndexFieldMap[Index];
  Result := FieldByNumber(FieldNo);
  if Result = nil then
    DatabaseErrorFmt(SIndexFieldMissing, [FieldDefs[FieldNo - 1].Name]);
end;

procedure TFDRDBMSDataSet.SetIndexField(Index: Integer; Value: TField);
begin
  GetIndexField(Index).Assign(Value);
end;

function TFDRDBMSDataSet.GetIndexFieldCount: Integer;
begin
  Result := FIndexFieldCount;
end;

procedure TFDRDBMSDataSet.AllocKeyBuffers;
var
  KeyIndex: TKeyIndex;
begin
  try
    for KeyIndex := Low(TKeyIndex) to High(TKeyIndex) do
      FKeyBuffers[KeyIndex] := InitKeyBuffer(
        AllocMem(SizeOf(TKeyBuffer) + FRecordSize));
  except
    FreeKeyBuffers;
    raise;
  end;
end;

procedure TFDRDBMSDataSet.FreeKeyBuffers;
var
  KeyIndex: TKeyIndex;
begin
  for KeyIndex := Low(TKeyIndex) to High(TKeyIndex) do
    DisposeMem(FKeyBuffers[KeyIndex], SizeOf(TKeyBuffer) + FRecordSize);
end;

function TFDRDBMSDataSet.InitKeyBuffer(Buffer: PKeyBuffer): PKeyBuffer;
begin
  FillChar(Buffer^, SizeOf(TKeyBuffer) + FRecordSize, 0);
  if TObject(FHandle) is TBtrCursor then
    TBtrCursor(FHandle).InitRecord(PChar(Buffer) + SizeOf(TKeyBuffer))
  else
    DbiInitRecord(FHandle, PChar(Buffer) + SizeOf(TKeyBuffer));
  Result := Buffer;
end;

procedure TFDRDBMSDataSet.CheckSetKeyMode;
begin
  if State <> dsSetKey then DatabaseError(SNotEditing);
end;

function TFDRDBMSDataSet.SetCursorRange: Boolean;
var
  RangeStart, RangeEnd: PKeyBuffer;
  StartKey, EndKey: PChar;
  IndexBuffer: PChar;
  UseStartKey, UseEndKey, UseKey: Boolean;
begin
  Result := False;
  if not (
    BuffersEqual(FKeyBuffers[kiRangeStart], FKeyBuffers[kiCurRangeStart],
    SizeOf(TKeyBuffer) + FRecordSize) and
    BuffersEqual(FKeyBuffers[kiRangeEnd], FKeyBuffers[kiCurRangeEnd],
    SizeOf(TKeyBuffer) + FRecordSize)) then
  begin
    IndexBuffer := AllocMem(KeySize * 2);
    try
      UseStartKey := True;
      UseEndKey := True;
      RangeStart := FKeyBuffers[kiRangeStart];
      if RangeStart.Modified then
      begin
        StartKey := PChar(RangeStart) + SizeOf(TKeyBuffer);
        if TObject(FHandle) is TBtrCursor then
          UseStartKey := False
        else
          UseStartKey := DbiExtractKey(Handle, StartKey, IndexBuffer) = 0;
      end
      else StartKey := nil;
      RangeEnd := FKeyBuffers[kiRangeEnd];
      if RangeEnd.Modified then
      begin
        EndKey := PChar(RangeEnd) + SizeOf(TKeyBuffer);
        if TObject(FHandle) is TBtrCursor then
          UseEndKey := False
        else
          UseEndKey := DbiExtractKey(Handle, EndKey, IndexBuffer + KeySize) = 0;
      end
      else EndKey := nil;
      UseKey := UseStartKey and UseEndKey;
      if UseKey then
      begin
        if StartKey <> nil then StartKey := IndexBuffer;
        if EndKey <> nil then EndKey := IndexBuffer + KeySize;
      end;
      if TObject(FHandle) is TBtrCursor then
        BtrCheck(TBtrCursor(FHandle).SetRange(False,False,
          RangeStart.FieldCount, StartKey, not RangeStart.Exclusive,
          RangeEnd.FieldCount, EndKey, not RangeEnd.Exclusive))
      else
        Check(DbiSetRange(FHandle, UseKey,
          RangeStart.FieldCount, 0, StartKey, not RangeStart.Exclusive,
          RangeEnd.FieldCount, 0, EndKey, not RangeEnd.Exclusive));
      Move(FKeyBuffers[kiRangeStart]^, FKeyBuffers[kiCurRangeStart]^,
        SizeOf(TKeyBuffer) + FRecordSize);
      Move(FKeyBuffers[kiRangeEnd]^, FKeyBuffers[kiCurRangeEnd]^,
        SizeOf(TKeyBuffer) + FRecordSize);
      DestroyLookupCursor;
      Result := True;
    finally
      FreeMem(IndexBuffer, KeySize * 2);
    end;
  end;
end;

function TFDRDBMSDataSet.ResetCursorRange: Boolean;
begin
  Result := False;
  if FKeyBuffers[kiCurRangeStart].Modified or
    FKeyBuffers[kiCurRangeEnd].Modified then
  begin
    if TObject(FHandle) is TBtrCursor then
      BtrCheck(TBtrCursor(FHandle).ResetRange)
    else
      Check(DbiResetRange(FHandle));
    InitKeyBuffer(FKeyBuffers[kiCurRangeStart]);
    InitKeyBuffer(FKeyBuffers[kiCurRangeEnd]);
    DestroyLookupCursor;
    Result := True;
  end;
end;

procedure TFDRDBMSDataSet.SetLinkRanges(MasterFields: TList);
var
  I: Integer;
  SaveState: TDataSetState;
begin
  SaveState := SetTempState(dsSetKey);
  try
    FKeyBuffer := InitKeyBuffer(FKeyBuffers[kiRangeStart]);
    FKeyBuffer^.Modified := True;
    for I := 0 to MasterFields.Count - 1 do
      GetIndexField(I).Assign(TField(MasterFields[I]));
    FKeyBuffer^.FieldCount := MasterFields.Count;
  finally
    RestoreState(SaveState);
  end;
  Move(FKeyBuffers[kiRangeStart]^, FKeyBuffers[kiRangeEnd]^,
    SizeOf(TKeyBuffer) + FRecordSize);
end;

function TFDRDBMSDataSet.GetKeyBuffer(KeyIndex: TKeyIndex): PKeyBuffer;
begin
  Result := FKeyBuffers[KeyIndex];
end;

procedure TFDRDBMSDataSet.SetKeyBuffer(KeyIndex: TKeyIndex; Clear: Boolean);
begin
  CheckBrowseMode;
  FKeyBuffer := FKeyBuffers[KeyIndex];
  Move(FKeyBuffer^, FKeyBuffers[kiSave]^, SizeOf(TKeyBuffer) + FRecordSize);
  if Clear then InitKeyBuffer(FKeyBuffer);
  SetState(dsSetKey);
  SetModified(FKeyBuffer.Modified);
  DataEvent(deDataSetChange, 0);
end;

procedure TFDRDBMSDataSet.PostKeyBuffer(Commit: Boolean);
begin
  DataEvent(deCheckBrowseMode, 0);
  if Commit then
    FKeyBuffer.Modified := Modified else
    Move(FKeyBuffers[kiSave]^, FKeyBuffer^, SizeOf(TKeyBuffer) + FRecordSize);
  SetState(dsBrowse);
  DataEvent(deDataSetChange, 0);
end;

function TFDRDBMSDataSet.GetKeyExclusive: Boolean;
begin
  CheckSetKeyMode;
  Result := FKeyBuffer.Exclusive;
end;

procedure TFDRDBMSDataSet.SetKeyExclusive(Value: Boolean);
begin
  CheckSetKeyMode;
  FKeyBuffer.Exclusive := Value;
end;

function TFDRDBMSDataSet.GetKeyFieldCount: Integer;
begin
  CheckSetKeyMode;
  Result := FKeyBuffer.FieldCount;
end;

procedure TFDRDBMSDataSet.SetKeyFieldCount(Value: Integer);
begin
  CheckSetKeyMode;
  FKeyBuffer.FieldCount := Value;
end;

procedure TFDRDBMSDataSet.SetKeyFields(KeyIndex: TKeyIndex;
  const Values: array of const);
var
  I: Integer;
  SaveState: TDataSetState;
begin
  if ExpIndex then DatabaseError(SCompositeIndexError);
  if FIndexFieldCount = 0 then DatabaseError(SNoFieldIndexes);
  SaveState := SetTempState(dsSetKey);
  try
    FKeyBuffer := InitKeyBuffer(FKeyBuffers[KeyIndex]);
    for I := 0 to High(Values) do GetIndexField(I).AssignValue(Values[I]);
    FKeyBuffer^.FieldCount := High(Values) + 1;
    FKeyBuffer^.Modified := Modified;
  finally
    RestoreState(SaveState);
  end;
end;

function TFDRDBMSDataSet.GetIsIndexField(Field: TField): Boolean;
var
  I: Integer;
begin
  if (State = dsSetKey) and (FIndexFieldCount = 0) and FExpIndex then
    Result := True else
  begin
    Result := False;
    with Field do
      if FieldNo > 0 then
        for I := 0 to FIndexFieldCount - 1 do
         if FIndexFieldMap[I] = FieldNo then
          begin
            Result := True;
            Exit;
          end;
  end;
end;

function TFDRDBMSDataSet.MapsToIndex(Fields: TList;
  CaseInsensitive: Boolean): Boolean;
var
  I,StartField: Integer;
begin
  Result := False;
  if CaseInsensitive and not FCaseInsIndex then Exit;
  if Fields.Count > FIndexFieldCount then Exit;
  if TObject(FHandle) is TBtrCursor then { gledamo za rangi }
    StartField := TBtrCursor(FHandle).NoOfRangeFields
  else
    StartField := 0;
  for I := 0 to Fields.Count - 1 do
    if TField(Fields[I]).FieldNo <> FIndexFieldMap[I+StartField] then Exit;
  Result := True;
end;

{ Filters }

procedure TFDRDBMSDataSet.ActivateFilters;
begin
  if TObject(FHandle) is TBtrCursor then
    begin
      if FExprFilter <> nil then
      begin
        if TBtrCursor(FHandle).ActivateFilter(FExprFilter) <> 0 then
        begin
          TBtrCursor(FHandle).DropFilter(FExprFilter);
          FExprFilter := CreateExprFilter(Filter, FilterOptions, 0);
          BtrCheck(TBtrCursor(FHandle).ActivateFilter(FExprFilter));
        end;
      end;
      if FFuncFilter <> nil then
      begin
        if TBtrCursor(FHandle).ActivateFilter(FFuncFilter) <> 0 then
        begin
          TBtrCursor(FHandle).DropFilter(FFuncFilter);
          FFuncFilter := CreateFuncFilter(@TFDRDBMSDataSet.RecordFilter, 1);
          BtrCheck(TBtrCursor(FHandle).ActivateFilter(FFuncFilter));
        end;
      end;
    end
  else
    begin
      if FExprFilter <> nil then
      begin
        if DbiActivateFilter(FHandle, FExprFilter) <> DBIERR_NONE then
        begin
          DbiDropFilter(FHandle, FExprFilter);
          FExprFilter := CreateExprFilter(Filter, FilterOptions, 0);
          Check(DbiActivateFilter(FHandle, FExprFilter));
        end;
      end;
      if FFuncFilter <> nil then
      begin
        if DbiActivateFilter(FHandle, FFuncFilter) <> DBIERR_NONE then
        begin
          DbiDropFilter(FHandle, FFuncFilter);
          FFuncFilter := CreateFuncFilter(@TFDRDBMSDataSet.RecordFilter, 1);
          Check(DbiActivateFilter(FHandle, FFuncFilter));
        end;
      end;
    end;
end;

procedure TFDRDBMSDataSet.DeactivateFilters;
begin
  if TObject(FHandle) is TBtrCursor then
    begin
      if FFuncFilter <> nil then BtrCheck(TBtrCursor(FHandle).DeactivateFilter(FFuncFilter));
      if FExprFilter <> nil then BtrCheck(TBtrCursor(FHandle).DeactivateFilter(FExprFilter));
    end
  else
    begin
      if FFuncFilter <> nil then Check(DbiDeactivateFilter(FHandle, FFuncFilter));
      if FExprFilter <> nil then Check(DbiDeactivateFilter(FHandle, FExprFilter));
    end;
end;

function TFDRDBMSDataSet.CreateExprFilter(const Expr: string;
  Options: TFilterOptions; Priority: Integer): HDBIFilter;
var
  Parser: TExprParser;
begin
  Parser := TExprParser.Create(Self, Expr, Options);
  try
    if TObject(FHandle) is TBtrCursor then
      BtrCheck(TBtrCursor(FHandle).AddFilter(
         Integer(Self),nil,Parser.FilterData, Priority, Result))
    else
      Check(DbiAddFilter(FHandle, 0, Priority, False, Parser.FilterData,
      nil, Result));
  finally
    Parser.Free;
  end;
end;

function TFDRDBMSDataSet.CreateFuncFilter(FilterFunc: Pointer;
  Priority: Integer): HDBIFilter;
begin
  if TObject(FHandle) is TBtrCursor then
    BtrCheck(TBtrCursor(FHandle).AddFilter(
       Integer(Self),FilterFunc,nil,Priority, Result))
  else
    Check(DbiAddFilter(FHandle, Integer(Self), Priority, False, nil,
    PFGENFilter(FilterFunc), Result));
end;

{$WARNINGS OFF}
function TFDRDBMSDataSet.CreateLookupFilter(Fields: TList; const Values: Variant;
  Options: TLocateOptions; Priority: Integer): HDBIFilter;
var
  I: Integer;
  Filter: TFilterExpr;
  Expr, Node: PExprNode;
  FilterOptions: TFilterOptions;
begin
  if loCaseInsensitive in Options then
    FilterOptions := [foNoPartialCompare, foCaseInsensitive] else
    FilterOptions := [foNoPartialCompare];
  Filter := TFilterExpr.Create(Self, FilterOptions);
  try
    if Fields.Count = 1 then
    begin
      Node := Filter.NewCompareNode(TField(Fields[0]), canEQ, Values);
      Expr := Node;
    end else
      for I := 0 to Fields.Count - 1 do
      begin
        Node := Filter.NewCompareNode(TField(Fields[I]), canEQ, Values[I]);
        if I = 0 then
          Expr := Node else
          Expr := Filter.NewNode(enOperator, canAND, Unassigned, Expr, Node);
      end;
    if loPartialKey in Options then Node^.FPartial := True;
      if TObject(FHandle) is TBtrCursor then
        BtrCheck(TBtrCursor(FHandle).AddFilter(
           Integer(Self),nil,Filter.GetFilterData(Expr), 0, Result))
      else
      Check(DbiAddFilter(FHandle, 0, Priority, False,
        Filter.GetFilterData(Expr), nil, Result));
  finally
    Filter.Free;
  end;
end;
{$WARNINGS ON}

procedure TFDRDBMSDataSet.SetFilterHandle(var Filter: HDBIFilter;
  Value: HDBIFilter);
begin
  if Filtered then
  begin
    CursorPosChanged;
    DestroyLookupCursor;
    if TObject(FHandle) is TBtrCursor then
      begin
        TBtrCursor(FHandle).SetToBegin;
        if Filter <> nil then TBtrCursor(FHandle).DropFilter(Filter);
        Filter := Value;
        if Filter <> nil then TBtrCursor(FHandle).ActivateFilter(Filter);
      end
    else
      begin
        DbiSetToBegin(FHandle);
        if Filter <> nil then DbiDropFilter(FHandle, Filter);
        Filter := Value;
        if Filter <> nil then DbiActivateFilter(FHandle, Filter);
      end
  end else
  begin
    if Filter <> nil then
      if TObject(FHandle) is TBtrCursor then
        TBtrCursor(FHandle).DropFilter(Filter)
      else
        DbiDropFilter(FHandle, Filter);
    Filter := Value;
  end;
end;

procedure TFDRDBMSDataSet.SetFilterData(const Text: string; Options: TFilterOptions);
var
  HFilter: HDBIFilter;
begin
  if Active then
  begin
    CheckBrowseMode;
    if (Filter <> Text) or (FilterOptions <> Options) then
    begin
      if Text <> '' then
        HFilter := CreateExprFilter(Text, Options, 0) else
        HFilter := nil;
      SetFilterHandle(FExprFilter, HFilter);
    end;
  end;
  inherited SetFilterText(Text);
  inherited SetFilterOptions(Options);
  if Active and Filtered then First;
end;

procedure TFDRDBMSDataSet.SetFilterText(const Value: string);
begin
  SetFilterData(Value, FilterOptions);
end;

procedure TFDRDBMSDataSet.SetFiltered(Value: Boolean);
begin
  if Active then
  begin
    CheckBrowseMode;
    if Filtered <> Value then
    begin
      DestroyLookupCursor;
      if TObject(FHandle) is TBtrCursor then
        TBtrCursor(FHandle).SetToBegin
      else
        DbiSetToBegin(FHandle);
      if Value then ActivateFilters else DeactivateFilters;
      inherited SetFiltered(Value);
    end;
    First;
  end else
    inherited SetFiltered(Value);
end;

procedure TFDRDBMSDataSet.SetFilterOptions(Value: TFilterOptions);
begin
  SetFilterData(Filter, Value);
end;

procedure TFDRDBMSDataSet.SetOnFilterRecord(const Value: TFilterRecordEvent);
var
  Filter: HDBIFilter;
begin
  if Active then
  begin
    CheckBrowseMode;
    if Assigned(OnFilterRecord) <> Assigned(Value) then
    begin
      if Assigned(Value) then
        Filter := CreateFuncFilter(@TFDRDBMSDataSet.RecordFilter, 1) else
        Filter := nil;
      SetFilterHandle(FFuncFilter, Filter);
    end;
    inherited SetOnFilterRecord(Value);
    if Filtered then First;
  end else
    inherited SetOnFilterRecord(Value);
end;

function TFDRDBMSDataSet.FindRecord(Restart, GoForward: Boolean): Boolean;
var
  Status: DBIResult;
begin
  CheckBrowseMode;
  DoBeforeScroll;
  SetFound(False);
  UpdateCursorPos;
  CursorPosChanged;
  if not Filtered then ActivateFilters;
  try
    if GoForward then
    begin
      if TObject(FHandle) is TBtrCursor then
        begin
          if Restart then BtrCheck(TBtrCursor(FHandle).SetToBegin);
          Status := TBtrCursor(FHandle).GetNextRecord(nil);
        end
      else
        begin
          if Restart then Check(DbiSetToBegin(FHandle));
          Status := DbiGetNextRecord(FHandle, dbiNoLock, nil, nil);
        end
    end else
    begin
      if TObject(FHandle) is TBtrCursor then
        begin
          if Restart then BtrCheck(TBtrCursor(FHandle).SetToEnd);
          Status := TBtrCursor(FHandle).GetPriorRecord(nil);
        end
      else
        begin
          if Restart then Check(DbiSetToEnd(FHandle));
          Status := DbiGetPriorRecord(FHandle, dbiNoLock, nil, nil);
        end;
    end;
  finally
    if not Filtered then DeactivateFilters;
  end;
  if Status = DBIERR_NONE then
  begin
    Resync([rmExact, rmCenter]);
    SetFound(True);
  end;
  Result := Found;
  if Result then DoAfterScroll;
end;

function TFDRDBMSDataSet.RecordFilter(RecBuf: Pointer; RecNo: Integer): Smallint;
var
  Accept: Boolean;
  SaveState: TDataSetState;
begin
  SaveState := SetTempState(dsFilter);
  FFilterBuffer := RecBuf;
  try
    Accept := True;
    OnFilterRecord(Self, Accept);
  except
    Application.HandleException(Self);
  end;
  RestoreState(SaveState);
  Result := Ord(Accept);
end;

function TFDRDBMSDataSet.LocateRecord(const KeyFields: string;
  const KeyValues: Variant; Options: TLocateOptions;
  SyncCursor: Boolean): Boolean;
var
  I, FieldCount, PartialLength: Integer;
  Buffer: PChar;
  Fields: TList;
  LookupCursor: HDBICur;
  Filter: HDBIFilter;
  Status: DBIResult;
  CaseInsensitive: Boolean;
begin
  CheckBrowseMode;
  CursorPosChanged;
  Buffer := TempBuffer;
  Fields := TList.Create;
  try
    GetFieldList(Fields, KeyFields);
    CaseInsensitive := loCaseInsensitive in Options;
    if CachedUpdates then
      LookupCursor := nil
    else
      if MapsToIndex(Fields, CaseInsensitive) then
        LookupCursor := FHandle else
        LookupCursor := GetLookupCursor(KeyFields, CaseInsensitive);
    if (LookupCursor <> nil) then
    begin
      SetTempState(dsFilter);
      FFilterBuffer := Buffer;
      try
        if TObject(FHandle) is TBtrCursor then
          TBtrCursor(FHandle).InitRecord(Buffer)
        else
          DbiInitRecord(LookupCursor, Buffer);
        FieldCount := Fields.Count;
        if FieldCount = 1 then
          TField(Fields.First).Value := KeyValues
        else
          for I := 0 to FieldCount - 1 do
            TField(Fields[I]).Value := KeyValues[I];
        PartialLength := 0;
        if (loPartialKey in Options) then
          begin
            if (TField(Fields.Last).DataType = ftString) then
              begin
                Dec(FieldCount);
                PartialLength := Length(TField(Fields.Last).AsString);
              end
            { pri Btrieve pomeni loPartialKey za nestringe iskanje vecjega ali enakega }
            else if TObject(FHandle) is TBtrCursor then
              begin
                Dec(FieldCount);
                PartialLength := -1;
              end;
          end;
        if TObject(FHandle) is TBtrCursor then
          Status := TBtrCursor(LookupCursor).GetRecordForKey(FieldCount,
                        PartialLength, Buffer, Buffer, True)
        else
          Status := DbiGetRecordForKey(LookupCursor, False, FieldCount,
            PartialLength, Buffer, Buffer);
      finally
        RestoreState(dsBrowse);
      end;
      if TObject(FHandle) is TBtrCursor then
        begin
          if (Status = 0) and SyncCursor and
            (LookupCursor <> FHandle) then
            BtrCheck(TBtrCursor(FHandle).SetToCursor(TBtrCursor(LookupCursor)));
        end
      else
        begin
          if (Status = DBIERR_NONE) and SyncCursor and
            (LookupCursor <> FHandle) then
            Status := DbiSetToCursor(FHandle, LookupCursor);
        end;
    end else
    begin
      if TObject(FHandle) is TBtrCursor then
        begin
          TBtrCursor(FHandle).SetToBegin;
          Filter := CreateLookupFilter(Fields, KeyValues, Options, 2);
          TBtrCursor(FHandle).ActivateFilter(Filter);
          Status := TBtrCursor(FHandle).GetNextRecord(Buffer);
          TBtrCursor(FHandle).DropFilter(Filter);
        end
      else
        begin
          Check(DbiSetToBegin(FHandle));
          Filter := CreateLookupFilter(Fields, KeyValues, Options, 2);
          DbiActivateFilter(FHandle, Filter);
          Status := DbiGetNextRecord(FHandle, dbiNoLock, Buffer, nil);
          DbiDropFilter(FHandle, Filter);
        end;
    end;
  finally
    Fields.Free;
  end;
  Result := Status = DBIERR_NONE;
end;

function TFDRDBMSDataSet.Lookup(const KeyFields: string; const KeyValues: Variant;
  const ResultFields: string): Variant;
begin
  Result := Null;
  if LocateRecord(KeyFields, KeyValues, [], False) then
  begin
    SetTempState(dsCalcFields);
    try
      CalculateFields(TempBuffer);
      Result := FieldValues[ResultFields];
    finally
      RestoreState(dsBrowse);
    end;
  end;
end;

function TFDRDBMSDataSet.Locate(const KeyFields: string;
  const KeyValues: Variant; Options: TLocateOptions): Boolean;
begin
  DoBeforeScroll;
  Result := LocateRecord(KeyFields, KeyValues, Options, True);
  if Result then
  begin
    Resync([rmExact, rmCenter]);
    DoAfterScroll;
  end;
end;

function TFDRDBMSDataSet.GetLookupCursor(const KeyFields: string;
  CaseInsensitive: Boolean): HDBICur;
begin
  Result := nil;
end;

procedure TFDRDBMSDataSet.DestroyLookupCursor;
begin
end;

function TFDRDBMSDataSet.HasConstraints: Boolean;
var
  I: Integer;
begin
  Result := True;
  if Constraints.Count > 0 then Exit;
  for I := 0 to FieldCount - 1 do
    if Fields[I].HasConstraints then Exit;
  Result := False;
end;

function TFDRDBMSDataSet.ConstraintsDisabled: Boolean;
begin
  Result := FConstDisableCount > 0;
end;

procedure TFDRDBMSDataSet.DisableConstraints;
begin
  if FConstDisableCount = 0 then
    Check(DbiSetProp(hDbiObj(Handle), curCONSTSTATE, Longint(False)));
  Inc(FConstDisableCount);
end;

procedure TFDRDBMSDataSet.EnableConstraints;
begin
  if FConstDisableCount <> 0 then
  begin
    Dec(FConstDisableCount);
    if FConstDisableCount = 0 then
      Check(DbiSetProp(hDbiObj(Handle), curCONSTSTATE, Longint(True)));
  end;
end;

function TFDRDBMSDataSet.ConstraintCallBack(Req: DsInfoReq;
  var ADataSources: DataSources): DBIResult;

  function GetPChar(const S: string): PChar;
  begin
    if S <> '' then Result := PChar(Pointer(S)) else Result := '';
  end;

  function GetFieldSource: Boolean;
  var
    Current: PChar;
    Field: TField;
    Values: array[0..4] of string;
    I: Integer;

    procedure Split(const S: string);
    begin
      Current := PChar(Pointer(S));
    end;

    function NextItem: string;
    var
      C: PChar;
      I: PChar;
      Terminator: Char;
      Ident: array[0..1023] of Char;
    begin
      Result := '';
      C := Current;
      I := Ident;
      while C^ in ['.',' ',#0] do
        if C^ = #0 then Exit else Inc(C);
      Terminator := '.';
      if C^ = '"' then
      begin
        Terminator := '"';
        Inc(C);
      end;
      while not (C^ in [Terminator, #0]) do
      begin
        if C^ in LeadBytes then
        begin
          I^ := C^;
          Inc(C);
          Inc(I);
        end
        else if C^ = '\' then
        begin
          Inc(C);
          if C^ in LeadBytes then
          begin
            I^ := C^;
            Inc(C);
            Inc(I);
          end;
          if C^ = #0 then Dec(C);
        end;
        I^ := C^;
        Inc(C);
        Inc(I);
      end;
      SetString(Result, Ident, I - Ident);
      if (Terminator = '"') and (C^ <> #0) then Inc(C);
      Current := C;
    end;

    function PopValue: PChar;
    begin
      if I >= 0 then
      begin
        Result := GetPChar(Values[I]);
        Dec(I);
      end else Result := '';
    end;

  begin
    Result := False;
    Field := FindField(ADataSources.szSourceFldName);
;
;
    I := -1;
    repeat
      Inc(I);
      Values[I] := NextItem;
    until (Values[I] = '') or (I = High(Values));
    if I = High(Values) then Exit;
    Dec(I);
    StrCopy(ADataSources.szOrigFldName, PopValue);
    StrCopy(ADataSources.szTblName, PopValue);
    StrCopy(ADataSources.szDbName, PopValue);
    Result := (ADataSources.szOrigFldName[0] <> #0) and
      (ADataSources.szTblName[0] <> #0);
  end;

  function GetFieldConstraint: Boolean;
  var
    Field: TField;
  begin
    Result := False;
    Field := FindField(ADataSources.szSourceFldName);
    if (Field <> nil) and (Field.Required or (Field.ImportedConstraint <> '') or
      (Field.CustomConstraint <> '')) then
    begin
      StrCopy(ADataSources.szSQLExprImport, GetPChar(Field.ImportedConstraint));
      StrCopy(ADataSources.szSQLExprCustom, GetPChar(Field.CustomConstraint));
      StrCopy(ADataSources.szErrStrCustom, GetPChar(Field.ConstraintErrorMessage));
      StrCopy(ADataSources.szErrStrImport, GetPChar(Field.ConstraintErrorMessage));
      ADataSources.bRequired := Field.Required;
      Result := True;
    end;
  end;

  procedure GetTableConstraint;
  begin
    with ADataSources, Constraints[iNumElem - 1] do
    begin
      StrCopy(szSQLExprImport, GetPChar(ImportedConstraint));
      StrCopy(szSQLExprCustom, GetPChar(CustomConstraint));
      StrCopy(szErrStrCustom, GetPChar(ErrorMessage));
      StrCopy(szErrStrImport, GetPChar(ErrorMessage));
    end;
  end;

  function GetDefaultExpression: Boolean;
  var
    Field: TField;
  begin
    Result := False;
    Field := FindField(ADataSources.szSourceFldName);
    if (Field <> nil) and (Field.DefaultExpression <> '') then
    begin
      StrCopy(ADataSources.szSQLExprImport, GetPChar(Field.DefaultExpression));
      Result := True;
    end;
  end;

begin
  Result := DBIERR_NA;
  try
    case Req of
      dsFieldSource: if GetFieldSource then Result := DBIERR_NONE;
      dsFieldDomainExpr: if GetFieldConstraint then Result := DBIERR_NONE;
      dsFieldDefault: if GetDefaultExpression then Result := DBIERR_NONE;
      dsNumTblConstraint:
        begin
          ADataSources.iNumElem := Constraints.Count;
          Result := DBIERR_NONE;
        end;
      dsTblConstraint:
        begin
          GetTableConstraint;
          Result := DBIERR_NONE;
        end;
    end;
  except
  end;
end;

{ Cached Updates }

procedure TFDRDBMSDataSet.AllocCachedUpdateBuffers(Allocate: Boolean);
begin
  if Allocate then
  begin
    FUpdateCBBuf := AllocMem(SizeOf(DELAYUPDCbDesc));
    FUpdateCBBuf.pNewRecBuf := StrAlloc(FRecBufSize);
    FUpdateCBBuf.pOldRecBuf := StrAlloc(FRecBufSize);
    FUpdateCBBuf.iRecBufSize := FRecordSize;
  end else
  begin
    if Assigned(FUpdateCBBuf) then
    begin
      StrDispose(FUpdateCBBuf.pNewRecBuf);
      StrDispose(FUpdateCBBuf.pOldRecBuf);
      DisposeMem(FUpdateCBBuf, SizeOf(DELAYUPDCbDesc));
    end;
  end;
end;

procedure TFDRDBMSDataSet.CheckCachedUpdateMode;
begin
  if not CachedUpdates then DatabaseError(SNoCachedUpdates);
end;

function TFDRDBMSDataSet.UpdateCallbackRequired: Boolean;
begin
  Result := FCachedUpdates and (Assigned(FOnUpdateError) or
    Assigned(FOnUpdateRecord) or Assigned(FUpdateObject));
end;

function TFDRDBMSDataSet.ForceUpdateCallback: Boolean;
begin
  Result := FCachedUpdates and (Assigned(FOnUpdateRecord) or
    Assigned(FUpdateObject));
end;

procedure TFDRDBMSDataSet.SetCachedUpdates(Value: Boolean);

  procedure ReAllocBuffers;
  begin
    FreeFieldBuffers;
    FreeKeyBuffers;
    SetBufListSize(0);
    try
      InitBufferPointers(True);
      SetBufListSize(BufferCount + 1);
      AllocKeyBuffers;
    except
      SetState(dsInactive);
      CloseCursor;
      raise;
    end;
  end;

begin
  if (State = dsInActive) or (csDesigning in ComponentState) then
    FCachedUpdates := Value
  else if FCachedUpdates <> Value then
  begin
    CheckBrowseMode;
    UpdateCursorPos;
    if FConstraintLayer then DbiEndConstraintLayer(FHandle);
    if FCachedUpdates then
      Check(DbiEndDelayedUpdates(FHandle)) else
      Check(DbiBeginDelayedUpdates(FHandle));
    if FConstraintLayer then
      Check(DbiBeginConstraintLayer(nil, FHandle,
        @TFDRDBMSDataSet.ConstraintCallBack, Integer(Pointer(Self))));
    FCachedUpdates := Value;
    ReAllocBuffers;
    AllocCachedUpdateBuffers(Value);
    SetupCallBack(UpdateCallBackRequired);
    Resync([]);
  end;
end;

procedure TFDRDBMSDataSet.SetupCallBack(Value: Boolean);
begin
  if Value then
  begin
    if (csDesigning in ComponentState) then Exit;
    if not Assigned(FUpdateCallback) then
      FUpdateCallback := TBDECallback.Create(Self, Self.Handle, cbDELAYEDUPD,
        FUpdateCBBuf, SizeOf(DELAYUPDCbDesc), CachedUpdateCallBack, True);
  end
  else
  begin
    if Assigned(FUpdateCallback) then
    begin
      FUpdateCallback.Free;
      FUpdateCallback := nil;
    end;
  end;
end;

function TFDRDBMSDataSet.ProcessUpdates(UpdCmd: DBIDelayedUpdCmd): DBIResult;
begin
  CheckCachedUpdateMode;
  UpdateCursorPos;
  Result := DbiApplyDelayedUpdates(Handle, UpdCmd);
end;

procedure TFDRDBMSDataSet.ApplyUpdates;
var
  Status: DBIResult;
begin
  if State <> dsBrowse then Post;
  Status := ProcessUpdates(dbiDelayedUpdPrepare);
  if Status <> DBIERR_NONE then
    if Status = DBIERR_UPDATEABORT then SysUtils.Abort
    else DbiError(Status);
end;

procedure TFDRDBMSDataSet.CommitUpdates;
begin
  Check(ProcessUpdates(dbiDelayedUpdCommit));
  Resync([]);
end;

procedure TFDRDBMSDataSet.CancelUpdates;
begin
  Cancel;
  ProcessUpdates(dbiDelayedUpdCancel);
  Resync([]);
end;

procedure TFDRDBMSDataSet.RevertRecord;
var
  Status: DBIResult;
begin
  if State in dsEditModes then Cancel;
  Status := ProcessUpdates(dbiDelayedUpdCancelCurrent);
  if not ((Status = DBIERR_NONE) or (Status = DBIERR_NOTSUPPORTED)) then
    Check(Status);
  Resync([]);
end;

function TFDRDBMSDataSet.UpdateStatus: TUpdateStatus;
var
  BufPtr: PChar;
begin
  CheckCachedUpdateMode;
  if State = dsCalcFields then
    BufPtr := CalcBuffer else
    BufPtr := ActiveBuffer;
  Result := PRecInfo(BufPtr + FRecInfoOfs).UpdateStatus;
end;

function TFDRDBMSDataSet.CachedUpdateCallBack(CBInfo: Pointer): CBRType;
const
  CBRetCode: array[TFDErrorAction] of CBRType = (cbrAbort, cbrAbort,
    cbrSkip, cbrRetry, cbrPartialAssist);
var
  UpdateAction: TFDErrorAction;
  UpdateKind: TFDUpdateRequest;
begin
  Result := cbrUSEDEF;
  try
    FInUpdateCallBack := True;
    UpdateAction := eaFail;
    UpdateKind := TFDUpdateRequest(ord(FUpdateCBBuf.eDelayUpdOpType)-1);
    try
      if Assigned(FOnUpdateRecord) then
        FOnUpdateRecord(Self, UpdateKind, UpdateAction)
      else
        if Assigned(FUpdateObject) then
        begin
          FUpdateObject.Apply(UpdateKind);
          UpdateAction := eaApplied;
        end
      else
        DbiError(FUpdateCBBuf.iErrCode);
    except
      on E: EDatabaseError do
      begin
        if E is EFDDBEngineException then
          FUpdateCBBuf.iErrCode := EFDDBEngineException(E).Errors[0].ErrorCode;
        if Assigned(FOnUpdateError) then
          FOnUpdateError(Self, E, UpdateKind, UpdateAction)
        else
        begin
          Application.HandleException(Self);
          UpdateAction := eaExitFailure;
        end;
      end;
    end;
    Result := CBRetCode[UpdateAction];
    if UpdateAction = eaExitFailure then FUpdateCBBuf.iErrCode := DBIERR_UPDATEABORT;
  except
    Application.HandleException(Self);
  end;
  FInUpdateCallBack := False;
end;

function TFDRDBMSDataSet.GetUpdateRecordSet: TUpdateRecordTypes;
begin
  if Active then
  begin
    CheckCachedUpdateMode;
    Result := TUpdateRecordTypes(Byte(GetIntProp(FHandle, curDELAYUPDDISPLAYOPT)));
  end
  else
    Result := [];
end;

procedure TFDRDBMSDataSet.SetUpdateRecordSet(RecordTypes: TUpdateRecordTypes);
begin
  CheckCachedUpdateMode;
  CheckBrowseMode;
  UpdateCursorPos;
  Check(DbiSetProp(hDbiObj(Handle), curDELAYUPDDISPLAYOPT, Longint(Byte(RecordTypes))));
  Resync([]);
end;

procedure TFDRDBMSDataSet.SetUpdateObject(Value: TDataSetUpdateObject);
begin
  if Value <> FUpdateObject then
  begin
    if Assigned(FUpdateObject) and (FUpdateObject.DataSet = Self) then
      FUpdateObject.DataSet := nil;
    FUpdateObject := Value;
    if Assigned(FUpdateObject) then
    begin
      { If another dataset already references this updateobject, then
        remove the reference }
      if Assigned(FUpdateObject.DataSet) and
        (FUpdateObject.DataSet <> Self) then
        FUpdateObject.DataSet.UpdateObject := nil;
      FUpdateObject.DataSet := Self;
    end;
  end;
end;

procedure TFDRDBMSDataSet.SetOnUpdateError(UpdateEvent: TUpdateErrorEvent);
begin
  if Active then SetupCallback(UpdateCallBackRequired);
  FOnUpdateError := UpdateEvent;
end;

function TFDRDBMSDataSet.GetUpdatesPending: Boolean;
begin
  Result := GetIntProp(FHandle, curDELAYUPDNUMUPDATES) > 0;
end;

function TFDRDBMSDataSet.YieldCallBack(CBInfo: Pointer): CBRType;
var
  AbortQuery: Boolean;
begin
  AbortQuery := False;
  if Assigned(OnServerYield) and (FCBYieldStep <> cbYieldLast) then
    OnServerYield(Self, AbortQuery);
  if AbortQuery then
    Result := cbrABORT else
    Result := cbrUSEDEF;
end;

{ TFDRDBMSDataSet }

procedure TFDRDBMSDataSet.OpenCursor(InfoQuery: Boolean);
begin
  SetDBFlag(dbfOpened, True);
  inherited OpenCursor(InfoQuery);
  SetUpdateMode(FUpdateMode);
end;

procedure TFDRDBMSDataSet.CloseCursor;
begin
  inherited CloseCursor;
  SetDBFlag(dbfOpened, False);
end;

procedure TFDRDBMSDataSet.CheckDBSessionName;
var
  S: TFDManager;
  Database: TFDConnection;
begin
;
    if Assigned(S) and not Assigned(S.DoFindDatabase(ConnectionName, Self)) then
    begin
      Database := DefaultSession.DoFindDatabase(ConnectionName, Self);
      if Assigned(Database) then Database.CheckSessionName(True);
    end;
  end;
end;

function TFDRDBMSDataSet.CheckOpen(Status: DBIResult): Boolean;
begin
  case Status of
    DBIERR_NONE:
      Result := True;
    DBIERR_NOTSUFFTABLERIGHTS:
      begin
        if not DBSession.GetPassword then DbiError(Status);
        Result := False;
      end;
  else
    DbiError(Status);
    Result := False;
  end;
end;

function TFDRDBMSDataSet.ConstraintsStored: Boolean;
begin
  Result := Constraints.Count > 0;
end;

procedure TFDRDBMSDataSet.Disconnect;
begin
  Close;
end;

function TFDRDBMSDataSet.GetDBHandle: HDBIDB;
begin
  if FDatabase <> nil then
    Result := FDatabase.Handle else
    Result := nil;
end;

function TFDRDBMSDataSet.GetDBLocale: TLocale;
begin
  if Database <> nil then
    Result := Database.Locale else
    Result := nil;
end;

function TFDRDBMSDataSet.GetDBSession: TFDManager;
begin
  if (FDatabase <> nil) then
    Result := FDatabase.Session else
;
  if Result = nil then Result := DefaultSession;
end;

function TFDRDBMSDataSet.GetProvider: IProvider;
begin
  if not Assigned(FProvIntf) then
  begin
    if Assigned(CreateProviderProc) then
      FProvIntf := CreateProviderProc(Self) else
      DatabaseError(SNoProvider);
  end;
  Result := FProvIntf;
end;

function TFDRDBMSDataSet.OpenConnection: TFDConnection;
begin
  with Sessions.List[FSessionName] do
    Result := DoOpenDatabase(FDatabasename, Self.Owner);
end;

procedure TFDRDBMSDataSet.CloseConnection(Database: TFDConnection);
begin
  if Assigned(Database) then
    Database.FDManager.CloseConnection(Database);
end;

procedure TFDRDBMSDataSet.SetDatabaseName(const Value: string);
begin
  if FDatabaseName <> Value then
  begin
    CheckInactive;
    if FDatabase <> nil then DatabaseError(SDatabaseOpen);
    FDatabaseName := Value;
    DataEvent(dePropertyChange, 0);
  end;
end;

procedure TFDRDBMSDataSet.SetDBFlag(Flag: Integer; Value: Boolean);
begin
  if Value then
  begin
    if not (Flag in FDBFlags) then
    begin
      if FDBFlags = [] then
      begin
        CheckDBSessionName;
        FDatabase := OpenConnection;
        FDatabase.FDataSets.Add(Self);
        SetLocale(FDatabase.Locale);
        if FDatabase.Temporary and (csDesigning in ComponentState) then
          FDatabase.FDManager.LoadSMClient(True);
      end;
      Include(FDBFlags, Flag);
    end;
  end else
  begin
    if Flag in FDBFlags then
    begin
      Exclude(FDBFlags, Flag);
      if FDBFlags = [] then
      begin
        SetLocale(DBLocale);
        FDatabase.FDataSets.Remove(Self);
        FDatabase.FDManager.CloseConnection(FDatabase);
        FDatabase := nil;
      end;
    end;
  end;
end;

procedure TFDRDBMSDataSet.SetSessionName(const Value: string);
begin
  CheckInactive;
  FSessionName := Value;
  DataEvent(dePropertyChange, 0);
end;

procedure TFDRDBMSDataSet.SetUpdateMode(const Value: TUpdateMode);
begin
  if (FHandle <> nil) and Database.IsSQLBased and CanModify then
    if not (TObject(FHandle) is TBtrCursor) then
      Check(DbiSetProp(hDbiObj(FHandle), curUPDLOCKMODE, Longint(Value)));
  FUpdateMode := Value;
end;

{ TFDDataMove }

constructor TFDDataMove.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FAbortOnKeyViol := True;
  FAbortOnProblem := True;
  FTransliterate := True;
  FMappings := TStringList.Create;
end;

destructor TFDDataMove.Destroy;
begin
  FMappings.Free;
  inherited Destroy;
end;

function TFDDataMove.ConvertName(const Name: string; Buffer: PChar): PChar;
begin
  if Name <> '' then
    Result := AnsiToNative(nil, Name, Buffer, 255) else
    Result := nil;
end;

procedure TFDDataMove.Execute;
type
  PFieldMap = ^TFieldMap;
  TFieldMap = array[1..1024] of Word;
var
  SourceActive, DestinationActive: Boolean;
  BatchMode: TFDDataMoveMode;
  I: Integer;
  FieldCount: Word;
  FieldMap: PFieldMap;
  DestName, SourceName: string;
  SKeyViolName, SProblemName, SChangedName: DBITBLNAME;

  procedure GetMappingNames;
  var
    P: Integer;
    Mapping: string;
  begin
    Mapping := FMappings[I];
    P := Pos('=', Mapping);
    if P > 0 then
    begin
      DestName := Copy(Mapping, 1, P - 1);
      SourceName := Copy(Mapping, P + 1, 255);
    end else
    begin
      DestName := Mapping;
      SourceName := Mapping;
    end;
  end;

begin
  if (Destination = nil) or (Source = nil) or (Destination = Source) then
    DatabaseError(SInvalidBatchMove);
  SourceActive := Source.Active;
  DestinationActive := Destination.Active;
  FieldCount := 0;
  FieldMap := nil;
  try
    Source.DisableControls;
    Destination.DisableControls;
    Source.Open;
    Source.CheckBrowseMode;
    Source.UpdateCursorPos;
    BatchMode := FMode;
    if BatchMode = dmAlwaysInsert then
    begin
      Destination.Close;
      if FMappings.Count = 0 then
        Destination.FieldDefs := Source.FieldDefs
      else
      begin
        Destination.FieldDefs.Clear;
        for I := 0 to FMappings.Count - 1 do
        begin
          GetMappingNames;
          with Source.FieldDefs.Find(SourceName) do
            Destination.FieldDefs.Add(DestName, DataType, Size, Required);
        end;
      end;
      Destination.IndexDefs.Clear;
      Destination.CreateTable;
      BatchMode := dmAppend;
    end;
    Destination.Open;
    Destination.CheckBrowseMode;
    if FMappings.Count <> 0 then
    begin
      FieldCount := Destination.FieldDefs.Count;
      FieldMap := AllocMem(FieldCount * SizeOf(Word));
      for I := 0 to FMappings.Count - 1 do
      begin
        GetMappingNames;
        FieldMap^[Destination.FieldDefs.Find(DestName).FieldNo] :=
          Source.FieldDefs.Find(SourceName).FieldNo;
      end;
    end;
    if FRecordCount > 0 then
    begin
      Source.UpdateCursorPos;
      FMovedCount := FRecordCount;
    end else
    begin
      Check(DbiSetToBegin(Source.Handle));
      FMovedCount := MaxLongint;
    end;
    Source.CursorPosChanged;
    try
      if CommitCount > 0 then
        Check(DbiSetProp(hDBIObj(Destination.DBHandle), dbBATCHCOUNT, CommitCount));
      Check(DbiBatchMove(nil, Source.Handle, nil, Destination.Handle,
        EBATMode(BatchMode), FieldCount, PWord(FieldMap), nil, nil, 0,
        ConvertName(FKeyViolTableName, SKeyViolName),
        ConvertName(FProblemTableName, SProblemName),
        ConvertName(FChangedTableName, SChangedName),
        @FProblemCount, @FKeyViolCount, @FChangedCount,
        FAbortOnProblem, FAbortOnKeyViol, FMovedCount, FTransliterate));
    finally
      if DestinationActive then Destination.First;
    end;
  finally
    if FieldMap <> nil then FreeMem(FieldMap, FieldCount * SizeOf(Word));
    if not DestinationActive then Destination.Close;
    if not SourceActive then Source.Close;
    Destination.EnableControls;
    Source.EnableControls;
  end;
end;

procedure TFDDataMove.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if Operation = opRemove then
  begin
    if Destination = AComponent then Destination := nil;
    if Source = AComponent then Source := nil;
  end;
end;

procedure TFDDataMove.SetMappings(Value: TStrings);
begin
  FMappings.Assign(Value);
end;

procedure TFDDataMove.SetSource(Value: TFDRDBMSDataSet);
begin
  FSource := Value;
  if Value <> nil then Value.FreeNotification(Self);
end;

{ TIndexFiles }

constructor TIndexFiles.Create(AOwner: TFDTable);
begin
  inherited Create;
  FOwner := AOwner;
end;

function TIndexFiles.Add(const S: string): Integer;
begin
  with FOwner do
  begin
    if Active then OpenIndexFile(S);
    FIndexDefs.Updated := False;
  end;
  Result := inherited Add(S);
end;

procedure TIndexFiles.Clear;
var
  I: Integer;
begin
  with FOwner do
    if Active then
      for I := 0 to Count - 1 do CloseIndexFile(Strings[I]);
  inherited Clear;
end;

procedure TIndexFiles.Insert(Index: Integer; const S: string);
begin
  inherited Insert(Index, S);
  with FOwner do
  begin
    if Active then OpenIndexFile(S);
    FIndexDefs.Updated := False;
  end;
end;

procedure TIndexFiles.Delete(Index: Integer);
begin
  with FOwner do
  begin
    if Active then CloseIndexFile(Strings[Index]);
    FIndexDefs.Updated := False;
  end;
  inherited Delete(Index);
end;

{ TFDTable }

constructor TFDTable.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FIndexDefs := TIndexDefs.Create(Self);
  FMasterLink := TMasterDataLink.Create(Self);
  FMasterLink.OnMasterChange := MasterChanged;
  FMasterLink.OnMasterDisable := MasterDisabled;
  FIndexFiles := TIndexFiles.Create(Self);
end;

destructor TFDTable.Destroy;
begin
  FIndexFiles.Free;
  FMasterLink.Free;
  FIndexDefs.Free;
  inherited Destroy;
end;

function TFDTable.GetHandle(const IndexName, IndexTag: string): HDBICur;
const
  OpenModes: array[Boolean] of DbiOpenMode = (dbiReadWrite, dbiReadOnly);
  ShareModes: array[Boolean] of DbiShareMode = (dbiOpenShared, dbiOpenExcl);
var
  STableName: array[0..DBIMAXTBLNAMELEN - 1] of Char;
  SIndexName: array[0..DBIMAXTBLNAMELEN - 1] of Char;
  OpenMode: DbiOpenMode;
  RetCode: DbiResult;
  I: Integer;
  { za Btrieve }
  BTC : TBtrCursorClass;
begin
  AnsiToNative(DBLocale, FTableName, STableName, SizeOf(STableName) - 1);
  Result := nil;
  OpenMode := OpenModes[FReadOnly or ForceUpdateCallback];
  if TObject(DBHandle) is TBtrDDF then
    begin
      BTC := TBtrCursorClass(GetClass('TBtrTableCursor'));
      if BTC<>nil then
        begin
          TBtrCursor(Result) := BTC.Create(TBtrDDF(DBHandle));
          BtrCheck(TBtrCursor(Result).Open(FTableName,IndexName));
          Exit;
        end;
    end;
  while True do
  begin
    RetCode := DbiOpenTable(DBHandle, STableName, GetTableTypeName,
      PChar(IndexName), PChar(IndexTag), 0, OpenMode, ShareModes[FExclusive],
      xltField, False, nil, Result);
    if RetCode = DBIERR_TABLEREADONLY then
      OpenMode := dbiReadOnly
    else if CheckOpen(RetCode) then Break;
  end;
  if IsDBaseTable then
    for I := 0 to IndexFiles.Count - 1 do
    begin
      CharToOem(PChar(IndexFiles[I]), SIndexName);
      CheckIndexOpen(DbiOpenIndex(Result, SIndexName, 0));
    end;
end;

function TFDTable.CreateHandle: HDBICur;
var
  IndexName, IndexTag: string;
begin
  if FTableName = '' then DatabaseError(SNoTableName);
  FIndexDefs.Updated := False;
  GetIndexParams(FIndexName, FFieldsIndex, IndexName, IndexTag);
  if IsProductionIndex(IndexName) then
    Result := GetHandle(IndexName, IndexTag) else
    Result := GetHandle('', '');
end;

function TFDTable.GetLanguageDriverName: string;
const
  Names: array[TTableType] of string =
    (szPARADOX, szPARADOX, szDBASE, szASCII);
var
  TblName: DBITBLNAME;
  LdName: DBINAME;
  S, DriverName: string;
  Database: TFDConnection;
begin
  TblName[0] := #0;
  DriverName := '';
  Database := OpenConnection;
  try
    if Database.IsSQLBased then
    begin
      DriverName := DBSession.GetAliasDriverName(ConnectionName);
      FmtStr(S, ':%s:%s', [ConnectionName, TableName]);
      AnsiToNative(DBLocale, S, TblName, SizeOf(TblName) - 1);
    end
    else begin
      AnsiToNative(DBLocale, TableName, TblName, SizeOf(TblName) - 1);
      DbiFormFullName(Database.Handle, TblName, nil, TblName);
      if (TableType <> ttDefault) or
        (ExtractFileExt(TableName) = '') then
        DriverName := Names[TableType]
      else if IsDBaseTable then
        DriverName := szDBASE else
        DriverName := szPARADOX;
    end;
    if DbiGetLdName(PChar(DriverName), @TblName, @LdName) <> 0 then
      LdName := #0;
  finally
    DBSession.CloseConnection(Database);
  end;
  Result := LdName;
end;

function TFDTable.SetTempLocale(ActiveCheck: Boolean): TLocale;
var
  LName: string;
  TempLocale: TLocale;
begin
  Result := Locale;
  if not (ActiveCheck and Active) then
  begin
    LName := GetLanguageDriverName;
    if (LName <> '') and (OsLdLoadBySymbName(PChar(LName), TempLocale) = 0) then
      if TempLocale <> Locale then
        SetLocale(TempLocale) else
        OsLdUnloadObj(TempLocale);
  end;
end;

procedure TFDTable.RestoreLocale(LocaleSave: TLocale);
begin
  if (LocaleSave <> Locale) and (Locale <> nil) then
  begin
    OsLdUnloadObj(FLocale);
    SetLocale(LocaleSave);
  end;
end;

procedure TFDTable.PrepareCursor;
var
  IndexName, IndexTag: string;
begin
  GetIndexParams(FIndexName, FFieldsIndex, IndexName, IndexTag);
  if not IsProductionIndex(IndexName) then SwitchToIndex(IndexName, IndexTag);
  CheckMasterRange;
end;

procedure TFDTable.InitFieldDefs;
var
  FieldNo: Word;
  FCursor, VCursor: HDBICur;
  RequiredFields: set of 0..255;
  STableName: array[0..DBIMAXTBLNAMELEN - 1] of Char;
  FieldDesc: FLDDesc;
  ValCheckDesc: VCHKDesc;
  LocaleSave: TLocale;
  { za Btrieve }
  BtrFD : TBtrFieldDesc;
begin
  SetDBFlag(dbfFieldList, True);
  try
    if FTableName = '' then DatabaseError(SNoTableName);
    AnsiToNative(DBLocale, TableName, STableName, SizeOf(STableName) - 1);
    RequiredFields := [];
    if TObject(DBHandle) is TBtrDDF then
      begin
        TBtrDDF(DBHandle).BeginFieldList(STableName);
        try
          FieldNo := 0;
          FieldDefs.Clear;
          while TBtrDDF(DBHandle).NextFieldList(BtrFD) do
            begin
              BtrFDesc2DelphFDesc(BtrFD,FieldNo+1,FieldDesc);
              AddFieldDesc(FieldDesc, False,FieldNo + 1);
              Inc(FieldNo);
            end;
        finally
        end;
      end
    else
      begin
        LocaleSave := SetTempLocale(True);
        try
          while not CheckOpen(DbiOpenFieldList(DBHandle, STableName,
            GetTableTypeName, False, FCursor)) do {Retry};
          try
            if DbiOpenVChkList(DBHandle, STableName, GetTableTypeName,
              VCursor) = 0 then
            begin
              while DbiGetNextRecord(VCursor, dbiNoLock, @ValCheckDesc, nil) = 0 do
                if ValCheckDesc.bRequired and not ValCheckDesc.bHasDefVal then
                  Include(RequiredFields, ValCheckDesc.iFldNum - 1);
              DbiCloseCursor(VCursor);
            end;
            FieldNo := 0;
            FieldDefs.Clear;
            while DbiGetNextRecord(FCursor, dbiNoLock, @FieldDesc, nil) = 0 do
            begin
              AddFieldDesc(FieldDesc, FieldNo in RequiredFields,  FieldNo + 1);
              Inc(FieldNo);
            end;
          finally
            DbiCloseCursor(FCursor);
          end;
        finally
          RestoreLocale(LocaleSave);
        end;
      end;
  finally
    SetDBFlag(dbfFieldList, False);
  end;
end;

procedure TFDTable.DestroyHandle;
begin
  DestroyLookupCursor;
  inherited DestroyHandle;
end;

{ Index / Ranges / Keys }

procedure TFDTable.DecodeIndexDesc(const IndexDesc: IDXDesc;
  var Source, Name, Fields: string; var Options: TIndexOptions);
var
  IndexOptions: TIndexOptions;
  I: Integer;
  SSource, SName: PChar;
begin
  with IndexDesc do
  begin
    if szTagName[0] = #0 then
    begin
      SName := szName;
      Source := '';
    end
    else begin
      SSource := szName;
      SName := szTagName;
      NativeToAnsi(nil, SSource, Source);
    end;
    NativeToAnsi(Locale, SName, Name);
    Name := ExtractFileName(Name);
    Source := ExtractFileName(Source);
    IndexOptions := [];
    if bPrimary then Include(IndexOptions, ixPrimary);
    if bUnique then Include(IndexOptions, ixUnique);
    if bDescending then Include(IndexOptions, ixDescending);
    if bCaseInsensitive then Include(IndexOptions, ixCaseInsensitive);
    if bExpIdx then
    begin
      Include(IndexOptions, ixExpression);
      NativeToAnsi(Locale, szKeyExp, Fields);
    end else
    begin
      Fields := '';
      for I := 0 to iFldsInKey - 1 do
      begin
        if I <> 0 then Fields := Fields + ';';
        Fields := Fields + FieldDefs[aiKeyFld[I] - 1].Name;
      end;
    end;
    Options := IndexOptions;
  end;
end;

procedure TFDTable.EncodeIndexDesc(var IndexDesc: IDXDesc;
  const Name, Fields: string; Options: TIndexOptions);
var
  Pos: Integer;
begin
  FillChar(IndexDesc, SizeOf(IndexDesc), 0);
  with IndexDesc do
  begin
    if IsDBaseTable then
      AnsiToNative(Locale, Name, szTagName, SizeOf(szTagName) - 1)
    else
      AnsiToNative(Locale, Name, szName, SizeOf(szName) - 1);
    bPrimary := ixPrimary in Options;
    bUnique := ixUnique in Options;
    bDescending := ixDescending in Options;
    bMaintained := True;
    bCaseInsensitive := ixCaseInsensitive in Options;
    if ixExpression in Options then
    begin
      bExpIdx := True;
      AnsiToNative(Locale, Fields, szKeyExp, SizeOf(szKeyExp) - 1);
    end else
    begin
      Pos := 1;
      while (Pos <= Length(Fields)) and (iFldsInKey < DBIMAXFLDSINKEY) do
      begin
        aiKeyFld[iFldsInKey] :=
          FieldDefs.Find(ExtractFieldName(Fields, Pos)).FieldNo;
        abDescending[iFldsInKey] := bDescending;
        Inc(iFldsInKey);
      end;
    end;
  end;
end;

procedure TFDTable.AddIndex(const Name, Fields: string;
  Options: TIndexOptions);
var
  STableName: DBITBLNAME;
  IndexDesc: IDXDesc;
  LocaleSave: TLocale;
begin
  FieldDefs.Update;
  if Active then
  begin
    EncodeIndexDesc(IndexDesc, Name, Fields, Options);
    CheckBrowseMode;
    CursorPosChanged;
    if TObject(DBHandle) is TBtrDDF then
      BtrCheck(TBtrDDF(DBHandle).AddIndex(0, nil, IndexDesc,
        AnsiToNative(DBLocale, TableName, STableName, SizeOf(STableName) - 1)))
    else
      Check(DbiAddIndex(DBHandle, Handle, nil, nil, IndexDesc, nil));
  end else
  begin
    LocaleSave := SetTempLocale(False);
    try
      EncodeIndexDesc(IndexDesc, Name, Fields, Options);
    finally
      RestoreLocale(LocaleSave);
    end;
    SetDBFlag(dbfTable, True);
    try
      if TObject(DBHandle) is TBtrDDF then
        BtrCheck(TBtrDDF(DBHandle).AddIndex(0, nil, IndexDesc,
         AnsiToNative(DBLocale, TableName, STableName, SizeOf(STableName) - 1)))
      else
        Check(DbiAddIndex(DBHandle, nil, AnsiToNative(DBLocale, TableName,
          STableName, SizeOf(STableName) - 1), GetTableTypeName,
          IndexDesc, nil));
    finally
      SetDBFlag(dbfTable, False);
    end;
  end;
  FIndexDefs.Updated := False;
end;

procedure TFDTable.DeleteIndex(const Name: string);
var
  STableName: array[0..DBIMAXTBLNAMELEN - 1] of Char;
  IndexName, IndexTag: string;
begin
  if Active then
  begin
    GetIndexParams(Name, False, IndexName, IndexTag);
    CheckBrowseMode;
    if TObject(DBHandle) is TBtrDDF then
      BtrCheck(TBtrDDF(DBHandle).DeleteIndex(0,nil,IndexName,
                 StrPas(AnsiToNative(DBLocale, TableName,STableName,
                 SizeOf(STableName) - 1))))
    else
      Check(DbiDeleteIndex(DBHandle, Handle, nil, nil, PChar(IndexName),
        PChar(IndexTag), 0));
  end else
  begin
    GetIndexParams(Name, False, IndexName, IndexTag);
    SetDBFlag(dbfTable, True);
    try
      if TObject(DBHandle) is TBtrDDF then
        BtrCheck(TBtrDDF(DBHandle).DeleteIndex(0,nil,IndexName,
                 StrPas(AnsiToNative(DBLocale, TableName,STableName,
                 SizeOf(STableName) - 1))))
      else
        Check(DbiDeleteIndex(DBHandle, nil, AnsiToNative(DBLocale, TableName,
          STableName, SizeOf(STableName) - 1), GetTableTypeName,
          PChar(IndexName), PChar(IndexTag), 0));
    finally
      SetDBFlag(dbfTable, False);
    end;
  end;
  FIndexDefs.Updated := False;
end;

function TFDTable.GetIndexFieldNames: string;
begin
  if FFieldsIndex then Result := FIndexName else Result := '';
end;

function TFDTable.GetIndexName: string;
begin
  if FFieldsIndex then Result := '' else Result := FIndexName;
end;

procedure TFDTable.GetIndexNames(List: TStrings);
var
  I: Integer;
begin
  UpdateIndexDefs;
  List.BeginUpdate;
  try
    List.Clear;
    for I := 0 to FIndexDefs.Count - 1 do
      with FIndexDefs[I] do
        if Name <> '' then List.Add(Name);
  finally
    List.EndUpdate;
  end;
end;

procedure TFDTable.GetIndexParams(const IndexName: string;
  FieldsIndex: Boolean; var IndexedName, IndexTag: string);
var
  I: Integer;
  IndexStr: TIndexName;
  SIndexName: array[0..127] of Char;
  SIndexTag: DBINAME;
  LocaleSave: TLocale;
begin
  SIndexName[0] := #0;
  SIndexTag[0] := #0;
  if IndexName <> '' then
  begin
    UpdateIndexDefs;
    IndexStr := IndexName;
    LocaleSave := SetTempLocale(True);
    try
      if FieldsIndex then
        if Database.FPseudoIndexes then
        begin
          for I := 1 to Length(IndexStr) do
            if IndexStr[I] = ';' then IndexStr[I] := '@';
          IndexStr := '@' + IndexStr;
        end else
          IndexStr := IndexDefs.FindIndexForFields(IndexName).Name;
      if IsDBaseTable and (UpperCase(ExtractFileExt(IndexStr)) <> '.NDX') then
      begin
        AnsiToNative(Locale, IndexStr, SIndexTag, SizeOf(SIndexTag) - 1);
        with IndexDefs do
        begin
          I := IndexOf(IndexStr);
          if I <> -1 then
            IndexStr := Items[I].Source else
            DatabaseErrorFmt(SIndexDoesNotExist, [IndexName]);
          AnsiToNative(nil, IndexStr, SIndexName, SizeOf(SIndexName) - 1);
        end;
      end else
        AnsiToNative(Locale, IndexStr, SIndexName, SizeOf(SIndexName) - 1);
    finally
      RestoreLocale(LocaleSave);
    end;
  end;
  IndexedName := SIndexName;
  IndexTag := SIndexTag;
end;

procedure TFDTable.SetIndex(const Value: string; FieldsIndex: Boolean);
var
  IndexName, IndexTag: string;
begin
  if Active then CheckBrowseMode;
  if (FIndexName <> Value) or (FFieldsIndex <> FieldsIndex) then
  begin
    if Active then
    begin
      GetIndexParams(Value, FieldsIndex, IndexName, IndexTag);
      SwitchToIndex(IndexName, IndexTag);
      CheckMasterRange;
    end;
    FIndexName := Value;
    FFieldsIndex := FieldsIndex;
    if Active then Resync([]);
  end;
end;

procedure TFDTable.SetIndexFieldNames(const Value: string);
begin
  SetIndex(Value, Value <> '');
end;

procedure TFDTable.SetIndexName(const Value: string);
begin
  SetIndex(Value, False);
end;

procedure TFDTable.SetIndexFiles(Value: TStrings);
begin
  FIndexFiles.Assign(Value);
end;

procedure TFDTable.OpenIndexFile(const IndexName: string);
var
  Buffer: array[0..DBIMAXNAMELEN - 1] of char;
begin
  CheckIndexOpen(DbiOpenIndex(Handle,
    AnsiToNative(Locale, IndexName, Buffer, SizeOf(Buffer) - 1), 0));
end;

procedure TFDTable.CloseIndexFile(const IndexFileName: string);
var
  IndexName, IndexTag: string;
  Buffer: array[0..DBIMAXNAMELEN - 1] of char;
begin
  GetIndexParams(FIndexName, FFieldsIndex, IndexName, IndexTag);
  if AnsiUpperCaseFileName(IndexName) = AnsiUpperCaseFileName(IndexFileName) then
    Self.IndexName := '';
  Check(DbiCloseIndex(Handle,
    AnsiToNative(Locale, IndexFileName, Buffer, SizeOf(Buffer) - 1), 0));
end;

procedure TFDTable.UpdateIndexDefs;
var
  Options: TIndexOptions;
  Name, Source, Fields: string;
  CursorProps: CurProps;
  Cursor: HDBICur;
  IndexBuff: PIndexDescList;
  I: Integer;
  NumIndexes: Word;
  OldLocale, CursorLocale: TLocale;
begin
  if not FIndexDefs.Updated then
  begin
    SetDBFlag(dbfIndexList, True);
    if TObject(DBHandle) is TBtrDDF then
      begin
        try
          FieldDefs.Update;
          TBtrDDF(DBHandle).BeginIndexList(TableName);
          try
            IndexDefs.Clear;
            while TBtrDDF(DBHandle).NextIndexList(Name, Fields, Options) do
              IndexDefs.Add(Name, Fields, Options);
            IndexDefs.Updated := True;
          finally
          end;
        finally
          SetDBFlag(dbfIndexList, False);
        end;
      end
    else
      begin
        try
          FieldDefs.Update;
          OldLocale := Locale;
          if Handle = nil then
          begin
            Cursor := GetHandle('', '');
            if DbiGetLdObj(Cursor, CursorLocale) = 0 then SetLocale(CursorLocale);
          end else
            Cursor := Handle;
          try
            DbiGetCursorProps(Cursor, CursorProps);
            NumIndexes := CursorProps.iIndexes;
            IndexBuff := AllocMem(NumIndexes * SizeOf(IDXDesc));
            try
              IndexDefs.Clear;
              DbiGetIndexDescs(Cursor, PIDXDesc(IndexBuff));
              for I := 0 to NumIndexes - 1 do
              begin
                DecodeIndexDesc(IndexBuff^[I], Source, Name, Fields, Options);
                with IndexDefs do
                begin
                  Add(Name, Fields, Options);
                  if Source <> '' then Items[Count - 1].Source := Source;
                end;
              end;
              IndexDefs.Updated := True;
            finally
              FreeMem(IndexBuff, NumIndexes * SizeOf(IDXDesc));
            end;
          finally
            if (Cursor <> nil) and (Cursor <> Handle) then DbiCloseCursor(Cursor);
            if Locale <> OldLocale then SetLocale(OldLocale);
          end;
        finally
          SetDBFlag(dbfIndexList, False);
        end;
      end;
  end;
end;

function TFDTable.IsProductionIndex(const IndexName: string): Boolean;
begin
  Result := True;
  if IsDBaseTable and (IndexName <> '') then
    if AnsiUpperCase(ExtractFileExt(IndexName)) = '.NDX' then
      Result := False
    else Result := AnsiUpperCaseFileName(ChangeFileExt(TableName, '')) =
      AnsiUpperCaseFileName(ChangeFileExt(IndexName, ''));
end;

function TFDTable.FindKey(const KeyValues: array of const): Boolean;
begin
  CheckBrowseMode;
  SetKeyFields(kiLookup, KeyValues);
  Result := GotoKey;
end;

procedure TFDTable.FindNearest(const KeyValues: array of const);
begin
  CheckBrowseMode;
  SetKeyFields(kiLookup, KeyValues);
  GotoNearest;
end;

function TFDTable.GotoKey: Boolean;
var
  KeyBuffer: PKeyBuffer;
  IndexBuffer, RecBuffer: PChar;
  UseKey: Boolean;
begin
  CheckBrowseMode;
  CursorPosChanged;
  KeyBuffer := GetKeyBuffer(kiLookup);
  IndexBuffer := AllocMem(KeySize);
  try
    RecBuffer := PChar(KeyBuffer) + SizeOf(TKeyBuffer);
    if TObject(Handle) is TBtrCursor then
      begin
        Result := TBtrCursor(Handle).GetRecordForKey(KeyBuffer^.FieldCount,
                      0,RecBuffer,nil,False) = 0;
      end
    else
      begin
        UseKey := DbiExtractKey(Handle, RecBuffer, IndexBuffer) = 0;
        if UseKey then RecBuffer := IndexBuffer;
        Result := DbiGetRecordForKey(Handle, UseKey, KeyBuffer^.FieldCount, 0,
          RecBuffer, nil) = 0;
      end;
    if Result then Resync([rmExact, rmCenter]);
  finally
    FreeMem(IndexBuffer, KeySize);
  end;
end;

procedure TFDTable.GotoNearest;
var
  SearchCond: DBISearchCond;
  KeyBuffer: PKeyBuffer;
  IndexBuffer, RecBuffer: PChar;
  UseKey: Boolean;
  { za Btrieve }
  BtrSearchC : Word;
begin
  CheckBrowseMode;
  CursorPosChanged;
  KeyBuffer := GetKeyBuffer(kiLookup);
  if TObject(Handle) is TBtrCursor then
    begin
      RecBuffer := PChar(KeyBuffer) + SizeOf(TKeyBuffer);
      if KeyBuffer^.Exclusive then
        BtrSearchC := bcGetGreat else
        BtrSearchC := bcGetGreatEq;
      BtrCheck(TBtrCursor(Handle).SetToKey(BtrSearchC,KeyBuffer^.FieldCount,
              RecBuffer,False));
      Resync([rmCenter]);
    end
  else
    begin
      if KeyBuffer^.Exclusive then
        SearchCond := keySEARCHGT else
        SearchCond := keySEARCHGEQ;
      IndexBuffer := AllocMem(KeySize);
      try
        RecBuffer := PChar(KeyBuffer) + SizeOf(TKeyBuffer);
        UseKey := DbiExtractKey(Handle, RecBuffer, IndexBuffer) = 0;
        if UseKey then RecBuffer := IndexBuffer;
        Check(DbiSetToKey(Handle, SearchCond, UseKey, KeyBuffer^.FieldCount, 0,
          RecBuffer));
        Resync([rmCenter]);
      finally
        FreeMem(IndexBuffer, KeySize);
      end;
    end;
end;

procedure TFDTable.SetKey;
begin
  SetKeyBuffer(kiLookup, True);
end;

procedure TFDTable.EditKey;
begin
  SetKeyBuffer(kiLookup, False);
end;

procedure TFDTable.ApplyRange;
begin
  CheckBrowseMode;
  if SetCursorRange then First;
end;

procedure TFDTable.CancelRange;
begin
  CheckBrowseMode;
  UpdateCursorPos;
  if ResetCursorRange then Resync([]);
end;

procedure TFDTable.SetRange(const StartValues, EndValues: array of const);
begin
  CheckBrowseMode;
  SetKeyFields(kiRangeStart, StartValues);
  SetKeyFields(kiRangeEnd, EndValues);
  ApplyRange;
end;

procedure TFDTable.SetRangeEnd;
begin
  SetKeyBuffer(kiRangeEnd, True);
end;

procedure TFDTable.SetRangeStart;
begin
  SetKeyBuffer(kiRangeStart, True);
end;

procedure TFDTable.EditRangeEnd;
begin
  SetKeyBuffer(kiRangeEnd, False);
end;

procedure TFDTable.EditRangeStart;
begin
  SetKeyBuffer(kiRangeStart, False);
end;

procedure TFDTable.UpdateRange;
begin
  SetLinkRanges(FMasterLink.Fields);
end;

function TFDTable.GetLookupCursor(const KeyFields: string;
  CaseInsensitive: Boolean): HDBICur;
var
  IndexFound, FieldsIndex: Boolean;
  KeyIndexName, IndexName, IndexTag: string;
  KeyIndex: TIndexDef;
begin
  if (KeyFields <> FLookupKeyFields) or
     (CaseInsensitive <> FLookupCaseIns) then
  begin
    DestroyLookupCursor;
    IndexFound := False;
    FieldsIndex := False;
    if Database.IsSQLBased then
    begin
      if not CaseInsensitive then
      begin
        KeyIndexName := KeyFields;
        FieldsIndex := True;
        IndexFound := True;
      end;
    end else
    begin
      KeyIndex := IndexDefs.GetIndexForFields(KeyFields, CaseInsensitive);
      if KeyIndex <> nil then
      begin
        KeyIndexName := KeyIndex.Name;
        FieldsIndex := False;
        IndexFound := True;
      end;
    end;
    if IndexFound then
    begin
      if TObject(Handle) is TBtrCursor then
        begin
          BtrCheck(TBtrCursor(Handle).CloneCursor(TBtrCursor(FLookupHandle)));
          GetIndexParams(KeyIndexName, FieldsIndex, IndexName, IndexTag);
          BtrCheck(TBtrCursor(FLookupHandle).SwitchToIndex(IndexName));
        end
      else
        begin
          Check(DbiCloneCursor(Handle, True, False, FLookupHandle));
          GetIndexParams(KeyIndexName, FieldsIndex, IndexName, IndexTag);
          Check(DbiSwitchToIndex(FLookupHandle, PChar(IndexName),
            PChar(IndexTag), 0, False));
        end;
    end;
    FLookupKeyFields := KeyFields;
    FLookupCaseIns := CaseInsensitive;
  end;
  Result := FLookupHandle;
end;

procedure TFDTable.DestroyLookupCursor;
begin
  if FLookupHandle <> nil then
  begin
    if TObject(Handle) is TBtrCursor then
      TBtrCursor(FLookupHandle).Free
    else
      DbiCloseCursor(FLookupHandle);
    FLookupHandle := nil;
    FLookupKeyFields := '';
  end;
end;

procedure TFDTable.GotoCurrent(Table: TFDTable);
begin
  CheckBrowseMode;
  Table.CheckBrowseMode;
  if (AnsiCompareText(ConnectionName, Table.ConnectionName) <> 0) or
    (AnsiCompareText(TableName, Table.TableName) <> 0) then
    DatabaseError(STableMismatch);
  Table.UpdateCursorPos;
  if TObject(Handle) is TBtrCursor then
    TBtrCursor(Handle).SetToCursor(TBtrCursor(Table.Handle))
  else
    Check(DbiSetToCursor(Handle, Table.Handle));
  Resync([rmExact, rmCenter]);
end;

{ Master / Detail }

procedure TFDTable.CheckMasterRange;
begin
  if FMasterLink.Active and (FMasterLink.Fields.Count > 0) then
  begin
    SetLinkRanges(FMasterLink.Fields);
    SetCursorRange;
  end;
end;

procedure TFDTable.MasterChanged(Sender: TObject);
begin
  CheckBrowseMode;
  UpdateRange;
  ApplyRange;
end;

procedure TFDTable.MasterDisabled(Sender: TObject);
begin
  CancelRange;
end;

function TFDTable.GetDataSource: TDataSource;
begin
  Result := FMasterLink.DataSource;
end;

procedure TFDTable.SetDataSource(Value: TDataSource);
begin
  if IsLinkedTo(Value) then DatabaseError(SCircularDataLink);
  FMasterLink.DataSource := Value;
end;

function TFDTable.GetMasterFields: string;
begin
  Result := FMasterLink.FieldNames;
end;

procedure TFDTable.SetMasterFields(const Value: string);
begin
  FMasterLink.FieldNames := Value;
end;

procedure TFDTable.DoOnNewRecord;
var
  I: Integer;
begin
  if FMasterLink.Active and (FMasterLink.Fields.Count > 0) then
    for I := 0 to FMasterLink.Fields.Count - 1 do
      IndexFields[I] := TField(FMasterLink.Fields[I]);
  inherited DoOnNewRecord;
end;

{ Table Manipulation }

function TFDTable.BatchMove(ASource: TFDRDBMSDataSet; AMode: TFDDataMoveMode): Longint;
begin
  with TFDDataMove.Create(nil) do
  try
    Destination := Self;
    Source := ASource;
    Mode := AMode;
    Execute;
    Result := MovedCount;
  finally
    Free;
  end;
end;

procedure TFDTable.CreateTable;
var
  I: Integer;
  FieldDescs: PFLDDesc;
  ValCheckPtr: PVCHKDesc;
  DriverTypeName: DBINAME;
  TableDesc: CRTblDesc;
  LName: string;
  TempLocale, OldLocale: TLocale;
  SQLLName: DBIName;
  PSQLLName: PChar;
  LvlFldDesc: FLDDesc;
  Level: DBINAME;

  function GetStandardLanguageDriver: string;
  var
    DriverName: string;
    Buffer: array[0..DBIMAXNAMELEN - 1] of char;
  begin
    if not Database.IsSQLBased then
    begin
      DriverName := GetTableTypeName;
      if DriverName = '' then
        if IsDBaseTable then
          DriverName := szDBASE else
          DriverName := szPARADOX;
      if DbiGetLdName(PChar(DriverName), nil, Buffer) = 0 then
        Result := Buffer;
    end
    else Result := '';
  end;

begin
  CheckInactive;
  if FieldDefs.Count = 0 then
    for I := 0 to FieldCount - 1 do
      with Fields[I] do
        if FieldKind = fkData then
          FieldDefs.Add(FieldName, DataType, Size, Required);
  FieldDescs := nil;
  FillChar(TableDesc, SizeOf(TableDesc), 0);
  with TableDesc do
  begin
    SetDBFlag(dbfTable, True);
    try
      AnsiToNative(Locale, TableName, szTblName, SizeOf(szTblName) - 1);
      if GetTableTypeName <> nil then
        StrCopy(szTblType, GetTableTypeName);
      iFldCount := FieldDefs.Count;
      FieldDescs := AllocMem(iFldCount * SizeOf(FLDDesc));
      TempLocale := nil;
      LName := GetStandardLanguageDriver;
      OldLocale := Locale;
      if (LName <> '') and (OsLdLoadBySymbName(PChar(LName), TempLocale) = 0) then
        SetLocale(TempLocale);
      try
        for I := 0 to FieldDefs.Count - 1 do
          with FieldDefs[I] do
          begin
            EncodeFieldDesc(PFieldDescList(FieldDescs)^[I], Name,
              DataType, Size);
            if (DataType = ftBCD) and (Precision > 0) then
              PFieldDescList(FieldDescs)^[I].iUnits1 := Precision;
            if Required then Inc(iValChkCount);
          end;
      finally
        if TempLocale <> nil then
        begin
          OsLdUnloadObj(TempLocale);
          SetLocale(OldLocale);
        end;
      end;
      pFldDesc := AllocMem(iFldCount * SizeOf(FLDDesc));
      PSQLLName := nil;
      if Database.IsSQLBased then
        if DbiGetLdNameFromDB(DBHandle, nil, SQLLName) = 0 then
          PSQLLName := SQLLName;
      Check(DbiTranslateRecordStructure(nil, iFldCount, FieldDescs,
        GetDriverTypeName(DriverTypeName), PSQLLName, pFLDDesc, False));
      iIdxCount := IndexDefs.Count;
      pIdxDesc := AllocMem(iIdxCount * SizeOf(IDXDesc));
      for I := 0 to IndexDefs.Count - 1 do
        with IndexDefs[I] do
          EncodeIndexDesc(PIndexDescList(pIdxDesc)^[I], Name, Fields,
            Options);
      if iValChkCount <> 0 then
      begin
        pVChkDesc := AllocMem(iValChkCount * SizeOf(VCHKDesc));
        ValCheckPtr := pVChkDesc;
        for I := 0 to FieldDefs.Count - 1 do
          if FieldDefs[I].Required then
          begin
            ValCheckPtr^.iFldNum := I + 1;
            ValCheckPtr^.bRequired := True;
            Inc(ValCheckPtr);
          end;
      end;

      if FTableLevel > 0 then
      with TableDesc do
      begin
        iOptParams := 1;
        StrCopy(@Level, PChar(IntToStr(FTableLevel)));
        pOptData := @Level;
        StrCopy(LvlFldDesc.szName, szCFGDRVLEVEL);
        LvlFldDesc.iLen := StrLen(Level);
        LvlFldDesc.iOffset := 0;
        pfldOptParams :=  @LvlFldDesc;
      end;
      Check(DbiCreateTable(DBHandle, True, TableDesc));
    finally
      if pVChkDesc <> nil then FreeMem(pVChkDesc, iValChkCount * SizeOf(VCHKDesc));
      if pIdxDesc <> nil then FreeMem(pIdxDesc, iIdxCount * SizeOf(IDXDesc));
      if pFldDesc <> nil then FreeMem(pFldDesc, iFldCount * SizeOf(FLDDesc));
      if FieldDescs <> nil then FreeMem(FieldDescs, iFldCount * SizeOf(FLDDesc));
      SetDBFlag(dbfTable, False);
    end;
  end;
end;

procedure TFDTable.DeleteTable;
var
  STableName: array[0..DBIMAXTBLNAMELEN - 1] of Char;
begin
  CheckInactive;
  SetDBFlag(dbfTable, True);
  try
    Check(DbiDeleteTable(DBHandle, AnsiToNative(DBLocale, TableName,
      STableName, SizeOf(STableName) - 1), GetTableTypeName));
  finally
    SetDBFlag(dbfTable, False);
  end;
end;

procedure TFDTable.EmptyTable;
var
  STableName: array[0..DBIMAXTBLNAMELEN - 1] of Char;
begin
  if Active then
  begin
    CheckBrowseMode;
    Check(DbiEmptyTable(DBHandle, Handle, nil, nil));
    ClearBuffers;
    DataEvent(deDataSetChange, 0);
  end else
  begin
    SetDBFlag(dbfTable, True);
    try
      Check(DbiEmptyTable(DBHandle, nil, AnsiToNative(DBLocale, TableName,
        STableName, SizeOf(STableName) - 1), GetTableTypeName));
    finally
      SetDBFlag(dbfTable, False);
    end;
  end;
end;

procedure TFDTable.LockTable(LockType: TLockType);
begin
  SetTableLock(LockType, True);
end;

procedure TFDTable.SetTableLock(LockType: TLockType; Lock: Boolean);
var
  L: DBILockType;
begin
  CheckActive;
  if LockType = ltReadLock then L := dbiREADLOCK else L := dbiWRITELOCK;
  if Lock then
    Check(DbiAcqTableLock(Handle, L)) else
    Check(DbiRelTableLock(Handle, False, L));
end;

procedure TFDTable.UnlockTable(LockType: TLockType);
begin
  SetTableLock(LockType, False);
end;

procedure TFDTable.RenameTable(const NewTableName: string);
var
  SCurTableName: array[0..DBIMAXTBLNAMELEN - 1] of Char;
  SNewTableName: array[0..DBIMAXTBLNAMELEN - 1] of Char;
begin
  CheckInactive;
  SetDBFlag(dbfTable, True);
  try
    Check(DbiRenameTable(DBHandle, AnsiToNative(DBLocale, TableName,
      SCurTableName, SizeOf(SCurTableName) - 1), GetTableTypeName,
      AnsiToNative(DBLocale, NewTableName, SNewTableName,
      SizeOf(SNewTableName) - 1)));
  finally
    SetDBFlag(dbfTable, False);
  end;
  TableName := NewTableName;
end;

procedure TFDTable.EncodeFieldDesc(var FieldDesc: FLDDesc;
  const Name: string; DataType: TFieldType; Size: Word);
begin
  with FieldDesc do
  begin
    AnsiToNative(Locale, Name, szName, SizeOf(szName) - 1);
    iFldType := FldTypeMap[DataType];
    iSubType := FldSubTypeMap[DataType];
    case DataType of
      ftString, ftBytes, ftVarBytes, ftBlob, ftMemo, ftGraphic,
      ftFmtMemo, ftParadoxOle, ftDBaseOle, ftTypedBinary:
        iUnits1 := Size;
      ftBCD:
        begin
          iUnits1 := 32;
          iUnits2 := Size;
        end;
    end;
  end;
end;

procedure TFDTable.DataEvent(Event: TDataEvent; Info: Longint);
begin
  if Event = dePropertyChange then FIndexDefs.Updated := False;
  inherited DataEvent(Event, Info);
end;

{ Informational & Property }

function TFDTable.GetCanModify: Boolean;
begin
  Result := inherited GetCanModify and not ReadOnly;
end;

function TFDTable.GetDriverTypeName(Buffer: PChar): PChar;
var
  Length: Word;
begin
  Result := Buffer;
  if TObject(DBHandle) is TBtrDDF THEN
    StrPCopy(Result,'BTRIEVE')
  else
    begin
      Check(DbiGetProp(HDBIOBJ(DBHandle), dbDATABASETYPE, Buffer,
        SizeOf(DBINAME), Length));
      if StrIComp(Buffer, szCFGDBSTANDARD) = 0 then
      begin
        Result := GetTableTypeName;
        if Result <> nil then Result := StrCopy(Buffer, Result);
      end;
    end;
end;

function TFDTable.GetTableTypeName: PChar;
const
  Names: array[TTableType] of PChar =
    (szPARADOX, szPARADOX, szDBASE, szASCII);
  BtrName : PChar = 'BTRIEVE';
var
  TableType: TTableType;
  Extension: string;
begin
  Result := nil;
    if not Database.IsSQLBased then
  begin
    if TObject(DBHandle) is TBtrDDF THEN
      Result := BtrName
    else
      begin
        TableType := FTableType;
        if TableType = ttDefault then
        begin
          Extension := ExtractFileExt(FTableName);
          if CompareText(Extension, '.DBF') = 0 then TableType := ttDBase;
          if CompareText(Extension, '.TXT') = 0 then TableType := ttASCII;
        end;
        Result := Names[TableType];
      end;
  end;
end;

function TFDTable.GetTableLevel: Integer;
begin
  if Handle <> nil then
    Result := GetIntProp(Handle, curTABLELEVEL) else
    Result := FTableLevel;
end;

function TFDTable.IsDBaseTable: Boolean;
begin
  Result := (FTableType = ttDBase) or
    (CompareText(ExtractFileExt(TableName), '.DBF') = 0);
end;

procedure TFDTable.SetExclusive(Value: Boolean);
begin
  CheckInactive;
  FExclusive := Value;
end;

procedure TFDTable.SetReadOnly(Value: Boolean);
begin
  CheckInactive;
  FReadOnly := Value;
end;

procedure TFDTable.SetTableName(const Value: TFileName);
begin
  CheckInactive;
  if not (csReading in ComponentState) and
    (FTableName <> Value) then IndexFiles.Clear;
  FTableName := Value;
  DataEvent(dePropertyChange, 0);
end;

procedure TFDTable.SetTableType(Value: TTableType);
begin
  CheckInactive;
  FTableType := Value;
end;

{ TFDParams }

constructor TFDParams.Create;
begin
  FItems := TList.Create;
end;

destructor TFDParams.Destroy;
begin
  Clear;
  FItems.Free;
  inherited Destroy;
end;

procedure TFDParams.Assign(Source: TPersistent);
var
  I: Integer;
begin
  if Source is TFDParams then
  begin
    Clear;
    for I := 0 to TFDParams(Source).Count - 1 do
      with TFDParam.Create(Self, ptUnknown) do
        Assign(TFDParams(Source)[I]);
  end
  else inherited Assign(Source);
end;

procedure TFDParams.AssignTo(Dest: TPersistent);
begin
  if Dest is TFDParams then TFDParams(Dest).Assign(Self)
  else inherited AssignTo(Dest);
end;

procedure TFDParams.AssignValues(Value: TFDParams);
var
  I, J: Integer;
begin
  for I := 0 to Count - 1 do
    for J := 0 to Value.Count - 1 do
      if Items[I].Name = Value[J].Name then
      begin
        Items[I].Assign(Value[J]);
        Break;
      end;
end;

procedure TFDParams.AddParam(Value: TFDParam);
begin
  FItems.Add(Value);
  Value.FParamList := Self;
end;

procedure TFDParams.RemoveParam(Value: TFDParam);
begin
  FItems.Remove(Value);
  Value.FParamList := nil;
end;

function TFDParams.CreateParam(FldType: TFieldType; const ParamName: string;
  ParamType: TParamType): TFDParam;
begin
  Result := TFDParam.Create(Self, ParamType);
  with Result do
  begin
    Name := ParamName;
    DataType :=  FldType;
  end;
end;

function TFDParams.Count: Integer;
begin
  Result := FItems.Count;
end;

function TFDParams.IsEqual(Value: TFDParams): Boolean;
var
  I: Integer;
begin
  Result := Count = Value.Count;
  if Result then
    for I := 0 to Count - 1 do
    begin
      Result := Items[I].IsEqual(Value.Items[I]);
      if not Result then Break;
    end
end;

procedure TFDParams.Clear;
begin
  while FItems.Count > 0 do TFDParam(FItems.Last).Free;
end;

function TFDParams.GetParam(Index: Word): TFDParam;
begin
  Result := ParamByName(TFDParam(FItems[Index]).Name);
end;

function TFDParams.ParamByName(const Value: string): TFDParam;
var
  I: Integer;
begin
  for I := 0 to FItems.Count - 1 do
  begin
    Result := FItems[I];
    if AnsiCompareText(Result.Name, Value) = 0 then Exit;
  end;
  DatabaseErrorFmt(SParameterNotFound, [Value]);
  Result := nil;
end;

procedure TFDParams.DefineProperties(Filer: TFiler);

  function WriteData: Boolean;
  begin
    if Filer.Ancestor <> nil then
      Result := not IsEqual(TFDParams(Filer.Ancestor)) else
      Result := Count > 0;
  end;
  
begin
  inherited DefineProperties(Filer);
  Filer.DefineBinaryProperty('Data', ReadBinaryData, WriteBinaryData,
    WriteData);
end;

procedure TFDParams.ReadBinaryData(Stream: TStream);
var
  I, Temp, NumItems: Integer;
  Buffer: array[0..2047] of Char;
  TempStr: string;
  Version: Word;
begin
  Clear;
  with Stream do
  begin
    ReadBuffer(Version, SizeOf(Version));
    if Version > 2 then DatabaseError(SInvalidVersion);
    NumItems := 0;
    if Version = 2 then
      ReadBuffer(NumItems, SizeOf(NumItems)) else
      ReadBuffer(NumItems, 2);
    for I := 0 to NumItems - 1 do
      with TFDParam.Create(Self, ptUnknown) do
      begin
        Temp := 0;
        if Version = 2 then
          ReadBuffer(Temp, SizeOf(Temp)) else
          ReadBuffer(Temp, 1);
        SetLength(TempStr, Temp);
        ReadBuffer(PChar(TempStr)^, Temp);
        Name := TempStr;
        ReadBuffer(FParamType, SizeOf(FParamType));
        ReadBuffer(FDataType, SizeOf(FDataType));
        if DataType <> ftUnknown then
        begin
          Temp := 0;
          if Version = 2 then
            ReadBuffer(Temp, SizeOf(Temp)) else
            ReadBuffer(Temp, 2);
          ReadBuffer(Buffer, Temp);
          if DataType in [ftBlob, ftGraphic..ftDBaseOLE] then
            SetBlobData(@Buffer, Temp) else
            SetData(@Buffer);
        end;
        ReadBuffer(FNull, SizeOf(FNull));
        ReadBuffer(FBound, SizeOf(FBound));
      end;
  end;
end;

procedure TFDParams.WriteBinaryData(Stream: TStream);
var
  I: Integer;
  Temp: SmallInt;
  Version: Word;
  Buffer: array[0..2047] of Char;
begin
  with Stream do
  begin
    Version := GetVersion;
    WriteBuffer(Version, SizeOf(Version));
    Temp := Count;
    WriteBuffer(Temp, SizeOf(Temp));
    for I := 0 to Count - 1 do
      with Items[I] do
      begin
        Temp := Length(FName);
        WriteBuffer(Temp, 1);
        WriteBuffer(PChar(FName)^, Length(FName));
        WriteBuffer(FParamType, SizeOf(FParamType));
        WriteBuffer(FDataType, SizeOf(FDataType));
        if (DataType <> ftUnknown) then
        begin
          if GetDataSize > SizeOf(Buffer) then
            DatabaseErrorFmt(SParamTooBig, [Name, SizeOf(Buffer)]);
          Temp := GetDataSize;
          GetData(@Buffer);
          WriteBuffer(Temp, SizeOf(Temp));
          WriteBuffer(Buffer, Temp);
        end;
        WriteBuffer(FNull, SizeOf(FNull));
        WriteBuffer(FBound, SizeOf(FBound));
      end;
  end;
end;

function TFDParams.GetVersion: Word;
begin
  Result := 1;
end;

function TFDParams.GetParamValue(const ParamName: string): Variant;
var
  I: Integer;
  Params: TList;
begin
  if Pos(';', ParamName) <> 0 then
  begin
    Params := TList.Create;
    try
      GetParamList(Params, ParamName);
      Result := VarArrayCreate([0, Params.Count - 1], varVariant);
      for I := 0 to Params.Count - 1 do
        Result[I] := TFDParam(Params[I]).Value;
    finally
      Params.Free;
    end;
  end else
    Result := ParamByName(ParamName).Value
end;

procedure TFDParams.SetParamValue(const ParamName: string;
  const Value: Variant);
var
  I: Integer;
  Params: TList;
begin
  if Pos(';', ParamName) <> 0 then
  begin
    Params := TList.Create;
    try
      GetParamList(Params, ParamName);
      for I := 0 to Params.Count - 1 do
        TFDParam(Params[I]).Value := Value[I];
    finally
      Params.Free;
    end;
  end else
    ParamByName(ParamName).Value := Value;
end;

procedure TFDParams.GetParamList(List: TList; const ParamNames: string);
var
  Pos: Integer;
begin
  Pos := 1;
  while Pos <= Length(ParamNames) do
    List.Add(ParamByName(ExtractFieldName(ParamNames, Pos)));
end;

{ TFDParam }

constructor TFDParam.Create(AParamList: TFDParams; AParamType: TParamType);
begin
  if AParamList <> nil then AParamList.AddParam(Self);
  ParamType := AParamType;
  DataType := ftUnknown;
  FBound := False;
end;

destructor TFDParam.Destroy;
begin
  if FParamList <> nil then FParamList.RemoveParam(Self);
end;

function TFDParam.IsEqual(Value: TFDParam): Boolean;
begin
  Result := (VarType(FData) = VarType(Value.FData)) and
    (FData = Value.FData) and (Name = Value.Name) and
    (DataType = Value.DataType) and (IsNull = Value.IsNull) and
    (Bound = Value.Bound) and (ParamType = Value.ParamType);
end;

procedure TFDParam.SetDataType(Value: TFieldType);
begin
  FData := 0;
  FDataType := Value;
end;

function TFDParam.GetDataSize: Integer;
begin
  case DataType of
    ftString, ftMemo: Result := Length(FData) + 1;
    ftBoolean: Result := SizeOf(WordBool);
    ftBCD: Result := SizeOf(FMTBcd);
    ftDateTime,
    ftCurrency,
    ftFloat: Result := SizeOf(Double);
    ftTime,
    ftDate,
    ftAutoInc,
    ftInteger: Result := SizeOf(Integer);
    ftSmallint: Result := SizeOf(SmallInt);
    ftWord: Result := SizeOf(Word);
    ftBlob, ftGraphic..ftDBaseOLE: Result := Length(FData);
    ftCursor: Result := 0;
  else
    if DataType = ftUnknown then
      DatabaseErrorFmt(SFieldUndefinedType, [Name]) else
      DatabaseErrorFmt(SFieldUnsupportedType, [Name]);
    Result := 0;
  end;
end;

function TFDParam.RecBufDataSize: Integer;
begin
  if ((DataType = ftString) and (Length(FData) > 255)) or
     (DataType in [ftBlob..ftDBaseOLE]) then
    Result := SizeOf(BlobParamDesc) else
    Result := GetDataSize;
end;

procedure TFDParam.RecBufGetData(Buffer: Pointer; Locale: TLocale);

  function GetNativeStr: string;
  begin
    if Locale <> nil then
    begin
      SetLength(FNativeStr, Length(FData));
      AnsiToNativeBuf(Locale, PChar(string(FData)),
        PChar(string(FNativeStr)), Length(FData));
      Result := FNativeStr;
    end else
      Result := FData;
  end;

begin
  if (DataType = ftString) or (DataType = ftMemo)  then
  begin
    if (Length(FData) > 255) or (DataType = ftMemo) then
    begin
      BlobParamDesc(Buffer^).ulBlobLen := Length(FData);
      BlobParamDesc(Buffer^).pBlobBuffer := PChar(GetNativeStr);
    end else
    begin
      if (Locale <> nil) then
        AnsiToNativeBuf(Locale, PChar(string(FData)), Buffer, Length(FData) + 1) else
        GetData(Buffer);
    end;
  end
  else if (DataType in [ftBlob..ftDBaseOLE]) then
  begin
    with BlobParamDesc(Buffer^) do
    begin
      ulBlobLen := Length(FData);
      pBlobBuffer := PChar(string(FData));
    end;
  end else
    GetData(Buffer);
end;

procedure TFDParam.GetData(Buffer: Pointer);
begin
  case DataType of
    ftUnknown: DatabaseErrorFmt(SFieldUndefinedType, [Name]);
    ftString, ftMemo: StrMove(Buffer, PChar(string(FData)), Length(FData) + 1);
    ftSmallint: SmallInt(Buffer^) := FData;
    ftWord: Word(Buffer^) := FData;
    ftAutoInc,
    ftInteger: Integer(Buffer^) := FData;
    ftTime: Integer(Buffer^) := DateTimeToTimeStamp(AsDateTime).Time;
    ftDate: Integer(Buffer^) := DateTimeToTimeStamp(AsDateTime).Date;
    ftDateTime:  Double(Buffer^) := TimeStampToMSecs(DateTimeToTimeStamp(AsDateTime));
    ftBCD: CurrToFMTBCD(AsBCD, FMTBcd(Buffer^), 32, 4);
    ftCurrency,
    ftFloat: Double(Buffer^) := FData;
    ftBoolean: WordBool(Buffer^) := FData;
    ftBlob, ftGraphic..ftTypedBinary: Move(PChar(string(FData))^, Buffer^, Length(FData));
    ftCursor: {Nothing};
  else
    DatabaseErrorFmt(SFieldUnsupportedType, [Name]);
  end;
end;

procedure TFDParam.SetBlobData(Buffer: Pointer; Size: Integer);
var
  DataStr: string;
begin
  SetLength(DataStr, Size);
  Move(Buffer^, PChar(DataStr)^, Size);
  AsBlob := DataStr;
end;

procedure TFDParam.SetData(Buffer: Pointer);
var
  Value: Currency;
  TimeStamp: TTimeStamp;
begin
  case DataType of
    ftUnknown: DatabaseErrorFmt(SFieldUndefinedType, [Name]);
    ftString: AsString := StrPas(Buffer);
    ftWord: AsWord := Word(Buffer^);
    ftSmallint: AsSmallInt := Smallint(Buffer^);
    ftInteger, ftAutoInc: AsInteger := Integer(Buffer^);
    ftTime:
      begin
        TimeStamp.Time := LongInt(Buffer^);
        TimeStamp.Date := DateDelta;
        AsTime := TimeStampToDateTime(TimeStamp);
      end;
    ftDate:
      begin
        TimeStamp.Time := 0;
        TimeStamp.Date := Integer(Buffer^);
        AsDate := TimeStampToDateTime(TimeStamp);
      end;
    ftDateTime:
      begin
        TimeStamp.Time := 0;
        TimeStamp.Date := Integer(Buffer^);
        AsDateTime := TimeStampToDateTime(MSecsToTimeStamp(Double(Buffer^)));
      end;
    ftBCD:
      begin
        FMTBCDToCurr(FMTBcd(Buffer^), Value);
        AsBCD := Value;
      end;
    ftCurrency: AsCurrency := Double(Buffer^);
    ftFloat: AsFloat := Double(Buffer^);
    ftBoolean: AsBoolean := WordBool(Buffer^);
    ftMemo: AsMemo := StrPas(Buffer);
    ftCursor: FData := 0;
  else
    DatabaseErrorFmt(SFieldUnsupportedType, [Name]);
  end;
end;

procedure TFDParam.SetText(const Value: string);
begin
  InitValue;
  if DataType = ftUnknown then DataType := ftString;
  FData := Value;
  case DataType of
    ftDateTime, ftTime, ftDate: FData := VarToDateTime(FData);
    ftBCD: FData := Currency(FData);
    ftCurrency, ftFloat: FData := Single(FData);
    ftInteger, ftSmallInt, ftWord: FData := Integer(FData);
    ftBoolean: FData := Boolean(FData);
  end;
end;

procedure TFDParam.Assign(Source: TPersistent);

  procedure LoadFromBitmap(Bitmap: TBitmap);
  var
    MS: TMemoryStream;
  begin
    MS := TMemoryStream.Create;
    try
      Bitmap.SaveToStream(MS);
      LoadFromStream(MS, ftGraphic);
    finally
      MS.Free;
    end;
  end;

  procedure LoadFromStrings(Source: TSTrings);
  begin
    AsMemo := Source.Text;
  end;

begin
  if Source is TFDParam then
    AssignParam(TFDParam(Source))
  else if Source is TField then
    AssignField(TField(Source))
  else if Source is TStrings then
    LoadFromStrings(TStrings(Source))
  else if Source is TBitmap then
    LoadFromBitmap(TBitmap(Source))
  else if (Source is TPicture) and (TPicture(Source).Graphic is TBitmap) then
    LoadFromBitmap(TBitmap(TPicture(Source).Graphic))
  else
    inherited Assign(Source);
end;

procedure TFDParam.AssignTo(Dest: TPersistent);
begin
  if Dest is TField then
    TField(Dest).Value := FData
  else
    inherited AssignTo(Dest);
end;

procedure TFDParam.AssignParam(Param: TFDParam);
begin
  if Param <> nil then
  begin
    DataType := Param.DataType;
    if Param.IsNull then Clear
    else begin
      InitValue;
      FData := Param.FData;
    end;
    FBound := Param.Bound;
    Name := Param.Name;
    if ParamType = ptUnknown then ParamType := Param.ParamType;
  end;
end;

procedure TFDParam.AssignFieldValue(Field: TField; const Value: Variant);
begin
  if Field <> nil then
  begin
    if (Field.DataType = ftMemo) and (Field.Size > 255) then
      DataType := ftString else
      DataType := Field.DataType;
    if VarIsNull(Value) then Clear
    else begin
      InitValue;
      FData := Value;
    end;
    FBound := True;
  end;
end;

procedure TFDParam.AssignField(Field: TField);
begin
  if Field <> nil then
  begin
    if (Field.DataType = ftMemo) and (Field.Size > 255) then
      DataType := ftString else
      DataType := Field.DataType;
    if Field.IsNull then Clear
    else begin
      InitValue;
      FData := Field.Value;
    end;
    FBound := True;
    Name := Field.FieldName;
  end;
end;

procedure TFDParam.Clear;
begin
  FNull := True;
  FData := 0;
  FNativeStr := '';
end;

procedure TFDParam.InitValue;
begin
  FBound := True;
  FNull := False;
end;

procedure TFDParam.SetAsBoolean(Value: Boolean);
begin
  InitValue;
  DataType := ftBoolean;
  FData := Value;
end;

function TFDParam.GetAsBoolean: Boolean;
begin
  Result := FData;
end;

procedure TFDParam.SetAsFloat(Value: Double);
begin
  InitValue;
  DataType := ftFloat;
  FData := Value;
end;

function TFDParam.GetAsFloat: Double;
begin
  Result := FData;
end;

procedure TFDParam.SetAsCurrency(Value: Double);
begin
  SetAsFloat(Value);
  FDataType := ftCurrency;
end;

procedure TFDParam.SetAsBCD(Value: Currency);
begin
  InitValue;
  FData := Value;
  FDataType := ftBCD;
end;

function TFDParam.GetAsBCD: Currency;
begin
  Result := FData;
end;

procedure TFDParam.SetAsInteger(Value: Longint);
begin
  InitValue;
  DataType := ftInteger;
  FData := Value;
end;

function TFDParam.GetAsInteger: Longint;
begin
  Result := FData;
end;

procedure TFDParam.SetAsWord(Value: LongInt);
begin
  SetAsInteger(Value);
  FDataType := ftWord;
end;

procedure TFDParam.SetAsSmallInt(Value: LongInt);
begin
  SetAsInteger(Value);
  FDataType := ftSmallint;
end;

procedure TFDParam.SetAsString(const Value: string);
begin
  InitValue;
  DataType := ftString;
  FData := Value;
end;

function TFDParam.GetAsString: string;
begin
  if not IsNull then
    case DataType of
      ftBoolean:
        if FData then Result := STextTrue
        else Result := STextFalse;
      ftDateTime, ftDate, ftTime: Result := VarFromDateTime(FData)
      else Result := FData;
    end
  else Result := ''
end;

procedure TFDParam.SetAsDate(Value: TDateTime);
begin
  InitValue;
  DataType := ftDate;
  FData := VarFromDateTime(Value);
end;

procedure TFDParam.SetAsTime(Value: TDateTime);
begin
  SetAsDate(Value);
  FDataType := ftTime;
end;

procedure TFDParam.SetAsDateTime(Value: TDateTime);
begin
  SetAsDate(Value);
  FDataType := ftDateTime;
end;

function TFDParam.GetAsDateTime: TDateTime;
begin
  if IsNull then
    Result := 0 else
    Result := VarToDateTime(FData);
end;

procedure TFDParam.SetAsVariant(Value: Variant);
begin
  InitValue;
  case VarType(Value) of
    varSmallint: DataType := ftSmallInt;
    varInteger: DataType := ftInteger;
    varCurrency: DataType := ftBCD;
    varSingle,
    varDouble: DataType := ftFloat;
    varDate: DataType := ftDateTime;
    varBoolean: DataType := ftBoolean;
    varString, varOleStr: DataType := ftString;
    else DataType := ftUnknown;
  end;
  FData := Value;
end;

function TFDParam.GetAsVariant: Variant;
begin
  Result := FData;
end;

procedure TFDParam.SetAsMemo(const Value: string);
begin
  InitValue;
  DataType := ftMemo;
  FData := Value;
end;

function TFDParam.GetAsMemo: string;
begin
  Result := FData;
end;

procedure TFDParam.SetAsBlob(Value: TBlobData);
begin
  InitValue;
  DataType := ftBlob;
  FData := Value;
end;

procedure TFDParam.LoadFromFile(const FileName: string; BlobType: TBlobType);
var
  Stream: TStream;
begin
  Stream := TFileStream.Create(FileName, fmOpenRead);
  try
    LoadFromStream(Stream, BlobType);
  finally
    Stream.Free;
  end;
end;

procedure TFDParam.LoadFromStream(Stream: TStream; BlobType: TBlobType);
var
  DataStr: string;
  Len: Integer;
begin
  with Stream do
  begin
    InitValue;
    FDataType := BlobType;
    Position := 0;
    Len := Size;
    SetLength(DataStr, Len);
    ReadBuffer(Pointer(DataStr)^, Len);
    FData := DataStr;
  end;
end;

{ TQueryDataLink }

constructor TQueryDataLink.Create(AQuery: TFDQuery);
begin
  inherited Create;
  FQuery := AQuery;
end;

procedure TQueryDataLink.ActiveChanged;
begin
  if FQuery.Active then FQuery.RefreshParams;
end;

procedure TQueryDataLink.RecordChanged(Field: TField);
begin
  if (Field = nil) and FQuery.Active then FQuery.RefreshParams;
end;

procedure TQueryDataLink.CheckBrowseMode;
begin
  if FQuery.Active then FQuery.CheckBrowseMode;
end;

{ TFDStoredProc }

constructor TFDStoredProc.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FParams := TFDParams.Create;
  FParamDesc := nil;
  FRecordBuffer := nil;
  FServerDescs := nil;
end;

destructor TFDStoredProc.Destroy;
begin
  Destroying;
  Disconnect;
  FParams.Free;
  inherited Destroy;
end;

procedure TFDStoredProc.Disconnect;
begin
  Close;
  UnPrepare;
end;

function TFDStoredProc.CreateCursor(GenHandle: Boolean): HDBICur;
begin
  if StoredProcName <> '' then
  begin
    SetPrepared(True);
    Result := GetCursor(GenHandle);
  end else
    Result := nil;
end;

function TFDStoredProc.CreateHandle: HDBICur;
begin
  Result := CreateCursor(True);
end;

function TFDStoredProc.GetCursor(GenHandle: Boolean): HDBICur;
var
  PCursor: phDBICur;
begin
  Result := nil;
  if GenHandle then PCursor := @Result
  else PCursor := nil;
  BindParams;
  Check(DbiQExec(StmtHandle, PCursor));
  GetResults;
end;

procedure TFDStoredProc.ExecProc;
begin
  CheckInActive;
  SetDBFlag(dbfExecProc, True);
  try
    CreateCursor(False);
  finally
    SetDBFlag(dbfExecProc, False);
  end;
end;

procedure TFDStoredProc.SetProcName(const Value: string);
begin
  if not (csReading in ComponentState) then
  begin
    CheckInactive;
    if Value <> FProcName then
    begin
      FProcName := Value;
      FreeStatement;
      FParams.Clear;
    end;
  end else
    FProcName := Value;
end;

procedure TFDStoredProc.SetOverLoad(Value: Word);
begin
  if not (csReading in ComponentState) then
  begin
    CheckInactive;
    if Value <> OverLoad then
    begin
      FOverLoad := Value;
      FreeStatement;
      FParams.Clear;
    end
  end else
    FOverLoad := Value;
end;

function TFDStoredProc.GetParamsCount: Word;
begin
  Result := FParams.Count;
end;

procedure TFDStoredProc.CreateParamDesc;
var
  Desc: SPParamDesc;
  Cursor: HDBICur;
  Buffer: array[0..DBIMAXSPNAMELEN] of Char;
  Name: string;
  DataType: TFieldType;
begin
  AnsiToNative(DBLocale, StoredProcName, Buffer, DBIMAXSPNAMELEN);
  if DbiOpenSPParamList(DBHandle, Buffer, False, OverLoad, Cursor) = 0 then
  try
    while DbiGetNextRecord(Cursor, dbiNOLOCK, @Desc, nil) = 0 do
      with Desc do
      begin
        NativeToAnsi(DBLocale, szName, Name);
        if (TParamType(eParamType) = ptResult) and (Name = '') then
          Name := SResultName;
        if uFldType < MAXLOGFLDTYPES then DataType := DataTypeMap[uFldType]
        else DataType := ftUnknown;
        if (uFldType = fldFLOAT) and (uSubType = fldstMONEY) then
          DataType := ftCurrency;
        FParams.CreateParam(DataType, Name, TParamType(eParamType));
      end;
    SetServerParams;
  finally
    DbiCloseCursor(Cursor);
  end;
end;

procedure TFDStoredProc.SetServerParams;
var
  I: Integer;
  DescPtr: PServerDesc;
begin
  FServerDescs := StrAlloc(Params.Count * SizeOf(TServerDesc));
  DescPtr := PServerDesc(FServerDescs);
  for I := 0 to Params.Count - 1 do
    with TFDParam(Params.FItems[I]), DescPtr^ do
    begin
      ParamName := Name;
      BindType := DataType;
      Inc(DescPtr);
    end;
end;

function TFDStoredProc.CheckServerParams: Boolean;
var
  Low, I, J: Integer;
  DescPtr: PServerDesc;
begin
  if FServerDescs = nil then
  begin
    SetServerParams;
    Result := False;
  end else
  begin
    DescPtr := PServerDesc(FServerDescs);
    Low := 0;
    for I := 0 to StrBufSize(FServerDescs) div SizeOf(TServerDesc) - 1 do
    begin
      for J := Low to Params.Count - 1 do
        with TFDParam(Params.FItems[J]), DescPtr^ do
          if Name = ParamName then
            if (DataType <> BindType) then
            begin
              Result := False;
              Exit;
            end else
            begin
              if J = Low then inc(Low);
              Break;
            end;
      Inc(DescPtr);
    end;
    Result := True;
  end;
end;

function TFDStoredProc.DescriptionsAvailable: Boolean;
var
  Cursor: HDBICur;
  Buffer: array[0..DBIMAXSPNAMELEN] of Char;
begin
  SetDBFlag(dbfProcDesc, True);
  try
    AnsiToNative(DBLocale, StoredProcName, Buffer, DBIMAXSPNAMELEN);
    Result := DbiOpenSPParamList(DBHandle, Buffer, False, OverLoad, Cursor) = 0;
    if Result then DbiCloseCursor(Cursor);
  finally
    SetDBFlag(dbfProcDesc, False);
  end;
end;

procedure TFDStoredProc.PrepareProc;
var
  I: Integer;
  ParamDescs: PSPParamDescList;
  NumBytes, Offset: Word;
  Buffer: array[0..DBIMAXSPNAMELEN] of Char;
begin
  FParamDesc := StrAlloc(FParams.Count * SizeOf(SPParamDesc));
  FillChar(FParamDesc^, StrBufSize(FParamDesc), 0);
  ParamDescs := PSPParamDescList(FParamDesc);
  NumBytes := 0;
  for I := 0 to FParams.Count - 1 do
    with Params[I] do
      if DataType = ftString then Inc(NumBytes, 255 + 2)
      else Inc(NumBytes, RecBufDataSize + 2);
  FRecordBuffer := StrAlloc(NumBytes);
  FillChar(FRecordBuffer^, NumBytes, 0);
  Offset := 0;
  for I := 0 to FParams.Count - 1 do
  begin
    with Params[I], ParamDescs[I] do
    begin
      if DataType = ftUnknown then
        DatabaseErrorFmt(SNoParameterValue, [Name]);
      if ParamType = ptUnknown then
        DatabaseErrorFmt(SNoParameterType, [Name]);
      if FBindMode = pbByName then
        AnsiToNative(Locale, Name, szName, DBIMAXNAMELEN)
      else uParamNum := I + 1;
      eParamType := STMTParamType(ParamType);
      uFldType := FldTypeMap[DataType];
      uSubType := FldSubTypeMap[DataType];
      if uFldType = fldZString then
      begin
        uLen := 255;
        iUnits1 := 255;
      end else
        uLen := RecBufDataSize;
      uOffset := Offset;
      Inc(Offset, uLen);
      uNullOffset := NumBytes - 2 * (I + 1);
      if ParamType in [ptInput, ptInputOutput] then
        SmallInt(Pointer(FRecordBuffer + NumBytes - 2 * (I + 1))^) := IndNull;
    end;
  end;
  AnsiToNative(Locale, StoredProcName, Buffer, DBIMAXSPNAMELEN);
  Check(DbiQPrepareProc(DBHandle, Buffer, FParams.Count,
    PSPParamDesc(FParamDesc), nil, FStmtHandle));
end;

procedure TFDStoredProc.GetResults;
var
  I: Integer;
  CurPtr: PChar;
  IntPtr: ^SmallInt;
  NumBytes: Word;
begin
  if FRecordBuffer <> nil then
  begin
    CurPtr := FRecordBuffer;
    NumBytes := StrBufSize(FRecordBuffer);
    for I := 0 to FParams.Count - 1 do
      with Params[I] do
      begin
        if ParamType in [ptOutput, ptInputOutput, ptResult] then
        begin
          if DataType = ftString then
            NativeToAnsiBuf(Locale, CurPtr, CurPtr, StrLen(CurPtr));
          IntPtr := Pointer(FRecordBuffer + NumBytes - 2 * (I + 1));
          if IntPtr^ = IndNull then Clear
          else if IntPtr^ = IndTrunc then DatabaseErrorFmt(STruncationError, [Name])
          else SetData(CurPtr);
        end;
        if DataType = ftString then Inc(CurPtr, 255)
        else Inc(CurPtr, RecBufDataSize);
      end;
  end;
end;

procedure TFDStoredProc.BindParams;
var
  I: Integer;
  CurPtr: PChar;
  NumBytes: Word;
  IntPtr: ^SmallInt;
  DrvName: array[0..DBIMAXNAMELEN - 1] of Char;
  DrvLocale: TLocale;
begin
  if FRecordBuffer = nil then Exit;
  if not CheckServerParams then
  begin
    SetPrepared(False);
    SetPrepared(True);
  end;
  DrvName[0] := #0;
  DrvLocale := nil;
  DbiGetProp(HDBIOBJ(StmtHandle), stmtLANGDRVNAME, @DrvName, SizeOf(DrvName), NumBytes);
  if StrLen(DrvName) > 0 then OsLdLoadBySymbName(DrvName, DrvLocale);
  try
    NumBytes := StrBufSize(FRecordBuffer);
    CurPtr := FRecordBuffer;
    for I := 0 to FParams.Count - 1 do
    begin
      with Params[I] do
      begin
        if ParamType in [ptInput, ptInputOutput] then
        begin
          RecBufGetData(CurPtr, DrvLocale);
          IntPtr := Pointer(FRecordBuffer + NumBytes - 2 * (I + 1));
          if IsNull then IntPtr^ := IndNull
          else IntPtr^ := 0;
        end;
        if (DataType = ftString) then
        begin
          Inc(CurPtr, 255);
          { FDjust param descriptor for string pseudo blobs }
          if ParamType = ptInput then
            with PSPParamDescList(FParamDesc)[I] do
            begin
              uLen := RecBufDataSize;
              iUnits1 := Length(FData);
            end
        end
        else
          Inc(CurPtr, RecBufDataSize);
      end;
    end;
    Check(DbiQSetProcParams(StmtHandle, FParams.Count,
      PSPParamDesc(FParamDesc), FRecordBuffer));
  finally
    if DrvLocale <> nil then OsLdUnloadObj(DrvLocale);
  end;
end;

procedure TFDStoredProc.SetPrepared(Value: Boolean);
begin
  if Handle <> nil then DatabaseError(SDataSetOpen);
  if Prepared <> Value then
  begin
    if Value then
      try
        if FParams.Count = 0 then CreateParamDesc
        else SetServerParams;
        if not FQueryMode then PrepareProc;
        FPrepared := True;
      except
        FreeStatement;
        raise;
      end
    else FreeStatement;
  end;
end;

procedure TFDStoredProc.Prepare;
begin
  SetDBFlag(dbfStoredProc, True);
  SetPrepared(True);
end;

procedure TFDStoredProc.UnPrepare;
begin
  SetPrepared(False);
  SetDBFlag(dbfStoredProc, False);
end;

procedure TFDStoredProc.FreeStatement;
begin
  if StmtHandle <> nil then DbiQFree(FStmtHandle);
  StrDispose(FParamDesc);
  FParamDesc := nil;
  StrDispose(FRecordBuffer);
  FRecordBuffer := nil;
  StrDispose(FServerDescs);
  FServerDescs := nil;
  FPrepared := False;
end;

procedure TFDStoredProc.SetPrepare(Value: Boolean);
begin
  if Value then Prepare
  else UnPrepare;
end;

procedure TFDStoredProc.SetDBFlag(Flag: Integer; Value: Boolean);
begin
  if not Value and (DBFlags - [Flag] = []) then SetPrepared(False);
  inherited SetDBFlag(Flag, Value);
end;

procedure TFDStoredProc.CopyParams(Value: TFDParams);
begin
  if not Prepared and (FParams.Count = 0) then
  try
    FQueryMode := True;
    Prepare;
    Value.Assign(FParams);
  finally
    UnPrepare;
    FQueryMode := False;
  end else
    Value.Assign(FParams);
end;

procedure TFDStoredProc.SetParamsList(Value: TFDParams);
begin
  CheckInactive;
  if Prepared then
  begin
    SetPrepared(False);
    FParams.Assign(Value);
    SetPrepared(True);
  end else
    FParams.Assign(Value);
end;

function TFDStoredProc.ParamByName(const Value: string): TFDParam;
begin
  Result := FParams.ParamByName(Value);
end;

{ TFDQuery }

constructor TFDQuery.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FSQL := TStringList.Create;
  TStringList(SQL).OnChange := QueryChanged;
  FParams := TFDParams.Create;
  FDataLink := TQueryDataLink.Create(Self);
  UpdateOptions.RequestLive := False;
  ParamCheck := True;
  FRowsAffected := -1;
end;

destructor TFDQuery.Destroy;
begin
  Destroying;
  Disconnect;
  SQL.Free;
  FParams.Free;
  FDataLink.Free;
  StrDispose(SQLBinary);
  inherited Destroy;
end;

procedure TFDQuery.Disconnect;
begin
  Close;
  UnPrepare;
end;

procedure TFDQuery.SetPrepare(Value: Boolean);
begin
  if Value then Prepare
  else UnPrepare;
end;

procedure TFDQuery.Prepare;
begin
  SetDBFlag(dbfPrepared, True);
  SetPrepared(True);
end;

procedure TFDQuery.UnPrepare;
begin
  SetPrepared(False);
  SetDBFlag(dbfPrepared, False);
end;

procedure TFDQuery.SetDataSource(Value: TDataSource);
begin
  if IsLinkedTo(Value) then DatabaseError(SCircularDataLink);
  FDataLink.DataSource := Value;
end;

function TFDQuery.GetDataSource: TDataSource;
begin
  Result := FDataLink.DataSource;
end;

procedure TFDQuery.SetQuery(Value: TStrings);
begin
  if SQL.Text <> Value.Text then
  begin
    Disconnect;
    SQL.BeginUpdate;
    try
      SQL.Assign(Value);
    finally
      SQL.EndUpdate;
    end;
  end;
end;

procedure TFDQuery.QueryChanged(Sender: TObject);
var
  List: TFDParams;
begin
  FText := SQL.Text;
  if not (csLoading in ComponentState) then
  begin
    Disconnect;
    StrDispose(SQLBinary);
    SQLBinary := nil;
    if ParamCheck or (csDesigning in ComponentState) then
    begin
      List := TFDParams.Create;
      try
        CreateParams(List, PChar(Text));
        List.AssignValues(FParams);
        FParams.Free;
        FParams := List;
      except
        List.Free;
      end;
    end;
    DataEvent(dePropertyChange, 0);
  end else
    CreateParams(nil, PChar(Text));
end;

procedure TFDQuery.SetParamsList(Value: TFDParams);
begin
  FParams.AssignValues(Value);
end;

function TFDQuery.GetParamsCount: Word;
begin
  Result := FParams.Count;
end;

procedure TFDQuery.DefineProperties(Filer: TFiler);
begin
  inherited DefineProperties(Filer);
  Filer.DefineBinaryProperty('Data', ReadBinaryData, WriteBinaryData, SQLBinary <> nil);
end;

procedure TFDQuery.ReadBinaryData(Stream: TStream);
begin
  SQLBinary := StrAlloc(Stream.Size);
  Stream.ReadBuffer(SQLBinary^, Stream.Size);
end;

procedure TFDQuery.WriteBinaryData(Stream: TStream);
begin
  Stream.WriteBuffer(SQLBinary^, StrBufSize(SQLBinary));
end;

procedure TFDQuery.SetPrepared(Value: Boolean);
begin
  if Handle <> nil then DatabaseError(SDataSetOpen);
  if Value <> Prepared then
  begin
    if Value then
    begin
      FRowsAffected := -1;
      FCheckRowsAffected := True;
      if Length(Text) > 1 then PrepareSQL(PChar(Text))
      else DatabaseError(SEmptySQLStatement);
    end
    else
    begin
      if FCheckRowsAffected then
        FRowsAffected := RowsAffected;
      FreeStatement;
    end;
    FPrepared := Value;
  end;
end;

procedure TFDQuery.FreeStatement;
var
  Result: DbiResult;
begin
  if StmtHandle <> nil then
  begin
    if TObject(DBHandle) is TBtrDDF then
      TBtrCursor(StmtHandle).QFree
    else
      begin
        Result := DbiQFree(FStmtHandle);
        if not (csDestroying in ComponentState) then
          Check(Result);
      end;
  end;
end;

procedure TFDQuery.SetParamsFromCursor;
var
  I: Integer;
  DataSet: TDataSet;
begin
  if FDataLink.DataSource <> nil then
  begin
    DataSet := FDataLink.DataSource.DataSet;
    if DataSet <> nil then
    begin
      DataSet.FieldDefs.Update;
      for I := 0 to FParams.Count - 1 do
        with FParams[I] do
          if not Bound then
          begin
            AssignField(DataSet.FieldByName(Name));
            Bound := False;
          end;
    end;
  end;
end;

procedure TFDQuery.RefreshParams;
var
  DataSet: TDataSet;
begin
  DisableControls;
  try
    if FDataLink.DataSource <> nil then
    begin
      DataSet := FDataLink.DataSource.DataSet;
      if DataSet <> nil then
        if DataSet.Active and (DataSet.State <> dsSetKey) then
        begin
          Close;
          Open;
        end;
    end;
  finally
    EnableControls;
  end;
end;

function TFDQuery.ParamByName(const Value: string): TFDParam;
begin
  Result := FParams.ParamByName(Value);
end;

procedure TFDQuery.CreateParams(List: TFDParams; const Value: PChar);
var
  CurPos, StartPos: PChar;
  CurChar: Char;
  Literal: Boolean;
  EmbeddedLiteral: Boolean;
  Name: string;
  Dum : string;

  function NameDelimiter: Boolean;
  begin
    Result := CurChar in [' ', ',', ';', ')', #13, #10];
  end;

  function IsLiteral: Boolean;
  begin
    Result := CurChar in ['''', '"'];
  end;

  function StripLiterals(Buffer: PChar): string;
  var
    Len: Word;
    TempBuf: PChar;

    procedure StripChar(Value: Char);
    begin
      if TempBuf^ = Value then
        StrMove(TempBuf, TempBuf + 1, Len - 1);
      if TempBuf[StrLen(TempBuf) - 1] = Value then
        TempBuf[StrLen(TempBuf) - 1] := #0;
    end;

  begin
    Len := StrLen(Buffer) + 1;
    TempBuf := AllocMem(Len);
    Result := '';
    try
      StrCopy(TempBuf, Buffer);
      StripChar('''');
      StripChar('"');
      Result := StrPas(TempBuf);
    finally
      FreeMem(TempBuf, Len);
    end;
  end;

begin
  CurPos := Value;
  Literal := False;
  EmbeddedLiteral := False;
  repeat
    CurChar := CurPos^;
    if (CurChar = ':') and not Literal and ((CurPos + 1)^ <> ':') then
    begin
      StartPos := CurPos;
      while (CurChar <> #0) and (Literal or not NameDelimiter) do
      begin
        Inc(CurPos);
        CurChar := CurPos^;
        if IsLiteral then
        begin
          Literal := Literal xor True;
          if CurPos = StartPos + 1 then EmbeddedLiteral := True;
        end;
      end;
      CurPos^ := #0;
      if EmbeddedLiteral then
      begin
        Name := StripLiterals(StartPos + 1);
        EmbeddedLiteral := False;
      end
      else Name := StrPas(StartPos + 1);
      if Assigned(List) then
        List.CreateParam(ftUnknown, Name, ptUnknown);
      CurPos^ := CurChar;
      { dolocimo znak za oznako parametra }
      if IsBtrieveDDF(FDatabaseName) or BtrAliasList.GetBtrieveAliasPath(FDataBaseName,Dum) then
//      if TObject(DBHandle) is TBtrDDF then
        begin
          StartPos^ := '@';
//          Inc(StartPos);
        end
      else
        begin
          StartPos^ := '?';
          Inc(StartPos);
          StrMove(StartPos, CurPos, StrLen(CurPos) + 1);
          CurPos := StartPos;
        end;
    end
    else if (CurChar = ':') and not Literal and ((CurPos + 1)^ = ':') then
      StrMove(CurPos, CurPos + 1, StrLen(CurPos) + 1)
    else if IsLiteral then Literal := Literal xor True;
    Inc(CurPos);
  until CurChar = #0;
end;

function TFDQuery.CreateCursor(GenHandle: Boolean): HDBICur;
begin
  if SQL.Count > 0 then
  begin
    SetPrepared(True);
    if FDataLink.DataSource <> nil then SetParamsFromCursor;
    Result := GetQueryCursor(GenHandle);
  end else
  begin
    DatabaseError(SEmptySQLStatement);
    Result := nil;
  end;
  FCheckRowsAffected := (Result = nil);
end;

function TFDQuery.CreateHandle: HDBICur;
begin
  Result := CreateCursor(True)
end;

procedure TFDQuery.ExecSQL;
begin
  CheckInActive;
  SetDBFlag(dbfExecSQL, True);
  try
    CreateCursor(False);
  finally
    SetDBFlag(dbfExecSQL, False);
  end;
end;

function TFDQuery.GetQueryCursor(GenHandle: Boolean): HDBICur;
var
  PCursor: phDBICur;
begin
  Result := nil;
  if GenHandle then PCursor := @Result
  else PCursor := nil;
  if FParams.Count > 0 then SetParams;
  if TObject(DBHandle) is TBtrDDF then
    BtrCheck(TBtrCursor(StmtHandle).QExec(PCursor))
  else
    Check(DbiQExec(StmtHandle, PCursor));
end;

procedure TFDQuery.SetParams;
var
  I: Integer;
  NumBytes: Word;
  FieldDesc: PFLDDesc;
  DescBuffer: PFieldDescList;
  RecBuffer: PChar;
  CurPtr, NullPtr: PChar;
  DrvName: DBINAME;
  DrvLocale: TLocale;
  { za Btrieve }
  NumBytes1: Word;
  RecBuffer1: PChar;
  CurPtr1: PChar;
  Param: TFDParam;
begin
  DescBuffer := AllocMem(FParams.Count * SizeOf(FLDDesc));
  FieldDesc := PFLDDesc(DescBuffer);
  NumBytes := 2;
  NumBytes1 := 0; { ???????? }
  DrvName[0] := #0;
  DrvLocale := nil;
  if not (TObject(DBHandle) is TBtrDDF) then
    begin
      DbiGetProp(HDBIOBJ(StmtHandle), stmtLANGDRVNAME, @DrvName, SizeOf(DrvName), NumBytes);
      if StrLen(DrvName) > 0 then OsLdLoadBySymbName(DrvName, DrvLocale);
    end;
  try
    if TObject(DBHandle) is TBtrDDF then
      begin
        for I := 0 to FParams.Count - 1 do
          with Params[i] do
            begin
              Inc(NumBytes, Length(Name)+1);
              Inc(NumBytes1, Length(AsString)+1);
            end;
        RecBuffer := AllocMem(NumBytes);
        RecBuffer1 := AllocMem(NumBytes1);
        CurPtr := RecBuffer;
        CurPtr1 := RecBuffer1;
        try
          for I := 0 to FParams.Count - 1 do
          begin
            Param := Params[I];
            with Param do
            begin
              CurPtr := StrEnd(StrPCopy(CurPtr,Name))+1;
              CurPtr1 := StrEnd(StrPCopy(CurPtr1,AsString))+1;
            end;
          end;
          BtrCheck(TBtrCursor(StmtHandle).QSetParams(FParams.Count,
                   NumBytes,RecBuffer,NumBytes1,RecBuffer1))
        finally
          FreeMem(RecBuffer, NumBytes);
          FreeMem(RecBuffer1, NumBytes1);
        end;
      end
    else
      begin
        for I := 0 to FParams.Count - 1 do
          Inc(NumBytes, Params[I].RecBufDataSize);
        RecBuffer := AllocMem(NumBytes);
        NullPtr := RecBuffer + NumBytes - 2;
        Smallint(Pointer(NullPtr)^) := -1;
        CurPtr := RecBuffer;
        try
          for I := 0 to FParams.Count - 1 do
            with FieldDesc^, Params[I] do
            begin
              iFldType := FldTypeMap[DataType];
              if iFldType = fldUNKNOWN then
                DatabaseErrorFmt(SNoParameterValue, [Name]);
              iFldNum := I + 1;
              iLen := RecBufDataSize;
              RecBufGetData(CurPtr, DrvLocale);
              iOffset := CurPtr - RecBuffer;
              if IsNull then
                iNullOffset := NullPtr - RecBuffer
              else if iFldType = fldZString then
                iUnits1 := Length(FData)
              else if iFldType = fldBlob then
                iSubType := FldSubTypeMap[DataType];
              Inc(CurPtr, iLen);
              Inc(FieldDesc);
            end;
          Check(DbiQSetParams(StmtHandle, FParams.Count,
            PFLDDesc(DescBuffer), RecBuffer));
        finally
          FreeMem(RecBuffer, NumBytes);
        end;
      end;
  finally
    FreeMem(DescBuffer, FParams.Count * SizeOf(FLDDesc));
    if DrvLocale <> nil then OsLdUnloadObj(DrvLocale);
  end;
end;

procedure TFDQuery.SetDBFlag(Flag: Integer; Value: Boolean);
var
  NewConnection: Boolean;
begin
  if Value then
  begin
    NewConnection := DBFlags = [];
    inherited SetDBFlag(Flag, Value);
    if not (csReading in ComponentState) and NewConnection then
      FLocal := not Database.IsSQLBased;
  end
  else begin
    if DBFlags - [Flag] = [] then SetPrepared(False);
    inherited SetDBFlag(Flag, Value);
  end;
end;

procedure TFDQuery.PrepareSQL(Value: PChar);
begin
  GetStatementHandle(Value);
  if not Local then
    if TObject(DBHandle) is TBtrDDF then
      FUniDirectional := False
    else
      Check(DBiSetProp(hDbiObj(StmtHandle), stmtUNIDIRECTIONAL, LongInt(FUniDirectional)));
end;

procedure TFDQuery.GetStatementHandle(SQLText: PChar);
const
  DataType: array[Boolean] of LongInt = (Ord(wantCanned), Ord(wantLive));
var
  { za Btrieve }
  BSC : TBtrCursorClass;
begin
  if TObject(DBHandle) is TBtrDDF then
    begin
      BSC := TBtrCursorClass(GetClass('TBtrSQLCursor'));
      if BSC<>nil then
        begin
          TBtrCursor(FStmtHandle) := BSC.Create(TBtrDDF(DBHandle));
          BtrCheck(TBtrCursor(FStmtHandle).QPrepare(SQLText,UpdateOptions.RequestLive));
          Exit;
        end;
    end;

  Check(DbiQAlloc(DBHandle, qrylangSQL, FStmtHandle));
  try
    Check(DBiSetProp(hDbiObj(StmtHandle), stmtLIVENESS,
      DataType[UpdateOptions.RequestLive and not ForceUpdateCallback]));
    if Local then
    begin
      Check(DBiSetProp(hDbiObj(StmtHandle), stmtAUXTBLS, LongInt(False)));
      if UpdateOptions.RequestLive and Constrained then
        Check(DBiSetProp(hDbiObj(StmtHandle), stmtCONSTRAINED, LongInt(True)));
      Check(DbiSetProp(hDbiObj(StmtHandle), stmtCANNEDREADONLY, LongInt(True)));
    end;
    while not CheckOpen(DbiQPrepare(FStmtHandle, SQLText)) do
      {Retry};
  except
    DbiQFree(FStmtHandle);
    FStmtHandle := nil;
    raise;
  end;
end;

function TFDQuery.GetRowsAffected: Integer;
var
  Length: Word;
begin
  if Prepared then
    if DbiGetProp(hDBIObj(StmtHandle), stmtROWCOUNT, @Result, SizeOf(Result),
      Length) <> 0 then
      Result := -1
    else
  else Result := FRowsAffected;
end;

{ TFDUpdateSQL }

constructor TFDUpdateSQL.Create(AOwner: TComponent);
var
  UpdateKind: TFDUpdateRequest;
begin
  inherited Create(AOwner);
  for UpdateKind := Low(TFDUpdateRequest) to High(TFDUpdateRequest) do
  begin
    FSQLText[UpdateKind] := TStringList.Create;
    TStringList(FSQLText[UpdateKind]).OnChange := SQLChanged;
  end;
end;

destructor TFDUpdateSQL.Destroy;
var
  UpdateKind: TFDUpdateRequest;
begin
  if Assigned(FDataSet) and (FDataSet.UpdateObject = Self) then
    FDataSet.UpdateObject := nil;
  for UpdateKind := Low(TFDUpdateRequest) to High(TFDUpdateRequest) do
    FSQLText[UpdateKind].Free;
  inherited Destroy;
end;

procedure TFDUpdateSQL.ExecSQL(UpdateKind: TFDUpdateRequest);
begin
  with Query[UpdateKind] do
  begin
    Prepare;
    ExecSQL;
    if RowsAffected <> 1 then DatabaseError(SUpdateFailed);
  end;
end;

function TFDUpdateSQL.GetQuery(UpdateKind: TFDUpdateRequest): TFDQuery;
begin
  if not Assigned(FQueries[UpdateKind]) then
  begin
    FQueries[UpdateKind] := TFDQuery.Create(Self);
    FQueries[UpdateKind].SQL.Assign(FSQLText[UpdateKind]);
    if (FDataSet is TFDRDBMSDataSet) then
    begin
;
      FQueries[UpdateKind].ConnectionName := TFDRDBMSDataSet(FDataSet).ConnectionName;
    end;
  end;
  Result := FQueries[UpdateKind];
end;

function TFDUpdateSQL.GetSQL(UpdateKind: TFDUpdateRequest): TStrings;
begin
  Result := FSQLText[UpdateKind];
end;

function TFDUpdateSQL.GetSQLIndex(Index: Integer): TStrings;
begin
  Result := FSQLText[TFDUpdateRequest(Index)];
end;

function TFDUpdateSQL.GetDataSet: TFDRDBMSDataSet;
begin
  Result := FDataSet;
end;

procedure TFDUpdateSQL.SetDataSet(ADataSet: TFDRDBMSDataSet);
begin
  FDataSet := ADataSet;
end;

procedure TFDUpdateSQL.SetSQL(UpdateKind: TFDUpdateRequest; Value: TStrings);
begin
  FSQLText[UpdateKind].Assign(Value);
end;

procedure TFDUpdateSQL.SetSQLIndex(Index: Integer; Value: TStrings);
begin
  SetSQL(TFDUpdateRequest(Index), Value);
end;

procedure TFDUpdateSQL.SQLChanged(Sender: TObject);
var
  UpdateKind: TFDUpdateRequest;
begin
  for UpdateKind := Low(TFDUpdateRequest) to High(TFDUpdateRequest) do
    if Sender = FSQLText[UpdateKind] then
    begin
      if Assigned(FQueries[UpdateKind]) then
      begin
        FQueries[UpdateKind].Params.Clear;
        FQueries[UpdateKind].SQL.Assign(FSQLText[UpdateKind]);
      end;
      Break;
    end;
end;

procedure TFDUpdateSQL.SetParams(UpdateKind: TFDUpdateRequest);
var
  I: Integer;
  Old: Boolean;
  Param: TFDParam;
  PName: string;
  Field: TField;
  Value: Variant;
begin
  if not Assigned(FDataSet) then Exit;
  with Query[UpdateKind] do
  begin
    for I := 0 to Params.Count - 1 do
    begin
      Param := Params[I];
      PName := Param.Name;
      Old := CompareText(Copy(PName, 1, 4), 'OLD_') = 0;
      if Old then System.Delete(PName, 1, 4);
      Field := FDataSet.FindField(PName);
      if not Assigned(Field) then Continue;
      if Old then Param.AssignFieldValue(Field, Field.OldValue) else
      begin
        Value := Field.NewValue;
        if VarIsEmpty(Value) then Value := Field.OldValue;
        Param.AssignFieldValue(Field, Value);
      end;
    end;
  end;
end;

procedure TFDUpdateSQL.Apply(UpdateKind: TFDUpdateRequest);
begin
  SetParams(UpdateKind);
  ExecSQL(UpdateKind);
end;

{ TFDBlobStream }

constructor TFDBlobStream.Create(Field: TBlobField; Mode: TBlobStreamMode);
var
  OpenMode: DbiOpenMode;
begin
  FMode := Mode;
  FField := Field;
  FDataSet := FField.DataSet as TFDRDBMSDataSet;
  FFieldNo := FField.FieldNo;
  if not FDataSet.GetActiveRecBuf(FBuffer) then Exit;
  if FDataSet.State = dsFilter then
    DatabaseErrorFmt(SNoFieldAccess, [FField.DisplayName]);
  if not FField.Modified then
  begin
    if Mode = bmRead then
    begin
      FCached := FDataSet.FCacheBlobs and (FBuffer = FDataSet.ActiveBuffer) and
        (FField.IsNull or (FDataSet.GetBlobData(FField, FBuffer) <> ''));
      OpenMode := dbiReadOnly;
    end else
    begin
      FDataSet.SetBlobData(FField, FBuffer, '');
      if FField.ReadOnly then DatabaseErrorFmt(SFieldReadOnly, [FField.DisplayName]);
      if not (FDataSet.State in [dsEdit, dsInsert]) then DatabaseError(SNotEditing);
      OpenMode := dbiReadWrite;
    end;
    if not FCached then
      if TObject(FDataSet.Handle) is TBtrCursor then
        BtrCheck(TBtrCursor(FDataSet.Handle).OpenBlob(FBuffer + FDataSet.FBookmarkOfs, OpenMode, FDataSet.State))
      else
        Check(DbiOpenBlob(FDataSet.Handle, FBuffer, FFieldNo, OpenMode));
  end;
  FOpened := True;
  if Mode = bmWrite then Truncate;
end;

destructor TFDBlobStream.Destroy;
begin
  if FOpened then
  begin
    if FModified then FField.Modified := True;
    if not FField.Modified and not FCached then
      if TObject(FDataSet.Handle) is TBtrCursor then
        BtrCheck(TBtrCursor(FDataSet.Handle).FreeBlob)
      else
        DbiFreeBlob(FDataSet.Handle, FBuffer, FFieldNo);
  end;
  if FModified then
  try
    FDataSet.DataEvent(deFieldChange, Longint(FField));
  except
    Application.HandleException(Self);
  end;
end;

function TFDBlobStream.Read(var Buffer; Count: Longint): Longint;
var
  Status: DBIResult;
begin
  Result := 0;
  if FOpened then
  begin
    if FCached then
    begin
      if Count > Size - FPosition then
        Result := Size - FPosition else
        Result := Count;
      if Result > 0 then
      begin
        Move(PChar(FDataSet.GetBlobData(FField, FBuffer))[FPosition], Buffer, Result);
        Inc(FPosition, Result);
      end;
    end else
    begin
    if TObject(FDataSet.Handle) is TBtrCursor then
      begin
        Status := TBtrCursor(FDataSet.Handle).GetBlob(FPosition, Count, @Buffer, Result);
        case Status of
          DBIERR_NONE, DBIERR_ENDOFBLOB:
            begin
              if FField.Transliterate then
                NativeToAnsiBuf(FDataSet.Locale, @Buffer, @Buffer, Result);
              Inc(FPosition, Result);
            end;
          DBIERR_INVALIDBLOBOFFSET:
            {Nothing};
        else
          BtrError(Status);
        end;
      end
    else
      begin
        Status := DbiGetBlob(FDataSet.Handle, FBuffer, FFieldNo, FPosition,
          Count, @Buffer, Result);
        case Status of
          DBIERR_NONE, DBIERR_ENDOFBLOB:
            begin
              if FField.Transliterate then
                NativeToAnsiBuf(FDataSet.Locale, @Buffer, @Buffer, Result);
              if FDataset.FCacheBlobs and (FBuffer = FDataSet.ActiveBuffer) and
                (FMode = bmRead) and not FField.Modified and (FPosition = FCacheSize) then
              begin
                FCacheSize := FPosition + Result;
                SetLength(FBlobData, FCacheSize);
                Move(Buffer, PChar(FBlobData)[FPosition], Result);
                if FCacheSize = Size then
                begin
                  FDataSet.SetBlobData(FField, FBuffer, FBlobData);
                  FBlobData := '';
                  FCached := True;
                  DbiFreeBlob(FDataSet.Handle, FBuffer, FFieldNo);
                end;
              end;
              Inc(FPosition, Result);
            end;
          DBIERR_INVALIDBLOBOFFSET:
            {Nothing};
        else
          DbiError(Status);
        end;
      end;
    end;
  end;
end;

function TFDBlobStream.Write(const Buffer; Count: Longint): Longint;
var
  Temp: Pointer;
begin
  Result := 0;
  if FOpened then
  begin
    if FField.Transliterate then
    begin
      GetMem(Temp, Count);
      try
        AnsiToNativeBuf(FDataSet.Locale, @Buffer, Temp, Count);
        if TObject(FDataSet.Handle) is TBtrCursor then
          BtrCheck(TBtrCursor(FDataSet.Handle).PutBlob(FPosition, Count, Temp))
        else
          Check(DbiPutBlob(FDataSet.Handle, FBuffer, FFieldNo, FPosition,
            Count, Temp));
      finally
        FreeMem(Temp, Count);
      end;
    end else
      if TObject(FDataSet.Handle) is TBtrCursor then
        BtrCheck(TBtrCursor(FDataSet.Handle).PutBlob(FPosition, Count, @Buffer))
      else
        Check(DbiPutBlob(FDataSet.Handle, FBuffer, FFieldNo, FPosition,
          Count, @Buffer));
    Inc(FPosition, Count);
    Result := Count;
    FModified := True;
    FDataSet.SetBlobData(FField, FBuffer, '');
  end;
end;

;
begin
;
    1: Inc(FPosition, Offset);
    2: FPosition := GetBlobSize + Offset;
  end;
  Result := FPosition;
end;

procedure TFDBlobStream.Truncate;
begin
  if FOpened then
  begin
    if TObject(FDataSet.Handle) is TBtrCursor then
      BtrCheck(TBtrCursor(FDataSet.Handle).TruncateBlob(FPosition))
    else
      Check(DbiTruncateBlob(FDataSet.Handle, FBuffer, FFieldNo, FPosition));
    FModified := True;
    FDataSet.SetBlobData(FField, FBuffer, '');
  end;
end;

function TFDBlobStream.GetBlobSize: Longint;
begin
  Result := 0;
  if FOpened then
    if FCached then
      Result := Length(FDataSet.GetBlobData(FField, FBuffer)) else
      if TObject(FDataSet.Handle) is TBtrCursor then
        BtrCheck(TBtrCursor(FDataSet.Handle).GetBlobSize(Result))
      else
        Check(DbiGetBlobSize(FDataSet.Handle, FBuffer, FFieldNo, Result));
end;

initialization
  if not IsLibrary then CoInitialize(nil);
  Sessions := TSessionList.Create;
  Session := TFDManager.Create(nil);
; { Do not localize }
finalization
  Sessions.Free;
  BDEInitProcs.Free;
  FreeTimer;
  if not IsLibrary then CoUninitialize;
end.
