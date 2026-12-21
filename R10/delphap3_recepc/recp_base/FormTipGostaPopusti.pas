unit FormTipGostaPopusti;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, ComCtrls, DBCtrls, StdCtrls, Grids, DBGrids, Mask, wwdbedit,
  Wwdotdot, Wwdbcomb, wwdblook, Buttons;

type
  TfrmTipGostaPopusti = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    Label2: TLabel;
    cbTipGosta: TDBLookupComboBox;
    grdKrit: TDBGrid;
    Label3: TLabel;
    DBEdit1: TDBEdit;
    Label4: TLabel;
    DBEdit2: TDBEdit;
    Label5: TLabel;
    DBEdit3: TDBEdit;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label1: TLabel;
    rgTipGosta: TRadioGroup;
    Label10: TLabel;
    rgOblika: TRadioGroup;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    btnNovi: TSpeedButton;
    btnSprememba: TSpeedButton;
    btnBrisanje: TSpeedButton;
    btnPrint: TSpeedButton;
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
  frmTipGostaPopusti: TfrmTipGostaPopusti;

implementation

uses DataTipiProstorov, AppGlob, UnitListeREC, FormDodajTipGostaPopusti,
  FormQRTipGostaPopusti, Global_params, UnitPrevod;

{$R *.DFM}

procedure TfrmTipGostaPopusti.FormCreate(Sender: TObject);
begin
  cbTipGosta.KeyValue := 1;

  if TG_TP_popust_prm = 1 then begin
    try
      Panel1.Caption := PrevedenTekst('POVEZAVA TIP PROGRAMA - POPUST');
      Label1.Caption := PrevedenTekst('Izbira tipa programa');
      Label2.Caption := PrevedenTekst('Tip programa');
    except
    end;

    cbTipGosta.KeyField := '';
    cbTipGosta.ListSource := dmTipiProstorov.dsTipiProgramov;
    cbTipGosta.KeyField := 'TIP_PROGRAM_ID';
  end;
end;

procedure TfrmTipGostaPopusti.cbTipGostaClick(Sender: TObject);
begin
  TekociTip := cbTipGosta.KeyValue;

  PostaviPregled;
end;

procedure TfrmTipGostaPopusti.PostaviPregled;
begin
  with dmTipiProstorov do begin
    sqlTG_Popust.Close;

    sqlTG_Popust.sql.Text := 'select * from TIP_GOST_POPUST ';

    if rgTipGosta.ItemIndex = 1 then
      sqlTG_Popust.sql.Text := sqlTG_Popust.sql.Text + ' where TIP_GOST_ID = ' + IntToStr(TekociTip);

    case rgOblika.ItemIndex of
      0 :  sqlTG_Popust.sql.Text := sqlTG_Popust.sql.Text +
                                         ' ORDER BY TIP_GOST_ID,POPUST_ID';
      1 :  sqlTG_Popust.sql.Text := sqlTG_Popust.sql.Text +
                                         ' ORDER BY POPUST_ID,TIP_GOST_ID';
    end;

    sqlTG_Popust.Open;
  end;
end;

procedure TfrmTipGostaPopusti.Prikaz;
begin
  rgTipGosta.ItemIndex := 0;
  cbTipGosta.Visible := false;
  Label2.Visible := false;
  Label6.Visible := false;
  Label3.Visible := false;
  Label4.Visible := false;
  Label5.Visible := false;
  Label7.Visible := false;
  Label8.Visible := false;
  Label9.Visible := false;
  DBEdit1.Visible := false;
  DBEdit2.Visible := false;
  DBEdit3.Visible := false;

  rgOblika.ItemIndex := 0;

  {PostaviPregled;}
  ActiveControl := grdKrit;

  ShowModal;

end;

procedure TfrmTipGostaPopusti.grdKritKeyDown(Sender: TObject;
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

procedure TfrmTipGostaPopusti.grdKritEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmTipGostaPopusti.rgTipGostaClick(Sender: TObject);
begin
  if rgTipGosta.ItemIndex = 0 then begin
    cbTipGosta.Visible := false;
    Label2.Visible := false;
    Label6.Visible := false;
    Label3.Visible := false;
    Label4.Visible := false;
    Label5.Visible := false;
    Label7.Visible := false;
    Label8.Visible := false;
    Label9.Visible := false;
    DBEdit1.Visible := false;
    DBEdit2.Visible := false;
    DBEdit3.Visible := false;
  end
  else begin
    cbTipGosta.Visible := true;
    Label2.Visible := true;

    Label6.Visible := TG_TP_popust_prm = 0;
    Label3.Visible := TG_TP_popust_prm = 0;
    Label4.Visible := TG_TP_popust_prm = 0;
    Label5.Visible := TG_TP_popust_prm = 0;
    Label7.Visible := TG_TP_popust_prm = 0;
    Label8.Visible := TG_TP_popust_prm = 0;
    Label9.Visible := TG_TP_popust_prm = 0;
    DBEdit1.Visible := TG_TP_popust_prm = 0;
    DBEdit2.Visible := TG_TP_popust_prm = 0;
    DBEdit3.Visible := TG_TP_popust_prm = 0;
  end;

end;

procedure TfrmTipGostaPopusti.ObdelajZapis;
var
  Id1,Id2 : LongInt;
begin
  with dmTipiProstorov do begin

    if frmDodajTG_P.ShowModal = mrOK then begin
      sqlTG_Popust.Post;

      Id1 := sqlTG_PopustTIP_GOST_ID.AsInteger;
      Id2 := sqlTG_PopustPOPUST_ID.AsInteger;

      PostaviPregled;
      sqlTG_Popust.Locate('TIP_GOST_ID;POPUST_ID',VarArrayOf([Id1,Id2]),[]);
    end
    else
      sqlTG_Popust.Cancel;
  end;
end;

procedure TfrmTipGostaPopusti.btnNoviClick(Sender: TObject);
begin
  with dmTipiProstorov do begin
    frmDodajTG_P.Operacija := 0;
    sqlTG_Popust.Insert;
    if rgTipGosta.ItemIndex = 1 then
      sqlTG_Popust['TIP_GOST_ID'] := TekociTip;

    ObdelajZapis;
  end;
end;

procedure TfrmTipGostaPopusti.btnBrisanjeClick(Sender: TObject);
begin
  with dmTipiProstorov do
    if not (sqlTG_Popust.BOF AND sqlTG_Popust.EOF) then
      SplosnoBrisanje(sqlTG_Popust, 'Potrdi brisanje vrstice!');
end;

procedure TfrmTipGostaPopusti.btnSpremembaClick(Sender: TObject);
begin
  with dmTipiProstorov do
    if not (sqlTG_Popust.BOF AND sqlTG_Popust.EOF) then begin
      frmDodajTG_P.Operacija := 1;
      sqlTG_Popust.Edit;
      ObdelajZapis;
    end
    else begin
      btnNoviClick(Sender);
    end;
end;

procedure TfrmTipGostaPopusti.btnPrintClick(Sender: TObject);
begin
  if rgOblika.ItemIndex=0 then
    TiskajTipGostaPopust;
end;

end.
