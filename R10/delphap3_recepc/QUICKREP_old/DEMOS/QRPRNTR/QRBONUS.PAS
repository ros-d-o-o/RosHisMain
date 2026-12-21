{ :::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
  :: QuickReport 2.0 for Delphi 1.0/2.0/3.0                  ::
  ::                                                         ::
  :: QRBONUS - Bonus classes                                 ::
  ::                                                         ::
  :: Copyright (c) 1997 QuSoft AS                            ::
  :: All Rights Reserved                                     ::
  ::                                                         ::
  :: web: http://www.qusoft.no    mail: support@qusoft.no    ::
  ::                              fax: +47 22 41 74 91       ::
  ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: }

unit QRBonus;

interface

uses
  Forms, QRPrntr;

type
  { TQRPrintJob
    This class works as a wrapper around TQRPrinter, making your life easier
    if you want to use this independently of the rest of QuickReport.
    Override the CreateOutput method to create the actual output and call the
    AQRPrinter.XPos, YPos, XSize and YSize to convert any coordinates from 0.1mm
    to actual device coordinates. The example bellow will write a text at
    a position 2 x 2 cm from the top left corner :

    procedure MyClass.CreateOutput(AQRPrinter : TQRPrinter);
    begin
      AQRPrinter.BeginDoc;
      AQRPrinter.NewPage;
      AQRPrinter.Canvas.TextOut(AQRPrinter.XPos(200), AQRPrinter.YPos(200),'Hello World!');
      AQRPrinter.EndDoc;
    end;

    A cleaner version might look like this:

    procedure MyClass.CreateOutput(AQRPrinter : TQRPrinter);
    begin
      with AQRPrinter do
      begin
        BeginDoc;
        NewPage;
        Canvas.TextOut(XPos(200), YPos(200),'Hello World!');
        EndDoc;
      end;
    end;

    }

  TQRPrintJob = class
  protected
    procedure CreateOutput(AQRPrinter : TQRPrinter); virtual;
  public
    procedure Print;
    procedure Preview;
  end;

implementation

procedure TQRPrintJob.CreateOutput(AQRPrinter : TQRPrinter);
begin
end;

procedure TQRPrintJob.Preview;
var
  aQRPrinter : TQRPrinter;
begin
  aQRPrinter := TQRPrinter.Create;
  with aQRPrinter do
  try
    Destination := qrdMetafile;
    OnGenerateToPrinter := Self.Print;
    Preview;
    Application.ProcessMessages;
    CreateOutput(aQRPrinter);
    repeat
      Application.ProcessMessages
    until not aQRPrinter.ShowingPreview;
  finally
    Free;
  end;
end;

procedure TQRPrintJob.Print;
var
  aQRPrinter : TQRPrinter;
begin
  aQRPrinter := TQRPrinter.Create;
  with aQRPrinter do
  try
    Destination := qrdPrinter;
    CreateOutput(aQRPrinter);
  finally
    Free;
  end;
end;

end.
