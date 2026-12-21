unit FormSint_statist;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, Buttons, Grids, DBGrids, ComCtrls, Mask, ExtCtrls, MipsComp, 
  Vcl.Mask;

type
  TfrmSint_statist = class(TForm)
    pnlGlava: TPanel;
    Label2: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    EditObrat: TEdit;
    EditDatum: TMaskEdit;
    StatusBar1: TStatusBar;
    grdSint_statist: TDBGrid;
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
    procedure grdSint_statistKeyDown(Sender: TObject; var Key: Word;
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
    procedure ObdelajSint_statist;
  end;

var
  frmSint_statist: TfrmSint_statist;

implementation

uses
  DataRec_utils, DataSQL, OdjavaGlob, FormEditSint_statist, AppGlob;

{$R *.DFM}

procedure TfrmSint_statist.ObdelajSint_statist;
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

procedure TfrmSint_statist.PostaviSaldo;
begin
  IzracunajSaldo(Saldo_B,Saldo_N);

  T_Saldo_B := Saldo_B;
  T_Saldo_N := Saldo_N;

  EdtSaldo_B.Text := FormatFloat('###,###,##0',Saldo_B);
  EdtT_Saldo_B.Text := FormatFloat('###,###,##0',T_Saldo_B);
  EdtRazlika_B.Text := FormatFloat('###,###,##0',Saldo_B-T_Saldo_B);
  EdtSaldo_N.Text := FormatFloat('###,###,##0',Saldo_N);
  EdtT_Saldo_N.Text := FormatFloat('###,###,##0',T_Saldo_N);
  EdtRazlika_N.Text := FormatFloat('###,###,##0',Saldo_N-T_Saldo_N);

  EdtRazlika_B.Color := clWindow;
  EdtRazlika_N.Color := clWindow;
end;

procedure TfrmSint_statist.ObnoviSaldo;
begin
  IzracunajSaldo(T_Saldo_B,T_Saldo_N);

  EdtT_Saldo_B.Text := FormatFloat('###,###,##0',T_Saldo_B);
  EdtRazlika_B.Text := FormatFloat('###,###,##0',Saldo_B-T_Saldo_B);
  EdtT_Saldo_N.Text := FormatFloat('###,###,##0',T_Saldo_N);
  EdtRazlika_N.Text := FormatFloat('###,###,##0',Saldo_N-T_Saldo_N);

  if (Saldo_B-T_Saldo_B <> 0) OR (Saldo_N-T_Saldo_N <> 0) then begin
    {EditDatum.Enabled := false;
    btnCancel.Enabled := false;}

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
    {EditDatum.Enabled := true;
    btnCancel.Enabled := true;}
    EdtRazlika_B.Color := clWindow;
    EdtRazlika_N.Color := clWindow;
  end;
end;

procedure TfrmSint_statist.IzracunajSaldo(var S_B,S_N : double);
begin
  S_B := 0;
  S_N := 0;

  with dmRec_utils do
    try
      dmSQL.Query('select SUM(STEV_PRIJAV) as Prij, SUM(STEV_NOCITEV) as Noci from SINT_GOSTI '+
                  ' where OBRAT_ID='+IntToStr(TekociObrat)+
                   ' AND DATUM='+FormatSQLDate(DatumOd), 'dbRecepc');
      if not dmSQL.Prazno then begin
        S_B := dmSQL.SQL.FieldByName('Prij').AsFloat;
        S_N := dmSQL.SQL.FieldByName('Noci').AsFloat;
      end;
    except
    end;
end;


procedure TfrmSint_statist.PostaviPregled(Sender: TObject);
begin
  with dmRec_utils do begin
    sqlSint_statist.Close;
    sqlSint_statist.paramByName('Obr').AsInteger:=TekociObrat;
    sqlSint_statist.paramByName('Dat').AsDateTime:=DatumOd;
    sqlSint_statist.Open;
  end;
end;

procedure TfrmSint_statist.EditDatumExit(Sender: TObject);
begin
  with dmRec_utils do begin
    DatumOd := Int(StrToDate(EditDatum.Text));
  end;

  PostaviPregled(Self);
  PostaviSaldo;
end;

procedure TfrmSint_statist.FormKeyPress(Sender: TObject; var Key: Char);
begin
 if ActiveControl = grdSint_statist then Exit;

  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

function TfrmSint_statist.ListaPrazna : boolean;
begin
  with dmRec_utils do
    Result := sqlSint_statist.BOF AND sqlSint_statist.EOF;
end;

procedure TfrmSint_statist.ObdelajZapis;
var
  Kat_id,D_id,TG_id,P_id,TP_id,B_id : Integer;
begin
  with dmRec_utils do begin
    Kat_id := sqlSint_statistKATEGORIJA_ID.AsInteger;
    D_id   := sqlSint_statistDRZAVA_ID.AsInteger;
    TG_id  := sqlSint_statistTIP_GOST_ID.AsInteger;
    P_id   := sqlSint_statistPROGRAM_ID.AsInteger;
    TP_id  := sqlSint_statistTIP_PROSTOR_ID.AsInteger;
    B_id   := sqlSint_statistBIVANJE_ID.AsInteger;

    frmEditSint_statist.EdtSaldo_B.Text := FormatFloat('###,###,##0',sqlSint_statistSTEV_PRIJAV.AsFloat);
    frmEditSint_statist.EdtSaldo_N.Text := FormatFloat('###,###,##0',sqlSint_statistSTEV_NOCITEV.AsFloat);
    sqlSint_statistSTEV_PRIJAV.AsFloat := sqlSint_statistSTEV_PRIJAV.AsFloat + (Saldo_B-T_Saldo_B);
    sqlSint_statistSTEV_NOCITEV.AsFloat := sqlSint_statistSTEV_NOCITEV.AsFloat + (Saldo_N-T_Saldo_N);

    if frmEditSint_statist.ShowModal = mrOK then begin
      try
        sqlSint_statist.Post;
        PostaviPregled(Self);
        sqlSint_statist.Locate('OBRAT_ID;KATEGORIJA_ID;DATUM;DRZAVA_ID;TIP_GOST_ID;PROGRAM_ID;TIP_PROSTOR_ID;BIVANJE_ID',
                               VarArrayOf([TekociObrat,Kat_id,DatumOd,D_id,TG_id,P_id,TP_id,B_id]),[]);
        ObnoviSaldo;
      except
        sqlSint_statist.Cancel;
        SplosnaNapaka('Napaka pri zapisovanju podatkov!');
      end;
    end
    else
      sqlSint_statist.Cancel;
  end;
end;

procedure TfrmSint_statist.PobrisiZapis;
begin
  if SporociloPotrdi('Potrdi brisanje vrstice!') then begin
    dmRec_utils.sqlSint_statist.Delete;
    ObnoviSaldo;
  end;
end;

procedure TfrmSint_statist.grdSint_statistKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_Escape : begin
                  Key := 0;
                  {if (Saldo_B-T_Saldo_B = 0) AND (Saldo_N-T_Saldo_N = 0) then}
                    Close;
                end;
    VK_Delete : begin
                  Key := 0;
                  if not ListaPrazna then
                    PobrisiZapis;
                end;
    VK_Insert : begin
                  {Key := 0;
                  dmRec_utils.sqlSint_statist.Insert;
                  frmEditSint_statist.Operacija := 0;
                  ObdelajZapis;}
                end;
    VK_RETURN : begin
                  Key := 0;
                  if not ListaPrazna then begin
                    dmRec_utils.sqlSint_statist.Edit;
                    frmEditSint_statist.Operacija := 1;
                    ObdelajZapis;
                  end;
                  {else begin
                    dmRec_utils.sqlSint_statist.Insert;
                    frmEditSint_statist.Operacija := 0;
                    ObdelajZapis;
                  end;}
                end;
  end;
end;

procedure TfrmSint_statist.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  {if (Saldo_B-T_Saldo_B = 0) AND (Saldo_N-T_Saldo_N = 0) then
    CanClose := true
  else
    CanClose := false;}
end;

end.
