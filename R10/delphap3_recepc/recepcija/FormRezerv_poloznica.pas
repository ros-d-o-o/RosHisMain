unit FormRezerv_poloznica;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Math,  Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator,
  cxDataControllerConditionalFormattingRulesManagerDialog, Data.DB, cxDBData,
  Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxContainer, cxTextEdit, cxMaskEdit, cxCurrencyEdit,
  cxSpinEdit, dxDateRanges, dxScrollbarAnnotations;

type
  TfrmRezerv_poloznica = class(TForm)
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    Panel2: TPanel;
    BtnOK: TBitBtn;
    BtnCancel: TBitBtn;
    Panel1: TPanel;
    Label3: TLabel;
    Label2: TLabel;
    cxGrid1DBTableView1REZERVACIJA_ID: TcxGridDBColumn;
    cxGrid1DBTableView1ZNESEK: TcxGridDBColumn;
    cxGrid1DBTableView1DATUM: TcxGridDBColumn;
    cxGrid1DBTableView1REZ_POLOZ_ID: TcxGridDBColumn;
    Panel3: TPanel;
    Label29: TLabel;
    Obrokov: TLabel;
    Label31: TLabel;
    Vrednost: TLabel;
    edZnesek: TcxCurrencyEdit;
    edObrokov: TcxSpinEdit;
    procedure FormShow(Sender: TObject);
    procedure cxGrid1DBTableView1DataControllerDataChanged(Sender: TObject);
    procedure cxGrid1Enter(Sender: TObject);
    procedure cxGrid1Exit(Sender: TObject);
    procedure edObrokovExit(Sender: TObject);
    procedure edZnesekExit(Sender: TObject);
  private
    { Private declarations }
    StObrok : integer;
    V_gridu : boolean;
    procedure PripraviPodatke;
    procedure IzracunajVrednost;
  public
    { Public declarations }
  end;

var
  frmRezerv_poloznica: TfrmRezerv_poloznica;

implementation

{$R *.dfm}

uses DataDolocila, DataSQL, Appglob, DataAIOsnovaSeqRCP;

procedure TfrmRezerv_poloznica.IzracunajVrednost;
begin
  dmSQL.Query('select count(1) I, sum(ZNESEK) VR from REZERV_POLOZNICA '+
              ' where REZERVACIJA_ID = '+IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger), 'dbRecepc');
  if not dmSQL.Prazno then begin
    Obrokov.Caption := dmSQL.SQL.FieldByName('I').AsString;
    Vrednost.Caption := FormatFloat('###,###,##0.00',dmSQL.SQL.FieldByName('VR').AsFloat);
  end;
end;


procedure TfrmRezerv_poloznica.cxGrid1DBTableView1DataControllerDataChanged(
  Sender: TObject);
begin
  if V_gridu then
    IzracunajVrednost;
end;

procedure TfrmRezerv_poloznica.cxGrid1Enter(Sender: TObject);
begin
  V_gridu := true;
end;

procedure TfrmRezerv_poloznica.cxGrid1Exit(Sender: TObject);
begin
  V_gridu := false;
  if dmDolocila.sqlR_obroki.State = dsEdit then
    dmDolocila.sqlR_obroki.Post;
  IzracunajVrednost;
end;

procedure TfrmRezerv_poloznica.edObrokovExit(Sender: TObject);
begin
  PripraviPodatke;
end;

procedure TfrmRezerv_poloznica.edZnesekExit(Sender: TObject);
begin
  PripraviPodatke;
end;

procedure TfrmRezerv_poloznica.FormShow(Sender: TObject);
begin
  V_gridu := false;
  StObrok := 1;
  edObrokov.Text := IntToStr(StObrok);
  Obrokov.Caption := '';
  Vrednost.Caption := '';
  ActiveControl := edObrokov;
end;

procedure TfrmRezerv_poloznica.PripraviPodatke;
var
  I, RezP_ID : Integer;
  Znesek : double;
  Znesek_str : string;
begin
  dmSQL.Exec('delete from REZERV_POLOZNICA '+
             ' where REZERVACIJA_ID = '+IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger), 'dbRecepc');

  StObrok := StrToInt(edObrokov.Text);
  Znesek := RoundTo(edZnesek.Value / StObrok, -2);
  str(Znesek: 13: 2, Znesek_str);

  for I:=1 to StObrok do begin
    RezP_ID := dmAIOsnovaSeqRCP.NovaSifra('REZ_POLOZ_ID');

    dmSQL.Exec('INSERT INTO REZERV_POLOZNICA '+
                         '( REZ_POLOZ_ID, REZERVACIJA_ID, ZNESEK, DATUM ) '+
               'values ('+IntToStr(RezP_ID)+','+
                          IntToStr(dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger)+','+
                          Znesek_str+','+
                          'null'+')', 'dbRecepc');
                          //FormatSQLDateTime(Date)+')', 'dbRecepc');

  end;

  dmDolocila.sqlR_obroki.Close;
  dmDolocila.sqlR_obroki.ParamByName('R_id').AsInteger := dmDolocila.tblDolocilaREZERVACIJA_ID.AsInteger;
  dmDolocila.sqlR_obroki.Open;
  IzracunajVrednost;
end;


end.
