{**$D-,L-}
{$S-,R-,G+}
{F+}
{**********************************************************************}
{*  PROJEKT : DELPHI                                                  *}
{*  MODUL   : BTRCONST                                                *}
{*  OPIS    : Konstante za Btrieve                                    *}
{*  AVTOR   : DV                                                      *}
{**********************************************************************}
{*  SPREMEMBE                                                         *}
{**********************************************************************}
{*  DV   | avg   1995   | nova verzija za Delphi                      *}
{**********************************************************************}

UNIT BtrConst;

INTERFACE

CONST
{***************************************************************************
                            Btrieve Return Codes
***************************************************************************}
  beNO_ERROR                          = 0;
  beINVALID_FUNCTION                  = 1;
  beIO_ERROR                          = 2;
  beFILE_NOT_OPEN                     = 3;
  beKEY_VALUE_NOT_FOUND               = 4;
  beDUPLICATE_KEY_VALUE               = 5;
  beINVALID_KEYNUMBER                 = 6;
  beDIFFERENT_KEYNUMBER               = 7;
  bePOSITION_NOT_SET                  = 8;
  beEND_OF_FILE                       = 9;
  beMODIFIABLE_KEYVALUE_ERROR         = 10;
  beFILENAME_BAD                      = 11;
  beFILE_NOT_FOUND                    = 12;
  beEXTENDED_FILE_ERROR               = 13;
  bePREIMAGE_OPEN_ERROR               = 14;
  bePREIMAGE_IO_ERROR                 = 15;
  beEXPANSION_ERROR                   = 16;
  beCLOSE_ERROR                       = 17;
  beDISKFULL                          = 18;
  beUNRECOVERABLE_ERROR               = 19;
  beRECORD_MANAGER_INACTIVE           = 20;
  beKEYBUFFER_TOO_SHORT               = 21;
  beDATALENGTH_ERROR                  = 22;
  bePOSITIONBLOCK_LENGTH              = 23;
  bePAGE_SIZE_ERROR                   = 24;
  beCREATE_IO_ERROR                   = 25;
  beNUMBER_OF_KEYS                    = 26;
  beINVALID_KEY_POSITION              = 27;
  beINVALID_RECORD_LENGTH             = 28;
  beINVALID_KEYLENGTH                 = 29;
  beNOT_A_BTRIEVE_FILE                = 30;
  beFILE_ALREADY_EXTENDED             = 31;
  beEXTEND_IO_ERROR                   = 32;

  beINVALID_EXTENSION_NAME            = 34;
  beDIRECTORY_ERROR                   = 35;
  beTRANSACTION_ERROR                 = 36;
  beTRANSACTION_IS_ACTIVE             = 37;
  beTRANSACTION_FILE_IO_ERROR         = 38;
  beEND_TRANSACTION_ERROR             = 39;
  beTRANSACTION_MAX_FILES             = 40;
  beOPERATION_NOT_ALLOWED             = 41;
  beINCOMPLETE_ACCEL_ACCESS           = 42;
  beINVALID_RECORD_ADDRESS            = 43;
  beNULL_KEYPATH                      = 44;
  beINCONSISTENT_KEY_FLAGS            = 45;
  beACCESS_TO_FILE_DENIED             = 46;
  beMAXIMUM_OPEN_FILES                = 47;
  beINVALID_ALT_SEQUENCE_DEF          = 48;
  beKEY_TYPE_ERROR                    = 49;
  beOWNER_ALREADY_SET                 = 50;
  beINVALID_OWNER                     = 51;
  beERROR_WRITING_CACHE               = 52;
  beINVALID_INTERFACE                 = 53;
  beVARIABLE_PAGE_ERROR               = 54;
  beAUTOINCREMENT_ERROR               = 55;
  beINCOMPLETE_INDEX                  = 56;
  beEXPANED_MEM_ERROR                 = 57;
  beCOMPRESS_BUFFER_TOO_SHORT         = 58;
  beFILE_ALREADY_EXISTS               = 59;
  beREJECT_COUNT_REACHED              = 60;
  beSMALL_EX_GET_BUFFER_ERROR         = 61;
  beINVALID_GET_EXPRESSION            = 62;
  beINVALID_EXT_INSERT_BUFF           = 63;
  beOPTIMIZE_LIMIT_REACHED            = 64;
  beINVALID_EXTRACTOR                 = 65;
  beRI_TOO_MANY_DATABASES             = 66;
  beRIDDF_CANNOT_OPEN                 = 67;
  beRI_CASCADE_TOO_DEEP               = 68;
  beRI_CASCADE_ERROR                  = 69;
  beRI_VIOLATION                      = 71;
  beRI_REFERENCED_FILE_CANNOT_OPEN    = 72;
  beRI_OUT_OF_SYNC                    = 73;
  beEND_CHANGED_TO_ABORT              = 74;
  beRI_CONFLICT                       = 76;
  beCANT_LOOP_IN_SERVER               = 77;
  beDEAD_LOCK                         = 78;
  bePROGRAMMING_ERROR                 = 79;
  beCONFLICT                          = 80;
  beLOCKERROR                         = 81;
  beLOST_POSITION                     = 82;
  beREAD_OUTSIDE_TRANSACTION          = 83;
  beRECORD_INUSE                      = 84;
  beFILE_INUSE                        = 85;
  beFILE_TABLE_FULL                   = 86;
  beNOHANDLES_AVAILABLE               = 87;
  beINCOMPATIBLE_MODE_ERROR           = 88;

  beDEVICE_TABLE_FULL                 = 90;
  beSERVER_ERROR                      = 91;
  beTRANSACTION_TABLE_FULL            = 92;
  beINCOMPATIBLE_LOCK_TYPE            = 93;
  bePERMISSION_ERROR                  = 94;
  beSESSION_NO_LONGER_VALID           = 95;
  beCOMMUNICATIONS_ERROR              = 96;
  beDATA_MESSAGE_TOO_SMALL            = 97;
  beINTERNAL_TRANSACTION_ERROR        = 98;
  beNO_CACHE_BUFFERS_AVAIL            = 100;
  beNO_OS_MEMORY_AVAIL                = 101;
  beNO_STACK_AVAIL                    = 102;
  beCHUNK_OFFSET_TOO_LONG             = 103;
  beLOCALE_ERROR                      = 104;
  beCANNOT_CREATE_WITH_BAT            = 105;
  beCHUNK_CANNOT_GET_NEXT             = 106;
  beCHUNK_INCOMPATIBLE_FILE           = 107;

{ Btrieve requester status codes }
  beINSUFFICIENT_MEM_ALLOC    = 2001;
  beINVALID_OPTION            = 2002;
  beNO_LOCAL_ACCESS_ALLOWED   = 2003;
  beSPX_NOT_INSTALLED         = 2004;
  beINCORRECT_SPX_VERSION     = 2005;
  beNO_AVAIL_SPX_CONNECTION   = 2006;
  beINVALID_PTR_PARM          = 2007;

{ Windows Client Return codes }
  beLOCK_PARM_OUTOFRANGE            = 1001;
  beMEM_ALLOCATION_ERR              = 1002;
  beMEM_PARM_TOO_SMALL              = 1003;
  bePAGE_SIZE_PARM_OUTOFRANGE       = 1004;
  beINVALID_PREIMAGE_PARM           = 1005;
  bePREIMAGE_BUF_PARM_OUTOFRANGE    = 1006;
  beFILES_PARM_OUTOFRANGE           = 1007;
  beINVALID_INIT_PARM               = 1008;
  beINVALID_TRANS_PARM              = 1009;
  beERROR_ACC_TRANS_CONTROL_FILE    = 1010;
  beCOMPRESSION_BUF_PARM_OUTOFRANGE = 1011;
  beTASK_LIST_FULL                  = 1013;
  beSTOP_WARNING                    = 1014;
  beALREADY_INITIALIZED             = 1016;

{***************************************************************************
                               Size Constants
***************************************************************************}
  ACS_SIZE       = 265;         { alternate collating sequence size }
  BLOBHEADER_LEN = $0014;       { record chunk offset }

  MAX_DATABUF_SIZE = 57000;

  MIN_PAGE              = 512;
  MAX_PAGE              = 4096;
  MAX_KEY_SIZE          = 255;
  MAX_KEY_SEG           = 119;
  OWNER_NAME_SIZE       = 8+1;        { 8 characters + binary 0 }
  POS_BLOCK_SIZE        = 128;
  PHYSICAL_POS_BUF_LEN  = 4;          { data buf size for Get Position  }
  MAX_FIXED_RECORD_LEN  = 4088;       { maximum fixed record length     }
  MAX_STATBUF_SIZE      = 33455;      { BSTAT maximum data buffer size }

{***************************************************************************
                          'Chunk' API Constatnts
***************************************************************************}
  GET_SIGNATURE_INDEX         = $00000004;
  GET_NUM_CHUNKS_INDEX        = $00000008;
  GET_CHUNK_OFFSET_INDEX      = 12;
  GET_CHUNK_LEN_INDEX         = 16;
  GET_USER_DATA_PTR_INDEX     = 20;
  
  UPDATE_SIGNATURE_INDEX       = $00000000;
  UPDATE_NUM_CHUNKS_INDEX      = $00000004;
  UPDATE_CHUNK_OFFSET_INDEX    = $00000008;
  UPDATE_CHUNK_LEN_INDEX       = $00000012;
  UPDATE_USER_DATA_PTR_INDEX   = $00000016;
  
  RECTANGLE_DIRECT_SIGN    = $80000002;
  RECTANGLE_INDIRECT_SIGN  = $80000003;
  APPEND_TO_BLOB           = $20000000;
  GET_DRTC_XTRACTOR_KEY    = $FE;
  XTRACTR_DIRECT_SIGN      = $80000000;
  TRUNC_SIGN               = $80000004;
  NEXT_IN_BLOB             = $40000000;
  PARTS_OF_KEY             = $00800000;   
  TRUNC_AFTER_UPDATE       = $00400000;
  CHUNK_NOBIAS_MASK        = (NEXT_IN_BLOB OR APPEND_TO_BLOB OR PARTS_OF_KEY OR TRUNC_AFTER_UPDATE) XOR ( $FFFFFFFF );
  
  CHUNK_NO_INTERNAL_CURRENCY = $0001;
  MUST_READ_DATA_PAGE        = $0002;
  NO_INTERNAL_CURRENCY       = 0;

{***************************************************************************
                               Operation Codes
***************************************************************************}
  { operation codes ( L = may use lock, K = may retrieve key only }
  bcOpen         =  0;   { L }
  bcClose        =  1;
  bcInsert       =  2;
  bcUpdate       =  3;
  bcDelete       =  4;
  bcGetEq        =  5;   { L, K }
  bcGetNext      =  6;   { L, K }
  bcGetPrev      =  7;   { L, K }
  bcGetGreat     =  8;   { L, K }
  bcGetGreatEq   =  9;   { L, K }
  bcGetLess      = 10;   { L, K }
  bcGetLessEq    = 11;   { L, K }
  bcGetFirst     = 12;   { L, K }
  bcGetLast      = 13;   { L, K }
  bcCreate       = 14;
  bcStat         = 15;
  bcExtend       = 16;
  bcSetDir       = 17;
  bcGetDir       = 18;
  bcBeginTrans   = 19;   { L }
  bcEndTrans     = 20;
  bcAbortTrans   = 21;
  bcGetPos       = 22;
  bcGetDirect    = 23;   { L }
  bcStepNext     = 24;   { L }
  bcStop         = 25;
  bcVersion      = 26;
  bcUnlock       = 27;
  bcReset        = 28;
  bcSetOwner     = 29;
  bcClearOwner   = 30;
  bcCreateSupIdx = 31;
  bcDropSupIdx   = 32;
  bcStepFirst    = 33;   { L }
  bcStepLast     = 34;   { L }
  bcStepPrev     = 35;   { L }
  bcXGetNext     = 36;
  bcXGetPrev     = 37;
  bcXStepNext    = 38;
  bcXStepPrev    = 39;
  bcXInsert      = 40;
  bcMiscData     = 41;
  bcContunuous   = 42;
  bcSeekPercent  = 44;
  bcGetPercent   = 45;
  bcChunkUpdate  = 53;
  
  bcWaitT        = 119;    { begin transaction with wait (same as 19)   }
  bcNoWaitT      = 219;    { begin transaction with nowait              }
  bcWait3T       = 319;    { begin transaction with wait (same as 19)   }
  bcNoWait4T     = 419;    { begin transaction with nowait              }

{***************************************************************************
                           Operation Bias Codes
***************************************************************************}
  
  blNoLock       =   0;
  blSingleWait   = 100;
  blSingleNoWait = 200;
  blMultiWait    = 300;
  blMultiNoWait  = 400;

  bbCCurrTBias   = 1000;   { function code bias for consurrent trans    }
  bbNoWriteWait  = 500;    { function code bias when ins/del/upd should }

{***************************************************************************
                   Key Number Bias Codes & Special Key Codes
               The hexadecimal values below are unsigned values
***************************************************************************}
  bcGetKeyOnly                        = 50;
  DROP_BUT_NO_RENUMBER                = $80;  { key num bias for Drop  }
                                               { Preserves key #s       }
  CREATE_SUPPLEMENTAL_AS_THIS_KEY_NUM = $80;  { key bias for Create SI }
  CREATE_NEW_FILE                     = $FF;
  DONT_CREATE_WITH_TTS                = $FE;
  CREATE_NEW_FILE_NO_TTS              = $FD;
  IGNORE_KEY                          = $FFFF;   { ignore the key number }
  
{***************************************************************************
                           Btrieve File Open Modes
             The hexadecimal values below are unsigned values
***************************************************************************}
  boNormal      = $00;     { normalni nacin odpiranja   }
  boAccelerated = $FF;     { izklopi varovanje podatkov }
  boReadOnly    = $FE;     { samo za citanje            }
  boVerify      = $FD;     { DOS verify mode            }
  boExclusive   = $FC;     { eksluzivni dostop          }

{***************************************************************************
                       Extended get compare codes 
***************************************************************************}
  
  bcXGetEqual          = 1;        
  bcXGetGreat          = 2;
  bcXGetLess           = 3;
  bcXGetNotEqual       = 4;
  bcXGetGreatEqual     = 5;
  bcXGetLessEqual      = 6;

  bcXAltSeqCompare     = 32;       { biases to be added to compare codes }
  bcXFieldCompare      = 64;
  bcXNoCaseCompare     = 128;

  bcXDone              = 0;        { extended get logical operation codes }
  bcXLogicAND          = 1;
  bcXLogicOR           = 2;

{***************************************************************************
                      File flag definitions
      The hexadecimal values below are unsigned values.
***************************************************************************}
  
  { file specification flags (additive) }
  bfFixLenRec = $0000;   { fixed length records }
  bfVarLenRec = $0001;   { variable length records }
  bfBlkTrunc  = $0002;   { blank truncation }
  bfPrealloc  = $0004;   { file preallocation }
  bfCompress  = $0008;   { data compression }
  bfKeyOnly   = $0010;   { key only file }
  bfBalanced  = $0020;   { balanced keys }
  bfFree10    = $0040;   { 10% free space treshold \  may be used together }
  bfFree20    = $0080;   { 20% free space treshold /  for 30 % treshold    }
  bfFree30    = bfFree10 OR bfFree20;
  bfDupPtrs   = $0100;
  bfSpecifyKeyNums  = $0400;
  bfVatsSupport     = $0800;

{***************************************************************************
                      Key Flag Definitions
     The hexadecimal values below are unsigned values
***************************************************************************}
  { key specification flags (additive)  }
  bkUnique    = $0000;  { do not allow duplicates keys }
  bkDuplicate = $0001;  { allow duplicates keys }
  bkStatic    = $0000;  { non-modifiable key }
  bkModify    = $0002;  { modifiable key }
  bkStdString = $0000;  { standard string - ignored if ExtType (bit 7) set }
  bkStdBinary = $0004;  { standard binary - ignored if ExtType (bit 7) set }
  bkNullVal   = $0008;  { null value }
  bkSegment   = $0010;  { has another segment }
  bkAltColSeq = $0020;  { alternate colating sequence }
  bkAscend    = $0000;  { ascending sort }
  bkDescend   = $0040;  { descending sort }
  bkSuppIdx   = $0080;  { supplemental index - set only by Status (15) }
  bkRepeatDupsKey = $0080;  { Dupes handled w/ unique suffix }
  bkStdType   = $0000;  { standard key type - see bit 2 }
  bkExtType   = $0100;  { extended key type - see extended byte }
  bkManual    = $0200;  { Manual key which can be optionally null }
                                { (then key is not inc. in B-tree) }
  bfNocaseKey    = $0400;       { Case insensitive key }
  bfKeyOnlyFile  = $4000;       { key only type file }
  bfPendingKey   = $8000;       { Set during a create or drop index }
  ALLOWABLE_KFLAG_PRE6 = $037F;          {  before ver 6.0, no nocase. }

{***************************************************************************
                      Extended Key Types
***************************************************************************}
  { extended key types }
  btString   =  0;    { array of char                     }
  btInteger  =  1;    { array of word  right to left      }
  btFloat    =  2;    { IEEE single & double real         }
  btDate     =  3;    { day (1 byte), month (1), year (2) }
  btTime     =  4;    { hundredths (1), second (1), minute (1), hour (1) }
  btDecimal  =  5;    { COMP-3 type in ANSI-74 COBOL      }
  btMoney    =  6;    { same as decimal                   }
  btLogical  =  7;    { 1- or 2- byte logical             }
  btNumeric  =  8;    { special ASCII representation of numeric value }
  btBfloat   =  9;    { MS BASIC single & double real     }
  btLString  = 10;    { ASCII string (Pascal)             }
  btZString  = 11;    { ASCIIZ string (C)                 }
  btUnsigBin = 14;    { same as integer (unsigned)        }
  btAutoincr = 15;    { autoincrement 2 or 4 bytes        }
  btSTS      = 17;
  
{***************************************************************************
                      ACS Signature Types
***************************************************************************}
ALT_ID               = $AC;
COUNTRY_CODE_PAGE_ID = $FD;

IMPLEMENTATION

END.

