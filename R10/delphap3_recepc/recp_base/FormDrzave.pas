unit FormDrzave;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,
  StdCtrls, Forms, Dialogs, DBCtrls, DB, DBGrids, Grids, ExtCtrls, Wwdbigrd,
  Wwdbgrid, ComCtrls, wwdblook, Mask, Wwdbedit, Wwdotdot, Wwdbcomb, Buttons;

type
  TfrmDrzave = class(TForm)
    DBNavigator: TDBNavigator;
    pnlNavigator: TPanel;
    pnlGrid: TPanel;
    StatusBar1: TStatusBar;
    grdDrzave: TwwDBGrid;
    pnlGlava: TPanel;
    lcmbValutaSif: TwwDBLookupCombo;
    btnTiskaj: TBitBtn;
    cmbJezikSk: TwwDBLookupCombo;
    cmbRegija: TwwDBLookupCombo;
    BitBtn1: TBitBtn;
    procedure btnTiskajClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { private declarations }
  public
    { public declarations }
  end;

var
  frmDrzave: TfrmDrzave;

implementation

{$R *.DFM}

uses DataTipiProstorov, FormIzpisSifrantov, AsciiStandard, Global_params,
  DataPrevod, UnitPrevod;

procedure TfrmDrzave.btnTiskajClick(Sender: TObject);
var
  Izpis : TFrmIzpisSifrantov;
begin
  Izpis := TFrmIzpisSifrantov.Create(Self);
  try
    Izpis.PripravaIzwwGrida(grdDrzave,'DRŽAVE');
    Visible := False;
    Izpis.Preview;
    Visible := True;
  finally
    Izpis.Release;
  end;
end;

procedure TfrmDrzave.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      if dmTipiProstorov.PodajImeExcel(PotGosti_prm, 'DRZAVE', ImeDat) then begin
        SaveToAscii(dmTipiProstorov.tblDrzave,ImeDat,true,true);
        MessageDlg(PrevedenTekst('Postopek je zakljuèen'),mtWarning,[mbOk],0);
      end;
    end
    else begin
      SaveToAscii(dmTipiProstorov.tblDrzave,PotGosti_prm+'DRZAVE.CSV',true,true);
      MessageDlg(PrevedenTekst('Postopek je zakljuèen'),mtWarning,[mbOk],0);
    end;

  except
  end;
end;

end.
