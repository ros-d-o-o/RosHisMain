unit FormPopusti;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,
  StdCtrls, Forms, DBCtrls, DB, DBGrids, ComCtrls, Grids, ExtCtrls,
  Wwdbigrd, Wwdbgrid, Mask, wwdbedit, Wwdotdot, Wwdbcomb, Buttons;

type
  TfrmPopusti = class(TForm)
    DBNavigator: TDBNavigator;
    pnlNavigator: TPanel;
    pnlGrid: TPanel;
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    cmbStatus: TwwDBComboBox;
    grdPopusti: TwwDBGrid;
    btnTiskaj: TBitBtn;
    cmbVrsta: TwwDBComboBox;
    cmbDodLez: TwwDBComboBox;
    procedure btnTiskajClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { private declarations }
  public
    { public declarations }
  end;

var
  frmPopusti: TfrmPopusti;

implementation

{$R *.DFM}

uses DataPopusti, FormIzpisSifrantov, DataSQL;

procedure TfrmPopusti.btnTiskajClick(Sender: TObject);
var
  Izpis : TFrmIzpisSifrantov;
begin
  Izpis := TFrmIzpisSifrantov.Create(Self);
  try
    Izpis.PripravaIzwwGrida(grdPopusti,'VRSTE POPUSTOV');
    Visible := False;
    Izpis.Preview;
    Visible := True;
  finally
    Izpis.Release;
  end;
end;

procedure TfrmPopusti.FormCreate(Sender: TObject);
begin
  dmSQL.Query('select VRSTA_STORITVE,NAZIV from vrsta_storitve '+
              'where VRSTA_STORITVE in (7,8,9,11,12,99) order by VRSTA_STORITVE', 'dbRecepc');

  while not dmSQL.SQL.EOF do begin

    cmbStatus.Items.Add(dmSQL.SQL.FieldByName('NAZIV').AsString+#9+dmSQL.SQL.FieldByName('VRSTA_STORITVE').AsString);

    dmSQL.SQL.Next;
  end;
end;

end.