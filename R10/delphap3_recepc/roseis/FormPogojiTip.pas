unit FormPogojiTip;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FormPogoji, StdCtrls, Mask, Buttons, ExtCtrls, ComCtrls, Db, DBCtrls;

type
  TfrmPogojiTip = class(TfrmPogoji)
    cbTipProstora: TDBLookupComboBox;
    Label4: TLabel;
    dsTipiProstorov: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    FTipProstora : Integer;
    procedure SetTipProstora(Value:Integer);
  public
    { Public declarations }
    property TipProstora : Integer read FTipProstora write SetTipProstora;
  end;

var
  frmPogojiTip: TfrmPogojiTip;

implementation

uses DataTipiProstorovOsnova;

{$R *.DFM}

procedure TfrmPogojiTip.SetTipProstora(Value:Integer);
begin
  if FTipProstora<>Value then
    begin
      FTipProstora := Value;
      cbTipProstora.KeyValue := Value;
    end;
end;

procedure TfrmPogojiTip.FormCreate(Sender: TObject);
begin
  inherited;
  dsTipiProstorov.Enabled := False;
  TipProstora := 1;
end;

procedure TfrmPogojiTip.FormShow(Sender: TObject);
begin
  inherited;
  dsTipiProstorov.Enabled := True;
  cbTipProstora.KeyValue := FTipProstora;
end;

procedure TfrmPogojiTip.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  FTipProstora := cbTipProstora.KeyValue;
  dsTipiProstorov.Enabled := False;
end;

end.
