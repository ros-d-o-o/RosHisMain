unit WebModuleUnit1;

interface

uses System.SysUtils, System.Classes, Web.HTTPApp, QRRTMComp, fmQuickrpt, fmQrctrls;

type
  TWebModule1 = class(TWebModule)
    procedure WebModule1DefaultHandlerAction(Sender: TObject;
      Request: TWebRequest; Response: TWebResponse; var Handled: Boolean);
  private
  public
    recnum : integer;
    procedure ONDHandler(Sender : TObject; var MoreData : Boolean);
  end;

var
  WebModuleClass: TComponentClass = TWebModule1;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}
var
   qrrtm : TQRRTModule;

{$R *.dfm}

procedure  TWebModule1.ONDHandler(Sender : TObject; var MoreData : Boolean);
begin
    TQRLabel(TQuickrep(sender).GetQRControl('QRLabel2')).Caption := inttostr(recnum);
    TQRLabel(TQuickrep(sender).GetQRControl('QRLabel3')).Caption := floattostr(random(1200)/100);
    moreData := recnum < 100;
    inc(recnum);
end;

const
   defcont = '<html>' +
    '<head><title>Web Server Application</title></head>' +
    '<body><p>QuickReport HTTP Server proto Application</p></body>' +
    '</html>';

   lerrcont = '<html>' +
    '<head><title>Web Server Application</title></head>' +
    '<body><p>QuickReport HTTP Server Application</p><p>Load failed</p></body>' +
    '</html>';

   exerrcont = '<html>' +
    '<head><title>Web Server Application</title></head>' +
    '<body><p>QuickReport HTTP Server Application</p><p>execution failed</p></body>' +
    '</html>';

procedure TWebModule1.WebModule1DefaultHandlerAction(Sender: TObject;
  Request: TWebRequest; Response: TWebResponse; var Handled: Boolean);
var
   outlist : TStringlist;
begin
{$ifdef DEFLT}
  Response.Content := defcont;
  exit;
{$endif}
   outlist := TStringlist.Create;
   qrrtm := TQRRTModule.Create(nil);
   try
    qrrtm.OnNeedData := ONDHandler;
    qrrtm.DesignFile := 'designs/ONDRepUnit2.dfm';
    try
     qrrtm.LoadDesign;
    except
       Response.Content := lerrcont;
       exit;
    end;
    try
      recnum := 0;
      qrrtm.ExecuteDesign;
    except
       Response.Content := exerrcont;
       exit;
    end;
    outlist.LoadFromStream(qrrtm.QRRTQuickrep.HTMLStream);
    Response.Content := outlist.Text;
   finally
     outlist.Free;
     qrrtm.Free;
   end;
end;

end.
