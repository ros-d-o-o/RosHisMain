unit Main;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls;

type
  TForm1 = class(TForm)
    Button1: TButton;
    Button2: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    Caracas : Variant;
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation
uses
  ComObj;
{$R *.DFM}

procedure TForm1.Button1Click(Sender: TObject);
begin
  if Caracas.SwitchWakeUp(123,True) then
    ShowMessage('Ukaz OK !')
  else
    ShowMessage('Napaka !');
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  Caracas.Close;
  Caracas := Unassigned;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  Caracas := CreateOleObject('Caracas.CaracasAuto');
end;

end.
