unit QRWebColorProperty;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Buttons, DesignEditors, DesignIntf,
  Vcl.ExtCtrls, QRColorBox;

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
    QRColorBox1: TQRColorBox;
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
protected
    FQRWebColor : string;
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
   // F.Panel1.Color := WebColorToVCLColor(F.QRWebColor);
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
  //Makes the small button show to the right of the property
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
function TQRWebColorDialog.GetQRWebColor: string;
begin
     result := coltrans(QRColorBox1.Color);
end;

procedure TQRWebColorDialog.setQRWebColor(const Value: string);
begin
    QRColorBox1.Color := WebColorToVCLColor( value);
end;

procedure TQRWebColorDialog.SpeedButton1Click(Sender: TObject);
begin
     self.ModalResult := mrOK;
end;

procedure TQRWebColorDialog.SpeedButton2Click(Sender: TObject);
begin
      self.ModalResult := mrCancel;
end;

procedure TQRWebColorDialog.SpeedButton3Click(Sender: TObject);
begin
end;

{ in qreport.pas
procedure Register;
begin
  RegisterPropertyEditor(TypeInfo(string), nil, 'QRWebColor', TQRWebColorEditor);
end;
}
end.
