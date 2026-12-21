unit FormTB;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, StdCtrls, Buttons, ExtCtrls, wwdbdatetimepicker, Db, DBGrids,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, cxDBData, cxTextEdit, cxCurrencyEdit, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid;

type
  TfrmTB = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    grdPlacila: TDBGrid;
    pnlTB: TPanel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1emso: TcxGridDBColumn;
    cxGrid1DBTableView1ime: TcxGridDBColumn;
    cxGrid1DBTableView1priimek: TcxGridDBColumn;
    cxGrid1DBTableView1Vr_TB: TcxGridDBColumn;
    cxGrid1DBTableView1znesek: TcxGridDBColumn;
    cxGrid1DBTableView1docnumber: TcxGridDBColumn;
    cxGrid1DBTableView1IsDonor: TcxGridDBColumn;
    cxGrid1DBTableView1prijava_id: TcxGridDBColumn;
    cxGrid1DBTableView1gost_id: TcxGridDBColumn;
    cxGrid1DBTableView1IdNO: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    Panel3: TPanel;
    btnDonator_vpisi: TSpeedButton;
    Label23: TLabel;
    btnDonator_brisi: TSpeedButton;
    Label24: TLabel;
    BtnTBOK: TBitBtn;
    BtnTBCancel: TBitBtn;
    procedure grdPodatkiEnter(Sender: TObject);
  private
    { Private declarations }
    OdObrata, DoObrata : integer;
    procedure PostaviPregled;
  public
    { Public declarations }
    function PodajTerminObrokov(var Id : Integer) : boolean;
  end;

var
  frmTB: TfrmTB;

implementation

uses
  Globals, UnitListeREC, Global_params, DataSQL, AppGlob, StrFunc;

{$R *.DFM}

function TfrmTB.PodajTerminObrokov(var Id : Integer) : boolean;
begin
end;

procedure TfrmTB.grdPodatkiEnter(Sender: TObject);
begin
  {PostaviPregled;}
end;

procedure TfrmTB.PostaviPregled;
begin
end;

end.
