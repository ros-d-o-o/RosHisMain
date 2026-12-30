{$I QRDEFS.INC}
unit QRClasses;

interface
uses
     Windows, System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
        Controls, Forms, {$ifdef VCLGRAPHICS}vcl.graphics,{$endif} Dialogs ;
const
    MAXSTRING = 65000;
 type

 TQRFont = class(TObject)
  private
      FCharset: TFontCharset;
      FColor: TColor;
      FHeight: Integer;
      FName: TFontName;
      FOrientation: Integer;
      FPitch: TFontPitch;
      FSize: Integer;
      FStyle: TFontStyles;
      FQuality: TFontQuality;
  public
    property Charset: TFontCharset read FCharset write FCharset;
    property Color: TColor read FColor write FColor;
    property Height: Integer read FHeight write FHeight;
    property Name: TFontName read FName write FName;
    property Orientation: Integer read FOrientation write FOrientation default 0;
    property Pitch: TFontPitch read FPitch write FPitch default fpDefault;
    property Size: Integer read FSize write FSize stored False;
    property Style: TFontStyles read FStyle write FStyle;
    property Quality: TFontQuality read FQuality write FQuality default fqDefault;
    procedure Assign( srcobj : TQRFont);
end;

   //TFont = TQRFont;


   TXLNumFormat = (nfGeneral, nfInteger, nfDec2, nfIntRound, nfCurrencyNS, nfCurrency, nfCurrency2, nfCurrencyDec, nfCurrencyDec2, nfPercent, nfPercentDec2,
                   nfFraction, nfFraction2, nfDate1, nfDate2,nfDate3, nfDate4,nfTime1,nfTime2,nfTime3,nfTime4, nfDateTime);

  TQROnNeedDataEvent = procedure (Sender : TObject; var MoreData : Boolean) of object;

  TComponentEventType = ( ReportBeforePrint, ReportAfterPrint, ReportBeginPage, ReportEndPage, BandBefrorePrint, BandAfterPrint, ControlOnPrint );
    { TQRShape }
  TQRShapeType = (qrsRectangle,qrsCircle, qrsVertLine,qrsHorLine, qrsTopAndBottom, qrsRightAndLeft
                  ,qrsRoundRect, qrsLeftDiagonal, qrsRightDiagonal);

  TExportType = ( exptText, exptNumeric, exptFormula );

  TQRZoomState = (qrZoomToFit,qrZoomToWidth,qrZoomOther, qrZoom100);

  TQRPaperSize = (Default,
                  Letter,
                  LetterSmall,
                  Tabloid,
                  Ledger,
                  Legal,
                  Statement,
                  Executive,
                  A3,
                  A4,
                  A4Small,
                  A5,
                  B4,
                  B5,
                  Folio,
                  Quarto,
                  qr10X14,
                  qr11X17,
                  Note,
                  Env9,// change to 150x100mm
                  Env10,
                  Env11,
                  Env12,
                  Env14,
                  CSheet,
                  DSheet,
                  ESheet,
                  EnvDL,
                  EnvC5,
                  EnvC3,
                  EnvC4,
                  EnvC6,
                  EnvC65,
                  EnvB4,
                  EnvB5,
                  EnvB6,
                  EnvItaly,
                  EnvMonarch,
                  EnvPersonal,
                  FanfoldUSStd,
                  FanfoldGerStd,
                  FanfoldGerLegal,
                  B4ISO,
                  PostcardJap,
                  qr9X11,
                  qr10X11,
                  qr15X11,
                  EnvInvite,
                  Reserved1,
                  Reserved2,
                  LetterExtra,
                  LegalExtra,
                  TabloidExtra,
                  A4Extra,
                  LetterTrans,
                  A4Trans,
                  LetterExtraTrans,
                  SuperASuperAA4,
                  SuperBSuperBA3,
                  LetterPlus,
                  A4Plus,
                  A5Trans,
                  B5Trans,
                  A3Extra,
                  A5Extra,
                  B5Extra,
                  A2,
                  A3Trans,
                  A3ExtraTrans,
                  Custom);
  TQRBin = (First,
            Upper,
            Lower,
            Middle,
            Manual,
            Envelope,
            EnvManual,
            Auto,
            Tractor,
            SmallFormat,
            LargeFormat,
            LargeCapacity,
            Cassette,
            Last);

const
   cQRName = 'QuickReport 5.05.1'; { This string should not be resourced }
   cQRVersion = 50;
   cQRPDefaultExt = 'QRP';      { Default extension for QRP files }
   cQRDefaultExt = 'QR';        { Default extension for QR files }
   { Actual paper sizes for all the known paper types }
   cQRPaperSizeMetrics : array[Letter..A3ExtraTrans, 0..1] of extended =
      ((215.9, 279.4), { Letter }
       (215.9, 279.4), { Letter small }
       (279.4, 431.8), { Tabloid }
       (431.8, 279.4), { Ledger }
       (215.9, 355.6), { Legal }
       (139.7, 215.9), { Statement }
       (190.5, 254.0), { Executive }
       (297.0, 420.0), { A3 }
       (210.0, 297.0), { A4 }
       (210.0, 297.0), { A4 small }
       (148.0, 210.0), { A5 }
       (250.0, 354.0), { B4 }
       (182.0, 257.0), { B5 }
       (215.9, 330.2), { Folio }
       (215.0, 275.0), { Quarto }
       (254.0, 355.6), { 10X14 }
       (279.4, 431.8), { 11X17 }
       (215.9, 279.4), { Note }
       (98.43, 225.4), { Envelope #9 }
       //(150.0, 100.0), { Envelope #9 now Custom label }
       (104.8, 241.3), { Envelope #10 }
       (114.3, 263.5), { Envelope #11 }
       (120.7, 279.4), { Envelope #12 }
       (127.0, 292.1), { Envelope #14 }
       (431.8, 558.8), { C sheet }
       (558.8, 863.6), { D sheet }
       (863.6, 1117.6), { E sheet }
       (110.0, 220.0), { Envelope DL }
       (162.0, 229.0), { Envelope C5 }
       (324.0, 458.0), { Envelope C3 }
       (229.0, 324.0), { Envelope C4 }
       (114.0, 162.0), { Envelope C6 }
       (114.0, 229.0), { Envelope C65 }
       (250.0, 353.0), { Envelope B4 }
       (176.0, 250.0), { Envelope B5 }
       (176.0, 125.0), { Envelope B6 }
       (110.0, 230.0), { Envelope 110 x 230 }
       (98.43, 190.5), { Envelope Monarch }
       (92.01, 165.1), { 6 3/4 Envelope }
       (377.8, 279.4), { US Std Fanfold }
       (215.9, 304.8), { German Std Fanfold }
       (215.9, 330.2), { German Legal Fanfold }
       (250.0, 353.0), { B4 (ISO) }
       (100.0, 148.0), { Japanese Postcard }
       (228.6, 279.4), { 9 x 11 in }
       (254.0, 279.4), { 10 x 11 in }
       (381.0, 279.4), { 15 x 11 in }
       (220.0, 220.0), { Envelope Invite }
       (100.0, 100.0), { RESERVED--DO NOT USE }
       (100.0, 100.0), { RESERVED--DO NOT USE }
       (241.3, 304.8), { Letter Extra }
       (241.3, 381.0), { Legal Extra }
       (296.9, 457.2), { Tabloid Extra }
       (236.0, 322.0), { A4 Extra }
       (279.4, 215.9), { Letter Transverse }
       (297.0, 210.0), { A4 Transverse }
       (304.8, 241.3), { Letter Extra Transverse }
       (227.0, 356.0), { SuperASuperAA4 }
       (305.0, 487.0), { SuperBSuperBA3 }
       (215.9, 322.3), { Letter Plus }
       (210.0, 330.0), { A4 Plus }
       (210.0, 148.0), { A5 Transverse }
       (257.0, 182.0), { B5 (JIS) Transverse }
       (322.0, 445.0), { A3 Extra }
       (174.0, 235.0), { A5 Extra }
       (201.0, 276.0), { B5 (ISO) Extra }
       (420.0, 594.0), { A2 }
       (420.0, 297.0), { A3 Transverse }
       (445.0, 322.0)  { A3 Extra Transverse } );

type

  TQRPrinterSettings = class(TPersistent)
  private
    FCopies : integer;
    FDuplex : boolean;
    FOrientation : TPrinterOrientation;
    FOutputBin : TQRBin;
    FPaperSize : TQRPaperSize;
    FPrinterIndex : integer;
    FTitle : string;
    FFirstPage : integer;
    FLastPage : integer;
    // QR36
    FPrintMetafile : boolean;
    FUseStandardPrinter : boolean;
    //FOnGetPrinterSettings : TQRPrinterSettingsEvent;
    //FOnApplyPrinterSettings : TQRPrinterSettingsEvent;
    FUseExtendedDuplex : boolean;
    FExtendedDuplex : integer;
    // QR4
    FMemoryLimit : longint;
    FPrintQuality : integer;
    FCollate : integer;
    FColorOption : integer;
    FUseCustomBinCode : boolean;
    FCustomBinCode : integer;
    FUseCustomPaperCode : boolean;
    FCustomPaperCode : integer;
    //FMaxExtentX : integer;
  public
    constructor Create;
    //procedure ApplySettings(APrinter : TQRPrinter);
    property Copies : integer read FCopies write FCopies;
    property Duplex : boolean read FDuplex write FDuplex;
    property FirstPage : integer read FFirstPage write FFirstPage;
    property LastPage : integer read FLastPage write FLastPage;
    property Orientation : TPrinterOrientation read FOrientation write FOrientation;
    property OutputBin : TQRBin read FOutputBin write FOutputBin;
    property PaperSize : TQRPaperSize read FPaperSize write FPaperSize;
    property PrinterIndex : integer read FPrinterIndex write FPrinterIndex;
    property Title : string read FTitle write FTitle;
    // QR3.6
    property PrintMetafile : boolean read FPrintMetafile write FPrintMetafile;
    property UseStandardprinter : boolean read FUseStandardprinter write FUseStandardprinter;
    property UseExtendedDuplex : boolean read FUseExtendedDuplex write FUseExtendedDuplex;
    property UseCustomBinCode : boolean read FUseCustomBinCode write FUseCustomBinCode;
    property UseCustomPaperCode : boolean read FUseCustomPaperCode write FUseCustomPaperCode;
    property CustomBinCode : integer read FCustomBinCode write FCustomBinCode;
    property ExtendedDuplex : integer read FExtendedDuplex write FExtendedDuplex;
    property CustomPaperCode : integer read FCustomPaperCode write FCustomPaperCode;
    // QR4
    property MemoryLimit : longint read FMemoryLimit write FMemoryLimit default 250000;
    property PrintQuality : integer read FPrintQuality write FPrintQuality default 600;
    property Collate : integer read FCollate write FCollate;
    property ColorOption : integer read FColorOption write FColorOption;

  end;

  { TQuickRepPrinterSettings }
  TQuickRepPrinterSettings = class(TQRPrinterSettings)
  private
     FPrintMetaFile : boolean;
  published
    property Copies;
    property OutputBin;
    property Duplex;
    property FirstPage;
    property LastPage;
    property UseStandardprinter;
    property UseCustomBinCode;
    property CustomBinCode;
    property ExtendedDuplex;
    property UseCustomPaperCode;
    property CustomPaperCode;
    property PrintMetaFile : boolean read FPrintMetaFile write FPrintMetaFile;
    // added in QR4
    property MemoryLimit;
    property PrintQuality;
    property Collate;
    property ColorOption;
  end;


implementation
{TQRFont}
procedure TQRFont.Assign( srcobj : TQRFont);
begin
      Name := srcobj.name;
      size := srcobj.size;
      height := srcobj.height;
end;


{ TQRPrinterSettings }
constructor TQRPrinterSettings.Create;
begin
  PaperSize := Letter;
  Copies := 1;
  Duplex := false;
  Title := '';
  FFirstPage := 0;
  FLastPage := 0;
  FPrinterIndex := -1;
  FOutputBin := Auto;
  FmemoryLimit := 250000;
end;

end.
