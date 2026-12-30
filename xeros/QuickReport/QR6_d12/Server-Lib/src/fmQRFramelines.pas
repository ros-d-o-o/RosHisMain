unit fmQRFramelines;
{====================================================================
  Class TQRFrameline

  Placed on a band, these controls make vertical lines
  at the XPos location.

  (c) 2005 QBS Software
====================================================================}
{$I QRDEFS.INC}
interface

uses
     Classes, Controls, StdCtrls, SysUtils, {$ifdef VCLGRAPHICS}vcl.graphics,{$endif} Buttons,
      ComCtrls, fmQR5Const, fmQRExpr, Data.DB, fmquickrpt;
type

  TQRFrameline = class(TQRPrintable)
  protected
    procedure Print(OfsX, OfsY : integer); override;
  public
    constructor Create( aOwner : TComponent); override;
  published
    property Left;

  end;


implementation

constructor TQRFrameline.Create( aOwner : TComponent);
begin
    // we don't do anything but maybe in a later version
    inherited Create( aOwner);
end;

procedure TQRFrameline.Print(OfsX, OfsY : integer);
begin
   // do nothing. Painted by TQRFrame.PaintIt
end;


end.
