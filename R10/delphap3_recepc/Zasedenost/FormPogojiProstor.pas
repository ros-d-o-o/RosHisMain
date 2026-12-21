unit FormPogojiProstor;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, wwdbdatetimepicker;

type
  TfrmPogojiProstor = class(TForm)
    Label2: TLabel;
    edDatumOd: TwwDBDateTimePicker;
    edDatumDo: TwwDBDateTimePicker;
    Label1: TLabel;
    dtZac: TwwDBDateTimePicker;
    Label4: TLabel;
    dtKon: TwwDBDateTimePicker;
    Label3: TLabel;
    cbProstor: TCheckBox;
    cbEvent: TCheckBox;
    cbUra: TCheckBox;
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure cbProstorClick(Sender: TObject);
    procedure cbEventClick(Sender: TObject);
    procedure edDatumOdExit(Sender: TObject);
    procedure edDatumDoExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    DatumOd : TDateTime;
    DatumDo : TDateTime;
    function Izbira:Boolean;
  end;

var
  frmPogojiProstor: TfrmPogojiProstor;

implementation

{$R *.DFM}

procedure TfrmPogojiProstor.cbProstorClick(Sender: TObject);
begin
  if cbEvent.Checked then
     cbEvent.Checked:=False;
end;

procedure TfrmPogojiProstor.cbEventClick(Sender: TObject);
begin
  if cbProstor.Checked then
     cbProstor.Checked:=False;
end;

procedure TfrmPogojiProstor.edDatumOdExit(Sender: TObject);
begin
  datumOd := edDatumOd.Date;
end;

procedure TfrmPogojiProstor.edDatumDoExit(Sender: TObject);
begin
  datumDo := edDatumDo.Date;
end;

function TfrmPogojiProstor.Izbira:Boolean;
begin
  Result := ShowModal=mrOk;
end;

procedure TfrmPogojiProstor.FormCreate(Sender: TObject);
begin
  DatumOd := Date-30;
  DatumDo := Date-1;
  edDatumOd.Date:=Date-30;
  edDatumDo.Date:=Date-1;
end;

end.
