unit FormScanDokumenti;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Mask, StdCtrls, Grids, DBGrids, ComCtrls, ExtCtrls, Buttons, Db;

type
  TfrmScanDokumenti = class(TForm)
    pnlGlava: TPanel;
    StatusBar1: TStatusBar;
    grdScan: TDBGrid;
    pnlGumbi: TPanel;
    BitBtn1: TBitBtn;
    Panel2: TPanel;
    btnNovi: TSpeedButton;
    btnSprememba: TSpeedButton;
    btnBrisanje: TSpeedButton;
    procedure PostaviPregled(Sender: TObject);
    procedure grdScanKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure btnNoviClick(Sender: TObject);
    procedure btnSpremembaClick(Sender: TObject);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure grdScanColEnter(Sender: TObject);
  private
    { Private declarations }
    procedure PobrisiZapis;
    function ListaPrazna : boolean;
    function PrecitajDokument : boolean;
  public
    { Public declarations }
    procedure ObdelajScanDokumenti;
  end;

var
  frmScanDokumenti: TfrmScanDokumenti;

implementation

uses
  Global_params, Globals, DataGosti, OdjavaGlob, StrFunc, UnitListeREC;

{$R *.DFM}

procedure TfrmScanDokumenti.ObdelajScanDokumenti;
begin
  with dmGosti do begin

    btnNovi.Visible := ScanDokument_prm;

    PostaviPregled(Self);

    ShowModal;

  end;
end;

procedure TfrmScanDokumenti.PostaviPregled(Sender: TObject);
var
  Stavek : string;
begin
  with dmGosti do begin

    Stavek := sqlScan.SQL.Text;
    sqlScan.SQL.Text := Replace(Stavek, ':VezaniObrazi_replace', NizVezanihObratov(true), False);

    sqlScan.Close;
    sqlScan.paramByName('Obrat').AsInteger:=TekociObrat;
    sqlScan.Open;
  end;
end;

function TfrmScanDokumenti.ListaPrazna : boolean;
begin
  with dmGosti do
    Result := sqlScan.BOF AND sqlScan.EOF;
end;

procedure TfrmScanDokumenti.PobrisiZapis;
begin
  grdScan.Options := grdScan.Options + [dgRowSelect] - [dgEditing];
  if SporociloPotrdi('Potrdi brisanje vrstice!') then
    dmGosti.sqlScan.Delete;
end;

procedure TfrmScanDokumenti.grdScanKeyDown(Sender: TObject; var Key: Word;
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
{    VK_RETURN : begin
                  Key := 0;
                  btnSpremembaClick(Self);
                end;}
  end;
end;

procedure TfrmScanDokumenti.FormKeyPress(Sender: TObject; var Key: Char);
begin
 if ActiveControl = grdScan then Exit;

  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

function TfrmScanDokumenti.PrecitajDokument : boolean;
var
  D_Tip : string;
  D_Drava : string;
  D_Ime : string;
  D_Priim : string;
  D_Naziv : string;
  D_Naslov : string;
  D_Kraj : string;
  D_Spol : string;
  D_RojDat : TDateTime;
  D_RojKraj : string;
  D_IdDok : string;
  D_DatIzd : TDateTime;
  D_DatVelj : TDateTime;
begin
  Result := false;

  if dmGosti.ScanOsebnegaDokumenta(D_Tip, D_Drava, D_Ime, D_Priim, D_Naziv, D_Naslov,D_Kraj, D_Spol, D_RojKraj, D_IdDok,
                                   D_RojDat, D_DatIzd, D_DatVelj) then begin

    with dmGosti do begin
      sqlScanIME.AsString := D_Ime;
      sqlScanPRIIMEK.AsString := D_Priim;
      sqlScanNAZIV.AsString := D_Naziv;
      sqlScanDRZAVA_ID.AsString := D_Drava;
      sqlScanNAS_ULICA.AsString := D_Naslov;
      sqlScanNAS_KRAJ.AsString := D_Kraj;
      sqlScanSPOL.AsString := D_Spol;
      sqlScanDAT_ROJSTVA.AsDateTime := D_RojDat;
      sqlScanKRAJ_ROJSTVA.AsString := D_RojKraj;
      sqlScanTIP_OS_DOK.AsString := D_Tip;
      sqlScanID_OS_DOK.AsString := D_IdDok;
      sqlScanDAT_IZD_OS_DOK.AsDateTime := D_DatIzd;
      sqlScanDAT_VELJ_OS_DOK.AsDateTime := D_DatVelj;
    end;
    Result := true;
  end;
end;

procedure TfrmScanDokumenti.btnNoviClick(Sender: TObject);
var
  Scan_ai : LOngInt;
begin
  if btnNovi.Visible then
    with dmGosti do begin
      sqlScan.Insert;
      Scan_ai := sqlScanScan_AI.AsInteger;

      grdScan.Options := grdScan.Options + [dgRowSelect] - [dgEditing];

      if PrecitajDokument then begin
        sqlScan.Post;
        PostaviPregled(Self);
        sqlScan.Locate('SCAN_AI',Scan_ai,[]);
      end
      else
        sqlScan.Cancel;
    end;
end;

procedure TfrmScanDokumenti.btnSpremembaClick(Sender: TObject);
begin
  if not ListaPrazna then begin
    dmGosti.sqlScan.Edit;
    grdScan.Options := grdScan.Options - [dgRowSelect] + [dgEditing];
  end;
end;

procedure TfrmScanDokumenti.btnBrisanjeClick(Sender: TObject);
begin
  if not ListaPrazna then
    PobrisiZapis;
end;

procedure TfrmScanDokumenti.grdScanColEnter(Sender: TObject);
begin
  if dmGosti.sqlScan.State <> dsedit then
    grdScan.Options := grdScan.Options + [dgRowSelect] - [dgEditing];
end;

end.
