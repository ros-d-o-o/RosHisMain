{*************************************************************************
**
**  Copyright 1997, Pervasive Software Inc. All Rights Reserved
**
*************************************************************************}
{***********************************************************************
   SQLAPI32.PAS
      This is the Pascal unit for Scalable SQL to be called by a Borland
      Delphi applications on 32-bit Windows NT and Windows 95.

************************************************************************}
unit sqlapi32;

interface
{***********************************************************************
   The following types are needed for use with 'XQLCallback'.
************************************************************************}
type
   SQL_YIELD_T = record
      iSessionID : WORD;
   end;

   BTRV_YIELD_T = record
      iOpCode           : WORD;
      bClientIDlastFour : array[ 1..4 ] of BYTE;
   end;

   BTI_CB_INFO_T = record
      typex : WORD;
      size  : WORD;
      case u: Boolean of
         False: ( sYield : SQL_YIELD_T );
         True:  ( bYield : BTRV_YIELD_T );
   end;

   BTI_CB_FUNC_PTR_T = function(
                          var bCallbackInfo : BTI_CB_INFO_T;
                          var bUserData )   : WORD;

   BTI_CB_FUNC_PTR_PTR_T = ^BTI_CB_FUNC_PTR_T;
{***********************************************************************
   SESSION MANAGEMENT PRIMITIVES
      The following primitives are required by applications which
      want to use multiple SQL logins:
         xGetSessionID
         xPutSessionID
************************************************************************}
   function xGetSessionID(
               var iSessionID : SmallInt ) : SmallInt; stdcall;

   function xPutSessionID(
               iSessionID : SmallInt ) : SmallInt; stdcall;

{***********************************************************************
   MISCELLANEOUS FUNCTIONS
      XQLCallback                    ( MS Windows )
      xShareSessionID                ( MS Windows )
      SQLGetCountDatabaseNames       ( MS Windows )
      SQLGetCountRemoteDatabaseNames ( MS Windows )
      SQLGetDatabaseNames            ( MS Windows )
      SQLGetRemoteDatabaseNames      ( MS Windows )
      SQLUnloadDBNames               ( MS Windows )
************************************************************************}
   function XQLCallback(
               iAction                   : WORD;
               iOption                   : WORD;
               fCallBackFunction         : BTI_CB_FUNC_PTR_T;
               fPreviousCallBackFunction : BTI_CB_FUNC_PTR_PTR_T;
           var bUserData;
           var bPreviousUserData         : POINTER ) : SmallInt; stdcall;

   function xShareSessionID(
               var tChangeCount : SmallInt ) : SmallInt; stdcall;

   function SQLGetCountDatabaseNames(
              var tCount : SmallInt ) : SmallInt; stdcall;

   function SQLGetCountRemoteDatabaseNames(
              var tCount : SmallInt ) : SmallInt; stdcall;

   function SQLGetDatabaseNames(
              var tBufLen  : SmallInt;
              var bDataBuf : CHAR ) : SmallInt; stdcall;

   function SQLGetRemoteDatabaseNames(
              var tBufLen  : SmallInt;
              var bDataBuf : CHAR ) : SmallInt; stdcall;

   function SQLUnloadDBNAMES(
              iReserved : SmallInt ) : SmallInt; stdcall;

{***********************************************************************
   SQL-LEVEL FUNCTIONS
      XQLCursor     XQLFetch    XQLSPUtility   XQLVersion
      XQLCompile    XQLFormat   XQLStatus      XQLConvert
      XQLDescribe   XQLFree     XQLStop        XQLValidate
      XQLExec       XQLLogin    XQLSubst       XQLMask
                    XQLLogout
***********************************************************************}
   function XQLCursor(
               var iCursorID : SmallInt ) : SmallInt; stdcall;

   function XQLCompile(
               iCursorID     : SmallInt;
           var tStatementLen : SmallInt;
           var sStatement )  : SmallInt; stdcall;

   function XQLDescribe(
               iCursorID   : SmallInt;
               tPosition   : SmallInt;
           var iDatatype   : SmallInt;
           var tSize       : SmallInt;
           var tDecPlaces  : SmallInt;
           var tDisplayLen : SmallInt;
           var tNameLen    : SmallInt;
           var sName       : CHAR ) : SmallInt; stdcall;

    function XQLExec(
                iCursorID : SmallInt ) : SmallInt; stdcall;

   function XQLFetch(
               iCursorID  : SmallInt;
               iOption    : SmallInt;
           var tBufLen    : SmallInt;
           var bDataBuf;
           var lCount     : LONGINT;
               iASCIIFlag : SmallInt;
               iSpacing   : SmallInt ) : SmallInt; stdcall;

   function XQLFormat(
               iCursorID : SmallInt;
               tPosition : SmallInt;
               tMaskLen  : SmallInt;
           var sMask   ) : SmallInt; stdcall;

   function XQLFree(
               iCursorID : SmallInt ) : SmallInt; stdcall;

   function XQLLogin(
               var sUser;
               var sPassword;
               var sDDPath;
               var sDataPath;
               var sReserved;
                   iFeaturesUsed : SmallInt ) : SmallInt; stdcall;

   function XQLLogout : SmallInt; stdcall;

   function XQLSPUtility(
               iCursorID       : SmallInt;
               iOption         : SmallInt;
           var tStatementCount : SmallInt;
           var tStatementExec  : SmallInt;
           var tBufLen         : SmallInt;
           var bDataBuf )      : SmallInt; stdcall;

   function XQLStatus(
               iCursor : SmallInt;
               iOption : SmallInt;
           var sStatBuf ) : SmallInt; stdcall;

   function XQLStop : SmallInt; stdcall;

   function XQLSubst(
               iCursorID : SmallInt;
               tCount    : SmallInt;
               tNameLen  : SmallInt;
           var sVarNames;
               tTextLen  : SmallInt;
           var sValueText ) : SmallInt; stdcall;

   function XQLVersion(
               var sVersion ) : SmallInt; stdcall;

   function XQLConvert(
               iOption  : SmallInt;
               itype    : SmallInt;
               tSize    : SmallInt;
               tDec     : SmallInt;
               tdSize   : SmallInt;
           var sValue;
           var sRetVal;
           var sMask;
               sJustify : SmallInt ) : SmallInt; stdcall;

   function XQLValidate(
               var tCount     : SmallInt;
               var sFieldName;
                   tBufLen    : SmallInt;
               var bDataBuf ) : SmallInt; stdcall;

   function XQLMask(
               iOption : SmallInt;
               itype   : SmallInt;
               tSize   : SmallInt;
               tDec    : SmallInt;
           var tLen    : SmallInt;
           var sMask ) : SmallInt; stdcall;

{***********************************************************************
   HISTORICAL RELATIONAL PRIMITIVES
      The following functions will be phased out over time.  They
      are included here to support existing applications.  New applications
      should not use these functions.

      xCompute    xOrder         xDD            xAccess
      xDescribe   xRemall        xDDAttr        xPassword
      xMovefld    xRemove        xDDModify      xSecurity
      xFetch      xReset         xDDCreate      xUser
      xField      xRestrict      xDDDrop        xChar
      xFree       xStop          xDDField       xVersion
      xInsert     xTrans         xDDFile        xStatus
      xJoin       xStore         xDDIndex       xConvert
      xLogin      xRecall        xDDPath        xValidate
      xLogout     xUpdate        xDDView        xMask
      xNew        xUpdall
***********************************************************************}
   function xCompute(
               iCursorID  : SmallInt;
           var sFldName;
               iFldtype   : SmallInt;
               tFldLen    : SmallInt;
               tDecPlaces : SmallInt;
           var tExpLen    : SmallInt;
           var sExpression ) : SmallInt; stdcall;

   function xDescribe(
               iCursorID  : SmallInt;
               iOption    : SmallInt;
           var tBufLen    : SmallInt;
               tPosition  : SmallInt;
           var tCount     : SmallInt;
           var bDataBuf ) : SmallInt; stdcall;

   function xMovefld(
               iCursorID     : SmallInt;
               tFromPosition : SmallInt;
               tToPosition   : SmallInt ) : SmallInt; stdcall;

   function xFetch(
               iCursorID    : SmallInt;
           var tBufLen      : SmallInt;
               iOption      : SmallInt;
           var lRecordCount : LONGINT;
           var lRejectCount : LONGINT;
           var bDataBuf  )  : SmallInt; stdcall;

   function xField(
               iCursorID   : SmallInt;
               iOption     : SmallInt;
               tPosition   : SmallInt;
           var tCount      : SmallInt;
           var sFldNames ) : SmallInt; stdcall;

   function xFree(
               iCursorID : SmallInt ) : SmallInt; stdcall;

   function xInsert(
               iCursorID    : SmallInt;
           var tFileCount   : SmallInt;
           var sFileNames;
           var lRecordCount : LONGINT;
           var bDataBuf )   : SmallInt; stdcall;

   function xJoin(
               iCursorID    : SmallInt;
           var sSecFile;
           var sOwner;
               iOption      : SmallInt;
               tPriFldCount : SmallInt;
           var sPriFlds;
               tSecFldCount : SmallInt;
           var sSecFlds )   : SmallInt; stdcall;

   function xLogin(
           var sUser;
           var sPassword;
           var sDDPath;
           var sDataPath;
           var sReserved;
               iFeaturesUsed : SmallInt ) : SmallInt; stdcall;

   function xLogout : SmallInt; stdcall;

   function xNew(
           var iCursorID : SmallInt;
           var sFileName;
           var sOwner;
               iOpenMode : SmallInt ) : SmallInt; stdcall;

   function xOrder(
               iCursorID : SmallInt;
               tCount    : SmallInt;
           var sOrder )  : SmallInt; stdcall;

   function xRemall(
               iCursorID    : SmallInt;
           var tFileCount   : SmallInt;
           var sFileNames;
               iOption      : SmallInt;
           var lRecordCount : LONGINT;
               lRejectCount : LONGINT ) : SmallInt; stdcall;

   function xRemove(
               iCursorID    : SmallInt;
           var tFileCount   : SmallInt;
           var sFileNames;
           var lRecordCount : LONGINT ) : SmallInt; stdcall;

   function xReset(
           var sReserved ) : SmallInt; stdcall;

   function xRestrict(
               iCursorID : SmallInt;
               iOption   : SmallInt;
           var tExpLen   : SmallInt;
           var sExpression ) : SmallInt; stdcall;

   function xStop : SmallInt; stdcall;

   function xTrans(
               iOption : SmallInt ) : SmallInt; stdcall;

   function xStore(
               iCursorID : SmallInt;
           var sViewName;
               tTextLen  : SmallInt;
           var sText )   : SmallInt; stdcall;

   function xRecall(
           var iCursorID   : SmallInt;
           var sViewName;
               tOwnerCount : SmallInt;
           var sOwner;
               iOpenMode   : SmallInt;
           var tTextLen    : SmallInt;
           var sText )     : SmallInt; stdcall;

   function xUpdate(
               iCursorID    : SmallInt;
           var tFileCount   : SmallInt;
           var sFileNames;
           var lRecordCount : LONGINT;
           var bDataBuf )   : SmallInt; stdcall;

   function xUpdall(
               iCursorID    : SmallInt;
           var tFileCount   : SmallInt;
           var sFileNames;
               iOption      : SmallInt;
           var lRecordCount : LONGINT;
           var lRejectCount : LONGINT;
               tFldCount    : SmallInt;
           var sUpdateFld;
           var sReplaceFld ) : SmallInt; stdcall;

   function xDD(
           var sPathName;
               iOption : SmallInt ) : SmallInt; stdcall;

   function xDDAttr(
                iOption    : SmallInt;
            var sFldName;
                iAttrtype  : SmallInt;
            var tBufLen    : SmallInt;
            var sAttrBuf ) : SmallInt; stdcall;

   function xDDModify(
               iOption     : SmallInt;
           var sFileName;
               iCreate    : SmallInt;
           var sPathName;
           var sOwner;
               iOwnerFlag : SmallInt;
               tFldCount  : SmallInt;
           var bFldBuf;
               tIndxCount : SmallInt;
           var bIndxBuf ) : SmallInt; stdcall;

   function xDDCreate(
               iOption           : SmallInt;
           var sFileName;
               iCreate           : SmallInt;
           var sPathName;
           var sOwner;
               iOwnerFlag        : SmallInt;
               tFldCount         : SmallInt;
           var bFldBuf;
               tIndxCount        : SmallInt;
           var bIndxBuf;
               tBufLen           : SmallInt;
           var bCreateParmsBuf ) : SmallInt; stdcall;

   function xDDDrop(
           var sName;
               itype   : SmallInt;
               iDelete : SmallInt ) : SmallInt; stdcall;

    function xDDField(
                iOption    : SmallInt;
            var tCount     : SmallInt;
            var sFldNames;
            var tBufLen    : SmallInt;
            var bDataBuf ) : SmallInt; stdcall;

   function xDDFile(
               iOption    : SmallInt;
           var tCount     : SmallInt;
           var sFileNames;
           var tBufLen    : SmallInt;
           var bDataBuf ) : SmallInt; stdcall;

   function xDDIndex(
               iOption    : SmallInt;
           var tCount     : SmallInt;
           var sIndexName;
           var tBufLen    : SmallInt;
           var bDataBuf ) : SmallInt; stdcall;

   function xDDPath(
               iOption     : SmallInt;
           var sPathName ) : SmallInt; stdcall;

   function xDDView(
           var tCount     : SmallInt;
           var sViewName;
           var tBufLen    : SmallInt;
           var bDataBuf ) : SmallInt; stdcall;

   function xAccess(
           var sMstrPswd;
           var sUser;
               iOption    : SmallInt;
               iAccRights : SmallInt;
           var sFileName;
           var tCount     : SmallInt;
           var sFldNames;
           var tBufLen    : SmallInt;
           var bDataBuf ) : SmallInt; stdcall;

   function xPassword(
           var sUser;
           var sPassword ) : SmallInt; stdcall;

   function xSecurity(
           var sMstrPswd;
               iOption : SmallInt ) : SmallInt; stdcall;

   function xUser(
           var sMstPswd;
               iOption    : SmallInt;
           var sUser;
           var sPassword;
               iFlags     : SmallInt;
           var tCount     : SmallInt;
           var tBufLen    : SmallInt;
           var bDataBuf ) : SmallInt; stdcall;

   function xChar(
               iOption : SmallInt;
               itype   : SmallInt;
           var cCharacter ) : SmallInt; stdcall;

   function xVersion(
           var sVersion ) : SmallInt; stdcall;

   function xStatus(
               iCursorID  : SmallInt;
               iOption    : SmallInt;
           var tLen       : SmallInt;
           var sStatBuf ) : SmallInt; stdcall;

   function xConvert(
               iOption  : SmallInt;
               itype    : SmallInt;
               tSize    : SmallInt;
               tDec     : SmallInt;
               tDSize   : SmallInt;
           var sValue;
           var sRetVal;
           var sMask;
               iJustify : SmallInt ) : SmallInt; stdcall;

   function xValidate(
           var tCount     : SmallInt;
           var sFieldName;
               tBufLen    : SmallInt;
           var bDataBuf ) : SmallInt; stdcall;

   function xMask(
               iOption : SmallInt;
               itype   : SmallInt;
               tSize   : SmallInt;
               iDec    : SmallInt;
           var tLen    : SmallInt;
           var sMask ) : SmallInt; stdcall;

{***********************************************************************
   PASCAL IMPLEMENTATION SECTION
************************************************************************}
implementation

{***********************************************************************
   SESSION MANAGEMENT PRIMITIVES
************************************************************************}
   function xGetSessionID(
               var iSessionID : SmallInt ) : SmallInt; stdcall;
               external 'WSSQL32.DLL' name '_xGetSessionID';

   function xPutSessionID(
               iSessionID : SmallInt ) : SmallInt; stdcall;
               external 'WSSQL32.DLL' name '_xPutSessionID';

{***********************************************************************
   MISCELLANEOUS FUNCTIONS
************************************************************************}
   function XQLCallback(
               iAction                   : WORD;
               iOption                   : WORD;
               fCallBackFunction         : BTI_CB_FUNC_PTR_T;
               fPreviousCallBackFunction : BTI_CB_FUNC_PTR_PTR_T;
           var bUserData;
           var bPreviousUserData         : POINTER ) : SmallInt; stdcall;
               external 'WSSQL32.DLL' name '_XQLCallback';

   function xShareSessionID(
               var tChangeCount : SmallInt ) : SmallInt; stdcall;
               external 'WSSQL32.DLL' name '_xShareSessionID';

   function SQLGetCountDatabaseNames(
              var tCount : SmallInt ) : SmallInt; stdcall;
              external 'WDBNM32.DLL' name 'SQLGetCountDatabaseNames';

   function SQLGetCountRemoteDatabaseNames(
              var tCount : SmallInt ) : SmallInt; stdcall;
              external 'WDBNM32.DLL' name 'SQLGetCountRemoteDatabaseNames';

   function SQLGetDatabaseNames(
              var tBufLen  : SmallInt;
              var bDataBuf : CHAR ) : SmallInt; stdcall;
              external 'WDBNM32.DLL' name 'SQLGetDatabaseNames';

   function SQLGetRemoteDatabaseNames(
              var tBufLen  : SmallInt;
              var bDataBuf : CHAR ) : SmallInt; stdcall;
              external 'WDBNM32.DLL' name 'SQLGetRemoteDatabaseNames';

   function SQLUnloadDBNAMES(
              iReserved : SmallInt ) : SmallInt; stdcall;
              external 'WDBNM32.DLL' name 'SQLUnloadDBNames';

{***********************************************************************
   SQL-LEVEL FUNCTIONS
***********************************************************************}
   function XQLCursor(
               var iCursorID : SmallInt ) : SmallInt; stdcall;
               external 'WSSQL32.DLL' name '_XQLCursor';

   function XQLCompile(
               iCursorID     : SmallInt;
           var tStatementLen : SmallInt;
           var sStatement )  : SmallInt; stdcall;
           external 'WSSQL32.DLL' name '_XQLCompile';

   function XQLDescribe(
               iCursorID   : SmallInt;
               tPosition   : SmallInt;
           var iDatatype   : SmallInt;
           var tSize       : SmallInt;
           var tDecPlaces  : SmallInt;
           var tDisplayLen : SmallInt;
           var tNameLen    : SmallInt;
           var sName       : CHAR ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'XQLDescribe';

    function XQLExec(
                iCursorID : SmallInt ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name '_XQLExec';

   function XQLFetch(
               iCursorID  : SmallInt;
               iOption    : SmallInt;
           var tBufLen    : SmallInt;
           var bDataBuf;
           var lCount     : LONGINT;
               iASCIIFlag : SmallInt;
               iSpacing   : SmallInt ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name '_XQLFetch';

   function XQLFormat(
               iCursorID : SmallInt;
               tPosition : SmallInt;
               tMaskLen  : SmallInt;
           var sMask   ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name '_XQLFormat';

   function XQLFree(
               iCursorID : SmallInt ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name '_XQLFree';

   function XQLLogin(
               var sUser;
               var sPassword;
               var sDDPath;
               var sDataPath;
               var sReserved;
                   iFeaturesUsed : SmallInt ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name '_XQLLogin';

   function XQLLogout : SmallInt; stdcall;
           external 'WSSQL32.DLL' name '_XQLLogout';

   function XQLSPUtility(
               iCursorID       : SmallInt;
               iOption         : SmallInt;
           var tStatementCount : SmallInt;
           var tStatementExec  : SmallInt;
           var tBufLen         : SmallInt;
           var bDataBuf )      : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'XQLSPUTILITY';

   function XQLStatus(
               iCursor : SmallInt;
               iOption : SmallInt;
           var sStatBuf ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name '_XQLStatus';

   function XQLStop : SmallInt; stdcall;
            external 'WSSQL32.DLL' name '_XQLStop';

   function XQLSubst(
               iCursorID : SmallInt;
               tCount    : SmallInt;
               tNameLen  : SmallInt;
           var sVarNames;
               tTextLen  : SmallInt;
           var sValueText ) : SmallInt; stdcall;
            external 'WSSQL32.DLL' name '_XQLSubst';

   function XQLVersion(
               var sVersion ) : SmallInt; stdcall;
            external 'WSSQL32.DLL' name '_XQLVersion';

   function XQLConvert(
               iOption  : SmallInt;
               itype    : SmallInt;
               tSize    : SmallInt;
               tDec     : SmallInt;
               tdSize   : SmallInt;
           var sValue;
           var sRetVal;
           var sMask;
               sJustify : SmallInt ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'XQLCONVERT';

   function XQLValidate(
               var tCount     : SmallInt;
               var sFieldName;
                   tBufLen    : SmallInt;
               var bDataBuf ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'XQLVALIDATE';

   function XQLMask(
               iOption : SmallInt;
               itype   : SmallInt;
               tSize   : SmallInt;
               tDec    : SmallInt;
           var tLen    : SmallInt;
           var sMask ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'XQLMASK';

{***********************************************************************
   HISTORICAL RELATIONAL PRIMITIVES
***********************************************************************}
   function xCompute(
               iCursorID  : SmallInt;
           var sFldName;
               iFldtype   : SmallInt;
               tFldLen    : SmallInt;
               tDecPlaces : SmallInt;
           var tExpLen    : SmallInt;
           var sExpression ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xCompute';

   function xDescribe(
               iCursorID  : SmallInt;
               iOption    : SmallInt;
           var tBufLen    : SmallInt;
               tPosition  : SmallInt;
           var tCount     : SmallInt;
           var bDataBuf ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xDescribe';

   function xMovefld(
               iCursorID     : SmallInt;
               tFromPosition : SmallInt;
               tToPosition   : SmallInt ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xMoveFld';

   function xFetch(
               iCursorID    : SmallInt;
           var tBufLen      : SmallInt;
               iOption      : SmallInt;
           var lRecordCount : LONGINT;
           var lRejectCount : LONGINT;
           var bDataBuf  )  : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xFetch';

   function xField(
               iCursorID   : SmallInt;
               iOption     : SmallInt;
               tPosition   : SmallInt;
           var tCount      : SmallInt;
           var sFldNames ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xField';

   function xFree(
               iCursorID : SmallInt ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xFree';

   function xInsert(
               iCursorID    : SmallInt;
           var tFileCount   : SmallInt;
           var sFileNames;
           var lRecordCount : LONGINT;
           var bDataBuf )   : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xInsert';

   function xJoin(
               iCursorID    : SmallInt;
           var sSecFile;
           var sOwner;
               iOption      : SmallInt;
               tPriFldCount : SmallInt;
           var sPriFlds;
               tSecFldCount : SmallInt;
           var sSecFlds )   : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xJoin';

   function xLogin(
           var sUser;
           var sPassword;
           var sDDPath;
           var sDataPath;
           var sReserved;
               iFeaturesUsed : SmallInt ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xLogin';

   function xLogout : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xLogout';

   function xNew(
           var iCursorID : SmallInt;
           var sFileName;
           var sOwner;
               iOpenMode : SmallInt ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xNew';

   function xOrder(
               iCursorID : SmallInt;
               tCount    : SmallInt;
           var sOrder )  : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xOrder';

   function xRemall(
               iCursorID    : SmallInt;
           var tFileCount   : SmallInt;
           var sFileNames;
               iOption      : SmallInt;
           var lRecordCount : LONGINT;
               lRejectCount : LONGINT ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xRemAll';

   function xRemove(
               iCursorID    : SmallInt;
           var tFileCount   : SmallInt;
           var sFileNames;
           var lRecordCount : LONGINT ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xRemove';

   function xReset(
           var sReserved ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xReset';

   function xRestrict(
               iCursorID : SmallInt;
               iOption   : SmallInt;
           var tExpLen   : SmallInt;
           var sExpression ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xRestrict';

   function xStop : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xStop';

   function xTrans(
               iOption : SmallInt ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xTrans';

   function xStore(
               iCursorID : SmallInt;
           var sViewName;
               tTextLen  : SmallInt;
           var sText )   : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xStore';

   function xRecall(
           var iCursorID   : SmallInt;
           var sViewName;
               tOwnerCount : SmallInt;
           var sOwner;
               iOpenMode   : SmallInt;
           var tTextLen    : SmallInt;
           var sText )     : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xRecall';

   function xUpdate(
               iCursorID    : SmallInt;
           var tFileCount   : SmallInt;
           var sFileNames;
           var lRecordCount : LONGINT;
           var bDataBuf )   : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xUpdate';

   function xUpdall(
               iCursorID    : SmallInt;
           var tFileCount   : SmallInt;
           var sFileNames;
               iOption      : SmallInt;
           var lRecordCount : LONGINT;
           var lRejectCount : LONGINT;
               tFldCount    : SmallInt;
           var sUpdateFld;
           var sReplaceFld ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xUpdAll';

   function xDD(
           var sPathName;
               iOption : SmallInt ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xDD';

   function xDDAttr(
                iOption    : SmallInt;
            var sFldName;
                iAttrtype  : SmallInt;
            var tBufLen    : SmallInt;
            var sAttrBuf ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xDDAttr';

   function xDDModify(
               iOption     : SmallInt;
           var sFileName;
               iCreate    : SmallInt;
           var sPathName;
           var sOwner;
               iOwnerFlag : SmallInt;
               tFldCount  : SmallInt;
           var bFldBuf;
               tIndxCount : SmallInt;
           var bIndxBuf ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xDDModify';

   function xDDCreate(
               iOption           : SmallInt;
           var sFileName;
               iCreate           : SmallInt;
           var sPathName;
           var sOwner;
               iOwnerFlag        : SmallInt;
               tFldCount         : SmallInt;
           var bFldBuf;
               tIndxCount        : SmallInt;
           var bIndxBuf;
               tBufLen           : SmallInt;
           var bCreateParmsBuf ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xDDCreate';

   function xDDDrop(
           var sName;
               itype   : SmallInt;
               iDelete : SmallInt ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xDDDrop';

    function xDDField(
                iOption    : SmallInt;
            var tCount     : SmallInt;
            var sFldNames;
            var tBufLen    : SmallInt;
            var bDataBuf ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xDDField';

   function xDDFile(
               iOption    : SmallInt;
           var tCount     : SmallInt;
           var sFileNames;
           var tBufLen    : SmallInt;
           var bDataBuf ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xDDFile';

   function xDDIndex(
               iOption    : SmallInt;
           var tCount     : SmallInt;
           var sIndexName;
           var tBufLen    : SmallInt;
           var bDataBuf ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xDDIndex';

   function xDDPath(
               iOption     : SmallInt;
           var sPathName ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xDDPath';

   function xDDView(
           var tCount     : SmallInt;
           var sViewName;
           var tBufLen    : SmallInt;
           var bDataBuf ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xDDView';

   function xAccess(
           var sMstrPswd;
           var sUser;
               iOption    : SmallInt;
               iAccRights : SmallInt;
           var sFileName;
           var tCount     : SmallInt;
           var sFldNames;
           var tBufLen    : SmallInt;
           var bDataBuf ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xAccess';

   function xPassword(
           var sUser;
           var sPassword ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xPassword';

   function xSecurity(
           var sMstrPswd;
               iOption : SmallInt ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xSecurity';

   function xUser(
           var sMstPswd;
               iOption    : SmallInt;
           var sUser;
           var sPassword;
               iFlags     : SmallInt;
           var tCount     : SmallInt;
           var tBufLen    : SmallInt;
           var bDataBuf ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xUser';

   function xChar(
               iOption : SmallInt;
               itype   : SmallInt;
           var cCharacter ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xChar';

   function xVersion(
           var sVersion ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xVersion';

   function xStatus(
               iCursorID  : SmallInt;
               iOption    : SmallInt;
           var tLen       : SmallInt;
           var sStatBuf ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xStatus';

   function xConvert(
               iOption  : SmallInt;
               itype    : SmallInt;
               tSize    : SmallInt;
               tDec     : SmallInt;
               tDSize   : SmallInt;
           var sValue;
           var sRetVal;
           var sMask;
               iJustify : SmallInt ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xConvert';

   function xValidate(
           var tCount     : SmallInt;
           var sFieldName;
               tBufLen    : SmallInt;
           var bDataBuf ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xValidate';

   function xMask(
               iOption : SmallInt;
               itype   : SmallInt;
               tSize   : SmallInt;
               iDec    : SmallInt;
           var tLen    : SmallInt;
           var sMask ) : SmallInt; stdcall;
           external 'WSSQL32.DLL' name 'xMask';

end.

