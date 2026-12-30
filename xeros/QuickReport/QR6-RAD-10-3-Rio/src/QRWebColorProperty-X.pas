unit QRWebColorProperty;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Buttons, DesignEditors, DesignIntf, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.ComCtrls;

type
  TQRWebColorEditor = class(TStringProperty)
  public
    procedure Edit; override;
    function GetAttributes: TPropertyAttributes; override;
    function GetValue: String; override;
    procedure SetValue(const Value: String); override;
  end;

  TQRWebColorDialog = class(TForm)
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    Panel1: TPanel;
    SpeedButton4: TSpeedButton;
    SpeedButton5: TSpeedButton;
    TrackBar1: TTrackBar;
    TrackBar2: TTrackBar;
    TrackBar3: TTrackBar;
    TrackBar4: TTrackBar;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure TrackBar1Change(Sender: TObject);
    procedure TrackBar2Change(Sender: TObject);
    procedure TrackBar3Change(Sender: TObject);
    procedure TrackBar4Change(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    //procedure SpeedButton5Click(Sender: TObject);
protected
    FQRWebColor : string;
  private
    red, green, blue : byte;
    webcolor : string;
    sColor : TColor;
    lastPos : integer;
    movingtocenter : boolean;
private
  function GetQRWebColor: string;
  procedure setQRWebColor(const Value: string);
public
  property QRWebColor: string read GetQRWebColor write setQRWebColor;

end;

var
  QRWebColorDialog: TQRWebColorDialog;
  trace : TStringlist;

implementation

{$R *.dfm}
function WebColorToVCLColor( wc : string ) : integer;
var
   lwc : string;
   tmpc : integer;
   r,g,b : byte;
begin
     lwc := '$' + copy(wc,2,6);
     tmpc := strtoint(lwc);
     b := ($000000FF and tmpc);
     G := ($0000FF00 and tmpc) Shr 8;
     r := ($00FF0000 and tmpc) Shr 16;
     result := rgb(r,g,b);
end;

function WebColorToColor( wc : string ) : integer;
var
   lwc : string;
begin
     lwc := '$' + copy(wc,2,6);
     result := strtoint(lwc);
end;

function ColTrans( ct : TColor ) : string;
var
   RGBColour: longint;
begin
   RGBColour := ColorToRGB(ct);
   result := Format('#%2.2x%2.2x%2.2x',[GetRValue(RGBColour),GetGValue(RGBColour),GetBValue(RGBColour)]);
end;
// property editor

procedure TQRWebColorEditor.Edit;
var
  F: TQRWebColorDialog;
  cstr : string;
begin
  //Initialize the property editor window
  F:= TQRWebColorDialog.Create(Application);
  try
    F.QRWebColor := GetValue;
    F.Panel1.Color := WebColorToVCLColor(F.QRWebColor);
    if F.ShowModal = mrOK then
    begin
        cstr := F.QRWebColor;
        SetValue(cstr);
    end;
  finally
    F.Free;
  end;
end;

function TQRWebColorEditor.GetAttributes: TPropertyAttributes;
begin
  Result := inherited GetAttributes + [paDialog];
end;

function TQRWebColorEditor.GetValue: String;
begin
  Result:= GetStrValue;
end;


procedure TQRWebColorEditor.SetValue(const Value: String);
begin
  SetStrValue(value);
end;

{TQRWebColorDialog}
procedure TQRWebColorDialog.FormCreate(Sender: TObject);
begin
     red := 0;
     blue := 0;
     green := 0;
     lastpos := 100;
end;

function TQRWebColorDialog.GetQRWebColor: string;
begin
     result := coltrans(panel1.Color);
end;

procedure TQRWebColorDialog.setQRWebColor(const Value: string);
begin
    panel1.Color := WebColorToVCLColor( value);
    QRWebColor := value;
end;

procedure TQRWebColorDialog.SpeedButton1Click(Sender: TObject);
begin
     self.ModalResult := mrOK;
end;

procedure TQRWebColorDialog.SpeedButton2Click(Sender: TObject);
begin
      self.ModalResult := mrCancel;
end;


procedure TQRWebColorDialog.SpeedButton4Click(Sender: TObject);
begin
   movingtocenter := true;
   lastpos := 100;
   trackbar4.Position := 100;
   movingtocenter := false;
end;

procedure TQRWebColorDialog.TrackBar1Change(Sender: TObject);
begin
      label1.caption := 'RED   ' + inttostr(trackbar1.Position);
      red := trackbar1.Position;
      panel1.Color := rgb(red,green,blue);
      application.ProcessMessages;
end;

procedure TQRWebColorDialog.TrackBar2Change(Sender: TObject);
begin
      label2.caption := 'GREEN ' + inttostr(trackbar2.Position);
      green := trackbar2.Position;
      panel1.Color := rgb(red,green,blue);
end;

procedure TQRWebColorDialog.TrackBar3Change(Sender: TObject);
begin
      label3.caption := 'BLUE ' + inttostr(trackbar3.Position);
      blue := trackbar3.Position;
      panel1.Color := rgb(red,green,blue);
end;

procedure TQRWebColorDialog.TrackBar4Change(Sender: TObject);
var
   del : integer;
begin
      if movingtocenter then exit;

      if (trackbar4.Position-lastpos) > 0 then del := 1
      else if (trackbar4.Position-lastpos) < 0 then del := -1
      else del := 0;

      if ((red=0) or (green=0) or (blue=0)) and (del<0) then  del := 0;
      if ((red=255) or (green=255) or (blue=255)) and (del>0) then  del := 0;

      trackbar1.Position := trackbar1.Position+del;
      trackbar2.Position := trackbar2.Position+del;
      trackbar3.Position := trackbar3.Position+del;
      lastpos := trackbar4.Position;
end;


{ in qreport.pas
procedure Register;
begin
  RegisterPropertyEditor(TypeInfo(string), nil, 'QRWebColor', TQRWebColorEditor);
end;
}
end.
