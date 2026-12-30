library mod_QRRTM;

uses
  {FastMM4,}
  Winapi.ActiveX,
  System.Win.ComObj,
  Web.WebBroker,
  Web.ApacheApp,
  Web.HTTPD24Impl,
  WebModuleUnit1 in 'WebModuleUnit1.pas' {WebModule1: TWebModule};

{$R *.res}

// httpd.conf entries:
//
(*

 <Location /xyz>
    SetHandler mod_webbroker-handler
 </Location>

 http://blog.marcocantu.com/blog/2014_july_apache_support_in_xe6.html
 http://www.blong.com/Articles/Apache%20For%20Windows/ApacheWindows.html


 LoadModule QRRTM_module modules/mod_QRRTM.dll
  <Location /delphi>
    SetHandler mod_QRRTM-handler
 </Location>

 http://127.0.0.1/delphi

*)
//
// These entries assume that the output directory for this project is the apache/modules directory.
//
// httpd.conf entries should be different if the project is changed in these ways:
//   1. The TApacheModuleData variable name is changed
//   2. The project is renamed.
//   3. The output directory is not the apache/modules directory
//

// Declare exported variable so that Apache can access this module.
var
  GModuleData: TApacheModuleData;
exports
  GModuleData name 'QRRTM_module';

begin
  CoInitFlags := COINIT_MULTITHREADED;
  Web.ApacheApp.InitApplication(@GModuleData);
  Application.Initialize;
  Application.WebModuleClass := WebModuleClass;
  Application.Run;
end.
