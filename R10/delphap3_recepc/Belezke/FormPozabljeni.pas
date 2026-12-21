unit FormPozabljeni;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids, DBGrids, DB, ComCtrls, Mask, ExtCtrls;

type
  TfrmPozabljeni = class(TForm)
    pnlGlava: TPanel;
    Label2: TLabel;
    EditObrat: TEdit;
    StatusBar1: TStatusBar;
    grdPozabljeni: TDBGrid;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    Panel2: TPanel;
    btnNovi: TSpeedButton;
    btnSprememba: TSpeedButton;
    btnBrisanje: TSpeedButton;
    btnIzdaja: TSpeedButton;
    btnTiskaj: TBitBtn;
    Label4: TLabel;
    EditDatumOd: TMaskEdit;
    Label5: TLabel;
    EditDatumDo: TMaskEdit;
    CheckBox1: TCheckBox;
    Panel4: TPanel;
    Label14: TLabel;
    edtSearch: TEdit;
    Label3: TLabel;
    rgStatus: TRadioGroup;
    Panel1: TPanel;
    cbVsiVezaniObrati: TCheckBox;
    lblVezaniObrati: TLabel;
    procedure PostaviPregled(Sender: TObject);
    procedure grdPozabljeniKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIzdajaClick(Sender: TObject);
    procedure grdPozabljeniKeyPress(Sender: TObject; var Key: Char);
    procedure btnNoviClick(Sender: TObject);
    procedure btnSpremembaClick(Sender: TObject);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure EditDatumOdExit(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdPozabljeniTitleClick(Column: TColumn);
    procedure cbVsiVezaniObratiClick(Sender: TObject);
  private
    { Private declarations }
    Init : boolean;
    Sort : integer;
    procedure ObdelajZapis;
    procedure PobrisiZapis;
    function ListaPrazna : boolean;
  public
    { Public declarations }
    procedure ObdelajPozabljenePredmete;
  end;

var
  frmPozabljeni: TfrmPozabljeni;

implementation

uses DataBelezke, FormDodajPozabljeni, OdjavaGlob, AppGlob, Global_params,
  FormQR_Pozabljeni, UnitListeREC, FormStylesRcp;

{$R *.DFM}

procedure TfrmPozabljeni.ObdelajPozabljenePredmete;
begin
  with dmBelezke do begin
    Init := true;

    EditObrat.Text := NazivObrata(TekociObrat);

    cbVsiVezaniObrati.Visible := VezaniObrati_prm;
    lblVezaniObrati.Visible := VezaniObrati_prm;
    cbVsiVezaniObratiClick(Self);

    CheckBox1.Checked := false;

    EditDatumOd.Enabled := CheckBox1.Checked;
    EditDatumDo.Enabled := CheckBox1.Checked;

    DatumOd := Date;
    DatumDo := Date;

    EditDatumOd.Text := DateToStr(DatumOd);
    EditDatumDo.Text := DateToStr(DatumDo);

    edtSearch.Text := '';

//    if Recepcija_prm = 'PALACE' then
    btnBrisanje.Enabled := Glob_Pozabi_delete;

    Sort := 1;
    grdPozabljeni.Columns.Items[1].Title.Color := clHighlightText;

    Init := false;

    PostaviPregled(Self);
    dmBelezke.sqlPozabljeni.Last;

  if not btnCancel.Enabled then
     Show
   else
     ShowModal;
  end;
end;

procedure TfrmPozabljeni.PostaviPregled(Sender: TObject);
begin
  with dmBelezke do begin
    if Init then exit;

    sqlPozabljeni.Close;


    if CheckBox1.Checked then begin
      sqlPozabljeni.SQL.Text := 'select * from POZABLJENI '+
                                ' where OBRAT_ID '+ NizVezanihObratov(cbVsiVezaniObrati.Checked) +
                                  ' and DATUM_URA>=:OdDat '+
                                  ' and DATUM_URA<=:DoDat ';

      case rgStatus.ItemIndex of
        1 : sqlPozabljeni.SQL.Text := sqlPozabljeni.SQL.Text + ' and STATUS is null ';
        2 : sqlPozabljeni.SQL.Text := sqlPozabljeni.SQL.Text + ' and STATUS is not null ';
      end;

      if Sort = 2 then
        sqlPozabljeni.SQL.Text := sqlPozabljeni.SQL.Text + ' order by OBRAT_ID,PROSTOR_ID,IMEGOSTA '
      else if Sort = 3 then
        sqlPozabljeni.SQL.Text := sqlPozabljeni.SQL.Text + ' order by OBRAT_ID,DATUM_URA,PROSTOR_ID,IMEGOSTA '
      else if Sort = 4 then
        sqlPozabljeni.SQL.Text := sqlPozabljeni.SQL.Text + ' order by OBRAT_ID,OSEBA_ID,PROSTOR_ID,IMEGOSTA '
      else if Sort = 5 then
        sqlPozabljeni.SQL.Text := sqlPozabljeni.SQL.Text + ' order by OBRAT_ID,STATUS,PROSTOR_ID,IMEGOSTA '
      else if Sort = 6 then
        sqlPozabljeni.SQL.Text := sqlPozabljeni.SQL.Text + ' order by OBRAT_ID,DATUMIZDAL,PROSTOR_ID,IMEGOSTA '
      else if Sort = 0 then
        sqlPozabljeni.SQL.Text := sqlPozabljeni.SQL.Text + ' order by OBRAT_ID,POZABLJENI_AI '
      else
        sqlPozabljeni.SQL.Text := sqlPozabljeni.SQL.Text + ' order by OBRAT_ID,IMEGOSTA ';

      sqlPozabljeni.paramByName('Obrat').AsInteger:=TekociObrat;
      sqlPozabljeni.paramByName('OdDat').AsDateTime:=DatumOd;
      sqlPozabljeni.paramByName('DoDat').AsDateTime:=DatumDo+1;
    end
    else begin
      sqlPozabljeni.SQL.Text := 'select * from POZABLJENI '+
                                ' where OBRAT_ID '+ NizVezanihObratov(cbVsiVezaniObrati.Checked);

      case rgStatus.ItemIndex of
        1 : sqlPozabljeni.SQL.Text := sqlPozabljeni.SQL.Text + ' and STATUS is null ';
        2 : sqlPozabljeni.SQL.Text := sqlPozabljeni.SQL.Text + ' and STATUS is not null ';
      end;

      if Sort = 2 then
        sqlPozabljeni.SQL.Text := sqlPozabljeni.SQL.Text + ' order by OBRAT_ID,PROSTOR_ID,IMEGOSTA '
      else if Sort = 3 then
        sqlPozabljeni.SQL.Text := sqlPozabljeni.SQL.Text + ' order by OBRAT_ID,DATUM_URA,PROSTOR_ID,IMEGOSTA '
      else if Sort = 4 then
        sqlPozabljeni.SQL.Text := sqlPozabljeni.SQL.Text + ' order by OBRAT_ID,OSEBA_ID,PROSTOR_ID,IMEGOSTA '
      else if Sort = 5 then
        sqlPozabljeni.SQL.Text := sqlPozabljeni.SQL.Text + ' order by OBRAT_ID,STATUS,PROSTOR_ID,IMEGOSTA '
      else if Sort = 6 then
        sqlPozabljeni.SQL.Text := sqlPozabljeni.SQL.Text + ' order by OBRAT_ID,DATUMIZDAL,PROSTOR_ID,IMEGOSTA '
      else if Sort = 0 then
        sqlPozabljeni.SQL.Text := sqlPozabljeni.SQL.Text + ' order by OBRAT_ID,POZABLJENI_AI '
      else
        sqlPozabljeni.SQL.Text := sqlPozabljeni.SQL.Text + ' order by OBRAT_ID,IMEGOSTA ';

      sqlPozabljeni.paramByName('Obrat').AsInteger:=TekociObrat;
    end;

    sqlPozabljeni.Open;
  end;
end;

function TfrmPozabljeni.ListaPrazna : boolean;
begin
  with dmBelezke do
    Result := sqlPozabljeni.BOF AND sqlPozabljeni.EOF;
end;

procedure TfrmPozabljeni.ObdelajZapis;
var
  Pozabljeni_ai : LOngInt;
begin
  with dmBelezke do begin
    Pozabljeni_ai := sqlPozabljeniPOZABLJENI_AI.AsInteger;

    if frmDodajPozabljeni.Operacija = 2 then begin
      sqlPozabljeniDATUMIZDAL.AsDateTime := Now;
    end;

    if frmDodajPozabljeni.ShowModal = mrOK then begin
      if frmDodajPozabljeni.Operacija = 2 then
        sqlPozabljeniSTATUS.AsString := 'I';

      sqlPozabljeni.Post;
      PostaviPregled(Self);
      sqlPozabljeni.Locate('POZABLJENI_AI',Pozabljeni_ai,[]);
    end
    else
      sqlPozabljeni.Cancel;
  end;
end;

procedure TfrmPozabljeni.PobrisiZapis;
begin
  if SporociloPotrdi('Potrdi brisanje vrstice!') then
    dmBelezke.sqlPozabljeni.Delete;
end;

procedure TfrmPozabljeni.grdPozabljeniKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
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

procedure TfrmPozabljeni.btnIzdajaClick(Sender: TObject);
begin
  with dmBelezke do
    if sqlPozabljeniSTATUS.AsString <> 'I' then begin
      dmBelezke.sqlPozabljeni.Edit;
      frmDodajPozabljeni.Operacija := 2;
      ObdelajZapis;
    end;
end;

procedure TfrmPozabljeni.grdPozabljeniKeyPress(Sender: TObject;
  var Key: Char);

  function SearchSQL(Niz:string):Boolean;
  begin
    Result := True;
    if Niz='' then Exit;

    if IsNumber(Niz) then
      {Result := }dmBelezke.sqlPozabljeni.Locate('PROSTOR_ID',StrToInt(Niz),[])
    else
      Result := dmBelezke.sqlPozabljeni.Locate('IMEGOSTA',Niz,[loPartialKey]);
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

procedure TfrmPozabljeni.btnNoviClick(Sender: TObject);
begin
  edtSearch.Text := '';
  dmBelezke.sqlPozabljeni.Insert;
  frmDodajPozabljeni.Operacija := 0;
  ObdelajZapis;
end;

procedure TfrmPozabljeni.btnSpremembaClick(Sender: TObject);
begin
  edtSearch.Text := '';
  if not ListaPrazna then begin
    {if dmBelezke.sqlPozabljeniSTATUS.AsString <> 'I' then begin}
      dmBelezke.sqlPozabljeni.Edit;
      frmDodajPozabljeni.Operacija := 1;
      ObdelajZapis;
    {end;}
  end
  else begin
    dmBelezke.sqlPozabljeni.Insert;
    frmDodajPozabljeni.Operacija := 0;
    ObdelajZapis;
  end;
end;

procedure TfrmPozabljeni.btnBrisanjeClick(Sender: TObject);
begin
  edtSearch.Text := '';
  if (not ListaPrazna) AND (btnBrisanje.Enabled) then
    PobrisiZapis;
end;

procedure TfrmPozabljeni.btnTiskajClick(Sender: TObject);
begin
  edtSearch.Text := '';
  if SporociloPotrdi('Izpis izbrane vrstice na tiskalnik?') then
    try
      if QR_Pozabljeni = nil then
         QR_Pozabljeni:=TQR_Pozabljeni.create(self);
      Prevedi_formo(18, QR_Pozabljeni);

      TiskajPozabljene;
    finally
      QR_Pozabljeni.Free;
      QR_Pozabljeni:=Nil;
    end;
end;

procedure TfrmPozabljeni.cbVsiVezaniObratiClick(Sender: TObject);
begin
  if cbVsiVezaniObrati.Checked then
    lblVezaniObrati.Caption := SeznamVezanihObratov(dmBelezke.TekociObrat)
  else
    lblVezaniObrati.Caption := '';
  PostaviPregled(Self);
end;

procedure TfrmPozabljeni.EditDatumOdExit(Sender: TObject);
begin
  with dmBelezke do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text));
  end;

  PostaviPregled(Self);
end;

procedure TfrmPozabljeni.CheckBox1Click(Sender: TObject);
begin
  EditDatumOd.Enabled := CheckBox1.Checked;
  EditDatumDo.Enabled := CheckBox1.Checked;

  if CheckBox1.Checked then
    EditDatumOd.SetFocus
  else
    PostaviPregled(Self);
end;

procedure TfrmPozabljeni.FormShow(Sender: TObject);
begin
    grdPozabljeni.SetFocus;

end;

procedure TfrmPozabljeni.grdPozabljeniTitleClick(Column: TColumn);
var
  I : integer;
begin
  if Column.FieldName = 'POZABLJENI_AI' then
    Sort := 0
  else if Column.FieldName = 'IMEGOSTA' then
    Sort := 1
  else if Column.FieldName = 'PROSTOR_ID' then
    Sort := 2
  else if Column.FieldName = 'DATUM_URA' then
    Sort := 3
  else if Column.FieldName = 'Vpisal' then
    Sort := 4
  else if Column.FieldName = 'OpisStatus' then
    Sort := 5
  else if Column.FieldName = 'DATUMIZDAL' then
    Sort := 6
  else
    Exit;

  for I:=0 to grdPozabljeni.Columns.Count-1 do
    grdPozabljeni.Columns.Items[I].Title.Color := clBtnFace;

  Column.Title.Color := clHighlightText;

  PostaviPregled(Self);
end;

end.
