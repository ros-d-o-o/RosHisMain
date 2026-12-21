unit FormTecajnica;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  FormPraznaDB, Grids, Wwdbigrd, Wwdbgrid, StdCtrls, Buttons, DBCtrls, ExtCtrls, 
  ComCtrls, Mask;

type
  TfrmTecajnica = class(TfrmPraznaDB)
    btnTecEdit: TSpeedButton;
    btnKopi: TSpeedButton;
    btnTecInsert: TSpeedButton;
    btnPrint: TSpeedButton;
    btnCheck: TBitBtn;
    procedure edIsciExit(Sender: TObject);
    procedure grdDblClick(Sender: TObject);
    procedure btnTecEditClick(Sender: TObject);
    procedure btnTecInsertClick(Sender: TObject);
    procedure btnNewClick(Sender: TObject);
    procedure btnEditClick(Sender: TObject);
    procedure btnKopiClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnDeleteClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure edIsciEnter(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure btnCheckClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTecajnica: TfrmTecajnica;

implementation

uses
  DataTecajiSQL, DialogTecajiSql, DialogTecajnicaSql, DataSQL, DataKronologija, 
  ReportTecajnica, Globals;

{$R *.DFM}

procedure TfrmTecajnica.edIsciExit(Sender: TObject);
begin
  inherited;
  dmTecajiSql.IsciTecajnico(Tsort,edIsci.Text);
end;

procedure TfrmTecajnica.grdDblClick(Sender: TObject);
begin
  inherited;
  btnEdit.click;
end;

procedure TfrmTecajnica.btnTecEditClick(Sender: TObject);
begin
  inherited;
  dmKronologija.VpisiKronologijo(TekociObrat, TekocaOseba, now,'EDIT TEÈAJNICA - TEÈAJI ');
  dmTecajiSql.Data(dmTecajiSql.sqlTecajiIsci,6);
  While dmTecajiSql.IsciTecaj.execute do Begin
     dmTecajiSql.Data(dmTecajiSql.sqlTecaji,6);
     if dmTecajiSql.sqlTecaji.Locate('VALUTA_ID',dmTecajiSql.sqlTecajiIsci.FieldByName('VALUTA_ID').AsInteger,[]) then Begin
        dmTecajiSql.Data(dmTecajiSql.sqlTecaji,2);
        dlgTecajiSql.ShowModal;
        dmTecajiSql.Data(dmTecajiSql.sqlTecajiIsci,6);
     end;
  end;
  dmTecajiSql.Data(dmTecajiSql.sqlTecaji,7);
end;

procedure TfrmTecajnica.btnTecInsertClick(Sender: TObject);
begin
  inherited;
  dmKronologija.VpisiKronologijo(TekociObrat, TekocaOseba, now,'VNOS TEÈAJNICA - TEÈAJI ');
  dmTecajiSql.Data(dmTecajiSql.sqlTecaji,6);
  dmTecajiSql.Data(dmTecajiSql.sqlTecaji,1);
  dlgTecajiSql.ShowModal;
  dmTecajiSql.Data(dmTecajiSql.sqlTecaji,7);
end;

procedure TfrmTecajnica.btnNewClick(Sender: TObject);
var niz : string;
begin
  inherited;
  dmKronologija.VpisiKronologijo(TekociObrat, TekocaOseba, now,'NOVA TEÈAJNICA ');
  dmTecajiSql.sqlTecajnica.UpdateOptions.RequestLive:=True;
  dmTecajiSql.IsciTecajnico(100,'9999999');
  dmTecajiSql.sqlTecajnica.UpdateOptions.RequestLive:=True;
  dmTecajiSql.Data(dmTecajiSql.sqlTecajnica,1);
  dlgTecajnicaSql.ShowModal;
  niz:=dmTecajiSql.sqlTecajnicaTecajnica_id.AsString;
  dmTecajiSql.sqlTecajnica.UpdateOptions.RequestLive:=False;
  dmTecajiSql.IsciTecajnico(100,niz);
end;

procedure TfrmTecajnica.btnEditClick(Sender: TObject);
var niz : string;
begin
  inherited;
  dmKronologija.VpisiKronologijo(TekociObrat, TekocaOseba, now,'EDIT TEÈAJNICA ');
  niz:=IntToStr(dmTecajiSql.sqlTecajnicaTecajnica_id.AsInteger);
  dmTecajiSql.sqlTecajnica.UpdateOptions.RequestLive:=True;
  dmTecajiSql.IsciTecajnico(100,niz);
  dmTecajiSql.sqlTecajnica.UpdateOptions.RequestLive:=True;
  dmTecajiSql.Data(dmTecajiSql.sqlTecajnica,2);
  dlgTecajnicaSql.ShowModal;
  dmTecajiSql.sqlTecajnica.UpdateOptions.RequestLive:=False;
  dmTecajiSql.IsciTecajnico(100,niz);
end;

procedure TfrmTecajnica.btnKopiClick(Sender: TObject);
begin
  inherited;
  dmKronologija.VpisiKronologijo(TekociObrat, TekocaOseba, now,'KOPIRANJE TEÈAJNICA ');
  dmTecajiSQL.KopiTecajnico(dmTecajiSQL.sqlTecajnicaTecajnica_id.asinteger);
end;

procedure TfrmTecajnica.FormShow(Sender: TObject);
begin
  inherited;
  dmTecajiSql.IsciTecajnico(0,edIsci.Text);
  edIsci.Text:=dmTecajiSql.sqlTecajnicaTECAJNICA_ID.AsString;
  if edIsci.Text <> '' then
     TekocaTecajnica:=StrToInt(edIsci.Text);
end;

procedure TfrmTecajnica.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key = VK_F9 then Begin
     key:=0;
     btnPrint.click;
  end;
  if key = VK_INSERT then Begin
     key:=0;
     btnNew.click;
  end;
  if key = VK_RETURN then Begin
     key:=0;
     btnEdit.click;
  end;
  if key = VK_F2 then Begin
     key:=0;
     edIsci.Text:='';
  end;
  if key = VK_F4 then Begin
     key:=0;
     edIsci.Text:=IntToStr(TekocaTecajnica);
  end;
end;

procedure TfrmTecajnica.btnDeleteClick(Sender: TObject);
begin
  inherited;
  IF MessageDlg('Izbrisali boste teèajnico in teèaje ! Potrdite',mtConfirmation, [mbOK, mbNo], 0) = mrOK  then
  Begin
     dmTecajiSql.BrisiTecajnico(dmTecajiSql.sqlTecajnicaTECAJNICA_ID.AsInteger);
     dmKronologija.VpisiKronologijo(TekociObrat, TekocaOseba, now,'BRISANJE TEÈAJNICE ');
     dmTecajiSql.IsciTecajnico(Tsort,edIsci.Text);
  end;
end;

procedure TfrmTecajnica.btnPrintClick(Sender: TObject);
begin
  inherited;
  dmKronologija.VpisiKronologijo(TekociObrat, TekocaOseba, now,'IZPIS TEÈAJNICE ');
  try
    TekocaTecajnica:=dmTecajiSql.sqlTecajnicaTECAJNICA_ID.AsInteger;
    QRtecajnica:=TQRtecajnica.create(self);
    QRtecajnica.sqlTecajnica.Close;
    QRtecajnica.sqlTecajnica.Open;
    QRtecajnica.Preview;
  except
    ShowMessage('Napaka pri izpisu');
  end;
    QRtecajnica.Free;
    QRtecajnica:=nil;
end;

procedure TfrmTecajnica.edIsciEnter(Sender: TObject);
begin
  inherited;
  if Tsort = 2 then // Datum
     edIsci.Text:=FormatDateTime('dd.mm.yyyy',date);

end;

procedure TfrmTecajnica.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  inherited;
  TekocaTecajnica:=dmTecajiSql.IsciTecajnico(0,'');
  dmTecajiSQL.Data(dmTecajiSQL.sqlTecajnica,7);
  dmTecajiSQL.Data(dmTecajiSQL.sqlTecaji,7);
end;

procedure TfrmTecajnica.FormCreate(Sender: TObject);
begin
  inherited;
  if grd.datasource = nil then grd.datasource:=dmTecajiSQL.dsTecajnica;
  if grd.PopupMenu = nil then grd.PopupMenu:=dmTecajiSQL.popTecajnica;
end;

procedure TfrmTecajnica.btnCheckClick(Sender: TObject);
begin
  inherited;
  dmTecajiSQL.CheckTecajnica(dmTecajiSQL.sqlTecajnicaTecajnica_id.asinteger);
end;

end.
