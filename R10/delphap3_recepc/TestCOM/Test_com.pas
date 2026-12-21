unit Test_com;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls;

Function KratDva(a:integer): integer; stdcall; external 'TestCOM.dll';

//type TKratDva=function(A:Integer):Integer;

type
  TForm1 = class(TForm)
    Button1: TButton;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.DFM}

procedure TForm1.Button1Click(Sender: TObject);
var //nit: Thandle;
//  KratDva: TKratDva;
  AA : Integer;
begin
  try
{    nit := LoadLibrary(PCHAR(extractFilePath(Application.ExeName) + 'TestCOM.dll'));
    if nit > 0 then begin
      @KratDva := GetprocAddress(nit, 'KratDva');
    end; }

    AA:=KratDva(StrToInt(Button1.Caption));




    Button1.Caption := IntToStr(AA);

{  except
    Button1.Caption := 'Napaka';}
  finally
//    freelibrary(nit);
  end;
end;




end.
