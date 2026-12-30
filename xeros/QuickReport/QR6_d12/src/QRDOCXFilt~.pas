unit QRDOCXFilt;
////////////////////////////////////////////////////////////////////////////
//  Unit : QRDOCXFilt
//
//  (c) 2019 QBS Software
//
// 02/01/2019 created from x l s x filt
////////////////////////////////////////////////////////////////////////////
{$include QRDefs.inc}

{.$define QRDEMO}
interface
uses windows, classes, controls, stdctrls, sysutils, graphics, buttons,
     forms, extctrls, dialogs, printers, db, ComCtrls,
     QRPrntr, Quickrpt, QR6Const, qrctrls, grids{$ifndef DXE}, system.UITypes, system.zip{$endif};

const
     CRLF = chr($0D) + chr($0A);
     // ascii
     ORD0 = ord('0');
     ORDA = ord('A');
type
   DocxTextItem = record
       row, col : integer;
       X,Y : extended;
       text, fontname : string;
       fontbold, fontitalic, fontstrike : boolean;
       fontsize : integer;
       fontcolor : TColor;
       controlName : string;
   end;

  TQRDOCXAbstractExportFilter = class(TQRExportFilter)
  private
    FStream : TStream;
    FLineCount,
    FColCount : integer;
    FPageProcessed : boolean;
  protected
    function GetText(X, Y : extended; var Font : graphics.TFont) : string;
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
    property LineCount : integer read FLineCount write FLineCount;
    property ColCount : integer read FColCount write FColCount;
  public
    constructor Create( filename : string );override;
    procedure Start(PaperWidth, PaperHeight : integer; Font : TFont); override;
    procedure Finish; override;
    procedure EndPage; override;
    procedure NewPage; override;
    //procedure TextOut(X, Y : extended; Text : string; exportAs : TExportType; xlColumn : integer);virtual;
  end;

  TQRDOCXDocumentFilter = class(TQRDOCXAbstractExportFilter)
  private
    FFreeStream : boolean;
    // doc filter properties
    FLastRecordNum : longint;
    FPagenumber : longint;
    //FDocType : string;
    //FCreator : string;
    FTitle : string;
    //FAuthor,
    FLastAuthor,
    FCreated,
    FLastSaved,
    FXLStyleURL : string;
    FConcatenating : boolean;
    FXLEncoding: string;
    FItems : array of DocxTextItem;
    FStylenames : TStringlist;
    FFontTags : TStringlist;
    FItemcount : integer;

    //************** the 12 xml files required for docx **********//
    Content_Types : TStringlist;  // /root/[_rels  (.rels is xml [Content_Type].xml )


    dotrels : TStringlist;  // /root/_rels  (.rels is xml )

    app : TStringlist; // /root/docProps  app.xml    ***
    core : TStringlist; // /root/docProps xore.xml   ***

    document : TStringlist; // root/word/document.xml ****
    fontTable : TStringlist; // root/word/fontTable.xml
    settings : TStringlist; // root/word/settings.xml ***
    styles : TStringlist; // root/word/styles.xml
    stylesWithEffects : TStringlist; // root/word/stylesWithEffects.xml
    webSettings : TStringlist; // root/word/webSettings.xml

    wordrels : TStringlist; // root/word/_rel/document.xml.rels
    theme1 : TStringlist; // root/word/theme/theme1.xml  (***)identical bar utf-8

    celldupcheck : TStringlist;

    FPageYOffset : extended;
    FMaxYValue : extended;
    //FMarginCompatibility : boolean;
    rowno, colno, maxcols : integer;
    procedure SetDocName( value : string);
    function getDocName: string;
{$ifdef NOT_USED_YET}
    procedure SetCreator( value : string);
    function getCreator: string;
    function getAuthor: string;
    procedure SetAuthor( value : string);
    procedure SetCompany( value : string);
    function getCompany: string;
    procedure SetOpenWidth( value : integer);
    function getOpenWidth: integer;
    function getOpenHeight: integer;
    procedure SetOpenHeight( value : integer);
{$endif}
  protected
    function GetFilterName : string; override;
    function GetDescription : string; override;
    function GetExtension : string; override;
    function GetStreaming : boolean; override;
    procedure CreateStream(Filename : string); override;
    procedure CloseStream; override;
    procedure ProcessItems;
    procedure LoadProlog;
    procedure ProcessPage; override;
 public

    constructor Create( filename : string );override;
    destructor Destroy; override;
    procedure TextOutRec( ExportInfo : TExportInfoRec); override;
    procedure NewDocument( doclist : TStringlist; PaperWidth, PaperHeight : double;
              Papername, orient : string);
    //procedure TextOut(X, Y : extended; Text : string; exportAs : TExportType; xlColumn : integer);override;
    procedure SetColWidths( startcol, endcol : integer; cwidth : extended );
    procedure Start(PaperWidth, PaperHeight : integer; Font : graphics.TFont); override;
    procedure EndConcat;
    procedure Finish; override;
    procedure NewPage; override;
    procedure EndPage; override;
    procedure SetDocumentProperties( author, title, company : string );
    property Stream;
    property FreeStream : boolean read FFreeStream write FFreeStream;
    property Title : string read FTitle write FTitle;
    property LastAuthor : string read FLastAuthor write FLastAuthor;
    property Created : string read FCreated write FCreated;
    property LastSaved : string read FLastSaved write FLastSaved;
    property XLEncoding: string read FXLEncoding write FXLEncoding;
    property XLStyleURL : string read FXLStyleURL write FXLStyleURL;
    property Concatenating : boolean read FConcatenating write FConcatenating;
{$ifdef NOT_USED_YET}
    property OpenWidth : integer read getOpenWidth  write setOpenWidth;
    property OpenHeight : integer read getOpenHeight  write setOpenHeight;
    property Creator : string read getCreator write setCreator;
    property Author : string read getAuthor write setAuthor;
    property Company : string read getCompany write setCompany;
{$endif}
    property DocName : string read getDocName write setDocName;
  end;

  TQRDOCXFilter = class(TComponent)
  private
    FColumnWidths : TStringlist;
    procedure SetDocName( value : string);
    function getDocName: string;
    procedure setColumnWidths( value : TStringlist);
    function getColumnWidths: TStringlist;
{$ifdef NOT_USED_YET}
    procedure SetCreator( value : string);
    function getCreator: string;
    function getAuthor: string;
    procedure SetAuthor( value : string);
    procedure SetCompany( value : string);
    function getCompany: string;
    procedure SetOpenWidth( value : integer);
    function getOpenWidth: integer;
    function getOpenHeight: integer;
    procedure SetOpenHeight( value : integer);
{$endif}
  public
    constructor Create(AOwner : TComponent); override;
    destructor Destroy; override;
  published
{$ifdef NOT_USED_YET}
    property OpenWidth : integer read getOpenWidth  write setOpenWidth;
    property OpenHeight : integer read getOpenHeight  write setOpenHeight;
    property Creator : string read getCreator write setCreator;
    property Author : string read getAuthor write setAuthor;
    property Company : string read getCompany write setCompany; }
{$endif}
    property DocName : string read getDocName write setDocName;
  end;

  function EntityReplace( var ctext : string ) : string;
  function ColTrans( ct : TColor ) : string;

implementation

uses QRDOCXFiltProcs;

var
   {xmlCreator, xmlAuthor, xmlCompany, }xmlDocName : string;
   //xmlOpenWidth, xmlOpenHeight : integer;

//-------------------------------------------

procedure TQRDOCXDocumentFilter.SetDocName( value : string);
begin
     xmlDocName := value;
end;

function TQRDOCXDocumentFilter.getDocName: string;
begin
      result := xmlDocName;
end;

{$ifdef NOT_USED_YET}
function TQRDOCXDocumentFilter.getCreator: string;
begin
      result := xmlCreator;
end;

procedure TQRDOCXDocumentFilter.SetCreator( value : string);
begin
     xmlCreator := value;
end;

function TQRDOCXDocumentFilter.getAuthor: string;
begin
      result := xmlAuthor;
end;

procedure TQRDOCXDocumentFilter.SetAuthor( value : string);
begin
     xmlCreator := value;
end;

procedure TQRDOCXDocumentFilter.SetCompany( value : string);
begin
     xmlCompany := value;
end;

function TQRDOCXDocumentFilter.getCompany: string;
begin
      result := xmlCompany;
end;

procedure TQRDOCXDocumentFilter.SetOpenWidth( value : integer);
begin
     xmlOpenWidth := value;
end;

function TQRDOCXDocumentFilter.getOpenWidth: integer;
begin
      result := xmlOpenWidth;
end;

procedure TQRDOCXDocumentFilter.SetOpenHeight( value : integer);
begin
     xmlOpenHeight := value;
end;

function TQRDOCXDocumentFilter.getOpenHeight: integer;
begin
      result := xmlOpenHeight;
end;
//---------------------------------------------
{$endif}

constructor TQRDOCXFilter.Create(AOwner : TComponent);
begin
  inherited Create(AOwner);
  FColumnwidths := TStringlist.Create;
  QRExportFilterLibrary.AddFilter(TQRDOCXDocumentFilter);
end;

destructor TQRDOCXFilter.Destroy;
begin
  QRExportFilterLibrary.RemoveFilter(TQRDOCXDocumentFilter);
  FColumnwidths.Free;
  inherited Destroy;
end;

 //-------------------------------------------
procedure TQRDOCXFilter.setcolumnWidths( value : TStringlist);
begin
     FcolumnWidths.Assign(value);
end;

function TQRDOCXFilter.getcolumnWidths: TStringlist;
begin
      result := FcolumnWidths;
end;



procedure TQRDOCXFilter.SetDocName( value : string);
begin
     xmlDocName := value;
end;

function TQRDOCXFilter.getDocName: string;
begin
      result := xmlDocName;
end;

{$ifdef NOT_USED_YET}
function TQRDOCXFilter.getCreator: string;
begin
      result := xmlCreator;
end;

procedure TQRDOCXFilter.SetCreator( value : string);
begin
     xmlCreator := value;
end;

function TQRDOCXFilter.getAuthor: string;
begin
      result := xmlAuthor;
end;

procedure TQRDOCXFilter.SetAuthor( value : string);
begin
     xmlCreator := value;
end;

procedure TQRDOCXFilter.SetCompany( value : string);
begin
     xmlCompany := value;
end;

function TQRDOCXFilter.getCompany: string;
begin
      result := xmlCompany;
end;

procedure TQRDOCXFilter.SetOpenWidth( value : integer);
begin
     xmlOpenWidth := value;
end;

function TQRDOCXFilter.getOpenWidth: integer;
begin
      result := xmlOpenWidth;
end;

procedure TQRDOCXFilter.SetOpenHeight( value : integer);
begin
     xmlOpenHeight := value;
end;

function TQRDOCXFilter.getOpenHeight: integer;
begin
      result := xmlOpenHeight;
end;
//---------------------------------------------
{$endif}

{TQRDOCXAbstractExportFilter}
constructor TQRDOCXAbstractExportFilter.Create( filename : string);
begin
     inherited Create(filename);
end;

function TQRDOCXAbstractExportFilter.GetFilterName : string;
begin
  result := 'QRAbstract'; // Do not translate
end;

function TQRDOCXAbstractExportFilter.GetDescription : string;
begin
  Result := '';
end;

function TQRDOCXAbstractExportFilter.GetExtension : string;
begin
  Result := 'docx';
end;

procedure TQRDOCXAbstractExportFilter.Start(PaperWidth, PaperHeight : integer; Font : graphics.TFont);
begin
    Active := true;
end;

procedure TQRDOCXAbstractExportFilter.CreateStream(Filename : string);
begin
end;

procedure TQRDOCXAbstractExportFilter.CloseStream;
begin
end;

procedure TQRDOCXAbstractExportFilter.WriteToStream(const AText : string);
begin
end;

procedure TQRDOCXAbstractExportFilter.WriteLnToStream(const AText : string);
begin
end;

procedure TQRDOCXAbstractExportFilter.Finish;
begin
  inherited Finish;
end;

procedure TQRDOCXAbstractExportFilter.NewPage;
begin
  FPageProcessed := False;
  inherited NewPage;
end;

procedure TQRDOCXAbstractExportFilter.EndPage;
begin
  ProcessPage;
  inherited EndPage;
end;

procedure TQRDOCXAbstractExportFilter.ProcessPage;
begin
  FPageProcessed := True;
end;

procedure TQRDOCXAbstractExportFilter.StorePage;
begin
end;

function TQRDOCXAbstractExportFilter.GetText(X, Y : extended; var Font : graphics.TFont) : string;
begin
end;

{TQRDOCXDocumentFilter}
function TQRDOCXDocumentFilter.GetFilterName : string;
begin
  //Result := SqrDOCXDocument;
  result := ' ';
end;

function TQRDOCXDocumentFilter.GetDescription : string;
begin
  //Result := SqrDOCXDocument;
  result := ' ';
end;

function TQRDOCXDocumentFilter.GetExtension : string;
begin
  Result := 'xlsx'; // Do not translate
end;

function TQRDOCXDocumentFilter.GetStreaming : boolean;
begin
  Result := false;// stream multipage report mode
end;

procedure TQRDOCXDocumentFilter.CreateStream(Filename : string);
begin
  if Filename = '' then
  begin
    FStream := TMemoryStream.Create;
    FreeStream := false;
  end else
  begin
    FreeStream := true;
    inherited CreateStream(Filename);
  end;
end;

procedure TQRDOCXDocumentFilter.CloseStream;
begin
  // the stream is not freed if it's a memory stream
  if FreeStream then
    inherited CloseStream;
end;

constructor TQRDOCXDocumentFilter.Create( filename : string );
var
    initMargin : boolean;
begin
   inherited Create( filename);
   FItemcount := 0;
   FStylenames := TStringlist.Create;
   FFontTags := TStringlist.Create;
   FMaxYValue := 0.0;
   FLastRecordNum := 0;
   FPagenumber := 1;
   {
   xmlCreator := 'QRXLSXDocumentFilter';
   xmlOpenWidth := 1000;
   xmlOpenHeight := 600;
   }
   FCreated := datetostr( date );
   FLastsaved := FCreated;
   FXLEncoding := 'UTF-8';// west europe latin, 1250 is east europe.
   // do not initialise if we want the xlsx component to allow col 0
   // docx component files
   dotrels := TStringlist.Create;
   core := TStringlist.Create;
   app := TStringlist.Create;
   Content_Types := TStringlist.Create;
   styles := TStringlist.Create;
   theme1 := TStringlist.Create;
   fontlist := TStringlist.Create;
   styleslist := TStringlist.Create;
   fillslist := TStringlist.Create;
   colwidths := TStringlist.Create;
   celldupcheck := TStringlist.Create;
   appParams.docName := DocName;
   fontlist.add('<font><sz val="10"/><name val="Arial"/><color rgb="FF000000"/></font>');
   styleslist.Add('<xf numFmtId="0" fontId="0" fillId="0" borderId="0" xfId="0"/>');
   fillslist.Add('<fill><patternFill patternType="none"/></fill>');
   fillslist.Add('<fill><patternFill patternType="solid"><fgColor rgb="BADBADEF"/></patternFill></fill>');
   fillslist.Add('<fill><patternFill patternType="solid"><fgColor rgb="FADEFADE"/></patternFill></fill>');
end;

destructor TQRDOCXDocumentFilter.Destroy;
begin
   FStylenames.Free;
   FFonttags.Free;
   dotrels.Free;
   core.Free;
   app.Free;
   Content_Types.Free;
   styles.Free;
   theme1.Free;
   theme1.Free;
   fontlist.Free;
   styleslist.Free;
   fillslist.Free;
   colwidths.Free;
   celldupcheck.Free;
   inherited Destroy;
end;

procedure TQRDOCXDocumentFilter.ProcessPage;
begin
  FPageProcessed := True;
  StorePage;
end;

procedure TQRDOCXDocumentFilter.SetDocumentProperties( author, title, company : string );
begin
      {xmlAuthor := author;
      FTitle := title;
      xmlCompany := company;  }
end;

procedure TQRDOCXDocumentFilter.LoadProlog;
begin
end;


// places a blank document in the stringlist
procedure TQRDOCXDocumentFilter.NewDocument( doclist : TStringlist; PaperWidth, PaperHeight : double;
              Papername, orient : string);
begin
end;

// Overridden Start
procedure TQRDOCXDocumentFilter.Start(PaperWidth, PaperHeight : integer; Font : graphics.TFont);
begin
    inherited;
end;

function GetY( pstr : string ) : integer;
var
    tstr : string;
    p, ec : integer;
begin
    p := pos(':', pstr);
    tstr := copy( pstr,1,p-1);
    val( tstr, p, ec);
    result := p;
end;

// CAUTION : these routines are sensitive to the layout of FSortlist.
function GetItem( pstr : string ) : integer;
var
    tstr : string;
    p, ec : integer;
begin
    tstr := copy( pstr,17,7);// %7d:%7d:%7d
    val( tstr, p, ec);
    result := p;
end;

procedure TQRDOCXDocumentFilter.SetColWidths( startcol, endcol : integer; cwidth : extended );
begin
      if (endcol < startcol) or (cwidth < 0.0) then exit;
      colwidths.Add('  <x:col min="'+inttostr(startcol)+'" max="'+inttostr(endcol)
             +'" width="'+floattostr(cwidth)+'" customWidth="1"/>');
end;

procedure TQRDOCXDocumentFilter.ProcessItems;
var
    currY, currItem, k, stylenum : integer;
    currText, cellREF : string;
    currExpType : TExportType;
    reqCol : integer;
{$ifndef DXE}
    zipFile : TZipfile;
    zstream : TMemorystream;
    zcomp : TZipCompression;
{$endif}
begin
{$ifdef QRDEMO}
    exit;
{$endif}
    //FSortList.SaveToFile('sortlist.txt'); // debugging

    Load_ContentTypes_file(Content_Types);
    Load_dotrels_file(dotrels);
    loadThemes(theme1);
{$ifndef DXE}
    zcomp := TZipCompression.zcDeflate;
    zipfile := TZipfile.Create;
    zipfile.Open(filename,Tzipmode.zmWrite);
    zstream := TMemorystream.Create;
    Content_Types.SaveToStream(zstream, TEncoding.UTF8);
    zstream.Position := 0;
    zipfile.Add(zstream, '[Content_Types].xml', zcomp);

    zstream.Clear;
    dotrels.SaveToStream(zstream, TEncoding.UTF8);
    zstream.Position := 0;
    zipfile.Add(zstream, '_rels/.rels', zcomp);

    zstream.Clear;
    //workbook_xml_rels.SaveToStream(zstream, TEncoding.UTF8);
    zstream.Position := 0;
    //zipfile.Add(zstream, 'word/_rels/workbook.xml.rels', zcomp);


    zstream.Clear;
    styles.SaveToStream(zstream, TEncoding.UTF8);
    zstream.Position := 0;
    zipfile.Add(zstream, 'word/styles.xml', zcomp);

    zstream.Clear;
    //sheet1.SaveToStream(zstream, TEncoding.UTF8);
    zstream.Position := 0;
    zipfile.Add(zstream, 'word/document/document.xml', zcomp);
    zstream.Free;
    zipfile.Close;
    zipfile.Free;
{$endif}
end;

// overridden Finish
procedure TQRDOCXDocumentFilter.Finish;
begin
    if fconcatenating then exit;
    ProcessItems;
    inherited;
end;

procedure TQRDOCXDocumentFilter.EndConcat;
begin
     fconcatenating := false;
     Finish;
end;

procedure TQRDOCXDocumentFilter.TextOutRec( ExportInfo : TExportInfoRec);
var
  //I  : integer;
  nItem : docxTextItem;
  sortstr, colorstr, xlsxcolstr, boldstr, italicstr, xfontstr, xstylestr, xfillstr, hastr : string;
  xfindex, xsindex, xfillind : integer;
begin
       nItem.X := ExportInfo.Xpos;
       nItem.Y := ExportInfo.Ypos + FPageYOffset;
       if nItem.Y > FMaxYValue then FMaxYValue := nItem.Y;
       nItem.text := EntityReplace(ExportInfo.Text);
       nItem.controlName := ExportInfo.controlName;
       // old style stuff  ?
       nItem.fontname := ExportInfo.Font.Name;
       nItem.fontsize := ExportInfo.Font.Size;
       nItem.fontbold := fsBold in ExportInfo.Font.Style;
       nItem.fontitalic := fsItalic in ExportInfo.Font.Style;
       nItem.fontstrike := fsStrikeout in ExportInfo.Font.Style;
       nItem.fontcolor := ExportInfo.Font.Color;
       colorstr := colTrans(Nitem.fontcolor);
       if nItem.fontcolor<0 then nItem.fontcolor := 0;
       if trim(nItem.controlName)='' then
              nItem.controlName := 'noname';
       //xlsx style stuff
       // <font><i/><b/><sz val="10"/><name val="Arial"/><color rgb="FF7F7F7F"/></font>
       xlsxcolstr := colorstr;
       boldstr := '';
       if nItem.fontbold then boldstr := '<b/>';
       italicstr := '';
       if nItem.fontitalic then italicstr := '<i/>';
       xfontstr := '<font>'+boldstr+italicstr+'<sz val="'+inttostr(nItem.fontsize)+'"/><name val="'+nItem.fontname+'"/><color rgb="'+xlsxcolstr+'"/></font>';
       xfindex := fontlist.IndexOf(xfontstr);
       if xfindex = -1 then
       begin
           fontlist.Add(xfontstr);
           xfindex := fontlist.Count-1;
       end;
       xfillind := 0;
       if exportinfo.BGColor<>clWhite then
       begin
            xfillstr := '<fill><patternFill patternType="solid"><fgColor rgb="'+colTrans(exportinfo.BGColor)+'"/></patternFill></fill>';
            xfillind := fillslist.IndexOf(xfillstr);
            if xfillind = -1 then
            begin
                fillslist.Add(xfillstr);
                xfillind := fillslist.Count-1;
            end;
       end;
       if exportInfo.Alignment=taLeftJustify then hastr := 'left'
       else if exportInfo.Alignment=taRightJustify then hastr := 'right'
       else hastr := 'center';
       xstylestr := '<xf numFmtId="'+inttostr(99)+'" fontId="'+inttostr(xfindex)+'" fillId="'+inttostr(xfillind)+'" borderId="0" xfId="0">'+
                    '<alignment vertical="center" horizontal="'+hastr+'"/></xf>';
       xsindex := styleslist.IndexOf(xstylestr);
       if xsindex = -1 then
       begin
           styleslist.Add(xstylestr);
           xsindex := styleslist.Count-1;
       end;
       nitem.fontsize := xsindex;// fontsize is now the style index

       setlength(FItems,FItemcount+1);
       FItems[FItemcount] := nItem;
       sortstr := format( '%7d:%7d:%7d',[trunc(nItem.Y), nItem.col, FItemcount]);
       sortstr := stringreplace( sortstr, ' ','0',[rfReplaceall]);
       sortstr := sortstr+':'+nItem.text;
       inc(FItemcount);
end;

procedure TQRDOCXDocumentFilter.EndPage;
begin
     //do nothing;
end;

procedure TQRDOCXDocumentFilter.NewPage;
begin
     inc(FPagenumber);
     FPageYoffset := FMaxYvalue;
end;

function EntityReplace( var ctext : string ) : string;
begin
     ctext :=  stringreplace( ctext, '&', '&amp;', [rfReplaceAll] ); // must be first
     ctext :=  stringreplace( ctext, '<', '&lt;', [rfReplaceAll] );
     ctext :=  stringreplace( ctext, '>', '&gt;', [rfReplaceAll] );
     ctext :=  stringreplace( ctext, '''', '&apos;', [rfReplaceAll] );
     ctext :=  stringreplace( ctext, '"', '&quot;', [rfReplaceAll] );
     result := ctext;
end;

function ColTrans( ct : TColor ) : string;
var
   tempstr : string;
begin
    if ct < 0 then
    begin
        ct := ct and $FFFFFF;
    end;
    tempstr := format ( '%6.6x', [longint(ct)]);
    result := 'FF' + copy( tempstr, 5, 2 ) +copy( tempstr, 3, 2 )  +copy( tempstr, 1, 2 ) ;
end;
// strip off file extension
function basename( fname : string ) : string;
var
   p : integer;
   ps,fs : string;
begin
    basename := fname;
    ps:=sysutils.ExtractFilePath(fname);
    fs:=sysutils.ExtractFileName(fname);
    p := pos( '.', fs );
    if p = 0 then exit;
    basename := ps + copy( fs, 1, p - 1 );
end;

initialization
   xmlDocName := 'Untitled Sheet';


end.

