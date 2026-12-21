{ This example shows how to use the TQRPrinter class with the help
  of TQRPrintJob. The only really interesting is the TTextFilePrinter
  class and expecially the overridden CreateOutput method }


unit fileprnt;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, qrprntr, qrbonus,
  StdCtrls;

type
{$R quickrpt.res}

  TTextFilePrinter = class(TQRPrintJob)
  private
    FFileName : string;
    FFontName : string;
    FFontSize : integer;
    ProgressDown : boolean;
  protected
    procedure CreateOutput(AQRPrinter : TQRPrinter); override;
    procedure StartNewPage(AQRPrinter : TQRPrinter);
  public
    property FileName : string read FFileName write FFileName;
    property FontName : string read FFontName write FFontName;
    property FontSize : integer read FFontSize write FFontSize;
  end;

  TDemoForm = class(TForm)
    BrowseButton: TButton;
    Filename: TEdit;
    Label1: TLabel;
    Fontname: TComboBox;
    Label2: TLabel;
    Label3: TLabel;
    FontSize: TComboBox;
    PreviewButton: TButton;
    PrintButton: TButton;
    ExitButton: TButton;
    OpenDialog: TOpenDialog;
    procedure FilenameKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BrowseButtonClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ExitButtonClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure PreviewButtonClick(Sender: TObject);
    procedure PrintButtonClick(Sender: TObject);
  private
    aFilePrinter : TTextFilePrinter;
    procedure SetValues;
  end;

var
  DemoForm: TDemoForm;

implementation

{$R *.DFM}


procedure TTextFilePrinter.StartNewPage(AQRPrinter : TQRPrinter);
begin
  { This must be done for each new page }
  AQRPrinter.NewPage;
  AQRPrinter.Canvas.Font.Name := FontName;
  AQRPrinter.Canvas.Font.Size := FontSize;
end;

procedure TTextFilePrinter.CreateOutput(AQRPrinter : TQRPrinter);
var
  LineHeight : integer;
  aTextFile : Text;
  aLine : string;
  VPos : integer;
begin
  if FileExists(FileName) then
  begin
    AQRPrinter.Title := Filename;
    Assign(ATextFile, Filename);
    Reset(aTextFile);
    with AQRPrinter do
    try
      BeginDoc;
      StartNewPage(AQRPrinter);
      { Use a top margin of 10 mm }
      VPos := YPos(100);
      LineHeight := Canvas.TextHeight('A');
      while not eof(ATextFile) do
      begin
        ReadLn(aTextFile, aLine);
        Canvas.TextOut(Xpos(100), VPos, aLine);
        inc(VPos, LineHeight);
        { Check if bellow bottom margin of 10 mm }
        if VPos >= YSize(PaperLength - 100) then
        begin
          StartNewPage(AQRPrinter);
          VPos := YPos(100);
          { Make progress bar move up and down... }
          if ProgressDown then
          begin
            AQRPrinter.Progress := AQRPrinter.Progress - 10;
            if AQRPrinter.Progress = 0 then
              ProgressDown := false;
          end else
          begin
            AQRPrinter.Progress := AQRPrinter.Progress + 10;
            if AQRPrinter.Progress = 100 then
              ProgressDown := true;
          end;
        end;
        { Check if print job cancelled or preview form closed }
        if AQRPrinter.Cancelled then exit;
        { Allow redrawing... }
        Application.ProcessMessages;
      end;
      EndDoc;
    finally
      Close(ATextFile);
      AQRPrinter.Progress := 100;
    end;
  end;
end;

procedure TDemoForm.FilenameKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  PreviewButton.Enabled := FileExists(Filename.Text);
  PrintButton.Enabled := PreviewButton.Enabled;
end;

procedure TDemoForm.BrowseButtonClick(Sender: TObject);
var
  dummy : word;
begin
  if OpenDialog.Execute then
    Filename.Text := OpenDialog.Filename;
  FilenameKeyUp(Self, dummy, []);
end;

procedure TDemoForm.FormCreate(Sender: TObject);
begin
  FontName.Items.Assign(GetFonts);
  FontName.ItemIndex := FontName.Items.IndexOf('Courier New');
  FontSize.ItemIndex := FontSize.Items.IndexOf('10');
  aFilePrinter := TTextFilePrinter.Create;
end;

procedure TDemoForm.ExitButtonClick(Sender: TObject);
begin
  Close;
end;

procedure TDemoForm.FormDestroy(Sender: TObject);
begin
  AFilePrinter.Free;
end;

procedure TDemoForm.SetValues;
begin
  aFilePrinter.FileName := FileName.Text;
  aFilePrinter.FontName := FontName.Text;
  aFilePrinter.FontSize := StrToInt(FontSize.Text);
end;

procedure TDemoForm.PreviewButtonClick(Sender: TObject);
begin
  SetValues;
  aFilePrinter.Preview;
end;

procedure TDemoForm.PrintButtonClick(Sender: TObject);
begin
  SetValues;
  aFilePrinter.Print;
end;

end.
