unit FormPogojiZaPregled;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Mask, ExtCtrls, ComCtrls;

type
  TfrmPogojiZaPregled = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    cbObrat: TComboBox;
    edDatumOd: TMaskEdit;
    edDatumDo: TMaskEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure cbObratChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure edDatumOdExit(Sender: TObject);
    procedure edDatumDoExit(Sender: TObject);
  private
    { Private declarations }
    FTekociObrat : Integer;
    FSeznamObratov : TStringList;
    FDatumOd : TDateTime;
    FDatumDo : TDateTime;

    procedure NapolniSeznamObratov;
    procedure SetDatumOd(Value:TDateTime);
    procedure SetDatumDo(Value:TDateTime);
    procedure SetTekociObrat(Value:Integer);
  public
    function Izbira:Boolean;
    { Public declarations }
    property DatumOd : TDateTime read FDatumOd write SetDatumOd;
    property DatumDo : TDateTime read FDatumDo write SetDatumDo;
    property TekociObrat : Integer read FTekociObrat write SetTekociObrat;
    property SeznamObratov : TStringList read FSeznamObratov;
  end;

var
  frmPogojiZaPregled: TfrmPogojiZaPregled;

implementation

uses DataSTRMOsnova, DialogOsnova;

{$R *.DFM}

function TfrmPogojiZaPregled.Izbira:Boolean;
begin
  Result := ShowModal=mrOk;
end;

procedure TfrmPogojiZaPregled.NapolniSeznamObratov;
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

procedure TfrmPogojiZaPregled.cbObratChange(Sender: TObject);
begin
  FTekociObrat := cbObrat.ItemIndex+1;
end;

procedure TfrmPogojiZaPregled.SetDatumOd(Value:TDateTime);
begin
  if FDatumOd<>Value then
    FDatumOd := Value;
  eddatumOd.Text := FormatDateTime('dd.mm.yyyy',Value);
end;

procedure TfrmPogojiZaPregled.SetDatumDo(Value:TDateTime);
begin
  if FDatumDo<>Value then
    FDatumDo := Value;
  eddatumDo.Text := FormatDateTime('dd.mm.yyyy',Value);
end;

procedure TfrmPogojiZaPregled.SetTekociObrat(Value:Integer);
begin
  if FTekociObrat<>Value then
    begin
      FTekociObrat := Value;
      cbObrat.ItemIndex := Value-1;
    end;
end;

procedure TfrmPogojiZaPregled.FormCreate(Sender: TObject);
begin
  OnKeyPress := dlgOsnova.FormKeyPress;
  FSeznamObratov := TStringList.Create;
  NapolniSeznamObratov;
  with cbObrat do
    begin
      Items.Assign(FSeznamObratov);
      TekociObrat := 1;
    end;
  DatumOd := Date;
  DatumDo := Date+14;
end;

procedure TfrmPogojiZaPregled.FormDestroy(Sender: TObject);
begin
  FSeznamObratov.Free;
end;

function VDatum(const Niz:string):TDateTime;
begin
  if Trim(Niz)='' then
    Result := 0
  else
  try
    Result := StrToDate(Niz);
  except
    Result := 0;
  end;
end;

procedure TfrmPogojiZaPregled.edDatumOdExit(Sender: TObject);
begin
  DatumOd := VDatum(edDatumOd.Text);
end;

procedure TfrmPogojiZaPregled.edDatumDoExit(Sender: TObject);
begin
  DatumDo := VDatum(edDatumDo.Text);
end;

end.
