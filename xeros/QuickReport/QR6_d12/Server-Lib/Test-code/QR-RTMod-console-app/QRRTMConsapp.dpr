program QRRTMConsapp;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  {FastMM4,}
  System.SysUtils,
  QRRTMComp,
  classes,
  fmQuickrpt,
  fmQRCtrls,
  windows,
  fmQRQRBarcode,
  DrBobCGI in 'DrBobCGI.pas';

type

TCallBackObj = class(TOBject)
public
    recnum : integer;
    inpStr : string;
    procedure EvHandler(Sender : TObject; var MoreData : Boolean);
    procedure getPostVars;
end;

procedure TCallBackObj.getPostVars;
var
   env: TStringlist;
   //postdata : string;
begin
   env := TStringList.Create;
  try
      //postdata := Value('Inp1') + ' ' + value('field1');
      //env.Add('post data : ' + postdata);
      inpStr := string(Value('Inp1'));
  finally
   //env.SaveToFile('environment.txt');
   env.Free;
  end;

end;

procedure  TCallBackObj.EvHandler(Sender : TObject; var MoreData : Boolean);
begin
    TQRLabel(TQuickrep(sender).GetQRControl('QRLabel1')).Caption := 'QR 6 - Post demo :' + inpstr;
    TQRLabel(TQuickrep(sender).GetQRControl('QRLabel2')).Caption := inttostr(recnum);
    TQRLabel(TQuickrep(sender).GetQRControl('QRLabel3')).Caption := floattostr(random(1200)/100);
    TQRQRBarcode(TQuickrep(sender).GetQRControl('QRQRBarcode1')).BarcodeText := 'QR6 HTML Server ' + inttostr(random(1200));
    moreData := recnum < 200;
    inc(recnum);
end;

{.$define ERRTRACE}
{$ifdef ERRTRACE}
function errFilename : string;
begin
   result := formatdatetime('E-hh-mm-ss', now) + '.txt';
end;
{$endif}

procedure ExecuteProgram;
var
{$ifdef ERRTRACE}
   tracelog : tstringlist;
{$endif}
   qrMod : TQRRTModule;
   CBO : TCallBackObj;
   OutputStream : THandleStream;
   strsize : int64;
begin
{$ifdef ERRTRACE}
  tracelog := tstringlist.Create;
{$endif}
  CBO := TCallBackObj.Create;
  CBO.getPostVars;
  CBO.recnum := 1;
  OutputStream := THandleStream.Create(GetStdHandle(STD_OUTPUT_HANDLE));
  qrMod := TQRRTModule.Create(nil);
  try
     //fname := errFilename;
     qrmod.DesignFile := 'ONDRepUnit2-barcode.dfm';
     qrmod.OnNeedData := CBO.EvHandler;
     qrmod.UseContentHeader := true; // for cgi-bin apps
     try
       qrmod.LoadDesign;
     except
        on E : Exception do begin
{$ifdef ERRTRACE}
          tracelog.Add(E.message);
          tracelog.SaveToFile(errFilename);
{$endif}
          ExitCode := 1;
          //WriteLn('<html><body>Load failed</body></html>');
          exit;
        end;
     end;
     try
        qrmod.ExecuteDesign;
     except
        on E : Exception do begin
{$ifdef ERRTRACE}
          tracelog.Add(E.message);
          tracelog.SaveToFile(errFilename);
{$endif}
          ExitCode := 1;
          WriteLn('<html><body>Exec failed failed</body></html>');
          exit;
        end;
     end;
     strsize := qrmod.QRRTQuickrep.HTMLStream.Size;
     qrmod.QRRTQuickrep.HTMLStream.Position := 0;
     OutputStream.CopyFrom(qrmod.QRRTQuickrep.HTMLStream, strsize);
     qrmod.QRRTQuickrep.HTMLStream.SaveToFile('ondreportdebug.html');
   finally
     qrmod.free;
     CBO.Free;
     OutputStream.Free;
{$ifdef ERRTRACE}
     tracelog.Free;
{$endif}
  end;
end;

begin
  try
    ExecuteProgram;
  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
{$ifdef TRACE}
  WriteLn('Done. Exit code '+inttostr(ExitCode)+' - closing in 5 sec');
  sleep(5000);
{$endif}

end.
