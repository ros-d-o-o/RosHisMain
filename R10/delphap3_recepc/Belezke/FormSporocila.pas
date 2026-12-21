unit FormSporocila;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids, DBGrids, DB, ComCtrls, ExtCtrls, Mask;

type
  TfrmSporocila = class(TForm)
    StatusBar1: TStatusBar;
    grdSporocila: TDBGrid;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    Panel2: TPanel;
    btnNovi: TSpeedButton;
    btnSprememba: TSpeedButton;
    btnBrisanje: TSpeedButton;
    btnIzdaja: TSpeedButton;
    Panel4: TPanel;
    Label14: TLabel;
    edtSearch: TEdit;
    pnlGlava: TPanel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label3: TLabel;
    rgStatus: TRadioGroup;
    EditObrat: TEdit;
    EditDatumOd: TMaskEdit;
    EditDatumDo: TMaskEdit;
    CheckBox1: TCheckBox;
    Panel1: TPanel;
    procedure PostaviPregled(Sender: TObject);
    procedure grdSporocilaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIzdajaClick(Sender: TObject);
    procedure grdSporocilaKeyPress(Sender: TObject; var Key: Char);
    procedure btnTiskajClick(Sender: TObject);
    procedure btnNoviClick(Sender: TObject);
    procedure btnSpremembaClick(Sender: TObject);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure grdSporocilaTitleClick(Column: TColumn);
    procedure CheckBox1Click(Sender: TObject);
    procedure EditDatumOdExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    Sort : integer;
    procedure ObdelajZapis;
    procedure PobrisiZapis;
    function ListaPrazna : boolean;
  public
    { Public declarations }
    procedure ObdelajSporocila;
  end;

var
  frmSporocila: TfrmSporocila;

implementation

uses DataBelezke, FormDodajSporocila, OdjavaGlob, FormQR_Sporocila, AppGlob,
  Global_params, FormStylesRcp;

{$R *.DFM}

procedure TfrmSporocila.ObdelajSporocila;
begin
  with dmBelezke do begin
    EditObrat.Text := NazivObrata(TekociObrat);

    CheckBox1.Checked := false;

    EditDatumOd.Enabled := CheckBox1.Checked;
    EditDatumDo.Enabled := CheckBox1.Checked;

    DatumOd := Date;
    DatumDo := Date;

    EditDatumOd.Text := DateToStr(DatumOd);
    EditDatumDo.Text := DateToStr(DatumDo);

    edtSearch.Text := '';

    Sort := 2;
    grdSporocila.Columns.Items[0].Title.Color := clHighlightText;

    PostaviPregled(Self);
    sqlSporocila.Last;

  if not btnCancel.Enabled then
     Show
   else
     ShowModal;

  end;
end;

procedure TfrmSporocila.PostaviPregled(Sender: TObject);
begin
  with dmBelezke do begin
    sqlSporocila.Close;
    sqlSporocila.paramByName('Obr').AsInteger:=TekociObrat;

    if CheckBox1.Checked then begin
      sqlSporocila.SQL.Text := 'select * from SPOROCILA '+
                                ' where OBRAT_ID=:Obr '+
                                  ' and DATUM_URA>=:OdDat '+
                                  ' and DATUM_URA<=:DoDat ';

      case rgStatus.ItemIndex of
        1 : sqlSporocila.SQL.Text := sqlSporocila.SQL.Text + ' and STATUS is null ';
        2 : sqlSporocila.SQL.Text := sqlSporocila.SQL.Text + ' and STATUS is not null ';
      end;

      if Sort = 1 then
        sqlSporocila.SQL.Text := sqlSporocila.SQL.Text + ' order by OBRAT_ID,PROSTOR_ID,IMEGOSTA '
      else if Sort = 2 then
        sqlSporocila.SQL.Text := sqlSporocila.SQL.Text + ' order by OBRAT_ID,DATUM_URA,PROSTOR_ID,IMEGOSTA '
      else if Sort = 3 then
        sqlSporocila.SQL.Text := sqlSporocila.SQL.Text + ' order by OBRAT_ID,STATUS,PROSTOR_ID,IMEGOSTA '
      else if Sort = 4 then
        sqlSporocila.SQL.Text := sqlSporocila.SQL.Text + ' order by OBRAT_ID,OSEBA_ID,PROSTOR_ID,IMEGOSTA '
      else
        sqlSporocila.SQL.Text := sqlSporocila.SQL.Text + ' order by OBRAT_ID,IMEGOSTA ';

      sqlSporocila.paramByName('Obr').AsInteger:=TekociObrat;
      sqlSporocila.paramByName('OdDat').AsDateTime:=DatumOd;
      sqlSporocila.paramByName('DoDat').AsDateTime:=DatumDo+1;
    end
    else begin
      sqlSporocila.SQL.Text := 'select * from SPOROCILA '+
                                ' where OBRAT_ID=:Obr ';

      case rgStatus.ItemIndex of
        1 : sqlSporocila.SQL.Text := sqlSporocila.SQL.Text + ' and STATUS is null ';
        2 : sqlSporocila.SQL.Text := sqlSporocila.SQL.Text + ' and STATUS is not null ';
      end;

      if Sort = 1 then
        sqlSporocila.SQL.Text := sqlSporocila.SQL.Text + ' order by OBRAT_ID,PROSTOR_ID,IMEGOSTA '
      else if Sort = 2 then
        sqlSporocila.SQL.Text := sqlSporocila.SQL.Text + ' order by OBRAT_ID,DATUM_URA,PROSTOR_ID,IMEGOSTA '
      else if Sort = 3 then
        sqlSporocila.SQL.Text := sqlSporocila.SQL.Text + ' order by OBRAT_ID,STATUS,PROSTOR_ID,IMEGOSTA '
      else if Sort = 4 then
        sqlSporocila.SQL.Text := sqlSporocila.SQL.Text + ' order by OBRAT_ID,OSEBA_ID,PROSTOR_ID,IMEGOSTA '
      else
        sqlSporocila.SQL.Text := sqlSporocila.SQL.Text + ' order by OBRAT_ID,IMEGOSTA ';

      sqlSporocila.paramByName('Obr').AsInteger:=TekociObrat;
    end;

    sqlSporocila.Open;
  end;
end;

function TfrmSporocila.ListaPrazna : boolean;
begin
  with dmBelezke do
    Result := sqlSporocila.BOF AND sqlSporocila.EOF;
end;

procedure TfrmSporocila.ObdelajZapis;
var
  Sporocila_ai : LongInt;
begin
  with dmBelezke do begin
    Sporocila_ai := sqlSporocilaSPOROCILA_AI.AsInteger;

    if frmDodajSporocila.ShowModal = mrOK then begin
      if frmDodajSporocila.Operacija = 2 then
        sqlSporocilaSTATUS.AsString := 'I';

      sqlSporocila.Post;
      PostaviPregled(Self);
      sqlSporocila.Locate('SPOROCILA_AI',Sporocila_ai,[]);
    end
    else
      sqlSporocila.Cancel;
  end;
end;

procedure TfrmSporocila.PobrisiZapis;
begin
  if SporociloPotrdi('Potrdi brisanje vrstice!') then
    dmBelezke.sqlSporocila.Delete;
end;

procedure TfrmSporocila.grdSporocilaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_Escape : begin
                  Key := 0;
                  Close;
                end;
    VK_Delete : begin
                  Key := 0;
                  btnBrisanjeClick(Self);
                end;
    VK_Insert : begin
                  Key := 0;
                  btnNoviClick(Self);
                end;
    VK_RETURN : begin
                  Key := 0;
                  btnSpremembaClick(Self);
                end;
  end;
end;

procedure TfrmSporocila.btnIzdajaClick(Sender: TObject);
begin
  with dmBelezke do
    if sqlSporocilaSTATUS.AsString <> 'I' then begin
      dmBelezke.sqlSporocila.Edit;
      frmDodajSporocila.Operacija := 2;
      ObdelajZapis;
    end;
end;

procedure TfrmSporocila.grdSporocilaKeyPress(Sender: TObject;
  var Key: Char);

  function SearchSQL(Niz:string):Boolean;
  begin
    Result := True;
    if Niz='' then Exit;

    if IsNumber(Niz) then
      {Result := }dmBelezke.sqlSporocila.Locate('PROSTOR_ID',StrToInt(Niz),[])
    else
      Result := dmBelezke.sqlSporocila.Locate('IMEGOSTA',Niz,[loPartialKey]);
  end;

begin
//  if Key in [' '..#126,'Š','š','Ž','ž','È','è','Æ','æ','Ð','ð','ä','Ä','ö','Ö','ü','Ü'] then begin
  if Key <> #8 then begin
    edtSearch.Text := edtSearch.Text+Key;
    edtSearch.SelStart := Length(edtSearch.Text)+1;
    if not SearchSQL(edtSearch.Text) then
      edtSearch.Text := '';
    Key := #0;
  end
  else if Key = #8 then begin { Backspace }
    if edtSearch.Text<>'' then begin
      edtSearch.Text := '';
      Key := #0;
    end;
  end;
end;

procedure TfrmSporocila.btnTiskajClick(Sender: TObject);
begin
  if SporociloPotrdi('Izpis izbranega sporoèila na tiskalnik?') then
    try
      if QR_Sporocila = nil then
         QR_Sporocila:=TQR_Sporocila.create(self);
      Prevedi_formo(18, QR_Sporocila);

      TiskajSporocilo;
    finally
      QR_Sporocila.Free;
      QR_Sporocila:=Nil;
    end;
end;

procedure TfrmSporocila.btnNoviClick(Sender: TObject);
begin
  dmBelezke.sqlSporocila.Insert;
  frmDodajSporocila.Operacija := 0;
  ObdelajZapis;
end;

procedure TfrmSporocila.btnSpremembaClick(Sender: TObject);
begin
  if not ListaPrazna then begin
    dmBelezke.sqlSporocila.Edit;
    frmDodajSporocila.Operacija := 1;
    ObdelajZapis;
  end
  else begin
    dmBelezke.sqlSporocila.Insert;
    frmDodajSporocila.Operacija := 0;
    ObdelajZapis;
  end;
end;

procedure TfrmSporocila.btnBrisanjeClick(Sender: TObject);
begin
  if not ListaPrazna then
    PobrisiZapis;
end;

procedure TfrmSporocila.grdSporocilaTitleClick(Column: TColumn);
var
  I : integer;
begin
  if Column.FieldName = 'IMEGOSTA' then
    Sort := 0
  else if Column.FieldName = 'PROSTOR_ID' then
    Sort := 1
  else if Column.FieldName = 'DATUM_URA' then
    Sort := 2
  else if Column.FieldName = 'OpisStatus' then
    Sort := 3
  else if Column.FieldName = 'Vpisal' then
    Sort := 4
  else
    Exit;

  for I:=0 to grdSporocila.Columns.Count-1 do
    grdSporocila.Columns.Items[I].Title.Color := clBtnFace;

  Column.Title.Color := clHighlightText;

  PostaviPregled(Self);
end;

procedure TfrmSporocila.CheckBox1Click(Sender: TObject);
begin
  EditDatumOd.Enabled := CheckBox1.Checked;
  EditDatumDo.Enabled := CheckBox1.Checked;

  if CheckBox1.Checked then
    ActiveControl := EditDatumOd
  else
    PostaviPregled(Self);
end;

procedure TfrmSporocila.EditDatumOdExit(Sender: TObject);
begin
  with dmBelezke do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text));
  end;

  PostaviPregled(Self);
end;

procedure TfrmSporocila.FormShow(Sender: TObject);
begin
    grdSporocila.SetFocus;

end;

end.
