unit fmQRQRBarcode;

{$I QRDEFS.INC}
interface
uses Windows, fmquickrpt, DB, graphics,  classes, controls, fmQRCtrls, DelphiZXingQRCode_q;


type
  TQRQRBarcode = class(TQRPrintable)
  private
    FBCText : string;
    FBCEncoding : TQRCodeEncoding;
    FBCQuietzone : integer;
  protected
    procedure Print(OfsX, OfsY : integer); override;
  public
    jslist : TStringlist;
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure GetExpandedHeight(var newheight : extended ); override;
  published
    procedure RenderQRBarcode( bcdata : string; bcenc : TQRCodeEncoding; qzone, targx, targy, targwidth, targheight : integer; bcanvas : TCanvas);
    property BarcodeText : string read FBCText write FBCText;
    property BarcodeEncoding : TQRCodeEncoding read FBCEncoding write FBCEncoding;
    property QuietZone: integer read FBCQuietzone write FBCQuietzone default 5;
  end;

TQRQRDBBarcode = class(TQRQRBarcode)
  private
    FField : TField;
    FDataSet : TDataSet;
    FDataField : string;
    procedure SetDataField(const Value: string);
    procedure SetDataSet(Value: TDataSet);
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    procedure Prepare; override;
    procedure UnPrepare; override;
  public
    procedure GetFieldString( var DataStr : string); override;
    property Field: TField read FField;
  published
    property DataField: string read FDataField write SetDataField;
    property DataSet: TDataSet read FDataSet write SetDataSet;
    property BarcodeEncoding;
    property QuietZone;
end;

implementation
uses forms, fmQRwebfilt, sysutils;


procedure TQRQRBarcode.RenderQRBarcode( bcdata : string; bcenc : TQRCodeEncoding; qzone, targx, targy, targwidth, targheight : integer; bcanvas : TCanvas);
var
  QRCode: TDelphiZXingQRCode;
  Row, Column, cellwidth : Integer;
  tmpstr : string;
begin

    QRCode := TDelphiZXingQRCode.Create;
    try
      QRCode.Data := bcdata;
      QRCode.Encoding := bcenc;
      QRCode.QuietZone := qzone;
      if (qrcode.Columns < 1) or (qrcode.Rows<1) then exit;
      if targwidth < targheight  then
            cellwidth := targwidth div qrcode.Columns
      else
            cellwidth := targheight div qrcode.Rows;
      if cellwidth < 2 then exit;
      tmpstr := 'var !name!Data = [';
      for Row := 0 to QRCode.Rows - 1 do
      begin
        for Column := 0 to QRCode.Columns - 1 do
        begin
          if (QRCode.IsBlack[Row, Column]) then
            tmpstr := tmpstr + '1,'
          else
            tmpstr := tmpstr + '0,'
        end;
      end;
      tmpstr := tmpstr + '2];';
      jslist.Add(tmpstr );
      jslist.Add('DrawBarcode("!name!", !name!Data, '+inttostr(cellwidth)+', '+inttostr(qrcode.Rows)+');' );
    finally
      QRCode.Free;
    end;
end;

{ TQRQRBarcode }
constructor TQRQRBarcode.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle + [csFramed, csOpaque];
  Width := 105;
  Height := 105;
  FBCText := 'unset';
end;

destructor TQRQRBarcode.Destroy;
begin
  inherited Destroy;
end;

procedure TQRQRDBBarcode.Prepare;
begin
  inherited Prepare;
  FBCText := '';
  if assigned(FDataSet) then
  begin
    FField := DataSet.FindField(FDataField);
    FBCText := FField.AsString;
  end
  else
    FField := nil;
end;

// return value in screen pixels
procedure TQRQRBarcode.GetExpandedHeight(var newheight : extended );
begin
end;

procedure TQRQRDBBarcode.GetFieldString( var DataStr : string);
begin
end;

procedure TQRQRBarcode.Print(OfsX, OfsY : integer);
var
   dest : TRect;
begin
   jslist := TStringlist.create;
   Dest.Top := YPos(OfsY + Size.Top);
   Dest.Left := XPos(OfsX + Size.Left);
   Dest.Right := XPos(OfsX + Size.Width + Size.Left);
   Dest.Bottom := YPos(OfsY + Size.Height + Size.Top);
   try
     RenderQRBarcode( FBCText, FBCEncoding, FBCQuietzone,dest.Left,dest.Top,dest.Width, dest.height, nil);
     TQRGHTMLDocumentfilter(parentreport.ExportFilter).acceptScriptedControl(dest.Left,dest.Top,  self, jslist);
   finally
     jslist.free;
   end;
end;

procedure TQRQRDBBarcode.UnPrepare;
begin
  FField := nil;
  inherited UnPrepare;
end;

procedure TQRQRDBBarcode.SetDataSet(Value: TDataSet);
begin
  FDataSet := Value;
  if Value <> nil then Value.FreeNotification(Self);
end;

procedure TQRQRDBBarcode.SetDataField(const Value: string);
begin
  FDataField := Value;
end;

procedure TQRQRDBBarcode.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) and (AComponent = DataSet) then
    DataSet := nil;
end;


end.
