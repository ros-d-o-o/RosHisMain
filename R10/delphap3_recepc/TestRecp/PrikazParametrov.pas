unit PrikazParametrov;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls;

type
  TForm2 = class(TForm)
    Memo1: TMemo;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form2: TForm2;

implementation

uses
  BazeRos,DataPartnerjiOsnova;
{$R *.DFM}

procedure TForm2.FormShow(Sender: TObject);
begin
  Memo1.Lines.Assign(dmBazeRos.dbSkupni.Params);
  if dmPartnerjiOsnova.tblPartnerji.DataBase=dmBazeRos.dbSkupni then
    Memo1.Lines.Add('DB ENAK')
  else
    Memo1.Lines.Add('DB NI ENAK');
end;

end.
