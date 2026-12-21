unit FormSint_placila;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, Buttons, Grids, DBGrids, ComCtrls, Mask, ExtCtrls, MipsComp, 
  Vcl.Mask;

type
  TfrmSint_placila = class(TForm)
    pnlGlava: TPanel;
    Label2: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    EditObrat: TEdit;
    EditDatum: TMaskEdit;
    StatusBar1: TStatusBar;
    grdSint_placila: TDBGrid;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    pnlZneski: TPanel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    EdtSaldo_B: TMaskEdit;
    EdtT_Saldo_B: TMaskEdit;
    EdtRazlika_B: TMaskEdit;
    EdtSaldo_N: TMaskEdit;
    EdtT_Saldo_N: TMaskEdit;
    EdtRazlika_N: TMaskEdit;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure grdSint_placilaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
    Saldo_B,Saldo_N,
    T_Saldo_B,T_Saldo_N : Double;
    procedure PostaviSaldo;
    procedure ObnoviSaldo;
    procedure IzracunajSaldo(var S_B,S_N : double);
    function ListaPrazna : boolean;
    procedure ObdelajZapis;
    procedure PobrisiZapis;
  public
    { Public declarations }
    procedure ObdelajSint_placila;
  end;

var
  frmSint_placila: TfrmSint_placila;

implementation

uses
  DataRec_utils, DataSQL, OdjavaGlob, FormEditSint_placila, AppGlob;

{$R *.DFM}

procedure TfrmSint_placila.ObdelajSint_placila;
begin
  with dmRec_utils do begin
    EditObrat.Text := NazivObrata(TekociObrat);

    DatumOd := Date-1;

    EditDatum.Text := DateToStr(DatumOd);

    ActiveControl := EditDatum;


    PostaviPregled(Self);

    PostaviSaldo;


    ShowModal;

  end;
end;

procedure TfrmSint_placila.PostaviSaldo;
begin
  IzracunajSaldo(Saldo_B,Saldo_N);

  T_Saldo_B := Saldo_B;
  T_Saldo_N := Saldo_N;

  EdtSaldo_B.Text := FormatFloat('###,###,##0.00',Saldo_B);
  EdtT_Saldo_B.Text := FormatFloat('###,###,##0.00',T_Saldo_B);
  EdtRazlika_B.Text := FormatFloat('###,###,##0.00',Saldo_B-T_Saldo_B);
  EdtSaldo_N.Text := FormatFloat('###,###,##0.00',Saldo_N);
  EdtT_Saldo_N.Text := FormatFloat('###,###,##0.00',T_Saldo_N);
  EdtRazlika_N.Text := FormatFloat('###,###,##0.00',Saldo_N-T_Saldo_N);
end;

procedure TfrmSint_placila.ObnoviSaldo;
begin
  IzracunajSaldo(T_Saldo_B,T_Saldo_N);

  EdtT_Saldo_B.Text := FormatFloat('###,###,##0.00',T_Saldo_B);
  EdtRazlika_B.Text := FormatFloat('###,###,##0.00',Saldo_B-T_Saldo_B);
  EdtT_Saldo_N.Text := FormatFloat('###,###,##0.00',T_Saldo_N);
  EdtRazlika_N.Text := FormatFloat('###,###,##0.00',Saldo_N-T_Saldo_N);

  if (Saldo_B-T_Saldo_B <> 0) OR (Saldo_N-T_Saldo_N <> 0) then begin
    EditDatum.Enabled := false;
    btnCancel.Enabled := false;

    if (Saldo_B-T_Saldo_B <> 0) then
      EdtRazlika_B.Color := clRed
    else
      EdtRazlika_B.Color := clWindow;

    if (Saldo_N-T_Saldo_N <> 0) then
      EdtRazlika_N.Color := clRed
    else
      EdtRazlika_N.Color := clWindow;

  end
  else begin
    EditDatum.Enabled := true;
    btnCancel.Enabled := true;
    EdtRazlika_B.Color := clWindow;
    EdtRazlika_N.Color := clWindow;
  end;
end;

procedure TfrmSint_placila.IzracunajSaldo(var S_B,S_N : double);
begin
  S_B := 0;
  S_N := 0;

  with dmRec_utils do
    try
      dmSQL.Query('select SUM(ZNESEK) as B_Znes, SUM(NETO_ZNESEK) as N_Znes from SINT_PLACILA '+
                  ' where OBRAT_ID='+IntToStr(TekociObrat)+
                   ' AND DATUM='+FormatSQLDate(DatumOd), 'dbRecepc');
      if not dmSQL.Prazno then begin
        S_B := dmSQL.SQL.FieldByName('B_Znes').AsFloat;
        S_N := dmSQL.SQL.FieldByName('N_Znes').AsFloat;
      end;
    except
    end;
end;


procedure TfrmSint_placila.PostaviPregled(Sender: TObject);
begin
  with dmRec_utils do begin
    sqlSint_placila.Close;
    sqlSint_placila.paramByName('Obr').AsInteger:=TekociObrat;
    sqlSint_placila.paramByName('Dat').AsDateTime:=DatumOd;
    sqlSint_placila.Open;
  end;
end;

procedure TfrmSint_placila.EditDatumExit(Sender: TObject);
begin
  with dmRec_utils do begin
    DatumOd := Int(StrToDate(EditDatum.Text));
  end;

  PostaviPregled(Self);
  PostaviSaldo;
end;

procedure TfrmSint_placila.FormKeyPress(Sender: TObject; var Key: Char);
begin
 if ActiveControl = grdSint_placila then Exit;

  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

function TfrmSint_placila.ListaPrazna : boolean;
begin
  with dmRec_utils do
    Result := sqlSint_placila.BOF AND sqlSint_placila.EOF;
end;

procedure TfrmSint_placila.ObdelajZapis;
var
  Placilo_id : Integer;
begin
  with dmRec_utils do begin
    Placilo_id := sqlSint_placilaTIP_PLACILO_ID.AsInteger;

    frmEditSint_placila.EdtSaldo_B.Text := FormatFloat('###,###,##0.00',sqlSint_placilaZNESEK.AsFloat);
    frmEditSint_placila.EdtSaldo_N.Text := FormatFloat('###,###,##0.00',sqlSint_placilaNETO_ZNESEK.AsFloat);
    sqlSint_placilaZNESEK.AsFloat := sqlSint_placilaZNESEK.AsFloat + (Saldo_B-T_Saldo_B);
    sqlSint_placilaNETO_ZNESEK.AsFloat := sqlSint_placilaNETO_ZNESEK.AsFloat + (Saldo_N-T_Saldo_N);

    if frmEditSint_placila.ShowModal = mrOK then begin
      try
        sqlSint_placila.Post;
        PostaviPregled(Self);
        sqlSint_placila.Locate('TIP_PLACILO_ID',Placilo_id,[]);
        ObnoviSaldo;
      except
        sqlSint_placila.Cancel;
        SplosnaNapaka('Napaka pri zapisovanju podatkov!');
      end;
    end
    else
      sqlSint_placila.Cancel;
  end;
end;

procedure TfrmSint_placila.PobrisiZapis;
begin
  if SporociloPotrdi('Potrdi brisanje vrstice!') then begin
    dmRec_utils.sqlSint_placila.Delete;
    ObnoviSaldo;
  end;
end;

procedure TfrmSint_placila.grdSint_placilaKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_Escape : begin
                  Key := 0;
                  if (Saldo_B-T_Saldo_B = 0) AND (Saldo_N-T_Saldo_N = 0) then
                    Close;
                end;
    VK_Delete : begin
                  Key := 0;
                  if not ListaPrazna then
                    PobrisiZapis;
                end;
    VK_Insert : begin
                  Key := 0;
                  dmRec_utils.sqlSint_placila.Insert;
                  frmEditSint_placila.Operacija := 0;
                  ObdelajZapis;
                end;
    VK_RETURN : begin
                  Key := 0;
                  if not ListaPrazna then begin
                    dmRec_utils.sqlSint_placila.Edit;
                    frmEditSint_placila.Operacija := 1;
                    ObdelajZapis;
                  end
                  else begin
                    dmRec_utils.sqlSint_placila.Insert;
                    frmEditSint_placila.Operacija := 0;
                    ObdelajZapis;
                  end;
                end;
  end;
end;

procedure TfrmSint_placila.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if (Saldo_B-T_Saldo_B = 0) AND (Saldo_N-T_Saldo_N = 0) then
    CanClose := true
  else
    CanClose := false;
end;

end.
