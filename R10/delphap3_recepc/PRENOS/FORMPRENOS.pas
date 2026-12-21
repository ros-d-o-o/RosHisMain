unit FORMPRENOS;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  ExtCtrls, DBCtrls, Grids, DBGrids, Db, Buttons, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, 
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, 
  FireDAC.Comp.Client;

type
  TfrmPrenos = class(TForm)
    DBRECEPCIJA: TFDConnection;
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
  frmPrenos: TfrmPrenos;

implementation

uses
  AppGlob, dataBTF, DataPartnerjiOsnova, PrenosPartnerji;

{$R *.DFM}

procedure TfrmPrenos.SpeedButton1Click(Sender: TObject);
begin
  PrenosPartnerjiOraVbtf;
end;

procedure TfrmPrenos.SpeedButton2Click(Sender: TObject);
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
