unit FormRec_utils;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, ExtCtrls;

type
  TfrmRec_utils = class(TForm)
    pnlGlava: TPanel;
    cbObrat: TComboBox;
    StatusBar1: TStatusBar;
    sbIztr: TScrollBox;
    btnSint_iztr: TButton;
    btnPregl_iztr: TButton;
    sbStat: TScrollBox;
    btnSint_stat: TButton;
    procedure FormCreate(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure btnSint_iztrClick(Sender: TObject);
    procedure btnPregl_iztrClick(Sender: TObject);
    procedure btnSint_statClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRec_utils: TfrmRec_utils;

implementation

uses DataRec_utils, FormSint_placila, FormIzbiraOdDoDatuma,
  FormQR_FinPromet, FormSint_statist, Global_params;

{$R *.DFM}

procedure TfrmRec_utils.FormCreate(Sender: TObject);
begin
  InicializirajGlobalneParametre;

  with cbObrat,dmRec_utils do
    begin
      Items.Assign(SeznamObratov);
      cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
    end;

  if Recepcija_prm = 'DOBRNA' then begin
    sbIztr.Visible := false;
    sbStat.Visible := true;
    sbStat.Align := alClient;
  end
  else begin
    sbStat.Visible := false;
    sbIztr.Visible := true;
    sbIztr.Align := alClient;
  end;
end;

procedure TfrmRec_utils.cbObratChange(Sender: TObject);
begin
  with dmRec_utils do
    TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
end;

procedure TfrmRec_utils.btnSint_iztrClick(Sender: TObject);
begin
  frmSint_placila.ObdelajSint_placila;
end;

procedure TfrmRec_utils.btnPregl_iztrClick(Sender: TObject);
begin
  if IzbranDatumOdDoOK(2) then
    TiskajFinancniPromet;
  Screen.Cursor := crArrow;
end;

procedure TfrmRec_utils.btnSint_statClick(Sender: TObject);
begin
  frmSint_statist.ObdelajSint_statist;
end;

end.
