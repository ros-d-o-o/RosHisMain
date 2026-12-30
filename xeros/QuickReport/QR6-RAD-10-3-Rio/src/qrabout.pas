{ :::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
  :: QuickReport 5.0 for Delphi and C++Builder               ::
  ::                                                         ::
  :: QRAbout.PAS - QuickReport About box with registration   ::
  ::                                                         ::
  :: Copyright (c) 2008 QBS Software                         ::
  :: All Rights Reserved                                     ::
  ::                                                         ::
  :: web: http://www.quickreport.co.uk                       ::
  ::                                                         ::
  ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: }

{$I QRDEFS.INC}
{.$define QRDEMO}
unit QRAbout;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, OleCtrls, ShellAPI;

type
  { TQRAboutbox, About box with registration form and services }
  TQRAboutBox = class(TForm)
    Button1: TButton;
    Label1: TLabel;
    Label2: TLabel;
    VisitLabel: TLabel;
    Label3: TLabel;
    Bevel1: TBevel;
    Label5: TLabel;
    Image2: TImage;
    Shape1: TShape;
    Image3: TImage;
    Label4: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    DSLabel: TLabel;
    procedure Button3Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Label3Click(Sender: TObject);
    procedure Label3MouseEnter(Sender: TObject);
    procedure Label3MouseLeave(Sender: TObject);
    procedure Label7Click(Sender: TObject);
    procedure Label7MouseEnter(Sender: TObject);
    procedure Label7MouseLeave(Sender: TObject);
  end;

  function GetQRVersion : string;

implementation

{$R *.DFM}

uses QR6Const;

function GetQRVersion : string;
var
    abox : TQRAboutBox;
begin
   result := 'QR6';
    try
      abox := TQRAboutBox.Create(Application);
      result := abox.Label1.Caption + ' ' + abox.Label6.Caption;
    finally
      FreeAndNil(abox);
    end;
end;


{ TQRAboutBox }

procedure TQRAboutBox.Button3Click(Sender: TObject);
begin
  Close;
end;

procedure TQRAboutBox.FormCreate(Sender: TObject);
begin
{$ifdef QRDEMO}
   label1.caption := 'Version 6.00 Win64 Trial';
{$else}
   label1.caption := 'Version 6.00 Win64';
{$endif}
{$ifdef QRBETA}
   label1.caption := 'Version 6.00 BETA Test';
{$endif}
  label6.caption := 'Build 4.28 (10/07/2019)';

  VisitLabel.Caption := SqrAboutInfo;
  Label3.Cursor := crHandPoint;
end;

procedure TQRAboutBox.Label3Click(Sender: TObject);
const
  QRPage = 'www.quickreport.co.uk';
begin
  ShellExecute(Handle, 'open', QRPage, nil, nil, SW_SHOW);
end;

procedure TQRAboutBox.Label3MouseEnter(Sender: TObject);
begin
      label3.Font.Color := clRed;
end;

procedure TQRAboutBox.Label3MouseLeave(Sender: TObject);
begin
         label3.Font.Color := clNavy;
end;

procedure TQRAboutBox.Label7Click(Sender: TObject);
const
  QRPage = 'http://forum.quickreport.co.uk';
begin
  ShellExecute(Handle, 'open', QRPage, nil, nil, SW_SHOW);
end;


procedure TQRAboutBox.Label7MouseEnter(Sender: TObject);
begin
      label7.Font.Color := clRed;
end;

procedure TQRAboutBox.Label7MouseLeave(Sender: TObject);
begin
         label7.Font.Color := clNavy;
end;

end.
