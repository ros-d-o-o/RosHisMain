unit FormPogojiOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Mask, ExtCtrls, ComCtrls;

type
  TfrmPogojiOsnova = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    edDatumOd: TMaskEdit;
    edDatumDo: TMaskEdit;
    Label2: TLabel;
    Label3: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure edDatumOdExit(Sender: TObject);
    procedure edDatumDoExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    FDatumOd : TDateTime;
    FDatumDo : TDateTime;

    procedure SetDatumOd(Value:TDateTime);
    procedure SetDatumDo(Value:TDateTime);
  public
    function Izbira:Boolean;
    { Public declarations }
    property DatumOd : TDateTime read FDatumOd write SetDatumOd;
    property DatumDo : TDateTime read FDatumDo write SetDatumDo;
  end;

var
  frmPogojiOsnova: TfrmPogojiOsnova;

implementation

uses  DialogOsnova;

{$R *.DFM}

function TfrmPogojiOsnova.Izbira:Boolean;
begin
  ActiveControl := edDatumOd;
  Result := ShowModal=mrOk;
end;

procedure TfrmPogojiOsnova.SetDatumOd(Value:TDateTime);
begin
  if FDatumOd<>Value then
    FDatumOd := Value;
  eddatumOd.Text := FormatDateTime('dd.mm.yyyy',Value);
end;

procedure TfrmPogojiOsnova.SetDatumDo(Value:TDateTime);
begin
  if FDatumDo<>Value then
    FDatumDo := Value;
  eddatumDo.Text := FormatDateTime('dd.mm.yyyy',Value);
end;

procedure TfrmPogojiOsnova.FormCreate(Sender: TObject);
begin
  OnKeyPress := dlgOsnova.FormKeyPress;
  DatumOd := Date;
  DatumDo := Date+14;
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

procedure TfrmPogojiOsnova.edDatumOdExit(Sender: TObject);
begin
  DatumOd := VDatum(edDatumOd.Text);
end;

procedure TfrmPogojiOsnova.edDatumDoExit(Sender: TObject);
begin
  DatumDo := VDatum(edDatumDo.Text);
end;

procedure TfrmPogojiOsnova.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

end.
