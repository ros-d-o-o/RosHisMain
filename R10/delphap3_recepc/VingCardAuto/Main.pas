unit Main;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs;

type
  TForm1 = class(TForm)
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

uses VingCard;

{$R *.DFM}

procedure TForm1.FormCreate(Sender: TObject);
begin
  Width := 1;
  Height := 1;
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  {VingCard.Done_RS;}
end;

end.
