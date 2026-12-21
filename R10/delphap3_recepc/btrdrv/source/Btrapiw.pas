{*********************************************************************
                    DISCLAIMER

Btrieve Technologies, Inc. makes no representations or warranties
with respect to any Btrieve software, and specifically disclaims
any express or implied warranties of merchantability, title, or
fitness for a particular purpose.

Distribution of any Btrieve Technologies software is forbidden
without the express written consent of Btrieve Technologies, Inc.
Further, Btrieve Technologies reserves the right to discontinue
distribution of any Btrieve Technologies software.

Btrieve Technologies is not responsible for lost profits or revenue,
loss of use of the software, loss of data, costs of re-creating lost
data, the cost of any substitute equipment or program, or claims by
any party other than you.  Btrieve Technologies strongly recommends
a backup be made before any software is installed.   Technical
support for this software may be provided at the discretion of
Btrieve Technologies.
*********************************************************************}

{*************************************************************************
**
**  Copyright 1982-1996 Btrieve Technologies, Inc. All Rights Reserved
**
*************************************************************************}
{***********************************************************************
   BTRAPIW.PAS
      This is the Pascal unit for MS Windows Btrieve to be called by
      Turbo Pascal for Windows, Borland Pascal for Windows, Borland
 			Delphi 1.0 (16-bit), or Borland Delphi 2.0 (32-bit).

************************************************************************}
unit BtrAPIW;

interface

const
{$ifdef WIN32}
  DLLFile = 'WBTRV32.DLL';
{$else}
  DLLFile = 'WBTRCALL';
{$endif}

{***********************************************************************
   The following types are needed for use with 'BTRCALLBACK'.
************************************************************************}

type
  SQL_YIELD_T = packed record
    iSessionID : Word;
  end;

  BTRV_YIELD_T = packed record
    iOpCode : Word;
    bClientIDlastFour : array[1..4] of Byte;
  end;

  BTI_CB_INFO_T = packed record
    TypEx : Word;
    Size  : Word;
    case u : Boolean of   { !!!!!!!!!! }
      False: ( sYield : SQL_YIELD_T );
       True: ( bYield : BTRV_YIELD_T );
  end;

  BTI_CB_FUNC_PTR_T = function(var bCallbackInfo : BTI_CB_INFO_T;
                               var bUserData ) : Word;

  BTI_CB_FUNC_PTR_PTR_T = ^BTI_CB_FUNC_PTR_T;
{***********************************************************************
   PLATFORM-INDEPENDENT functionS
     BTRV and BTRVID are the same on all platforms for which they have
     an implementation.  We recommend that you use only these two
     functions with Btrieve 6.x client components, and then issue
     the B_STOP operation prior to exiting your application.
************************************************************************}
function BTRV(    Operation : Integer;
              var PositionBlock;
              var DataBuffer;
              var DataLen : Integer;
              var KeyBuffer;
                  KeyNumber : Byte) : SmallInt;

function BTRVID(  Operation : Integer;
              var PositionBlock;
              var DataBuffer;
              var DataLen : Integer;
              var KeyBuffer;
                  KeyNumber : Byte;
              var ClientID ) : SmallInt;

{***********************************************************************
   BTRCALLBACK - Used to register call-back function to Btrieve.
************************************************************************}
function BTRCALLBACK(
             iAction : Word;
             iOption : Word;
             fCallBackfunction : BTI_CB_FUNC_PTR_T;
             fPreviousCallBackfunction : BTI_CB_FUNC_PTR_PTR_T;
         var bUserData;
         var bPreviousUserData : Pointer;
         var bClientID ) : SmallInt;
         {$ifdef WIN32}StdCall;{$endif}   { ???????? }

{***********************************************************************
   HISTORICAL functionS
      These APIs were needed prior to Btrieve 6.x client
      components.  Older applications may still call these functions,
      and the Btrieve Windows 6.x client component will work correctly.
      New applications using the 6.x client components do NOT have to
      call these functions.
************************************************************************}
function BTRVINIT(var InitializationString ) : SmallInt;
function BTRVSTOP : SmallInt;
function BRQSHELLINIT( var InitializationString ): SmallInt;

implementation
{***********************************************************************
   PLATFORM-SPECIFIC functionS
      These APIs are specific to the MS Windows platform.  With the
      exception of BTRCALLBACK, we recommend that you use either
      BTRV or BTRVID, shown above.  Slight performance gains can be
      achieved by using BTRCALL or BTRCALLID.
************************************************************************}
type
{$ifdef WIN32}
  DataLenType = Integer;
{$else}
  DataLenType = SmallInt;
{$endif}

function BTRCALL(
		Operation : Word;
	    var PosBlk;
	    var DataBuf;
	    var DataLen : DataLenType;
	    var KeyBuf;
		KeyLen : Byte;
		KeyNum : Byte ) : SmallInt; far;
		{$ifdef WIN32}StdCall;{$endif}
		external DLLFile name 'BTRCALL';

function BTRCALLID(
		Operation  : Word;
	    var PosBlk;
	    var DataBuf;
	    var DataLen : DataLenType;
	    var KeyBuf;
		KeyLen : Byte;
		KeyNum : Byte;
	    var clientID) : SmallInt; far;
		{$ifdef WIN32}StdCall;{$endif}
		external DLLFile name 'BTRCALLID';

function BTRCALLBACK(
		iAction : Word;
		iOption : Word;
		fCallBackfunction         : BTI_CB_FUNC_PTR_T;
		fPreviousCallBackfunction : BTI_CB_FUNC_PTR_PTR_T;
            var bUserData;
	    var bPreviousUserData : Pointer;
	    var bClientID): SmallInt;
		{$ifdef WIN32}StdCall;{$endif}
		external DLLFile name 'BTRCALLBACK';

{ Implementation of BTRV }
function BTRV(  Operation : Integer;
	    var PositionBlock;
	    var DataBuffer;
	    var DataLen : Integer;
	    var KeyBuffer;
		KeyNumber : Byte): SmallInt;
var
  KeyLen: Byte;
//  DataLenParm : DataLenType;
{$ifdef WIN32}
//  DataPack: array[1..2] of Word absolute DataLenParm;
{$endif}
begin
  KeyLen:= 255; { maximum key length }
//  DataLenParm := DataLen;
  BTRV := BTRCALL(Operation,
		  PositionBlock,
		  DataBuffer,
		  DataLen,
		  KeyBuffer,
                  KeyLen,
                  KeyNumber);
{$ifdef WIN32}
//  DataLen := DataPack[1];
{$else}
//  DataLen := DataLenParm;
{$endif}
end; {BTRV}


{ Implementation of BTRVID }
function BTRVID(Operation : Integer;
            var PositionBlock;
            var DataBuffer;
            var DataLen : Integer;
            var KeyBuffer;
                KeyNumber : Byte;
            var ClientID): SmallInt;
var
  KeyLen: Byte;
//  DataLenParm : DataLenType;
{$ifdef WIN32}
//  DataPack: array[1..2] of Word absolute DataLenParm;
{$endif}

begin
//  DataLenParm := DataLen;
  KeyLen:= 255; { maximum key length }
  BTRVID := BTRCALLID(
                 Operation,
                 PositionBlock,
                 DataBuffer,
                 DataLen,
                 KeyBuffer,
                 KeyLen,
                 KeyNumber,
                 ClientID );
{$ifdef WIN32}
//  DataLen := DataPack[1];
{$else}
//  DataLen := DataLenParm;
{$endif}
end; {BTRVID}

//function WBSHELLINIT(var InitializationString ): SmallInt; far;
//{$ifdef WIN32}StdCall;{$endif} external DLLFile name 'WBSHELLINIT';

function WBRQSHELLINIT(var initializationString ): SmallInt; far;
{$ifdef WIN32}StdCall;{$endif} external DLLFile name 'WBRQSHELLINIT';

function WBTRVINIT(var intializationString): SMALLINT; far;
{$ifdef WIN32}StdCall;{$endif} external DLLFile name 'WBTRVINIT';

function WBTRVSTOP: SmallInt; far;
{$ifdef WIN32}StdCall;{$endif} external DLLFile name 'WBTRVSTOP';

{ Implementation of BTRVINIT }
function BTRVINIT(var InitializationString): SmallInt;
begin
  BTRVINIT := WBTRVINIT(InitializationString);
end; {end BTRVINIT}

{ Implementation of BTRVSTOP }
function BTRVSTOP: SmallInt;
begin
  BTRVSTOP:= WBTRVSTOP;
end; {end BTRVSTOP}

{ Implementation of BRQSHELLINIT }
function BRQSHELLINIT(var InitializationString ): SmallInt;
begin
  BRQSHELLINIT:= WBRQSHELLINIT(InitializationString);
end; {end BRQSHELLINIT}

end.
