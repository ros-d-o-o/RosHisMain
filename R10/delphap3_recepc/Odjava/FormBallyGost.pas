unit FormBallyGost;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Buttons, ExtCtrls, DBCtrls, DB, cxGraphics, cxControls, 
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxImage, cxDBEdit, 
  dxSkinsCore;

type
  TfrmBallyGost = class(TForm)
    pnlBallyGost: TPanel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit4: TEdit;
    pnlGumbi: TPanel;
    BtnCancel: TBitBtn;
    BitBtn1: TBitBtn;
    btnOk: TBitBtn;
    SlikaGosta: TcxDBImage;
    Panel1: TPanel;
    procedure Edit1Exit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure btnOkClick(Sender: TObject);
    procedure BtnCancelClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Edit1Enter(Sender: TObject);
  private
    { Private declarations }
    edPlacnik_tmp : string;
  public
    { Public declarations }
    Operac_PPop, Operac_StopEsc : boolean;
  end;

var
  frmBallyGost: TfrmBallyGost;

implementation

uses
  DataOdjava, Global_params;

{$R *.dfm}

procedure TfrmBallyGost.BitBtn1Click(Sender: TObject);
begin
  dmOdjava.BallyGost_id := 0;
  dmOdjava.BallyGost_Ime := '';
  dmOdjava.BallyGost_Klub := '';
  dmOdjava.BallyGost_Stanje := 0;
  dmOdjava.sqlSlikaGosta.Close;
  Edit1.Text := '';
  Edit2.Text := '';
  Edit3.Text := '';
  Edit4.Text := '';
end;

procedure TfrmBallyGost.BtnCancelClick(Sender: TObject);
begin
  if dmOdjava.BallyGost_id <> dmOdjava.BallyGost_id_Old then begin
    dmOdjava.BallyGost_id := dmOdjava.BallyGost_id_Old;

    if dmOdjava.BallyGost_id <> 0 then begin
      dmOdjava.BallyGostOK(dmOdjava.BallyGost_id, false, true, false);
    end
    else begin
      BitBtn1Click(Self);
    end;

  end;
end;

procedure TfrmBallyGost.btnOkClick(Sender: TObject);
begin
  dmOdjava.BallyGost_id_Old := dmOdjava.BallyGost_id;
end;

procedure TfrmBallyGost.Edit1Enter(Sender: TObject);
begin
  edPlacnik_tmp := Edit1.Text;
end;

procedure TfrmBallyGost.Edit1Exit(Sender: TObject);
var
  G_id : Double;

  function JeRocniVpis(str:string) : boolean;
  begin
    result := not ((length(str)>12) and (copy(str,1,3)='%45'));
  end;

begin
  if ActiveControl = btnOk then begin

    if Edit1.Text = '' then begin
      Edit1.SetFocus;
      Exit;
    end;

    if (not Glob_BallyRocniVpisG_id) AND (edPlacnik_tmp <> Edit1.Text) AND JeRocniVpis(Edit1.Text) then begin
      Edit1.Text := '';
      Edit1.SetFocus;
      Showmessage('Roèni vpis številke plaènika ni dovoljeno!');
      Exit;
    end;

    Edit1.Text := dmOdjava.ParsajPlacnika(Edit1.Text);
    Edit1.Repaint;

    if Edit1.Text = '' then begin
      Edit1.SetFocus;
      Exit;
    end;

    G_id := 0;
    try
      G_id := StrToFloat(Edit1.Text);
    except
      on e:exception do begin
        Showmessage('NAPAKA:' + e.message );
        Edit1.SetFocus;
      end;
    end;

    if G_id <> 0 then begin
      if dmOdjava.BallyGostOK(G_id, true, true, Operac_PPop) then begin
        Edit2.Text := dmOdjava.BallyGost_Ime;
        Edit3.Text := dmOdjava.BallyGost_Klub;
        Edit4.Text := FloatToStr(dmOdjava.BallyGost_Stanje);
      end
      else
        Edit1.SetFocus;

    end;
  end;
end;

procedure TfrmBallyGost.FormCreate(Sender: TObject);
begin
  Label7.Visible := BallyShowStanje_prm;
  Edit4.Visible := BallyShowStanje_prm;
  Operac_StopEsc := false;
end;

procedure TfrmBallyGost.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmBallyGost.FormShow(Sender: TObject);
begin
  if dmOdjava.BallyGost_id <> 0 then begin
    Edit1.Text := FloatToStr(dmOdjava.BallyGost_id);
    Edit2.Text := dmOdjava.BallyGost_Ime;
    Edit3.Text := dmOdjava.BallyGost_Klub;
    Edit4.Text := FloatToStr(dmOdjava.BallyGost_Stanje);
    dmOdjava.sqlSlikaGosta.Close;
    dmOdjava.sqlSlikaGosta.paramByName('G_id').AsFloat := dmOdjava.BallyGost_id;
    dmOdjava.sqlSlikaGosta.Open;
  end
  else begin
    Edit1.Text := '';
    Edit2.Text := '';
    Edit3.Text := '';
    Edit4.Text := '';
  end;

  Edit1.ReadOnly := (dmOdjava.BallyGost_id <> 0) AND (dmOdjava.tblRacuni['CRM_ID'] > 0);
  Edit2.ReadOnly := (dmOdjava.BallyGost_id <> 0) AND (dmOdjava.tblRacuni['CRM_ID'] > 0);
  Edit3.ReadOnly := (dmOdjava.BallyGost_id <> 0) AND (dmOdjava.tblRacuni['CRM_ID'] > 0);
  Edit4.ReadOnly := (dmOdjava.BallyGost_id <> 0) AND (dmOdjava.tblRacuni['CRM_ID'] > 0);
  BitBtn1.Enabled :=  not ((dmOdjava.BallyGost_id <> 0) AND (dmOdjava.tblRacuni['CRM_ID'] > 0));

  //BtnCancel.Visible := not Operac_StopEsc;
  //BtnCancel.Enabled := not Operac_StopEsc;
  BitBtn1.Visible := not Operac_StopEsc;
  BitBtn1.Visible := not Operac_StopEsc;

  if Operac_StopEsc then
    btnOk.SetFocus
  else begin
    Edit1.SetFocus;
    Edit1.SelectAll;
  end;
end;

end.
