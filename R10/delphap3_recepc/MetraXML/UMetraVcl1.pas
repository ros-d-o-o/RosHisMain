unit UMetraVcl1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  TForm1 = class(TForm)
    Button1: TButton;
    Button2: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

uses uMetraClient, Globals;

procedure TForm1.Button1Click(Sender: TObject);
begin
TicketErase('1234567',METRAUSERDATA,METRAURL);
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
BrisiPisiKartico(METRAURL,METRAPOS,METRAUSER,METRAITEM,'1234567',METRAUSERDATA,date,date+1);
end;

end.
