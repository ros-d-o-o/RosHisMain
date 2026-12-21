unit FormPrenosPartner;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  ExtCtrls, DBCtrls, Grids, DBGrids, Db, Buttons;

type
  TfrmPrenosPartner = class(TForm)
    DBGrid1: TDBGrid;
    DBNavigator1: TDBNavigator;
    DBGrid2: TDBGrid;
    DBNavigator2: TDBNavigator;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPrenosPartner: TfrmPrenosPartner;

implementation

uses
  AppGlob, dataBTF, PrenosPartnerji, DataPrenos;

{$R *.DFM}

procedure TfrmPrenosPartner.SpeedButton1Click(Sender: TObject);
begin
  PrenosPartnerjiOraVbtf;
end;

procedure TfrmPrenosPartner.SpeedButton2Click(Sender: TObject);
begin
with dmBTF do Begin
  tblPartnerji.First;
  While not tblPartnerji.eof do Begin
     tblPartnerji.Delete;
//     tblpartnerji.next;
  end;
end;

end;

end.
