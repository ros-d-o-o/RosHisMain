unit QRRTMComp;
{-------------------------------------------------------------------------------
 unit QRRTMComp

   base component to export to html from dfm design files in server applications

 (c) 2015 QBS Software Ltd
--------------------------------------------------------------------------------}
{$I QRDEFS.INC}
interface

uses
     System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
     vcl.Controls, vcl.Forms, {$ifdef VCLGRAPHICS}vcl.graphics,{$endif} data.db, fmQuickrpt, qrclasses ;

type

TQRRTModule = class(TComponent)
  protected
    FOnNeedData : TQROnNeedDataEvent;
    FDesignFile : String;
    FDataset : TDataset;
    FReportLoaded : boolean;
    FTopControl : TObject;
    FUseContentHeader : boolean;
    procedure setDesignFile( value : string);
    function getQuickRep : TQuickRep;
  public
    constructor Create( AOwner : TComponent) ; override;
    destructor Destroy; override;
    procedure LoadDesign;
    procedure LoadDesignString(instring : string);
    procedure LoadDesignFromStream(instream : TStream);
    procedure ExecuteDesign;
    property  QRRTQuickrep : TQuickrep read getQuickrep;
    property  ReportLoaded : boolean read FReportLoaded;
  published
    property  OnNeedData : TQROnNeedDataEvent read FOnNeedData write FOnNeedData;
    property  DesignFile : String read FDesignFile write setDesignFile;
    property  Dataset : TDataset read FDataset write FDataset;
    property  UseContentHeader : boolean read FUseContentHeader write FUseContentHeader;
end;


implementation
uses fmQRCtrls, fmQRWebfilt, fmQRPCtrls, fmQRQRBarcode;

var
      FRTQRep : TQuickrep;

constructor TQRRTModule.Create( AOwner : TComponent);
begin
     inherited Create(AOwner);
     FReportLoaded := false;
     FTopControl := nil;
     FRTQRep := nil;
end;

destructor TQRRTModule.Destroy;
begin
    if assigned(FTopControl) then FTopControl.Free;
    inherited Destroy;
end;

function TQRRTModule.getQuickRep : TQuickRep;
begin
     result := FRTQRep;
end;

procedure TQRRTModule.setDesignFile( value : string);
begin
    FDesignFile := value;
end;

procedure TQRRTModule.ExecuteDesign;
var
     htmlFilt : TQRGHTMLDocumentFilter;
begin
    if not self.FReportLoaded then exit;
    htmlFilt := TQRGHTMLDocumentFilter.Create('');
    htmlFilt.DocTitle := FRTQRep.ReportTitle;
    htmlFilt.AddContentHeader := FUseContentHeader;
    try
         FRTQRep.ExportToFilter(htmlFilt);
         htmlFilt.Stream.Position := 0;
         FRTQRep.HTMLStream.LoadFromStream(htmlFilt.Stream);
    finally
      htmlFilt.Stream.Free;
      htmlFilt.Free;
    end;
end;

procedure TQRRTModule.LoadDesignFromStream(instream : TStream);
var
    binstream : TMemoryStream;
    k, n : integer;
begin
  if instream <> nil then
  begin
     FRTQRep := nil;
     FReportLoaded := false;
     binstream := TMemoryStream.Create;
     try
      // convert text to binary format
      ObjectTextToBinary(instream, binstream);
      binstream.Position := 0;
      //try
        FTopControl := binstream.ReadComponent(nil);
      {except
         FReportLoaded := false;
         exit;
      end;}
      if  (FTopControl is TQuickRep) then
           FRTQRep := TQuickrep(FTopControl)
      else if  (FTopControl is TWinControl) then
      begin
           for k := 0 to TWinControl(FTopControl).ControlCount-1 do
             if TWinControl(FTopControl).Controls[k] is TQuickRep then
                    FRTQRep := TQuickrep(TWinControl(FTopControl).Controls[k]);
          if FRTQRep=nil then exit;
      end
      else
          exit;

      //try
       if FDataset <> nil then
       begin
            FRTQRep.DataSet := FDataset;
            for k := 0 to FRTQRep.ControlCount-1 do
            begin
                if FRTQRep.Controls[k] is TQRCustomband then
                begin
                     for n := 0 to TQRCustomband(FRTQRep.Controls[k]).ControlCount-1 do
                        if TQRCustomband(FRTQRep.Controls[k]).Controls[n] is TQRDBText then
                        begin
                              TQRDBText(TQRCustomband(FRTQRep.Controls[k]).Controls[n]).DataSet := FDataset;
                        end;
                end;
                if FRTQRep.Controls[k] is TQRGroup then
                begin
                    TQRGroup(FRTQRep.Controls[k]).Master := FRTQRep;
                end;
            end;
       end
       else if assigned(OnNeedData) then
                  FRTQRep.OnNeedData := FOnNeedData;
       FReportLoaded := true;
       {
      except

      end; }
     finally
       instream.Free;
       binstream.Free;
     end;
  end;
end;


procedure TQRRTModule.LoadDesign;
var
    instream : TFilestream;
begin
     FRTQRep := nil;
     FReportLoaded := false;
     instream := TFilestream.Create(FDesignFile, fmShareDenyWrite);
     LoadDesignFromStream( instream);
end;

procedure TQRRTModule.LoadDesignString(instring : string);
var
    instream : TStringstream;
begin
     FRTQRep := nil;
     FReportLoaded := false;
     //try
        instream := TStringstream.Create(instring);
     //except
     //   exit;
     //end;
     LoadDesignFromStream( instream);
end;


initialization
RegisterClass(TQuickrep);
RegisterClass(TQRBand);
RegisterClass(TQRGroup);
RegisterClass(TQRLabel);
RegisterClass(TQRDBText);
RegisterClass(TQRSysData);
RegisterClass(TQRShape);
RegisterClass(TQRExpr);
RegisterClass(TQRPLabel);
RegisterClass(TQRPExpr);
RegisterClass(TQRQRBarcode);


end.
