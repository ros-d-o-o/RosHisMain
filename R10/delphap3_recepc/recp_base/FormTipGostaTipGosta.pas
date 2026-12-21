unit FormTipGostaTipGosta;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, ComCtrls, DBCtrls, StdCtrls, Grids, DBGrids, Mask, wwdbedit,
  Wwdotdot, Wwdbcomb, Buttons;

type
  TfrmTipGostaTipGosta = class(TForm)
    StatusBar1: TStatusBar;
    grdKrit: TDBGrid;
    Panel1: TPanel;
    pnlGlava: TPanel;
    Label2: TLabel;
    Label1: TLabel;
    Label10: TLabel;
    cbTipGosta: TDBLookupComboBox;
    rgTipGosta: TRadioGroup;
    Panel2: TPanel;
    btnNovi: TSpeedButton;
    btnSprememba: TSpeedButton;
    btnBrisanje: TSpeedButton;
    btnPrint: TSpeedButton;
    rgOblika: TRadioGroup;
    Panel3: TPanel;
    BitBtn1: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure cbTipGostaClick(Sender: TObject);
    procedure grdKritKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdKritEnter(Sender: TObject);
    procedure rgTipGostaClick(Sender: TObject);
    procedure btnNoviClick(Sender: TObject);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure btnSpremembaClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
  private
    { Private declarations }
    TekociTip : Integer;
    procedure PostaviPregled;
    procedure ObdelajZapis;
  public
    { Public declarations }
    procedure Prikaz;
  end;

var
  frmTipGostaTipGosta: TfrmTipGostaTipGosta;

implementation

uses DataTipiProstorov, AppGlob, UnitListeREC, FormDodajTipGostTipGost,
  FormQRTipGostaTipGosta;

{$R *.DFM}

procedure TfrmTipGostaTipGosta.FormCreate(Sender: TObject);
begin
 cbTipGosta.KeyValue := 1;
end;

procedure TfrmTipGostaTipGosta.cbTipGostaClick(Sender: TObject);
begin
  TekociTip := cbTipGosta.KeyValue;

  PostaviPregled;
end;

procedure TfrmTipGostaTipGosta.PostaviPregled;
begin
  with dmTipiProstorov do begin
    sqlTG_TG.Close;

    sqlTG_TG.sql.Text := 'select * from TIP_GOST_TIP_GOST ';

    if rgTipGosta.ItemIndex = 1 then
      sqlTG_TG.sql.Text := sqlTG_TG.sql.Text + ' where TIP_GOST_ID = ' + IntToStr(TekociTip);

    case rgOblika.ItemIndex of
      0 :  sqlTG_TG.sql.Text := sqlTG_TG.sql.Text +
                                         ' ORDER BY TIP_GOST_ID,PTIP_GOST_ID';
      1 :  sqlTG_TG.sql.Text := sqlTG_TG.sql.Text +
                                         ' ORDER BY PTIP_GOST_ID,TIP_GOST_ID';
    end;

    sqlTG_TG.Open;
  end;
end;

procedure TfrmTipGostaTipGosta.Prikaz;
begin
  rgTipGosta.ItemIndex := 0;
  cbTipGosta.Visible := false;
  Label2.Visible := false;

  rgOblika.ItemIndex := 0;

  {PostaviPregled;}
  ActiveControl := grdKrit;

  ShowModal;

end;

procedure TfrmTipGostaTipGosta.grdKritKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_Delete : begin
                  Key := 0;
                  btnBrisanjeClick(Sender);
                end;
    VK_Insert : begin
                  Key := 0;
                  btnNoviClick(Sender);
                end;
    VK_RETURN : begin
                  Key := 0;
                  btnSpremembaClick(Sender);
                end;
  end;
end;

procedure TfrmTipGostaTipGosta.grdKritEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmTipGostaTipGosta.rgTipGostaClick(Sender: TObject);
begin
  if rgTipGosta.ItemIndex = 0 then begin
    cbTipGosta.Visible := false;
    Label2.Visible := false;
  end
  else begin
    cbTipGosta.Visible := true;
    Label2.Visible := true;
  end;
end;

procedure TfrmTipGostaTipGosta.ObdelajZapis;
var
  Id1,Id2 : LongInt;
begin
  with dmTipiProstorov do begin

    if frmDodajTG_TG.ShowModal = mrOK then begin
      sqlTG_TG.Post;

      Id1 := sqlTG_TGTIP_GOST_ID.AsInteger;
      Id2 := sqlTG_TGPTIP_GOST_ID.AsInteger;

      PostaviPregled;
      sqlTG_TG.Locate('TIP_GOST_ID;PTIP_GOST_ID',VarArrayOf([Id1,Id2]),[]);
    end
    else
      sqlTG_TG.Cancel;
  end;
end;

procedure TfrmTipGostaTipGosta.btnNoviClick(Sender: TObject);
begin
  with dmTipiProstorov do begin
    frmDodajTG_TG.Operacija := 0;
    sqlTG_TG.Insert;
    if rgTipGosta.ItemIndex = 1 then
      sqlTG_TG['TIP_GOST_ID'] := TekociTip;

    ObdelajZapis;
  end;
end;

procedure TfrmTipGostaTipGosta.btnBrisanjeClick(Sender: TObject);
begin
  with dmTipiProstorov do
    if not (sqlTG_TG.BOF AND sqlTG_TG.EOF) then
      SplosnoBrisanje(sqlTG_TG, 'Potrdi brisanje vrstice!');
end;

procedure TfrmTipGostaTipGosta.btnSpremembaClick(Sender: TObject);
begin
  with dmTipiProstorov do
    if not (sqlTG_TG.BOF AND sqlTG_TG.EOF) then begin
      frmDodajTG_TG.Operacija := 1;
      sqlTG_TG.Edit;
      ObdelajZapis;
    end
    else begin
      btnNoviClick(Sender);
    end;
end;

procedure TfrmTipGostaTipGosta.btnPrintClick(Sender: TObject);
begin
  if rgOblika.ItemIndex=0 then
    TiskajTipGostaTipGosta;
end;

end.
