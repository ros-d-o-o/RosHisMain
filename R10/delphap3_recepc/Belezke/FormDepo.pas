unit FormDepo;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids, DBGrids, DB, ComCtrls, ExtCtrls;

type
  TfrmDepo = class(TForm)
    pnlGlava: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    EditObrat: TEdit;
    edtSearch: TEdit;
    StatusBar1: TStatusBar;
    grdDepo: TDBGrid;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    Panel2: TPanel;
    btnNovi: TSpeedButton;
    btnSprememba: TSpeedButton;
    btnBrisanje: TSpeedButton;
    btnIzdaja: TSpeedButton;
    Panel1: TPanel;
    procedure PostaviPregled(Sender: TObject);
    procedure grdDepoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIzdajaClick(Sender: TObject);
    procedure grdDepoKeyPress(Sender: TObject; var Key: Char);
    procedure btnTiskajClick(Sender: TObject);
    procedure btnNoviClick(Sender: TObject);
    procedure btnSpremembaClick(Sender: TObject);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure ObdelajZapis;
    procedure PobrisiZapis;
    function ListaPrazna : boolean;
  public
    { Public declarations }
    procedure ObdelajDepo;
  end;

var
  frmDepo: TfrmDepo;

implementation

uses DataBelezke, FormDodajDepo, OdjavaGlob, FormQR_Depo, AppGlob,
  Global_params, FormStylesRcp;

{$R *.DFM}

procedure TfrmDepo.ObdelajDepo;
begin
  with dmBelezke do begin
    EditObrat.Text := NazivObrata(TekociObrat);

    edtSearch.Text := '';


    PostaviPregled(Self);
    sqlDepo.Last;

  if not btnCancel.Enabled then
     Show
   else
     ShowModal;
  end;
end;

procedure TfrmDepo.PostaviPregled(Sender: TObject);
begin
  with dmBelezke do begin
    sqlDepo.Close;
    sqlDepo.paramByName('Obr').AsInteger:=TekociObrat;
    sqlDepo.Open;
  end;
end;

function TfrmDepo.ListaPrazna : boolean;
begin
  with dmBelezke do
    Result := sqlDepo.BOF AND sqlDepo.EOF;
end;

procedure TfrmDepo.ObdelajZapis;
var
  Depo_ai : LongInt;
begin
  with dmBelezke do begin
    Depo_ai := sqlDepoDEPO_AI.AsInteger;

    if frmDodajDepo.ShowModal = mrOK then begin
      if frmDodajDepo.Operacija = 2 then
        sqlDepoSTATUS.AsString := 'I';

      sqlDepo.Post;
      PostaviPregled(Self);
      sqlDepo.Locate('DEPO_AI',Depo_ai,[]);
    end
    else
      sqlDepo.Cancel;
  end;
end;

procedure TfrmDepo.PobrisiZapis;
begin
  if SporociloPotrdi('Potrdi brisanje vrstice!') then
    dmBelezke.sqlDepo.Delete;
end;

procedure TfrmDepo.grdDepoKeyDown(Sender: TObject; var Key: Word;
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

procedure TfrmDepo.btnIzdajaClick(Sender: TObject);
begin
  with dmBelezke do
    if sqlDepoSTATUS.AsString <> 'I' then begin
      dmBelezke.sqlDepo.Edit;
      frmDodajDepo.Operacija := 2;
      ObdelajZapis;
    end;
end;

procedure TfrmDepo.grdDepoKeyPress(Sender: TObject;
  var Key: Char);

  function SearchSQL(Niz:string):Boolean;
  begin
    Result := True;
    if Niz='' then Exit;

    if IsNumber(Niz) then
      {Result := }dmBelezke.sqlDepo.Locate('PROSTOR_ID',StrToInt(Niz),[])
    else
      Result := dmBelezke.sqlDepo.Locate('IMEGOSTA',Niz,[loPartialKey]);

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

procedure TfrmDepo.btnTiskajClick(Sender: TObject);
begin
  if SporociloPotrdi('Izpis izbrane vrstice na tiskalnik?') then
    try
      if QR_Depo = nil then
         QR_Depo:=TQR_Depo.create(self);
      Prevedi_formo(18, QR_Depo);

      TiskajDepo;
    finally
      QR_Depo.Free;
      QR_Depo:=Nil;
    end;
end;

procedure TfrmDepo.btnNoviClick(Sender: TObject);
begin
  dmBelezke.sqlDepo.Insert;
  frmDodajDepo.Operacija := 0;
  ObdelajZapis;
end;

procedure TfrmDepo.btnSpremembaClick(Sender: TObject);
begin
  if not ListaPrazna then begin
    dmBelezke.sqlDepo.Edit;
    frmDodajDepo.Operacija := 1;
    ObdelajZapis;
  end
  else begin
    dmBelezke.sqlDepo.Insert;
    frmDodajDepo.Operacija := 0;
    ObdelajZapis;
  end;
end;

procedure TfrmDepo.btnBrisanjeClick(Sender: TObject);
begin
  if not ListaPrazna then
    PobrisiZapis;
end;

procedure TfrmDepo.FormShow(Sender: TObject);
begin
    grdDepo.SetFocus;

end;

end.
