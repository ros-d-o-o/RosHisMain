{$I QRDEFS.INC}
unit QRexportbase;

interface
uses  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
      {$ifdef VCLGRAPHICS}vcl.graphics,{$endif}
       vcl.Controls, Forms, Dialogs, Data.DB, fmQR5Const, qrclasses;

const
     cQRPDefaultExt = 'QRP';      { Default extension for QRP files }

{$ifndef VCLGRAPHICS}
  clBlack = TColors.Black;
  clMaroon = TColors.Maroon;
  clGreen = TColors.Green;
  clOlive = TColors.Olive;
  clNavy = TColors.Navy;
  clPurple = TColors.Purple;
  clTeal = TColors.Teal;
  clGray = TColors.Gray;
  clSilver = TColors.Silver;
  clRed = TColors.Red;
  clLime = TColors.Lime;
  clYellow = TColors.Yellow;
  clBlue = TColors.Blue;
  clFuchsia = TColors.Fuchsia;
  clAqua = TColors.Aqua;
  clLtGray = TColors.LtGray;
  clDkGray = TColors.DkGray;
  clWhite = TColors.White;
  StandardColorsCount = 16;

  clMoneyGreen = TColors.MoneyGreen;
  clSkyBlue = TColors.LegacySkyBlue;
  clCream = TColors.Cream;
  clMedGray = TColors.MedGray;
  ExtendedColorsCount = 4;

  clNone = TColors.SysNone;
  clDefault = TColors.SysDefault;
{$endif}


type

{$ifndef VCLGRAPHICS}
  TFont = record
       name : string;
       size : single;
       color : TColor;
       height : single;
  end;

  TColor = integer;

  TCanvas = TComponent;
{$endif}

  TExportInfoRec = record
               Xpos, Ypos : extended;
               Font : TFont;
               BGColor : TColor;
               Alignment : TAlignment;
               Text : string;
               Column : integer;
               ControlWidth : integer;
               ControlHeight : integer;
               ControlTransparent : boolean;
               ExportAs : TExportType;
               ControlName : string;
             end;

   TTextEncoding = ( AnsiEncoding,
                     ASCIIEncoding,
                     BigEndianUnicodeEncoding,
                     DefaultEncoding,
                     UnicodeEncoding,
                     UTF7Encoding,
                     UTF8Encoding);

  TQRTextEncoding = class(TEncoding)
    public
     function GetMaxByteCount(CharCount: Integer): Integer; override;
     function GetMaxCharCount(ByteCount: Integer): Integer; override;
     function GetPreamble: TBytes;override;

  end;
  { TQRExportFilterLibrary }
  TQRExportFilterClass = class of TQRExportFilter;

  TQRExportFilterLibraryEntry = class
  private
    FExportFilterClass : TQRExportFilterClass;
    FName : string;
    FExtension : string;
  public
    property ExportFilterClass : TQRExportFilterClass read FExportFilterClass write FExportFilterClass;
    property FilterName : string read FName write FName;
    property Extension : string read FExtension write FExtension;
  end;

  TQRExportFilterLibrary = class
  private
    FFilterList : TList;
  protected
    function GetSaveDialogFilter : string;
  public
    constructor Create;
    destructor Destroy; override;
    procedure AddFilter(AFilter : TQRExportFilterClass);
    procedure RemoveFilter(AFilter : TQRExportFilterClass);
    function GetFilterByExtension( fext : string) : TQRExportFilterLibraryEntry;
    property Filters : TList read FFilterList;
    property SaveDialogFilterString : string read GetSaveDialogFilter;
  end;

  { TQRExportFilter }
  TQRExportFilter = class
  private
    //FOriginalQRPrinter : TQRPrinter;
    FActive : boolean;
    FFilename : string;
    FOwner : TComponent;
  protected
    function GetDescription : string; virtual;
    function GetExtension : string; virtual;
    function GetFilterName : string; virtual;
    function GetVendorName : string; virtual;
    function GetStreaming : boolean; virtual;
  public
     finalDoc : TStringlist;
    constructor Create(Filename : string);virtual;
    destructor Destroy;override;
    procedure Start(PaperWidth, PaperHeight : integer; Font : TFont); virtual;
    procedure EndPage; virtual;
    procedure Finish; virtual;
    procedure NewPage; virtual;
    procedure AcceptGraphic( Xoff, Yoff : extended; GControl : TControl); virtual;
    procedure AcceptTextControl( Xoff, Yoff : extended; GControl : TControl); virtual;
    procedure AcceptBand( aBand : TControl; Xoff, Yoff, Expanded : extended); virtual;
    procedure TextOut(X,Y : extended; Font : TFont; BGColor : TColor; Alignment : TAlignment; Text : string); virtual;
    procedure TextOutRec( ExportInfo : TExportInfoRec); virtual;
    property Active : boolean read FActive write FActive;
    property Description : string read GetDescription;
    property FileExtension : string read GetExtension;
    property Filename : string read FFilename;
    property Name : string read GetFilterName;
    property Owner : TComponent read FOwner write FOwner;
    property Streaming : boolean read GetStreaming;
    property Vendor : string read GetVendorName;
    //property OriginalQRPrinter : TQRPrinter read FOriginalQRPrinter write FOriginalQRPrinter;
  end;

  var
    QRExportFilterLibrary : TQRExportFilterLibrary;
    CompositePrinterIndex : integer;

implementation

{ TQRExportFilterLibrary }

constructor TQRExportFilterLibrary.Create;
begin
  inherited Create;
  FFilterList := TList.Create;
end;

destructor TQRExportFilterLibrary.destroy;
var
  I : integer;
begin
  for I := 0 to FFilterList.Count - 1 do
    TQRExportFilterLibraryEntry(FFilterList[I]).Free;
  FFilterList.Free;
  inherited Destroy;
end;

procedure TQRExportFilterLibrary.AddFilter(AFilter : TQRExportFilterClass);
var
  aTmpFilter : TQRExportFilter;
  aLibraryEntry : TQRExportFilterLibraryEntry;
  k : integer;
  exists : boolean;
begin
  aTmpFilter := AFilter.Create('');
  aLibraryEntry := TQRExportFilterLibraryEntry.Create;
  aLibraryEntry.ExportFilterClass := AFilter;
  aLibraryEntry.FilterName := aTmpFilter.Name;
  aLibraryEntry.Extension := aTmpFilter.FileExtension;
  aTmpFilter.Free;
  // is there one of these already ?
  exists := false;
  for k := 0 to FFilterlist.Count-1 do
  begin
      if TQRExportFilterLibraryEntry(FFilterlist[k]).ExportFilterClass.ClassNameIs(AFilter.ClassName) then
                                   exists := true;
  end;
  if not exists then FFilterList.Add(aLibraryEntry)
  else
      aLibraryEntry.Free;
end;

procedure TQRExportFilterLibrary.RemoveFilter(AFilter : TQRExportFilterClass);
var
  aTmpFilter : TQRExportFilter;
  I : integer;
  aLibraryEntry : TQRExportFilterLibraryEntry;
begin
  if FFilterlist = nil then exit;
  try
    aTmpFilter := AFilter.Create('');
    for I := 0 to FFilterList.Count - 1 do
      if TQRExportFilterLibraryEntry(FFilterList[I]).FilterName = aTmpFilter.Name then
      begin
        aLibraryEntry := TQRExportFilterLibraryEntry(FFilterList[I]);
        FFilterList.Delete(I);
        aTmpFilter.Free;
        aLibraryEntry.Free;
        Exit;
      end;
    except
        // nothing
    end;
end;

function TQRExportFilterLibrary.GetFilterByExtension( fext : string) : TQRExportFilterLibraryEntry;
var
  I : integer;
begin
  result := nil;
  for I := 0 to Filters.Count - 1 do
    with TQRExportFilterLibraryEntry(Filters[I]) do
        if CompareText(Extension, fext)=0 then
        begin
            result := TQRExportFilterLibraryEntry(Filters[I]);
            exit;
        end;
end;

function TQRExportFilterLibrary.GetSaveDialogFilter : string;
var
  I : integer;
begin
  result := SqrQRFile + '(*.' +cQRPDefaultExt + ')|*.' + cqrpDefaultExt;
  for I := 0 to Filters.Count - 1 do
    with TQRExportFilterLibraryEntry(Filters[I]) do
        result := result + '|' + FilterName + ' (*.' + Extension + ')|*.' + Extension;
end;
{TQREncoding }
function TQRTextEncoding.GetMaxByteCount(CharCount: Integer): Integer;
begin
  Result := 0;
end;

function TQRTextEncoding.GetMaxCharCount(ByteCount: Integer): Integer;
begin
  Result := ByteCount;
end;

function TQRTextEncoding.GetPreamble: TBytes;
begin
  SetLength(Result, 0);
end;

{ TQRExportFilter }
constructor TQRExportFilter.Create(Filename : string);
begin
  inherited Create;
  FFilename := Filename;
  FOwner := nil;
  Active := false;
  finalDoc := TStringlist.create;
end;

destructor TQRExportFilter.Destroy;
begin
  //FreeAndNil(finaldoc);
  finaldoc.Clear;
  finaldoc.Free;
  inherited Destroy;
end;

function TQRExportFilter.GetDescription : string;
begin
  result := SqrAbstractFilterDescription;
end;

function TQRExportFilter.GetExtension : string;
begin
  result := '';
end;

function TQRExportFilter.GetFilterName : string;
begin
  result := SqrAbstractFilterName;
end;

function TQRExportFilter.GetVendorName : string;
begin
  result := SqrQuSoft;
end;

function TQRExportFilter.GetStreaming : boolean;
begin
  Result := false;
end;

procedure TQRExportFilter.Start(PaperWidth, PaperHeight : integer; Font : TFont);
begin
  Active := true;
end;

procedure TQRExportFilter.EndPage;
begin
end;

procedure TQRExportFilter.Finish;
begin
  Active := false;
end;

procedure TQRExportFilter.NewPage;
begin
end;

procedure TQRExportFilter.AcceptGraphic( Xoff, Yoff : extended; GControl : TControl);
begin
end;

procedure TQRExportFilter.AcceptTextControl( Xoff, Yoff : extended; GControl : TControl);
begin
end;

procedure TQRExportFilter.AcceptBand( aBand : TControl; Xoff, Yoff, Expanded : extended);
begin
end;

procedure TQRExportFilter.TextOut(X,Y : extended; Font : TFont; BGColor : TColor; Alignment : TAlignment; Text : string);
begin
end;

procedure TQRExportFilter.TextOutRec( ExportInfo : TExportInfoRec);
begin
end;

end.
