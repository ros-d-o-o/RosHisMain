unit FormIzbiraPartnerja;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Grids, DBGrids;

type
  TfrmIzbiraPartnerja = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    Panel2: TPanel;
    fldSearch: TEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    DBGrid1: TDBGrid;
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function Izbira(var Partner:Integer):Boolean;
  end;

var
  frmIzbiraPartnerja: TfrmIzbiraPartnerja;

implementation

uses DataIzbiraPartnerja;

{$R *.DFM}

function TfrmIzbiraPartnerja.Izbira(var Partner:Integer):Boolean;
begin
  Result := ShowModal=mrOK;
  if Result then
    Partner := dmIzbiraPartnerja.sqlIzbiraPartnerjaPARTNER_ID.AsInteger
  else
    Partner := 0;
end;

procedure TfrmIzbiraPartnerja.FormKeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key in [' '..#126,'Š','š','È','è','Æ','æ','Ð','ð'] then
    begin
      fldSearch.Text := fldSearch.Text+Key;
      fldSearch.SelStart := Length(fldSearch.Text)+1;
      dmIzbiraPartnerja.Search(fldSearch.Text);
      Key := #0;
    end
  else if Key = #8 then { del }
    begin
      fldSearch.Text := '';
      Key := #0;
    end;
end;

procedure TfrmIzbiraPartnerja.DBGrid1DblClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TfrmIzbiraPartnerja.FormShow(Sender: TObject);
begin
  fldSearch.Clear;
end;

end.
