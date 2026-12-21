{**$D-,L-}
{$S-,R-,G+}
{F+}
{**********************************************************************}
{*  PROJEKT : DELPHI                                                  *}
{*  MODUL   : BTRTYPE                                                 *}
{*  OPIS    : Osnovni tipi za Btrieve                                 *}
{*  AVTOR   : DV                                                      *}
{**********************************************************************}
{*  SPREMEMBE                                                         *}
{**********************************************************************}
{*  DV   | avg   1995   | nova verzija za Delphi                      *}
{**********************************************************************}

UNIT BtrTypes;

INTERFACE

USES
  BtrConst;
  
{***************************************************************************
                          Splosni tipi         
***************************************************************************}

TYPE
  AltColSequence = packed record
      Sign : Byte;                   { oznaka - $AC/$FD   }
      Name : array [1..8] of Char;   { ime                }
      Seq  : array [Char] of Byte;   { vrednosti znakov   }
  end;

type
  FileSpecification = packed record
      RecLen    : Word;      { record length }
      PageSize  : SmallInt;  { page size }
      NumIdx    : SmallInt;  { # of indexes }
      NumRec    : LongInt;   { # of records - only for Status, Create: 0 }
      FileFlags : Word;      { file flags }
      Reserved  : Word;      { should be 0 }
      Prealloc  : SmallInt;  { preallocated pages }
  end;

  KeySpecification = packed record
      KeyPos     : Word;      { key position : 1..n }
      KeyLen     : Word;      { key length }
      KeyFlags   : Word;      { key flags }
      NumKey     : LongInt;   { # of keys - only for Status, Create: 0 }
      ExtKeyType : Byte;      { extended key type }
      NullVal    : Char;      { null value }
      Reserved   : LongInt;   { should be 0 }
  end;

  KeySegOrd = 0..MAX_KEY_SEG-1;

  MaxSpecification = packed record
     FileSpec  : FileSpecification;
     KeySpec   : array [KeySegOrd] of KeySpecification;
     AltColSeq : AltColSequence;
  end;


{ * * * * * Btrieve string types * * * * * }

type
  PathStr  = String [64];
  OwnerStr = String [8];


{ * * * * * Version information * * * * * }

const
  { version system codes }
  Single_ = ' ';
  Network = 'N';
  OS2     = 'P';
  Xenix   = 'X';

type
  VersionRec = packed record
      VersionNum  : SmallInt;
      RevisionNum : SmallInt;
      SystemCode  : Char;
  end;

{ * * * * * Struktura za XGet in XInsert * * * * * }
  XDataBufPtr = ^XDataBufType;
  XDataBufType = packed record
    case Byte of
    0:(size      : Word;                       { velikost podatkov }
       signature : array[1..2] of Char;        { oznaka 'EG' }
       MaxSkip   : Word;                       { spuscenih pri iskanju }
       Filters   : Word);                      { stevilo filtrov }
    1:(buf       : array[0..64000] of Byte);   { fiktivno polje }
  end;


{ * * * * * Btrieve record address * * * * * }

type
  AddressRec = LongInt; { pozicija zapisa }

{ * * * * * Btrieve file control block * * * * * }
type
  PositionBlockArrPtr = ^PositionBlockArr;
  PositionBlockArr = array [1..128] of Char;

{ * * * * * High level constants * * * * * }
type
  TOpenMode = (Normal,Accelerated,ReadOnly,Exclusive);
  TLockMode = (NoLock,
               SingleWaitLock,SingleNoWaitLock,
               MultiWaitLock,MultiNoWaitLock);


const
  ToLockMode : array[TLockMode] of Word = (blNoLock,blSingleWait,blSingleNoWait,
                                           blMultiWait,blMultiNoWait);

  ToOpenMode : array[TOpenMode] of Byte = (boNormal,boAccelerated,
                                           boReadOnly,boExclusive);


{***********************************************************************
   The following types are needed for use with 'BTRCALLBACK'.
************************************************************************}
type
   SQL_YIELD_T = packed record
      iSessionID : WORD;
   end;

   BTRV_YIELD_T = packed record
      iOpCode           : WORD;
      bClientIDlastFour : array[ 1..4 ] of BYTE;
   end;

   BTI_CB_INFO_T = packed record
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

{ za delo z blobi }
type
  GetBlobRecord = packed record
    Posi      : AddressRec;  { pozicija zapisa }
    SubFunct  : LongInt;     { subfunkcija }
    NumChunks : LongInt;
    ChunkOffs : LongInt;
    ChunkLen  : LongInt;
    UserData  : Pointer;
  end;

  PutBlobRecord = packed record
    SubFunct  : LongInt;     { subfunkcija }
    NumChunks : LongInt;
    ChunkOffs : LongInt;
    ChunkLen  : LongInt;
    UserData  : Pointer;
  end;

  TruncBlobRecord = packed record
    SubFunct  : LongInt;     { subfunkcija }
    ChunkOffs : LongInt;
  end;

implementation

end.

