unit About;

interface

uses Windows, Classes, Graphics, Forms, Controls, StdCtrls,
  Buttons, ExtCtrls, ComCtrls, Vcl.WinXCtrls;

type
  TAboutBox = class(TForm)
    Panel1: TPanel;
    ProgramIcon: TImage;
    ProductName: TLabel;
    Version: TLabel;
    Copyright: TLabel;
    Comments: TLabel;
    LblVerzija: TLabel;
    pr: TProgressBar;
    OKButton: TButton;
    AI: TActivityIndicator;
    procedure FormShow(Sender: TObject);
    procedure FormHide(Sender: TObject);
    procedure UpdatePR(hint: string);
    procedure setmax(max: Integer);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  AboutBox: TAboutBox;

implementation

uses Global_params, SysUtils, unitprevod;

{$R *.DFM}

procedure TAboutBox.FormShow(Sender: TObject);
var SearchRec: TSearchRec;

function GetAppVersion: string;
  var
    Size, Size2: DWord;
    Pt, Pt2: Pointer;
    buildDate: TDateTime;
  begin
    Size := GetFileVersionInfoSize(PChar(ParamStr(0)), Size2);
    if Size > 0 then
    begin
      GetMem(Pt, Size);
      try
        GetFileVersionInfo(PChar(ParamStr(0)), 0, Size, Pt);
        VerQueryValue(Pt, '\', Pt2, Size2);
        buildDate := PImageNtHeaders(HInstance + Cardinal(PImageDosHeader(HInstance)^._lfanew))^.FileHeader.TimeDateStamp / SecsPerDay + UnixDateDelta;
        with TVSFixedFileInfo(Pt2^) do
        begin
          Result := 'Verzija ' +
            IntToStr(HiWord(dwFileVersionMS)) + '.' +
            IntToStr(LoWord(dwFileVersionMS)) + '.' +
            IntToStr(HiWord(dwFileVersionLS)) + ' (' + DateToStr(buildDate) + ')';
            //IntToStr(HiWord(dwFileVersionLS)) + ' (' + DateToStr(FileDateToDateTime(FileAge(Application.ExeName))) + ')'; // + '.' +
//            IntToStr(LoWord(dwFileVersionLS));
        end;
      finally
        FreeMem(Pt);
      end;
    end;
  end;

begin
  ai.StartAnimation;
//  if nislovenija then
//    PrevediFormo(self);
  if AppIcon_prm<>'' then
     ProgramIcon.Picture.Icon.LoadFromFile(extractfilepath(application.exename) + AppIcon_prm);
  try
    lblVerzija.Caption := GetAppVersion;
//    lblVerzija.Caption:='Verzija ('+DateToStr(FileDateToDateTime(FileAge(application.ExeName)))+')';
  except
    lblVerzija.Caption:='';
  end;
  pr.Max := 172;

end;


procedure TAboutBox.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  ai.StopAnimation;
end;

procedure TAboutBox.FormHide(Sender: TObject);
begin
  ai.StopAnimation;
  pr.Hide;
end;
procedure TAboutBox.setmax(max: Integer);
begin
  pr.Max := max;
end;

procedure TAboutBox.UpdatePR(hint: string);
begin
  if not pr.Visible then pr.Visible := True;

  pr.Position := pr.Position + 1;
  pr.Hint := hint;
//  pr.Repaint;
  self.repaint;
end;

end.
 
