unit FormSporocilaPyTV;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids, DBGrids, DB, ComCtrls, Mask, ExtCtrls;

type
  TfrmSporocilaPyTV = class(TForm)
    StatusBar1: TStatusBar;
    grdPozabljeni: TDBGrid;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    Panel2: TPanel;
    btnBrisanje: TSpeedButton;
    btnTiskaj: TBitBtn;
    Panel4: TPanel;
    Label14: TLabel;
    edtSearch: TEdit;
    Panel1: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    EditObrat: TEdit;
    EditDatumOd: TMaskEdit;
    EditDatumDo: TMaskEdit;
    CheckBox1: TCheckBox;
    Panel3: TPanel;
    edSoba: TEdit;
    Label3: TLabel;
    procedure PostaviPregled(Sender: TObject);
    procedure grdPozabljeniKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdPozabljeniKeyPress(Sender: TObject; var Key: Char);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure EditDatumOdExit(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure grdPozabljeniTitleClick(Column: TColumn);
    procedure edSobaExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    Init : boolean;
    Soba,Sort : integer;
    procedure PobrisiZapis;
    function ListaPrazna : boolean;
  public
    { Public declarations }
    procedure ObdelajSporocilaPyTV;
  end;

var
  frmSporocilaPyTV: TfrmSporocilaPyTV;

implementation

uses DataBelezke, FormDodajPozabljeni, OdjavaGlob, AppGlob, Global_params, FormStylesRcp;

{$R *.DFM}

procedure TfrmSporocilaPyTV.ObdelajSporocilaPyTV;
begin
  with dmBelezke do begin
    Init := true;

    EditObrat.Text := NazivObrata(TekociObrat);

    CheckBox1.Checked := true;

    EditDatumOd.Enabled := CheckBox1.Checked;
    EditDatumDo.Enabled := CheckBox1.Checked;

    DatumOd := Date;
    DatumDo := Date;

    EditDatumOd.Text := DateToStr(DatumOd);
    EditDatumDo.Text := DateToStr(DatumDo);

    edSoba.Text := '';
    Soba := 0;


    edtSearch.Text := '';


    Sort := 1;
    grdPozabljeni.Columns.Items[0].Title.Color := clHighlightText;

    Init := false;

    PostaviPregled(Self);
    dmBelezke.sqlSporocPYTV.Last;

  if not btnCancel.Enabled then
     Show
   else
     ShowModal;

  end;
end;

procedure TfrmSporocilaPyTV.PostaviPregled(Sender: TObject);
begin
  with dmBelezke do begin
    if Init then exit;

    sqlSporocPYTV.Close;


    if CheckBox1.Checked then begin
      sqlSporocPYTV.SQL.Text := 'select OBRAT_ID, PROSTOR_ID, IMEGOSTA, '+
                                       'DATUM_URA, DAT_PRI, SPOROCILO, PRIJAVLJEN '+
                                 ' from TELPRIJ '+
                                ' where (OPERACIJA = 21 OR OPERACIJA = 210) '+
                                  ' and SPOROCILO is not null '+
                                  ' and OBRAT_ID=:Obr '+
                                  ' and DATUM_URA>=:OdDat '+
                                  ' and DATUM_URA<=:DoDat ';
      if Soba<>0 then
        sqlSporocPYTV.SQL.Text := sqlSporocPYTV.SQL.Text + ' and PROSTOR_ID = '+IntToStr(Soba);

      if Sort = 1 then
        sqlSporocPYTV.SQL.Text := sqlSporocPYTV.SQL.Text + ' order by OBRAT_ID,PROSTOR_ID,IMEGOSTA '
      else
        sqlSporocPYTV.SQL.Text := sqlSporocPYTV.SQL.Text + ' order by OBRAT_ID,IMEGOSTA ';

      sqlSporocPYTV.paramByName('Obr').AsInteger:=TekociObrat;
      sqlSporocPYTV.paramByName('OdDat').AsDateTime:=DatumOd;
      sqlSporocPYTV.paramByName('DoDat').AsDateTime:=DatumDo+1;
    end
    else begin
      sqlSporocPYTV.SQL.Text := 'select OBRAT_ID, PROSTOR_ID, IMEGOSTA, '+
                                       'DATUM_URA, DAT_PRI, SPOROCILO, PRIJAVLJEN '+
                                 ' from TELPRIJ '+
                                ' where (OPERACIJA = 21 OR OPERACIJA = 210) '+
                                  ' and SPOROCILO is not null '+
                                  ' AND OBRAT_ID=:Obr ';
      if Soba<>0 then
        sqlSporocPYTV.SQL.Text := sqlSporocPYTV.SQL.Text + ' and PROSTOR_ID = '+IntToStr(Soba);

      if Sort = 1 then
        sqlSporocPYTV.SQL.Text := sqlSporocPYTV.SQL.Text + ' order by OBRAT_ID,PROSTOR_ID,IMEGOSTA '
      else
        sqlSporocPYTV.SQL.Text := sqlSporocPYTV.SQL.Text + ' order by OBRAT_ID,IMEGOSTA ';

      sqlSporocPYTV.paramByName('Obr').AsInteger:=TekociObrat;
    end;

    sqlSporocPYTV.Open;
  end;
end;

function TfrmSporocilaPyTV.ListaPrazna : boolean;
begin
  with dmBelezke do
    Result := sqlSporocPYTV.BOF AND sqlSporocPYTV.EOF;
end;

procedure TfrmSporocilaPyTV.PobrisiZapis;
begin
  if SporociloPotrdi('Potrdi brisanje vrstice!') then
    dmBelezke.sqlSporocPYTV.Delete;
end;

procedure TfrmSporocilaPyTV.grdPozabljeniKeyDown(Sender: TObject;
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
  end;
end;

procedure TfrmSporocilaPyTV.grdPozabljeniKeyPress(Sender: TObject;
  var Key: Char);

  function SearchSQL(Niz:string):Boolean;
  begin
    Result := True;
    if Niz='' then Exit;

    if IsNumber(Niz) then
      {Result := }dmBelezke.sqlSporocPYTV.Locate('PROSTOR_ID',StrToInt(Niz),[])
    else
      Result := dmBelezke.sqlSporocPYTV.Locate('IMEGOSTA',Niz,[loPartialKey]);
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

procedure TfrmSporocilaPyTV.btnBrisanjeClick(Sender: TObject);
begin
  edtSearch.Text := '';
  if (not ListaPrazna) AND (btnBrisanje.Enabled) then
    PobrisiZapis;
end;

procedure TfrmSporocilaPyTV.EditDatumOdExit(Sender: TObject);
begin
  with dmBelezke do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text));
  end;

  PostaviPregled(Self);
end;

procedure TfrmSporocilaPyTV.CheckBox1Click(Sender: TObject);
begin
  EditDatumOd.Enabled := CheckBox1.Checked;
  EditDatumDo.Enabled := CheckBox1.Checked;

  if Self.Visible and CheckBox1.Checked and EditDatumOd.CanFocus then
    EditDatumOd.SetFocus
  else
    PostaviPregled(Self);
end;

procedure TfrmSporocilaPyTV.grdPozabljeniTitleClick(Column: TColumn);
var
  I : integer;
begin
  if Column.FieldName = 'PROSTOR_ID' then
    Sort := 1
  else if Column.FieldName = 'IMEGOSTA' then
    Sort := 2
  else
    Exit;

  for I:=0 to grdPozabljeni.Columns.Count-1 do
    grdPozabljeni.Columns.Items[I].Title.Color := clBtnFace;

  Column.Title.Color := clHighlightText;

  PostaviPregled(Self);
end;

procedure TfrmSporocilaPyTV.edSobaExit(Sender: TObject);
begin
  try
    Soba := StrToInt(edSoba.Text);
    PostaviPregled(Self);
  except
    edSoba.Text := '';
    Soba := 0;
    PostaviPregled(Self);
  end;
end;

procedure TfrmSporocilaPyTV.FormShow(Sender: TObject);
begin
    grdPozabljeni.SetFocus;
end;

end.
