{ :::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
  :: QuickReport 5.0 for Delphi and C++Builder               ::
  ::                                                         ::
  :: QRCtrls.pas - PRINTABLE CONTROLS                        ::
  ::                                                         ::
  :: Copyright (c) 2008 QBS Software                         ::
  :: All Rights Reserved                                     ::
  ::                                                         ::
  :: web: http://www.quickreport.co.uk                       ::
  :: 15/12/2003 fixed print method of TQRImage               ::
  :: 16/12/2003 Added Richtext export                        ::
  :: 20/12/2003 added TQRMemo expanded height                ::
  :: 21/12/2003 added TQRDBRichText expanded height          ::
  :: 03-03-2005 added TQRCustomRichText expanded height
  :: 24/06/2005 fixed jpeg
  :: 20/07/2006 added canvas lock to QRImage.print/Printbitmap
  :: 10/01/2007 fixed GetExpandedHeight for RichRext controls
  :: 15/01/2007 fixed above !
  :: QR5
  :: 9/9/2007 added left and right diagonal lines to TQRShape
  :: added ExportAs property
  :: 1/6/2010 XL filter Added XLColumn property+new code in
  ::            PrintToCanvas                                ::
  :: 11/06/2010 fixed QRExpr to work with unicode
  :: 28/06/2010 QRDBRichText : changed Unicode to ansi conv. ::
  :: 12/06/2012 QRDBRichText : fixed blank field bug         ::
  ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: }

{$I QRDEFS.INC}
{$define QRXDOC}
{$define QRImage}
unit fmQRCtrls;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  QRExportbase, QRClasses, {$ifdef VCLGRAPHICS}vcl.graphics,{$endif}
   VCL.Controls, VCL.Forms, VCL.Dialogs, fmQR5Const, fmQRExpr, Data.DB, fmquickrpt;

{$R-}
{$B-}

type
  TWrapStyle = (BreakOnSpaces, BreakAnywhere);
  { Forward declarations }
  TQRExpr = class;

  TQRLabelOnPrintEvent = procedure (sender : TObject; var Value : string) of object;

  { TQRCustomLabel - base class for printable text components }
  TQRCustomLabel = class(TQRPrintable)
  private
    FCaptionBased : boolean;
    DoneFormat : boolean;
    FAutoSize : boolean;
    FAutoStretch : boolean;
    FCaption : string;
    FWidecaption : widestring;
    FWrapStyle : TWrapStyle;
    FCurrentLine : integer;
    FPrintCaption : string;
    FWideprintcaption : widestring;
    FFontSize : integer;
    FFormattedLines : TStrings;
    FLines : TStrings;
    FOnPrint : TQRLabelOnPrintevent;
    FWordWrap : boolean;
    FFullJustify : boolean;
    FMaxBreakChars : integer;

    UpdatingBounds : boolean;
    function GetCaption : string;
    function GetWidecaption : widestring;
    function GetCaptionBased : boolean; virtual;
    procedure SetAutoStretch(Value : boolean);
    procedure SetCaption(Value : string);
    procedure SetWidecaption(Value : widestring);
    procedure SetLines(Value : TStrings);
    procedure SetWordWrap(Value : boolean);
    procedure PrintToCanvas(aCanvas : TCanvas; aLeft, aTop, aWidth, aHeight, LineHeight : extended;
                            CanExpand : boolean);
    //procedure CMFontChanged(var Message: TMessage); message CM_FONTCHANGED;
  protected
    procedure FormatLines; virtual;
    procedure Loaded; override;
    procedure SetName(const Value: TComponentName); override;
    //procedure SetParent(AParent: TControl); override;
    procedure DefineProperties(Filer: TFiler); override;
    procedure ReadFontSize(Reader : TReader); virtual;
    procedure WriteFontSize(Writer : TWriter); virtual;
    //procedure Paint; override;
    procedure Prepare; override;
    procedure UnPrepare; override;
    procedure Print(OfsX, OfsY : integer); override;
    procedure SetAlignment(Value : TAlignment); override;
    property OnPrint : TQRLabelOnPrintEvent read FOnPrint write FOnPrint;
  public
    constructor Create(AOwner : TComponent); override;
    destructor Destroy; override;
    function GetControlsAlignment: TAlignment; override;
    property CaptionBased : boolean read GetCaptionBased;
    property Alignment;
    property AutoSize : boolean read FAutoSize write FAutoSize default True;
    property AutoStretch : boolean read FAutoStretch write SetAutoStretch default False;
    property Caption : string read GetCaption write SetCaption stored true;
    property WrapStyle : TWrapStyle read FWrapStyle write FWrapStyle stored true;
    property Widecaption : widestring read GetWidecaption write SetWidecaption stored true;
    //property Color default clBlack;
    //property Font;
    property Lines : TStrings read FLines write SetLines;
    property WordWrap : boolean read FWordWrap write SetWordWrap default True;
    property ExportAs;
    property FullJustify : boolean read FFullJustify write FFullJustify;
    property MaxBreakChars : integer read FMaxBreakChars write FMaxBreakChars default 5;
    property XLColumn;
    property XLNumFormat;
  end;

  { TQRLabel - printable component with published Caption property }
  TQRLabel = class(TQRCustomLabel)
  public
  published
    property Alignment;
    property AlignToBand;
    property AutoSize;
    property AutoStretch;
    //property BiDiMode;
    //property ParentBiDiMode;
    property Caption;
    property Widecaption;
    property Color;
    property Font;
    property OnPrint;
    property ParentFont;
    property Transparent;
    property WordWrap;
    property ExportAs;
    property WrapStyle;
    property XLColumn;
    property XLNumFormat;
 end;

  { TQRMemo - printable memo component (published Lines property) }
  TQRMemo = class(TQRCustomLabel)
  protected
    function GetCaptionBased : boolean; override;
  public
    //procedure Paint; override;
    procedure Print(OfsX, OfsY : integer); override;
    procedure GetExpandedHeight(var newheight : extended );override;
  published
    property Alignment;
    property AlignToBand;
    property AutoSize;
    property AutoStretch;
   // property BiDiMode;
    //property ParentBiDiMode;
    property Color;
    property Font;
    property Lines;
    property ParentFont;
    property Transparent;
    property WordWrap;
    property OnPrint;
    property FullJustify;
    property MaxBreakChars;
    property XLColumn;
    property XLNumFormat;
  end;

  { TQRDBText }
  TQRDBText = class(TQRCustomLabel)
  private
    //ComboBox : TEdit;
    Field : TField;
    FieldNo : integer;
    FieldOK : boolean;
    DataSourceName : string{$IFNDEF UNICODE}[30]{$ENDIF};
    FDataSet : TDataSet;
    FDataField : string;
    FMask : string;
    IsMemo : boolean;
    procedure SetDataSet(Value : TDataSet);
    procedure SetDataField(Value : string);
    procedure SetMask(Value : string);
  protected
    function GetCaptionBased : boolean; override;
    procedure Loaded; override;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    procedure Prepare; override;
    procedure Print(OfsX, OfsY : integer); override;
    procedure UnPrepare; override;
  public
    constructor Create(AOwner : TComponent); override;
    function UseRightToLeftAlignment: boolean; override;
    procedure GetExpandedHeight(var newheight : extended ); override;
    procedure GetFieldString( var DataStr : string); override;
  published
    property Alignment;
    property AlignToBand;
    property AutoSize;
    property AutoStretch;
    //property BiDiMode;
    //property ParentBiDiMode;
    property Color;
    property DataSet : TDataSet read FDataSet write SetDataSet;
    property DataField : string read FDataField write SetDataField;
    property Font;
    property Mask : string read FMask write SetMask;
    property OnPrint;
    property ParentFont;
    property Transparent;
    property WordWrap;
    property ExportAs;
    property WrapStyle;
    property FullJustify;
    property MaxBreakChars;
    property XLColumn;
    property XLNumFormat;
end;

  { TQRExpr }
  TQRExpr = class(TQRCustomLabel)
  private
    Evaluator : TQREvaluator;
    FExpression : string;
    FMask : string;
    FMaster : TComponent;
    FResetAfterPrint : boolean;
    function GetValue : TQREvResult;
    procedure SetExpression(Value : string);
    procedure SetMask(Value : string);
  protected
    procedure Prepare; override;
    procedure UnPrepare; override;
    procedure QRNotification(Sender : TObject; Operation : TQRNotifyOperation); override;
    procedure Print(OfsX, OfsY : integer); override;
    procedure SetMaster(AComponent : TComponent);
  public
    constructor Create(AOwner : TComponent); override;
    destructor Destroy; override;
    procedure Reset;
    property Value : TQREvResult read GetValue;
  published
    property Alignment;
    property AlignToBand;
    property AutoSize;
    property AutoStretch;
    //property BiDiMode;
    property ParentBiDiMode;
    property Font;
    property Color default clBlack;
    property Master : TComponent read FMaster write SetMaster;
    property OnPrint;
    property ParentFont;
    property ResetAfterPrint : boolean read FResetAfterPrint write FResetAfterPrint;
    property Transparent;
    property WordWrap;
    property Expression : string read FExpression write SetExpression;
    property Mask : string read FMask write SetMask;
    property ExportAs;
    property WrapStyle;
    property XLColumn;
    property XLNumFormat;
end;

  { TQRSysData }
  TQRSysDataType = (qrsTime,
                    qrsDate,
                    qrsDateTime,
                    qrsPageNumber,
                    qrsReportTitle,
                    qrsDetailCount,
                    qrsDetailNo);

  TQRSysData = class(TQRCustomLabel)
  private
    FSysData : TQRSysDataType;
    FText : string;
    procedure SetText(Value : string);
    procedure CreateCaption;
  protected
     procedure SetQRData(Value : TQRSysDataType);
   procedure Print(OfsX, OfsY : integer); override;
  public
    constructor Create(AOwner : TComponent); override;
  published
    property Alignment;
    property AlignToBand;
    property AutoSize;
    //property BiDiMode;
    //property ParentBiDiMode;
    property Color;
    property Data : TQRSysDataType read FSysData write SetQRData;
    property Font;
    property OnPrint;
    property ParentFont;
    property Text : string read FText write SetText;
    property Transparent;
    property ExportAs;
    property XLColumn;
    property XLNumFormat;
end;

  TQRShape = class(TQRPrintable)
  private
    FShape : TQRShapeType;
    FBrush : TBrush;
    FPen : TPen;
    FRoundFactor : single;
    FVertAdjust : integer;
    FColor : TAlphaColor;
    procedure SetBrush(Value : TBrush);
    procedure SetPen(Value : TPen);
    procedure SetShape(Value : TQRShapeType);
  protected
    //procedure Paint; override;
    procedure Print(OfsX, OfsY : integer); override;
    procedure StyleChanged(sender : TObject);
    procedure SetRoundFactor(value : single);
  public
    constructor Create(AOwner : TComponent); override;
    destructor Destroy; override;
  published
    property Color : TAlphaColor read FColor write FColor;
    property Brush : TBrush read FBrush write SetBrush;
    property Height ;
    property Pen : TPen read FPen write Setpen;
    property Shape : TQRShapeType Read FShape write SetShape;
    property Width ;
    property RoundFactor : single read FRoundFactor write SetRoundFactor;
    property VertAdjust : integer read FVertAdjust write FVertAdjust;
  end;

  { TQRHTMLImage }
  {$ifdef QRIMAGE}
  TQRHTMLImage = class(TQRPrintable)
  private
    FImageURL : string;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Print(OfsX,OfsY : Integer);override;
  published
    property ImageURL : string read FImageURL write FImageURL ;
    property Visible;
  end;

  { TQRDBImage }
  TQRDBImage = class(TQRPrintable)
  private
    FField : TField;
    FDataSet : TDataSet;
    FDataField : string;
    FPicture: TBitmap;
    FStretch: boolean;
    FCenter: boolean;
    FPictureLoaded: boolean;
    procedure PictureChanged(Sender: TObject);
    procedure SetCenter(Value: Boolean);
    procedure SetDataField(const Value: string);
    procedure SetDataSet(Value: TDataSet);
    procedure SetPicture(Value: TBitmap);
    procedure SetStretch(Value: Boolean);
  protected
    //function GetPalette: HPALETTE; override;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    //procedure Paint; override;
    procedure Prepare; override;
    procedure Print(OfsX, OfsY : integer); override;
    procedure UnPrepare; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure GetExpandedHeight(var newheight : extended ); override;
    procedure GetFieldString( var DataStr : string); override;
    procedure LoadPicture;
    property Field: TField read FField;
    property Picture: TBitmap read FPicture write SetPicture;
  published
    property Center: boolean read FCenter write SetCenter default True;
    property DataField: string read FDataField write SetDataField;
    property DataSet: TDataSet read FDataSet write SetDataSet;
    property Stretch: boolean read FStretch write SetStretch default False;
  end;
   {$endif}

  { TQRExprMemo }
  TQRMerger = class
  private
    FOrgLines : TStrings;
    FStrippedLines : TStrings;
    FMergedLines : TStrings;
    FMerged : boolean;
    FPrepared : boolean;
    Expressions : TList;
    FDataSets : TList;
  protected
    function GetOrgLines : TStrings;
    function GetMergedLines : TStrings;
    procedure SetOrgLines(Value : TStrings);
  public
    constructor Create;
    destructor Destroy; override;
    procedure Prepare;
    procedure Merge;
    procedure UnPrepare;
    property Lines : TStrings read GetOrgLines write SetOrgLines;
    property MergedLines : TStrings read GetMergedLines;
    property Merged : boolean read FMerged;
    property Prepared : boolean read FPrepared;
    property DataSets :TList read FDataSets write FDataSets;
  end;

  TQRExprMemo = class(TQRCustomLabel)
  private
    Merger : TQRMerger;
    FRemoveBlankLines : boolean;
  protected
    function GetCaptionBased : boolean; override;
    procedure Prepare; override;
    procedure UnPrepare; override;
    procedure Print(OfsX, OfsY : integer); override;
    //procedure Paint; override;
  public
    constructor Create(AOwner : TComponent); override;
  published
    property RemoveBlankLines : boolean read FRemoveBlankLines write FRemoveBlankLines;
    property Alignment;
    property AlignToBand;
    property AutoSize;
    property AutoStretch;
    property Color default clBlack;
    property Font;
    property Lines;
    //property ParentFont;
    property Transparent;
    property WordWrap;
    property XLColumn;
  end;

{ TQRDBCalc - included for backwards compatibility }

  TQRCalcOperation = (qrcSum, qrcCount, qrcMax, qrcMin, qrcAverage);

  TQRDBCalc = class(TQRExpr)
  private
    FDataField : string;
    FDataSource : TDataSource;
    FOperation : TQRCalcOperation;
    FResetBand : TQRBand;
  protected
    function GetPrintMask : string;
    procedure SetDataField(Value : string);
    procedure SetOperation(Value : TQRCalcOperation);
    procedure SetPrintMask(Value : string);
  published
    property DataField : string read FDataField write SetDataField;
    property DataSource : TDataSource read FDataSource write FDataSource;
    property OnPrint;
    property Operation : TQRCalcOperation  read FOperation write SetOperation;
    //property ParentFont;
    property PrintMask : string read GetPrintMask write SetPrintMask;
    property ResetBand : TQRBand read FResetBand write FResetBand;
  end;

  var
    //metacanvas : TMetafilecanvas;
    LogX, LogY : integer;

     ExportingRecordnumber : integer;
     ExportingControlName : string;
implementation

//uses
//  fmqrexport;

//const
//  BreakChars : set of Char = [' ', #13, '-'];

{ BiDiMode support routines }

{CH function OkToChangeFieldAlignment(AField: TField; Alignment: TAlignment): Boolean;
begin }
  { dont change the alignment for these fields:
    ftSmallInt     ftInteger      ftWord         ftFloat        ftCurrency
    ftBCD          ftDate         ftTime         ftDateTime     ftAutoInc }
  {CH if Assigned(AField) then with AField do
    Result := (DataType < ftSmallInt) or
              (DataType = ftBoolean) or
              ((DataType > ftDateTime) and (DataType <> ftAutoInc))
  else
    Result := Alignment <> taCenter;
end; }

function QRDBUseRightToLeftAlignment(AControl: TControl; AField: TField): Boolean;
//var
//  AAlignment: TAlignment;
begin
{
  if Assigned(AField) then
    AAlignment := AField.Alignment
  else
    AAlignment := taLeftJustify;
    }
  { Calling AControl.UseRightToLeftAlignment cause an endless recursion }
  //pcResult := (AControl.BiDiMode = bdRightToLeft) and (OkToChangeFieldAlignment(AField, AAlignment));
  result := false;
end;


{ TQRCustomLabel }
constructor TQRCustomLabel.Create(AOwner : TComponent);
begin
  inherited Create(AOwner);
  FAutoSize := true;
  FAutoStretch := false;
  FWordWrap := true;
  FLines := TStringList.Create;
  FFormattedLines := TStringList.Create;
  DoneFormat := false;
  Caption := '';
  Transparent := false;
  UpdatingBounds := false;
  FFontSize := 0;
  FCaptionBased := true;
end;

destructor TQRCustomLabel.Destroy;
begin
  FLines.Free;
  FFormattedLines.Free;
  inherited Destroy;
end;

function TQRCustomLabel.GetControlsAlignment: TAlignment;
begin
  Result := Alignment;
end;

function TQRCustomLabel.GetWidecaption : widestring;
begin
  result := FWidecaption;
end;

function TQRCustomLabel.GetCaption : string;
begin
  result := FCaption;
end;

function TQRCustomLabel.GetCaptionBased : boolean;
begin
  Result := FCaptionBased;
end;

procedure TQRCustomLabel.DefineProperties(Filer: TFiler);
begin
  Filer.DefineProperty('FontSize', ReadFontSize, WriteFontSize, true); // Do not translate
  inherited DefineProperties(Filer);
end;

procedure TQRCustomLabel.ReadFontSize(Reader : TReader);
begin
  FFontSize := Reader.ReadInteger;
end;

procedure TQRCustomLabel.WriteFontSize(Writer : TWriter);
begin
  Writer.WriteFloat(Font.Size);
end;

procedure TQRCustomLabel.Loaded;
begin
  inherited Loaded;
  if FFontSize > 0 then
    Font.Size := FFontSize;
end;

procedure TQRCustomLabel.Prepare;
begin
  inherited Prepare;
  Caption := copy(Caption, 1, length(Caption));

end;

procedure TQRCustomLabel.UnPrepare;
begin
  inherited UnPrepare;
end;

procedure TQRCustomLabel.FormatLines;
var
  I, J : integer;
  NewLine : string;
  LineFinished : boolean;
  HasParent : boolean;
  MaxLineWidth : integer;
  AAlignment: TAlignment;

  function aLineWidth(Line : string) : integer;
  var
    temp : double;
  begin
    if HasParent then
    begin
      //temp := 1.0*ParentReport.TextWidth(Font, Line);
      //parentreport.PageMap.Canvas.font.Assign(Font); // needed for measurement in addword etc
      temp := length(Line)*Font.size;
      result := round(1.5*temp*Zoom/100);
    end
    else
      Result := Font.size;
  end;

  procedure FlushLine;
  begin
    FFormattedLines.Add(NewLine);
    NewLine := '';
  end;

  procedure AddWord(aWord : string);
  begin
    if aLineWidth(NewLine + aWord) > Width then
    begin
      if NewLine = '' then
      begin
        while aLineWidth(NewLine + copy(aWord, 1, 1)) < Width do
        begin
          NewLine := NewLine + copy(aWord, 1, 1);
          Delete(aWord, 1, 1);
        end;
        aWord := '';
      end;
      FlushLine;
      if aLineWidth(aWord) > Width then
      begin
        if NewLine = '' then
        begin
          if Width = 0 then
            aWord := ''
          else
            while aLineWidth(aWord) > Width do
                Delete(aWord, Length(aWord), 1);
        end;
        NewLine := aWord;
        FlushLine;
        aWord := '';
      end;
      if not WordWrap then
      begin
        aWord := '';
        LineFinished := true;
      end;
    end;
    NewLine := NewLine + aWord;
  end;

  procedure AddLine(Line : string);
  var

    tstr : string;
  begin
    // remove all #10
    Line := stringreplace( Line, chr($10), '', [rfReplaceAll]);
    Line := stringreplace( Line, chr($13), '', [rfReplaceAll]);
{$ifdef OLDC}
    while pos(chr($10), Line) > 0 do
      Delete(Line, pos(chr($10), Line), 1);
    aPos := pos(chr($13), Line);
    if aPos > 0 then
    begin
      repeat
        AddLine(copy(Line, 1, aPos - 1));
        Delete(Line, 1 , aPos);
        aPos := pos(chr($13), Line);
      until aPos = 0;
      AddLine(Line);
    end
    else
{$endif}
    begin // no #13 (LF) in line
      J := 0;
      NewLine := '';
      LineFinished := false;
      if AutoSize then  // stretch horizontally
      begin
        NewLine := Line;
        FlushLine;
        LineFinished := True;
      end
      else
      begin
        // stretching : break text into words and build a line
        if Wrapstyle = BreakOnSpaces then
        begin
          while (J < Length(Line)) and (Length(Line) > 0) do
          begin
            repeat // look for a breakchar
              inc(J)
            until CharInSet(Line[J],[' ', #13, '-']) or (J >= Length(Line));
            AddWord(copy(Line, 1, J));// copy out the word
            Delete(Line, 1, J);
            J := 0;
          end;
          if not LineFinished then
            FlushLine;
        end
        else // wrapstyle = breakanywhere
        begin
          J := 1;
          while (J <= Length(Line)) and (Length(Line) > 0) do
          begin
               tstr := copy(Line, J, 1);
               if aLineWidth(NewLine + tstr) <= Width then
                   Newline := Newline + tstr
               else
               begin
                   FlushLine;
                   Newline := Newline + tstr;
               end;
               inc(J);
          end;
          if trim(Newline) <> '' then
              FlushLine;
        end;
      end;
    end;
  end;

  procedure FormatFromCaption;
  begin
    AddLine(FPrintCaption);
    if not UpdatingBounds and HasParent then
    begin
      UpdatingBounds := true;
      if Height < (longint(ParentReport.TextHeight(Font, 'Wp') * Zoom div 100) + 1) then
         Height := (longint(ParentReport.TextHeight(Font, 'Wp')) * Zoom div 100) + 1;
      UpdatingBounds := false;
    end
  end;

  procedure FormatFromStringList;
  var
    J : integer;
  begin
    if (FLines.Count <> 0) then
    begin
      if AutoSize then
        FFormattedLines.Assign(FLines)
      else
        for J := 0 to FLines.Count - 1 do
          AddLine(FLines[J]);
    end else
      if csDesigning in ComponentState then
      begin
        FCaption := Name;
        FormatFromCaption;
        FCaption := '';
      end;
  end;

begin
  if Parent <> nil then
  begin
    if assigned(FFormattedLines) then
      FFormattedLines.Clear
    else
      FFormattedLines := TStringList.Create;
    HasParent := ParentReport <> nil;
    LineFinished := false;
    if CaptionBased then
      FormatFromCaption
    else
      FormatFromStringList;
    if AutoSize and (not UpdatingBounds) and HasParent then
    begin
      MaxLineWidth := 0;
      for I := 0 to FFormattedLines.Count - 1 do
        if aLineWidth(FFormattedLines[I]) > MaxLineWidth then
          MaxLineWidth := aLineWidth(FFormattedLines[I]);
      if Frame.DrawLeft then
        MaxLineWidth := MaxLineWidth + Frame.Width;
      if Frame.DrawRight then
        MaxLineWidth := MaxLineWidth + Frame.Width;
      UpdatingBounds := true;
      AAlignment := Alignment;
      //if UseRightToLeftAlignment then ChangeBiDiModeAlignment(AAlignment);
      case AAlignment of
        taCenter : Left := Left + ((Width - MaxLineWidth) div 2);
        taRightJustify : Left := Left + Width - MaxLineWidth;
      end;
      Width := MaxLineWidth;
      if (FFormattedLines.Count = 0) and (csDesigning in ComponentState) then
        Height := (longint(ParentReport.TextHeight(Font, 'W')) * Zoom div 100) + 1;
      if (Height < (longint(ParentReport.TextHeight(Font, 'W') * Zoom div 100) + 1)) then
        Height := (longint(ParentReport.TextHeight(Font, 'W')) * Zoom div 100) + 1;
      UpdatingBounds := false;
    end;
  end;
  DoneFormat := true;
end;

procedure TQRCustomLabel.SetLines(Value : TStrings);
begin
  FLines.Assign(Value);
  DoneFormat := false; {xxx}
  //Invalidate;
end;

type
  TQRFixFrame = class(TQRFrame)
  end;

procedure SplitString( ss : string; sep : char; var aList : TStringlist );
const
     MAX_STRING = 65000;
var
    k : integer;
    defstr : string;
begin
      defstr := ss;
      aList.Clear;
      while length( defstr) > 0 do
      begin
         k := pos( sep, defstr );
         if k = 0 then
         begin
               if length( defstr) > 0 then
                           alist.add(defstr);
               defstr := '';
         end
         else if trim(copy( defstr, 1, k-1)) <> '' then
              alist.add(trim(copy( defstr, 1, k-1)));
         defstr := trim(copy( defstr, k+1, MAX_STRING ));
      end;
end;

procedure TQRCustomLabel.PrintToCanvas(aCanvas : TCanvas; aLeft, aTop, aWidth, aHeight,
                                       LineHeight : extended; CanExpand : boolean);
var
  aRect : TRect;
  ControlBottom : extended;
  X, Y : extended;
  SavedCaption : string;
  NewCaption : string;
  HasSaved : boolean;
  HasExpanded : boolean;
  Flags : integer;

  AAlignment : TAlignment;
  AFExpanded : extended;
  //OrgWidth : extended;
  framebit : TQRShape;
  exportInfo : TExportInfoRec;

  function CanPrint : boolean;
  //var
    //PrevTop : extended;
  begin
    Result := true;
    if Y + LineHeight > ControlBottom then
    begin
      if CanExpand and TQRCustomBand(Parent).CanExpand(LineHeight) then
      begin
        //PrevTop := AFExpanded;
        TQRCustomBand(Parent).ExpandBand(LineHeight, AFExpanded, HasExpanded);
        ControlBottom := aTop + aHeight + 1 + AFExpanded;
        if ParentReport.FinalPass and not Transparent then
        begin
        end;
      end
      else
      begin
        Result := false;
      end;
    end;
  end;

  procedure JustifyLine( aCanvas : TCanvas; x : extended; var y: extended; flags : integer;
                             rect : TRect; text : string; textlen : integer);
  var
     words : TStringlist;
     wordslen, linelen, gap, xfact, xp, spacewidth : extended;
     k : integer;
     wordstr : string;
  begin
       // break the line into words
       words := TStringlist.Create;
       splitString( text, ' ', words);
       wordslen := 0.0;
       xfact := (1.0*YPos(100000)/100000.0)/0.37795;
       //trace.Add('> ' + text );
       for k := 0 to words.Count-1 do
       begin
           wordslen := wordslen + acanvas.TextWidth(words[k]);
           //trace.Add('     ' + words[k] + '  ' + inttostr(acanvas.TextWidth(words[k])))
       end;
       linelen := self.Width*xfact;
       gap := acanvas.TextWidth(' ');
       spacewidth := gap;
       if (words.Count > 1) and (linelen > wordslen) then
           gap := (linelen - wordslen)/(words.Count-1);
       if (gap/spacewidth) > MaxBreakChars then gap := spacewidth;
       xp := YPos(X);
       //yp := YPos(Y);
       for k := 0 to words.Count-1 do
       begin
            wordstr := words[k];
            if not parentreport.Exporting then
               //ExtTextOut(aCanvas.Handle, round(xpos), ypos,  Flags, @Rect, @wordstr[1], length(wordstr), nil)
            else
               ParentReport.ExportFilter.TextOut(round(xp/0.37795), Y, Font, Color, AAlignment, wordstr);
            xp := xp + acanvas.TextWidth(words[k]) + gap;
       end;
       //trace.Add('  >  words ' + inttostr(words.Count) + ' wlen ' + floattostr(wordslen)+ ' gap ' + floattostr(gap));
     if not parentreport.Exporting then Y := Y + LineHeight;
     words.free;
  end;

  procedure PrintLine(LineNumber : integer);
  begin
    if ParentReport.FinalPass and (Length(FFormattedLines[LineNumber]) > 0) then
    begin
        if self.FFullJustify and false then
        begin
               JustifyLine( aCanvas, X, Y, Flags, aRect, FFormattedLines[LineNumber], length(FFormattedLines[LineNumber]));
               exit;
        end;
      //ExtTextOut(aCanvas.Handle, QRPrinter.XPos(X), QRPrinter.YPos(Y), Flags, @aRect, @FFormattedLines[LineNumber][1], length(FFormattedLines[LineNumber]), nil);
    end;
    if ParentReport.Exporting {and (parentreport.ExportFilter is TQRGHTMLDocumentFilter)} then
    begin
         if self.FFullJustify and false then
               JustifyLine( aCanvas, X, Y, Flags, aRect, FFormattedLines[LineNumber], length(FFormattedLines[LineNumber]))
         else
         begin
            exportInfo.Text := FFormattedLines[LineNumber];
            exportInfo.Xpos := X;
            exportInfo.Ypos := Y;
            exportInfo.Font := Font;
            exportInfo.Alignment := AAlignment;
            exportInfo.BGColor := color;
            exportInfo.ControlWidth := self.Width;
            exportInfo.ControlHeight := self.Height;
            exportInfo.ControlTransparent := self.Transparent;
            exportInfo.Column := self.XLColumn;
            exportInfo.ControlName := self.Name;
            ParentReport.ExportFilter.TextOutRec(exportInfo);
         end;
    end;
    Y := Y + LineHeight;
  end;

begin
  Flags := 0;
  AFExpanded := 0;
  //OrgWidth := aWidth;
  ExportingControlName := self.Name;
  LineHeight := font.size / YFactor;
  HasSaved := false;
  //if (FPrintCaption <> '') and assigned(FOnPrint) then
  if assigned(FOnPrint) then
  begin
    SavedCaption := FPrintCaption;
    NewCaption := FprintCaption;
    FOnPrint(Self, NewCaption);

    aHeight := Size.Height;
    LineHeight := font.size / YFactor;

    if NewCaption <> FPrintCaption then
    begin
      FPrintCaption := NewCaption;
      FormatLines;
      HasSaved := true;
    end;
  end;
  FormatLines;
  {if not Autosize then }aWidth := Size.Width;
  // export the control background
  if parentreport.Exporting and not Transparent and ( Color <> clWhite) then
  begin
         framebit := TQRShape.Create(self);
         framebit.Name := self.Name;
         framebit.Brush.style := bsSolid;
         framebit.Pen.Style := psclear;
         framebit.Brush.color := color;
         framebit.left := XPos(ALeft);
         framebit.top := YPos(ATop);
         framebit.Width := XPos(aWidth);
         framebit.Height := YPos( AFExpanded + Size.height);
         TQRExportFilter(parentreport.ExportFilter).acceptgraphic( framebit.left, framebit.top, framebit );
         framebit.Free;
  end;

  if ParentReport.FinalPass then
    if Frame.AnyFrame then
    begin
      if Frame.DrawTop then
        aTop := aTop + round(Frame.Width / 72 * 254 );
      if Frame.DrawLeft then
        aLeft := aLeft + round(Frame.Width / 72 * 254 )
  end;
  { Get our rectangle for the next line }
  aRect := Rect(0, 0, XSize(aWidth), YSize(LineHeight));

  AAlignment := Alignment;
  aHeight := Size.Height;
  ControlBottom := aTop + aHeight + 1;
  Y := aTop;
  X := aLeft;

  HasExpanded := false;
  if PrintFinished then
    FCurrentLine := 0;

  while (FCurrentLine <= FFormattedLines.Count - 1) and CanPrint do
  begin
    PrintLine(FCurrentLine);
    inc(FCurrentLine);
  end;
  if (FCurrentLine <= FFormattedLines.Count - 1) and AutoStretch then
    PrintFinished := false
  else
    PrintFinished := true;

  if HasSaved then
    FPrintCaption := SavedCaption;

  if (ParentReport.FinalPass or ParentReport.Exporting) and Frame.AnyFrame then
    TQRFixFrame(Frame).PaintIt(aCanvas, rect(XPos(ALeft- round(Frame.Width / 72 * 254 )),
        YPos(ATop- round(Frame.Width / 72 * 254 )),
        XPos(ALeft + aWidth), YPos(Atop + Size.height + AFExpanded)), XFactor, YFactor);

end;

procedure TQRCustomLabel.Print(OfsX, OfsY : integer);
var
  aCanvas : TCanvas;
  lineht : extended;
begin
  if IsEnabled then
  begin
    aCanvas := nil;
    lineht := Font.size / YFactor;
    //showmessage('line ht : ' + floattostr(lineht));
    PrintToCanvas(aCanvas, OfsX + Size.Left, OfsY + Size.Top, Size.Width, Size.Height, lineht, AutoStretch);
//    inherited Print(OfsX, OfsY);
  end;
end;

procedure TQRCustomLabel.SetAutoStretch(Value : boolean);
begin
  FAutoStretch := Value;
  //Invalidate;
end;

procedure TQRCustomLabel.SetWidecaption(Value : widestring);
begin
  FWidecaption := Value;
  FWideprintcaption := Value;
  DoneFormat := false;
  FormatLines;
  //Invalidate;
end;

procedure TQRCustomLabel.SetCaption(Value : string);
begin
  FCaption := Value;
  FPrintCaption := Value;
  DoneFormat := false;
  FormatLines;
  //Invalidate;
end;

procedure TQRCustomLabel.SetName(const Value: TComponentName);
begin
  if ((Caption = '') or (Caption = Name)) then
    Caption := Value;
  inherited SetName(Value);
end;

{procedure TQRCustomLabel.SetParent(AParent : TWinControl);
begin
  inherited SetParent(AParent);
  FormatLines;
end;
}

procedure TQRCustomLabel.SetAlignment(Value : TAlignment);
begin
  inherited SetAlignment(Value);
end;

procedure TQRCustomLabel.SetWordWrap(Value : boolean);
begin
  FWordWrap := Value;
  //Invalidate;
end;

{ TQRLabel }

{ TQRMemo }
function TQRMemo.GetCaptionBased : boolean;
begin
  Result := false;
end;

procedure TQRMemo.Print(OfsX, OfsY : integer);
begin
{  if (Lines.Count > 0) then}
  Caption := '';
  inherited Print(OfsX, OfsY);
  Caption := Name;
end;

procedure TQRMemo.GetExpandedHeight(var newheight : extended );
var
    temp : double;
var
     Nlines : integer;
     lineheight : extended;
     function aLineHeight(Line : string) : integer;
     begin
        if HasParent then
        begin
            temp := ParentReport.TextHeight(Font, Line);
            result := round(temp*Zoom/100);
        end
        else
          Result := Font.size;
     end;
begin
      FormatLines;
      lineheight := aLineHeight( 'W' );
      Nlines := FFormattedLines.Count;
      newheight := nlines * (lineheight);
end;

{ TQRDBText }

constructor TQRDBText.Create(AOwner : TComponent);
begin
  inherited Create(AOwner);
  DataSourceName := '';
  //ComboBox := nil;
  IsMemo := false;
end;

procedure TQRDBText.GetExpandedHeight(var newheight : extended );
var
     Nlines : integer;
     lineheight : integer;
     function aLineHeight(Line : string) : integer;
     var
        temp : double;
     begin
        if HasParent then
        begin
            temp := ParentReport.TextHeight(Font, Line);
            result := round(temp*Zoom/100);
        end
        else
          Result := Font.size;
     end;
begin
      self.getfieldstring( FPrintCaption );
      FormatLines;
      lineheight := aLineHeight( 'Wy' );
      Nlines := FFormattedLines.Count;
      newheight := nlines * (lineheight);
end;

procedure TQRDBText.GetFieldString( var DataStr : string);
begin
  if IsEnabled then
  begin
    if FieldOK then
    begin
      if FDataSet.DefaultFields then
        Field := FDataSet.Fields[FieldNo];
    end
    else
      Field := nil;
    if assigned(Field) then
    begin
      try
        if (Field is TMemoField) or
           (Field is TBlobField) then
        begin
          // caution : Lines is a property of self
          Lines.Text := TMemoField(Field).AsString;
        end
        else
          if (Mask = '') or (Field is TStringField) then
            if not (Field is TBlobField) then
              DataStr := Field.DisplayText
            else
              DataStr := Field.AsString
          else
          begin
            if (Field is TIntegerField) or
               (Field is TSmallIntField) or
               (Field is TWordField) then
               DataStr := FormatFloat(Mask, TIntegerField(Field).Value * 1.0)
            else if (Field is TBCDField) or
                 (Field is TFmtBCDField) then
                 DataStr := FormatFloat(Mask,TNumericField(Field).Value)
            else if (Field is TFloatField) or
                 (Field is TCurrencyField)then
                 DataStr := FormatFloat(Mask,TFloatField(Field).Value)
            else if (Field is TDateTimeField) or
                   (Field is TDateField) or
                   (Field is TTimeField) then
                  DataStr := FormatDateTime(Mask, TDateTimeField(Field).Value);
          end;
      except
        DataStr := '';
      end;
    end else
      DataStr := '';
  end;
end;

procedure TQRDBText.SetDataSet(Value : TDataSet);
begin
  FDataSet := Value;
  if Value <> nil then
    Value.FreeNotification(self);
end;

function TQRDBText.GetCaptionBased : boolean;
begin
  Result := not IsMemo;
end;

procedure TQRDBText.SetDataField(Value : string);
begin
  FDataField := Value;
  Caption := Value;
end;

procedure TQRDBText.Loaded;
var
  aComponent : TComponent;
begin
  inherited Loaded;
  if DataSourceName<>'' then
  begin
    aComponent := Owner.FindComponent(DataSourceName);
    if (aComponent <> nil) and (aComponent is TDataSource) then
      DataSet:=TDataSource(aComponent).DataSet;
  end;
end;

procedure TQRDBText.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) then
    if AComponent = FDataSet then
      FDataSet := nil;
end;

procedure TQRDBText.SetMask(Value : string);
begin
  FMask := Value;
end;

procedure TQRDBText.Prepare;
begin
  inherited Prepare;
  if assigned(FDataSet) then
  begin
    Field := FDataSet.FindField(FDataField);
    if Field <> nil then
    begin
      FieldNo := Field.Index;
      FieldOK := true;
      if (Field is TMemoField) or (Field is TBlobField) then
      begin
        FPrintCaption := '';
        IsMemo := true;
      end
        else IsMemo := false;
    end;
  end else
  begin
    Field := nil;
    FieldOK := false;
  end;
end;

procedure TQRDBText.Print(OfsX, OfsY : integer);
begin
  if IsEnabled then
  begin
  {
    if FieldOK then
    begin
      if FDataSet.DefaultFields and false then
        Field := FDataSet.Fields[FieldNo];
    end
    else
      Field := nil;
  }
    if assigned(Field) then
    begin
      try
        if (Field is TMemoField) or
           (Field is TBlobField) then
        begin
          Lines.Text := TMemoField(Field).AsString;
        end
        else
          if (Mask = '') or (Field is TStringField) and not (Field is TBlobField) then
          begin
              FPrintCaption := Field.AsString;
              if FPrintCaption='' then FPrintCaption := 'fieldname ' + Field.FieldName;
          end
          else
          begin
            if (Field is TIntegerField) or
               (Field is TSmallIntField) or
               (Field is TWordField) then
                   FPrintCaption := FormatFloat(Mask, TIntegerField(Field).Value * 1.0)
            else if (Field is TBCDField) or
                    (Field is TFMTBCDField) then
                       FPrintCaption := FormatFloat(Mask,TNumericField(Field).Value)
            else if (Field is TFloatField) or
                 (Field is TCurrencyField) then
                    FPrintCaption := FormatFloat(Mask,TFloatField(Field).Value)
            else if (Field is TDateTimeField) or
                   (Field is TDateField) or
                   (Field is TTimeField) then
                       FPrintCaption := FormatDateTime(Mask,TDateTimeField(Field).Value);
          end;
      except
        //FPrintCaption := '';
      end;
    end else
      FPrintCaption := '';
    DoneFormat := false;
    //showmessage('Print caption : ' + caption);
    inherited Print(OfsX,OfsY);
  end;
end;

procedure TQRDBText.UnPrepare;
begin
  Field := nil;
  inherited UnPrepare;
  if DataField <> '' then
    SetDataField(DataField) { Reset component caption }
  else
    SetDataField(Name);
end;

function TQRDBText.UseRightToLeftAlignment: Boolean;
begin
  Result := QRDBUseRightToLeftAlignment(Self, Field);
end;

{ TQRExpr }

constructor TQRExpr.Create(AOwner : TComponent);
begin
  inherited Create(AOwner);
  Evaluator := TQREvaluator.Create;
  FExpression := '';
  FMask := '';
end;

destructor TQRExpr.Destroy;
begin
  Evaluator.Free;
  inherited Destroy;
end;

function TQRExpr.GetValue : TQREvResult;
begin
  if Evaluator.Prepared then
    result := Evaluator.Value
  else
  begin
    result.Kind := resError;
  end;
end;

procedure TQRExpr.Reset;
begin
   Evaluator.Reset;
end;

procedure TQRExpr.SetMaster(AComponent : TComponent);
begin
  FMaster := AComponent;
end;

procedure TQRExpr.QRNotification(Sender : TObject; Operation : TQRNotifyOperation);
begin
  inherited QRNotification(Sender, Operation);
  case Operation of
    qrMasterDataAdvance : Evaluator.DoAggregate;
  end;
end;


procedure TQRExpr.Prepare;
begin
  inherited Prepare;
  Evaluator.DataSets := ParentReport.AllDataSets;
  Evaluator.Environment := ParentReport.Functions;
  Evaluator.Prepare(FExpression);
  if assigned(FMaster) then
  begin
    if Master is TQuickRep then
      TCustomQuickRep(Master).AddNotifyClient(Self)
    else
      if Master is TQRSubDetail then
        TQRSubDetail(Master).AddNotifyClient(Self);
  end else
    if Evaluator.IsAggreg then ParentReport.AddNotifyClient(Self);
  Reset;
end;

procedure TQRExpr.UnPrepare;
begin
  Evaluator.DataSets := nil;
  Evaluator.UnPrepare;
  inherited UnPrepare;
  SetExpression(Expression); { Reset component caption... }
end;

procedure TQRExpr.Print(OfsX, OfsY : integer);
var
  aValue : TQREvResult;
begin
  if expression = 'COUNT' then
       Ofsx := OfsX+0;
  if IsEnabled then
  begin
    aValue := Evaluator.Value;
    case aValue.Kind of
      resInt : FPrintCaption := FormatFloat(Mask, aValue.IntResult * 1.0);
      // unicode value assigned
      //resString : FPrintCaption := aValue.StringVal;
      resString : FPrintCaption := aValue.StringVal;
      resDouble :
      begin
          if pos('%m', Mask) > 0 then
             FPrintCaption := Format(Mask,[aValue.DblResult])
          else
             FPrintCaption := FormatFloat(Mask,aValue.DblResult);
      end;
      resBool : if aValue.booResult then FPrintCaption := 'True' else FPrintCaption := 'False'; {<-- do not resource }
      //resError : FPrintCaption := aValue.StringVal;
      resError : Caption := aValue.StringVal;
    end;
    inherited Print(OfsX, OfsY);
    if ResetAfterPrint then Reset;
    //aValue.Free;
  end;
end;

procedure TQRExpr.SetExpression(Value : string);
begin
  FExpression := Value;
  if Value='' then
    Caption := '(' + SqrNone + ')'
  else
    Caption := Value;
  //Invalidate;
end;

procedure TQRExpr.SetMask(Value : string);
begin
  FMask := Value;
  SetExpression(Expression);
end;

{ TQRSysData }

constructor TQRSysData.Create(AOwner : TComponent);
begin
  inherited Create(AOwner);
  FText := '';
  CreateCaption;
end;

procedure TQRSysData.Print(OfsX,OfsY : integer);
begin
  case FSysData of
    qrsTime : Caption := FText + FormatDateTime('t',system.SysUtils.Time);
    qrsDate : Caption := FText + FormatDateTime('c',system.SysUtils.Date);
    qrsDateTime : Caption := FText + FormatDateTime('c',Now);
    qrsPageNumber : Caption := FText + IntToStr(ParentReport.PageNumber);
    qrsReportTitle: Caption := FText + ParentReport.ReportTitle;
    qrsDetailCount: if ParentReport is TQuickRep then
      Caption := FText+IntToStr(TQUickRep(ParentReport).RecordCount);
    qrsDetailNo : if ParentReport is TQuickRep then
      Caption := FText+IntToStr(TQuickRep(ParentReport).RecordNumber);
  end;
  inherited Print(OfsX,OfsY);
end;

procedure TQRSysData.CreateCaption;
begin
  case FSysData of
    qrsTime : Caption := FText + '(' + SqrTime + ')';
    qrsDate : Caption := FText + '(' + SqrDate + ')';
    qrsDateTime : Caption := FText + '(' + SqrDateTime + ')';
    qrsPageNumber : Caption := FText + '(' + SqrPageNum + ')';
    qrsReportTitle: Caption := FText + '(' + SqrReportTitle + ')';
    qrsDetailCount: Caption := FText + '(' + SqrDetailCount + ')';
    qrsDetailNo : Caption := Ftext + '(' + SqrDetailNo + ')';
  end;
  //Invalidate;
end;

procedure TQRSysData.SetQRData(Value : TQRSysDataType);
begin
  FSysData := Value;
  CreateCaption;
end;

procedure TQRSysData.SetText(Value : String);
begin
  FText := Value;
  CreateCaption;
end;

{ TQRShape }
constructor TQRShape.Create(AOwner : TComponent);
begin
  inherited Create(AOwner);
  width := 65;
  Height := 65;
  FPen := TPen.Create;
  FBrush := TBrush.Create;
end;

destructor TQRShape.Destroy;
begin
  FBrush.Free;
  FPen.Free;
  inherited Destroy;
end;

procedure TQRShape.StyleChanged(Sender : TObject);
begin
  //invalidate;
end;

procedure TQRShape.SetShape(Value : TQRShapeType);
begin
  if FShape <> value then
  begin
    FShape := Value;
    //Invalidate;
  end
end;

procedure TQRShape.SetBrush(Value : TBrush);
begin
  FBrush.Assign(Value);
end;

procedure TQRShape.SetPen(Value : TPen);
begin
   //FPen.Assign(Value);
   FPen := value;
end;

procedure TQRShape.SetRoundFactor(Value : single);
begin
  if FRoundFactor <> Value then
  begin
    FRoundFactor := Value;
    //Invalidate;
  end;
end;

procedure TQRShape.Print(OfsX,OfsY : Integer);
begin
  if parentreport.Exporting and IsEnabled then   // 3/06/04 bug fix
  begin
         TQRExportFilter(ParentReport.ExportFilter).acceptgraphic(XPos(OfsX + self.Size.Left),
                              YPos(OfsY+ self.size.top ), self );
  end;
end;

{$ifdef QRIMAGE}
{ TQRHTMLImage }
constructor TQRHTMLImage.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
end;

destructor TQRHTMLImage.Destroy;
begin
  inherited Destroy;
end;

procedure TQRHTMLImage.Print(OfsX,OfsY : Integer);
begin
  if parentreport.Exporting then
  begin
         TQRExportFilter(ParentReport.ExportFilter).acceptgraphic( XPos(OfsX + self.Size.Left),
                                                              YPos(OfsY+ self.size.top ), self );
  end;
end;
{ TQRDBImage }

constructor TQRDBImage.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 105;
  Height := 105;
  FPicture := TBitmap.Create;
  FPicture.OnChange := PictureChanged;
  FCenter := True;
end;

destructor TQRDBImage.Destroy;
begin
  FPicture.Free;
  inherited Destroy;
end;

procedure TQRDBImage.Prepare;
begin
  inherited Prepare;
  if assigned(FDataSet) then
  begin
    FField := DataSet.FindField(FDataField);
    if Field is TBlobField then
    begin
      FPicture.Assign(Field);
    end;
  end else
    FField := nil;
end;

// return value in screen pixels
procedure TQRDBImage.GetExpandedHeight(var newheight : extended );
var
  DrawPict: TBitmap;
begin
    newheight := self.Height; // default in case of failure.
    DrawPict := TBitmap.Create;
    drawpict.Width :=100;
    drawpict.Height := 100;
    try
      if assigned(FField) and (FField is TBlobField) then
      begin
        DrawPict.Assign(FField);
        newheight := DrawPict.Height;
      end
    finally
       drawpict.free;
    end;
end;

procedure TQRDBImage.GetFieldString( var DataStr : string);
begin
end;

procedure TQRDBImage.Print(OfsX, OfsY : integer);
begin
  if parentreport.Exporting then
  begin
         TQRExportFilter(ParentReport.ExportFilter).acceptgraphic( XPos(OfsX + self.Size.Left),
                              YPos(OfsY+ self.size.top ), self );
  end;
end;

procedure TQRDBImage.UnPrepare;
begin
  FField := nil;
  inherited UnPrepare;
end;

procedure TQRDBImage.SetDataSet(Value: TDataSet);
begin
  FDataSet := Value;
  if Value <> nil then Value.FreeNotification(Self);
end;

procedure TQRDBImage.SetDataField(const Value: string);
begin
  FDataField := Value;
end;

procedure TQRDBImage.SetCenter(Value: Boolean);
begin
  if FCenter <> Value then
  begin
    FCenter := Value;
  end;
end;

procedure TQRDBImage.SetPicture(Value: TBitmap);
begin
  FPicture.Assign(Value);
end;

procedure TQRDBImage.SetStretch(Value: Boolean);
begin
  if FStretch <> Value then
  begin
    FStretch := Value;
  end;
end;

procedure TQRDBImage.PictureChanged(Sender: TObject);
begin
  FPictureLoaded := True;
end;

procedure TQRDBImage.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) and (AComponent = DataSet) then
    DataSet := nil;
end;

procedure TQRDBImage.LoadPicture;
begin
  if not FPictureLoaded and (Field is TBlobField) then
    Picture.Assign(FField);
end;
 {$endif}


{ TQRExprMemo }

type
  TMemoEvaluator = class(TQREvaluator)
  public
    Line : integer;
    Position : integer;
  end;

constructor TQRMerger.Create;
begin
  FOrgLines := TStringList.Create;
  FMergedLines := nil;
  FMerged := false;
  FPrepared := false;
  Expressions := nil;
  FDataSets := TList.Create;
end;

destructor TQRMerger.Destroy;
begin
  if Prepared then UnPrepare;
  if FOrgLines <> nil then
    FOrgLines.Free;
  if FDataSets <> nil then
    FDataSets.Free;
  inherited Destroy;
end;

function TQRMerger.GetOrgLines : TStrings;
begin
  Result := FOrgLines;
end;

function TQRMerger.GetMergedLines : TStrings;
begin
  if Merged then
    Result := FMergedLines
  else
    Result := nil;
end;

procedure TQRMerger.SetOrgLines(Value : TStrings);
begin
  if FOrgLines <> nil then
    FOrgLines.Free;
  FOrgLines := Value;
end;

procedure TQRMerger.Prepare;
var
  I, start, stop, Len : integer;
  Expr : String;
  aLine : string;
  aEvaluator : TMemoEvaluator;
begin
  if Prepared then UnPrepare;
  Expressions := TList.Create;
  FMergedLines := TStringList.Create;
  if Lines.Count > 0 then
  begin
    FStrippedLines := TStringList.Create;
    try
      for I := 0 to Lines.Count - 1 do
      begin
        aLine := FOrgLines[I];
        Start := AnsiPos('{', aLine);
        while Start > 0 do
        begin
          stop := AnsiPos('}', aLine);
          Len := Stop - Start - 1;
          if Len > 0 then
          begin
            Expr := copy(aLine, start + 1, Len);
            Delete(aLine, Start, Len + 2);
            aEvaluator := TMemoEvaluator.Create;
            aEvaluator.DataSets := DataSets;
            aEvaluator.Prepare(Expr);
            aEvaluator.Line := I;
            aEvaluator.Position := Start;
            Expressions.Add(aEvaluator);
          end;
          Start := AnsiPos('{', aLine);
        end;
        FStrippedLines.Add(aLine);
      end;
    finally
      FPrepared := true;
    end;
  end;
end;

procedure TQRMerger.UnPrepare;
var
  I : integer;
begin
  if Prepared then
  try
    for I := 0 to Expressions.Count - 1 do
      TMemoEvaluator(Expressions[I]).Free;
    FStrippedLines.Free;
  finally
    FPrepared := false;
    FMerged := false;
  end;
  FMergedLines.Free;
  Expressions.Free;
end;

procedure TQRMerger.Merge;
var
  I : integer;
  aResult : TQREvResult;
  Replacement : string;
  aLine : string;
begin
  if (Expressions.Count > 0) then
  begin
    if Merged then
      FMergedLines.Clear;
    FMergedLines.Assign(FStrippedLines);
    for I := Expressions.Count - 1 downto 0 do
    begin
      with TMemoEvaluator(Expressions[I]) do
      begin
        aResult := Value;
        case aResult.Kind of
          resInt : Replacement := IntToStr(aResult.IntResult);
          resDouble : Replacement := FloatToStr(aResult.dblResult);
          resString : Replacement := aResult.StringVal;
          resError : Replacement := '';
        end;
        aLine := FMergedLines[Line];
        Insert(Replacement, aLine, Position);
        FMergedLines[Line] := aLine;
      end;
    end
  end else
    if not Merged then
      FMergedLines.Assign(FOrgLines);
  FMerged := true;
end;

{ TQRExrMemo component }

constructor TQRExprMemo.Create(AOwner : TComponent);
begin
  inherited Create(AOwner);
  FRemoveBlankLines := false;
end;

function TQRExprMemo.GetCaptionBased : boolean;
begin
  Result := false;
end;

procedure TQRExprMemo.Prepare;
begin
  Merger := TQRMerger.Create;
  Merger.Lines.Assign(Lines);
  Merger.Datasets.Free;  { Free the object already there }
  Merger.Datasets := ParentReport.AllDatasets;
  Merger.Prepare;
  inherited Prepare;
end;

procedure TQRExprMemo.UnPrepare;
begin
  Lines.Assign(Merger.Lines);
  Merger.DataSets := nil;
  Merger.UnPrepare;
  Merger.Free;
  inherited UnPrepare;
end;

procedure TQRExprMemo.Print(OfsX, OfsY : integer);
var
  I, J : integer;
begin
  Caption := '';
  Merger.Merge;
  if Merger.Prepared then
  begin
    if RemoveBlankLines then
    begin
      J := Merger.MergedLines.Count - 1;
      I := 0;
      while I <= J do
      begin
        if Merger.MergedLines[I] = '' then
        begin
          Merger.MergedLines.Delete(I);
          dec(J);
        end else
          inc(I);
      end;
    end;
    Lines := Merger.MergedLines;
    if (Lines.Count > 0) and (Caption > '') then
      Caption := '';
  end;
  inherited Print(OfsX, OfsY);
  Caption := Name;
end;

function TQRDBCalc.GetPrintMask : string;
begin
  Result := Mask;
end;

procedure TQRDBCalc.SetDataField(Value : string);
begin
  FDataField := Value;
  SetOperation(Operation);
end;

procedure TQRDBCalc.SetOperation(Value : TQRCalcOperation);
begin
  FOperation := Value;
  case FOperation of
    qrcSum : Expression := 'Sum('+DataField+')';         {<-- do not resource}
    qrcCount : Expression := 'Count';                    {<-- do not resource}
    qrcMax : Expression := 'Max('+DataField+')';         {<-- do not resource}
    qrcMin : Expression := 'Min('+DataField+')';         {<-- do not resource}
    qrcAverage : Expression := 'Average('+DataField+')'; {<-- do not resource}
  end
end;

procedure TQRDBCalc.SetPrintMask(Value : string);
begin
  Mask := Value;
end;

end.
