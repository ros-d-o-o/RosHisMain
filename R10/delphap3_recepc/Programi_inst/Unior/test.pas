unit test;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls;

 type Tprikazi=procedure(ini:ShortString;strm,operater:Integer) ;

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

{$R *.dfm}

procedure TForm1.Button1Click(Sender: TObject);
var nit: Thandle;
p:Tprikazi;

begin


  nit := LoadLibrary(PCHAR(extractFilePath(Application.ExeName) + 'CRM_PRISTOPNICA.DLL'));
  if nit > 0 then begin

    @p := GetprocAddress(nit, 'prikazi');
  end;

  p('C:\ROS_CRM\PRISTOPNICA_DLL\CRM.ini',12345,9999);

  freelibrary(nit);
end;

end.
