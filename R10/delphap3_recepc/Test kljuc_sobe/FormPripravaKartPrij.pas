unit FormPripravaKartPrij;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids, DBGrids, DB, ComCtrls, ExtCtrls;

type
  TfrmPripravaKartPrij = class(TForm)
    pnlIzbira: TPanel;
    StatusBar1: TStatusBar;
    grdKartPrij: TDBGrid;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    Label1: TLabel;
    edtSearch: TEdit;
    Label2: TLabel;
    procedure grdKartPrijKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdKartPrijKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    procedure PostaviPregled;
    procedure ObdelajZapis;
    procedure PobrisiZapis;
    function ListaPrazna : boolean;
  public
    { Public declarations }
    procedure ObdelajPredpripravoPrijave;
  end;

var
  frmPripravaKartPrij: TfrmPripravaKartPrij;

implementation

uses DataKartPrij, OdjavaGlob, FormDodajPripravaKartPrij;

{$R *.DFM}

procedure TfrmPripravaKartPrij.ObdelajPredpripravoPrijave;
begin
  with dmKartPrij do begin

    ActiveControl := grdKartPrij;
    edtSearch.Text := '';


    PostaviPregled;

    ShowModal;

  end;
end;

procedure TfrmPripravaKartPrij.PostaviPregled;
begin
  with dmKartPrij do begin
    sqlPripravaKP.Close;
    sqlPripravaKP.paramByName('TipK').AsString:='P';
    sqlPripravaKP.Open;
  end;
end;

function TfrmPripravaKartPrij.ListaPrazna : boolean;
begin
  with dmKartPrij do
    Result := sqlPripravaKP.BOF AND sqlPripravaKP.EOF;
end;

procedure TfrmPripravaKartPrij.ObdelajZapis;
var
  K_ai : LongInt;
begin
  with dmKartPrij do begin
    K_ai := sqlPripravaKPKART_AI.AsInteger;

    if frmDodajPripravo.ShowModal = mrOK then begin
      sqlPripravaKP.Post;
      PostaviPregled;
      sqlPripravaKP.Locate('KART_AI',K_ai,[]);
    end
    else
      sqlPripravaKP.Cancel;
  end;
end;

procedure TfrmPripravaKartPrij.PobrisiZapis;
begin
  if SporociloPotrdi('Potrdi brisanje vrstice!') then
    dmKartPrij.sqlPripravaKP.Delete;
end;

procedure TfrmPripravaKartPrij.grdKartPrijKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_Escape : begin
                  Key := 0;
                  Close;
                end;
    VK_Delete : begin
                  Key := 0;
                  if not ListaPrazna then
                    PobrisiZapis;
                end;
    VK_Insert : begin
                  Key := 0;
                  dmKartPrij.sqlPripravaKP.Insert;
                  frmDodajPripravo.Operacija := 0;
                  ObdelajZapis;
                end;
    VK_RETURN : begin
                  Key := 0;
                  if not ListaPrazna then begin
                    dmKartPrij.sqlPripravaKP.Edit;
                    frmDodajPripravo.Operacija := 1;
                    ObdelajZapis;
                  end
                  else begin
                    dmKartPrij.sqlPripravaKP.Insert;
                    frmDodajPripravo.Operacija := 0;
                    ObdelajZapis;
                  end;
                end;
  end;
end;

procedure TfrmPripravaKartPrij.grdKartPrijKeyPress(Sender: TObject;
  var Key: Char);

  function SearchSQL(Niz:string):Boolean;
  begin
    Result := True;
    if Niz='' then Exit;

    Result := dmKartPrij.sqlPripravaKP.Locate('IMEGOSTA',Niz,[loPartialKey]);
  end;

begin
  if Key in [' '..#126,'Š','š','È','è','Æ','æ','Ð','ð'] then begin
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

end.
