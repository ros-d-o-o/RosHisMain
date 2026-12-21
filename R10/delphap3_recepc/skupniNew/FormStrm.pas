unit FormStrm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FormOsnova, Grids, DBGrids, StdCtrls, DBCtrls, Buttons, ExtCtrls,
  ComCtrls;

type
  TfrmStrm = class(TfrmOsnova)
    edObrat: TEdit;
    Label1: TLabel;
    procedure edObratExit(Sender: TObject);
    procedure edObratEnter(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmStrm: TfrmStrm;

implementation

uses DataStrm;

{$R *.DFM}

procedure TfrmStrm.edObratExit(Sender: TObject);
begin
  inherited;
  dmStrm.Obrat:=StrToInt(Trim(edObrat.text));
  dmStrm.Tabela.Refresh;
end;

procedure TfrmStrm.edObratEnter(Sender: TObject);
begin
  inherited;
  edObrat.Text:=IntToStr(dmStrm.Obrat);
end;

end.
