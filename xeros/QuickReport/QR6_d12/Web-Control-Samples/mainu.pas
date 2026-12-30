unit mainu;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Buttons, Vcl.ExtCtrls, Vcl.StdCtrls,
  QRColorBox;

type
  TForm1 = class(TForm)
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    SpeedButton5: TSpeedButton;
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure SpeedButton5Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation
uses webtabunit, qrprntr, shellAPI, qrwebfilt, introrepunit, standWebPreview, qrwebpreviewau,webintroform,
     quickrpt;
{$R *.dfm}
procedure TestForm( qrp : TQuickrep; htmlfile : string);
var
    htmlf : TQRGHTMLDocumentfilter;
begin
    htmlf := TQRGHTMLDocumentfilter.Create(htmlfile);
    qrp.ExportWebForm(htmlf);
    shellExecute(form1.Handle,'Open',pwidechar(htmlfile),'','.',5);
    htmlf.Free;
end;

procedure TForm1.SpeedButton1Click(Sender: TObject);
begin
     TestForm( standPrevFrm.quickrep1, 'WebPreviewTest.html');
end;

procedure TForm1.SpeedButton2Click(Sender: TObject);
begin
     TestForm( frmWebIntro.quickrep1, 'QRWebIntro.html');
end;

procedure TForm1.SpeedButton3Click(Sender: TObject);
begin
       TestForm( WebPreviewfrmA.QuickRep1, 'PreviewformA.html');
end;

procedure TForm1.SpeedButton4Click(Sender: TObject);
begin
     TestForm( WebTabrep.QuickRep1, 'TabbedReport.html');
end;

procedure TForm1.SpeedButton5Click(Sender: TObject);
var
    htmlf : TQRGHTMLDocumentfilter;
begin
    htmlf := TQRGHTMLDocumentfilter.Create('IntroReport.html');
    IntRepForm.QuickRep1.ExportToFilter(htmlf);
    shellExecute(form1.Handle,'Open',pwidechar('IntroReport.html'),'','.',5);
    htmlf.Free;

end;

end.
