unit FormNapaka;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator,
  cxDataControllerConditionalFormattingRulesManagerDialog, Data.DB, cxDBData,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Service1,uServiceProvider, dxSkinsCore, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxDateRanges, dxScrollbarAnnotations;

type
  TfrmNapaka = class(TForm)
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    sqlNapaka: TFDQuery;
    dsNapaka: TDataSource;
    sqlNapakaDATUM_NAPAKE: TDateTimeField;
    sqlNapakaOBRAT: TStringField;
    sqlNapakaPRIJAVA_ID: TFloatField;
    sqlNapakaGOST: TStringField;
    sqlNapakaSOBA: TFloatField;
    sqlNapakaOPIS_NAPAKE: TStringField;
    cxGrid1DBTableView1DATUM_NAPAKE: TcxGridDBColumn;
    cxGrid1DBTableView1OBRAT: TcxGridDBColumn;
    cxGrid1DBTableView1PRIJAVA_ID: TcxGridDBColumn;
    cxGrid1DBTableView1GOST: TcxGridDBColumn;
    cxGrid1DBTableView1SOBA: TcxGridDBColumn;
    cxGrid1DBTableView1OPIS_NAPAKE: TcxGridDBColumn;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    SpeedButton1: TSpeedButton;
    btnPodatGosta: TSpeedButton;
    sqlNapakaGOST_ID: TFloatField;
    sqlOsnMS: TFDQuery;
    Panel2: TPanel;
    btnBrisanjeStor: TSpeedButton;
    sqlNapakaNAPAKA_ID: TFloatField;
    procedure btnBrisanjeStorClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnPodatGostaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure Open_sqlNapaka;
  end;

var
  frmNapaka: TfrmNapaka;

implementation

{$R *.dfm}

uses DataGosti, DialogGosti, Appglob, RecpGlob, UnitPrevod, FormStylesRcp;

procedure TfrmNapaka.btnBrisanjeStorClick(Sender: TObject);
begin
  if (frmNapaka.sqlNapaka.Eof AND frmNapaka.sqlNapaka.Bof) then
    Exit;

  if MessageDlg(PrevedenTekst('Je napaka odpravljena?'),mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
    uServiceProvider.ClientSvc.Service.MonitorClrNapaka(sqlNapakaNAPAKA_ID.AsInteger, AppGlob.Uporabnik);
    sqlNapaka.Close;
    sqlNapaka.Open;
  end;
end;

procedure TfrmNapaka.FormCreate(Sender: TObject);
begin
  if MsSql then
    sqlNapaka.SQL.Text := sqlOsnMS.SQL.Text;
end;

procedure TfrmNapaka.Open_sqlNapaka;
begin
  sqlNapaka.Close;
  sqlNapaka.ParamByName('OdObr').AsInteger := Integer(SeznamObratov.Objects[0]);
  sqlNapaka.ParamByName('DoObr').AsInteger := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);
  sqlNapaka.Open;
end;


procedure TfrmNapaka.btnPodatGostaClick(Sender: TObject);
var
  OK : boolean;
begin
  if dlgGosti.Visible OR ((frmNapaka.sqlNapaka.Eof AND frmNapaka.sqlNapaka.Bof)) then
    Exit;

  dmGosti.aktivengost:=sqlNapakaGOST_ID.AsFloat;
  dmGosti.tblgosti.Close;
  dmGosti.tblgosti.Open;

  dlgGosti.IzPrijave := true;
  OK := dlgGosti.spreminjanje;
  if OK then begin
    sqlNapaka.Close;
    sqlNapaka.Open;
  end;
end;

procedure TfrmNapaka.FormShow(Sender: TObject);
begin
  btnPodatGosta.Enabled := AppGlob.Uporabnik <> 0;
  btnBrisanjeStor.Enabled := AppGlob.Uporabnik <> 0;
  cxGrid1DBTableView1GOST.Visible := AppGlob.Uporabnik <> 0;
end;


end.
