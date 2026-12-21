unit FormAutoKDE;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs;

type
  TfrmAutoKDE = class(TForm)
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAutoKDE: TfrmAutoKDE;

implementation

uses AutoKDEKartica;

{$R *.DFM}

procedure TfrmAutoKDE.FormCreate(Sender: TObject);
begin
  Width := 1;
  Height := 1;
  PreveriCreate;
end;

end.
