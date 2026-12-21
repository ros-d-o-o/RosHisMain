unit FormKartPrij;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, ComCtrls, ExtCtrls, Buttons;

type
  TfrmKartPrij_soba = class(TForm)
    pnlIzbira: TPanel;
    StatusBar1: TStatusBar;
    grdKartPrij: TDBGrid;
    Label1: TLabel;
    edIzbiraSobe: TEdit;
    pnlGumbi: TPanel;
    btnOK: TBitBtn;
    btnCancel: TBitBtn;
    procedure edIzbiraSobeExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmKartPrij_soba: TfrmKartPrij_soba;

  function IzbiraPrijavePrekoSobe(var Prijava_id,Obrat_id : LongInt) : boolean;

implementation

uses DataKartPrij;

{$R *.DFM}

function IzbiraPrijavePrekoSobe(var Prijava_id,Obrat_id : LongInt) : boolean;
begin
  Result := false;
  Prijava_id := 0;
  Obrat_id := 0;

  with frmKartPrij_soba,dmKartPrij do begin
    btnOK.Enabled := false;
    ActiveControl := edIzbiraSobe;
    edIzbiraSobe.Text := '';
    sqlKartPrij.Close;

    if (ShowModal = mrOK) AND (sqlKartPrijPRIJAVA_ID.AsInteger<>0) then begin
      Result := true;
      Prijava_id := sqlKartPrijPRIJAVA_ID.AsInteger;
      Obrat_id := sqlKartPrijOBRAT_ID.AsInteger;
    end;
  end;
end;

procedure TfrmKartPrij_soba.edIzbiraSobeExit(Sender: TObject);
var
  Soba : LongInt;
begin
  with dmKartPrij do begin
    try
      Soba := StrToInt(edIzbiraSobe.Text);
      sqlKartPrij.Close;
      sqlKartPrij.paramByName('Soba').AsInteger:=Soba;
      sqlKartPrij.paramByName('TipK').AsString:='R';
      sqlKartPrij.Open;

      if sqlKartPrij.Eof AND sqlKartPrij.Bof then begin
        ActiveControl := edIzbiraSobe;
        btnOK.Enabled := false;
      end
      else
        btnOK.Enabled := true;

    except
      ActiveControl := edIzbiraSobe;
    end; {try}
  end;
end;

end.
