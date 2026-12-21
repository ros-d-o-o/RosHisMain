unit FormTipiProstorov_S;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FormEmpty, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.ComCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, cxDBData,
  cxDBExtLookupComboBox, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxGridLevel, cxGrid, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, dxDateRanges, dxScrollbarAnnotations;

type
  TfrmTipiProstorov_S = class(TfrmEmpty)
    pnlGlava: TPanel;
    Label1: TLabel;
    sqlVP: TFDQuery;
    sqlVPVRSTA_PROSTORA: TFloatField;
    sqlVPNAZIV: TStringField;
    dsVP: TDataSource;
    sqlTipProstor: TFDQuery;
    sqlTipProstorVRSTA_PROSTORA: TFloatField;
    dsTipProstor: TDataSource;
    sqlTipProstorTIP_PROSTOR_ID: TFloatField;
    sqlTipProstorNAZIV: TStringField;
    sqlTipProstorST_LEZISC: TFloatField;
    sqlTipProstorST_POM_LEZISC: TFloatField;
    sqlTipProstorKATEGORIJA_ID: TFloatField;
    sqlTipProstorNAZIV_POTRD: TStringField;
    sqlTipProstorSTORITEV_ID_SU: TFloatField;
    sqlTipProstorSTORITEV_ID_DPL: TFloatField;
    sqlTipProstorBLOKADA_CENE_0: TFloatField;
    sqlTipProstorM_HOTEL: TFloatField;
    sqlTipProstorPOGLED: TFloatField;
    sqlTipProstorM_ACCESS: TFloatField;
    sqlTipProstorSORT_ID: TFloatField;
    sqlTipProstorSKUPINA_ID: TFloatField;
    sqlTipProstorLEGA_ID: TFloatField;
    Views: TcxGridViewRepository;
    v_VP: TcxGridDBTableView;
    v_VPVRSTA_PROSTORA: TcxGridDBColumn;
    v_VPNAZIV: TcxGridDBColumn;
    cxGrid2: TcxGrid;
    cxGrid2DBTableView1: TcxGridDBTableView;
    cxGrid2DBTableView1VRSTA_PROSTORA: TcxGridDBColumn;
    cxGrid2Level1: TcxGridLevel;
    cxGrid2DBTableView1TIP_PROSTOR_ID: TcxGridDBColumn;
    cxGrid2DBTableView1NAZIV: TcxGridDBColumn;
    cxGrid2DBTableView1KATEGORIJA_ID: TcxGridDBColumn;
    cxGrid2DBTableView1ST_LEZISC: TcxGridDBColumn;
    cxGrid2DBTableView1ST_POM_LEZISC: TcxGridDBColumn;
    cxGrid2DBTableView1SORT_ID: TcxGridDBColumn;
    cxGrid2DBTableView1NAZIV_POTRD: TcxGridDBColumn;
    cxGrid2DBTableView1STORITEV_ID_SU: TcxGridDBColumn;
    cxGrid2DBTableView1STORITEV_ID_DPL: TcxGridDBColumn;
    cxGrid2DBTableView1BLOKADA_CENE_0: TcxGridDBColumn;
    cxGrid2DBTableView1M_HOTEL: TcxGridDBColumn;
    cxGrid2DBTableView1POGLED: TcxGridDBColumn;
    cxGrid2DBTableView1M_ACCESS: TcxGridDBColumn;
    cxGrid2DBTableView1SKUPINA_ID: TcxGridDBColumn;
    cxGrid2DBTableView1LEGA_ID: TcxGridDBColumn;
    cxGrid2DBTableView1LEGA: TcxGridDBColumn;
    sqlKat: TFDQuery;
    dsKat: TDataSource;
    sqlKatKATEGORIJA_ID: TFloatField;
    sqlKatNAZIV: TStringField;
    v_Kat: TcxGridDBTableView;
    v_KatKATEGORIJA_ID: TcxGridDBColumn;
    v_KatNAZIV: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure sqlTipProstorNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
    procedure PostaviPregled;
  public
    { Public declarations }
    procedure ObdelajTipiProstorov_S;
  end;

var
  frmTipiProstorov_S: TfrmTipiProstorov_S;

implementation

{$R *.dfm}

uses DataObracun;

procedure TfrmTipiProstorov_S.FormCreate(Sender: TObject);
begin
  inherited;
  TcxExtLookupComboBoxProperties(cxGrid2DBTableView1VRSTA_PROSTORA.Properties).UseMouseWheel := False;
  TcxExtLookupComboBoxProperties(cxGrid2DBTableView1KATEGORIJA_ID.Properties).UseMouseWheel := False;

end;

procedure TfrmTipiProstorov_S.ObdelajTipiProstorov_S;
begin
  with dmObracun do begin

    PostaviPregled;

    frmTipiProstorov_S.WindowState := wsMaximized;

    ShowModal;

    sqlVP.Close;
    sqlKat.Close;
    sqlTipProstor.Close;
  end;
end;

procedure TfrmTipiProstorov_S.PostaviPregled;
var
  Stavek : string;
begin
  with dmObracun do begin
    sqlVP.Close;
    sqlVP.Open;

    sqlKat.Close;
    sqlKat.Open;

    sqlTipProstor.Close;
    sqlTipProstor.Open;

  end;
end;



procedure TfrmTipiProstorov_S.sqlTipProstorNewRecord(DataSet: TDataSet);
begin
  inherited;
  sqlTipProstor['VRSTA_PROSTORA'] := 0;
  sqlTipProstor['ST_LEZISC'] := 0;
  sqlTipProstor['KATEGORIJA_ID'] := 1;
  sqlTipProstor['ST_POM_LEZISC'] := 0;
end;

end.
