unit SGLineStyleProperty;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Designintf, designeditors,
  Vcl.Buttons, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.ComCtrls;

type
  // this is already in the run-time dcp ?? Try removing it before a future build
  TSGLineStyle = type string;

  TSGLinestyleDlg = class(TForm)
    ColorDialog1: TColorDialog;
    Edit1: TEdit;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    Label2: TLabel;
    UpDown1: TUpDown;
    Edit2: TEdit;
    Label3: TLabel;
    Shape1: TShape;
    ComboBox1: TComboBox;
    Image1: TImage;
    procedure FormCreate(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure UpDown1Click(Sender: TObject; Button: TUDBtnType);
    procedure ComboBox1Click(Sender: TObject);
    procedure Edit2Change(Sender: TObject);
    procedure ComboBox1Change(Sender: TObject);
  private
    { Private declarations }
    fcolorstr, widthstr, stylestr, valuestr, invalue : string;
    usingUpDown : boolean;
  public
    aLineStyle : TSGLineStyle;
    cancel : boolean;
    procedure setControls;
    procedure DrawLines;
    //property colorstr : string read fcolorstr write fcolorstr;
  end;

  TSGLineStyleEditor = class(TStringProperty)
  public
    procedure Edit;override;
    function GetAttributes: TPropertyAttributes; override;
    function GetValue: String; override;
    procedure SetValue(const Value: String); override;
  end;
var
  SGLinestyleDlg: TSGLinestyleDlg;

implementation

{$R *.dfm}

const
 septs : array[0..0] of char = (',');

function translateStylestr( str : string) : TPenstyle;
begin
      if str='psSolid' then
         result := TPenstyle.psSolid
      else if str='psClear' then
         result := TPenstyle.psClear
      else if str='psDot' then
         result := TPenstyle.psDot
      else if str='psDash' then
         result := TPenstyle.psDash
      else
         result := TPenstyle.psSolid;
end;

procedure TSGLinestyleDlg.DrawLines;
var
  pw : integer;
begin
     image1.Canvas.Pen.Style := psSolid;
     image1.Canvas.Pen.Color := clWhite;
     image1.Canvas.Brush.Style := bsSolid;
     image1.Canvas.Rectangle(0,0, image1.Width, image1.height);
     image1.Canvas.Brush.Style := bsClear;
     image1.Canvas.Pen.Style := translateStylestr( stylestr);
     pw := strtoint(widthstr);
     image1.Canvas.Pen.Width := pw;
     image1.Canvas.Pen.Color := strtoint(fcolorstr);
     image1.Canvas.Rectangle(pw, pw, image1.Width-pw, image1.Height-pw);
     image1.Canvas.MoveTo( 30,30);
     image1.Canvas.LineTo( 30,100);
     image1.Canvas.MoveTo( 30,30);
     image1.Canvas.LineTo( 120,30);
end;


procedure TSGLinestyleDlg.Edit2Change(Sender: TObject);
begin
     if usingUpDown then exit;

     widthstr := edit2.Text;
     drawLines;
end;
{$ifdef VER230}
procedure SplitString( source, token : string; dest : TStrings );
var
   k : integer;
   tc : char;
   tstr : string;
begin
   dest.Clear;
   tc := token[1];
   k := 1;
   tstr := '';
   while k <= length(source) do
   begin
        if (source[k] = tc) then
        begin
            tstr := trim(tstr);
            if tstr <> '' then
                dest.Add( tstr);
            tstr := '';
        end
        else
           tstr := tstr + source[k];
        inc(k);
   end;
   if trim(tstr) <> '' then
       dest.add( trim(tstr) );
end;
{$endif}
procedure TSGLinestyleDlg.setControls;
var
{$ifndef VER230}
    bits : TArray<String>;
{$else}
    bits : TStringlist;
{$endif}
begin
     // [color, width, style]
{$ifndef VER230}
     if invalue.Length < 2 then exit;
     invalue := copy(invalue, 2, invalue.Length-2);
     bits := invalue.Split(septs);
{$else}
     bits := TStringlist.Create;
     if length(invalue) < 2 then exit;
     invalue := copy(invalue, 2, length(invalue)-2);
     splitstring(invalue, ',', bits);
{$endif}
     fcolorstr := bits[0];
     widthstr := bits[1];
     stylestr := bits[2];
     edit1.Text := '[' + fcolorstr +',' + widthstr + ',' + stylestr + ']';
     shape1.Brush.Color := strtoint( fcolorstr);
     //edit2.Text := widthstr;
     updown1.position := strtoint(trim(widthstr));
     combobox1.Text := stylestr;
     drawLines;
{$ifdef VER230}
     bits.Free;
{$endif}
end;


procedure TSGLineStyleEditor.Edit;
var
  F: TSGLinestyleDlg;
begin
  //Initialize the property editor window
  F:= TSGLinestyleDlg.Create(Application);
  F.invalue := GetValue;
  F.setControls;
  try
    F.ShowModal;
    if not F.cancel then
    begin
      SetValue(F.valuestr);
    end;
  finally
    F.Free;
  end;
end;

function TSGLineStyleEditor.GetValue: String;
begin
  Result:= GetStrValue;
end;


procedure TSGLineStyleEditor.SetValue(const Value: String);
begin
  SetStrValue(value);
end;


function TSGLineStyleEditor.GetAttributes: TPropertyAttributes;
begin
  //Makes the small button show to the right of the property paValueList
  Result := inherited GetAttributes + [paDialog];
  //Result := inherited GetAttributes + [paSubProperties];
end;

procedure TSGLinestyleDlg.ComboBox1Change(Sender: TObject);
begin
     stylestr := combobox1.text;
     drawLines;
end;

procedure TSGLinestyleDlg.ComboBox1Click(Sender: TObject);
begin
     stylestr := combobox1.Text;
end;

procedure TSGLinestyleDlg.FormCreate(Sender: TObject);
begin
       //alinestyle := TSGLinestyle.Create(self);
       //alinestyle.Name := 'Irrelevant';
       alinestyle := 'unknown';
       fcolorstr := '0';
       widthstr := '1';
       stylestr := 'psClear';
end;

procedure TSGLinestyleDlg.SpeedButton1Click(Sender: TObject);
begin
      if self.ColorDialog1.execute then
      begin
         fcolorstr := inttostr( ColorDialog1.Color);
         //fcolorstr := '$' + inttohex( ColorDialog1.Color, 6);
         edit1.Text := fcolorstr;
         shape1.Brush.Color := ColorDialog1.Color;
         drawlines;
      end;
end;

procedure TSGLinestyleDlg.SpeedButton2Click(Sender: TObject);
begin // close
      self.cancel := false;
      valuestr := '[' + fcolorstr +',' + widthstr + ',' + stylestr + ']';
      close;
end;

procedure TSGLinestyleDlg.SpeedButton3Click(Sender: TObject);
begin
      self.cancel := true;
      close;
end;

procedure TSGLinestyleDlg.UpDown1Click(Sender: TObject; Button: TUDBtnType);
begin
     usingUpDown := true;
     widthstr := edit2.text;
     valuestr := '[' + fcolorstr +',' + widthstr + ',' + stylestr + ']';
     edit1.text := valuestr;
     drawLines;
     usingUpDown := false;
end;

end.
