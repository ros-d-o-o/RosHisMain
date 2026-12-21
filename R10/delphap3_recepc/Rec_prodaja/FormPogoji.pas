unit FormPogoji;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FormPogojiOsnova, StdCtrls, Mask, Buttons, ExtCtrls, ComCtrls;

type
  TfrmPogoji = class(TfrmPogojiOsnova)
    Label1: TLabel;
    cbObrat: TComboBox;
    procedure cbObratChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
    FObrat : Integer;
    FSeznamObratov : TStringList;
    procedure NapolniSeznamObratov;
    procedure SetObrat(Value:Integer);
  public
    { Public declarations }
    property Obrat : Integer read FObrat write SetObrat;
    property SeznamObratov : TStringList read FSeznamObratov;
  end;

var
  frmPogoji: TfrmPogoji;

implementation

uses DataSTRMOsnova;

{$R *.DFM}
procedure TfrmPogoji.NapolniSeznamObratov;
begin
  FSeznamObratov.Clear;
  with dmSTRMOsnova do
    begin
      tblSTRM.First;
      while not tblSTRM.EOF do
        begin
          FSeznamObratov.Add(tblSTRMNAZIV.AsString);
          tblSTRM.Next;
        end;
    end;
end;

procedure TfrmPogoji.SetObrat(Value:Integer);
begin
  if FObrat<>Value then
    begin
      FObrat := Value;
      cbObrat.ItemIndex := Value-1;
    end;
end;

procedure TfrmPogoji.cbObratChange(Sender: TObject);
begin
  inherited;
  FObrat := cbObrat.ItemIndex+1;
end;

procedure TfrmPogoji.FormCreate(Sender: TObject);
begin
  inherited;
  FSeznamObratov := TStringList.Create;
  NapolniSeznamObratov;
  with cbObrat do
    begin
      Items.Assign(FSeznamObratov);
      Obrat := 1;
    end;
end;

procedure TfrmPogoji.FormDestroy(Sender: TObject);
begin
  inherited;
  FSeznamObratov.Free;
end;

end.
