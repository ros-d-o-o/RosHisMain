unit main;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, mrm,
  StdCtrls;

type
  TForm1 = class(TForm)
    btnClear: TButton;
    btnWrite: TButton;
    procedure btnClearClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnWriteClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  m: TfrmMRM;

implementation

{$R *.DFM}



procedure TForm1.FormCreate(Sender: TObject);
begin
  m:= TfrmMRM.Create(self);
  m.VDAPath:= 'D:\MRM\';
  m.Terminal:= 1;
  m.GUI:= True;
  m.LogLevel:= 1;

end;

procedure TForm1.btnWriteClick(Sender: TObject);
begin
 m.Soba:= '101';
 m.ImeGosta:= 'Janez Novak';
 m.StvKartic:= 1;
 m.Duplikat:= False;
 m.DatumPrihoda:= Now;
 m.DatumOdhoda:= Now + 14;

 m.Write;
  //ShowMessage (m.Write);
end;

procedure TForm1.btnClearClick(Sender: TObject);
begin
 m.Soba:= '101';
 m.ImeGosta:= 'Janez Novak';
 m.StvKartic:= 1;
 m.Duplikat:= False;
 m.DatumPrihoda:= Now;
 m.DatumOdhoda:= Now + 14;

 m.Clear;
 //ShowMessage (m.Clear);
end;

end.
