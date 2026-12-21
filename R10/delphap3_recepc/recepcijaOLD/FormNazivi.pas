unit FormNazivi;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Buttons, ExtCtrls, Grids, DBGrids, ComCtrls;

type
  TfrmNazivi = class(TForm)
    StatusBar1: TStatusBar;
    DBGrid1: TDBGrid;
    Panel1: TPanel;
    btnNovi: TSpeedButton;
    btnSprememba: TSpeedButton;
    btnBrisanje: TSpeedButton;
  private
    { Private declarations }
  public
    { Public declarations }
    procedure Prikaz(Vrsta,Storitev:Integer);
  end;

var
  frmNazivi: TfrmNazivi;

implementation

uses DataNazivi;

{$R *.DFM}

procedure TfrmNazivi.Prikaz(Vrsta,Storitev:Integer);
begin
  with dmNazivi do
    begin
      tblNazivi.CancelRange;
      tblNazivi.IndexFieldNames := 'JEZIKOVNA_SKUPINA;VRSTA_STORITVE;STORITEV_ID'
    end;
end;

end.
