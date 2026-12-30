unit QRRTMReg;
{-------------------------------------------------------------------------------
 unit QRRTMReg

   Registers server components TQRRTModule, TFMXQRAbsTable

 (c) 2015 QBS Software Ltd
--------------------------------------------------------------------------------}

interface
uses
     System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
     Controls, Forms, Dialogs, Graphics ;

  procedure Register;

implementation
uses QRRTMComp, DesignIntf, DesignEditors,fmQuickrpt, fmQRCtrls, fmQRAbsDatas;
{$R fmQR5Comps.dcr}

procedure Register;
begin
   registerComponents( 'QRHTMLServer', [ TQRRTModule, TFMXQRAbsTable]);
end;

initialization

 end.
