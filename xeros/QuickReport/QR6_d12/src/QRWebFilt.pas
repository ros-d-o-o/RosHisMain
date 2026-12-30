unit QRWebFilt;
////////////////////////////////////////////////////////////////////////////
//  Unit : QRWebFilt.pas
//
//  TQRGAbstractExportFilter -> TQRGHTMLDocumentFilter
//
//  The new HTML Export document filter class -
//   No lines, columns or text entries.
//
//  (c) 2001 QBS Software
//      Upgraded to be multi-page  29th September 2001
//      Right align bug fixed 11th October
//      Center align bug fixed 14th October
//      Stuff spaces with &nbsp;  ..
//      Change text coords to pixels. Add VertAdjust to HRule   ..
//      Suppress 'next' on final page
//      Add 'FirstLastLinks', 'FinalPage' property
//      25/11/02 add proportional control
//      24th Feb 2002 Added JPEG file saves
//      3rd March 2002 Added concat, linkfontname
//      21/12/2003 QR 4 added TQRHTMLFilt component
//      20-01-2005  This copy has a special single form multipage mode
//      see comments marked 'SINGLE FORM'
//      16/03/2010 Multipage mode fixed by Henk van Bokhorst
//      16/03/2010 Constants for 'Next Page' etc added
//      14/04/2010 fixed export to stream bug. See 'Finish'.
//      06/10/2015  added acceptImageURL method
//      19/01/2016  amended 'setSatus to make it safe
//                  added  scrollTop=0 to frame in Post button click
////////////////////////////////////////////////////////////////////////////
{$define VER36}
{$I QRDEFS.INC}
interface
uses windows, classes, controls, stdctrls,sysutils, graphics, buttons,
     forms, extctrls, dialogs, printers, db, ComCtrls, qrexport,
     QRPrntr, Quickrpt, QR6Const, qrctrls, grimgctrl, jpeg{$ifndef DXE}, system.UITypes{$endif};

type

  TQRGAbstractExportFilter = class(TQRExportFilter)
  private
    FStream : TStream;
    FCharWidth,
    FCharHeight,
    FPaperWidth,
    FPaperHeight : extended;
    FLineCount,
    FColCount : integer;
    FPageProcessed : boolean;
    FFont : TFont;
    FActiveFont : TFont;
    FControlName : string;
  protected
     function GetEncoding : TTextEncoding;
     procedure SetEncoding( value : TTextEncoding);
    function GetText(X, Y : extended; var Font : TFont) : string;
    function GetFilterName : string; override;
    function GetDescription : string; override;
    function GetExtension : string; override;
    procedure WriteToStream(const AText : string);
    procedure WriteLnToStream(const AText : string);
    procedure CreateStream(Filename : string); virtual;
    procedure CloseStream; virtual;
    procedure ProcessPage; virtual;
    procedure StorePage; virtual;
    property Stream : TStream read FStream write FStream;
    property PageProcessed : boolean read FPageProcessed write FPageProcessed;
    property CharWidth : extended read FCharWidth write FCharWidth;
    property CharHeight : extended read FCharHeight write FCharHeight;
    property PaperWidth : extended read FPaperWidth write FPaperWidth;
    property PaperHeight : extended read FPaperHeight write FPaperHeight;
    property LineCount : integer read FLineCount write FLineCount;
    property ColCount : integer read FColCount write FColCount;
  public
    constructor Create( filename : string ); override;
    procedure Start(PaperWidth, PaperHeight : integer; Font : TFont); override;
    procedure Finish; override;
    procedure EndPage; override;
    procedure NewPage; override;
    procedure AcceptGraphic( Xoff, Yoff : extended; GControl : TControl); override;
    procedure TextOut(X, Y : extended; Font : TFont; BGColor : TColor;
               Alignment : TAlignment; Text : string); override;
    property TextEncoding : TTextencoding read GetEncoding write setEncoding;
  end;


  TQRGHTMLDocumentFilter = class(TQRGAbstractExportFilter)
  private
    FFreeStream : boolean;         
    FPageLength : integer;
    FBodyColor : TColor;
    FBackgroundPic : String;
    FFirstReport : boolean;
    FReportNumber : integer;
    FExtraBody : String;
    FPageNumber : longint;
    FNextPicnum : longint;
    FNextTextNum : longint;
    FPageMaxY : integer;
    HTMFirstPage : boolean;
    HTMLastPage : boolean;
    FSplittersToClose : TStringlist;
    FDropDownsToLoad : TStringlist;
    FStylesheet : TStringlist;
    function getTransparentTextBG : boolean;
    procedure setTransparentTextBG( value : boolean);
    function getPictureDir : string;
    procedure setPictureDir( value : string);
    function getMultiPage : boolean;
    procedure setMultiPage( value : boolean);
    function getFinalPage : integer;
    procedure setFinalPage( value : integer);
    function getFirstLastLinks :boolean;
    procedure setFirstLastLinks( value : boolean);
    function getPageLinks :boolean;
    procedure setPageLinks( value : boolean);
    function getConcatenate : boolean;
    procedure setConcatenate( value : boolean);
    function getConcatCount : integer;
    procedure setConcatCount( value : integer);
    procedure setLinkFontHeight( value : integer);
    function getLinkFontHeight : integer;
    function getLinkFontName : string;
    procedure setLinkFontName( value : string);
  protected
    function GetFilterName : string; override;
    function GetDescription : string; override;
    function GetExtension : string; override;
    function GetStreaming : boolean; override;
    procedure CreateStream(Filename : string); override;
    procedure CloseStream; override;
    procedure OutputJavaScript;
  private
    SearchCode : boolean;
    IndexCode : boolean;
    PostCode : boolean;
    GetCode : boolean;
    zoomCode : boolean;
    javalist : TStringlist;
    FEnableJavascript : boolean;
    parentreport : TCustomQuickrep;
    doneHintBox : boolean;
    procedure FixUpJavascript;
  public
    LinkPrefix : string;
    constructor Create( filename : string ); override;
    procedure EnableJavascript( qrep : TCustomQuickrep);
    procedure StorePage; override;
    procedure TextOutRec( ExportInfo : TExportInfoRec); override;
    procedure TextOut(X, Y : extended; Font : TFont; BGColor : TColor;
               Alignment : TAlignment; Text : string); override;
    procedure ProcessPage; override;
    procedure Start(PaperWidth, PaperHeight : integer; Font : TFont); override;
    procedure Finish; override;
    procedure SetHTMLBody( BodyCol : TColor; BGPic, BExtra : string );
    property TransparentTextBG : boolean read getTransparentTextBG  write setTransparentTextBG;
    procedure NewPage; override;
    procedure EndPage; override;
    procedure EndConcat;
    procedure acceptImageURL( htmlImg : TQRHTMLImage; xp, yp : integer );
    procedure acceptHTMLTag( anstr : string; yp : integer );
    procedure AcceptGraphic( Xoff, Yoff : extended; GControl : TControl); override;
    procedure AcceptControl( Xoff, Yoff : extended; GControl : TControl);
    property PictureDir : string read getPictureDir write setPictureDir;
    property MultiPage : boolean read getMultiPage  write setMultiPage;
    property PageLinks : boolean read getPageLinks  write setPageLinks;
    property PageLength : integer read FPageLength write FPageLength;
    property FinalPage : integer read getFinalPage write setFinalPage;
    property FirstLastLinks : boolean read getFirstLastLinks write setFirstLastLinks;
    property Stream;
    property FreeStream : boolean read FFreeStream write FFreeStream;
    property Concat : boolean read getConcatenate write setConcatenate;
    property ConcatCount : integer read getConcatCount write setConcatCount;
    property LinkFontSize : integer read getLinkFontHeight write setLinkFontHeight;
    property LinkFontName : string read getLinkFontName write setLinkFontName;
    property TextEncoding;
  end;

  TQRHTMLFilter = class(TComponent)
  protected
  private
     FImageLinkPrefix : string;
     FPagelinkPrefix : string;
    //function getTransparentTextBG : boolean;
    //procedure setTransparentTextBG( value : boolean);
    function GetEncoding : TTextEncoding;
    procedure SetEncoding( value : TTextEncoding);
    function getPictureDir : string;
    procedure setPictureDir( value : string);
    function getMultiPage : boolean;
    procedure setMultiPage( value : boolean);
    function getFinalPage : integer;
    procedure setFinalPage( value : integer);
    function getFirstLastLinks :boolean;
    procedure setFirstLastLinks( value : boolean);
    function getPageLinks :boolean;
    procedure setPageLinks( value : boolean);
    function getConcatenate : boolean;
    procedure setConcatenate( value : boolean);
    function getConcatCount : integer;
    procedure setConcatCount( value : integer);
    procedure setLinkFontHeight( value : integer);
    function getLinkFontHeight : integer;
    function getLinkFontName : string;
    procedure setLinkFontName( value : string);
    //function getPageLength : integer;
    //procedure setPageLength( value : integer);
  public
    constructor Create(AOwner : TComponent); override;
    destructor Destroy; override;
  published
    property ImageLinkPrefix : string read FImageLinkPrefix write FImageLinkPrefix;
    property PagelinkPrefix : string read FPagelinkPrefix write FPagelinkPrefix;
    property PictureDir : string read getPictureDir write setPictureDir;
    property MultiPage : boolean read getMultiPage  write setMultiPage;
    property PageLinks : boolean read getPageLinks  write setPageLinks;
    //property PageLength : integer read getPageLength write setPageLength;
    property FinalPage : integer read getFinalPage write setFinalPage;
    property FirstLastLinks : boolean read getFirstLastLinks write setFirstLastLinks;
    property Concat : boolean read getConcatenate write setConcatenate;
    property ConcatCount : integer read getConcatCount write setConcatCount;
    property LinkFontSize : integer read getLinkFontHeight write setLinkFontHeight;
    property LinkFontName : string read getLinkFontName write setLinkFontName;
    property TextEncoding : TTextencoding read GetEncoding write setEncoding;
  end;

  var
  _l_lob : boolean;
   function basename( fname : string ) : string;


implementation
uses QRWebControls, qrwebscript, qrwebscript2;
  var
    HTMTransparentTextBG : boolean;
    HTMFinalPage : integer;
    //HTMPageLength : integer;
    HTMMultiPage : boolean;
    HTMPageLinks : boolean;
    HTMConcatenate : boolean;
    HTMConcatCount : integer;
    HTMFirstLastLinks : boolean;
    HTMPictureDir : string;
    HTMLinkFontName : string;
    HTMLinkFontHeight : integer;
    mmToPix : extended;
    HTMLEncoding : TTextEncoding;

function EntityReplace( ctext : string ) : string;
begin
     result :=  stringreplace( ctext, '&', '&amp;', [rfReplaceAll] ); // must be first
     result :=  stringreplace( result, '<', '&lt;', [rfReplaceAll] );
     result :=  stringreplace( result, '>', '&gt;', [rfReplaceAll] );
     result :=  stringreplace( result, '''', '&apos;', [rfReplaceAll] );
     result :=  stringreplace( result, '"', '&quot;', [rfReplaceAll] );
     result :=  stringreplace( result, '£', '&pound;', [rfReplaceAll] );
end;

constructor TQRHTMLFilter.Create(AOwner : TComponent);
begin
  inherited Create(AOwner);
  QRExportFilterLibrary.AddFilter(TQRGHTMLDocumentFilter);
end;

destructor TQRHTMLFilter.Destroy;
begin
  QRExportFilterLibrary.RemoveFilter(TQRGHTMLDocumentFilter);
  inherited Destroy;
end;
{
function TQRHTMLFilter.getTransparentTextBG : boolean;
begin
    result := HTMTransparentTextBG;
end;

procedure TQRHTMLFilter.setTransparentTextBG( value : boolean);
begin
     HTMTransparentTextBG := value;
end;
}
function TQRHTMLFilter.getPictureDir : string;
begin
    result := HTMPictureDir;
end;
procedure TQRHTMLFilter.setPictureDir( value : string);
begin
    HTMPictureDir := value;
end;
function TQRHTMLFilter.getMultiPage : boolean;
begin
    result := HTMMultiPage;
end;
procedure TQRHTMLFilter.setMultiPage( value : boolean);
begin
     HTMMultiPage := value;
end;
{
function TQRHTMLFilter.getPageLength : integer;
begin
    result := HTMPageLength;
end;

procedure TQRHTMLFilter.setPageLength( value : integer);
begin
     HTMPageLength := value;
end;
}

function TQRHTMLFilter.GetEncoding : TTextEncoding;
begin
     result := HTMLEncoding;
end;

procedure TQRHTMLFilter.SetEncoding( value : TTextEncoding);
begin
     HTMLEncoding := value;
end;

function TQRHTMLFilter.getFinalPage : integer;
begin
    result := HTMFinalPage;
end;
procedure TQRHTMLFilter.setFinalPage( value : integer);
begin
     HTMFinalPage := value;
end;

function TQRHTMLFilter.getFirstLastLinks :boolean;
begin
    result := HTMFirstLastLinks;
end;
procedure TQRHTMLFilter.setFirstLastLinks( value : boolean);
begin
     HTMFirstLastLinks := value;
end;
function TQRHTMLFilter.getPageLinks :boolean;
begin
    result := HTMPageLinks;
end;
procedure TQRHTMLFilter.setPageLinks( value : boolean);
begin
     HTMPageLinks := value;
end;
function TQRHTMLFilter.getConcatenate : boolean;
begin
    result := HTMConcatenate;
end;
procedure TQRHTMLFilter.setConcatenate( value : boolean);
begin
     HTMConcatenate := value;
end;
function TQRHTMLFilter.getConcatCount : integer;
begin
    result := HTMConcatCount;
end;
procedure TQRHTMLFilter.setConcatCount( value : integer);
begin
     HTMConcatCount := value;
end;
procedure TQRHTMLFilter.setLinkFontHeight( value : integer);
begin
     HTMLinkFontHeight := value;
end;
function TQRHTMLFilter.getLinkFontHeight : integer;
begin
    result := HTMLinkFontHeight;
end;
function TQRHTMLFilter.getLinkFontName : string;
begin
    result := HTMLinkFontName;
end;
procedure TQRHTMLFilter.setLinkFontName( value : string);
begin
     HTMLinkFontName := value;
end;
{TQRGAbstractExportFilter}
constructor TQRGAbstractExportFilter.Create( filename : string );
begin
      inherited Create( filename);
end;

function TQRGAbstractExportFilter.GetEncoding : TTextEncoding;
begin
     result := HTMLEncoding;
end;

procedure TQRGAbstractExportFilter.SetEncoding( value : TTextEncoding);
begin
     HTMLEncoding := value;
end;

procedure TQRGAbstractExportFilter.AcceptGraphic( Xoff, Yoff : extended; GControl : TControl);
begin
end;

function TQRGAbstractExportFilter.GetFilterName : string;
begin
  result := 'QRAbstract'; // Do not translate
end;

function TQRGAbstractExportFilter.GetDescription : string;
begin
  Result := '';
end;

function TQRGAbstractExportFilter.GetExtension : string;
begin
  Result := '';
end;

procedure TQRGAbstractExportFilter.Start(PaperWidth, PaperHeight : integer; Font : TFont);
begin
  CreateStream(Filename);
  FFont := TFont.Create;
  FActiveFont := TFont.Create;
  FFont.Assign(Font);
  CharHeight := Font.Size * (254 / 72);
  CharWidth := Font.Size * (254 / 72);
  FPaperHeight := PaperHeight;
  FPaperWidth := PaperWidth;
  LineCount := round(PaperHeight / CharHeight);
  FPageProcessed := false;
  inherited Start(PaperWidth, PaperHeight, Font);
end;

procedure TQRGAbstractExportFilter.CreateStream(Filename : string);
begin
  FStream := TFileStream.Create(Filename, fmCreate);
end;

procedure TQRGAbstractExportFilter.CloseStream;
begin
  FStream.Free;
end;

procedure TQRGAbstractExportFilter.WriteToStream(const AText : string);
begin
  finaldoc.Add(atext);
  exit;

  Stream.Write(AText[1], length(AText)*2);
end;

procedure TQRGAbstractExportFilter.WriteLnToStream(const AText : string);
begin
  WriteToStream(AText + #13 + #10);
end;

procedure TQRGAbstractExportFilter.Finish;
var
  enc : TQRTextEncoding;
  ansienc : TMBCSEncoding;
begin
  if not HTMMultiPage and (filename <> '') then
  begin
    enc := TQRTextEncoding.Create;
    ansienc := TMBCSEncoding.Create(1252, 0, 0);
    case TextEncoding of
      AnsiEncoding: finaldoc.SaveToFile(Filename, ansienc);
      ASCIIEncoding: finaldoc.SaveToFile(Filename, enc.ASCII);
      BigEndianUnicodeEncoding:  finaldoc.SaveToFile(Filename, enc.BigEndianUnicode);
      DefaultEncoding: finaldoc.SaveToFile(Filename, enc.ASCII);
      UnicodeEncoding: finaldoc.SaveToFile(Filename, enc.Unicode);
      UTF7Encoding: finaldoc.SaveToFile(Filename, enc.UTF7);
      UTF8Encoding: finaldoc.SaveToFile(Filename, enc.UTF8);
    end;
    enc.Free;
    ansienc.Free;
  end;
  if filename = ''  then
  begin
      finaldoc.SaveToStream(stream);
  end;
  if not HTMMultiPage and (filename <> '' ) then CloseStream;
  FreeAndNil(FFont);
  FreeAndNil(FActiveFont);
  inherited Finish; // doesn't do owt
end;

procedure TQRGAbstractExportFilter.NewPage;
begin
  FPageProcessed := False;
  FActiveFont.Free;
  FActiveFont := TFont.Create;
  inherited NewPage;
end;

procedure TQRGAbstractExportFilter.EndPage;
begin
  ProcessPage;
  inherited EndPage;
end;

procedure TQRGAbstractExportFilter.ProcessPage;
begin
  FPageProcessed := True;
end;

procedure TQRGAbstractExportFilter.StorePage;
begin
end;

procedure TQRGAbstractExportFilter.TextOut(X, Y : extended; Font : TFont;
                      BGColor : TColor; Alignment : TAlignment; Text : string);
begin
end;

function TQRGAbstractExportFilter.GetText(X, Y : extended; var Font : TFont) : string;
begin
end;


{TQRGHTMLDocumentFilter}
function TQRGHTMLDocumentFilter.getTransparentTextBG : boolean;
begin
    result := HTMTransparentTextBG;
end;
procedure TQRGHTMLDocumentFilter.setTransparentTextBG( value : boolean);
begin
     HTMTransparentTextBG := value;
end;
function TQRGHTMLDocumentFilter.getPictureDir : string;
begin
    result := HTMPictureDir;
end;
procedure TQRGHTMLDocumentFilter.setPictureDir( value : string);
begin
    HTMPictureDir := value;
end;
function TQRGHTMLDocumentFilter.getMultiPage : boolean;
begin
    result := HTMMultiPage;
end;
procedure TQRGHTMLDocumentFilter.setMultiPage( value : boolean);
begin
     HTMMultiPage := value;
end;
function TQRGHTMLDocumentFilter.getFinalPage : integer;
begin
    result := HTMFinalPage;
end;
procedure TQRGHTMLDocumentFilter.setFinalPage( value : integer);
begin
     HTMFinalPage := value;
end;
function TQRGHTMLDocumentFilter.getFirstLastLinks :boolean;
begin
    result := HTMFirstLastLinks;
end;
procedure TQRGHTMLDocumentFilter.setFirstLastLinks( value : boolean);
begin
     HTMFirstLastLinks := value;
end;
function TQRGHTMLDocumentFilter.getPageLinks :boolean;
begin
    result := HTMPageLinks;
end;
procedure TQRGHTMLDocumentFilter.setPageLinks( value : boolean);
begin
     HTMPageLinks := value;
end;
function TQRGHTMLDocumentFilter.getConcatenate : boolean;
begin
    result := HTMConcatenate;
end;
procedure TQRGHTMLDocumentFilter.setConcatenate( value : boolean);
begin
     HTMConcatenate := value;
end;
function TQRGHTMLDocumentFilter.getConcatCount : integer;
begin
    result := HTMConcatCount;
end;
procedure TQRGHTMLDocumentFilter.setConcatCount( value : integer);
begin
     HTMConcatCount := value;
end;
procedure TQRGHTMLDocumentFilter.setLinkFontHeight( value : integer);
begin
     HTMLinkFontHeight := value;
end;
function TQRGHTMLDocumentFilter.getLinkFontHeight : integer;
begin
    result := HTMLinkFontHeight;
end;
function TQRGHTMLDocumentFilter.getLinkFontName : string;
begin
    result := HTMLinkFontName;
end;
procedure TQRGHTMLDocumentFilter.setLinkFontName( value : string);
begin
     HTMLinkFontName := value;
end;

function TQRGHTMLDocumentFilter.GetFilterName : string;
begin
  Result := SqrHtmlDocument;
end;

function TQRGHTMLDocumentFilter.GetDescription : string;
begin
  Result := SqrHTMLDocumentForWeb;
end;

function TQRGHTMLDocumentFilter.GetExtension : string;
begin
  Result := 'HTM'; // Do not translate
end;

function TQRGHTMLDocumentFilter.GetStreaming : boolean;
begin
  //Result := not MultiPage;// stream for 1 page report mode
  /// ************** SINGLE FORM
  result := false;
end;

procedure TQRGHTMLDocumentFilter.CreateStream(Filename : string);
begin
  if Filename = '' then
  begin
    FStream := TMemoryStream.Create;
    FreeStream := false;
  end {else
  begin
    FreeStream := true;
    inherited CreateStream(Filename);
  end};
end;

procedure TQRGHTMLDocumentFilter.EnableJavascript( qrep : TCustomQuickrep);
begin
       FEnableJavascript := _l_lob;
       parentreport := qrep;
end;

procedure TQRGHTMLDocumentFilter.CloseStream;
begin
  if FreeStream then
    inherited CloseStream;
end;

// QBS Upgraded HTML filter starts
constructor TQRGHTMLDocumentFilter.Create( filename : string );
begin
   inherited Create( Filename);
   FBackgroundpic := '';
   FBodyColor := clWhite;
   FExtraBody := '';
   HTMTransparentTextBG := false;
   HTMFirstPage := true;
   FFirstReport := true;
   HTMConcatenate := false;
   HTMMultiPage := false;
   HTMPageLinks := false;
   FPageNumber := 1;
   HTMLastPage := false;
   HTMFinalPage := 0;
   FPageLength := 2500;
   HTMPictureDir := '';
   FNextPicnum := 0;
   FNextTextnum := 0;
   HTMLinkFontName := 'Arial';
   HTMLinkFontHeight := 12;
   FReportNumber := 1;
   HTMConcatCount := 1;
   mmToPix := 96.0 / 25.4;
   javalist := TStringlist.Create;
   FSplittersToClose := TStringlist.Create;
   FDropDownsToLoad  := TStringlist.Create;
   FStyleSheet  := TStringlist.Create;
end;
// Give user access to new properties
procedure TQRGHTMLDocumentFilter.SetHTMLBody( BodyCol : TColor; BGPic, BExtra : string );
begin
    FBodyColor := BodyCol;
    FBackGroundPic := BGPic;
    FExtraBody := BExtra;
end;


// QBSS : override method to skip converttoxxx
procedure TQRGHTMLDocumentFilter.ProcessPage;
begin
  FPageProcessed := True;
  StorePage;
end;

// Overridden Start
procedure TQRGHTMLDocumentFilter.Start(PaperWidth, PaperHeight : integer; Font : TFont);
var
    propstr : string;
begin
  doneHintBox := false;
  if not multipage then
  begin
    inherited;  // creates a stream
    propstr := ' bgcolor="'+coltrans( FBodycolor)+'" ';
    if trim(FBackgroundpic) <> '' then
          propstr := propstr + ' background="'+FBackgroundpic+'"';
    if trim(FExtraBody) <> '' then
          propstr := propstr + ' ' + FExtraBody;

    writetostream( '<!DOCTYPE html>' );
    writetostream( '<html>' );
    writetostream( '<head>' );
    writetostream( ' <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />' );
    writetostream( ' <meta name="viewport" content="width=device-width, initial-scale=1" />' );
    writetostream( ' <title>'+self.Filename+'</title>'  );
    outputJavaScript;
    writetostream( '</head>'  );
    writetostream( '<body '+propstr+' onload="formLoaded()">'  );
  end;
end;

// overridden Finish
procedure TQRGHTMLDocumentFilter.Finish;
var
   n : integer;
   divstr : string;
begin

  if not multipage then
  begin
    if not DoneHintBox then
    begin
         DoneHintBox := true;
         divstr := '<DIV ID="hintbox"  data-cont="TQRWebLabel"  class="qrcontrol"'
           +' style="overflow:hidden;visibility:hidden;cursor:default;position:absolute;'
           +'top:28px;left:13px;width:120px;height:40px;text-align:left;font-family:Arial;'
           +'font-size:12pt;font-weight:normal;color:#808080;background-color:#FFFFD1;'
           +'border-style:solid;border-color:#808080;border-width:1px;">Hint</DIV>';
         writetostream(divstr);
         FStylesheet.Add('#hintbox{position: relative;border: 8px solid #666;	-webkit-border-radius: 5px; -moz-border-radius: 5px;border-radius: 5px;-webkit-box-shadow: 2px 2px 4px #888;-moz-box-shadow: 2px 2px 4px #888;	box-shadow: 2px 2px 4px #888;}');
    end;
    writetostream( '</body>' );
    writetostream( '</html>' );
    javalist.Add('function formLoaded(){');
    for n := 0 to FSplittersToClose.Count-1 do
        javalist.Add('   '+FSplittersToClose[n]+'Click();');
    for n := 0 to FDropDownsToLoad.Count-1 do
        javalist.Add(FDropDownsToLoad[n]);
    javalist.Add('}');

  end;
  FixupJavascript;
  // inherited closes the stream. don't in Concat mode
  if not HTMConcatenate and not multipage then
      inherited finish;
  FFirstReport := false;
end;

procedure TQRGHTMLDocumentFilter.EndConcat;
begin
     HTMConcatenate := false;
     multipage := false;
     Finish;
end;

procedure TQRGHTMLDocumentFilter.FixUpJavascript;
var
   n,k : integer;
begin
    if not FEnableJavascript then  exit;
    k := -1;
    for n := 0 to finaldoc.Count-1 do
      if finaldoc[n]='</script>' then
      begin
        k := n;
        break;
      end;
   if k = -1 then exit;
   //javalist.Add('var ReportPageCount = '+inttostr(FPageNumber-1)+';');
   for n := javalist.Count-1 downto 0 do
        finaldoc.Insert(k,javalist[n]);

    k := -1;
    for n := 0 to finaldoc.Count-1 do
      if finaldoc[n]='</style>' then
      begin
        k := n;
        break;
      end;
   if k = -1 then exit;
   //javalist.Add('var ReportPageCount = '+inttostr(FPageNumber-1)+';');
   for n := FStylesheet.Count-1 downto 0 do
        finaldoc.Insert(k,FStylesheet[n]);
end;

procedure TQRGHTMLDocumentFilter.EndPage;
var
     Linkstr, hfilename, hdr, prstr, nextstr, divstr : string;
     firststr, laststr : string;
     n : integer;
     parentrep : TQuickrep;
     enc : TQRTextEncoding;
begin
    try
        parentrep := TQuickrep( self.owner );
        if parentrep.DataSet <> nil 
        then HTMLastPage := ( parentrep.DataSet.Eof and ( HTMConcatcount = FReportNumber ))
        else HTMLastPage := ( (parentrep.QRPrinter.Progress = 100) and ( HTMConcatcount = FReportNumber ));
    except
    end;
    if not MultiPage or HTMFirstPage then
    begin
        if not HTMFirstPage then inc(FPageNumber);
        HTMFirstPage := false;
        exit;
    end;
    // put in links to other pages
    if pagelinks and multipage then
    begin
      hdr := '<div style="position:absolute;top:%-dpx;left:10mm;font-family:' + HTMlinkfontname +
                    ';font-size:%-dpt;'+ 'text-decoration:none;text-align:left;">';
      linkstr := format( hdr, [FPageMaxY + 30, HTMlinkfontheight] );
      prstr := '';
      nextstr := '';
      if not HTMLastPage then
      begin
          hfilename := basename(filename) + format( '%-d.html', [FPageNumber+1] );
          nextstr := '<a href="'+ LinkPrefix + hfilename +'">' + sqrHTMLNextPage + '</a>';
      end;
      if fpagenumber > 1 then
      begin // put in a back link
         hfilename := basename(filename) + format( '%-d.html', [FPageNumber-1] );
         prstr := '<a href="'+ LinkPrefix + hfilename +'">' + sqrHTMLPrevPage + '</a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;'
      end;
      if HTMFirstlastLinks then
      begin
          if (fpagenumber = 1) then // need to know last pageno
          begin
             hfilename := basename(filename) + format( '%-d.html', [HTMFinalPage] );
             laststr := '&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a href="'+ hfilename +'">' + sqrHTMLLastPage + '</a>';
          end;
          if HTMLastPage then
          begin
             hfilename := basename(filename) + format( '%-d.html', [1] );
             firststr := '<a href="'+ LinkPrefix + hfilename +'">' + sqrHTMLFirstPage + '</a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;';
          end;
      end;
      linkstr := linkstr + firststr + prstr + nextstr + laststr + '<br><br></div>';
    end;
    writetostream( linkstr  );
    if not DoneHintBox then
    begin
         DoneHintBox := true;
         divstr := '<DIV ID="hintbox"  data-cont="TQRWebLabel"  class="qrcontrol"'
           +' style="overflow:hidden;visibility:hidden;cursor:default;position:absolute;'
           +'top:28px;left:13px;width:120px;height:40px;text-align:left;font-family:Arial;'
           +'font-size:12pt;font-weight:normal;color:#808080;background-color:#FFFFD1;'
           +'border-style:solid;border-color:#808080;border-width:1px;">Hint</DIV>';
         writetostream(divstr);
         FStylesheet.Add('#hintbox{position: relative;border: 8px solid #666;	-webkit-border-radius: 5px; -moz-border-radius: 5px;border-radius: 5px;-webkit-box-shadow: 2px 2px 4px #888;-moz-box-shadow: 2px 2px 4px #888;	box-shadow: 2px 2px 4px #888;}');
    end;
    writetostream( '</body>' );
    writetostream( '</html>' );
    javalist.Add('function formLoaded(){');
    for n := 0 to FSplittersToClose.Count-1 do
        javalist.Add('   '+FSplittersToClose[n]+'Click();');
    for n := 0 to FDropDownsToLoad.Count-1 do
        javalist.Add('   '+FDropDownsToLoad[n]);
    javalist.Add('}');

    FixUpJavascript;

    hfilename := basename(filename) + format( '%-d.html', [FPageNumber] );
    inc(FPageNumber);
    enc := TQRTextEncoding.Create;
    case TextEncoding of
      ASCIIEncoding: finaldoc.SaveToFile(hfilename, enc.ASCII);
      BigEndianUnicodeEncoding:  finaldoc.SaveToFile(hfilename, enc.BigEndianUnicode);
      DefaultEncoding: finaldoc.SaveToFile(hfilename, enc.ASCII);
      UnicodeEncoding: finaldoc.SaveToFile(hfilename, enc.Unicode);
      UTF7Encoding: finaldoc.SaveToFile(hfilename, enc.UTF7);
      UTF8Encoding: finaldoc.SaveToFile(hfilename, enc.UTF8);
    end;
    finaldoc.clear;
    enc.Free;
    CloseStream;
end;

procedure TQRGHTMLDocumentFilter.OutputJavaScript;
var
    k : integer;
    tmpband : TQRCustomBand;
begin

    if not FEnableJavascript then  exit;

    // look through controls for post, get, asIndex and WebFinder control
    tmpband := TQRCustomband(parentreport.controls[0]);
     for k := 0 to tmpBand.ControlCount-1 do
     begin
        if (tmpBand.Controls[k].ClassNameIs('TQRWebButton')) then
        begin
             PostCode := (TQRWebButton( tmpBand.Controls[k]).ButtonAction = TQRButtonaction.post) or Postcode;
             GetCode := (TQRWebButton( tmpBand.Controls[k]).ButtonAction = TQRButtonaction.get) or getCode;
             zoomCode := (TQRWebButton( tmpBand.Controls[k]).ButtonAction = TQRButtonaction.zoom) or zoomCode;
        end
        else if (tmpBand.Controls[k].ClassNameIs('TQRReportFrame')) then
        begin
             GetCode := (TQRReportFrame( tmpBand.Controls[k]).AutoLoad) or GetCode;
        end;
        SearchCode := tmpBand.Controls[k].ClassNameIs('TQRWebFinder') or searchCode;
        IndexCode := tmpBand.Controls[k].ClassNameIs('TQRWebIndex') or IndexCode;
     end;

    writetostream( '<style>');
    writetostream( '</style>');
    if searchCode  then
        writetostream( '<script type="text/javascript" src="qrhilitor.js"></script>');

    writetostream( '<script type="text/javascript">');

    writetostream('var Target_num_pages = 0;');
    writetostream('var Target_Control = "";');
    writetostream('var CurrentPage = 1;');
    writetostream('var CurrentZoom = 1.0;');
    writetostream('var plist;');
    writetostream('function getDivContents(){');
    writetostream('    var adiv =  document.getElementById(Target_Control);');
    writetostream('    plist = adiv.getElementsByClassName("pagemarker");');
    writetostream('    Target_num_pages = plist.length;');
    writetostream(' }');

    writetostream('function setInputValue(cname, cvalue){document.getElementById(cname).value=cvalue;}');

    writetostream('var indexPending=true;');
    writetostream('var searchPending=false;');

    writetostream('function getInputValue(cname){');
    writetostream(' if( ! document.getElementById(cname) ) return(0);');
    writetostream(' if(document.getElementById(cname).value != undefined) {return document.getElementById(cname).value;}');
    writetostream('return (getText(cname))};');

    writetostream('function getContText( contt)');
    writetostream('{');
    writetostream('  var hasInnerText = (document.getElementsByTagName("body")[0].innerText != undefined) ? true : false;');
    writetostream('  if(hasInnerText) {return contt.innerText ;}');
    writetostream('  else {return contt.textContent;}');
    writetostream('}');
    writetostream('function setText( cname, ctext)');
    writetostream('{');
    writetostream('  if( ! document.getElementById(cname) ) return(0);');
    writetostream('  var hasInnerText = (document.getElementsByTagName("body")[0].innerText != undefined) ? true : false;');
    writetostream('  if(hasInnerText){document.getElementById(cname).innerText = ctext;}');
    writetostream('  else {document.getElementById(cname).textContent = ctext;}');
    writetostream('}');

    writetostream('function getText( cname)');
    writetostream('{');
    writetostream('  if( ! document.getElementById(cname) ) return(0);');
    writetostream('  var hasInnerText = (document.getElementsByTagName("body")[0].innerText != undefined) ? true : false;');
    writetostream('  if(hasInnerText) {return document.getElementById(cname).innerText ;} ');
    writetostream('  else {return document.getElementById(cname).textContent;}');
    writetostream('}');
    writetostream('  function showMessage( msgtext)');
    writetostream('  {');
    writetostream('      var myWindow = window.open("", "MsgWindow", "left=300,top=200, width=500, height=250");');
    writetostream('      //myWindow.document.write("<p>"+msgtext+"</p>");');
    writetostream('  }');
    // Hint code
   writetostream('function showHint( atControl, htext)');
   writetostream('{');
   writetostream('  var tcon = document.getElementById(atControl);');
   writetostream('  if( ! tcon) return 0;');
   writetostream('  var hbox = document.getElementById("hintbox");');
   writetostream('  if( ! hbox) return 0;');
   writetostream('  hbox.style.height="26px";');
   writetostream('  hbox.style.width="240px";');
   writetostream('  // format the box');
   writetostream('  var bht = htext.length;');
   writetostream('  if ( bht< 30 ) { hbox.style.width=(bht*8).toString() + "px"; }');
   writetostream('  var lww = (Math.floor(bht/30)+1)*22;');
   writetostream('  hbox.style.height= lww.toString() + "px";');
   writetostream('  var sx = numericStyleVal(tcon.style.left);');
   writetostream('  var sy = numericStyleVal(tcon.style.top);');
   writetostream('  var sw = numericStyleVal(tcon.style.width);');
   writetostream('  var hw = numericStyleVal(hbox.style.width);');
   writetostream('  var hh = numericStyleVal(hbox.style.height);');
   writetostream('  if( (sx-hw)<10 )');
   writetostream('   { hbox.style.left = (sx+sw).toString()+"px";}');
   writetostream('  else');
   writetostream('   { hbox.style.left = (sx-hw).toString()+"px";}');
   writetostream('  hbox.style.top =  (sy-hh/2).toString()+"px";');
   writetostream('  hbox.style.visibility="visible";');
   writetostream('  setStatus("hintbox", htext);');
   writetostream('}');
   writetostream('function hideHint()');
   writetostream('{');
   writetostream('  var hbox = document.getElementById("hintbox");');
   writetostream('  if(hbox) hbox.style.visibility="hidden";');
   writetostream('}');

    if getCode then
    begin
    writetostream('var xmlhttp;');
    writetostream('var ReportCont;');
    writetostream('var qresponseText;');
    writetostream('function initHTTPRequest()');
    writetostream('{');
    writetostream('    if (window.XMLHttpRequest) ');
    writetostream('    { // code for IE7+, Firefox, Chrome, Opera, Safari');
    writetostream('        xmlhttp = new XMLHttpRequest();');
    writetostream('    } ');
    writetostream('    else ');
    writetostream('    { // code for IE6, IE5');
    writetostream('        xmlhttp = new ActiveXObject("Microsoft.XMLHTTP");');
    writetostream('    }');
    writetostream('    xmlhttp.onreadystatechange = function () ');
    writetostream('    {');
    writetostream('        if (xmlhttp.readyState == 4 && xmlhttp.status == 200) ');
    writetostream('        {');
    writetostream('            document.getElementById(ReportCont).innerHTML = xmlhttp.responseText;');
    writetostream('        }');
    writetostream('    }');
    writetostream('}');

    writetostream('function SetRequestContent( reqUrl, contID)');
    writetostream('{');
    writetostream('    xmlhttp.open("GET", reqUrl);');
    writetostream('    xmlhttp.setRequestHeader(''Content-Type'', ''utf8'');');
    writetostream('    xmlhttp.send();');
    writetostream('}');
    end;// end GET
    // only if a button or loadder has a POST
    if PostCode then
    begin
    writetostream('function makePost(url, sendstr, callBackfn)');
    writetostream('{');
    writetostream(' if (window.XMLHttpRequest)');
    writetostream(' { // Mozilla, Safari,...');
    writetostream('   xmlhttp = new XMLHttpRequest();');
    writetostream(' }');
    writetostream(' else if (window.ActiveXObject)');
    writetostream(' { // IE');
    writetostream('   xmlhttp = new ActiveXObject("Microsoft.XMLHTTP");');
    writetostream(' }');
    writetostream(' xmlhttp.onreadystatechange = callBackfn;');
    writetostream(' xmlhttp.open(''POST'', url, true);');
    writetostream(' xmlhttp.setRequestHeader("Content-type","application/x-www-form-urlencoded");');
    writetostream(' xmlhttp.send(sendstr);');
    writetostream(' setStatus("statuslabel","Posted");');
    writetostream('}');
    end;// end of POST
    writetostream('function numericStyleVal( ststr)');
    writetostream('{');
    writetostream('   var res = parseInt(ststr.substring(0,ststr.length-2));');
    writetostream('   if (isNaN(res)) return 0;');
    writetostream('   return res;');
    writetostream('}');
    // only for ZOOM
    writetostream('function scaleV( oldv, inputName )');
    writetostream('{');
    writetostream('   var sc = parseFloat(getInputValue(inputName));');
    writetostream('   var newv = Math.round(oldv*sc/100.0);');
    writetostream('   return newv.toString()+"px";');
    writetostream('}');

    writetostream('function scaleF( oldv, inputName )');
    writetostream('{');
    writetostream('   var sc = parseFloat(getInputValue(inputName));');
    writetostream('   var newv = Math.round(oldv*sc/100.0);');
    writetostream('   return newv.toString()+"pt";');
    writetostream('}');
    // end zoom
    // index stuff
    if IndexCode then
    begin
    writetostream('');
    writetostream('var indNames=[];');
    writetostream('var sindNames=[];');
    writetostream('var indYs=[];');
    writetostream('var indexCount=0;');
    writetostream('var indexCount=0;');
    //writetostream('var selectedObj=0;');
    writetostream('var indexElems=[];');
    writetostream('var selIndex=0;');
    writetostream('var selIndexobj=0;');
    writetostream('function getHits( tnode, yval)');
    writetostream('{');
    writetostream('  var nc=indexElems.length;');
    writetostream('  var etop=0;');
    writetostream('  for( var i=0;i<nc;++i)');
    writetostream('  {');
    writetostream('         etop=indexElems[i].offsetTop;');
    writetostream('         if(! etop) continue;');
    writetostream('         if( etop>yval){selIndex=i-1;return indexElems[i-1];}');
    writetostream('  }');
    writetostream('  selIndex=nc-1;');
    writetostream('  return indexElems[nc-1];');
    writetostream('}');

    writetostream('function makeIndex( dcont, indcont, contc, scrolltotop)');
    writetostream('{');
    writetostream('   var indr = document.getElementById(indcont);');

    writetostream('   while (indr.hasChildNodes()){indr.removeChild(indr.firstChild)};');
    writetostream('   indNames.length=0;');
    writetostream('   sindNames.length=0;');
    writetostream('   indYs.length=0;');

    writetostream('   var fr = document.getElementById(dcont);');
    writetostream('   var frc = fr.childNodes;');
    writetostream('   var ntext="";');
    writetostream('   for (var i = 0, l = frc.length; i < l; ++i)');
    writetostream('   {');
    writetostream('     if(frc[i].id==contc){');
    writetostream('       ntext= getContText(frc[i]);');
    //writetostream('       indr.innerHTML = indr.innerHTML + "<div>&nbsp;"+ntext+"</div>";');
    writetostream('       indNames.push(ntext);');
    writetostream('       sindNames.push(ntext);');
    writetostream('       indYs.push(frc[i].style.top);');
    writetostream('     }');
    writetostream('   }');
    writetostream('  indexCount=indYs.length;');

    writetostream('   sindNames.sort();');
    writetostream('   for (var i = 0, l = sindNames.length; i < l; ++i)');
    writetostream('   {');
    writetostream('      indr.innerHTML = indr.innerHTML + "<div>&nbsp;"+sindNames[i]+"</div>";');
    writetostream('   }');

    writetostream('  indexElems=indr.getElementsByTagName("DIV");');
    writetostream('  if(indexElems.length>0)');
    writetostream('  {');
    writetostream('    //selIndexobj=indexElems[0];');
    writetostream('    //selIndexobj.style.backgroundColor="#F0C0C0";');
    writetostream('    if(scrolltotop) fr.scrollTop=0;');
    writetostream('  }');
    writetostream('  indr.innerHTML = indr.innerHTML + "Done index. "+indYs.length.toString()+"<br>";');
    writetostream('}');
    end;// end INDEX stuff

    writetostream('function setStatus( cname, ctext)');
    writetostream('{');
    writetostream('  var ccont = document.getElementById(cname);');
    writetostream('  if( ! ccont){return 0;}');
    writetostream('  var hasInnerText = (document.getElementsByTagName("body")[0].innerText != undefined) ? true : false;');
    writetostream('  if(hasInnerText){document.getElementById(cname).innerText = ctext;}');
    writetostream('  else {document.getElementById(cname).textContent = ctext;}');
    writetostream('}');

    {$ifdef NOT_IN_USE}
    writetostream('function setStatus( cname, ctext)');
    writetostream('{');
    writetostream('  var hasInnerText = (document.getElementsByTagName("body")[0].innerText != undefined) ? true : false;');
    writetostream('  if(hasInnerText)');
    writetostream('  {');
    writetostream('    document.getElementById(cname).innerText = ctext;');
    writetostream('  }');
    writetostream('  else');
    writetostream('  {');
    writetostream('    document.getElementById(cname).textContent = ctext;');
    writetostream('  }');
    writetostream('}');
    writetostream('  function elemClick( div_ID)');
    writetostream('  {');
    writetostream('    showMessage("Click " + div_ID)');
    writetostream('  }');

    writetostream('  function elemMouseEnter( div_ID)');
    writetostream('  {');
    writetostream('    setText("Text1","Enter " + div_ID)');
    writetostream('  }');

    writetostream('  function elemMouseLeave( div_ID)');
    writetostream('  {');
    writetostream('    setText("Text1","Leave " + div_ID)');
    writetostream('  }');

    writetostream('function getRGBValues( rgbstr)');
    writetostream('{');
    writetostream('    var carr = rgbstr.match(/\d+/g);');
    writetostream('    return carr;');
    writetostream('}');
    writetostream('function makeFlashColor( rgbstr )');
    writetostream('{');
    writetostream('   var ccomps = getRGBValues( rgbstr);');
    writetostream('   var rval = Math.floor(parseInt(ccomps[0]));');
    writetostream('   if(rval!==0) rval = rval + Math.floor((255-rval)/2);');
    writetostream('   var gval = Math.floor(parseInt(ccomps[1]));');
    writetostream('   if(gval!==0) gval = gval + Math.floor((255-gval)/2);');
    writetostream('   var bval = Math.floor(parseInt(ccomps[2]));');
    writetostream('   if(bval!==0) bval = bval + Math.floor((255-bval)/2);');
    writetostream('   var cstr = "rgb(" + rval.toString() + "," +gval.toString() + "," +bval.toString()+")"');
    writetostream('   return cstr;');
    writetostream('}');
{$endif}
    writetostream('</script>');

end;

// QBSS : override method to skip converttoxxx
procedure TQRGHTMLDocumentFilter.NewPage;
var
     hfilename, propstr : string;
     yp : integer;
begin
    if not HTMMultiPage then
    begin
        yp := round((FPagenumber-1) * (mmToPix*FPaperHeight/10.0));
        writetostream( '<a name="page'+inttostr(Fpagenumber)+'" ID="page'+inttostr(Fpagenumber)+'" class="pagemarker" style="position:absolute;left:0px;top:'
                    + format( '%-d', [yp]) +'px;"></a>' );
        HTMFirstPage := false; // if it's not multipage do nowt
        exit;
    end;
    HTMFirstPage := false;
    FPageMaxY := 0; // can be any small value
    hfilename := basename(filename) + format( '%-d.html', [FPageNumber] );
    createstream( hfilename );
    propstr := ' bgcolor="'+coltrans( FBodycolor)+'" ';
    if trim(FBackgroundpic) <> '' then
          propstr := propstr + ' background="'+FBackgroundpic+'"';
    if trim(FExtraBody) <> '' then
          propstr := propstr + ' ' + FExtraBody;
    writetostream( '<!DOCTYPE html>' );
    writetostream( '<html>'  );
    writetostream( '<head>' );
    writetostream( ' <meta name="viewport" content="width=device-width, initial-scale=1">' );
    writetostream( ' <title>' + hfilename + '</title>' );
    OutputJavaScript;
    writetostream( '</head>'   );
    writetostream( '<body '+propstr+' onload="formLoaded()" >'  );
end;

procedure TQRGHTMLDocumentFilter.StorePage;
begin
     // do nothing.
end;

procedure TQRGHTMLDocumentFilter.TextOutRec( ExportInfo : TExportInfoRec);
begin
     FControlName := ExportInfo.controlName;
     TextOut( ExportInfo.Xpos,ExportInfo.Ypos, ExportInfo.Font, ExportInfo.BGColor, ExportInfo.Alignment, ExportInfo.Text);
end;

procedure TQRGHTMLDocumentFilter.acceptImageURL( htmlImg : TQRHTMLImage; xp, yp : integer );
var
    CPageOffset : integer;
    divstr : string;
begin
    CPageOffset := round(((FPagenumber-1) * (mmToPix*FPaperHeight/10.0)));
    divstr := '<div ID="'+htmlImg.Name+'" style="cursor:default;position:absolute;top:'+
              inttostr(yp+CPageoffset)+';left:'+inttostr(yp)+';><img src="'+htmlImg.ImageURL+'"></div>';
    writetostream( divstr);
end;

procedure TQRGHTMLDocumentFilter.acceptHTMLTag( anstr : string; yp : integer );
var
    CPageOffset : integer;
begin
    CPageOffset := round(((FPagenumber-1) * (mmToPix*FPaperHeight/10.0)));
    anstr := stringreplace(anstr, '!xx!', inttostr( CPageOffset+yp),[rfReplaceall]);
    writetostream( anstr);
end;

// Using absolute positions we can output immediately
procedure TQRGHTMLDocumentFilter.TextOut(X, Y : extended; Font : TFont; BGColor : TColor;
               Alignment : TAlignment; Text : string);
//<DIV style="position:absolute;left:1px;top:184px;"><hr width="500" size="2" color="black">text</div>
const
    DivStrDef = '<div ID="!IDxxx" name="!band" !events style="cursor:default;position:absolute;top:!toppx;left:!leftpx;font-family:!fontname;font-size:!fontsizept;';
    eventstrDef = ' class="qrcontrol" onclick="elemClick(''!IDxxx'')" onmouseenter="elemMouseEnter(''!IDxxx'')" onmouseleave="elemMouseLeave(''!IDxxx'')" ';
var
  I, K, afontheight, xp, yp, pixely : integer;
  textsize : integer;
  Fontcolor : TColor;
  AText, afontname, fitalic, fbold, funderline, fstrike, fbgcolor, eventstr : string;
  NewDivStr, aLinkText, originaltext : string;
  parentrep : TQuickrep;
  CBand : TQRCustomband;
  break2 : boolean;
  cLinkType : TLinkDef;
  tmap : TBitmap;

  procedure FixDivStr;
  begin
        newdivstr := stringreplace( newdivstr, '!events', eventstr, [rfReplaceAll] );
        newdivstr := stringreplace( newdivstr, '!top', format( '%-d', [yp] ), [rfReplaceAll] );
        newdivstr := stringreplace( newdivstr, '!left', format( '%-d', [xp] ), [rfReplaceAll] );
        newdivstr := stringreplace( newdivstr, '!fontname', trim(afontname), [rfReplaceAll] );
        newdivstr := stringreplace( newdivstr, '!fontsize', format( '%-d', [afontheight] ), [rfReplaceAll] );
        newdivstr := stringreplace( newdivstr, '!IDxxx', FControlName, [rfReplaceAll] );
        newdivstr := stringreplace( newdivstr, '!band', currentbandname, [rfReplaceAll] );
        inc(FNextTextnum);
  end;

begin
      tmap := TBitmap.create;
      try
        atext := Text;
        originaltext := Text;
        aLinktext := '';
        clinktype := ldHTTPJump; // keep compiler quiet !
        parentrep := TQuickrep( self.owner );
        break2 := false;
        for i := 0 to parentrep.ControlCount-1 do
        begin
             if  parentrep.Controls[i].InheritsFrom( TQRCustomBand ) then
             begin
                  CBand := TQRCustomBand(parentrep.Controls[i]);
                  for k := 0 to CBand.controlcount-1 do
                    if atext = '%!'+CBand.controls[k].name+'!%' then
                    begin
                          if (CBand.controls[k] is TQRHTMLLabel ) then
                          begin
                               aLinkText := TQRHTMLLabel( CBand.controls[k]).linktext;
                               aText := TQRHTMLLabel( CBand.controls[k]).caption;
                               originaltext := aText;
                               cLinkType := TQRHTMLLabel( CBand.controls[k]).LinkType;
                               break2 := true;
                               break;
                          end;
                    end;
                    if break2 then break;
             end;
        end;
        // must be a standard text or label control
        newdivstr := divstrdef;
        atext := stringreplace( atext, '&', '&amp;', [rfReplaceAll] );
        atext := stringreplace( atext, '<', '&lt;', [rfReplaceAll] );
        atext := stringreplace( atext, '>', '&gt;', [rfReplaceAll] );
        atext := stringreplace( atext, '£', '&pound;', [rfReplaceAll] );
        // 15/10/01 stuff spaces in text
        atext := stringreplace( atext, ' ', '&nbsp;', [rfReplaceAll] );
        afontname := Font.Name;
        aFontheight := Font.Size;
        if alinktext <> '' then
        begin
              if cLinkType = ldHTTPJump then
                 atext := '<a href="' + aLinktext + '">' + aText + '</a>'
              else if cLinkType = ldNameJump then
                 atext := '<a href="#' + aLinktext + '">' + aText + '</a>'
              else
                 atext := '<a name="' + aLinktext + '">';
        end;
        // 12/10/01 try pixels ? map the same as graphic elements
        xp := parentrep.QRPrinter.XPos( X );
        yp := parentrep.QRPrinter.YPos( Y );
        // 08/10/01 Alignment - recalculate positions
        case alignment of
            taLeftJustify : ;// do nothing
            taRightJustify :
            begin
                // the xpos is the right of the text pos
                tmap.canvas.Font.Assign( font );
                // must use 'originaltext' not 'atext' because we may have added html
                textsize := tmap.canvas.textwidth( originaltext );
                xp := xp - textsize;
            end;
            taCenter:
            begin
                // the xpos is the center of the text pos
                tmap.canvas.Font.Assign( font );
                // must use 'originaltext' not 'atext' because we may have added html
                textsize := tmap.canvas.textwidth( originaltext );
                xp := xp - (textsize div 2);
            end;
        end;
        // used to position links at page bottom
        pixely := yp; // to pixels
        if pixely > FPageMaxY then FPageMaxY := pixely;

        // ********* SINGLE FORM
        yp := round(((FPagenumber-1) * (mmToPix*FPaperHeight/10.0)) + yp);
        FControlName := ExportingControlName;
        if FEnableJavascript then
             eventstr := eventstrdef
        else
             eventstr := '';

        FixDivStr;

        Fontcolor := Font.Color;
        fBold := 'normal';
        fitalic := 'none';
        funderline := 'none';
        if HTMTransparentTextBG then
            fbgcolor := 'Transparent'
        else
            fbgcolor := 'white';
        if fsBold in Font.Style then
               fbold := 'Bold';
        if fsItalic in Font.Style then
               fitalic := 'Italic';
        if fsUnderline in Font.Style then
               funderline := 'Underline';
        if fsStrikeout in Font.Style then
               fstrike := 'Strikeout';
        if fitalic = 'Italic' then
          newdivstr := newdivstr + 'font-style:italic;';
        if fbold = 'Bold' then
          newdivstr := newdivstr + 'font-weight:bold;';
        if Fontcolor <> clBlack then
          newdivstr := newdivstr + 'color:'+trim(coltrans(fontcolor))+';';

        newdivstr := newdivstr + '">';
        writeToStream( newdivstr);
        writeToStream( atext );
        writeToStream('</DIV>');
      finally
          tmap.free;
      end;
end;

// strip off file extension
function basename( fname : string ) : string;
var
   p : integer;
begin
    basename := fname;
    p := pos( '.', fname );
    if p = 0 then exit;
    basename := copy( fname, 1, p - 1 );
end;

function makeFontStyleString( Font : TFont):string;
var
  Fontcolor : TColor;
  fitalic, fbold, funderline, fstrike, fbgcolor : string;

begin
        result := '';
        Fontcolor := Font.Color;
        fBold := 'normal';
        fitalic := 'none';
        funderline := 'none';
        fbgcolor := 'Transparent';
        if fsBold in Font.Style then
               fbold := 'Bold';
        if fsItalic in Font.Style then
               fitalic := 'Italic';
        if fsUnderline in Font.Style then
               funderline := 'Underline';
        if fsStrikeout in Font.Style then
               fstrike := 'Strikeout';
        if fitalic = 'Italic' then
          result := result + 'font-style:italic;';
        if fbold = 'Bold' then
          result := result + 'font-weight:bold;';
        result := result + 'color:'+trim(coltrans(fontcolor))+';';
end;

procedure TQRGHTMLDocumentFilter.AcceptControl( Xoff, Yoff : extended; GControl : TControl);
var
    xpos, ypos : integer;
    divstr, evstr, bgcolor, fweight, fstyle, wtext, borderstr, fontstr, scrollstr : string;
    widthstr, visib, textAlign, lineHeight,tagstr, pageId, className, bkimgstr, submenuattr : string;
    tmpi, CPageOffset, n : integer;
    repframe : TQRReportFrame;
    pselect : TQRWebPageSelect;
    wlabel : TQRWebLabel;
    wsplit : TQRWebSplitter;
    winput : TQRWebInput;
    windx : TQRWebIndex;
    wcb : TQRWebCheckbox;
    webfin : TQRWebFinder;
    wtabs : TQRWebTabs;
    labut : TQRWebButton;
    ctab : TQRWebCrossTab;
    wcanv : TQRWebCanvas;
begin
    CPageOffset :=round(((FPagenumber-1) * (mmToPix*FPaperHeight/10.0)));
    pageId := '';
    //if FPagenumber>1 then pageId := '_'+inttostr( FPagenumber);

    xpos := trunc(Xoff);
    ypos := round(Yoff) + CPageOffset;
    visib := 'visible';
    if not GControl.Visible then
          visib := 'hidden';

    className := ' data-cont="'+GControl.ClassName+'" ';

    // WEBLABEL / WEBDROPDOWN / WEBBUTTON
    if GControl is TQRWebLabel then
    begin
         wlabel := TQRWebLabel(GControl);
         if wlabel.Transparent then bgcolor := 'transparent'
         else bgcolor := coltrans(wlabel.Color);
         if wlabel.Alignment=TAlignment.taLeftJustify then
              textAlign := 'left'
         else if wlabel.Alignment=TAlignment.taCenter then
              textAlign := 'center'
         else if wlabel.Alignment=TAlignment.taRightJustify then
              textAlign := 'right';

         lineHeight := 'normal';
         if wlabel.VerticalAlignment=TTextlayout.tlCenter then
         begin
             lineheight := inttostr(wlabel.Height)+'px';
         end
         else if wlabel.VerticalAlignment=TTextlayout.tlBottom then
         begin
             tmpi := wlabel.Height + pointsToPix(wlabel.Font.Size);
             lineheight := inttostr(tmpi)+'px';
         end;

         fweight := 'normal';
         fstyle := '';
         if fsBold in wlabel.Font.Style then
               fweight := 'Bold';
         if fsItalic in wlabel.Font.Style then
               fstyle := 'font-style:italic;';
         if not wlabel.CaptionIsHtml then
         begin
            wtext := entityReplace( wlabel.Caption);
            wtext := stringreplace( wtext, ' ', '&nbsp;', [rfReplaceAll] );
         end
         else
            wtext := wlabel.Caption;

         if wlabel.BorderPixelWidth>0  then
             widthstr := inttostr(wlabel.BorderPixelWidth)+'px;'
         else
             widthstr := BWidthNames[wlabel.BorderWidth]+';';

         if wlabel.RoundedCorners and wlabel.UseShadow then
         begin
              if wlabel.CornerRadius<5 then wlabel.CornerRadius := 5;
              FStylesheet.Add('#'+wlabel.Name+'{position: relative;border: 8px solid #666;	-webkit-border-radius: '+inttostr(wlabel.CornerRadius)+'px; -moz-border-radius: '
              +inttostr(wlabel.CornerRadius)+'px;'+
	            'border-radius: '+inttostr(wlabel.CornerRadius)+'px;-webkit-box-shadow: 2px 2px 4px #888;-moz-box-shadow: 2px 2px 4px #888;	box-shadow: 2px 2px 4px #888;}');
         end
         else if wlabel.RoundedCorners then
         begin
              if wlabel.CornerRadius<5 then wlabel.CornerRadius := 5;
              FStylesheet.Add('#'+wlabel.Name+'{position: relative;border: 8px solid #666;	-webkit-border-radius: '+inttostr(wlabel.CornerRadius)+'px; -moz-border-radius: '
              +inttostr(wlabel.CornerRadius)+'px;'+
	            'border-radius: '+inttostr(wlabel.CornerRadius)+'px;}');
         end;

         borderstr :='border-style:'+BStyleNames[wlabel.BorderStyle]+';border-color:'+coltrans(wlabel.BorderColor)+';border-width:'+widthstr;
         // events label default
         evstr := '';
         if  wlabel is TQRWebDroplist  then
                evstr := ' onclick="'+wlabel.Name+pageid+'Click()" onmouseenter="'+wlabel.Name+pageid+'MouseEnter()" onmouseleave="'+wlabel.Name+pageid+'MouseLeave()" '
         else if (wlabel is TQRDropdown) then
                evstr := ' onclick="'+wlabel.Name+'Click()" '
         else if (wlabel is TQRWebButton) then
                evstr := ' onclick="'+wlabel.Name+pageid+'Click()" onmouseenter="'+wlabel.Name+pageid+'MouseEnter()" onmouseleave="'+wlabel.Name+pageid+'MouseLeave()" ';
         // visibility
         submenuattr := '';
         if (wlabel is TQRWebMenuOption) then
         begin
             visib := 'hidden';
             FDropdownsToLoad.Add('   document.getElementById("'+wlabel.Name+'").addEventListener("mousemove", '+wlabel.Name+'mousemove);');
             javalist.Add('function '+wlabel.name+'mousemove(e){ e=e || window.event; e.stopPropagation();}');
         end;
         if (wlabel is TQRWebMenu) then
            if TQRWebMenu(wlabel).MenuMode = TQRWebMenumode.subMenu then
            begin
               visib := 'hidden';
            end;

         divstr := '';
         bkimgstr := '';
         if (wlabel is TQRWebButton) then
         begin
              if TQRWebButton(wlabel).UseHTMLButton then
                 divstr := '<BUTTON ID="'+wlabel.Name+'" class="qrcontrol"'+evstr+classname+' style="visibility:'+visib+';cursor:'+WCursorNames[wlabel.WebCursor]+';position:absolute;left:'+
                       format( '%-d', [xpos]) +'px;top:'+ format( '%-d', [ypos]) +'px;width:'+inttostr(wlabel.Width)+'px;height:'+inttostr(wlabel.Height)+'px">'+wtext+'</BUTTON>'
              else if TQRWebButton(wlabel).URLUpImage <>'' then
                  bkimgstr := 'background:url('+TQRWebButton(wlabel).URLUpImage+');';

         end;
         if divstr='' then
         begin
             divstr := '<DIV ID="'+wlabel.Name+'" '+className+evstr+' class="qrcontrol" style="overflow:hidden;visibility:'+visib+';cursor:'+WCursorNames[wlabel.WebCursor]
                   +';position:absolute;top:'+inttostr(ypos)+'px;left:'+inttostr(xpos)+'px;width:'+inttostr(wlabel.width)
                   +'px;height:'+inttostr(wlabel.height)+'px;text-align:'+textAlign+';line-height:'+lineHeight+';font-family:'
                   +wlabel.Font.Name+';font-size:'+inttostr(wlabel.Font.Size)+'pt;font-weight:'+fweight+';'+fstyle+'color:'+ coltrans(wlabel.Font.Color)+';background-color:'
                   + bgcolor+';'+borderstr+bkimgstr+'">'+wtext+'</DIV>';
         end;
         writetostream(divstr);

         if (wlabel is TQRWebDroplist) then
         begin
            if TQRWebDroplist(wlabel).Items.Count=0 then
            begin
              showmessage( 'Warning : ' +wlabel.name + ' has no items.');
            end;

            FDropdownsToLoad.Add('   document.addEventListener("mousemove", '+wlabel.Name+'Reset);');
            FDropdownsToLoad.Add('   document.getElementById("'+wlabel.Name+'").addEventListener("mousemove", '+wlabel.Name+'mousemove);');
            ypos := ypos+wlabel.height+1;
            for n := 0 to TQRWebDroplist(wlabel).Items.Count-1 do
            begin
              evstr :=  ' onclick="'+wlabel.Name+'ItemClick('+inttostr(n)+')"   onmouseenter="'+wlabel.Name+'ItemMouseEnter('
               + inttostr(n)+')" onmouseleave="'+wlabel.Name+'ItemMouseLeave('+inttostr(n)+')" ';
              divstr := '<DIV ID="'+wlabel.Name+'i'+inttostr(n)+'" '+evstr+' class="qrcontrol" style="overflow:hidden;visibility:hidden;cursor:'+WCursorNames[wlabel.WebCursor]
                   +';position:absolute;top:'+inttostr(ypos)+'px;left:'+inttostr(xpos+1)+'px;width:'+inttostr(wlabel.width-2)
                   +'px;height:'+inttostr(wlabel.height)+'px;text-align:'+textAlign+';line-height:'+lineHeight+';font-family:'
                   +wlabel.Font.Name+';font-size:'+inttostr(wlabel.Font.Size)+'pt;font-weight:'+fweight+';'+fstyle+'color:'+ coltrans(wlabel.Font.Color)+';background-color:'
                   + bgcolor+';'+borderstr+'">'+TQRWebDroplist(wlabel).Items[n]+'</DIV>';
               writetostream(divstr);
               ypos := ypos + wlabel.Height;
               FDropdownsToLoad.Add('   document.getElementById("'+wlabel.Name+'i'+inttostr(n)+'").addEventListener("mousemove", '+wlabel.Name+'mousemove);');
            end;
            writeDroplistCode(wlabel, javalist);
            exit;
         end
         else if (wlabel is TQRWebMenu) then
         begin
            if TQRWebMenu(wlabel).MenuMode=TQRWebMenumode.mainMenu then
                      FDropdownsToLoad.Add('   document.addEventListener("mousemove", '+wlabel.Name+'Close);');
            FDropdownsToLoad.Add('   document.getElementById("'+wlabel.Name+'").addEventListener("mousemove", '+wlabel.Name+'mousemove);');
            javalist.Add('function '+wlabel.name+'mousemove(e){ e=e || window.event; e.stopPropagation();}');
            // hint
            if trim(wlabel.Hint) <> '' then
            begin
                 // add onMouseEnter and mouseleave

            end;

            writeMenuButtonCode(wlabel, javalist, pageId, TQRCustomband(parentreport.controls[0]), FDropdownsToLoad);
            exit;
         end
         else if GControl is TQRWebButton then
         begin
            labut := TQRWebButton(GControl);
            PostCode := labut.ButtonAction = TQRButtonAction.post;
            GetCode := labut.ButtonAction = TQRButtonAction.get;
            writeButtonActionCode(labut, javalist, pageId);
            exit;
         end
         else if (wlabel is TQRWebData) then
         begin
            writeWebDataCode(wlabel, javalist, pageId);
            FDropdownsToLoad.Add(wlabel.Name+'setData();');
            if TQRWebData(wlabel).UpdateInterval>0 then
                              FDropdownsToLoad.Add('setInterval( "'+wlabel.Name+'setData()",'+inttostr(1000*TQRWebData(wlabel).UpdateInterval)+');');

            exit;
         end;
         // make hidden contents
         if wlabel is TQRDropdown then
         begin
             evstr := '';
             scrollstr := 'hidden';
             tagstr := 'DIV';
             if TQRDropdown(wlabel).DropDownLoadMethod=TLoadContentMethod.lm_fromFile then
                tagstr := 'IFRAME';

             if TQRDropdown(wlabel).DropScrolled then scrollstr := 'auto';
             DivStr := '<'+tagstr+' ID="'+wlabel.Name+pageid+'Cont" class="qrcontrol" '+evstr+className+' style="overflow:'+scrollstr+';visibility:hidden;cursor:'+WCursorNames[wlabel.WebCursor]
                   +';position:absolute;top:'+inttostr(ypos+wlabel.Height+1)+'px;left:'+inttostr(xpos)+'px;width:'+inttostr(wlabel.width)
                   +'px;height:'+inttostr(TQRDropdown(wlabel).dropheight)+'px;text-align:'+textAlign+';font-family:'
                   +wlabel.Font.Name+';font-size:'+inttostr(wlabel.Font.Size)+'pt;font-weight:'+fweight+';'+fstyle+'color:'+ coltrans(wlabel.Font.Color)
                   +';background-color:#FFFFFF;'+borderstr+'"></'+tagstr+'>';
             writetostream(divstr);
             javalist.Add('function '+wlabel.name+pageid+'Click()');
             javalist.Add('{');
             javalist.Add('   var con = document.getElementById("'+wlabel.name+pageid+'Cont");');
             javalist.Add('   var all = document.getElementsByClassName("qrcontrol");');
             javalist.Add('   var dd = document.getElementById("'+wlabel.name+pageid+'");');
             //javalist.Add('   var ddt = document.getElementById("'+wlabel.name+'Tab");');
             javalist.Add('   var ddTop = numericStyleVal(dd.style.top.toString());');
             javalist.Add('   var ddHt = numericStyleVal(dd.style.height.toString());');
             javalist.Add('   var contHt = numericStyleVal(con.style.height.toString());');
             javalist.Add('   var ctop=0;');
             javalist.Add('   var newtop = 0;');
             javalist.Add('   var hsign=1;');
             javalist.Add('   if (con.style.visibility=="hidden"){ con.style.visibility="visible";hsign = 1;dd.innerHTML="'+TQRDropdown(wlabel).HTMLOpen +'";}');
             javalist.Add('   else { con.style.visibility="hidden"; hsign=-1;dd.innerHTML="'+TQRDropdown(wlabel).HTMLClosed +'";}');
             javalist.Add('   for (var i=0, max=all.length; i < max; i++)');
             javalist.Add('   {');
             javalist.Add('       if(all[i].id== "'+wlabel.name+pageid+'Cont") {continue;}');
             javalist.Add('       ctop = numericStyleVal(all[i].style.top.toString());');
             javalist.Add('       if(ctop>=(ddTop+ddHt) )');
             javalist.Add('       {');
             javalist.Add('          newtop = ctop+hsign*('+inttostr(TQRDropdown(wlabel).dropheight)+');');
             javalist.Add('          all[i].style.top = newtop.toString()+ "px";');
             javalist.Add('       }');
             javalist.Add('   }');
             if TQRDropdown(wlabel).DropDownLoadMethod=TLoadContentMethod.lm_fromFile then
             begin
                     javalist.Add('   con.src="'+TQRDropdown(wlabel).URLDropdownContent+'";');
                     FDropdownsToLoad.Add('    document.getElementById("'+wlabel.name+'").innerHTML="'+TQRDropdown(wlabel).HTMLClosed+'";');
             end;
             javalist.Add('}');
         end;
    end
    // SPLITTER
    else if GControl is TQRWebSplitter then
    begin

        wsplit := TQRWebSplitter(GControl);
        if wsplit.InitialState = isClosed then
            FSplittersToClose.Add(wsplit.name);

         if wsplit.BorderPixelWidth>0  then
             widthstr := inttostr(wsplit.BorderPixelWidth)+'px;'
         else
             widthstr := BWidthNames[wsplit.BorderWidth]+';';

         borderstr :='border-style:'+BStyleNames[wsplit.BorderStyle]+';border-color:'+coltrans(wsplit.BorderColor)+';border-width:'+widthstr;
         bgcolor := coltrans(wsplit.Brush.Color);

         fweight := 'normal';
         if fsBold in wsplit.Font.Style then
             fweight := 'bold';

         if wsplit.Alignment=TAlignment.taLeftJustify then
              textAlign := 'left'
         else if wsplit.Alignment=TAlignment.taCenter then
              textAlign := 'center'
         else if wsplit.Alignment=TAlignment.taRightJustify then
              textAlign := 'right';


         fontstr := 'text-align:'+textAlign+';font-family:'+wsplit.Font.name+';font-size:'+inttostr(+wsplit.Font.Size)+'pt;font-color:'+coltrans(wsplit.Font.Color)+';font-weight:'+fweight+';';
         if wsplit.ActionMode=TQRWebSplitterAction.marker then
         begin
            divstr := '<DIV ID="'+wsplit.Name+'" class="qrcontrol" style="visibility:'+visib+';overflow:hide;cursor:'+WCursorNames[wsplit.WebCursor]
                  +';position:absolute;left:'+ inttostr(xpos) +'px;top:'+ inttostr(ypos) +'px;width:'+inttostr(wsplit.Width)+'px;height:'
                  +inttostr(wsplit.Height)+'px;background-color:'
                   + bgcolor+';'+borderstr+';'+fontstr+'">'+wsplit.Text+'</DIV>';
           writetostream(divstr);
           exit;
         end;

         evstr := ' class="qrcontrol" onclick="'+wsplit.Name+'Click()" onmouseenter="'+wsplit.Name+'MouseEnter()" onmouseleave="'+wsplit.Name+'MouseLeave()" ';
         divstr := '<DIV ID="'+wsplit.Name+'"'+evstr+classname+' style="visibility:'+visib+';overflow:hide;cursor:'+WCursorNames[wsplit.WebCursor]
                  +';position:absolute;left:'+ inttostr(xpos) +'px;top:'+ inttostr(ypos) +'px;width:'+inttostr(wsplit.Width)+'px;height:'
                  +inttostr(wsplit.Height)+'px;background-color:' + bgcolor+';'+borderstr+''+fontstr+'">'+wsplit.Text+'</DIV>';
         writetostream(divstr);

         // mouseEnter
         javalist.Add('function '+wsplit.Name+'MouseEnter(){');
         if trim(wsplit.WebStatusLabel)<> '' then
             javalist.Add('     setStatus("'+wsplit.WebStatusLabel+'","'+wsplit.WebStatusMessage+'");');
         javalist.Add('     document.getElementById("'+wsplit.name+'").style.backgroundColor  = "'+coltrans(wsplit.FlashColor)+'";}');
         // mouseLeave
         javalist.Add('function ' +wsplit.Name+'MouseLeave(){');
         if trim(wsplit.WebStatusLabel)<> '' then
             javalist.Add('     setStatus("'+wsplit.WebStatusLabel+'"," ");');
         javalist.Add('     document.getElementById("'+wsplit.Name+'").style.backgroundColor  = "'+coltrans(wsplit.Brush.Color)+'";}');

         if wsplit.Direction <> UpDown then
         begin
             MakeHorizSplitterScript(wsplit, javalist, TQRCustomband(Parentreport.Controls[0]));
             if wsplit.ActionMode = TQRWebSplitterAction.drag then
             begin
                 FDropdownsToLoad.Add('   document.addEventListener("mousemove", '+wsplit.Name+'docmousemove);');
                 FDropdownsToLoad.Add('   document.getElementById("'+wsplit.Name+'").addEventListener("mouseup", '+wsplit.Name+'mouseup);');
                 FDropdownsToLoad.Add('   document.getElementById("'+wsplit.Name+'").addEventListener("mousedown", '+wsplit.Name+'mousedown);');
             end;
             exit;
         end;
         if wsplit.ActionMode = TQRWebSplitterAction.drag then
         begin
              MakeVerticalDragSplitter(wsplit, javalist, TQRCustomband(parentreport.Controls[0]));
              FDropdownsToLoad.Add('   document.addEventListener("mousemove", '+wsplit.Name+'docmousemove);');
              FDropdownsToLoad.Add('   document.getElementById("'+wsplit.Name+'").addEventListener("mouseup", '+wsplit.Name+'mouseup);');
              FDropdownsToLoad.Add('   document.getElementById("'+wsplit.Name+'").addEventListener("mousedown", '+wsplit.Name+'mousedown);');
              exit;
         end;

         //if wsplit.ActionMode <> TQRWebSplitterAction.drag then
         begin
         javalist.Add('var '+wsplit.name+'Up = 0;');
         javalist.Add('var '+wsplit.name+'_otop;');
         javalist.Add('var '+wsplit.name+'Hidden=[];');
         javalist.Add('var '+wsplit.name+'Moved=[];');
         javalist.Add('var '+wsplit.name+'Heights=[];');
         javalist.Add('');

         javalist.Add('function '+wsplit.name+'Reset()');
         javalist.Add('{');
         javalist.Add('  '+wsplit.name+'Up=0;');
         javalist.Add('  setStatus("'+wsplit.name+'","'+wsplit.text+'");');
         javalist.Add('  var ctop=1;');
         javalist.Add('  var newtop = 1;');
         //javalist.Add('  var cheight=0;');
         javalist.Add('  var newheight=0;');
         javalist.Add('  var cname;');
         javalist.Add('  var tmp;');
         javalist.Add('  for (var i = 0, l = '+wsplit.name+'Moved.length; i < l; ++i)');
         javalist.Add('  {');
         javalist.Add('     tmp = document.getElementById('+wsplit.name+'Moved[i]);');
         javalist.Add('     cname = tmp.getAttribute("data-cont");');
         javalist.Add('     ctop = numericStyleVal(tmp.style.top.toString());');
         //javalist.Add('     cheight = numericStyleVal(tmp.style.height.toString());');
         javalist.Add('     newtop = ctop + '+wsplit.name+'_otop-2;');
         javalist.Add('     tmp.style.top = newtop.toString()+ "px";');

         javalist.Add('     if( cname == "TQRReportFrame"){');
         javalist.Add('         newheight = '+wsplit.name+'Heights[i];');
         javalist.Add('         tmp.style.height = newheight.toString()+ "px";');
         javalist.Add('     }');

         javalist.Add('  }');
         javalist.Add('  '+wsplit.name+'Moved.length = 0;');
         javalist.Add('  '+wsplit.name+'Heights.length = 0;');
         javalist.Add('');
         javalist.Add('  for (var i = 0, l = '+wsplit.name+'Hidden.length; i < l; ++i)');
         javalist.Add('  {');
         javalist.Add('     document.getElementById('+wsplit.name+'Hidden[i]).style.visibility = "visible";');
         javalist.Add('  }');
         javalist.Add('  '+wsplit.name+'Hidden.length = 0;');
         javalist.Add('}');
         javalist.Add('');
         javalist.Add('function '+wsplit.name+'Click()');
         javalist.Add('{');
         javalist.Add('     if('+wsplit.name+'Up==1) { '+wsplit.name+'Reset(); return;}');
         javalist.Add('     var all = document.body.childNodes;');
         javalist.Add('     var splitter = document.getElementById("'+wsplit.name+'");');
         javalist.Add('     var splitTop = numericStyleVal(splitter.style.top.toString());');
         javalist.Add('     var ctop=0;');
         javalist.Add('     var newtop = 0;');
         javalist.Add('     var cheight=0;');
         javalist.Add('     var newheight = 0;');
         javalist.Add('     var cname;');
         if wsplit.ActionMode=TQRWebSplitterAction.toSplitter then
         begin
            javalist.Add('     var bsplit=document.getElementById("'+wsplit.TopSplitterName+'");');
            javalist.Add('     var btop=numericStyleVal(bsplit.style.top.toString());');
            javalist.Add('     var bheight=numericStyleVal(bsplit.style.height.toString());');
         end
         else
         begin
            javalist.Add('     var btop=0;');
            javalist.Add('     var bheight=0;');
         end;
         javalist.Add('     '+wsplit.name+'_otop = splitTop-btop-bheight;');
         javalist.Add('     for (var i=0, max=all.length; i < max; i++)');
         javalist.Add('     {');
         javalist.Add('       if(all[i].className!="qrcontrol") {continue;}');
         javalist.Add('       ctop = numericStyleVal(all[i].style.top.toString()) ;');
         javalist.Add('       cheight = numericStyleVal(all[i].style.height.toString()) ;');
         javalist.Add('       cname = all[i].getAttribute("data-cont");');
         javalist.Add('       if(ctop<splitTop && ctop>(btop+bheight))');
         javalist.Add('       {');
         javalist.Add('          if(all[i].style.visibility != "hidden")');
         javalist.Add('          {');
         javalist.Add('            all[i].style.visibility = "hidden";');
         javalist.Add('            '+wsplit.name+'Hidden.push(all[i].id);');
         javalist.Add('          }');
         javalist.Add('       }');
         javalist.Add('       else if(ctop>=splitTop )');
         javalist.Add('       {');
         javalist.Add('          newtop = ctop-splitTop+btop+bheight+2;');
         javalist.Add('          all[i].style.top = newtop.toString()+ "px";');
         javalist.Add('          '+wsplit.name+'Moved.push(all[i].id);');
         javalist.Add('          '+wsplit.name+'Heights.push(cheight);');

         javalist.Add('          if( cname == "TQRReportFrame"){');
         javalist.Add('             newheight = cheight+(ctop-newtop);');
         javalist.Add('             all[i].style.height = newheight.toString()+ "px";');
         javalist.Add('          }');

         javalist.Add('       }');
         javalist.Add('     }');
         javalist.Add('     '+wsplit.name+'Up=1;');
         javalist.Add('     setStatus("'+wsplit.name+'","'+wsplit.TextClosed+'");');
         javalist.Add('}');
         end; // not a dragging splitter

    end
    // INPUT
    else if GControl is TQRWebInput then
    begin
         winput := TQRWebInput(GControl);
         divstr := '<INPUT ID="'+winput.Name+'" class="qrcontrol" value="'+winput.InitialValue+'" '+classname+' style="cursor:'+WCursorNames[winput.WebCursor]+';position:absolute;left:'
             +inttostr(xpos) +'px;top:'+inttostr(ypos)+'px;width:'+inttostr(winput.Width)+'px;height:'+inttostr(winput.Height)+'px"/>';
         writetostream(divstr);
    end
    // CHECKBOX
    else if GControl is TQRWebCheckbox then
    begin
         wcb := TQRWebCheckbox(GControl);
         if wcb.BorderPixelWidth>0  then
             widthstr := inttostr(wcb.BorderPixelWidth)+'px;'
         else
             widthstr := BWidthNames[wcb.BorderWidth]+';';

         bgcolor := coltrans(wcb.Brush.Color);
         borderstr :='background-color:'+bgcolor+';border-style:'+BStyleNames[wcb.BorderStyle]+';border-color:'+coltrans(wcb.BorderColor)+';border-width:'+widthstr;

         fstyle := 'font-family:'+wcb.Font.Name+'; font-size:'+inttostr(wcb.Font.Size)+'pt;';
         fstyle := fstyle + MakeFontStyleString(wcb.Font);
         if wcb.CheckBoxStyle=TQRCheckboxstyle.cbHtml then
         begin
             divstr := '<INPUT ID="'+wcb.Name+'" type="checkbox" '+classname+' class="qrcontrol" '+''+' style="visibility:'+visib+';cursor:'+
                  WCursorNames[wcb.WebCursor]+';position:absolute;left:' + inttostr(xpos+wcb.Width-wcb.Height) +'px;top:'+inttostr(ypos)+'px;"/>';
            writetostream(divstr);
            divstr := '<DIV ID="'+wcb.Name+'Text"'+evstr+' class="qrcontrol" style="cursor:'+WCursorNames[wcb.WebCursor]+';position:absolute;left:'+
                 format( '%-d', [xpos+wcb.LeftMargin]) +'px;top:'+ format( '%-d', [ypos+wcb.TopMargin]) +'px; width:'+inttostr(wcb.Width-wcb.height)+'px;height:'+
                 inttostr(wcb.Height)+'px;'  +fstyle+borderstr+'">'+ entityReplace(wcb.Text)+'</div>';
            writetostream(divstr);
         end
         else if wcb.CheckBoxStyle=TQRCheckboxstyle.cbText then
         begin
            if wcb.Checked then
            begin
               tagstr := 'checked';
               wtext := wcb.CheckedText;
            end
            else
            begin
               tagstr := 'unchecked';
               wtext := wcb.Text
            end;
            evstr := ' onclick="'+wcb.Name+'Click()" ';
            divstr := '<DIV ID="'+wcb.Name+'"'+evstr+' class="qrcontrol" data-checked="'+tagstr+'" style="cursor:'+WCursorNames[wcb.WebCursor]+';position:absolute;left:'+
                 format( '%-d', [xpos+wcb.LeftMargin]) +'px;top:'+ format( '%-d', [ypos+wcb.TopMargin]) +'px; width:'+inttostr(wcb.Width)+'px;height:'+
                 inttostr(wcb.Height)+'px;' +fstyle+borderstr+'">'+ wtext+'</div>';
            writetostream(divstr);
            // event code
            javalist.Add('function '+wcb.Name+'Click()');
            javalist.Add('{');
            javalist.Add('   var cb=document.getElementById("'+wcb.Name+'");');
            javalist.Add('   var chk=cb.getAttribute("data-checked");');
            javalist.Add('   if(chk=="checked"){');
            javalist.Add('     cb.innerHTML="'+wcb.Text+'";');
            javalist.Add('     cb.setAttribute("data-checked","unchecked");}');
            javalist.Add('   else{       ');
            javalist.Add('     cb.innerHTML="'+wcb.CheckedText+'";');
            javalist.Add('     cb.setAttribute("data-checked","checked");}');
            javalist.Add('}');
         end
         else if wcb.CheckBoxStyle=TQRCheckboxstyle.cbImage then
         begin
            if wcb.Checked then
            begin
               tagstr := 'checked';
               wtext := wcb.URLCheckedImage;
            end
            else
            begin
               tagstr := 'unchecked';
               wtext := wcb.URLUnCheckedImage
            end;
            evstr := ' onclick="'+wcb.Name+'Click()" ';
            divstr := '<DIV ID="'+wcb.Name+'"'+evstr+' class="qrcontrol" data-checked="'+tagstr+'" style="cursor:'+WCursorNames[wcb.WebCursor]+';position:absolute;left:'+
                 format( '%-d', [xpos+wcb.LeftMargin]) +'px;top:'+ format( '%-d', [ypos+wcb.TopMargin]) +'px; width:'+inttostr(wcb.Width)+'px;height:'+
                 inttostr(wcb.Height)+'px;background:url('+wtext+');'+borderstr+'"></div>';
            writetostream(divstr);
            // event code
            javalist.Add('function '+wcb.Name+'Click()');
            javalist.Add('{');
            javalist.Add('   var cb=document.getElementById("'+wcb.Name+'");');
            javalist.Add('   var chk=cb.getAttribute("data-checked");');
            javalist.Add('   if(chk=="checked"){');
            javalist.Add('     cb.style.background="url('+wcb.URLUnCheckedImage+')";');
            javalist.Add('     cb.setAttribute("data-checked","unchecked");}');
            javalist.Add('   else{       ');
            javalist.Add('     cb.style.background="url('+wcb.URLCheckedImage+')";');
            javalist.Add('     cb.setAttribute("data-checked","checked");}');
            javalist.Add('}');
         end;
    end
    // PAGESELECT
    else if GControl is TQRWebPageSelect then
    begin
         pselect := TQRWebPageSelect(GControl);

         javalist.Add('function '+pselect.PageButton+'Click()');
         javalist.Add('{');
         javalist.Add('  if(Target_num_pages==0) {getDivContents(); }');
         javalist.Add('  if(Target_num_pages==0) {setStatus("'+pselect.WebPageLabel+'","No pages loaded"); return;}');
         javalist.Add('  var pagestr = document.getElementById("'+pselect.PageInput+'").value;');
         javalist.Add('  CurrentPage = parseInt(pagestr);');
         javalist.Add('  if(isNaN(CurrentPage)){setInputValue("'+pselect.PageInput+'","1");pagestr="1";CurrentPage=1;};' );
         javalist.Add('  if(CurrentPage<1) {CurrentPage=1;setInputValue("'+pselect.PageInput+'","1");};');
         javalist.Add('  if(CurrentPage>Target_num_pages) {CurrentPage=Target_num_pages;setInputValue("'+pselect.PageInput+'",Target_num_pages.toString());};');
         javalist.Add('  plist[CurrentPage-1].scrollIntoView();');
         javalist.Add('  setStatus("'+pselect.WebPageLabel+'","Page "+CurrentPage.toString());');
         javalist.Add('}');
    end
    else if GControl is TQRWebFinder then
    begin
          webfin := TQRWebFinder(GControl);
          SearchCode := true;
          MakeFinderScripts( webfin, javalist);
    end
      // CROSSTAB
    else if GControl is TQRWebCrossTab then
    begin
         ctab := TQRWebCrossTab(gcontrol);
         if (trim(ctab.ContentFrame)='') or (trim(ctab.DisplayFrame)='')  then
         begin
           showmessage( ctab.Name + ' has frames and/or input not specified. No code written.');
           exit;
         end;
         if (trim(ctab.RowField)='') or (trim(ctab.ColumnField)='')  then
         begin
           showmessage( gcontrol.Name + ' has unset row and/or column fields . No code written.');
           exit;
         end;
         if ctab.UseDataVarInput and  (trim(ctab.DatafieldInput)='') then
         begin
           showmessage( gcontrol.Name + ' uses data variable input which is not set . No code written.');
           exit;
         end;
         if not ctab.UseDataVarInput and  (trim(ctab.DataVariable)='') then
         begin
           showmessage( gcontrol.Name + ' uses data variable which is not set . No code written.');
           exit;
         end;
         if ctab.UseDataVarInput then
                       FDropdownsToLoad.add('   '+ctab.DataFieldInput+'ItemClick(0);');
         WriteXTabCode( TQRWebCrossTab(gcontrol), javalist, FStylesheet);
    end
    // WebCanvas
    else if GControl is TQRWebCanvas then
    begin
         wcanv := TQRWebCanvas(GControl);
         if wcanv.BorderPixelWidth>0  then
             widthstr := inttostr(wcanv.BorderPixelWidth)+'px;'
         else
             widthstr := BWidthNames[wcanv.BorderWidth]+';';
         borderstr :='border-style:'+BStyleNames[wcanv.BorderStyle]+';border-color:'+coltrans(wcanv.BorderColor)+';border-width:'+widthstr;
         evstr := ' onclick="'+wcanv.Name+'Click()" onmouseenter="'+wcanv.Name+'Mouseenter()" onmouseleave="'+wcanv.Name+'Mouseleave()" ';
         divstr := '<canvas ID="'+wcanv.Name+'" width="'+inttostr(wcanv.Width)+'" height="'+inttostr(wcanv.Height)+'" '+evstr+' class="qrcontrol" style="cursor:'+WCursorNames[wcanv.WebCursor]+';position:absolute;left:'+
                 format( '%-d', [xpos]) +'px;top:'+ format( '%-d', [ypos]) +'px;'+borderstr+'"></canvas>';
         writetostream(divstr);

         if wcanv.RenderCode.Count=0 then
         begin
              wcanv.RenderCode.Add('function '+wcanv.Name+'Draw(){');
              wcanv.RenderCode.Add(' var me=document.getElementById("'+wcanv.Name+'");');
              wcanv.RenderCode.Add(' if(me){var ctx=me.getContext("2d");ctx.fillStyle="#C00000";ctx.fillText("This control needs code", 15,15);}');
              wcanv.RenderCode.Add('}');
         end;
         for n := 0 to wcanv.RenderCode.Count-1 do
                javalist.Add(wcanv.RenderCode[n]);

         FDropdownsToLoad.Add(wcanv.Name+'Draw();');
    end
    // PAGEEXTRACTOR
    else if GControl is TQRWebPageExtractor then
    begin
         if (trim(TQRWebPageExtractor(gcontrol).ContentFrame)='') or (trim(TQRWebPageExtractor(gcontrol).DisplayFrame)='') or
         (trim(TQRWebPageExtractor(gcontrol).PageInput)='')  then
         begin
           showmessage( gcontrol.Name + ' has frames or input not specified. No code written.');
           exit;
         end;

         FDropdownsToLoad.add('   document.getElementById("'+TQRWebPageExtractor(gcontrol).ContentFrame+'").style.visibility="hidden";');
         WritePageExtractorCode( GControl, javalist);
    end
      // WEBTABS
    else if GControl is TQRWebTabs then
    begin
         wtabs := TQRWebTabs(GControl);
         writeWebTabsCode( wtabs, javalist, FDropdownsToLoad, TQRCustomBand(parentreport.Controls[0]));
    end
      // REPORTFRAME
    else if GControl is TQRReportFrame then
    begin
         repframe := TQRReportFrame(GControl);
         fweight := 'normal';
         fstyle := '';

         visib := ' visible ';
         if not repframe.Visible then visib := ' hidden ';

         if fsBold in repframe.Font.Style then
               fweight := 'Bold';
         if fsItalic in repframe.Font.Style then
               fstyle := 'font-style:italic;';
         fontstr := 'font-family:'+repframe.Font.Name+';font-size:'+inttostr(repframe.Font.Size)+'pt;font-weight:'+fweight+';'+fstyle
                                     +'color:'+ coltrans(repframe.Font.Color)+';';
         evstr := '';
         if repframe.BorderPixelWidth>0  then
             widthstr := inttostr(repframe.BorderPixelWidth)+'px'
         else
             widthstr := BWidthNames[repframe.BorderWidth];

         if repframe.RoundedCorners and repframe.UseShadow then
         begin
              if repframe.CornerRadius<5 then repframe.CornerRadius := 5;
              FStylesheet.Add('#'+repframe.Name+'{position: relative;border: 8px solid #666;	-webkit-border-radius: '+inttostr(repframe.CornerRadius)+'px; -moz-border-radius: '
              +inttostr(repframe.CornerRadius)+'px;'+
	            'border-radius: '+inttostr(repframe.CornerRadius)+'px;-webkit-box-shadow: 2px 2px 4px #888;-moz-box-shadow: 2px 2px 4px #888;	box-shadow: 2px 2px 4px #888;}');
         end
         else if repframe.RoundedCorners then
         begin
              if repframe.CornerRadius<5 then repframe.CornerRadius := 5;
              FStylesheet.Add('#'+repframe.Name+'{position: relative;border: 8px solid #666;	-webkit-border-radius: '+inttostr(repframe.CornerRadius)+'px; -moz-border-radius: '
              +inttostr(repframe.CornerRadius)+'px;'+
	            'border-radius: '+inttostr(repframe.CornerRadius)+'px;}');
         end;
         if repframe.FrameMode=TQRFramemode.subForm then
            divstr := '<IFRAME ID="'+repframe.Name+pageid+'"'+evstr+className+' class="qrcontrol" style="'+fontstr+'visibility:'+visib+';border-style:'+BStyleNames[repFrame.BorderStyle]
            +';border-color:'+coltrans(repFrame.BorderColor)
            +';overflow:auto;cursor:'+WCursorNames[repframe.WebCursor]+';position:absolute;left:'
            +format( '%-d', [xpos]) +'px;top:'+ format( '%-d', [ypos]) +'px;width:'+inttostr(repframe.Width)+'px;height:'+inttostr(repframe.Height)+'px;border-width:'
            +widthstr+';"> </IFRAME>'
         else
            divstr := '<DIV ID="'+repframe.Name+pageid+'"'+evstr+className+' class="qrcontrol" style="'+fontstr+'visibility:'+visib+';border-style:'+BStyleNames[repFrame.BorderStyle]
            +';border-color:'+coltrans(repFrame.BorderColor)
            +';overflow:auto;cursor:'+WCursorNames[repframe.WebCursor]+';position:absolute;left:'
            +format( '%-d', [xpos]) +'px;top:'+ format( '%-d', [ypos]) +'px;width:'+inttostr(repframe.Width)+'px;height:'+inttostr(repframe.Height)+'px;border-width:'
            +widthstr+';"> </DIV>';


         writetostream(divstr);
         if repframe.AutoLoad then
         begin
           if trim(repframe.RequestURL)='' then
           begin
             showmessage( repframe.Name + ' is AutoLoad but has no RequestURL. No code generated.');
             exit;
           end;
          javalist.Add('function '+repframe.Name+'LoadContent()');
          javalist.Add('{');
          javalist.Add('   var xmlhttp;');
          javalist.Add('   CurrentPage = 1;');
          javalist.Add('   if (window.XMLHttpRequest) {xmlhttp = new XMLHttpRequest();}');
          javalist.Add('   else {xmlhttp = new ActiveXObject("Microsoft.XMLHTTP");}');
          javalist.Add('   xmlhttp.onreadystatechange = function ()');
          javalist.Add('   {');
          javalist.Add('   if (xmlhttp.readyState == 4 && xmlhttp.status == 200)');
          javalist.Add('   {document.getElementById("'+repframe.Name+'").innerHTML = xmlhttp.responseText;}');
          javalist.Add('   }');
          javalist.Add('   xmlhttp.open("GET", "'+repframe.RequestURL+'");');
          javalist.Add('   xmlhttp.setRequestHeader(''Content-Type'', ''utf8'');');
          javalist.Add('   xmlhttp.send();');
          javalist.Add('}');
          FDropdownsToLoad.Add(repframe.Name+'LoadContent();');
         end;
{$ifdef REPINDEX}
         if repframe.FrameMode=TQRFrameMode.asIndex then
         begin
          IndexCode := true;
          FDropdownsToLoad.Add('document.getElementById("'+repframe.Name+'").addEventListener("click", '+repframe.Name+'Click);');
          javalist.Add('var indexElems=[];');
          javalist.Add('var selIndex=0;');
          javalist.Add('var selIndexobj=0;');
          javalist.Add('function getHits( tnode, yval)');
          javalist.Add('{');
          javalist.Add('  var nc=indexElems.length;');
          javalist.Add('  var etop=0;');
          javalist.Add('  for( var i=0;i<nc;++i)');
          javalist.Add('  {');
          javalist.Add('         etop=indexElems[i].offsetTop;');
          javalist.Add('         if(! etop) continue;');
          javalist.Add('         if( etop>yval){selIndex=i-1;return indexElems[i-1];}');
          javalist.Add('  }');
          javalist.Add('  selIndex=nc-1;');
          javalist.Add('  return indexElems[nc-1];');
          javalist.Add('}');
          javalist.Add('function '+repframe.Name+'Click(e)');
          javalist.Add('{');
          javalist.Add('    if (!e) {var e = window.event;}');
          javalist.Add('    var indf = document.getElementById("'+repframe.Name+'");');
          javalist.Add('    indexElems=indf.getElementsByTagName("DIV");');
          javalist.Add('    var parentop = numericStyleVal(indf.style.top.toString());');
          javalist.Add('    var yPos = e.clientY-parentop+indf.scrollTop;');
          javalist.Add('    var hitnode=getHits(indf, yPos);');
          javalist.Add('    if(selIndexobj){selIndexobj.style.backgroundColor="transparent";}');
          javalist.Add('    selIndexobj=hitnode;');
          javalist.Add('    selIndexobj.style.backgroundColor="#F0C0C0";');
          javalist.Add('    document.getElementById("'+repframe.ContentFrame+'").scrollTop=(numericStyleVal(indYs[selIndex].toString()))-25;');
          javalist.Add('    return 0;');
          javalist.Add('}');

          FDropdownsToLoad.Add('document.getElementById("'+repframe.ContentFrame+'").addEventListener("scroll", '+repframe.ContentFrame+'Scroll);');

          javalist.Add('function '+repframe.ContentFrame+'Scroll(event)');
          javalist.Add('{');

          javalist.Add('  var rf=document.getElementById("'+repframe.ContentFrame+'");');
          javalist.Add('  var indf=document.getElementById("'+repframe.Name+'");');
          javalist.Add('  var rfht=numericStyleVal(rf.style.height);');
          javalist.Add('  var rftop=numericStyleVal(rf.style.top.toString());');
          javalist.Add('  var st=rf.scrollTop;');
          javalist.Add('  var cp=-1;');
          javalist.Add('  var cy=0;');
          javalist.Add('  for(var k=0;k<indYs.length;++k)');
          javalist.Add('  {');
          javalist.Add('    cy=numericStyleVal(indYs[k].toString())-st;');
          javalist.Add('    if(cy>0 && cy<(rfht/2)){cp=k;break;}');
          javalist.Add('  }');
          javalist.Add('  if(cp==-1) return 0;');

          javalist.Add('  if(selIndexobj){selIndexobj.style.backgroundColor="transparent";}');
          javalist.Add('  selIndexobj=indexElems[cp];');
          javalist.Add('  selIndexobj.style.backgroundColor="#F0C0C0";');
          javalist.Add('}');
         end;
{$endif}
    end
    // INDEX
    else if GControl is TQRWebIndex then
    begin
         // write code for the button, index frame and content frame
         windx := TQRWebIndex(GControl);
         if (trim(windx.IndexFrame)='') or (trim(windx.ContentFrame)='') or (trim(windx.IndexControl)='') then
         begin
             showmessage( windx.Name + ' is missing frame or button mames. No code generated.');
             exit;
         end;
         IndexCode := true;
         WriteIndexCode( windx, javalist, FDropdownsToLoad);
    end;

end;

procedure TQRGHTMLDocumentFilter.AcceptGraphic( Xoff, Yoff : extended; GControl : TControl);
var
    xpos, ypos, xdim, ydim, conwidth, conheight : integer;
    imgfile, divstr, FText, imgID, evstr, btxtdiv : string;
    tempmap : TBitmap;
    SCont : TQRHRule;
    dbcont : TQRGrDBImage;
    SSCont : TQRShape;
    SPDFCont : TQRPDFShape;
    qrdbcont : TQRDBImage;
    gdest : TRect;
    aspectratio : double;
    drawpict : TPicture;
    jpeg : TJPEGImage;
begin
  tempmap := TBitmap.create;
  drawpict := TPicture.create;
  jpeg := TJPEGImage.create;
  try
    gdest.Left := trunc(Xoff);
    gdest.Top := round(Yoff);
    // ********* SINGLE FORM
    gdest.Top := round(((FPagenumber-1) * (mmToPix*FPaperHeight/10.0)) + gdest.Top);

    gdest.Right := gdest.left + GControl.Width;
    gdest.Bottom := gdest.top + GControl.height;
    conheight := GControl.height;
    conwidth := GControl.Width;
    if GControl is TQRHRule then
    begin
         SCont := (GControl as TQRHRule);
         //gdest.top := gdest.top - 8 - scont.VertAdjust;
         divstr := '<DIV name="'+currentbandname+'" style="position:absolute;left:'+
         format( '%-d', [gdest.left]) + 'px;top:' +
         format( '%-d', [gdest.top]) +
         format('px;height:%-dpx;"><hr width="', [ SCont.pen.width] ) +
         format( '%-d', [scont.width]) + '" size="' +
         format( '%-d', [SCont.pen.width]) + '" color="' +
         coltrans(scont.pen.color)+'"></div>';
         writeToStream( divstr);
         if (gdest.top) > FPageMaxY then FPageMaxY := gdest.top;
         exit;
    end
    else if GControl is TQRShape then
    begin
         SSCont := (GControl as TQRShape);
         //gdest.top := gdest.top - 8 - sscont.VertAdjust;
         if SSCont.Shape = qrsHorLine then
         begin
            divstr := '<DIV name="'+currentbandname+'" style="position:absolute;left:'+ format( '%-d', [gdest.left]) +
            'px;top:' + format( '%-d', [gdest.top-8]) +
            format('px;height:%-dpx;"><hr width="', [ SSCont.pen.width] ) +
            format( '%-d', [sScont.width]) + '" size="' + format( '%-d', [SSCont.pen.width]) +
            '" color="' + coltrans(sscont.pen.color)+'"></div>';
            writeToStream( divstr );
         end
         else if SSCont.Shape = qrsVertLine then
         begin
            divstr := '<DIV name="'+currentbandname+'" style="position:absolute;left:'+
            format( '%-d', [(gdest.left+gdest.right) div 2]) + 'px;top:' + format( '%-d', [gdest.top]) +
            format('px;height:%-dpx;width:', [ SSCont.height] ) +
            format( '%-d', [SSCont.pen.width]) + 'px; background-color: '
                   + coltrans(sscont.pen.color)+'"></div>';
            writeToStream( divstr);
         end
         else if SSCont.Shape = qrsRectangle then
         begin
            if sscont.brush.style = bsSolid then
            begin
               divstr := '<DIV name="'+currentbandname+'" style="position:absolute;left:'+
               format( '%-d', [gdest.left]) + 'px;top:' + format( '%-d', [gdest.top]) +
               format('px;height:%-dpx;width:', [ SSCont.height] ) +
               format( '%-d', [SSCont.width]) + 'px; background-color: '
                   + coltrans(sscont.brush.color)+'"></div>';
               writeToStream( divstr);
               exit;
            end;
            // groan we have to do 4 lines 2 h, 2 vert
            // vline left
            divstr := '<DIV name="'+currentbandname+'" style="position:absolute;left:'+
            format( '%-d', [gdest.left]) + 'px;top:' + format( '%-d', [gdest.top]) +
            format('px;height:%-dpx;width:', [ SSCont.height] ) +
            format( '%-d', [SSCont.pen.width]) + 'px; background-color: '
                   + coltrans(sscont.pen.color)+'"></div>';
            writeToStream( divstr );
            // vline right
            divstr := '<DIV name="'+currentbandname+'" style="position:absolute;left:'+
            format( '%-d', [gdest.right-SSCont.pen.width]) + 'px;top:' + format( '%-d', [gdest.top]) +
            format('px;height:%-dpx;width:', [ SSCont.height] ) +
            format( '%-d', [SSCont.pen.width]) + 'px; background-color: '
                   + coltrans(sscont.pen.color)+'"></div>';
            writeToStream( divstr );
            // pull up hlines
            gdest.top := gdest.top - 8 - sscont.VertAdjust;
            // hline upper
            divstr := '<DIV name="'+currentbandname+'" style="position:absolute;left:'+
            format( '%-d', [gdest.left]) + 'px;top:' + format( '%-d', [gdest.top]) +
            format('px;height:%-dpx;"><hr width="', [ SSCont.pen.width] ) +
            format( '%-d', [sScont.width]) + '" size="' +
            format( '%-d', [SSCont.pen.width]) + '" color="' +
            coltrans(sscont.pen.color)+'"></div>';
            writeToStream( divstr );
            // hline lower
            divstr := '<DIV name="'+currentbandname+'" style="position:absolute;left:'+
            format( '%-d', [gdest.left]) + 'px;top:' +
            format( '%-d', [gdest.bottom-8]) +
            format('px;height:%-dpx;"><hr width="', [ SSCont.pen.width] ) +
            format( '%-d', [sScont.width]) + '" size="' +
            format( '%-d', [SSCont.pen.width]) + '" color="' +
            coltrans(sscont.pen.color)+'"></div>';
            writeToStream( divstr );

         end;
         if (gdest.top) > FPageMaxY then FPageMaxY := gdest.top;
         exit;
    end
    else if GControl is TQRPDFShape then
    begin
         SPDFCont := (GControl as TQRPDFShape);
         //gdest.top := gdest.top - 8 - SPDFCont.VertAdjust;
         if SPDFCont.ShapeType = qrsHorLine then
         begin
            divstr := '<DIV name="'+currentbandname+'" style="position:absolute;left:'+ format( '%-d', [gdest.left]) +
            'px;top:' + format( '%-d', [gdest.top]) +
            format('px;height:%-dpx;"><hr width="', [ SPDFCont.pen.width] ) +
            format( '%-d', [SPDFCont.width]) + '" size="' + format( '%-d', [SPDFCont.pen.width]) +
            '" color="' + coltrans(SPDFCont.pen.color)+'"></div>';
            writeToStream( divstr );
         end
         else if SPDFCont.ShapeType = qrsVertLine then
         begin
            divstr := '<DIV name="'+currentbandname+'" style="position:absolute;left:'+
            format( '%-d', [(gdest.left+gdest.right) div 2]) + 'px;top:' + format( '%-d', [gdest.top]) +
            format('px;height:%-dpx;width:', [ SPDFCont.height] ) +
            format( '%-d', [SPDFCont.pen.width]) + 'px; background-color: '
                   + coltrans(SPDFCont.pen.color)+'"></div>';
            writeToStream( divstr );
         end
         else if SPDFCont.ShapeType = qrsRectangle then
         begin
            if SPDFCont.brush.style = bsSolid then
            begin
               divstr := '<DIV name="'+currentbandname+'" style="position:absolute;left:'+
               format( '%-d', [gdest.left]) + 'px;top:' + format( '%-d', [gdest.top]) +
               format('px;height:%-dpx;width:', [ SPDFCont.height] ) +
               format( '%-d', [SPDFCont.width]) + 'px; background-color: '
                   + coltrans(SPDFCont.brush.color)+'"></div>';
               writeToStream( divstr );
               exit;
            end;
            // groan we have to do 4 lines 2 h, 2 vert
            // vline left
            divstr := '<DIV name="'+currentbandname+'" style="position:absolute;left:'+
            format( '%-d', [gdest.left]) + 'px;top:' + format( '%-d', [gdest.top]) +
            format('px;height:%-dpx;width:', [ SPDFCont.height] ) +
            format( '%-d', [SPDFCont.pen.width]) + 'px; background-color: '
                   + coltrans(SPDFCont.pen.color)+'"></div>';
            writeToStream( divstr );
            // vline right
            divstr := '<DIV name="'+currentbandname+'" style="position:absolute;left:'+
            format( '%-d', [gdest.right-SPDFCont.pen.width]) + 'px;top:' + format( '%-d', [gdest.top]) +
            format('px;height:%-dpx;width:', [ SPDFCont.height] ) +
            format( '%-d', [SPDFCont.pen.width]) + 'px; background-color: '
                   + coltrans(SPDFCont.pen.color)+'"></div>';
            writeToStream( divstr );
            // pull up hlines
            gdest.top := gdest.top - 8 - SPDFCont.VertAdjust;
            // hline upper
            divstr := '<DIV name="'+currentbandname+'" style="position:absolute;left:'+
            format( '%-d', [gdest.left]) + 'px;top:' + format( '%-d', [gdest.top]) +
            format('px;height:%-dpx;"><hr width="', [ SPDFCont.pen.width] ) +
            format( '%-d', [SPDFCont.width]) + '" size="' +
            format( '%-d', [SPDFCont.pen.width]) + '" color="' +
            coltrans(SPDFCont.pen.color)+'"></div>';
            writeToStream( divstr );
            // hline lower
            divstr := '<DIV name="'+currentbandname+'" style="position:absolute;left:'+
            format( '%-d', [gdest.left]) + 'px;top:' +
            format( '%-d', [gdest.bottom-8]) +
            format('px;height:%-dpx;"><hr width="', [ SPDFCont.pen.width] ) +
            format( '%-d', [SPDFCont.width]) + '" size="' +
            format( '%-d', [SPDFCont.pen.width]) + '" color="' +
            coltrans(SPDFCont.pen.color)+'"></div>';
            writeToStream( divstr );

         end;
         if (gdest.top) > FPageMaxY then FPageMaxY := gdest.top;
         exit;
    end
    else if GControl is TQRGrImage then
    begin
       tempmap.width := GDest.right-gdest.left;
       tempmap.height := gdest.bottom-gdest.top;
       imgfile := GControl.Name + '.jpg';
       if trim(picturedir) <> '' then
                 imgfile := IncludeTrailingPathDelimiter( HTMPictureDir ) + imgfile;
       if (GControl as TQRGrImage).Picture.Graphic is TBitmap then
       begin
            jpeg.Assign((GControl as TQRGrImage).Picture.bitmap);
            jpeg.savetofile(imgfile);
       end
       else
       begin
            tempmap.canvas.stretchdraw( Rect( 0, 0, tempmap.width, tempmap.height),
                                   (GControl as TQRGrImage).Picture.graphic);
            jpeg.Assign(tempmap);
            jpeg.savetofile(imgfile);
       end;
    end
    else if GControl is TQRImage then
    begin
       tempmap.width := GDest.right-gdest.left;
       tempmap.height := gdest.bottom-gdest.top;
       imgfile := GControl.Name + '.jpg';
       if trim(picturedir) <> '' then
                 imgfile := IncludeTrailingPathDelimiter( HTMPictureDir ) + imgfile;
       if (GControl as TQRImage).Picture.Graphic is TBitmap then
       begin
            jpeg.Assign((GControl as TQRImage).Picture.bitmap);
            jpeg.savetofile(imgfile);
       end
       else
       begin
            tempmap.canvas.stretchdraw( Rect( 0, 0, tempmap.width, tempmap.height),
                                   (GControl as TQRImage).Picture.graphic);
            jpeg.Assign(tempmap);
            jpeg.savetofile(imgfile);
       end;
    end
    else if (GControl is TQRDBImage) then
    begin
      qrdbcont := GControl as TQRDBImage;
      // proportional sizing
      drawpict.assign( qrdbcont.field );
      AspectRatio := 1.0 * drawpict.Width / drawpict.height;
      if not qrdbcont.stretch then
      begin
         if (drawpict.Width/conwidth) < (drawpict.Height/conHeight) then
               conHeight := trunc( conwidth / aspectratio )
         else
              conwidth := trunc( conheight * aspectratio );
      end;
      tempmap.width := conwidth;
      tempmap.height := conheight;

      inc( FNextPicnum );
      imgfile := GControl.Name + format( '%-d', [FNextPicnum] ) + '.jpg';
      if trim(picturedir) <> '' then
            imgfile := IncludeTrailingPathDelimiter( HTMPictureDir ) + imgfile;
      if qrdbcont.field <> nil then
      begin
            tempmap.assign( qrdbcont.field );
            jpeg.Assign(tempmap);
      end;
      jpeg.savetofile( imgfile );// blank pic for nil field
    end
    else if (GControl is TQRGrDBImage) then
    begin
      dbcont := GControl as TQRGrDBImage;
      // proportional sizing
      drawpict.assign( dbcont.field );
      AspectRatio := 1.0 * drawpict.Width / drawpict.height;
      if not dbcont.stretch then
      begin
       if dbcont.FitMode=fmProportional then
       begin
         if (drawpict.Width/conwidth) < (drawpict.Height/conHeight) then
               conHeight := trunc( conwidth / aspectratio )
         else
              conwidth := trunc( conheight * aspectratio );
       end
       else if dbcont.FitMode=fmKeepWidth then
               conHeight := trunc( conwidth / aspectratio )
       else if dbcont.FitMode=fmKeepHeight then
                conwidth := trunc( conheight * aspectratio );
      end;
      tempmap.width := conwidth;
      tempmap.height := conheight;

      inc( FNextPicnum );
      imgfile := GControl.Name + format( '%-d', [FNextPicnum] ) + '.jpg';
      if trim(picturedir) <> '' then
            imgfile := IncludeTrailingPathDelimiter( HTMPictureDir ) + imgfile;
      if (GControl as TQRGrDBImage).field <> nil then
      begin
            tempmap.assign( (GControl as TQRGrDBImage).field );
            jpeg.Assign(tempmap);
      end;
      jpeg.savetofile( imgfile );// blank pic for nil field
    end;
    FText := imgfile;
    XPos := GDest.left;
    YPos := GDest.top;
    XDim := conwidth;
    YDim := conheight;
    if (YPos+ydim) > FPageMaxY then FPageMaxY := (YPos+ydim);
    imgID := GControl.name;
    // graphic link : units pixels
    begin // qrimage
         if GControl is TQRWebImage then evstr := ' class="qrcontrol"'
         else evstr := ' data-cont="TQRImage" ';
         divstr := '<DIV ID="'+imgID+'"'+evstr+' name="'+currentbandname+'" style="position:absolute;left:'+
                       inttostr(xpos)+'px;top:'+ inttostr(ypos) +'px;width:'+inttostr(xdim)+'px;height:'+inttostr(ydim)+'px">'+
                       '<img src="'+FText+'"></div>';
    end;

    writeToStream( divstr );
    if btxtdiv <> '' then
         writeToStream( btxtdiv );
    if (gdest.top) > FPageMaxY then FPageMaxY := gdest.top;
  finally
    tempmap.free;
    drawpict.free;
    jpeg.free;
  end;
end;


end.

